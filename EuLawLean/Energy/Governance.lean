import EuLawLean.Time.Reg1182_71

/-!
# Energy Union governance and trans-European energy infrastructure

## Part A: Regulation (EU) 2018/1999 (Governance of the Energy Union and Climate Action)

Source: OJ L 328, 21.12.2018, p. 1, consolidated version 02018R1999-20231120,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02018R1999-20231120>.
Amended by Decision (EU) 2019/504, Regulation (EU) 2021/1119 (European Climate Law),
Regulations (EU) 2023/839 (LULUCF) and 2023/857 (Effort Sharing) and Directive (EU) 2023/2413
(RED III, which rewrote Art. 4(a)(2) and Art. 5(2)). No amendment was adopted in 2024-2026.
Pending: the Commission consulted on a revision from 18 December 2025 to 12 March 2026 and
announced a proposal for the fourth quarter of 2026 (simplification of planning and reporting);
it is not modelled.

Modelled:
* Arts. 3, 9, 14: the ten-year NECP cycle (drafts, final plans, draft updates and updates), with
  the 2023/2024 update round; Art. 9(2): Commission recommendations six months before the final
  deadline; Art. 14(3): the update may only keep or raise ambition.
* Art. 15: long-term strategies (30-year perspective, cycle 2020, 2029, 2039, ...).
* Art. 17: biennial integrated progress reports from 15 March 2023; Art. 29: Commission
  assessment by 31 October 2021 and every two years; Art. 26: annual reporting dates.
* Art. 4(a)(2): the indicative renewable trajectory and its reference points (18 % by 2022,
  43 % by 2025, 65 % by 2027 of the increase from the binding 2020 target to the 2030
  contribution); Art. 5(2): contributions must add up to the Union target.
* Art. 32: gap-filling (additional measures within one year, explanation in the next progress
  report, baseline share Art. 32(4)); Arts. 31, 32 and 34: when the Commission shall or may issue
  recommendations, and when the Member State must answer them.
* Annex II: weights of the indicative formula for national renewable contributions.

Shares are in basis points (1 % = 100). Reference points are rounded up (the trajectory must reach
"at least" the stated fraction of the increase).

## Part B: Regulation (EU) 2022/869 (TEN-E)

Source: OJ L 152, 3.6.2022, p. 45, consolidated version 02022R0869-20260429,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02022R0869-20260429>.
Amended by Delegated Regulation (EU) 2024/1041 (first Union list), Regulation (EU) 2024/1789
(hydrogen and decarbonised gas markets: ENNOH), Regulation (EU) 2024/1991 (Nature Restoration)
and Delegated Regulation (EU) 2026/764 (second Union list, adopted 1 December 2025, OJ L of
9.4.2026, in force 29 April 2026). Pending: the European Grids Package TEN-E revision proposed on
10 December 2025, provisional agreement of 2 December 2026, not yet adopted; not modelled.

Modelled:
* Annex I: the 11 priority corridors and 3 thematic areas, with the Member States concerned.
* Annex II categories; Art. 4 general criteria for PCIs and PMIs; Annex IV(1) thresholds for a
  significant cross-border impact.
* Art. 3(4): Union list every two years, first by 30 November 2023; Art. 20(2), (6): delegation
  period and objection period.
* Art. 5(7): consequences of delayed commissioning (24 months, 2 months, 26 months).
* Art. 10: permit granting (pre-application 24 months indicative, statutory at most 18 months,
  together at most 42 months = 3.5 years, extension at most 9 months, or 6 months with a separate
  route determination), acknowledgement of the notification within three months.
* Art. 16: cross-border cost allocation (investment request within 36 months of construction,
  NRA decision within 6 months, else ACER within 3 + 2 months; allocations sum to the costs).
* Art. 18: eligibility for CEF assistance (Reg 2021/1153): studies, financial instruments and
  grants for works; Arts. 24 and 31: Cyprus and Malta, hydrogen blending, both ending financial
  eligibility on 31 December 2027; Art. 32(3): transition from Reg 347/2013 (spent).
-/

namespace EuLaw.Energy.Governance

open EuLaw.Time

/-! ## Part A: Regulation (EU) 2018/1999 -/

/-- The five dimensions of the Energy Union (Art. 1(2), Art. 4). -/
inductive Dimension where
  | decarbonisation
  | energyEfficiency
  | energySecurity
  | internalMarket
  | researchInnovation
  deriving DecidableEq, Repr

/-- Art. 3(1): deadline for the `k`-th integrated national energy and climate plan (k = 0 is the
    2021-2030 plan): 31 December 2019, then 1 January 2029 and every ten years thereafter. -/
def planDeadline : Nat → Date
  | 0 => ⟨2019, 12, 31⟩
  | k + 1 => ⟨2029 + 10 * k, 1, 1⟩

/-- Art. 3(1): the `k`-th plan covers the ten years starting in 2021 + 10k. -/
def planFirstYear (k : Nat) : Nat := 2021 + 10 * k

/-- Art. 9(1): deadline for the draft of the `k`-th plan: 31 December 2018, then 1 January 2028
    and every ten years thereafter. -/
def draftDeadline : Nat → Date
  | 0 => ⟨2018, 12, 31⟩
  | k + 1 => ⟨2028 + 10 * k, 1, 1⟩

/-- Art. 14(1): deadline for the draft update of the `k`-th plan: 30 June 2023, then 1 January
    2033 and every ten years thereafter. -/
def draftUpdateDeadline : Nat → Date
  | 0 => ⟨2023, 6, 30⟩
  | k + 1 => ⟨2033 + 10 * k, 1, 1⟩

/-- Art. 14(2): deadline for the update of the `k`-th plan: 30 June 2024, then 1 January 2034
    and every ten years thereafter. -/
def updateDeadline : Nat → Date
  | 0 => ⟨2024, 6, 30⟩
  | k + 1 => ⟨2034 + 10 * k, 1, 1⟩

