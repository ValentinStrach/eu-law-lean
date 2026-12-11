import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Benchmarks Regulation (EU) 2016/1011 (partial)

Regulation (EU) 2016/1011 of the European Parliament and of the Council of 8 June 2016 on
indices used as benchmarks in financial instruments and financial contracts or to measure the
performance of investment funds and amending Directives 2008/48/EC and 2014/17/EU and
Regulation (EU) No 596/2014, OJ L 171, 29.6.2016, p. 1,
ELI http://data.europa.eu/eli/reg/2016/1011/oj.

## Version used

Consolidated version 02016R1011-20260101 (CELLAR), which incorporates the amending Regulations
(EU) 2019/2089 (EU Climate Transition and EU Paris-aligned Benchmarks), 2019/2175 (ESAs
review), 2021/168 (exemption of certain third-country spot foreign exchange benchmarks and
replacement of benchmarks), 2022/2554 (DORA), 2023/2869 (ESAP) and 2025/914 (scope of the
rules). The amending acts themselves were not read in this run; the model follows the
consolidated text, in which Art. 2(1a) to (1c), Arts. 24 and 24a and Art. 51(4c) concern the
narrowed scope and Art. 26 (non-significant benchmarks) no longer appears. CELLAR records no
amending act later than 2025/914. The text as consolidated on 1 January 2026 is therefore the text
applicable on 11 December 2026.

Regulation (EU) 2025/914: its own application article was not read in this run. That its
amendments apply from 1 January 2026 is inferred from the consolidation date and from the
transitional rules of Art. 51(4c), which refer to the register as at 31 December 2025.

## Checked figures and rules

* Art. 2(1a): Titles II to VI (except Arts. 23a to 23c) apply only to critical benchmarks,
  significant benchmarks, EU Climate Transition Benchmarks and EU Paris-aligned Benchmarks.
  Art. 2(1c): Art. 19 (Annex II) applies to commodity benchmarks based on contributed input data,
  unless regulated-data, majority of supervised contributors, or critical with gold, silver or
  platinum as underlying.
* Art. 2(2): exclusions (a) to (i); (g) commodity benchmark with a majority of non-supervised
  contributors and a total average notional value of at most EUR 200 million over 12 months.
* Art. 3(1)(24): regulated-data benchmark; (25) critical benchmark: not regulated-data, fulfils
  a condition of Art. 20(1) and is on the Commission list; (26) significant benchmark: fulfils
  Art. 24(1).
* Art. 17(1): regulated-data benchmarks are relieved of some Title II rules.
* Art. 18: Annex I applies to interest rate benchmarks; Art. 25 does not apply to them.
* Art. 20(1): (a) total value of at least EUR 500 billion; (b) national recognition under
  paragraphs 2 to 5; (c) at least EUR 400 billion, no or very few market-led substitutes and
  significant adverse impacts on cessation; second subparagraph: recognition by agreement where
  (c)(ii) and (iii) hold but not (c)(i). Benchmarks of administrators located in the Union only.
  Art. 20(4): ESMA opinion within six weeks.
* Art. 21(1)(b), (2)(b): assessments within four weeks; Art. 21(3): mandatory administration of
  at most 12 months, extensions of at most 12 months each, at most five years in total.
* Art. 23(1): applies to critical benchmarks with a majority of supervised contributors;
  Art. 23(3): assessment at the latest 14 days after the contributor's notification; Art. 23(5):
  contributors may be required to continue for at most four weeks; Art. 23(6)(a): mandatory
  contribution for at most 12 months from the paragraph 5 decision (or, for new contributors,
  from the point (a) decision); (b) extensions of at most 12 months; at most five years in total.
  Art. 23(12): nationally recognised critical benchmarks: only contributors in that Member State.
* Art. 24(1): a benchmark which is NOT critical is significant where (a) the total average value
  within the Union over 6 months is at least EUR 50 billion or (b) it is designated under
  paragraphs 3 to 5, 6 or 7. Art. 24(2): information of the administrator at least 10 working
  days before a notice; Art. 24(3): 15 working days for observations; Art. 24(4): ESMA advice
  within 3 months; Art. 24(6): third-country benchmarks designated by ESMA; Art. 24(7): opt-in
  on a written request of the administrator, at least EUR 20 billion; Art. 24(8): lifting
  requested at the earliest 4 years after designation, decision within 3 months, effect at the
  latest 12 months after publication.
* Art. 24a(1) to (4): authorisation, registration, recognition or endorsement sought within 60
  working days; Art. 24a(6): public notice where the administrator has not complied.
* Art. 25(1), (4), (10): exemptions for significant benchmarks, decision within 30 days, not for
  commodity benchmarks.
* Art. 29(1): no new reference to a significant benchmark subject to an Art. 24a(6) public notice
  (derogation of 6 to 24 months); no new reference to a critical benchmark, an Annex II commodity
  benchmark, a CTB or a PAB whose administrator is not in the Art. 36 register; Art. 29(1b):
  replacement within 6 months of the notice.
* Art. 30(1): equivalence route, conditions (a) to (d). Art. 31(2)(b): third-country authority
  informed at least 30 days before ESMA withdraws a registration.
* Art. 32(2): recognition requires compliance except Art. 11(4) and Arts. 16, 20, 21 and 23;
  Art. 32(5): completeness within 15 working days, verification within 90 working days.
* Art. 33(1): endorsement by an administrator located in the Union, conditions (a) to (c);
  Art. 33(3): decision within 90 working days.
* Art. 34(1)(a): authorisation for critical, significant, Annex II commodity, CTB and PAB
  benchmarks; (b) registration for a supervised entity whose indices are significant, CTB or PAB
  and none of which would qualify as critical; Art. 34(1a): ESMA for Art. 20(1)(a) and (c)
  benchmarks or with an endorsement application; Art. 34(3): application within 30 working days;
  Art. 34(5): completeness within 15 working days; Art. 34(6): authorisation decision within four
  months, registration decision within 45 working days, notification within five working days;
  Art. 34(7): ESMA notified within five working days.
* Art. 35(1)(a): withdrawal where no benchmark was provided for the preceding 12 months.
* Art. 51(4c): register status as at 31 December 2025 retained until 30 September 2026;
  designations of registered benchmarks by 30 September 2026; opt-in requests by 1 January 2027.
  Art. 51(5): third-country benchmarks without equivalence, recognition or endorsement only for
  instruments already referencing them or adding a reference before 31 December 2023, not for
  benchmarks of administrators relocated from the Union during the transitional period; CTB, PAB
  and Annex II commodity benchmarks with an application received by 31 December 2025, until
  refusal.
