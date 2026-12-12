import EuLawLean.Climate.FreeAllocation
import EuLawLean.Time.Calendar

/-!
# Commission Delegated Regulation (EU) 2019/331: free allocation to incumbent installations

Sources checked on 12 December 2026: <https://eur-lex.europa.eu/eli/reg_del/2019/331/oj>,
CELLAR 02019R0331-20240101, <https://eur-lex.europa.eu/eli/reg_del/2019/331/2024-01-01/eng>.
Regulation 2024/873 entered into force on publication (4 April 2024) and generally applies
to allocations from 1 January 2024. Its Art. 2 defers specified amendments, including the
changes to Arts. 15 and 16, until allocations from 1 January 2026 for incumbents and new
entrants whose applications were submitted by 31 December 2023. The three corrigenda to the
base act concern other language versions. The English corrigendum to 2024/873 is included.
<https://eur-lex.europa.eu/eli/reg_del/2024/873/oj/eng>
<https://eur-lex.europa.eu/eli/reg_del/2024/873/corrigendum/2024-04-17/oj>

The calculation covers the two allocation periods in 2021-2030. Annual activity data are
assessed quantities in the statutory units for the period and sub-installation. Dates are valid
civil dates. The specific
Annex III formulae, classification and apportionment of heat, fuel and process streams, and
setting of benchmark values are upstream. The result is the intermediate contribution under
Art. 16(2)-(4a), before special deductions, the installation total, rounding and the final award.
The 2026-2030 climate-plan test applies separately to the installation. New entrants, changes in
activity under Implementing Regulation 2019/1842, recovery of conditional allowances and the
additional district-heating allocation have separate rules. COM(2026) 616 and 619 are proposals.

The Commission's Guidance Document 2 on allocation methodologies, §§6.1-6.2, explains the
treatment of pre-start years, zero output and whole-installation shutdowns:
<https://climate.ec.europa.eu/document/download/a4c0cb40-35f9-4705-882d-b55382d03e9a_en>.
-/

namespace EuLaw.Climate.IncumbentAllocation

open EuLaw.Time

/-- Art. 1. The underlying allocation route is a legal classification. -/
inductive Route where
  | stationaryChapterIII | electricityModernisationArt10c | other
  deriving DecidableEq, Repr

/-- Art. 1. The regulation applies from the 2021 allocation period to ordinary Chapter III
    free allocation. Article 10c transitional modernisation is excluded. -/
def inScope (route : Route) (year : Nat) : Bool :=
  route == .stationaryChapterIII && 2021 ≤ year

/-- Art. 27. Decision 2011/278/EU continues to govern allocations for periods before 2021
    even when dealt with after its repeal on 1 January 2021. See C-271/20, Aurubis, paras 79-83,
    <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62020CJ0271>. -/
def predecessorApplies (allocationYear : Nat) : Bool := allocationYear < 2021

/-- Art. 28. Day after publication in OJ L 59 of 27 February 2019. -/
def inForceOn (date : Date) : Bool := decide ((⟨2019, 2, 28⟩ : Date) ≤ date)

/-- Art. 2(1), (14)-(15). Only these two periods have incumbent permit cutoffs in the text. -/
inductive Period where
  | first | second
  deriving DecidableEq, Repr

/-- Art. 2(15). Select the allocation period; later periods are outside this calculation. -/
def periodFor (year : Nat) : Option Period :=
  if year < 2021 then none else if year ≤ 2025 then some .first
  else if year ≤ 2030 then some .second else none

/-- Art. 2(14) and Directive 2003/87/EC Art. 11(1): five calendar years preceding the
    submission year of the national installation list in 2019 or 2024. -/
def Period.baselineStart : Period → Nat
  | .first => 2014
  | .second => 2019

/-- Art. 2(1). A permit obtained on the cutoff is included. -/
def Period.permitCutoff (p : Period) : Date := ⟨p.baselineStart + 5, 6, 30⟩

/-- Art. 15(2). The second constructor records the authority's findings about the data gaps
    giving rise to the verifier's opinion. All three are required for an exception. -/
