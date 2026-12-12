import EuLawLean.Statistics.NationalAccounts
import EuLawLean.Statistics.EuropeanStatistics
import EuLawLean.Institutions.Comitology

/-!
# Gross national income at market prices (GNI Regulation)

Regulation (EU) 2019/516, https://eur-lex.europa.eu/eli/reg/2019/516/oj
(OJ L 91, 29 March 2019, pp. 19-24). Text in force checked on 12 December
2026. EUR-Lex and CELLAR give 32019R0516, with no later consolidation or
amending act found. The inventory timetable in Implementing Regulation
(EU) 2020/1546 and the checklist in Delegated Regulation (EU) 2020/2147
supplement the basic act. Their technical methodologies and the individual
measures under Art. 5(3) are outside this model.

Scope and assumptions:

* Each set of accounts refers to one Member State and one calendar year.
  Values are exact cents in a common currency, with no rounding. Use signed
  integers because e.g. mixed income, changes in inventories and net property
  income can be negative. No subtraction floors a balance at zero. Taxes,
  subsidies, imports and outflows are given in their own direction, before
  applying the signs in Art. 1. ESA classification, residence and valuation
  are inputs. Do not mix the domestic and resident income accounts.
* One transmission is a single package delivered to Eurostat. The comparison
  history and significant changes are independent inputs from the compiler.
  Qualitative findings such as reliability and the adequacy of an explanation
  are supplied by assessors. Arithmetic consistency alone cannot establish them.
* Dates are civil dates. "Before" excludes the named day (Arts. 2 and 9).
  These are fixed cut-offs, with no working-day roll. Periods following
  notification use Regulation 1182/71 and a supplied holiday calendar.
  The Member State roster in institutional checks is the EU-27 on main.
-/

namespace EuLaw.Statistics.GrossNationalIncome

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions
open NationalAccounts.ESA2010

/-! ## Market-price accounts -/

/-- Art. 1(2)(a), ESA 2010 Annex A, point 8.89. Use one exhaustive
    partition of resident producers, by sector or by industry. -/
structure Production where
  grossValueAdded : List Int
  productTaxes : Int
  productSubsidies : Int
  deriving DecidableEq

/-- Art. 1(2)(a). Product taxes and subsidies are outside sector value added. -/
def Production.gdp (p : Production) : Int :=
  p.grossValueAdded.sum + p.productTaxes - p.productSubsidies

/-- Art. 1(2)(b). Final consumption and gross capital formation are resident
    uses. Exports and imports cover both goods and services. -/
structure Expenditure where
  finalConsumption : Int
  grossCapitalFormation : Int
  exports : Int
  imports : Int
  deriving DecidableEq

/-- Art. 1(2)(b). Imports must be removed from total uses. -/
def Expenditure.gdp (e : Expenditure) : Int :=
  e.finalConsumption + e.grossCapitalFormation + e.exports - e.imports

/-- Art. 1(2)(c) and (3). The same headings can have different values on
    the generation and allocation sides. Taxes here include other taxes on
    production as well as taxes on products. -/
structure Income where
  compensation : Int
  productionAndImportTaxes : Int
  subsidies : Int
  grossOperatingSurplus : Int
  grossMixedIncome : Int
  deriving DecidableEq

/-- Art. 1(2)(c). With domestic uses this is the income measure of GDP. -/
def Income.total (i : Income) : Int :=
  i.compensation + i.productionAndImportTaxes - i.subsidies +
    i.grossOperatingSurplus + i.grossMixedIncome

/-- Art. 1(3). Receivable and payable are always from residents' perspective.
    Use accrued primary income, excluding capital and secondary transfers. -/
structure Flows where
  receivable : Int
  payable : Int
  deriving DecidableEq

/-- Art. 1(3), first subparagraph, ESA 2010 Annex A, point 8.94.
    Property income includes both domestic and external counterparties. -/
def residentGNI (resident : Income) (property : Flows) : Int :=
  resident.total + (property.receivable - property.payable)

/-- Art. 1(3), second subparagraph. Only transactions with non-residents
    enter the adjustment to GDP. This includes more than property income. -/