* Art. 59: application from 1 January 2018.

## Assumptions

* Amounts are in euro cents. The Art. 20(1) "total value" and the Art. 24(1)(a) "total average
  value ... within the Union ... over a period of 6 months" are different measures and are kept
  as two inputs; neither is derived from the other.
* "Critical implies significant" does not hold: Art. 24(1) makes the categories exclusive
  ("A benchmark which is not a critical benchmark"). What holds is that a benchmark that is not
  critical (regulated-data, third-country, or off the Commission list) and reaches EUR 50 billion
  on average is significant, and that every critical benchmark is in the scope of Art. 2(1a).
* Art. 20(1)(c)(i) "not exceeding the value provided for in point (a)": above EUR 500 billion
  point (a) applies anyway, so the upper bound is dropped.
* Art. 34(1)(b) "would qualify as a critical benchmark" is read as fulfilling Art. 20(1) and not
  being regulated-data, whether or not the benchmark is already on the list.
* Art. 34(1a) "points (a) and (c)" is read as covering Art. 20(1)(c) criteria (i) to (iii), not
  the recognition by agreement of the second subparagraph.
* Art. 51(5): the cut-off date is the one in the consolidated text (31 December 2023); Art.
  54(7) empowered the Commission to extend it until 31 December 2025 by delegated act, which was
  not checked in this run. The rule is modelled literally, for any third-country benchmark.
  The second subparagraph ("shall not apply to benchmarks provided by administrators who
  relocate") is read as withdrawing the transitional allowance of the first subparagraph from
  relocated administrators, not as exempting them from the restriction.
* Art. 17(2) still refers to the deleted Art. 26 and makes Arts. 24 and 25 apply to regulated-data
  benchmarks "having a total value of up to EUR 500 billion". The model applies the Art. 24(1)
  definition on its own terms, so a regulated-data benchmark above EUR 500 billion (never critical
  under Art. 3(1)(25)) is significant when it reaches the Art. 24(1)(a) average; this residual
  wording is a doubt.
* Qualitative conditions (substitutes, impacts, IOSCO compliance, expertise, objective reason)
  are Boolean inputs.
* Periods in months use Reg 1182/71; periods in working days use `addWorkingDays`; holidays
  are those of the authority concerned.

## Not modelled

Title II (governance, input data, methodology, code of conduct: Arts. 4 to 16), Annexes I to III,
Art. 19a to 19d (climate benchmark content), statutory replacement (Arts. 23a to 23c), benchmark
statement (Art. 27), Art. 28 plans, Art. 28a (ESAP), supervision, sanctions and ESMA powers
(Arts. 37 to 48n), delegated and implementing powers. The judgment CELLAR links to the act
concerns Directive 93/13 and is not relied on. Pending proposals were not checked against their text; none is
modelled.
-/

namespace EuLaw.Finance.Benchmarks

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono)

/-! ## Units and thresholds -/

/-- Helper for Arts. 2(2)(g), 20 and 24: euro amount in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Art. 2(2)(g): EUR million, in cents. -/
def eurMio (n : Nat) : Nat := n * 100000000

/-- Helper for Arts. 20(1) and 24: EUR billion, in cents. -/
def eurBn (n : Nat) : Nat := n * 100000000000

/-- Art. 20(1)(a): critical benchmark threshold, EUR 500 billion. -/
def criticalThreshold : Nat := eurBn 500

/-- Art. 20(1)(c)(i): lower critical threshold with qualitative criteria, EUR 400 billion. -/
def criticalCThreshold : Nat := eurBn 400

/-- Art. 24(1)(a): significant benchmark threshold, EUR 50 billion (average over 6 months). -/
def significantThreshold : Nat := eurBn 50

/-- Art. 24(7)(b): threshold for designation on request of the administrator, EUR 20 billion. -/
def optInThreshold : Nat := eurBn 20

/-- Art. 2(2)(g): commodity benchmark exclusion, EUR 200 million over 12 months. -/
def commodityExclusionThreshold : Nat := eurMio 200

/-- Arts. 20(1) and 24(1), (7): the thresholds are ordered 20 < 50 < 400 < 500 billion. -/
theorem thresholds_ordered :
    optInThreshold < significantThreshold ∧ significantThreshold < criticalCThreshold ∧
      criticalCThreshold < criticalThreshold := by decide

/-- Art. 2(2)(g): the commodity exclusion threshold is far below the Art. 24(7) opt-in. -/
theorem commodityExclusion_lt_optIn : commodityExclusionThreshold < optInThreshold := by decide

/-! ## Benchmarks (Arts. 3, 20, 24) -/

