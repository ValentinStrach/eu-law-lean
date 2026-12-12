import EuLawLean.Climate.Compliance

/-!
# Stationary installations under the EU ETS Monitoring and Reporting Regulation

[Implementing Regulation (EU) 2018/2066](https://eur-lex.europa.eu/eli/reg_impl/2018/2066/oj/eng),
[CELLAR consolidation 02018R2066-20250527](https://eur-lex.europa.eu/eli/reg_impl/2018/2066/2025-05-27/eng).
The following rules use the current regime for installations in Annex I to Directive 2003/87/EC.
The Act generally applies to emissions from 2021 (Arts. 77 and 78). This module describes
stationary monitoring and reporting for emissions from 2024. The zero-rated-carbon amendments
to Arts. 19 and 47 apply from 1 January 2024 (Regulation 2024/2493, Arts. 1(10),(11),(23)
and 2). Its July 2024 and January 2025 phases do not change these stationary thresholds.
Regulation 2025/842 corrected other languages. The later corrigenda to the base act
(07), (08) and (09) concern French, Spanish and Dutch respectively. See the Commission's
[Guidance Document 1 for installations](https://climate.ec.europa.eu/document/download/d4f11230-9126-41a8-8c42-6131cd4e742e_en?filename=gd1_guidance_installations_en.pdf),
sections 4.4, 7.1 and 12.11.

Quantities are kilograms of CO2 equivalent unless marked as reported tonnes. Estimates,
zero-rating, coverage of the permit, the authority's findings and the verifier's conclusions
are inputs. Source-stream amounts come from the applicable calculation methodology.
No sector-specific methodology, aviation, maritime or ETS2 monitoring is modelled.
-/

namespace EuLaw.Climate.ETSMonitoring

open EuLaw.Time

/-- Art. 19(2),(5) and Art. 47(2). Partition a year before any subtraction for transfers.
    The zero-rated part includes any zero-rated carbon transferred. All other transfers
    are in the second field and have not already been counted in the first. -/
structure AnnualEmissions where
  nonZeroRatedRetainedKg : Nat
  nonZeroRatedTransferredKg : Nat := 0
  zeroRatedKg : Nat := 0
  deriving Repr

/-- Art. 19(2),(5) and Art. 47(2). Exclude CO2 stemming from zero-rated carbon and
    retain the non-zero-rated transferred CO2 for these two classifications. -/
def AnnualEmissions.classificationKg (a : AnnualEmissions) : Nat :=
  a.nonZeroRatedRetainedKg + a.nonZeroRatedTransferredKg

/-- Art. 19(2),(5) and Art. 47(2)(a). A nonempty series of verified annual reports for the
    immediately preceding trading period, or a single conservative annual-average estimate
    when calculating the installation category under Art. 19(5). -/
structure AnnualSeries where
  first : AnnualEmissions
  rest : List AnnualEmissions := []
  deriving Repr

/-- Art. 19(2) and Art. 47(2)(a). Numerator of the unrounded mean. -/
def AnnualSeries.totalKg (a : AnnualSeries) : Nat :=
  a.first.classificationKg + (a.rest.map AnnualEmissions.classificationKg).sum

/-- Art. 19(2) and Art. 47(2)(a). Compare the sum to this many kilograms instead
    of dividing or rounding the mean of the verified reporting years. -/
def AnnualSeries.thresholdKg (a : AnnualSeries) (tonnes : Nat) : Nat :=
  (a.rest.length + 1) * (1000 * tonnes)

/-- Art. 19(2). The three installation categories determine monitoring requirements. -/
inductive Category where | a | b | c deriving DecidableEq, Repr

/-- Art. 19(2),(5). Exactly 50,000 tonnes is category A and exactly 500,000 is B. -/
def AnnualSeries.category (a : AnnualSeries) : Category :=
  if a.totalKg ≤ a.thresholdKg 50000 then .a
  else if a.totalKg ≤ a.thresholdKg 500000 then .b else .c

/-- Art. 19(5) and Art. 47(2). Use the representative previous trading period if available.
    Art. 19(5) accepts a conservative average where the prior data are unrepresentative
    for any reason. Art. 47(2)(b) permits a five-year forecast only if the historical
    figures are unavailable or inapplicable because of boundary or operating changes. -/
inductive EmissionsBasis where
  | verified (previous : AnnualSeries)
  | unavailableOrChanged (estimatedAverage : AnnualEmissions)
      (nextFiveConservative : Option (Vector AnnualEmissions 5))
  | otherwiseUnrepresentative (previous : AnnualSeries) (estimatedAverage : AnnualEmissions)
  deriving Repr

/-- Art. 19(2),(5). A non-representative verified series triggers the conservative
    estimate for this classification, including changes outside Art. 47(2)(b). -/
def EmissionsBasis.category : EmissionsBasis → Category
  | .verified previous => previous.category
  | .unavailableOrChanged estimate _ | .otherwiseUnrepresentative _ estimate =>
    (AnnualSeries.mk estimate []).category

/-- Art. 47(2)(a),(b). A usable historical mean must be strictly below 25,000
    tonnes. Under the alternative route, each of the five forecast years must be below
    the limit. Other reasons for unrepresentativeness do not open the forecast route. -/
def EmissionsBasis.lowEmissions : EmissionsBasis → Bool
  | .verified previous | .otherwiseUnrepresentative previous _ =>
    decide (previous.totalKg < previous.thresholdKg 25000)
  | .unavailableOrChanged _ forecast =>
    forecast.any (fun years => years.toList.all (fun a => a.classificationKg < 25000000))

/-- Art. 19(2) and Art. 47(2)(a). On the same verified history all low-emission
    installations belong to A. The converse fails for a 25,000-tonne installation. -/
theorem verified_low_is_category_a (previous : AnnualSeries)
    (low : (EmissionsBasis.verified previous).lowEmissions = true) :
    (EmissionsBasis.verified previous).category = .a := by
  have below : previous.totalKg < previous.thresholdKg 25000 := of_decide_eq_true low
  have withinA : previous.totalKg ≤ previous.thresholdKg 50000 := by
    unfold AnnualSeries.thresholdKg at below ⊢
    omega
  simp [EmissionsBasis.category, AnnualSeries.category, withinA]

/-- Art. 19(3). Operators select disjoint groups of minor and de minimis streams.
    All other streams are major (Commission Guidance Document 1, section 4.4.3). -/
inductive StreamCategory where | major | minor | deMinimis deriving DecidableEq, Repr

/-- Art. 19(3). The signed calculated CO2(e) contribution before transfer deductions.
    In a mass balance an output can have a negative sign. Each stream appears once. -/
structure SourceStream where
  contributionKg : Int
  category : StreamCategory
  deriving Repr

/-- Art. 19(3). Include the absolute values of calculated streams and all
    measurement-based emissions, before any subtraction of transferred CO2. Inputs
    use the fossil basis of paragraph 3, including carbon treated as fossil (Art. 3(42)). -/
def monitoredKg (streams : List SourceStream) (measuredKg : List Nat) : Nat :=
  (streams.map (fun s => s.contributionKg.natAbs)).sum + measuredKg.sum

/-- Art. 19(3)(a),(b). Collective absolute contribution of all streams assigned
    to one group. In particular, outgoing and incoming carbon cannot offset. -/
def selectedKg (streams : List SourceStream) (group : StreamCategory) : Nat :=
  ((streams.filter (fun s => s.category == group)).map (fun s => s.contributionKg.natAbs)).sum

/-- Art. 19(3),(4). The absolute floor and the percentage use strict comparisons.
    The percentage alternative is subject to the inclusive maximum ("up to"). -/
private def withinLimit (amount total floorTonnes percent capTonnes : Nat) : Bool :=
  decide (amount < 1000 * floorTonnes ∨
    (100 * amount < percent * total ∧ amount ≤ 1000 * capTonnes))

/-- Art. 19(3)(a)-(c). Validate the operator's entire proposed allocation against the
    same denominator. Major streams require neither a percentage nor a minimum size. -/
def streamSelectionValid (streams : List SourceStream) (measuredKg : List Nat) : Bool :=
  let total := monitoredKg streams measuredKg
  withinLimit (selectedKg streams .minor) total 5000 10 100000 &&
    withinLimit (selectedKg streams .deMinimis) total 1000 2 20000

/-- Art. 19(4)(a),(b). Test each measured emission source individually against
    the installation's total fossil emissions. This denominator is distinct from the
    sum of monitored items in paragraph 3, especially for a mass balance. -/
def measuredSourceIsMinor (sourceKg totalFossilKg : Nat) : Bool :=
  withinLimit sourceKg totalFossilKg 5000 10 100000

/-- Art. 19(3)(b). An accepted set of de minimis streams can never exceed the
    20,000-tonne absolute maximum, even for arbitrarily large installations. -/
theorem deMinimis_selection_cap (streams : List SourceStream) (measured : List Nat)
    (valid : streamSelectionValid streams measured = true) :
    selectedKg streams .deMinimis ≤ 20000000 := by
  simp only [streamSelectionValid, Bool.and_eq_true, withinLimit, decide_eq_true_eq] at valid
  omega

/-- Art. 19(2)-(4) and Art. 47(8). Each flag concerns the same threshold in one of
    the five reporting periods preceding the current event. The forward finding covers
    all subsequent periods, not only the next five. Supply the facts established to
    the satisfaction of the competent authority. -/
structure ExceedanceEvidence where
  priorFive : Vector Bool 5
  noFurtherExceedanceShown : Bool
  deriving Repr

/-- Art. 19(2)-(4) and Art. 47(8). Conditions for treating an exceedance as isolated. -/
def ExceedanceEvidence.isolated (e : ExceedanceEvidence) : Bool :=
  !e.priorFive.toList.any id && e.noFurtherExceedanceShown

/-- Art. 19(2)-(4), derogations from Art. 14(2). For a verified exceedance, an
    isolated event permits the plan to be left unchanged only if the authority allows
    it. This concerns the amendment prompted by that threshold alone. -/
def keepPlanAfterVerifiedExceedance (e : ExceedanceEvidence) (authorityAllows : Bool) : Bool :=
  e.isolated && authorityAllows

/-- Art. 13(1),(2) and Art. 47(1). The low-emission route to an approved simplified
    plan requires a Member State scheme, a risk assessment justifying the simplification
    and the authority's permission. An Annex I activity listing N2O excludes this route. -/
def simplifiedPlanApproved (basis : EmissionsBasis) (annexIActivityIncludesN2O
    memberStateAllows riskAssessmentJustifies authorityApproves : Bool) : Bool :=
  basis.lowEmissions && !annexIActivityIncludesN2O && memberStateAllows &&
    riskAssessmentJustifies && authorityApproves

/-- Art. 47(6). A low-emissions installation may use the tier-1 minimum on all
    source streams and measurement-based sources without evidence of excessive cost
    or technical infeasibility, unless higher accuracy is achievable without extra effort. -/
def tierOneUnderLowEmissionsRule (basis : EmissionsBasis) (higherAccuracyWithoutExtraEffort : Bool) :
    Bool :=
  basis.lowEmissions && !higherAccuracyWithoutExtraEffort

/-- Art. 47(7). For an Art. 32 calculation-factor analysis, the special laboratory
    route requires technical competence, technically valid results from the relevant
    analytical procedures and evidence of the Art. 34(3) quality assurance measures. -/
def laboratoryUnderLowEmissionsRule (basis : EmissionsBasis) (competent validResults
    qualityAssuranceEvidence : Bool) : Bool :=
  basis.lowEmissions && competent && validResults && qualityAssuranceEvidence

/-- Art. 47(8). Consequences for an installation already under simplified monitoring. -/
inductive SimplifiedPlanAction where
  | noExceedance | notifyAndContinue | notifyAndSubmitModification
  deriving DecidableEq, Repr

/-- Art. 47(8). The operator must notify any exceedance without undue delay.
    It must also submit a significant modification without undue delay, except that
    continued simplified monitoring must be allowed where the isolated event is shown.
    "Exceeds" is read as greater than 25,000 tonnes for this annual event, distinct
    from the strict less-than eligibility test for starting under Art. 47(2). -/
def actionForSimplifiedInstallation (year : AnnualEmissions) (e : ExceedanceEvidence) :
    SimplifiedPlanAction :=
  if year.classificationKg ≤ 25000000 then .noExceedance
  else if e.isolated then .notifyAndContinue else .notifyAndSubmitModification

/-- Art. 47(8). Proof of an isolated exceedance entitles the operator to continued
    simplified monitoring. Unlike Art. 19, this consequence is not discretionary. -/
theorem isolated_low_exceedance (year : AnnualEmissions) (e : ExceedanceEvidence)
    (over : 25000000 < year.classificationKg) (isolated : e.isolated = true) :
    actionForSimplifiedInstallation year e = .notifyAndContinue := by
  simp [actionForSimplifiedInstallation, Nat.not_le_of_lt over, isolated]

/-- Art. 68(1) and Art. 3(12). For an installation reporting calendar-year emissions,
    return the following year's 31 March date or a valid earlier date required by the
    competent authority, no earlier than 28 February (also in leap years). An invalid
    instruction or a reporting year outside this model gives no deadline. These are fixed
    calendar dates (Regulation 1182/71, Art. 5). -/
def annualReportDeadline (emissionYear : Nat) (requiredEarlier : Option Date := none) :
    Option Date := do
  guard (emissionYear ≥ 2024)
  let first : Date := ⟨emissionYear + 1, 2, 28⟩
  let last : Date := ⟨emissionYear + 1, 3, 31⟩
  let requested := requiredEarlier.getD last
  guard (requested.Valid ∧ first ≤ requested ∧ requested ≤ last)
  return requested

/-- Art. 68(1) and Directive 2003/87/EC Art. 12(3). The ordinary annual report
    is due before the existing Climate.Compliance surrender deadline for its emissions. -/
theorem report_precedes_surrender (year : Nat) (current : year ≥ 2024) :
    (⟨year + 1, 3, 31⟩ : Date) < Compliance.surrenderDeadline year := by
  have amended : 2023 ≤ year := by omega
  simp only [Compliance.surrenderDeadline, ite_eq_left amended]
  change Date.toDays _ < Date.toDays _
  simp [Date.toDays, daysBeforeMonth, daysInMonth]
  omega

/-- Art. 68(4). The Member State forwards verified reports of installations incinerating
    municipal waste as specified in Annex I to Directive 2003/87/EC by 30 April.
    This is distinct from the operator's earlier Art. 68(1) deadline. -/
def wasteReportForwardingDate (emissionYear : Nat) : Date := ⟨emissionYear + 1, 4, 30⟩

/-- Art. 68(4). A subsequent correction of verified emissions after 30 April must
    be notified by the Member State to the Commission without undue delay. -/
def wasteCorrectionNotice (emissionYear : Nat) (authorityCorrection : Date) : Bool :=
  decide (wasteReportForwardingDate emissionYear < authorityCorrection)

/-- Art. 69(1). Ordinary and maximum numbers of years between periodic improvement
    reports where such a report is due under Art. 69(2) or (3). Extension requires
    evidence and approval. This is separate from the verifier-triggered report. -/
def Category.improvementIntervals : Category → Nat × Nat
  | .a => (5, 5) | .b => (3, 4) | .c => (2, 3)

/-- Art. 69(1). The proposed interval beyond the ordinary period must have been
    approved in light of evidence showing how long technical infeasibility or
    unreasonable costs will persist. A granted extension cannot exceed the maximum. -/
def periodicIntervalAllowed (category : Category) (years : Nat)
    (justifiedAndApproved : Bool) : Bool :=
  let (ordinary, maximum) := category.improvementIntervals
  decide (years > 0) && (decide (years ≤ ordinary) ||
    (justifiedAndApproved && decide (years ≤ maximum)))

/-- Art. 47(3) and Art. 69(4),(5). Verifier findings as recorded in the verification
    report. The low-emissions exemption applies to improvement recommendations only.
    The separate periodic reporting obligation under Art. 69(1) retains its own rules. -/
def verifierImprovementReportRequired (lowEmissions outstandingNonconformity
    improvementRecommendation allResolvedAndModificationsSubmittedBeforeDue : Bool) : Bool :=
  !allResolvedAndModificationsSubmittedBeforeDue &&
    (outstandingNonconformity || (improvementRecommendation && !lowEmissions))

/-- Art. 47(3) and Art. 69(4). A still outstanding non-conformity triggers a report
    even for an installation meeting the low-emissions test. -/
theorem nonconformity_requires_report (low recommendation : Bool) :
    verifierImprovementReportRequired low true recommendation false = true := by
  simp [verifierImprovementReportRequired]

/-- Art. 69(1),(4). In a reporting year that is due, the ordinary date is 30 June.
    For the verifier-triggered report use the year of issue of the verification
    report. The authority may set another date in that year up to 30 September. -/
def improvementReportDeadline (dueYear : Nat) (authorityDate : Option Date := none) :
    Option Date := do
  let date := authorityDate.getD ⟨dueYear, 6, 30⟩
  guard (date.Valid ∧ date.year = dueYear ∧ date ≤ (⟨dueYear, 9, 30⟩ : Date))
  return date

/-- Art. 70(1),(2). Status of the annual submission at the applicable Art. 68(1)
    deadline. Verification in this type means verification under Regulation 2018/2067.
    In the verified case any misstatement here was reported by the verifier as
    non-material and uncorrected before the verification report was issued. -/
inductive AnnualSubmission where
  | noTimelyReport | unverified
  | verified (compliesWithMRR : Bool) (uncorrectedNonmaterialMisstatement : Bool)
  deriving Repr

/-- Art. 70(1),(2). An estimate is compulsory in the first three statutory
    cases. With only a non-material misstatement the authority must assess it and
    estimate emissions if appropriate. This decision covers estimation alone. -/
inductive EstimateAction where | required | assessMisstatement | noTrigger deriving DecidableEq, Repr

/-- Art. 70(1),(2). A report can be verified yet non-compliant. The duty under
    paragraph 1 then applies independently of the assessment under paragraph 2. -/
def AnnualSubmission.estimateAction : AnnualSubmission → EstimateAction
  | .noTimelyReport | .unverified | .verified false _ => .required
  | .verified true true => .assessMisstatement
  | .verified true false => .noTrigger

/-- Arts. 68(1) and 70(1),(2). The dated annual submission to be assessed at the
    deadline. Verification is the status of the submitted version; a verified version
    submitted later cannot make an earlier unverified submission timely. -/
structure FiledAnnualReport where
  submitted : Date
  verifiedUnderAVR : Bool
  compliesWithMRR : Bool
  verifierFoundUncorrectedNonmaterialMisstatement : Bool := false
  deriving Repr

/-- Art. 68(1) and Art. 70(1),(2). Assess the report when the statutory or validly
    advanced filing deadline expires. A late verified report triggers the conservative
    estimate rule just as a missing report does. An invalid date is not classified. -/
def estimateAtDeadline (emissionYear : Nat) (requiredEarlier : Option Date)
    (report : Option FiledAnnualReport) : Option EstimateAction := do
  let deadline ← annualReportDeadline emissionYear requiredEarlier
  let some filed := report | return AnnualSubmission.noTimelyReport.estimateAction
  guard filed.submitted.Valid
  if deadline < filed.submitted then return AnnualSubmission.noTimelyReport.estimateAction
  if !filed.verifiedUnderAVR then return AnnualSubmission.unverified.estimateAction
  return (AnnualSubmission.verified filed.compliesWithMRR
    filed.verifierFoundUncorrectedNonmaterialMisstatement).estimateAction

/-- Art. 72(1). Total annual mass for each greenhouse-gas group in kilograms
    of CO2(e), before whole-tonne rounding. PFCs have already been aggregated. -/
structure AnnualGasTotals where
  co2Kg : Nat
  n2oEquivalentKg : Nat
  pfcEquivalentKg : Nat
  deriving Repr

/-- Art. 72(1). Round a nonnegative gas total to the nearest tonne. At exactly
    half a tonne we use the conventional upward tie break. Inputs retain precision
    to one kilogram. The wider significant-digit rule of Art. 72(2) is outside scope. -/
def roundedTonnes (kg : Nat) : Nat := (kg + 500) / 1000

/-- Art. 72(1). Report the sum of *individually rounded* CO2, N2O and PFC totals,
    taking the latter two in CO2 equivalent. A single rounding of the sum can differ. -/
def AnnualGasTotals.reportedTonnes (g : AnnualGasTotals) : Nat :=
  roundedTonnes g.co2Kg + roundedTonnes g.n2oEquivalentKg + roundedTonnes g.pfcEquivalentKg

end EuLaw.Climate.ETSMonitoring
