import EuLawLean.Time.Reg1182_71

/-!
# ETS verification under Implementing Regulation (EU) 2018/2067

[Original act](https://eur-lex.europa.eu/eli/reg_impl/2018/2067/oj/eng);
[consolidation of 22 June 2025, 02018R2067-20250622](https://eur-lex.europa.eu/eli/reg_impl/2018/2067/2025-06-22/eng).
CELLAR records amendments by 2020/2084, 2024/1321 and 2025/1192; the English text incorporates
the two corrigenda to 2024/1321 published on 15 May 2024. The act applied from 1 January 2019.
Art. 2 of [2024/1321](https://eur-lex.europa.eu/eli/reg_impl/2024/1321/oj/eng) delayed specified
amendments to 1 January 2025. Art. 2 of [2025/1192](https://eur-lex.europa.eu/eli/reg_impl/2025/1192/oj/eng)
applies specified data checks and report particulars from 1 January 2025 to emissions occurring
from 1 January 2024. This module applies the current text to verifications under that version.
The separate start dates for ETS2 emissions and non-CO2 aviation effects concern the reporting
period, independently of when allowances must be surrendered.

The model covers materiality bases, findings in ordinary annual emissions verification, selected
site-visit rules, simplified non-CO2 aviation verification and sectoral competence. Facts about
monitoring categories, eligible tools, flights, evidence, accreditation and the verifier's
judgment are supplied for the particular case. Other duties include investigation, correction,
independent review, report contents, notice, exceptional virtual visits and accreditation
procedures. Art. 34a can exceptionally permit a virtual visit but then requires a physical visit
without undue delay. The routine waiver checks below assume no such outstanding duty. Shipping MRV has its own verification regime. There is no penalty or surrender
calculation here.
-/

namespace EuLaw.Climate.ETSVerification

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEnd)

/-- Art. 23(1)-(2), by reference to Art. 19(2) of Regulation 2018/2066. This is the assessed
monitoring category; this year's reported figure does not itself assign a new category. -/
inductive InstallationCategory where
  | A | B | C
  deriving DecidableEq, Repr

/-- Art. 23(1)-(2) and Art. 43p: three distinct sources of annual emissions data. Aircraft are
classified by annual fossil CO2; regulated entities by annual CO2e associated with fuels released
for consumption. Inputs in tonnes may have fractional parts; use non-negative quantities. -/
inductive AnnualSource where
  | installation (category : InstallationCategory)
  | aircraft (annualFossilTonnes : Rat)
  | regulatedEntity (annualReleasedFuelTonnes : Rat)
  deriving Repr

/-- Art. 2(a)-(b): first reporting year for annual emissions under this Regulation. -/
def AnnualSource.firstYear : AnnualSource → Nat
  | .regulatedEntity _ => 2025
  | _ => 2019

/-- Art. 23(1)-(2) and Art. 43p: exactly 500,000 tonnes is in the 5% band for aircraft and
regulated entities. Installation categories A and B have 5%, category C 2%. -/
def AnnualSource.percent : AnnualSource → Nat
  | .installation .C => 2
  | .installation _ => 5
  | .aircraft tonnes | .regulatedEntity tonnes => if tonnes ≤ 500_000 then 5 else 2

/-- Art. 23(4): base for a baseline, new entrant or annual activity level report. The sum for
heat uses imports and production of net measurable heat; the waste-gas sum is the amounts
imported and produced. A product benchmark is assessed separately for each sub-installation. -/
inductive AllocationBasis where
  | installationEmissions (total : Nat)
  | netMeasurableHeat (imported produced : Nat)
  | wasteGas (imported produced : Nat)
  | individualProductActivity (activity : Nat)
  deriving Repr

/-- Art. 23(5)(a)-(f): report-specific comparison for one relevant sub-installation. For
product/process intensity use CO2e per relevant unit of output; for heat/fuel use CO2e per
TJ consumed. A relative benchmark target uses the specific target itself. -/
inductive ClimateBasis where
  | absoluteEmissions | productIntensity | heatIntensity | fuelIntensity | processIntensity
  | specificBenchmarkTarget
  deriving DecidableEq, Repr

/-- Art. 23(1)-(5) and Art. 43p: denominator selection precedes comparison. Each amount and
its errors are expressed in the same exact units, scaled together as needed. Non-CO2 aviation
uses the reported aggregated CO2(e), independently of the aircraft's fossil emissions band. -/
inductive MaterialityBasis where
  | annual (source : AnnualSource) (totalReported : Nat)
  | nonCO2Aviation (totalAggregatedCO2e : Nat)
  | freeAllocation (metric : AllocationBasis)
  | climateNeutrality (metric : ClimateBasis) (relevantValue : Nat)
  deriving Repr

/-- Art. 23 and Art. 43p: the percentage and value to which it is applied. -/
def MaterialityBasis.rateAndBase : MaterialityBasis → Nat × Nat
  | .annual source total => (source.percent, total)
  | .nonCO2Aviation total | .climateNeutrality _ total => (5, total)
  | .freeAllocation (.installationEmissions total) | .freeAllocation (.individualProductActivity total) =>
    (5, total)
  | .freeAllocation (.netMeasurableHeat imports production)
  | .freeAllocation (.wasteGas imports production) => (5, imports + production)

/-- Art. 3(6),(10), Art. 23 and Art. 43p: compare by cross multiplication. The quantitative
criterion is *strictly above* the materiality level, with no rounding of that level. -/
def MaterialityBasis.exceededBy (b : MaterialityBasis) (magnitude : Nat) : Bool :=
  let (rate, base) := b.rateAndBase
  decide (rate * base < 100 * magnitude)

/-- Art. 3(6),(10): equality to the quantitative threshold alone does not exceed it. -/
theorem equality_does_not_exceed (b : MaterialityBasis) (size : Nat)
    (h : b.rateAndBase.1 * b.rateAndBase.2 = 100 * size) : b.exceededBy size = false := by
  unfold MaterialityBasis.exceededBy
  cases hb : b.rateAndBase with
  | mk rate base => simp [hb] at h; simp [h]

/-- Arts. 3(5)-(6), 22(2)-(3) and 43o: an issue resolved before the verification report is
issued, or the remaining magnitude (individual or assessed aggregate) and the verifier's
judgment that its nature/circumstances could affect the authority's treatment of the report.
Permissible measurement uncertainty is excluded. -/
inductive Finding where
  | corrected
  | outstanding (magnitude : Nat) (couldAffectAuthorityTreatment : Bool)
  deriving Repr

/-- Art. 22(3) and Art. 43o(3): materiality can follow from the effect on the authority's
treatment even below the percentage or at equality. -/
def Finding.material (basis : MaterialityBasis) : Finding → Bool
  | .corrected => false
  | .outstanding amount affectsTreatment => basis.exceededBy amount || affectsTreatment

/-- Arts. 22(3) and 43o(3): for distinct uncorrected errors known to act in the same direction
on the same reported value, their magnitudes add. In other cases the verifier assesses the
individual and aggregate impacts and supplies those as findings. Do not pool unrelated metrics. -/
def sameDirectionGroup (openAmounts : List Nat) (couldAffectTreatment : Bool) : Finding :=
  .outstanding openAmounts.sum couldAffectTreatment

/-- Arts. 3(6), 22(3) and 43o(3): a qualifying qualitative finding is material at every
numerical level. -/
theorem treatment_effect_is_material (b : MaterialityBasis) (n : Nat) :
    Finding.material b (.outstanding n true) = true := by simp [Finding.material]

/-- Art. 3(3), Art. 35, Art. 43y and Annex I: capacity must be effective when the report
is issued. A duly authorised natural person is possible under Art. 55(2). -/
inductive Capacity where
  | accreditedLegalPerson | authorisedNaturalPerson | noEffectiveQualification
  deriving DecidableEq, Repr

/-- Art. 35 and Art. 43y: sectoral scope at issuance. For a stationary installation the
input concerns coverage of all relevant activities of this installation under Annex I. -/
structure Credential where
  capacity : Capacity
  coversInstallationActivities : Bool := false
  group12a : Bool := false
  group12b : Bool := false
  group1c : Bool := false
  deriving Repr

/-- Art. 35 and Art. 43y, Annex I: aviation emissions group 12a and ETS2 group 1c are
separate. Holding 12b for non-CO2 effects alone cannot qualify an ordinary aviation verifier. -/
def Credential.mayIssueAnnual (c : Credential) (source : AnnualSource) : Bool :=
  c.capacity != .noEffectiveQualification && match source with
    | .installation _ => c.coversInstallationActivities
    | .aircraft _ => c.group12a
    | .regulatedEntity _ => c.group1c

/-- Art. 35 and Annex I, interpreted by the Commission's
[aviation verification guidance, §§7.3 and 10, Figure 10](https://climate.ec.europa.eu/document/download/d3f1e5e1-d49c-41e9-823f-2f09c1dbc2fd_en?filename=gd_iii_aviation_verification_guidance_en.pdf).
For an ordinary non-CO2 report generated by NEATS or another eligible tool, distinguish the
operator's own flight information, trajectory and aircraft properties from use of its own
aircraft performance, fuel properties, fuel burn or emissions-estimation module. Any of the
latter calls for the complex route, including when mixed with basic flight information. -/
inductive OperatorAviationInputs where
  | flightInformationTrajectoryOrAircraftPropertiesOnly
  | ownPerformanceFuelPropertiesOrEstimationModule
  deriving DecidableEq, Repr

/-- Art. 35, Annex I and Commission aviation guidance, §10: ordinary verification with basic
operator data uses 12a. Complex data/calculations require scope 12b. The scopes are assessed
as actually held at issuance. Art. 33a provides a separate deemed-verification route. -/
def Credential.mayIssueNonCO2 (c : Credential) (inputs : OperatorAviationInputs) : Bool :=
  c.capacity != .noEffectiveQualification && match inputs with
    | .flightInformationTrajectoryOrAircraftPropertiesOnly => c.group12a
    | .ownPerformanceFuelPropertiesOrEstimationModule => c.group12b

/-- Art. 28(a)-(d) and Art. 43s: grounds applicable to ordinary annual emissions review.
Missing data must prevent sufficient evidence, or the appropriate monitoring plan is unapproved
or insufficiently clear, or the party has provided insufficient necessary information. The
verifier may conclude that scope is too limited; an available ground does not compel that finding. -/
inductive ScopeGround where
  | necessaryDataMissing | monitoringPlanNotApproved | planScopeOrClarityInsufficient
  | insufficientInformationProvided
  deriving DecidableEq, Repr

/-- Art. 27(1) and Art. 43r(1): evidence and findings on an ordinary annual emissions report
undergoing verification. Both singleton and relevant combined effects should be supplied. The
reasonable-assurance finding is on freedom from material misstatements. `scopeConclusion` is
an actual finding of limited scope, not the mere existence of a potential ground. -/
structure AnnualReview where
  totalReported : Nat
  assessedFindings : List Finding := []
  reasonableAssurance : Bool
  scopeConclusion : Option ScopeGround := none
  nonconformitiesPreventAssurance : Bool := false
  deriving Repr

/-- Art. 27(1)(b)-(d), Art. 43r(1)(b)-(d): distinguish uncorrected material misstatement,
limited evidence and non-conformities obscuring the data. Multiple reasons may coexist. -/
inductive AdverseReason where
  | uncorrectedMaterialMisstatement | insufficientScope | obstructiveNonconformity
  deriving DecidableEq, Repr

/-- Art. 27(1), Art. 43r(1): an unfinished assessment or a verifier without the necessary
scope gives no final opinion under this model. -/
inductive AnnualResult where
  | outsideReportingPeriod | unauthorisedVerifier | insufficientBasisForOpinion | satisfactory
  | adverse (reasons : List AdverseReason)
  deriving DecidableEq, Repr

/-- Arts. 2, 22-23, 27-28, 35, 43o-43s and 43y: outcome for an annual installation,
aircraft or regulated-entity emissions report undergoing ordinary verification under the current
rules. The reporting-period and verifier checks precede any opinion. Known reasons are returned
together; an incomplete verification lacking assurance cannot yield a satisfactory statement.
Climate-neutrality opinions and deemed verification under other instruments are outside this test. -/
def AnnualReview.assess (r : AnnualReview) (source : AnnualSource) (year : Nat) (verifier : Credential) :
    AnnualResult :=
  if year < source.firstYear then .outsideReportingPeriod
  else if !verifier.mayIssueAnnual source then .unauthorisedVerifier
  else
    let material := r.assessedFindings.any (Finding.material (.annual source r.totalReported))
    let reasons : List AdverseReason :=
      (if material then [.uncorrectedMaterialMisstatement] else []) ++
      (if r.scopeConclusion.isSome && !r.reasonableAssurance then [.insufficientScope] else []) ++
      (if r.nonconformitiesPreventAssurance then [.obstructiveNonconformity] else [])
    if !reasons.isEmpty then .adverse reasons
    else if r.reasonableAssurance then .satisfactory else .insufficientBasisForOpinion

/-- Art. 35 and Art. 43y: no opinion can issue from an unqualified verifier even if the
underlying data are entirely accurate. -/
theorem unqualified_cannot_verify (r : AnnualReview) (s : AnnualSource) (y : Nat)
    (c : Credential) (hy : s.firstYear ≤ y) (hc : c.mayIssueAnnual s = false) :
    r.assess s y c = .unauthorisedVerifier := by
  simp [AnnualReview.assess, Nat.not_lt_of_ge hy, hc]

/-- Art. 33(1)-(2): waiver of an aircraft emissions site visit and waiver of the specifically
listed verification checks have different legal tests. These are permissions, not automatic
waivers. Risk judgments for a visit and for the checks are made separately. -/
structure AviationEmissionsSimplification where
  eligibleSimplifiedToolDeterminesCO2 : Bool
  riskAnalysisConfirmsRemoteAccessToAllData : Bool
  eligibleSimplifiedToolDeterminesFuelUse : Bool
  reportedCO2GeneratedWithoutOperatorInput : Bool
  riskSupportsOmissionOfListedChecks : Bool
  deriving Repr

/-- Art. 33(1): conditions specific to omission of a site visit under this paragraph. The separate
rules in Art. 34b(3)-(4) on virtual versus physical visits are assessed separately below.
Extraordinary circumstances in Art. 34a are outside this aviation test. -/
def AviationEmissionsSimplification.meetsArticle33VisitConditions (a : AviationEmissionsSimplification) : Bool :=
  a.eligibleSimplifiedToolDeterminesCO2 && a.riskAnalysisConfirmsRemoteAccessToAllData

/-- Art. 33(2): whether the verifier may omit Arts. 14, 16, 17(1)-(2) and 18 checks.
Other verification duties continue. -/
def AviationEmissionsSimplification.mayOmitListedChecks (a : AviationEmissionsSimplification) : Bool :=
  a.eligibleSimplifiedToolDeterminesFuelUse && a.reportedCO2GeneratedWithoutOperatorInput &&
    a.riskSupportsOmissionOfListedChecks

/-- Art. 34b(1)-(4): for a site visit that is to be carried out in an ordinary aircraft
emissions or non-CO2 verification, decide whether it may be virtual instead of physical.
Art. 33(1) concerns omission altogether; extraordinary circumstances are governed by Art. 34a.
The Art. 33(2) input is eligibility for simplified verification, irrespective of the verifier's
ultimate decision to omit any checks. The verifier still informs the operator without undue delay. -/
structure AviationVirtualVisit where
  firstReportByThisVerifier : Bool
  noPhysicalVisitInTwoPriorPeriods : Bool
  significantMonitoringPlanChanges : Bool
  previousRegistryStatusOtherThanA : Bool
  eligibleUnderArticle33_2 : Bool
  riskAnalysisSupportsVirtualVisit : Bool
  allRelevantDataAccessibleRemotely : Bool
  measuresReduceRiskForReasonableAssurance : Bool
  deriving Repr

/-- Art. 34b(3)-(4): the simplified-verification exception applies only to the Union Registry
status trigger. First verification, two periods without a physical visit and significant
changes each independently require a physical visit outside Art. 34a. -/
def AviationVirtualVisit.physicalRequired (v : AviationVirtualVisit) : Bool :=
  v.firstReportByThisVerifier || v.noPhysicalVisitInTwoPriorPeriods ||
    v.significantMonitoringPlanChanges || (v.previousRegistryStatusOtherThanA && !v.eligibleUnderArticle33_2)

/-- Art. 34b(1)-(3): availability of the routine virtual visit; notice of the verifier's
decision is a separate duty and this predicate assumes a visit is actually being made. -/
def AviationVirtualVisit.mayConductVirtually (v : AviationVirtualVisit) : Bool :=
  !v.physicalRequired && v.riskAnalysisSupportsVirtualVisit && v.allRelevantDataAccessibleRemotely &&
    v.measuresReduceRiskForReasonableAssurance

/-- Art. 2(c), Art. 33a(1)-(2): for a report in scope, ordinary verification or one of two
deemed-verification routes. The flight consistency check belongs to verification of the CO2
emissions report and concerns flight information in that report and the tool, having regard to
the flights covered by Directive 2003/87/EC and reported by the operator. -/
inductive AviationEffectsRoute where
  | outsideReportingPeriod | ordinaryVerification | deemedVerified | deemedVerifiedWithFlightCrossCheck
  deriving DecidableEq, Repr

/-- Art. 33a: NEATS or a qualifying third-party tool under Art. 56a(7) of 2018/2066 must
populate the report independently of any operator input and without operator amendment.
`relevantFlightTonnes` is annual CO2 from flights other than those in Arts. 28a(1)(a) and
3c(8) of Directive 2003/87/EC. The <3,000 route is only for the 2025/2026 reporting periods.
The Art. 55(1) small-emitter status is independently assessed under 2018/2066. -/
def aviationEffectsRoute (year : Nat) (eligibleTool noOperatorInput unamended smallEmitter : Bool)
    (relevantFlightTonnes : Rat) : AviationEffectsRoute :=
  if year < 2025 then .outsideReportingPeriod
  else if !(eligibleTool && noOperatorInput && unamended) then .ordinaryVerification
  else if smallEmitter || (decide (year ≤ 2026) && decide (relevantFlightTonnes < 3_000))
    then .deemedVerified else .deemedVerifiedWithFlightCrossCheck

/-- Art. 33a(2): once the special period has ended, low emissions on the specified flights
alone cannot dispense with the consistency check for an operator outside the small-emitter route. -/
theorem cross_check_after_2026 (year : Nat) (tonnes : Rat) (h : 2026 < year) :
    aviationEffectsRoute year true true true false tonnes = .deemedVerifiedWithFlightCrossCheck := by
  simp [aviationEffectsRoute, show ¬year < 2025 by omega, Nat.not_le_of_lt h]

/-- Art. 43w(1),(3): for the biomass fraction, the verifier checks the applicable default
or tier 3b with access both to mass-balance records and sustainability/greenhouse-gas-savings
evidence, and to all relevant personnel for interviews. -/
inductive BiomassFraction where
  | defaultValue
  | tier3b (recordsAndSustainabilityEvidence personnelForInterview : Bool)
  | other
  deriving Repr

/-- Art. 43w(1)(c),(3)(d): a tier 3b biomass fraction requires both forms of access. -/
def BiomassFraction.supportsVisitWaiver : BiomassFraction → Bool
  | .defaultValue => true
  | .tier3b evidence personnel => evidence && personnel
  | .other => false

/-- Art. 43w(1)-(3): low-emissions status is assessed under Art. 75n(1) of 2018/2066.
The standard-fuels route requires category A and exclusively standard/equivalent commercial
fuels. The excise route requires category A/B, both the entity and fuel streams within the
specified national energy/excise regimes, and nationally controlled metrology for both.
The scope factor must satisfy Art. 75l(1) (factor 1) or (6) (default) for every fuel stream. -/
structure RegulatedEntityMonitoring where
  lowEmissions : Bool
  categoryAWithOnlyStandardOrEquivalentFuels : Bool
  categoryAOrBWithQualifyingExciseEntityAndStreams : Bool
  defaultEmissionAndUnitConversionFactors : Bool
  biomassFraction : BiomassFraction
  scopeFactorConditionForEveryStream : Bool
  deriving Repr

/-- Art. 43w(1)(b)-(d),(3)(c)-(e): common conditions of the standard-fuel and excise routes. -/
private def RegulatedEntityMonitoring.commonFactors (m : RegulatedEntityMonitoring) : Bool :=
  m.defaultEmissionAndUnitConversionFactors && m.biomassFraction.supportsVisitWaiver &&
    m.scopeFactorConditionForEveryStream

/-- Art. 43w(3): the excise route, including the factor conditions. It also enters the separate
first-verification exception under Art. 43x(4). -/
def RegulatedEntityMonitoring.exciseVisitRoute (m : RegulatedEntityMonitoring) : Bool :=
  m.categoryAOrBWithQualifyingExciseEntityAndStreams && m.commonFactors

/-- Art. 43w: monitoring conditions for a waiver on any one of the three routes. -/
def RegulatedEntityMonitoring.meetsVisitConditions (m : RegulatedEntityMonitoring) : Bool :=
  m.lowEmissions || (m.categoryAWithOnlyStandardOrEquivalentFuels && m.commonFactors) ||
    m.exciseVisitRoute

/-- Art. 43x(2)-(3): a verifier may forgo the checks on the methodology for released fuel
amounts during the 2025 and 2026 reporting periods. The entity must give access to the
underlying evidence for the cross-check. The waiver concerns methodology checks alone. -/
structure ReleasedFuelChecks where
  usesArticle75j1aMethod : Bool
  independentEvidenceConfirmsReportedQuantities : Bool
  unchangedExciseSystemQuantities : Bool
  accessToEvidence : Bool
  riskAnalysisSupportsWaiver : Bool
  verifierDecidedToWaive : Bool
  deriving Repr

/-- Art. 43x(2)-(4): whether the verifier has exercised an available methodology waiver. -/
def ReleasedFuelChecks.effectiveWaiver (c : ReleasedFuelChecks) (year : Nat) : Bool :=
  decide (2025 ≤ year ∧ year ≤ 2026) && c.usesArticle75j1aMethod &&
    (c.independentEvidenceConfirmsReportedQuantities || c.unchangedExciseSystemQuantities) &&
    c.accessToEvidence && c.riskAnalysisSupportsWaiver && c.verifierDecidedToWaive

/-- Art. 43v(5)-(6): state of the authority's approval at the assessment date. The silence
route starts on receipt of an application with the risk analysis and all three required
pieces of evidence under paragraph 5. The supplied holidays are those applicable to the
competent authority under Regulation 1182/71. -/
inductive VisitApproval where
  | noCompleteApplication | approved | refused | silenceSinceCompleteApplication (received : Date)
  deriving Repr

/-- Art. 43v(6), Reg. 1182/71 Art. 3: silence counts only after the last day has elapsed. -/
def VisitApproval.effective (a : VisitApproval) (holidays : List Date) (asOf : Date) : Bool :=
  match a with
  | .approved => true
  | .silenceSinceCompleteApplication received =>
    decide (periodEnd holidays received (.months 2) < asOf.toDays)
  | .noCompleteApplication | .refused => false

/-- Art. 43v(7) and Art. 43x(4)-(5): the first verification by this verifier normally needs a
visit, even if a different verifier previously visited. The low-emissions and qualifying excise
exceptions excuse only that ground. The two-period trigger concerns two preceding applicable
reporting periods, so pre-ETS2 years do not themselves create missed visits. See the
[Commission ETS2 verification guidance, §3.2.7](https://climate.ec.europa.eu/document/download/49772f68-3432-40c6-800c-7915b610e825_en?filename=policy_ets_ets2_gd_accreditation_verification_en.pdf)
on first- and second-year waivers. These ordinary cases exclude exceptional Art. 34a visits
and their mandatory physical follow-up. -/
structure RegulatedEntityVisit where
  monitoring : RegulatedEntityMonitoring
  fuelChecks : ReleasedFuelChecks
  firstVerificationByThisVerifier : Bool
  noVisitInTwoApplicablePriorPeriods : Bool
  significantMonitoringPlanChanges : Bool
  riskAnalysisSupportsWaiver : Bool
  allRelevantDataAccessibleRemotely : Bool
  verifierDecidedToWaiveVisit : Bool
  deriving Repr

/-- Art. 43v(7) and Art. 43x(4)-(5): does any applicable mandatory ground remain? -/
def RegulatedEntityVisit.visitMandatory (v : RegulatedEntityVisit) (year : Nat) : Bool :=
  let firstTimeException := v.monitoring.lowEmissions ||
    (v.monitoring.exciseVisitRoute && v.fuelChecks.effectiveWaiver year)
  v.noVisitInTwoApplicablePriorPeriods || v.significantMonitoringPlanChanges ||
    (v.firstVerificationByThisVerifier && !firstTimeException)

/-- Art. 2(b), Arts. 43v(4)-(7), 43w and 43x: can an ETS2 verifier's decision to omit the
ordinary site visit take effect? Approval is unnecessary for a low-emissions entity. For
other entities a timely refusal cannot be replaced by deemed approval. Notice to the entity
without undue delay and visits to any necessary additional locations are separate duties. -/
def RegulatedEntityVisit.mayOmitSiteVisit (v : RegulatedEntityVisit) (year : Nat)
    (approval : VisitApproval) (holidays : List Date) (asOf : Date) : Bool :=
  decide (2025 ≤ year) && v.verifierDecidedToWaiveVisit && v.riskAnalysisSupportsWaiver &&
    v.allRelevantDataAccessibleRemotely && v.monitoring.meetsVisitConditions &&
    !v.visitMandatory year && (v.monitoring.lowEmissions || approval.effective holidays asOf)

/-- Art. 43v(7)(c) and Art. 43x(4)-(5): a low-emissions or excise-method exemption from a *first* site visit cannot excuse a
visit required because of significant changes to the monitoring plan. -/
theorem plan_change_requires_visit (v : RegulatedEntityVisit) (year : Nat)
    (h : v.significantMonitoringPlanChanges = true) : v.visitMandatory year = true := by
  simp [RegulatedEntityVisit.visitMandatory, h]

end EuLaw.Climate.ETSVerification