/-- Art. 3(1)(22), (22a), (23): kind of underlying. -/
inductive Kind where
  /-- Art. 3(1)(22): interest rate benchmark. -/
  | interestRate
  /-- Art. 3(1)(23): commodity benchmark. -/
  | commodity
  /-- Art. 3(1)(22a): spot foreign exchange benchmark. -/
  | spotFX
  /-- Any other benchmark (Art. 3(1)(3)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(23a), (23b): EU climate label. -/
inductive ClimateLabel where
  /-- No label. -/
  | unlabelled
  /-- Art. 3(1)(23a): EU Climate Transition Benchmark. -/
  | ctb
  /-- Art. 3(1)(23b): EU Paris-aligned Benchmark. -/
  | pab
  deriving DecidableEq, Repr

/-- Arts. 20(1) and 24a(1): location of the administrator. -/
inductive Location where
  /-- Administrator located in the Union. -/
  | inUnion
  /-- Administrator located in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 2, 3, 20 and 24: the facts of a benchmark relevant to its category. -/
structure Benchmark where
  /-- Art. 3(1)(22), (22a), (23): kind. -/
  kind : Kind := .other
  /-- Arts. 20(1) and 24a(1): location of the administrator. -/
  location : Location := .inUnion
  /-- Art. 3(1)(24): regulated-data benchmark. -/
  regulatedData : Bool := false
  /-- Arts. 2(1c) and 19: based on contributed input data. -/
  contributedInput : Bool := false
  /-- Arts. 2(1c)(b), 2(2)(g) and 23(1): submissions by contributors the majority of which are
      supervised entities. -/
  majoritySupervised : Bool := false
  /-- Art. 20(1)(a), (c)(i): total value referencing the benchmark, in cents. -/
  totalValue : Nat := 0
  /-- Art. 24(1)(a): total average value within the Union over 6 months, in cents. -/
  averageValue6m : Nat := 0
  /-- Art. 2(2)(g): total average notional value over 12 months, in cents. -/
  averageNotional12m : Nat := 0
  /-- Art. 20(1)(b): recognised as critical in a Member State under Art. 20(2) to (5). -/
  nationallyRecognised : Bool := false
  /-- Arts. 20(1)(c)(ii), 24(3)(a), 24(6)(a): no, or very few, market-led substitutes. -/
  fewSubstitutes : Bool := false
  /-- Arts. 20(1)(c)(iii), 24(3)(b), 24(6)(b): significant and adverse impacts on cessation. -/
  severeImpact : Bool := false
  /-- Art. 20(1), second subparagraph: recognised as critical by agreement of the authorities. -/
  agreedCritical : Bool := false
  /-- Art. 3(1)(25): on the list established by the Commission under Art. 20. -/
  onCommissionList : Bool := false
  /-- Art. 24(1)(b): designated as significant under Art. 24(3) to (5), (6) or (7). -/
  designatedSignificant : Bool := false
  /-- Art. 2(1c)(c): the underlying asset is gold, silver or platinum. -/
  preciousMetal : Bool := false
  /-- Art. 3(1)(23a), (23b): EU climate label. -/
  label : ClimateLabel := .unlabelled
  deriving Repr

/-- Art. 3(1)(23): the benchmark is a commodity benchmark. -/
def Benchmark.isCommodity (b : Benchmark) : Bool :=
  match b.kind with
  | .commodity => true
  | _ => false

/-- Art. 3(1)(22): the benchmark is an interest rate benchmark. -/
def Benchmark.isInterestRate (b : Benchmark) : Bool :=
  match b.kind with
  | .interestRate => true
  | _ => false

/-- Art. 2(1a): the benchmark is an EU Climate Transition or EU Paris-aligned Benchmark. -/
def Benchmark.hasClimateLabel (b : Benchmark) : Bool :=
  match b.label with
  | .unlabelled => false
  | _ => true

/-- Art. 20(1)(c) criteria (i) to (iii). -/
def art20c (b : Benchmark) : Bool :=
  decide (criticalCThreshold ≤ b.totalValue) && b.fewSubstitutes && b.severeImpact

/-- Art. 20(1): one of the conditions (a), (b), (c), or the second subparagraph, is fulfilled by
    a benchmark of an administrator located within the Union. -/
def art20Condition (b : Benchmark) : Bool :=
  decide (b.location = .inUnion) &&
    (decide (criticalThreshold ≤ b.totalValue) || b.nationallyRecognised || art20c b ||
      (b.fewSubstitutes && b.severeImpact && b.agreedCritical))

/-- Art. 34(1)(b) and Art. 3(1)(25): the benchmark would qualify as critical (not regulated-data
    and an Art. 20(1) condition), before the Commission list (Assumptions). -/
def wouldQualifyCritical (b : Benchmark) : Bool := !b.regulatedData && art20Condition b

/-- Art. 3(1)(25): critical benchmark, i.e. not regulated-data, fulfilling Art. 20(1), and on
    the Commission list. -/
def isCritical (b : Benchmark) : Bool := wouldQualifyCritical b && b.onCommissionList

/-- Art. 24(1)(a): the 6-month average value within the Union reaches EUR 50 billion. -/
def meetsSignificantThreshold (b : Benchmark) : Bool :=
  decide (significantThreshold ≤ b.averageValue6m)

/-- Art. 24(1) and Art. 3(1)(26): a benchmark which is not critical is significant where it
    reaches the threshold of point (a) or is designated under point (b). -/
def isSignificant (b : Benchmark) : Bool :=
  !isCritical b && (meetsSignificantThreshold b || b.designatedSignificant)

/-- Arts. 20 and 24: the category of a benchmark after Regulation (EU) 2025/914. -/
inductive Category where
  /-- Art. 20: critical. -/
  | critical
  /-- Art. 24: significant. -/
  | significant
  /-- Neither (Art. 26 on non-significant benchmarks was deleted by 2025/914). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 20 and 24: category of a benchmark. -/
def category (b : Benchmark) : Category :=
  if isCritical b then .critical else if isSignificant b then .significant else .other

/-- Art. 2(1c): commodity benchmark based on contributed input data subject to Art. 19 and
    Annex II. -/
def annexIICommodity (b : Benchmark) : Bool :=
  b.isCommodity && b.contributedInput &&
    !(b.regulatedData || b.majoritySupervised || (isCritical b && b.preciousMetal))

/-- Art. 2(1a): Titles II, III (except Arts. 23a to 23c), IV, V and VI apply to the benchmark. -/
def titlesApply (b : Benchmark) : Bool := isCritical b || isSignificant b || b.hasClimateLabel

/-! ## Category theorems -/

/-- Art. 24(1): a critical benchmark is never significant (the categories are exclusive). -/
theorem critical_not_significant (b : Benchmark) (h : isCritical b = true) :
    isSignificant b = false := by
  simp [isSignificant, h]

/-- Art. 24(1): a significant benchmark is never critical. -/
theorem significant_not_critical (b : Benchmark) (h : isSignificant b = true) :
    isCritical b = false := by
  cases hc : isCritical b
  · rfl
  · rw [critical_not_significant b hc] at h; exact absurd h (by decide)

/-- Arts. 20 and 24: `category` returns `critical` exactly for critical benchmarks. -/
theorem category_critical_iff (b : Benchmark) : category b = .critical ↔ isCritical b = true := by
  unfold category
  by_cases h : isCritical b = true
  · simp [h]
  · by_cases h2 : isSignificant b = true <;> simp [h, h2]

/-- Art. 3(1)(25): a regulated-data benchmark is never critical, however large. -/
theorem regulatedData_not_critical (b : Benchmark) (h : b.regulatedData = true) :
    isCritical b = false := by
  simp [isCritical, wouldQualifyCritical, h]

/-- Arts. 3(1)(25) and 24(1)(a): a regulated-data benchmark reaching EUR 50 billion on average
    is significant (Art. 17(2) doubt in the module docstring). -/
theorem regulatedData_significant (b : Benchmark) (h1 : b.regulatedData = true)
    (h2 : significantThreshold ≤ b.averageValue6m) : isSignificant b = true := by
  simp [isSignificant, regulatedData_not_critical b h1, meetsSignificantThreshold, h2]

/-- Art. 20(1): a benchmark of a third-country administrator is never critical. -/
theorem thirdCountry_not_critical (b : Benchmark) (h : b.location = .thirdCountry) :
    isCritical b = false := by
  simp [isCritical, wouldQualifyCritical, art20Condition, h]

/-- Art. 24(1)(a): a third-country benchmark reaching EUR 50 billion on average is significant. -/
theorem thirdCountry_significant (b : Benchmark) (h1 : b.location = .thirdCountry)
    (h2 : significantThreshold ≤ b.averageValue6m) : isSignificant b = true := by
  simp [isSignificant, thirdCountry_not_critical b h1, meetsSignificantThreshold, h2]

/-- Arts. 3(1)(25) and 24(1): a benchmark taken off the Commission list that reaches EUR 50
    billion on average becomes significant. -/
theorem delisted_significant (b : Benchmark) (h1 : b.onCommissionList = false)
    (h2 : significantThreshold ≤ b.averageValue6m) : isSignificant b = true := by
  simp [isSignificant, isCritical, h1, meetsSignificantThreshold, h2]

/-- Art. 2(1a): every critical benchmark is in the scope of Titles II to VI. -/
theorem critical_titlesApply (b : Benchmark) (h : isCritical b = true) : titlesApply b = true := by
  simp [titlesApply, h]

/-- Art. 2(1a): every significant benchmark is in the scope of Titles II to VI. -/
theorem significant_titlesApply (b : Benchmark) (h : isSignificant b = true) :
    titlesApply b = true := by
  simp [titlesApply, h]

/-- Arts. 20(1)(a) and 24(1)(a): on one and the same figure, the EUR 500 billion threshold
    implies the EUR 50 billion threshold. -/
theorem criticalThreshold_implies_significantThreshold (v : Nat) (h : criticalThreshold ≤ v) :
    significantThreshold ≤ v := by
  unfold criticalThreshold significantThreshold eurBn at *
  omega

/-- Arts. 20(1)(b) and 24(1)(a): counterexample to "critical implies the EUR 50 billion
    threshold": a nationally recognised critical benchmark used for EUR 25 billion. -/
def nationalCriticalWitness : Benchmark :=
  { kind := .interestRate, contributedInput := true, majoritySupervised := true,
    totalValue := eurBn 30, averageValue6m := eurBn 25, nationallyRecognised := true,
    onCommissionList := true }

/-- Arts. 20(1)(b) and 24(1): the witness is critical, below EUR 50 billion and not
    significant (non-vacuity of the critical category below the Art. 24 threshold). -/
theorem nationalCritical_below_threshold :
    isCritical nationalCriticalWitness = true ∧
      meetsSignificantThreshold nationalCriticalWitness = false ∧
      isSignificant nationalCriticalWitness = false := by decide

/-- Art. 20(1): the conditions are monotone in the total value. -/
theorem art20Condition_mono (b : Benchmark) (v : Nat) (hv : b.totalValue ≤ v)
    (h : art20Condition b = true) : art20Condition { b with totalValue := v } = true := by
  simp only [art20Condition, art20c, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
    at h ⊢
  obtain ⟨hl, h⟩ := h
  refine ⟨hl, ?_⟩
  rcases h with ((h | h) | h) | h
  · exact Or.inl (Or.inl (Or.inl (Nat.le_trans h hv)))
  · exact Or.inl (Or.inl (Or.inr h))
  · exact Or.inl (Or.inr ⟨⟨Nat.le_trans h.1.1 hv, h.1.2⟩, h.2⟩)
  · exact Or.inr h

/-- Art. 24(1)(a): reaching the threshold is monotone in the average value. -/
theorem meetsSignificantThreshold_mono (b : Benchmark) (v : Nat) (hv : b.averageValue6m ≤ v)
    (h : meetsSignificantThreshold b = true) :
    meetsSignificantThreshold { b with averageValue6m := v } = true := by
  simp only [meetsSignificantThreshold, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h hv

/-! ## Scope (Art. 2) -/

/-- Art. 2(2)(a) to (f), (h), (i): persons and benchmarks excluded from the Regulation. -/
inductive Art2Exclusion where
  /-- Art. 2(2)(a): a central bank. -/
  | centralBank
  /-- Art. 2(2)(b): a public authority, for public policy purposes. -/
  | publicAuthority
  /-- Art. 2(2)(c): a CCP, for reference or settlement prices for risk management. -/
  | ccpPrices
  /-- Art. 2(2)(d): a single reference price for a financial instrument. -/
  | singleReferencePrice
  /-- Art. 2(2)(e): the press, merely publishing or referring to a benchmark. -/
  | press
  /-- Art. 2(2)(f): a lender publishing its own borrowing rates. -/
  | ownBorrowingRates
  /-- Art. 2(2)(h): an index provider unaware of the use as a benchmark. -/
  | unawareProvider
  /-- Art. 2(2)(i): a spot foreign exchange benchmark designated under Art. 18a(1). -/
  | designatedSpotFX
  deriving DecidableEq, Repr

/-- Art. 2(2)(g): commodity benchmark with a majority of non-supervised contributors and at most
    EUR 200 million of average notional value over 12 months. -/
def commodityExcluded (b : Benchmark) : Bool :=
  b.isCommodity && b.contributedInput && !b.majoritySupervised &&
    decide (b.averageNotional12m ≤ commodityExclusionThreshold)

/-- Art. 2(1), (2): the Regulation applies, given the exclusions of Art. 2(2) that hold. -/
def regulationApplies (exclusions : List Art2Exclusion) (b : Benchmark) : Bool :=
  exclusions.isEmpty && !commodityExcluded b

/-- Art. 2(2)(g): a lower notional value keeps the exclusion. -/
theorem commodityExcluded_antitone (b : Benchmark) (v : Nat) (hv : v ≤ b.averageNotional12m)
    (h : commodityExcluded b = true) :
    commodityExcluded { b with averageNotional12m := v } = true := by
  simp only [commodityExcluded, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans hv h.2⟩

/-- Art. 2(1c)(a): a regulated-data commodity benchmark is not subject to Annex II. -/
theorem regulatedData_not_annexII (b : Benchmark) (h : b.regulatedData = true) :
    annexIICommodity b = false := by
  simp [annexIICommodity, h]

/-- Art. 18a(1): exemption criteria for a third-country spot foreign exchange benchmark:
    (a) currency controls and (b) frequent hedging use or no Union alternative. -/
def spotFXExemptionCriteria (currencyControls hedgingUse noUnionAlternative : Bool) : Bool :=
  currencyControls && (hedgingUse || noUnionAlternative)

/-- Art. 18a(3): date by which the Commission lists the exempted spot FX benchmarks. -/
def spotFXListDeadline : Date := ⟨2026, 6, 9⟩

/-! ## Interest rate benchmarks and exemptions (Arts. 18 and 25) -/

/-- Arts. 18, 25(1) and 25(10): an administrator may choose not to apply the Art. 25(1)
    provisions to a significant benchmark that is neither an interest rate nor a commodity
    benchmark. -/
def art25ExemptionAvailable (b : Benchmark) : Bool :=
  isSignificant b && !b.isInterestRate && !b.isCommodity

/-- Art. 25(4): last day for the competent authority to impose additional requirements, 30 days
    from the notification (Reg 1182/71). -/
def art25DecisionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.days 30)

/-- Arts. 18 and 25: no exemption for interest rate benchmarks. -/
theorem interestRate_no_art25 (b : Benchmark) (h : b.kind = .interestRate) :
    art25ExemptionAvailable b = false := by
  simp [art25ExemptionAvailable, Benchmark.isInterestRate, h]

/-! ## Critical benchmarks: recognition and mandatory administration (Arts. 20, 21) -/

/-- Art. 20(4): last day for the ESMA opinion, six weeks from the notification (Reg 1182/71). -/
def esmaOpinionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 6)

/-- Art. 21(1)(b): last day for the administrator's assessment, four weeks from its notification
    (Reg 1182/71). -/
def cessationAssessmentDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 4)

/-- Arts. 21(3) and 23(6): an initial period followed by extensions, in months. -/
structure ExtensionPlan where
  /-- Art. 21(3) first subparagraph, Art. 23(6)(a): initial period. -/
  initialMonths : Nat
  /-- Art. 21(3) second subparagraph, Art. 23(6)(b): extensions. -/
  extensions : List Nat
  deriving Repr

/-- Arts. 21(3) and 23(6): total length of a plan, in months. -/
def ExtensionPlan.total (p : ExtensionPlan) : Nat :=
  p.initialMonths + p.extensions.foldr (· + ·) 0

/-- Arts. 21(3) and 23(6): initial period and each extension at most 12 months, at most five
    years in total. -/
def ExtensionPlan.valid (p : ExtensionPlan) : Bool :=
  decide (p.initialMonths ≤ 12) && p.extensions.all (fun m => decide (m ≤ 12)) &&
    decide (p.total ≤ 60)

/-- Arts. 21(3) and 23(6): a valid plan never exceeds five years. -/
theorem ExtensionPlan.valid_total_le (p : ExtensionPlan) (h : p.valid = true) : p.total ≤ 60 := by
  simp only [ExtensionPlan.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Arts. 21(3) and 23(6): a valid plan has an initial period of at most 12 months. -/
theorem ExtensionPlan.valid_initial_le (p : ExtensionPlan) (h : p.valid = true) :
    p.initialMonths ≤ 12 := by
  simp only [ExtensionPlan.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 23(6) second subparagraph: 12 months plus four 12-month extensions reach exactly the
    five-year maximum (non-vacuity). -/
theorem fiveYears_valid : (ExtensionPlan.mk 12 [12, 12, 12, 12]).valid = true := by decide

/-- Art. 23(6) second subparagraph: a fifth 12-month extension is not allowed, although each
    extension respects the 12-month limit (counterexample). -/
theorem sixPeriods_invalid : (ExtensionPlan.mk 12 [12, 12, 12, 12, 12]).valid = false := by
  decide

/-! ## Mandatory contribution (Art. 23) -/

/-- Art. 23(1): the mandatory contribution regime applies to critical benchmarks based on
    submissions by contributors the majority of which are supervised entities. -/
def art23Applies (b : Benchmark) : Bool := isCritical b && b.majoritySupervised

/-- Art. 23(3): last day for the administrator's assessment, 14 days after the contributor's
    notification (Reg 1182/71). -/
def contributorExitAssessmentDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.days 14)

/-- Art. 23(5): maximum interim period of compelled contribution, four weeks, in days. -/
def interimMaxDays : Nat := 28

/-- Art. 23(5): an interim period of `days` days is allowed. -/
def interimOk (days : Nat) : Bool := decide (days ≤ interimMaxDays)

/-- Art. 23(12): the authority may compel a supervised contributor (para. 5, 6(a) to (c)); for a
    benchmark critical only by national recognition (Art. 20(1)(b)) only contributors located in
    its Member State. -/
def mayCompelContributor (b : Benchmark) (onlyNationallyCritical contributorInSameState : Bool) :
    Bool :=
  art23Applies b && (!onlyNationallyCritical || contributorInSameState)

/-- Art. 23(1): a regulated-data benchmark is never subject to mandatory contribution. -/
theorem regulatedData_no_art23 (b : Benchmark) (h : b.regulatedData = true) :
    art23Applies b = false := by
  simp [art23Applies, regulatedData_not_critical b h]

/-! ## Significant benchmarks: designation and notification (Arts. 24, 24a) -/

/-- Art. 24(2) third subparagraph: earliest day for a notice of the competent authority or ESMA,
    10 working days after informing the administrator. -/
def earliestThresholdNotice (hol : List Date) (informed : Date) : Nat :=
  addWorkingDays hol informed.toDays 10

/-- Art. 24(3) third subparagraph: last day for observations on a draft designation, 15 working
    days from its notification. -/
def observationsDeadline (hol : List Date) (notified : Date) : Nat :=
  addWorkingDays hol notified.toDays 15

/-- Art. 24(4): last day for the ESMA advice, 3 months from the consultation (Reg 1182/71). -/
def esmaAdviceDeadline (hol : List Date) (consulted : Date) : Nat :=
  periodEnd hol consulted (.months 3)

/-- Art. 24(3) first subparagraph: conditions for designation by a national competent authority
    of a benchmark of a Union administrator below the threshold. -/
def nationalDesignationConditions (b : Benchmark) (designatedElsewhere : Bool) : Bool :=
  decide (b.location = .inUnion) && !meetsSignificantThreshold b && b.fewSubstitutes &&
    b.severeImpact && !designatedElsewhere

/-- Art. 24(6): conditions for designation by ESMA of a third-country benchmark below the
    threshold. -/
def esmaDesignationConditions (b : Benchmark) : Bool :=
  decide (b.location = .thirdCountry) && !meetsSignificantThreshold b && b.fewSubstitutes &&
    b.severeImpact

/-- Art. 24(7): designation on a written request of a Union administrator, below EUR 50 billion
    and at least EUR 20 billion over the last 6 months; refused if the request was inaccurate or
    misleading. -/
def optInEligible (b : Benchmark) (writtenRequest misleading : Bool) : Bool :=
  decide (b.location = .inUnion) && !meetsSignificantThreshold b && writtenRequest &&
    decide (optInThreshold ≤ b.averageValue6m) && !misleading

/-- Art. 24(8) first subparagraph: lifting of an Art. 24(7) designation may be requested at the
    earliest 4 years after the designation. -/
def liftRequestAllowed (designated request : Date) : Bool :=
  decide (designated.addMonths 48 ≤ request)

/-- Art. 24(8) second subparagraph: the designation is revoked unless Art. 24(1)(a) or the
    Art. 24(3) conditions are fulfilled. -/
def liftDesignation (b : Benchmark) (art24_3Conditions : Bool) : Bool :=
  !meetsSignificantThreshold b && !art24_3Conditions

/-- Art. 24(8) third subparagraph: last day for the decision, 3 months from the request
    (Reg 1182/71). -/
def liftDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 24(8) fourth subparagraph: the revocation takes effect at the latest 12 months after
    its publication. -/
def liftEffectOk (published effect : Date) : Bool :=
  decide (effect ≤ published.addMonths 12)

/-- Art. 24(7): an opt-in candidate never already reaches the Art. 24(1)(a) threshold. -/
theorem optIn_below_threshold (b : Benchmark) (w m : Bool) (h : optInEligible b w m = true) :
    b.averageValue6m < significantThreshold := by
  simp only [optInEligible, meetsSignificantThreshold, Bool.and_eq_true, Bool.not_eq_true',
    decide_eq_false_iff_not, decide_eq_true_eq] at h
  omega

/-- Art. 24a: the route the administrator of a significant benchmark must seek. -/
inductive Art24aRoute where
  /-- Art. 24a(1), (2), (4): authorisation or registration under Art. 34. -/
  | authorisationOrRegistration
  /-- Art. 24a(1)(a), (b), (3): recognition (Art. 32) or endorsement (Art. 33). -/
  | recognitionOrEndorsement
  /-- Art. 24a(1), (3): nothing to seek, the benchmark is covered by an Art. 30 equivalence
      decision. -/
  | coveredByEquivalence
  deriving DecidableEq, Repr

/-- Art. 24a(1), (3): route for a significant benchmark, given an Art. 30 equivalence decision
    covering it. -/
def art24aRoute (b : Benchmark) (equivalence : Bool) : Art24aRoute :=
  match b.location with
  | .inUnion => .authorisationOrRegistration
  | .thirdCountry => if equivalence then .coveredByEquivalence else .recognitionOrEndorsement

/-- Art. 24a(1) to (4): last day to seek authorisation, registration, recognition or
    endorsement, 60 working days from the notification or designation. -/
def art24aDeadline (hol : List Date) (notification : Date) : Nat :=
  addWorkingDays hol notification.toDays 60

/-- Art. 24a(6)(a) to (f): grounds for a public notice that a significant benchmark does not
    comply. -/
inductive NoticeGround where
  /-- Art. 24a(6)(a): no procedure initiated within 60 working days. -/
  | notInitiated
  /-- Art. 24a(6)(b): the procedure failed. -/
  | procedureFailed
  /-- Art. 24a(6)(c): registration withdrawn by ESMA under Art. 31. -/
  | registrationWithdrawn
  /-- Art. 24a(6)(d): recognition withdrawn or suspended under Art. 32(8). -/
  | recognitionWithdrawn
  /-- Art. 24a(6)(e): endorsement ceased under Art. 33(6). -/
  | endorsementCeased
  /-- Art. 24a(6)(f): authorisation or registration withdrawn or suspended under Art. 35. -/
  | authorisationWithdrawn
  deriving DecidableEq, Repr

/-- Art. 24a(6)(a): no procedure initiated by day `today` triggers a notice once the 60 working
    days have passed. -/
def noticeForInaction (hol : List Date) (notification : Date) (initiated : Bool) (today : Nat) :
    Bool :=
  !initiated && decide (art24aDeadline hol notification < today)

/-- Art. 24a: the 60 working days take at least 60 calendar days. -/
theorem art24aDeadline_ge (hol : List Date) (n : Date) : n.toDays + 60 ≤ art24aDeadline hol n :=
  le_addWorkingDays hol n.toDays 60

/-- Art. 24a(6)(a): no notice for inaction before the deadline. -/
theorem noNotice_before_deadline (hol : List Date) (n : Date) (i : Bool) (t : Nat)
    (ht : t ≤ art24aDeadline hol n) : noticeForInaction hol n i t = false := by
  simp only [noticeForInaction]
  have : ¬ art24aDeadline hol n < t := by omega
  simp [this]

/-! ## Use by supervised entities (Art. 29) -/

/-- Art. 29(1): register requirement for critical, Annex II commodity, CTB and PAB
    benchmarks. -/
def registerRequired (b : Benchmark) : Bool :=
  isCritical b || annexIICommodity b || b.hasClimateLabel

/-- Art. 29(1): facts relevant to adding a new reference. -/
structure UseStatus where
  /-- Art. 24a(6): the benchmark is the object of a public notice. -/
  publicNotice : Bool := false
  /-- Art. 29(1) third subparagraph: use allowed by ESMA or the competent authority. -/
  derogation : Bool := false
  /-- Art. 36: the administrator is included in the register. -/
  administratorRegistered : Bool := false
  deriving Repr

/-- Art. 29(1) first subparagraph: a supervised entity may add a new reference to the
    benchmark. -/
def mayAddNewReference (b : Benchmark) (s : UseStatus) : Bool :=
  (!(isSignificant b && s.publicNotice) || s.derogation) &&
    (!registerRequired b || s.administratorRegistered)

/-- Art. 29(1) third subparagraph: the derogation lasts between 6 and 24 months. -/
def derogationMonthsOk (m : Nat) : Bool := decide (6 ≤ m) && decide (m ≤ 24)

/-- Art. 29(1b): last day to replace a benchmark subject to a public notice in existing
    contracts or instruments, 6 months from the notice (Reg 1182/71). -/
def replacementDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.months 6)

/-- Art. 29(1) after Regulation (EU) 2025/914: a benchmark that is neither significant nor
    subject to the register requirement is not restricted. -/
theorem art29_unrestricted (b : Benchmark) (s : UseStatus) (h1 : isSignificant b = false)
    (h2 : registerRequired b = false) : mayAddNewReference b s = true := by
  simp [mayAddNewReference, h1, h2]

/-- Art. 29(1): a critical benchmark whose administrator is not registered cannot be newly
    referenced, whatever the derogation. -/
theorem critical_unregistered_blocked (b : Benchmark) (s : UseStatus) (h : isCritical b = true)
    (hr : s.administratorRegistered = false) : mayAddNewReference b s = false := by
  simp [mayAddNewReference, registerRequired, h, hr]

/-! ## Third-country regimes (Arts. 30 to 33, 51(5)) -/

/-- Arts. 30, 32 and 33: status of a third-country administrator or benchmark. -/
structure ThirdCountryStatus where
  /-- Art. 30(1)(a): equivalence decision under Art. 30(2) or (3). -/
  equivalenceDecision : Bool := false
  /-- Art. 30(1)(b): administrator authorised or registered and supervised in the third
      country. -/
  supervisedThere : Bool := false
  /-- Art. 30(1)(c): consent and list of benchmarks notified to ESMA. -/
  consentNotified : Bool := false
  /-- Art. 30(1)(d): cooperation arrangements operational. -/
  cooperationOperational : Bool := false
  /-- Art. 32: recognition granted. -/
  recognised : Bool := false
  /-- Art. 33: endorsement authorised. -/
  endorsed : Bool := false
  deriving Repr

/-- Art. 30(1): conditions (a) to (d) for inclusion in the register under equivalence. -/
def equivalenceRoute (s : ThirdCountryStatus) : Bool :=
  s.equivalenceDecision && s.supervisedThere && s.consentNotified && s.cooperationOperational

/-- Arts. 30 to 33: the third-country benchmark may be used in the Union through one of the
    three regimes. -/
def thirdCountryRegime (s : ThirdCountryStatus) : Bool :=
  equivalenceRoute s || s.recognised || s.endorsed

/-- Art. 31(2)(b): ESMA informed the third-country authority at least 30 days before
    withdrawing a registration. -/
def withdrawalNoticeOk (informed withdrawal : Date) : Bool :=
  decide (informed.toDays + 30 ≤ withdrawal.toDays)

/-- Art. 32(2) first subparagraph: provisions from which a recognised administrator is exempt,
    Art. 11(4) and Arts. 16, 20, 21 and 23. -/
def recognitionExemptProvisions : List String := ["11(4)", "16", "20", "21", "23"]

/-- Art. 32(5) second subparagraph: last day for ESMA's completeness check, 15 working days. -/
def recognitionCompletenessDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 15

/-- Art. 32(5) third subparagraph: last day for ESMA's verification, 90 working days from the
    complete application. -/
def recognitionDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 90

/-- Art. 33(1): conditions for an endorsement: endorsing administrator located in the Union and
    authorised or registered under Art. 34, with a defined role able to monitor the provision,
    and (a) requirements at least as stringent, (b) expertise, (c) an objective reason. -/
def endorsementEligible (endorserAuthorisedInUnion monitoringRole asStringent expertise
    objectiveReason : Bool) : Bool :=
  endorserAuthorisedInUnion && monitoringRole && asStringent && expertise && objectiveReason

/-- Art. 33(3): last day for ESMA's decision on an endorsement, 90 working days from the
    application. -/
def endorsementDecisionDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 90

/-- Art. 51(5) first subparagraph: cut-off date for adding references to third-country
    benchmarks without equivalence, recognition or endorsement (Assumptions). -/
def thirdCountryCutoff : Date := ⟨2023, 12, 31⟩

/-- Art. 51(5) third subparagraph: date by which ESMA must have received the application. -/
def climateApplicationCutoff : Date := ⟨2025, 12, 31⟩

/-- Art. 51(5): facts on a use of a third-country benchmark. -/
structure Transitional where
  /-- Art. 51(5) first subparagraph: date on which the reference was (or is) added. -/
  referenceAdded : Date
  /-- Art. 51(5) second subparagraph: administrator relocated from the Union to a third country
      during the transitional period (the first subparagraph does not apply). -/
  relocated : Bool := false
  /-- Art. 51(5) third subparagraph: date of receipt by ESMA of an application for recognition
      or endorsement. -/
  application : Option Date := none
  /-- Art. 51(5) third subparagraph: recognition or endorsement refused. -/
  refused : Bool := false
  deriving Repr

/-- Art. 51(5) third subparagraph: a pending application for a CTB, PAB or Annex II commodity
    benchmark received by 31 December 2025 and not refused. -/
def pendingClimateApplication (b : Benchmark) (t : Transitional) : Bool :=
  (b.hasClimateLabel || annexIICommodity b) && !t.refused &&
    match t.application with
    | some d => decide (d ≤ climateApplicationCutoff)
    | none => false

/-- Art. 51(5): the use of a third-country benchmark is permitted. -/
def art51_5Permitted (b : Benchmark) (s : ThirdCountryStatus) (t : Transitional) : Bool :=
  thirdCountryRegime s || (!t.relocated && decide (t.referenceAdded < thirdCountryCutoff)) ||
    pendingClimateApplication b t

/-- Art. 51(5): a reference added earlier is permitted whenever a later one is. -/
theorem art51_5_earlier (b : Benchmark) (s : ThirdCountryStatus) (t : Transitional) (d : Date)
    (hd : d ≤ t.referenceAdded) (h : art51_5Permitted b s t = true) :
    art51_5Permitted b s { t with referenceAdded := d } = true := by
  unfold art51_5Permitted pendingClimateApplication at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr ⟨h.1, Nat.lt_of_le_of_lt hd h.2⟩)
  · exact Or.inr h