/-- Art. 15(1): deadline for the `k`-th long-term strategy: 1 January 2020, then 1 January 2029
    and every ten years thereafter. -/
def strategyDeadline : Nat → Date
  | 0 => ⟨2020, 1, 1⟩
  | k + 1 => ⟨2029 + 10 * k, 1, 1⟩

/-- Art. 15(1): a long-term strategy has a 30-year perspective. -/
def strategyHorizonYears : Nat := 30

/-- Art. 15(1): Member States should, where necessary, update the strategies every five years. -/
def strategyUpdateYears : Nat := 5

/-- The same date `n` months earlier (day capped at the length of the month). Used for
    "no later than six months before" in Art. 9(2); retroactive periods are outside 1182/71
    Art. 3(4), so no shift to a working day. -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-- Art. 9(2): the Commission may issue recommendations on the draft `k`-th plan no later than
    six months before the deadline for the final plan. -/
def draftRecommendationDeadline (k : Nat) : Date := monthsBefore (planDeadline k) 6

/-- Art. 14(6) with Art. 9(2): recommendations on the draft update no later than six months
    before the deadline for the update. -/
def updateRecommendationDeadline (k : Nat) : Date := monthsBefore (updateDeadline k) 6

/-- Art. 17(1): an integrated progress report is due on 15 March of year `y` iff `y` is 2023 or
    a later year at an even distance (every two years). -/
def isProgressReportYear (y : Nat) : Bool := 2023 ≤ y && (y - 2023) % 2 == 0

/-- Art. 17(1): the `k`-th progress report deadline. -/
def progressReportDeadline (k : Nat) : Date := ⟨2023 + 2 * k, 3, 15⟩

/-- Art. 29(1): the Commission assesses progress by 31 October of 2021 and every two years. -/
def isAssessmentYear (y : Nat) : Bool := 2021 ≤ y && (y - 2021) % 2 == 0

/-- Art. 29(1): the `k`-th Commission assessment deadline. -/
def assessmentDeadline (k : Nat) : Date := ⟨2021 + 2 * k, 10, 31⟩

/-- Art. 26: annual reporting duties of Member States in year X (dates in that year). -/
inductive AnnualReport where
  /-- Art. 26(3): preliminary greenhouse gas inventory data, 15 January (from 2023). -/
  | preliminaryInventory
  /-- Art. 26(3): final inventory data and national inventory report, 15 March (from 2023). -/
  | finalInventory
  /-- Art. 26(1): oil stocks and offshore safety information, 15 March (from 2021). -/
  | stocksAndOffshore
  /-- Art. 26(2): approximated inventories for year X-1, 31 July (from 2021). -/
  | approximatedInventory
  deriving DecidableEq, Repr

/-- Art. 26: the due date of an annual report in year `x`. -/
def AnnualReport.due (r : AnnualReport) (x : Nat) : Date :=
  match r with
  | .preliminaryInventory => ⟨x, 1, 15⟩
  | .finalInventory => ⟨x, 3, 15⟩
  | .stocksAndOffshore => ⟨x, 3, 15⟩
  | .approximatedInventory => ⟨x, 7, 31⟩

/-- Art. 26: first year of each annual report. -/
def AnnualReport.firstYear : AnnualReport → Nat
  | .preliminaryInventory | .finalInventory => 2023
  | .stocksAndOffshore | .approximatedInventory => 2021

/-- Art. 26: whether report `r` is due in year `x`. -/
def AnnualReport.dueIn (r : AnnualReport) (x : Nat) : Bool := r.firstYear ≤ x

/-! ### Update ratchet (Art. 14(3)) -/

/-- Art. 14(3): a quantified objective is expressed so that a higher number means more
    ambition. An update may modify it only to keep or raise ambition (the GHG objectives of
    Art. 4(a)(1) "to reflect an increased ambition", the renewable and efficiency contributions of
    Art. 4(a)(2) and (b) "equal or increased"); a modification lowering it is not allowed. -/
def updateAdmissible (old new : Nat) : Bool := old ≤ new

/-! ### Renewable trajectory (Art. 4(a)(2)) -/

/-- Art. 4(a)(2): the reference years of the indicative trajectory and the fraction (in %) of
    the increase between the 2020 target and the 2030 contribution to be reached by then. -/
def referenceFraction : Nat → Option Nat
  | 2022 => some 18
  | 2025 => some 43
  | 2027 => some 65
  | 2030 => some 100
  | _ => none

/-- Ceiling division. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Art. 4(a)(2): national reference point, in basis points, for a Member State with binding 2020
    target `t2020` and 2030 contribution `c2030`, at fraction `pct` of the increase (rounded up).
    If the contribution is below the 2020 target there is no increase (truncated subtraction). -/
def referencePoint (t2020 c2030 pct : Nat) : Nat := t2020 + ceilDiv (pct * (c2030 - t2020)) 100

/-- The reference point in a reference year, if `y` is one. -/
def referencePointIn (t2020 c2030 y : Nat) : Option Nat :=
  (referenceFraction y).map (referencePoint t2020 c2030)

/-- Art. 4(a)(2): an indicative trajectory (share by year, in basis points) meets all reference
    points and reaches at least the 2030 contribution. -/
def trajectoryOk (t2020 c2030 : Nat) (traj : Nat → Nat) : Bool :=
  [2022, 2025, 2027, 2030].all fun y =>
    match referencePointIn t2020 c2030 y with
    | some r => r ≤ traj y
    | none => true

/-- Art. 4(a)(2) second subparagraph: if the Member State expects to surpass its 2020 target,
    the trajectory may start at the projected level. -/
def trajectoryStart (t2020 projected : Nat) : Nat := max t2020 projected

/-- Art. 3(1) of Directive (EU) 2018/2001 as amended by Directive (EU) 2023/2413: the Union's
    binding 2030 renewable target, 42.5 % (basis points). -/