def gniFromGDP (gdp : Int) (external : Flows) : Int :=
  gdp - external.payable + external.receivable

/-- Art. 1(3). A primary income deficit makes GNI strictly smaller than GDP. -/
theorem gni_lt_gdp_iff (gdp : Int) (f : Flows) :
    gniFromGDP gdp f < gdp ↔ f.receivable < f.payable := by
  unfold gniFromGDP
  omega

/-- Art. 1(3). Exchanging the directions of the two flows only preserves
    GNI in the balanced case. -/
theorem reversing_flows_iff (gdp : Int) (f : Flows) :
    gniFromGDP gdp ⟨f.payable, f.receivable⟩ = gniFromGDP gdp f ↔
      f.receivable = f.payable := by
  simp only [gniFromGDP]
  omega

/-- Art. 1(3). A bilateral primary income payment within a pair of economies
    cancels in their aggregate GNI, holding GDP and all other flows fixed. -/
theorem bilateral_payment (a b amount : Int) (x y : Flows) :
    gniFromGDP a { x with payable := x.payable + amount } +
      gniFromGDP b { y with receivable := y.receivable + amount } =
    gniFromGDP a x + gniFromGDP b y := by
  simp only [gniFromGDP]
  omega

/-- Arts. 1 and 2(1)-(2). Each reported total comes with all its component
    figures. A common reported GDP is checked separately against all three
    methods. The two GNI computations have independent inputs. -/
structure Accounts where
  production : Production
  expenditure : Expenditure
  domestic : Income
  resident : Income
  property : Flows
  external : Flows
  gdp : Int
  gni : Int
  deriving DecidableEq

/-- Art. 1(2)-(3) and Art. 2(2). Reconcile final (balanced) accounts
    exactly. A missing partition of value added is not a reported zero.
    Carry the total economy's gross operating surplus and mixed income
    from generation into allocation (ESA 2010 Annex A, points 8.18-8.23,
    8.91 and 8.94). Compensation, taxes and subsidies can differ. -/
def Accounts.reconciled (a : Accounts) : Bool :=
  !a.production.grossValueAdded.isEmpty &&
  a.domestic.grossOperatingSurplus == a.resident.grossOperatingSurplus &&
  a.domestic.grossMixedIncome == a.resident.grossMixedIncome &&
  a.production.gdp == a.gdp && a.expenditure.gdp == a.gdp &&
  a.domestic.total == a.gdp &&
  residentGNI a.resident a.property == a.gni &&
  gniFromGDP a.gdp a.external == a.gni

/-- Art. 1(2)-(3). In reconciled accounts every GDP approach yields the
    same national income as summing residents' primary incomes. -/