/-- Arts. 30 to 33: any of the three regimes permits the use, whatever the date. -/
theorem regime_permits (b : Benchmark) (s : ThirdCountryStatus) (t : Transitional)
    (h : thirdCountryRegime s = true) : art51_5Permitted b s t = true := by
  simp [art51_5Permitted, h]

/-! ## Authorisation and registration (Arts. 34, 35) -/

/-- Art. 34(1)(a): the indices provided require authorisation or registration. -/
def needsAdministratorStatus (bs : List Benchmark) : Bool :=
  bs.any fun b => isCritical b || isSignificant b || annexIICommodity b || b.hasClimateLabel

/-- Art. 34(1)(b): registration (rather than authorisation) is available to a supervised entity
    other than an administrator, allowed by its sectoral rules, none of whose indices would
    qualify as critical or is an Annex II commodity benchmark. -/
def registrationAvailable (supervisedEntity sectoralOk : Bool) (bs : List Benchmark) : Bool :=
  supervisedEntity && sectoralOk && bs.all (fun b => !wouldQualifyCritical b && !annexIICommodity b)

/-- Art. 34(1)(b): registration is never available to a provider of a critical benchmark. -/
theorem registration_no_critical (se ok : Bool) (bs : List Benchmark) (b : Benchmark)
    (h : registrationAvailable se ok bs = true) (hb : b ∈ bs) : isCritical b = false := by
  simp only [registrationAvailable, Bool.and_eq_true, List.all_eq_true] at h
  have hx := h.2 b hb
  simp only [Bool.not_eq_true'] at hx
  simp [isCritical, hx.1]

/-- Art. 34(1a): Art. 20(1)(a) or (c) criteria (Assumptions), Union administrator, not
    regulated-data. -/
def criticalAOrC (b : Benchmark) : Bool :=
  decide (b.location = .inUnion) && !b.regulatedData &&
    (decide (criticalThreshold ≤ b.totalValue) || art20c b)

/-- Art. 34(1a): the application is addressed to ESMA. -/
def esmaCompetent (bs : List Benchmark) (endorsementApplication : Bool) : Bool :=
  endorsementApplication || bs.any criticalAOrC

/-- Art. 34(1a): a benchmark critical only by national recognition (Art. 20(1)(b)) stays with
    the national competent authority (witness). -/
theorem nationalCritical_not_esma : esmaCompetent [nationalCriticalWitness] false = false := by
  decide

/-- Art. 34(3): last day for the application, 30 working days from the agreement to use the
    index. -/
def applicationDeadline (hol : List Date) (agreement : Date) : Nat :=
  addWorkingDays hol agreement.toDays 30

/-- Art. 34(5): last day for the completeness check, 15 working days from receipt. -/
def completenessDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 15

/-- Art. 34(6)(a): last day for the authorisation decision, four months from the complete
    application (Reg 1182/71). -/
def authorisationDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 4)