def unionTarget2030 : Nat := 4250

/-- The Union's 2020 renewable target, 20 % (Directive 2009/28/EC). -/
def unionTarget2020 : Nat := 2000

/-- Art. 5(2): Member States collectively ensure that the sum of their contributions amounts to
    at least the Union's binding target. Contributions are weighted shares (basis points times
    weight) and the target is scaled by the total weight; we model the plain condition. -/
def contributionsSufficient (weightedSum totalWeight : Nat) : Bool :=
  unionTarget2030 * totalWeight ≤ weightedSum

/-! ### Annex II formula -/

/-- Annex II: the components of the indicative formula, besides the 2020 target. -/
inductive Component where
  | flat
  | gdp
  | potential
  | interconnection
  deriving DecidableEq, Repr

/-- Annex II points 2-5: the share (in %) of the Union increase 2020-2030 covered by each
    component across all Member States. -/
def Component.share : Component → Nat
  | .flat => 30
  | .gdp => 30
  | .potential => 30
  | .interconnection => 10

/-- Annex II points 3 and 5: the GDP per capita index and the interconnection index are capped
    at 150 % of the Union average for each Member State. -/
def cappedIndex (c : Component) (idx : Nat) : Nat :=
  match c with
  | .gdp | .interconnection => min idx 150
  | _ => idx

/-- Annex II: the part (basis points) of the Union increase covered by a component, rounded
    down. -/
def componentPart (c : Component) : Nat := c.share * (unionTarget2030 - unionTarget2020) / 100

/-! ### Insufficient progress and gap-filling (Art. 32) -/

/-- Art. 32(3) points (a) to (e): kinds of additional measures to cover the gap. -/
inductive GapMeasure where
  | nationalDeployment
  | heatingCoolingShare
  | transportShare
  | financingMechanismPayment
  | cooperationMechanisms
  deriving DecidableEq, Repr

/-- Art. 32(3), (5): the gap (basis points) between the national reference point in year `y`
    and the actual share; zero if met or if `y` is not a reference year (2022, 2025, 2027). -/
def referenceGap (t2020 c2030 y actual : Nat) : Nat :=
  if y = 2022 ∨ y = 2025 ∨ y = 2027 then
    match referencePointIn t2020 c2030 y with
    | some r => r - actual
    | none => 0
  else 0

/-- Art. 32(4): the gap to the baseline share (the 2020 national target) from 2021. -/
def baselineGap (t2020 y actual : Nat) : Nat := if 2021 ≤ y then t2020 - actual else 0

/-- Art. 32(3) and (4): additional measures must be implemented within one year following the
    reception of the Commission's assessment (Art. 32(3)) or the shortfall (Art. 32(4)); a period
    in years under Reg 1182/71. -/
def gapMeasuresDeadline (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.years 1)

/-- Art. 32(5), Art. 17(1): the first progress report due strictly after day `d`: 15 March of
    the first odd year from 2023 whose date is after `d`. -/
def nextProgressReport (d : Date) : Date :=
  let y := max 2023 d.year
  let y := if (y - 2023) % 2 == 0 then y else y + 1
  if d < (⟨y, 3, 15⟩ : Date) then ⟨y, 3, 15⟩ else ⟨y + 2, 3, 15⟩

/-! ### Commission recommendations (Arts. 31, 32, 34) -/

/-- Whether the Commission must or may act. -/
inductive Duty where
  | shall
  | may
  deriving DecidableEq, Repr

/-- Art. 31(1): on insufficient ambition of draft plans or draft updates, the Commission shall
    issue recommendations as regards renewable energy and may do so for the other objectives. -/
def ambitionRecommendation (renewables : Bool) : Duty := if renewables then .shall else .may

/-- Art. 32(1): insufficient progress of a Member State: recommendations are mandatory.
    Art. 32(2): risk at Union level: recommendations to all Member States are optional. -/
def progressRecommendation (unionLevel : Bool) : Duty := if unionLevel then .may else .shall

/-- Art. 34(2)(b): the Member State sets out how it took due account of a recommendation in its
    progress report "made in the year following the year the recommendation was issued". -/
def answerYear (recommendationYear : Nat) : Nat := recommendationYear + 1

/-! ## Part B: Regulation (EU) 2022/869 (TEN-E) -/

/-- Annex I: priority corridors (1) to (11) and thematic areas (12) to (14). -/
inductive Priority where
  | nsiWestElectricity
  | nsiEastElectricity
  | bemipElectricity
  | northernSeasOffshore
  | bemipOffshore
  | southWestOffshore
  | southEastOffshore
  | atlanticOffshore
  | hydrogenWest
  | hydrogenEast
  | bemipHydrogen
  | smartElectricityGrids
  | carbonDioxideNetwork
  | smartGasGrids
  deriving DecidableEq, Repr

namespace Priority

/-- Annex I, all priorities in order. -/
def all : List Priority :=
  [nsiWestElectricity, nsiEastElectricity, bemipElectricity, northernSeasOffshore, bemipOffshore,
   southWestOffshore, southEastOffshore, atlanticOffshore, hydrogenWest, hydrogenEast,
   bemipHydrogen, smartElectricityGrids, carbonDioxideNetwork, smartGasGrids]

/-- Annex I points 1 to 3 are corridors, point 4 lists thematic areas. -/
def isThematicArea : Priority → Bool
  | smartElectricityGrids | carbonDioxideNetwork | smartGasGrids => true
  | _ => false

/-- The 27 Member States (Greece as `EL`). -/
def allMemberStates : List String :=
  ["BE", "BG", "CZ", "DK", "DE", "EE", "IE", "EL", "ES", "FR", "HR", "IT", "CY", "LV", "LT",
   "LU", "HU", "MT", "NL", "AT", "PL", "PT", "RO", "SI", "SK", "FI", "SE"]