theorem approaches_agree (a : Accounts) (h : a.reconciled = true) :
    let national := residentGNI a.resident a.property
    gniFromGDP a.production.gdp a.external = national ∧
    gniFromGDP a.expenditure.gdp a.external = national ∧
    gniFromGDP a.domestic.total a.external = national := by
  simp only [Accounts.reconciled, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨⟨_, hp⟩, he⟩, hi⟩, hr⟩, hf⟩ := h
  simp [hp, he, hi, hr, hf]

/-- Art. 1(2)(c) and (3). The net income from non-residents must be
    exactly the change in compensation and net taxes plus net property
    income. Gross operating surplus and mixed income cancel separately. -/
theorem external_balance (a : Accounts) (h : a.reconciled = true) :
    a.external.receivable - a.external.payable =
      (a.resident.compensation - a.domestic.compensation) +
      ((a.resident.productionAndImportTaxes - a.resident.subsidies) -
        (a.domestic.productionAndImportTaxes - a.domestic.subsidies)) +
      (a.property.receivable - a.property.payable) := by
  simp only [Accounts.reconciled, Bool.and_eq_true, beq_iff_eq,
    residentGNI, gniFromGDP, Income.total] at h
  omega

/-! ## National accounts compilation and annual delivery -/

/-- Art. 11. Publication in OJ L 91 on 29 March 2019. -/
def inForce : Date := (Date.mk 2019 3 29).addDays 20

/-- Art. 11. The twentieth day after publication coincides with the start
    of the delegation in Art. 7(2). -/
theorem inForce_date : inForce = ⟨2019, 4, 18⟩ := by decide

/-- Art. 2(2). Check the actual delivery date against the reference year,
    including validity, annual cycle and applicability under Art. 11. -/
def timely (reference : Nat) (sent : Date) : Bool :=
  decide (sent.Valid ∧ inForce ≤ sent ∧ sent.year = reference + 1 ∧
    sent < (⟨reference + 1, 10, 1⟩ : Date))

/-- Art. 2(2). Even in a year when 1 October is a working day following
    a weekend, a delivery on that day is too late. -/
theorem october_first_too_late (reference : Nat) :
    timely reference ⟨reference + 1, 10, 1⟩ = false := by
  simp [timely, show ∀ d : Date, ¬ d < d from fun d => Nat.lt_irrefl d.toDays]

/-- Art. 2(2). Every 30 September from the first filing year is in time. -/
theorem september_last_in_time (reference : Nat) (h : 2018 ≤ reference) :
    timely reference ⟨reference + 1, 9, 30⟩ = true := by
  let d : Date := ⟨reference + 1, 9, 30⟩
  have hd : d.Valid := by simp [d, Date.Valid, daysInMonth]
  have ho : (Date.mk (reference + 1) 10 1).Valid := by simp [Date.Valid, daysInMonth]
  apply decide_eq_true
  refine ⟨hd, ?_, rfl, Date.toDays_lt_of_key_lt hd ho ?_⟩
  · rw [inForce_date]
    apply Date.toDays_le_of_key_le (by decide) hd
    simp only [Date.key, d]
    omega
  · simp only [Date.key]
    omega

/-- Art. 2(2). The revised observation is identified by its year and its
    complete figures, so a change of components can leave GNI unchanged. -/
structure Observation where
  year : Nat
  data : Accounts
  deriving DecidableEq

/-- Art. 2(2)-(3). Pair the previously supplied figures with their latest
    vintage. Assume a complete comparison ledger, one pair per earlier year,
    using the same classification and sector order within each pair. -/
structure Comparison where
  previous : Accounts
  latest : Observation

/-- Art. 2(2). Select changes from the ledger independently of what the
    Member State actually included in the delivery. -/
def revisions (ledger : List Comparison) : List Observation :=
  (ledger.filter fun c => decide (c.previous ≠ c.latest.data)).map (·.latest)

/-- Art. 2(3). Significant changes to sources and to methods are separate
    findings. Significance is an input, with no numerical threshold assumed. -/
inductive Change where
  | sources | methods
  deriving DecidableEq

/-- Art. 2(3). A year is explained only if the reasons for every revision
    to its GNI aggregate and components are documented. -/
structure QualityReport where
  methodologyDetailed : Bool
  described : List Change
  explainedYears : List Nat

/-- Art. 2(3). Significant changes must be described even without a
    revision. Revisions must be explained even if small. -/
def QualityReport.sufficient (q : QualityReport) (significant : List Change)
    (changed : List Observation) : Bool :=
  q.methodologyDetailed && significant.all (fun c => decide (c ∈ q.described)) &&
    changed.all (fun r => decide (r.year ∈ q.explainedYears))

/-- Arts. 1(1), 2(1)-(3). One delivery by a Member State to Eurostat
    under national accounting procedures. Only documents and observations
    in this same delivery count as accompanying the annual figures. -/
structure Delivery where
  sent : Date
  standard : Version
  annual : Observation
  earlier : List Observation
  report : Option QualityReport

/-- Art. 2(2)-(3). All changed observations must accompany the return
    with their actual revised figures. Further years are allowed. -/
def Delivery.includesChanges (d : Delivery) (changed : List Observation) : Bool :=
  changed.all fun r => decide (r ∈ d.earlier)

/-- Art. 2(1)-(3). Check the annual package, with an independent ledger
    of earlier years. Treat each year as having one authoritative vintage.
    The separate Art. 3 inventory is not an annual attachment. -/
def Delivery.compliant (d : Delivery) (ledger : List Comparison)
    (significant : List Change) : Bool :=
  let changed := revisions ledger
  timely d.annual.year d.sent && d.standard == .esa2010 &&
    d.annual.data.reconciled &&
    d.earlier.all (fun r => decide (0 < r.year ∧ r.year < d.annual.year) && r.data.reconciled) &&
    decide (d.earlier.map (·.year)).Nodup &&
    d.includesChanges changed &&
    d.report.any (fun q => q.sufficient significant changed)

/-- Art. 2(2)-(3). A changed component alone triggers simultaneous
    communication and an explanation, with no materiality exception. -/
theorem revision_duties (d : Delivery) (ledger : List Comparison) (changes : List Change)
    (ok : d.compliant ledger changes = true) (c : Comparison) (hc : c ∈ ledger)
    (diff : c.previous ≠ c.latest.data) :
    c.latest ∈ d.earlier ∧
      ∃ q, d.report = some q ∧ c.latest.year ∈ q.explainedYears := by
  have mem : c.latest ∈ revisions ledger :=
    List.mem_map.mpr ⟨c, List.mem_filter.mpr ⟨hc, decide_eq_true diff⟩, rfl⟩
  simp only [Delivery.compliant, Delivery.includesChanges, Bool.and_eq_true,
    List.all_eq_true, decide_eq_true_eq] at ok
  refine ⟨ok.1.2 _ mem, ?_⟩
  have hr := ok.2
  cases h : d.report with
  | none => simp [h] at hr
  | some q =>
    simp only [h, Option.any, QualityReport.sufficient, Bool.and_eq_true,
      List.all_eq_true, decide_eq_true_eq] at hr
    exact ⟨q, rfl, hr.2 _ mem⟩

/-- Art. 2(3). A package without a quality report fails even if every
    figure agrees with the previous vintage. -/
theorem report_required (d : Delivery) (ledger : List Comparison) (changes : List Change) :
    ({ d with report := none } : Delivery).compliant ledger changes = false := by
  simp [Delivery.compliant]

/-- Art. 5(2), first subparagraph. All three qualities are required. -/
structure Findings where
  reliable : Bool
  exhaustive : Bool
  comparable : Bool

/-- Art. 5(2). A well-documented revision does not waive data quality. -/
def Findings.satisfactory (f : Findings) : Bool :=
  f.reliable && f.exhaustive && f.comparable

/-! ## Inventory, expert group and verification -/

/-- Art. 8(1)-(2), Arts. 3(2) and 5(3). Outcome in the European Statistical
    System Committee, using Art. 5 of Regulation 182/2011. Assume ordinary
    statistical measures, full participation, and the population weights in
    force at the vote. The basic act has no special no-opinion bar. -/
def committeeOutcome (population : MemberState → Nat) (vote : MemberState → Vote) :
    Comitology.Outcome :=
  Comitology.examinationOutcome {} (ballotOf population allStates vote)

/-- Art. 8(2). Can the Commission adopt at this stage, before any appeal?
    This is a permission check, preserving the duty in a positive outcome. -/
def adoptionAllowed (outcome : Comitology.Outcome) : Bool :=
  outcome == .mustAdopt || outcome == .mayAdopt

/-- Art. 3(1)-(2). Assess the submitted sources and methods for both
    aggregates and components. Include the structure and transmission
    channel in Arts. 1 and 3(3) of Implementing Regulation 2020/1546. -/
structure Inventory where
  sourcesAndMethods : Bool
  standard : Version
  chapters : List Nat
  processTables : Bool
  electronicSingleEntry : Bool
  duplication : Bool
  overload : Bool

/-- Art. 3(1)-(2). All ten distinct chapters and the process tables must
    be in the inventory delivered to Eurostat. -/
def Inventory.complete (i : Inventory) : Bool :=
  i.sourcesAndMethods && i.standard == .esa2010 &&
  i.chapters == List.range' 1 10 && i.processTables && i.electronicSingleEntry &&
  !i.duplication && !i.overload

/-- Art. 3(2), implemented by Art. 3(1) of Regulation 2020/1546. The
    initial "by" deadline includes 31 December, unlike Art. 2(2). -/
def initialInventoryOnTime (sent : Date) : Bool :=
  decide (sent.Valid ∧ inForce ≤ sent ∧ sent ≤ (⟨2021, 12, 31⟩ : Date))

/-- Art. 3(2), implementing Regulation 2020/1546, Art. 3(2). A major change
    requires both updating and transmitting within twelve months. Independently
    limit the gap between updates to five years (anniversary convention).
    Supply the earliest outstanding major change, if any. -/
def updateOnTime (hol : List Date) (last updated sent : Date) (major : Option Date) : Bool :=
  decide (last.Valid ∧ updated.Valid ∧ sent.Valid ∧ last ≤ updated ∧
    updated ≤ last.addMonths 60 ∧ updated ≤ sent) &&
  match major with
  | none => true
  | some d => decide (d.Valid ∧ last ≤ d ∧ d ≤ updated ∧
      sent.toDays ≤ periodEnd hol d (.months 12))

/-- Art. 3(2)-(3). Review of the Commission's inventory rules and guide.
    The burden finding concerns the additional costs caused by the rules. -/
structure InventoryRules where
  structureAndDetails : Bool
  conformsToAnnexA : Bool
  updateAndTransmissionSchedule : Bool
  significantExtraCost : Bool
  disproportionate : Bool
  unjustified : Bool
  guideWithExpertGroup : Bool

/-- Art. 3(2)-(3). The cost prohibition is conjunctive. A justified
    cost does not displace any of the substantive or procedural checks. -/
def InventoryRules.compliant (r : InventoryRules) (o : Comitology.Outcome) : Bool :=
  r.structureAndDetails && r.conformsToAnnexA && r.updateAndTransmissionSchedule &&
    !(r.significantExtraCost && r.disproportionate && r.unjustified) &&
    adoptionAllowed o && r.guideWithExpertGroup

/-- Art. 4. A formal Commission group advises on all three GNI qualities,
    examines implementation and gives opinions on fitness for own resources.
    An opinion need not be favourable to count. -/
structure ExpertGroup where
  represented : List MemberState
  commissionChair : Bool
  adviceAndViewsOnQuality : Bool
  examinesImplementation : Bool
  opinionYears : List Nat

/-- Art. 4. Check the group's composition and tasks for one year. -/
def ExpertGroup.compliant (g : ExpertGroup) (year : Nat) : Bool :=
  allStates.all (fun s => decide (s ∈ g.represented)) &&
    g.commissionChair && g.adviceAndViewsOnQuality && g.examinesImplementation &&
    decide (year ∈ g.opinionYears)

/-- Art. 5(2), second subparagraph. Minimum topics in Art. 1 of
    Delegated Regulation 2020/2147 for cycles under that act. -/
inductive Issue where
  | territory | dwellingServices | vatRepayments | exhaustiveness | uncollectedVAT
  deriving DecidableEq

/-- Art. 5(1)-(2). The verification model must take account of the
    delegated list in every cycle, not once across a series of cycles. -/
def cycleIssues : List Issue :=
  [.territory, .dwellingServices, .vatRepayments, .exhaustiveness, .uncollectedVAT]

/-- Art. 5(1)-(2). A Commission check of a Member State's inventory
    using a verification model developed with the expert group. -/
structure Verification where
  sourcesVerified : Bool
  usesVerified : Bool
  methodsVerified : Bool
  modelWithGroup : Bool
  peerReview : Bool
  costEffective : Bool
  addressed : List Issue

/-- Art. 5(1)-(2). Keep verification of methods distinct from the
    conclusion on the data. A complete review can reveal deficient data. -/
def Verification.complete (v : Verification) : Bool :=
  v.sourcesVerified && v.usesVerified && v.methodsVerified && v.modelWithGroup &&
    v.peerReview && v.costEffective && cycleIssues.all (fun i => decide (i ∈ v.addressed))

/-- Art. 5(3) and Art. 8(2). Each cited basis is a delegated topic by
    construction. A specific measure need not span the entire list. -/
def measureAllowed (basis : List Issue) (justified esaConsistent : Bool)
    (o : Comitology.Outcome) : Bool :=
  !basis.isEmpty && justified && esaConsistent && adoptionAllowed o

/-- Arts. 3(2), 5(3) and 8(2). A negative examination outcome precludes
    either sort of implementing act at the committee stage. -/
theorem negative_blocks_both (r : InventoryRules) (b : List Issue) (j e : Bool) :
    r.compliant .cannotAdopt = false ∧ measureAllowed b j e .cannotAdopt = false := by
  simp [InventoryRules.compliant, measureAllowed, show adoptionAllowed .cannotAdopt = false by decide]

/-! ## Information visits -/

/-- Art. 6(3). A national accounts expert represents a national statistical
    authority. Registration is based on voluntary proposals by the authorities
    responsible for national accounts reporting. Participation is voluntary too. -/
structure Expert where
  state : MemberState
  proposedVoluntarily : Bool
  registered : Bool
  willing : Bool

/-- Art. 6(3). Eligibility to assist on a visit to a different Member State. -/
def Expert.eligible (host : MemberState) (x : Expert) : Bool :=
  x.state != host && x.proposedVoluntarily && x.registered && x.willing

/-- Art. 6(1)-(3). Eurostat may visit where appropriate. This is separate
    from own-resources inspections. Requests are all proposed uses and
    disclosures during the visit. Other Chapter V safeguards (including
    organisational security and staff duties) are assessed externally. -/
structure Visit where
  host : MemberState
  appropriate : Bool
  checksAggregatesAndComponents : Bool
  checksESA : Bool
  uses : List EuropeanStatistics.Request
  otherSafeguards : Bool
  experts : List Expert

/-- Art. 6(1)-(3). Assistance is encouraged but optional. Check each use
    against Chapter V of Regulation 223/2009, including onward transfers. -/
def Visit.permitted (v : Visit) : Bool :=
  v.appropriate && v.checksAggregatesAndComponents && v.checksESA &&
  v.uses.all EuropeanStatistics.allowed && v.otherSafeguards &&
  v.experts.all (Expert.eligible v.host)

/-- Art. 6(3). No visiting expert can be compelled to participate. -/
theorem voluntary_assistance (v : Visit) (h : v.permitted = true)
    (x : Expert) (hx : x ∈ v.experts) : x.state ≠ v.host ∧ x.willing = true := by
  simp only [Visit.permitted, Bool.and_eq_true, List.all_eq_true] at h
  have he := h.2 x hx
  simp only [Expert.eligible, Bool.and_eq_true, bne_iff_ne] at he
  exact ⟨he.1.1.1, he.2⟩

/-- Art. 6(2)-(3). A visit can proceed without outside experts whenever
    it could proceed with them, holding its purposes and safeguards fixed. -/
theorem assistance_optional (v : Visit) (h : v.permitted = true) :
    ({ v with experts := [] } : Visit).permitted = true := by
  simp only [Visit.permitted, Bool.and_eq_true] at h
  simp [Visit.permitted, h.1]

/-! ## Delegation to define the issues for verification -/

/-- Art. 7(1)-(2). Five-year terms numbered from zero. EUR-Lex lists
    17 April 2024 as the end of the first period, inclusive. -/
def termStart (k : Nat) : Date := ⟨2019 + 5 * k, 4, 18⟩

/-- Art. 7(2). Last day of a term, assuming it was reached. -/
def termEnd (k : Nat) : Date := ⟨2024 + 5 * k, 4, 17⟩

/-- Art. 7(2). Subtract nine calendar months from the inclusive last day.
    Assume that the reporting requirement recurs in each renewed term. -/
def delegationReportDue (k : Nat) : Date := ⟨2023 + 5 * k, 7, 17⟩

/-- Art. 7(2). Opposition by either institution can prevent the next
    extension up to and including three months before the term ends. -/
def oppositionDue (k : Nat) : Date := ⟨2024 + 5 * k, 1, 17⟩

/-- Art. 7(2). The reporting deadline precedes the opposition deadline
    in every term, with time remaining before expiry. -/
theorem deadlines_ordered (k : Nat) :
    (delegationReportDue k).key < (oppositionDue k).key ∧
    (oppositionDue k).key < (termEnd k).key := by
  simp only [delegationReportDue, oppositionDue, termEnd, Date.key]
  omega

/-- Art. 7(2). The list contains opposition dates from either Parliament
    or Council. An objection to one extension does not move its deadline. -/
def renews (k : Nat) (oppositions : List Date) : Bool :=
  !oppositions.any fun d => decide (termStart k ≤ d ∧ d ≤ oppositionDue k)

/-- Art. 7(3). A decision of Parliament or Council revoking this power is
    effective from the next day after publication or a specified later day.
    It does not undo acts already in force. -/
def revocationEffective (publication : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if publication < d then d else publication.addDays 1
  | none => publication.addDays 1

/-- Art. 7(1)-(3). May the Commission exercise the Art. 5(2) power on
    this date in term k? Supply the effective revocation date if any.
    A missed renewal cannot be repaired by subsequent silence. -/
def empowered (k : Nat) (adoption : Date) (oppositions : List Date)
    (revoked : Option Date) : Bool :=
  decide (adoption.Valid ∧ termStart k ≤ adoption ∧ adoption ≤ termEnd k) &&
    (List.range k).all (fun n => renews n oppositions) &&
    !revoked.any (fun d => decide (d ≤ adoption))

/-- Art. 7(2). A timely opposition in any earlier period bars adoption
    in every later term under this delegation. -/
theorem opposition_blocks (n k : Nat) (earlier : n < k) (d : Date) (os : List Date)
    (mem : d ∈ os) (onTime : termStart n ≤ d ∧ d ≤ oppositionDue n)
    (a : Date) (r : Option Date) : empowered k a os r = false := by
  have h : renews n os = false := by
    simp only [renews, Bool.not_eq_false', List.any_eq_true, decide_eq_true_eq]
    exact ⟨d, mem, onTime⟩
  apply Bool.eq_false_iff.mpr
  intro ok
  simp only [empowered, Bool.and_eq_true, List.all_eq_true] at ok
  have yes := ok.1.2 n (List.mem_range.mpr earlier)
  simp [h] at yes

/-- Art. 7(6). Each institution may independently object or inform the
    Commission that it will not object. -/
inductive Position where
  | pending
  | objects (received : Date)
  | waives (received : Date)
  deriving DecidableEq

/-- Art. 7(6). A response counts only once received and within the
    scrutiny window. Input dates are assumed valid. A waiver received on
    the final day is taken to precede expiry at the end of that day. -/
def Position.effective (notice asOf : Date) (lastDay : Nat) (p : Position) : Position :=
  match p with
  | .pending => .pending
  | .objects d | .waives d =>
    if notice ≤ d ∧ d ≤ asOf ∧ d.toDays ≤ lastDay then p else .pending

/-- Art. 7(4)-(6). Consultation of the experts designated by each Member
    State precedes adoption. Model immediate simultaneous notification as
    one event on the adoption day. An extension request is assumed timely. -/
structure DelegatedAct where
  adopted : Date
  consultedBefore : List MemberState
  immediateJointNotice : Bool
  parliamentExtends : Bool
  councilExtends : Bool
  parliament : Position
  council : Position

/-- Art. 7(6). The two-month period can be extended by two months once,
    even if both institutions request it. -/
def DelegatedAct.lastDay (a : DelegatedAct) (hol : List Date) : Nat :=
  periodEnd hol a.adopted (.months (if a.parliamentExtends || a.councilExtends then 4 else 2))

/-- Art. 7(6). Either timely objection blocks entry. Before the period
    expires, silence by one institution cannot replace its own waiver. -/
def DelegatedAct.cleared (a : DelegatedAct) (hol : List Date) (asOf : Date) : Bool :=
  let last := a.lastDay hol
  let response := Position.effective a.adopted asOf last
  match response a.parliament, response a.council with
  | .objects _, _ | _, .objects _ => false
  | .waives _, .waives _ => true
  | _, _ => decide (last < asOf.toDays)

/-- Art. 7(1)-(6). Necessary delegation and scrutiny conditions for
    entry, independently of the delegated act's own publication and date
    of application. Revocation is tested at exercise of the power. -/
def DelegatedAct.passes (a : DelegatedAct) (k : Nat) (oppositions : List Date)
    (revoked : Option Date) (hol : List Date) (asOf : Date) : Bool :=
  empowered k a.adopted oppositions revoked &&
  allStates.all (fun s => decide (s ∈ a.consultedBefore)) &&
  a.immediateJointNotice && decide (asOf.Valid ∧ a.adopted ≤ asOf) &&
  a.cleared hol asOf

/-- Art. 7(3). A later revocation cannot retrospectively disqualify an
    act already in force. Assume its own publication and commencement
    requirements were met at entry. -/
theorem revocation_preserves (a : DelegatedAct) (k : Nat) (os : List Date)
    (hol : List Date) (entry revoked : Date)
    (passed : a.passes k os none hol entry = true) (later : entry < revoked) :
    a.passes k os (some revoked) hol entry = true := by
  have had : a.adopted ≤ entry := by
    simp only [DelegatedAct.passes, Bool.and_eq_true, decide_eq_true_eq] at passed
    exact passed.1.2.2
  have h : ¬ revoked ≤ a.adopted :=
    Nat.not_le.mpr (Nat.lt_of_le_of_lt had later)
  simpa only [DelegatedAct.passes, empowered, Option.any, decide_eq_false h] using passed

/-! ## Report, repeal and direct application -/

/-- Art. 9. The application report must reach both addressees before
    1 January 2023. It is separate from the Art. 7(2) delegation report. -/
def applicationReportOnTime (parliament council : Date) : Bool :=
  [parliament, council].all fun d =>
    decide (d.Valid ∧ inForce ≤ d ∧ d < (⟨2023, 1, 1⟩ : Date))

/-- Art. 10, first paragraph. The two repealed instruments. -/
inductive Predecessor where
  | directive89_130
  | regulation1287_2003
  deriving DecidableEq

/-- Art. 10 and Art. 11. Both repeals operate from entry into force.
    No national transposition date intervenes in any Member State. -/
def repealedOn (_ : Predecessor) (d : Date) : Bool := decide (inForce ≤ d)

/-- Art. 10, second paragraph and Annex. Translate old article numbers.
    A pair gives the new article and, where specified, its paragraph.
    Use separate inputs for Art. 5(1)-(3) of Regulation 1287/2003. An
    empty list means no corresponding provision for that old reference. -/
def successors (old : Predecessor) (article : Nat) (paragraph : Option Nat := none) :
    List (Nat × Option Nat) :=
  match old, article, paragraph with
  | .directive89_130, 1, _ => [(1, some 1), (1, some 3)]
  | .directive89_130, 2, _ => [(1, some 2)]
  | .directive89_130, 3, _ => [(2, some 1), (2, some 2)]
  | .directive89_130, 4, _ => [(3, none)]
  | .directive89_130, 5, _ => [(2, some 3)]
  | .directive89_130, 6, _ => [(8, none)]
  | .directive89_130, 10, _ => [(9, none)]
  | .regulation1287_2003, 1, _ => [(1, none)]
  | .regulation1287_2003, 2, _ => [(2, none)]
  | .regulation1287_2003, 3, _ => [(3, none)]
  | .regulation1287_2003, 4, _ => [(8, none)]
  | .regulation1287_2003, 5, some 1 => [(5, none)]
  | .regulation1287_2003, 6, _ => [(6, none)]
  | .regulation1287_2003, 7, _ => [(9, none)]
  | .regulation1287_2003, 8, _ => [(11, none)]
  | _, _, _ => []

end EuLaw.Statistics.GrossNationalIncome