/-- Art. 34(6)(b): last day for the registration decision, 45 working days from the complete
    application. -/
def registrationDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 45

/-- Art. 34(6) second subparagraph and Art. 34(7): notification of the decision to the
    applicant and to ESMA within five working days of its adoption. -/
def decisionNotificationDeadline (hol : List Date) (adopted : Nat) : Nat :=
  addWorkingDays hol adopted 5

/-- Art. 34(6)(a): the authorisation decision is due no earlier than four calendar months. -/
theorem authorisationDecision_after (hol : List Date) (c : Date) :
    (c.addMonths 4).toDays ≤ authorisationDecisionDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 4)

/-- Art. 34(5), (6)(b): the completeness check ends before the registration decision period
    counted from the same day. -/
theorem completeness_before_registration (hol : List Date) (d : Date) :
    completenessDeadline hol d ≤ registrationDecisionDeadline hol d :=
  addWorkingDays_mono hol d.toDays (by decide)

/-- Art. 35(1)(a) to (d): grounds for withdrawal or suspension of authorisation or
    registration. -/
inductive WithdrawalGround where
  /-- Art. 35(1)(a): express renunciation. -/
  | renounced
  /-- Art. 35(1)(a): no benchmarks provided for the preceding 12 months. -/
  | dormant (months : Nat)
  /-- Art. 35(1)(b): false statements or other irregular means. -/
  | irregularMeans
  /-- Art. 35(1)(c): conditions no longer met. -/
  | conditionsNotMet
  /-- Art. 35(1)(d): serious or repeated infringements. -/
  | seriousInfringement
  deriving DecidableEq, Repr