/-- The BEMIP Member States (Annex I points 3, 5, 11). -/
def bemip : List String := ["DK", "DE", "EE", "LV", "LT", "PL", "FI", "SE"]

/-- Annex I: Member States concerned. Thematic areas concern all Member States. -/
def memberStates : Priority → List String
  | nsiWestElectricity => ["BE", "DK", "DE", "IE", "ES", "FR", "IT", "LU", "MT", "NL", "AT", "PT"]
  | nsiEastElectricity =>
      ["BG", "CZ", "DE", "HR", "EL", "CY", "IT", "HU", "AT", "PL", "RO", "SI", "SK"]
  | bemipElectricity => bemip
  | northernSeasOffshore => ["BE", "DK", "DE", "IE", "FR", "LU", "NL", "SE"]
  | bemipOffshore => bemip
  | southWestOffshore => ["EL", "ES", "FR", "IT", "MT", "PT"]
  | southEastOffshore => ["BG", "HR", "EL", "IT", "CY", "RO", "SI"]
  | atlanticOffshore => ["IE", "ES", "FR", "PT"]
  | hydrogenWest =>
      ["BE", "CZ", "DK", "DE", "IE", "ES", "FR", "IT", "LU", "MT", "NL", "AT", "PT"]
  | hydrogenEast =>
      ["BG", "CZ", "DE", "EL", "HR", "IT", "CY", "HU", "AT", "PL", "RO", "SI", "SK"]
  | bemipHydrogen => bemip
  | smartElectricityGrids | carbonDioxideNetwork | smartGasGrids => allMemberStates

end Priority

/-- Annex II: energy infrastructure categories. -/
inductive Category where
  /-- 1(a): transmission lines (overhead 220 kV or more) and cables. -/
  | elecTransmission
  /-- 1(b): infrastructure for offshore renewable electricity. -/
  | elecOffshore
  /-- 1(c): electricity storage. -/
  | elecStorage
  /-- 1(d): equipment essential for 1(a) to (c). -/
  | elecEquipment
  /-- 1(e): smart electricity grids. -/
  | smartElecGrid
  /-- 1(f): hybrid interconnector and offshore grid. -/
  | offshoreGrid
  /-- 2: smart gas grids. -/
  | smartGasGrid
  /-- 3: hydrogen (pipelines, storage, reception, equipment, TEN-T refuelling). -/
  | hydrogen
  /-- 4: electrolysers of at least 50 MW. -/
  | electrolyser
  /-- 5: carbon dioxide transport and storage. -/
  | carbonDioxide
  deriving DecidableEq, Repr

namespace Category

/-- Categories in Annex II point (1)(a), (b), (c), (d) and (f) (Arts. 3(6), 16(1), 18(2)). -/
def isCoreElectricity : Category → Bool
  | elecTransmission | elecOffshore | elecStorage | elecEquipment | offshoreGrid => true
  | _ => false

end Category

/-! ### Significant cross-border impact (Annex IV(1)) -/

/-- Facts about a project relevant to Annex IV(1). Capacities in MW, energies in GWh/year,
    percentages as whole numbers. -/
structure ProjectFacts where
  category : Category
  /-- Member States involved (promoters, operators or beneficiaries, as the point requires). -/
  memberStates : Nat
  /-- Increase of cross-border transfer capacity (electricity, MW). -/
  capacityIncreaseMW : Nat := 0
  /-- Decreases energy isolation of non-interconnected systems. -/
  decreasesIsolation : Bool := false
  /-- Installed capacity (storage, electrolysers, offshore generation sites; MW). -/
  installedMW : Nat := 0
  /-- Net annual electricity generation from storage (GWh/year). -/
  storageGWh : Nat := 0
  /-- Smart electricity grids: users involved, consumption area (GWh/year), variable RES %. -/
  users : Nat := 0
  consumptionGWh : Nat := 0
  variableRESPercent : Nat := 0
  /-- Hydrogen: enables transmission across the border. -/
  enablesCrossBorder : Bool := false
  /-- Hydrogen: increase of existing cross-border capacity, %. -/
  capacityIncreasePercent : Nat := 0
  deriving Repr

/-- Annex IV(1)(c): count of the four smart grid criteria met. -/
def smartGridCriteria (p : ProjectFacts) : Nat :=
  (if 50000 ≤ p.users then 1 else 0) + (if 300 ≤ p.consumptionGWh then 1 else 0) +
  (if 20 ≤ p.variableRESPercent then 1 else 0) + (if p.decreasesIsolation then 1 else 0)

/-- Annex IV(1): significant cross-border impact of a project on the territory of one Member
    State (supporting facts such as plans and cooperation proof are assumed). -/
def significantCrossBorderImpact (p : ProjectFacts) : Bool :=
  match p.category with
  | .elecTransmission | .elecEquipment =>
      500 ≤ p.capacityIncreaseMW || (p.decreasesIsolation && 200 ≤ p.capacityIncreaseMW)
  | .elecStorage => 225 ≤ p.installedMW && 250 ≤ p.storageGWh
  | .smartElecGrid => 2 ≤ p.memberStates && 2 ≤ smartGridCriteria p
  | .hydrogen => p.enablesCrossBorder || 10 ≤ p.capacityIncreasePercent
  | .electrolyser => 50 ≤ p.installedMW && 2 ≤ p.memberStates
  | .smartGasGrid => 2 ≤ p.memberStates
  | .elecOffshore | .offshoreGrid => 500 ≤ p.installedMW
  | .carbonDioxide => 2 ≤ p.memberStates

/-- Art. 4(1): general criteria for a project of common interest. -/
structure PCICandidate where
  /-- (a) necessary for at least one priority corridor or area. -/
  priorities : List Priority
  /-- (b) benefits and costs (present values, EUR million). -/
  benefits : Nat
  costs : Nat
  /-- (c)(i) crosses the border of two or more Member States (directly or via a third country). -/
  crossesBorder : Bool
  facts : ProjectFacts