inductive Assessment where
  | verifiedSatisfactory
  | gaps (exceptional unforeseeable unavoidableWithDueCare : Bool)
  deriving Repr

/-- Art. 15(2). Permission to determine the baseline after assessment of the reports. -/
def Assessment.permitsDetermination : Assessment → Bool
  | .verifiedSatisfactory => true
  | .gaps exceptional unforeseeable unavoidable => exceptional && unforeseeable && unavoidable

/-- Art. 15(3)-(7). Quantities may include fractions of a tonne or terajoule. -/
abbrev Quantity := { amount : Rat // 0 ≤ amount }

/-- Art. 15(7). An operating installation can report zero for one of its sub-installations.
    A full calendar year when the whole installation was idle is a different observation. -/
inductive AnnualObservation where
  | installationIdle
  | operating (subActivity : Quantity)

/-- Arts. 15(2), (7) and 16(2). Lookup is by report year. A missing required report or value
    is distinct from a submitted report recording zero. Only one observation per year is used. -/
structure History where
  normalStart : Date
  assessment : Assessment
  reported : Nat → Option AnnualObservation

/-- Art. 15(3)-(8). Exact median, averaging the two central values for an even sample;
    the original Art. 15 used the arithmetic mean for allocations to incumbents in 2021-2025. -/
def Period.statistic (p : Period) (values : List Rat) : Option Rat := do
  if values.isEmpty then none else
    match p with
    | .first => some (values.sum / values.length)
    | .second =>
      let ordered := values.mergeSort (fun a b => decide (a ≤ b))
      let lower ← ordered[(ordered.length - 1) / 2]?
      let upper ← ordered[ordered.length / 2]?
      return (lower + upper) / 2

/-- Art. 15(7). With under two calendar years of operation in the baseline, use the first
    complete calendar year. Under the original wording, a 1 January start supplied a complete
    calendar year immediately on the full-year reading in Guidance Document 7 (2021), §5.
    In the revised wording the reporting year always follows the
    calendar year of start, including a 1 January start (Guidance Document 7, §5, footnote 23). -/
def Period.firstReportingYear (p : Period) (start : Date) : Nat :=
  if p == .first && start.month == 1 && start.day == 1 then start.year else start.year + 1

/-- Art. 15(7), Commission Guidance Document 2, §6.2. A sub-installation starting after
    1 January of the penultimate baseline year has less than two calendar years in the baseline.
    For the ordinary method, earlier years before first operation are omitted, subsequent zero
    output is included if any part of the installation operated that year. -/
def historicalActivity (p : Period) (h : History) : Option Rat := do
  guard h.assessment.permitsDetermination
  if (⟨p.baselineStart + 3, 1, 1⟩ : Date) < h.normalStart then
    match ← h.reported (p.firstReportingYear h.normalStart) with
    | .installationIdle => return 0
    | .operating level => return level.val
  else
    let years := (List.range 5).map (p.baselineStart + ·)
    let observations ← (years.filter (h.normalStart.year ≤ ·)).mapM h.reported
    p.statistic (observations.filterMap fun
      | .installationIdle => none
      | .operating level => some level.val)

/-- Art. 16(2)(a)-(e). Benchmark values are those for the relevant product, heat or fuel and
    five-year period. Both forms of heat use the heat benchmark. Process emissions have their
    own statutory multiplier. Supply split sub-installations after the Art. 10 attribution. -/
inductive Basis where
  | product (benchmark : Quantity)
  | heat (heatBenchmark : Quantity)
  | districtHeating (heatBenchmark : Quantity)
  | fuel (fuelBenchmark : Quantity)
  | processEmissions

/-- Art. 16(2)(a)-(e). For process emissions the factor changes in 2028, including for
    installations with an unchanged historical activity level. -/
def Basis.rate (year : Nat) : Basis → Rat
  | .product rate | .heat rate | .districtHeating rate | .fuel rate => rate.val
  | .processEmissions => if year < 2028 then 97 / 100 else 91 / 100

/-- Art. 16(3)-(4), Annex V. In the two modelled periods, the district-heating derogation
    preserves the factor 0.3. Other non-exposed sectors phase down to zero in 2030. -/
def Basis.exposurePerMille (basis : Basis) (atRisk : Bool) (year : Nat) : Nat :=
  match basis with
  | .districtHeating _ => 300
  | _ => if atRisk then 1000 else if year ≤ 2026 then 300 else 75 * (2030 - year)

/-- Arts. 1, 2(1), 4, 15 and 16(1). Scope and permit determine incumbent status alongside the
    Annex I or newly opted-in activity. Validity of the application is assessed externally.
    A newly started sub-installation after the cutoff, or a restart after definitive cessation,
    belongs to the new sub-installation procedure (Guidance Document 7, §2). -/
structure Application where
  route : Route
  listedOrOptedInActivity : Bool
  permitObtained : Date
  validApplication : Bool
  restartedAfterCessation : Bool

/-- Arts. 15 and 16(1)-(4a). Exact, unrounded benchmark contribution for one sub-installation.
    Carbon leakage status and production of Annex I CBAM goods are assessed facts. Further
    deductions and adjustments under Art. 16(5)-(9), Arts. 19-21 and Chapter IIIA are separate. -/
def benchmarkContribution (year : Nat) (a : Application) (h : History) (basis : Basis)
    (atRisk servesCBAMGoods : Bool) : Option Rat := do
  let p ← periodFor year
  guard (inScope a.route year && a.listedOrOptedInActivity && a.validApplication &&
    !a.restartedAfterCessation && decide (a.permitObtained ≤ p.permitCutoff) &&
    decide (h.normalStart ≤ p.permitCutoff))
  let level ← historicalActivity p h
  let cbam := if servesCBAMGoods then FreeAllocation.cbamFactor year else 1000
  return level * basis.rate year * basis.exposurePerMille atRisk year * cbam / 1000000

/-- Art. 22b(1). The State determines which installations exceed the reference value,
    using the product's verified 2016-2017 emissions performance and the Commission's reference
    value. Its inclusion on the Commission's list alone cannot supply this finding:
    General Court, T-180/25, Ineos Manufacturing Deutschland, paras 85-93, 2 December 2026,
    <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62025TJ0180>. -/
inductive EmissionAssessment where
  | nonProduct
  | nationalComparison (specificEmissions percentile80 : Quantity)
  | undetermined

/-- Art. 22b(1)-(2). The same reference period (2021-2025) and Art. 16(2)-(5) basis
    are used for each sub-installation's preliminary allocation. -/
structure BenchmarkHistory where
  allocation : Nat
  assessment : EmissionAssessment

/-- Art. 22b(1)-(2). A conclusive, strictly above-threshold product triggers the condition.
    Small sub-installations are excluded individually. A material product with its assessment
    still pending does not establish a negative finding. Include all sub-installations in the
    denominator, including non-product sub-installations. Use the complete assessed allocation record. -/
def climatePlanRequired (units : List BenchmarkHistory) : Option Bool :=
  let total := (units.map BenchmarkHistory.allocation).sum
  let material := units.filter fun u => total < 5 * u.allocation
  let exceeds := material.any fun u => match u.assessment with
    | .nationalComparison actual reference => decide (reference.val < actual.val)
    | _ => false
  let pending := material.any fun u => match u.assessment with
    | .undetermined => true
    | _ => false
  if exceeds then some true else if pending then none else some false

/-- Art. 22b(1), (4) and Directive Art. 10a(1), fifth subparagraph. The plan is for the
    installation's ETS activities. Compliance of its content and format with Implementing
    Regulation 2023/2441 and the result of the separate milestone verification are findings. -/
structure ClimatePlan where
  established : Date
  submitted : Date
  competentAuthorityDeemedCompliant : Bool
  milestonesAndTargetsVerified : Bool

/-- Art. 22b(1)(a)-(c). Establishment by 1 May and submission by 30 May 2024 are separate.
    Where the State uses the Art. 4(1) alternative, the legal filing cutoff is supplied;
    it can be at most one month earlier or later. An invalid cutoff is rejected as input. -/
def climatePlanCompliant (plan : Option ClimatePlan) (filingCutoff : Date) : Option Bool := do
  guard (decide ((⟨2024, 4, 30⟩ : Date) ≤ filingCutoff) &&
    decide (filingCutoff ≤ (⟨2024, 6, 30⟩ : Date)))
  return plan.any fun p =>
    decide (p.established ≤ (⟨2024, 5, 1⟩ : Date)) && decide (p.established ≤ p.submitted) &&
    decide (p.submitted ≤ filingCutoff) && p.competentAuthorityDeemedCompliant &&
    p.milestonesAndTargetsVerified

/-- Art. 22c, with Arts. 22a and 22b(1)-(2). Installation-level conditionality for the second
    allocation period. The energy-audit decision is supplied after its exceptions. Apply this
    factor once to the Art. 16(8) amount. Later recovery under 2019/1842 is outside this test. -/
def conditionality2026 (auditReduction : Bool) (units : List BenchmarkHistory)
    (plan : Option ClimatePlan) (filingCutoff : Date := ⟨2024, 5, 30⟩) : Option Nat := do
  let compliant ← climatePlanCompliant plan filingCutoff
  if auditReduction || compliant then
    return FreeAllocation.Conditionality.factor ⟨auditReduction, false⟩
  let required ← climatePlanRequired units
  return FreeAllocation.Conditionality.factor ⟨false, required⟩

/-- Arts. 1 and 27. For ordinary stationary free allocation the predecessor and the current
    act govern disjoint allocation years, irrespective of the date the authority acts. -/
theorem ordinary_scope_complements_predecessor (year : Nat) :
    inScope .stationaryChapterIII year = !predecessorApplies year := by
  by_cases h : year < 2021
  · simp [inScope, predecessorApplies, h, show ¬2021 ≤ year by omega]
  · simp [inScope, predecessorApplies, h, show 2021 ≤ year by omega]

/-- Art. 15(2). Neither a large sample nor a first-year report cures insufficient verification. -/
theorem no_level_without_assessment (p : Period) (h : History)
    (hbad : h.assessment.permitsDetermination = false) : historicalActivity p h = none := by
  simp [historicalActivity, hbad, guard]

/-- Art. 15(7). For a late start in the second baseline, a missing report for the following
    year prevents determination even if all the ordinary baseline observations are present. -/
theorem late_start_awaits_following_year (h : History)
    (hlate : (⟨2022, 1, 1⟩ : Date) < h.normalStart)
    (hmissing : h.reported (h.normalStart.year + 1) = none) :
    historicalActivity .second h = none := by
  cases ha : h.assessment.permitsDetermination <;>
    simp [historicalActivity, ha, guard, Period.baselineStart, hlate, Period.firstReportingYear,
      hmissing]

/-- Art. 22b(2). Several small high-emitting benchmarks cannot be added together to
    trigger the condition when every sub-installation is at or below 20%. -/
theorem small_units_excluded (units : List BenchmarkHistory)
    (h : ∀ u ∈ units, 5 * u.allocation ≤ (units.map BenchmarkHistory.allocation).sum) :
    climatePlanRequired units = some false := by
  have empty : (units.filter fun u => decide ((units.map BenchmarkHistory.allocation).sum <
      5 * u.allocation)) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro u hu
    simp [Nat.not_lt.mpr (h u hu)]
  simp [climatePlanRequired, empty]

/-- Art. 22c. No collection of product benchmarks and no state of the climate plan can make
    the installation lose a second 20% if it already incurs the audit reduction. -/
theorem no_second_reduction (units : List BenchmarkHistory) (plan : Option ClimatePlan)
    (deadline : Date) (compliant : Bool) (h : climatePlanCompliant plan deadline = some compliant) :
    conditionality2026 true units plan deadline = some 800 := by
  simp [conditionality2026, h, FreeAllocation.Conditionality.factor]

end EuLaw.Climate.IncumbentAllocation