/-- Art. 35(1): the ground allows withdrawal or suspension (dormancy only from 12 months). -/
def WithdrawalGround.valid : WithdrawalGround → Bool
  | .dormant m => decide (12 ≤ m)
  | _ => true

/-! ## Application and transitional dates (Arts. 51, 59) -/

/-- Art. 59 second paragraph: the Regulation applies from 1 January 2018. -/
def applicationDate : Date := ⟨2018, 1, 1⟩

/-- Regulation (EU) 2025/914: date from which the narrowed scope applies (inferred,
    Assumptions); Art. 51(4c) refers to the register on the day before. -/
def scopeReformDate : Date := ⟨2026, 1, 1⟩

/-- Art. 51(4c) first and second subparagraphs: end of the retained register status and of the
    designation window for registered benchmarks. -/
def legacyStatusEnd : Date := ⟨2026, 9, 30⟩

/-- Art. 51(4c)(d): last day for a request under Art. 24(7) that spares re-application. -/
def optInRequestCutoff : Date := ⟨2027, 1, 1⟩

/-- Art. 51(4c) second subparagraph: an administrator included in the register on 31 December
    2025 keeps that status on day `d`. -/
def legacyStatusRetained (inRegisterEnd2025 : Bool) (d : Date) : Bool :=
  inRegisterEnd2025 && decide (d ≤ legacyStatusEnd)

/-- Art. 51(4c)(d): no re-application where the Art. 24(7) request is made by 1 January 2027
    and leads to a designation. -/
def optInSparesReapplication (inRegisterEnd2025 : Bool) (request : Date) (designated : Bool) :
    Bool :=
  inRegisterEnd2025 && decide (request ≤ optInRequestCutoff) && designated

/-- Arts. 51(4c) and 59: the transitional dates are in order. -/
theorem transitional_dates_ordered :
    applicationDate < thirdCountryCutoff ∧ thirdCountryCutoff < climateApplicationCutoff ∧
      climateApplicationCutoff < scopeReformDate ∧ scopeReformDate < legacyStatusEnd ∧
      legacyStatusEnd < optInRequestCutoff := by decide

end EuLaw.Finance.Benchmarks