/-- Art. 4(1): a project qualifies as a PCI. -/
def PCICandidate.eligible (p : PCICandidate) : Bool :=
  !p.priorities.isEmpty && p.costs < p.benefits &&
  (p.crossesBorder || significantCrossBorderImpact p.facts)

/-- Art. 4(2): general criteria for a project of mutual interest (with a third country). -/
structure PMICandidate where
  contributesToObjectives : Bool
  /-- (b) benefits at Union level and costs within the Union. -/
  unionBenefits : Nat
  unionCosts : Nat
  /-- (c) located in at least one Member State and one third country. -/
  memberStates : Nat
  thirdCountries : Nat
  significantImpact : Bool
  /-- (d) in line with Directives 2009/73 and 2019/944 where relevant. -/
  inLineWithDirectives : Bool
  /-- (e) high level of policy convergence. -/
  convergence : Bool
  /-- (f) third country supports priority status and accelerated timeline. -/
  thirdCountrySupport : Bool

/-- Art. 4(2): a project qualifies as a PMI. -/
def PMICandidate.eligible (p : PMICandidate) : Bool :=
  p.contributesToObjectives && p.unionCosts < p.unionBenefits && 1 ≤ p.memberStates &&
  1 ≤ p.thirdCountries && p.significantImpact && p.inLineWithDirectives && p.convergence &&
  p.thirdCountrySupport

/-! ### Union list (Arts. 3(4), 20) -/

/-- Art. 3(4): the Union list is established every two years; the first by 30 November 2023
    (Delegated Regulation 2024/1041, adopted 28 November 2023), the second by Delegated
    Regulation 2026/764 (adopted 1 December 2025). The `k`-th list is due in year 2023 + 2k. -/
def unionListYear (k : Nat) : Nat := 2023 + 2 * k

/-- Art. 3(4): first Union list deadline. -/
def firstUnionListDeadline : Date := ⟨2023, 11, 30⟩

/-- Art. 20(2): the delegation runs for seven years from 23 June 2022, tacitly extended. -/
def delegationEnd : Date := ⟨2029, 6, 23⟩

/-- Art. 20(6): objection period of two months, extendable by two months. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ### Delayed commissioning (Art. 5(7)) -/

/-- Art. 5(7): steps available for a project whose commissioning is delayed (other than for
    overriding reasons beyond the promoter's control), given months of delay and whether the NRA
    measures of point (a) apply and whether a third party has been chosen. -/
inductive DelayStep where
  /-- (a) the NRA ensures the investment is carried out. -/
  | nraEnsuresInvestment
  /-- (b) the promoter must choose a third party within 24 months of the planned date. -/
  | promoterChoosesThirdParty
  /-- (c) the Member State (or NRA) may designate a third party within two further months. -/
  | memberStateDesignates
  /-- No step yet open. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 5(7)(a) to (c): the step open after `months` of delay. -/
def delayStep (nraMeasuresApply : Bool) (thirdPartyChosen : Bool) (months : Nat) : DelayStep :=
  if nraMeasuresApply then .nraEnsuresInvestment
  else if months ≤ 24 then .promoterChoosesThirdParty
  else if !thirdPartyChosen && months ≤ 26 then .memberStateDesignates
  else .none

/-- Art. 5(7)(d): the Commission may launch an open call when the delay exceeds 26 months. -/
def commissionCallPossible (months : Nat) : Bool := 26 < months

/-! ### Permit granting (Art. 10) -/

/-- Art. 10(1)(a): indicative duration of the pre-application procedure, months. -/
def preApplicationMonths : Nat := 24

/-- Art. 10(1)(b): maximum duration of the statutory permit granting procedure, months. -/
def statutoryMonths : Nat := 18

/-- Art. 10(2): maximum combined duration, months (3.5 years). -/
def combinedMonths : Nat := 42

/-- Art. 10(2), (5): maximum extension other than in exceptional circumstances: nine months, or
    six months where a separate route or location decision (six months) is needed. -/
def maxExtensionMonths (separateRouteDecision : Bool) : Nat :=
  if separateRouteDecision then 6 else 9

/-- Art. 10(3): the authority acknowledges or rejects the notification within three months. -/
def acknowledgementMonths : Nat := 3

/-- Art. 10(6)(a): scope of the application file determined within six months of notification. -/
def scopeMonths : Nat := 6

/-- Art. 10(7) last subparagraph: acceptance of the application within three months of the
    missing information. -/
def acceptanceMonths : Nat := 3

/-- Art. 10: the permit granting timeline of a project. Durations in months. -/
structure PermitTimeline where
  /-- Start: signature of the acknowledgement of the notification (Art. 10(3)). -/
  start : Date
  preApplication : Nat
  statutory : Nat
  /-- Extension granted (Art. 10(2) second subparagraph). -/
  extension : Nat := 0
  separateRouteDecision : Bool := false
  exceptional : Bool := false

/-- Art. 10(1)-(2), (5): the timeline respects the time limits. The pre-application period is
    only indicative, so it is bounded through the combined duration. -/
def PermitTimeline.compliant (t : PermitTimeline) : Bool :=
  (t.exceptional || t.extension ≤ maxExtensionMonths t.separateRouteDecision) &&
  t.statutory ≤ statutoryMonths + t.extension &&
  t.preApplication + t.statutory ≤ combinedMonths + t.extension

/-- Art. 10(2): latest date for the comprehensive decision (start plus 42 months plus any
    extension). -/
def PermitTimeline.decisionDeadline (t : PermitTimeline) : Date :=
  t.start.addMonths (combinedMonths + t.extension)

/-! ### Cross-border cost allocation (Art. 16) -/

/-- Art. 16(4): an investment request is due once the project is expected to start construction
    within the next 36 months. -/
def investmentRequestDue (monthsToConstruction : Nat) : Bool := monthsToConstruction ≤ 36

/-- Art. 16(5): NRAs decide jointly within six months of receipt by the last NRA. -/
def nraDecisionDeadline (lastReceipt : Date) : Date := lastReceipt.addMonths 6

/-- Art. 16(7): ACER decides within three months of referral, extendable by two months (counted
    from the day after receipt of complete information; modelled from the referral). -/
def acerDecisionDeadline (referral : Date) (extended : Bool) : Date :=
  referral.addMonths (if extended then 5 else 3)

/-- Art. 16(5)-(7): who decides: the NRAs jointly if they agree in time, ACER otherwise or on a
    joint request. -/
inductive Decider where
  | nras
  | acer
  deriving DecidableEq, Repr

/-- Art. 16(7): the decider. -/
def decider (agreedWithinSixMonths jointRequestToAcer : Bool) : Decider :=
  if agreedWithinSixMonths && !jointRequestToAcer then .nras else .acer

/-- Art. 16(1), (5): an allocation assigns to each Member State a share of the efficiently
    incurred investment costs (EUR thousand); only Member States with a net positive impact may
    bear costs, and the shares cover the costs. -/
structure Allocation where
  /-- (Member State, net benefit, allocated cost). -/
  shares : List (String × Int × Nat)
  totalCost : Nat

/-- Sum of allocated costs. -/
def Allocation.allocated (a : Allocation) : Nat := (a.shares.map fun s => s.2.2).sum

/-- Art. 16(1), (5): valid allocation. -/
def Allocation.valid (a : Allocation) : Bool :=
  a.allocated == a.totalCost && a.shares.all fun s => s.2.2 == 0 || 0 < s.2.1

/-- Art. 16(10): exempted projects (Art. 36 of Dir 2009/73, Art. 63 of Reg 2019/943, merchant
    interconnectors) are outside Art. 16. Art. 16(2): it applies on request of a promoter, for
    core electricity and hydrogen categories, and optionally for smart grids. -/
def costAllocationApplies (c : Category) (requested exempted : Bool) : Bool :=
  requested && !exempted &&
  (c.isCoreElectricity || c == .hydrogen || c == .smartElecGrid || c == .smartGasGrid)

/-! ### Union financial assistance (Art. 18, CEF Regulation 2021/1153) -/

/-- Forms of Union financial assistance under Art. 18. -/
inductive Assistance where
  | studies
  | financialInstruments
  | works
  deriving DecidableEq, Repr

/-- Facts for the works-grant criteria of Art. 18(2) and (4). -/
structure FundingFacts where
  /-- Art. 18(2)(a), (4): significant positive externalities. -/
  positiveExternalities : Bool
  /-- Art. 18(2)(b): cross-border cost allocation decision (or, for hydrogen outside NRA
      competence, cross-border services, innovation and safety). -/
  costAllocationOrEquivalent : Bool
  /-- Art. 18(2)(c), (4): cannot be financed by the market or the regulatory framework. -/
  notCommerciallyViable : Bool

/-- Art. 18(1), (2), (4): eligibility of a PCI of category `c` for a form of assistance. -/
def eligibleFor (c : Category) (f : FundingFacts) : Assistance → Bool
  | .studies | .financialInstruments => true
  | .works =>
      if c.isCoreElectricity || c == .hydrogen then
        f.positiveExternalities && f.costAllocationOrEquivalent && f.notCommerciallyViable
      else if c == .smartElecGrid || c == .smartGasGrid || c == .carbonDioxide then
        f.positiveExternalities && f.notCommerciallyViable
      else false

/-- Arts. 24(3) and 31(4): eligibility for Union financial assistance of the Cyprus and Malta
    gas interconnections and of converted assets used for blending ends on 31 December 2027. -/
def derogationFundingEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 24(5): the Cyprus/Malta derogation applies until direct interconnection or
    31 December 2029, whichever is earlier. -/
def cyprusMaltaDerogationApplies (directlyInterconnected : Bool) (d : Date) : Bool :=
  !directlyInterconnected && d ≤ (⟨2029, 12, 31⟩ : Date)

/-- Art. 31(1): blending transition ends 31 December 2029. -/
def blendingAllowed (d : Date) : Bool := d ≤ (⟨2029, 12, 31⟩ : Date)

/-- Art. 33: entry into force, 23 June 2022 (publication 3 June 2022). -/
def entryIntoForce : Date := ⟨2022, 6, 23⟩

/-- Art. 32(3): fifth-list projects under Reg 347/2013 with an accepted application file keep the
    Chapter III permit rights for four years from entry into force. -/
def fifthListRightsEnd : Date := entryIntoForce.addMonths 48

/-- Art. 21: Commission implementation report due 30 June 2027. -/
def implementationReportDeadline : Date := ⟨2027, 6, 30⟩

/-! ## Theorems -/

/-- Art. 3(1): plans and long-term strategies after the first cycle share the same deadline
    (1 January 2029, 2039, ...). -/
theorem strategy_with_plan (k : Nat) : strategyDeadline (k + 1) = planDeadline (k + 1) := rfl

/-- Arts. 9 and 3: each draft (after the first) is due exactly one year before the plan. -/
theorem draft_year_before (k : Nat) :
    (draftDeadline (k + 1)).year + 1 = (planDeadline (k + 1)).year := by
  simp [draftDeadline, planDeadline]; omega

/-- Art. 14: the update round comes in the middle of the plan period: the draft update of a
    later plan is due four years after that plan, and the update one year after the draft. -/
theorem update_mid_cycle (k : Nat) :
    (draftUpdateDeadline (k + 1)).year = (planDeadline (k + 1)).year + 4 ∧
    (updateDeadline (k + 1)).year = (draftUpdateDeadline (k + 1)).year + 1 := by
  simp [draftUpdateDeadline, planDeadline, updateDeadline]; omega

/-- Art. 3(1): plans cover consecutive ten-year periods. -/
theorem plans_consecutive (k : Nat) : planFirstYear (k + 1) = planFirstYear k + 10 := by
  simp [planFirstYear]; omega

/-- Arts. 17 and 29: every progress-report year is also a Commission assessment year, so each
    biennial report (15 March) feeds the assessment of the same year (31 October). -/
theorem progress_feeds_assessment (y : Nat) (h : isProgressReportYear y = true) :
    isAssessmentYear y = true := by
  simp [isProgressReportYear, isAssessmentYear] at *; omega

/-- Art. 17: the `k`-th progress report falls in a progress report year. -/
theorem progressReportDeadline_year (k : Nat) :
    isProgressReportYear (progressReportDeadline k).year = true := by
  simp [isProgressReportYear, progressReportDeadline]

/-- Art. 14(3): the ratchet is transitive: successive admissible updates never fall below the
    original level. -/
theorem update_chain {a b c : Nat} (h1 : updateAdmissible a b = true)
    (h2 : updateAdmissible b c = true) : updateAdmissible a c = true := by
  simp [updateAdmissible] at *; omega

/-- Art. 14(3): keeping the target unchanged is always admissible. -/
theorem update_refl (a : Nat) : updateAdmissible a a = true := by simp [updateAdmissible]

/-- Art. 4(a)(2): a reference point is at least the 2020 target. -/
theorem referencePoint_ge (t c p : Nat) : t ≤ referencePoint t c p := by
  simp [referencePoint]

/-- Art. 4(a)(2): a reference point never exceeds the 2030 contribution (for fractions up to
    100 %). -/
theorem referencePoint_le (t c p : Nat) (hp : p ≤ 100) (htc : t ≤ c) :
    referencePoint t c p ≤ c := by
  unfold referencePoint ceilDiv
  have h1 : p * (c - t) ≤ 100 * (c - t) := Nat.mul_le_mul_right _ hp
  have h2 : (p * (c - t) + 100 - 1) / 100 < c - t + 1 := by
    rw [Nat.div_lt_iff_lt_mul (by omega)]; rw [Nat.add_mul]; omega
  omega

/-- Art. 4(a)(2): reference points rise with the fraction: the trajectory is non-decreasing over
    the reference years 2022, 2025, 2027, 2030. -/
theorem referencePoint_mono (t c : Nat) {p q : Nat} (h : p ≤ q) :
    referencePoint t c p ≤ referencePoint t c q := by
  unfold referencePoint ceilDiv
  have : p * (c - t) ≤ q * (c - t) := Nat.mul_le_mul_right _ h
  have : (p * (c - t) + 100 - 1) / 100 ≤ (q * (c - t) + 100 - 1) / 100 :=
    Nat.div_le_div_right (by omega)
  omega

/-- Art. 4(a)(2): at 100 % the reference point is the 2030 contribution itself. -/
theorem referencePoint_full (t c : Nat) (h : t ≤ c) : referencePoint t c 100 = c := by
  unfold referencePoint ceilDiv
  have : (100 * (c - t) + 100 - 1) / 100 = c - t := by omega
  omega

/-- Art. 4(a)(2): the fractions 18, 43, 65, 100 are increasing. -/
theorem fractions_increasing :
    referenceFraction 2022 = some 18 ∧ referenceFraction 2025 = some 43 ∧
    referenceFraction 2027 = some 65 ∧ referenceFraction 2030 = some 100 ∧
    18 < 43 ∧ 43 < 65 ∧ 65 < 100 := by decide

/-- Art. 32(3): a Member State at or above its reference point has no gap to cover. -/
theorem no_gap_if_met (t c y a r : Nat) (hr : referencePointIn t c y = some r) (h : r ≤ a) :
    referenceGap t c y a = 0 := by
  unfold referenceGap; simp [hr]; omega

/-- Art. 32(3): outside the reference years 2022, 2025, 2027 the gap-filling duty does not arise
    (2030 is the contribution itself, assessed under the Renewable Energy Directive). -/
theorem no_gap_2030 (t c a : Nat) : referenceGap t c 2030 a = 0 := by
  simp [referenceGap]

/-- Art. 32(4): no baseline gap before 2021. -/
theorem baselineGap_before_2021 (t y a : Nat) (h : y < 2021) : baselineGap t y a = 0 := by
  simp [baselineGap]; omega

/-- Annex II: the four components cover the whole Union increase 2020-2030. -/
theorem annexII_shares_total :
    Component.flat.share + Component.gdp.share + Component.potential.share +
    Component.interconnection.share = 100 := rfl

/-- Annex II: capped indices never exceed 150 % for the GDP and interconnection components. -/
theorem cappedIndex_le (idx : Nat) :
    cappedIndex .gdp idx ≤ 150 ∧ cappedIndex .interconnection idx ≤ 150 :=
  ⟨Nat.min_le_right _ _, Nat.min_le_right _ _⟩

/-- Art. 31(1): for renewable energy the Commission must act; Art. 32(2): Union-level progress
    recommendations are optional. -/
theorem renewables_mandatory :
    ambitionRecommendation true = .shall ∧ ambitionRecommendation false = .may ∧
    progressRecommendation false = .shall ∧ progressRecommendation true = .may := by decide

/-- Art. 34(2)(b) read literally: a recommendation issued in an odd year (such as the December
    2023 recommendations on the draft updated plans) is to be answered in the following even year,
    in which no biennial progress report is due. The wording does not fit the biennial cycle. -/
theorem answerYear_gap : isProgressReportYear (answerYear 2023) = false := by decide

/-- Art. 34(2)(b): a recommendation issued in an even year from 2022 is answered in a regular
    progress report. -/
theorem answerYear_even (y : Nat) (h1 : 2022 ≤ y) (h2 : y % 2 = 0) :
    isProgressReportYear (answerYear y) = true := by
  simp [isProgressReportYear, answerYear]; omega

/-- Annex I: 11 corridors and 3 thematic areas. -/
theorem priorities_count :
    Priority.all.length = 14 ∧ (Priority.all.filter Priority.isThematicArea).length = 3 := by
  decide

/-- Annex I: every Member State concerned by a corridor is a Member State. -/
theorem corridor_states_valid :
    Priority.all.all (fun p => (Priority.memberStates p).all
      (fun s => Priority.allMemberStates.contains s)) = true := by decide

/-- Annex IV(1)(a): an interconnector of at least 500 MW always has a significant cross-border
    impact, whatever the other facts. -/
theorem transmission_500 (p : ProjectFacts) (hc : p.category = .elecTransmission)
    (h : 500 ≤ p.capacityIncreaseMW) : significantCrossBorderImpact p = true := by
  simp [significantCrossBorderImpact, hc, h]

/-- Annex IV(1)(a): below 200 MW a transmission project inside one Member State never has a
    significant cross-border impact. -/
theorem transmission_below_200 (p : ProjectFacts) (hc : p.category = .elecTransmission)
    (h : p.capacityIncreaseMW < 200) : significantCrossBorderImpact p = false := by
  simp [significantCrossBorderImpact, hc]; omega

/-- Art. 4(1)(b): a project whose costs are not outweighed by benefits is never a PCI. -/
theorem pci_needs_net_benefit (p : PCICandidate) (h : p.benefits ≤ p.costs) :
    p.eligible = false := by
  simp [PCICandidate.eligible]; intro _ h'; omega

/-- Art. 3(4): Union lists come every two years: 2023, 2025, 2027, ... -/
theorem unionList_biennial (k : Nat) : unionListYear (k + 1) = unionListYear k + 2 := by
  simp [unionListYear]; omega

/-- Art. 10: the pre-application and statutory periods add up to the 42-month (3.5-year)
    combined maximum. -/
theorem permit_total : preApplicationMonths + statutoryMonths = combinedMonths ∧
    combinedMonths = 3 * 12 + 6 := by decide

/-- Art. 10(2): without exceptional circumstances, a compliant procedure lasts at most 51
    months (42 + 9). -/
theorem permit_at_most_51 (t : PermitTimeline) (hx : t.exceptional = false)
    (h : t.compliant = true) : t.preApplication + t.statutory ≤ 51 := by
  simp only [PermitTimeline.compliant, hx, Bool.false_or, Bool.and_eq_true,
    decide_eq_true_eq] at h
  have h1 := h.1.1
  have h2 := h.2
  unfold maxExtensionMonths at h1
  unfold combinedMonths at h2
  split at h1 <;> omega

/-- Art. 10(5): with a separate route decision the extension shrinks to six months, so the
    maximum is 48 months. -/
theorem permit_route_48 (t : PermitTimeline) (hx : t.exceptional = false)
    (hr : t.separateRouteDecision = true) (h : t.compliant = true) :
    t.preApplication + t.statutory ≤ 48 := by
  simp only [PermitTimeline.compliant, hx, hr, Bool.false_or, Bool.and_eq_true,
    decide_eq_true_eq] at h
  have h1 := h.1.1
  have h2 := h.2
  simp only [maxExtensionMonths, ite_true] at h1
  unfold combinedMonths at h2
  omega

/-- Art. 10(1)(b): with no extension the statutory procedure lasts at most 18 months. -/
theorem statutory_le_18 (t : PermitTimeline) (he : t.extension = 0)
    (h : t.compliant = true) : t.statutory ≤ 18 := by
  simp only [PermitTimeline.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := h.1.2
  rw [he] at h1
  unfold statutoryMonths at h1
  omega

/-- Art. 16(5): a valid allocation covers exactly the efficiently incurred costs. -/
theorem allocation_covers (a : Allocation) (h : a.valid = true) : a.allocated = a.totalCost := by
  simp [Allocation.valid] at h; exact h.1

/-- Art. 16(7): when the NRAs do not agree in time, ACER decides. -/
theorem acer_if_no_agreement (j : Bool) : decider false j = .acer := by
  cases j <;> rfl

/-- Art. 18(1): every PCI is eligible for study grants and financial instruments. -/
theorem studies_always (c : Category) (f : FundingFacts) :
    eligibleFor c f .studies = true ∧ eligibleFor c f .financialInstruments = true :=
  ⟨rfl, rfl⟩

/-- Art. 18: electrolysers (Annex II point 4) are never eligible for grants for works. -/
theorem electrolyser_no_works (f : FundingFacts) : eligibleFor .electrolyser f .works = false := by
  rfl

/-- Art. 18(2)(b): a core electricity project without a cross-border cost allocation decision
    cannot obtain grants for works. -/
theorem works_needs_cbca (c : Category) (hc : c.isCoreElectricity = true) (f : FundingFacts)
    (h : f.costAllocationOrEquivalent = false) : eligibleFor c f .works = false := by
  simp [eligibleFor, hc, h]

/-- Art. 32(3): the four-year transitional rights for fifth-list projects ended on
    23 June 2026, before 10 December 2026: the provision is spent. -/
theorem fifthList_spent : fifthListRightsEnd = ⟨2026, 6, 23⟩ ∧
    fifthListRightsEnd < (⟨2026, 12, 10⟩ : Date) := by decide

/-- Arts. 24(3) and 31(4): financial eligibility of derogating projects ends two years before
    the derogations themselves (31 December 2029). -/
theorem funding_ends_before_derogation :
    derogationFundingEnd < (⟨2029, 12, 31⟩ : Date) ∧
    cyprusMaltaDerogationApplies false ⟨2026, 12, 10⟩ = true ∧
    cyprusMaltaDerogationApplies false ⟨2030, 1, 1⟩ = false := by decide

end EuLaw.Energy.Governance
