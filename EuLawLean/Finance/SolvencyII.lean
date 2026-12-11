import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Solvency II: Directive 2009/138/EC, as amended by Directive (EU) 2025/2

Directive 2009/138/EC of the European Parliament and of the Council of 25 November 2009 on the
taking-up and pursuit of the business of Insurance and Reinsurance (Solvency II) (recast),
ELI http://data.europa.eu/eli/dir/2009/138/oj, as in force on 11 December 2026. Texts checked on
CELLAR on 11 December 2026.

## Versions and amendments

* Consolidated version in force: 02009L0138-20250117 (M1 2011/89 to M12 2023/2864). M10 is the
  Commission Notice 2021/C 423/12 (OJ C 423, 19.10.2021) adapting the euro amounts in line with
  inflation under Art. 300: Art. 4(1) EUR 5 400 000 and EUR 26 600 000 (base amounts EUR 5 million
  and EUR 25 million), Art. 4(1)(e) EUR 600 000 and EUR 2 700 000, Art. 129(1)(d) absolute floors
  EUR 2 700 000, 4 000 000, 3 900 000 and 1 300 000. Art. 300: revised amounts are implemented
  within 12 months of publication, so by 19 October 2022. No later inflation notice was found on
  CELLAR (query of the works linked to the Directive since June 2025).
* Directive (EU) 2025/2 of 27 November 2024 (OJ L, 2025/2, 8.1.2025), the Solvency II review, in
  force on 28 January 2025 (Art. 5: twentieth day after publication), transposition by
  29 January 2027 and application from 30 January 2027 (Art. 4(1)). CELLAR already holds the future
  consolidated version 02009L0138-20270130 (M13 = 2025/2); it was used to check the amended text.
  Relevant changes: Art. 4(1)(a) to (c) raised to EUR 15 000 000 and EUR 50 000 000 (point (e)
  unchanged); new Arts. 29a to 29e (small and non-complex undertakings); Art. 138(4) reworded
  (ESRB consultation moved to the EIOPA declaration); Art. 139 replaced (finance scheme also on a
  risk of non-compliance; asset measures to be considered if no winding-up within two months);
  new Art. 136a and Art. 144(4) (supervision continues after withdrawal until winding-up).
  Arts. 98, 101 and 129 are unchanged. The model switches on `application2025_2`.
* Directive (EU) 2025/1 (insurance recovery and resolution) does not amend this Directive.
* Commission Delegated Regulation (EU) 2015/35 (consolidated 02015R0035-20241114), cited only
  for Art. 82 (quantitative limits on tiers). Delegated Regulation (EU) 2026/269 (applicable from
  30 January 2027) does not change Art. 82.

## Modelled

* Art. 4: exclusion from scope due to size, all five conditions of paragraph 1 with the date
  switch, three consecutive years of excess (paragraph 2), applicants (paragraph 3), cessation
  (paragraph 4), cross-border activity and opting in (paragraphs 4 and 5).
* Arts. 29a to 29e (from 30 January 2027): profile of the undertaking, the criteria of
  Art. 29a(1) for two consecutive years, captives, the exclusions of Art. 29a(3), the
  two-month (four-month) opposition period of Art. 29b, cessation, Art. 29c(2) serious concern,
  the Art. 29d approval period.
* Arts. 93 to 96 (tiers), Art. 98 with Delegated Regulation 2015/35 Art. 82 (eligible amounts).
* Art. 101(3) (99.5 % Value-at-Risk over one year) and Art. 129(1)(c) (85 %), on equally likely
  loss scenarios; Art. 101(4) risk list.
* Art. 100 and Art. 128: coverage of the SCR and the MCR by eligible own funds.
* Art. 129: absolute floors, the 25 % to 45 % corridor, the resulting Minimum Capital Requirement,
  quarterly calculation and the explanation when a limit binds (paragraph 4).
* Arts. 138 and 139: duty to inform (three-month horizon), recovery plan, finance scheme and
  compliance deadlines with Reg 1182/71, exceptional adverse situations and progress reports.
* Art. 144: withdrawal of authorisation.
* Art. 300: revision of the euro amounts (HICP, rounding up to EUR 100 000, 5 % threshold).

Not modelled: authorisation, governance, ORSA, reporting, technical provisions and valuation,
the standard formula and internal models, investments, group supervision, winding-up, third
countries, transitional measures; Art. 138(5) (asset measures on SCR breach), Delegated
Regulation 2015/35 Art. 82(3) (restricted Tier 1 items) and Art. 253 (floor variants for life
undertakings also authorised for classes 1 and 2).

## Assumptions

* Amounts are in euro cents; percentages in basis points; 25 % and 45 % of the SCR and 20 % and
  50 % caps are rounded down to the cent; the "less than 15 %" Tier 3 cap is the largest cent
  amount strictly below 15 % of the SCR.
* The model applies from 19 October 2022 (the Art. 300 implementation deadline of the M10
  amounts); earlier amounts are not modelled. National transposition is assumed on time.
* Art. 4(1)(e): the four limits (EUR 600 000 of premiums, EUR 2 700 000 of provisions, 10 % of
  premiums, 10 % of provisions) are cumulative.
* Art. 4(2) and (4): the years of the history are assessed against the thresholds in force on
  the date of assessment.
* Art. 29a(1)(a)(ii), (b)(ii), (c)(v): "lower than either of the following thresholds" read as
  lower than at least one of EUR 20 000 000 and 10 % (`foreignPremiumOk`), as the French ("inferieur
  a l'un ou l'autre des seuils") and German ("niedriger als einer der folgenden Schwellenwerte")
  versions of Directive (EU) 2025/2 say; the stricter reading (lower than both) is
  `foreignPremiumOkStrict`, and it implies the first.
* Art. 29a(1): a composite whose life provisions are below 20 % of the total and whose non-life
  premiums are below 40 % of the total fits none of points (a) to (c); it is not classified
  (`profile_gap`).
* Art. 29b(5): "within the first six months of 30 January 2027" read, with the German version
  ("nach dem 30. Januar 2027"), Reg 1182/71 Art. 3 and the 31 July 2027 date of Art. 29d(4), as
  received from 30 January 2027 to 30 July 2027 inclusive.
* Art. 4(2) and (4): `exceedsAnyAmount` treats the two 10 % ratios of Art. 4(1)(e) like the
  amounts.
* Art. 138(4): the exceptional extension of at most seven years is added to the nine-month period
  (six months plus the three-month extension), so at most 93 months in all.
* Periods run under Regulation (EEC, Euratom) No 1182/71 with a list of public holidays given by
  the caller.
-/

namespace EuLaw.Finance.SolvencyII

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Calendar helpers -/

/-- Helper for Arts. 138 and 139: adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · have l1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    have l2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    simp only [Date.addMonths, Date.key]
    generalize min d.day _ = da at *
    generalize min d.day _ = db
    generalize d.year * 12 + (d.month - 1) = base at *
    omega

/-- Helper for Arts. 138 and 139: under Reg 1182/71 Art. 3, a longer period of months never ends
    earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have hm' : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hn' : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hl : (Period.months m).lastDay d ≤ (Period.months n).lastDay d :=
    addMonths_le_addMonths hd h
  have hw := nextWorkingDay_mono hol hl
  unfold periodEnd
  simp only [hm', hn', ↓reduceIte]
  exact Nat.max_le.mpr ⟨Nat.le_trans hw (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Helper for Arts. 138 and 139: the same, for the end dates. -/
theorem periodEndDate_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEndDate hol d (.months m) ≤ periodEndDate hol d (.months n) := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_months_mono hol hd hm h

/-! ## Units and dates -/

/-- Helper for Arts. 4, 29a and 129: an amount of `n` whole euro, in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Arts. 98 and 129: `bp` basis points of `x`, rounded down. -/
def pct (x bp : Nat) : Nat := x * bp / 10000

/-- Directive (EU) 2025/2, Art. 5: publication in the Official Journal on 8 January 2025, the
    starting point of entry into force. -/
def publication2025_2 : Date := ⟨2025, 1, 8⟩

/-- Directive (EU) 2025/2, Art. 5: entry into force on the twentieth day after publication. -/
def entryIntoForce2025_2 : Date :=
  Institutions.OfficialJournal.entryIntoForce publication2025_2 none

/-- Directive (EU) 2025/2, Art. 5: in force on 28 January 2025. -/
theorem entryIntoForce2025_2_eq : entryIntoForce2025_2 = ⟨2025, 1, 28⟩ := by decide

/-- Directive (EU) 2025/2, Art. 4(1): transposition deadline. -/
def transposition2025_2 : Date := ⟨2027, 1, 29⟩

/-- Directive (EU) 2025/2, Art. 4(1) second subparagraph: the measures apply from
    30 January 2027. -/
def application2025_2 : Date := ⟨2027, 1, 30⟩

/-- Art. 300 and Notice 2021/C 423/12: the revised amounts (M10) were published on
    19 October 2021. -/
def inflationNotice2021 : Date := ⟨2021, 10, 19⟩

/-- Art. 300, fourth paragraph: revised amounts are implemented within 12 months of
    publication. -/
def inflationImplementation2021 : Date := inflationNotice2021.addMonths 12

/-- Art. 300: the M10 amounts apply at the latest from 19 October 2022. -/
theorem inflationImplementation2021_eq : inflationImplementation2021 = ⟨2022, 10, 19⟩ := by
  decide

/-- Directive (EU) 2025/2, Art. 4(1): whether the amendments apply on date `d`. -/
def reviewApplies (d : Date) : Bool := decide (application2025_2 ≤ d)

/-- Directive (EU) 2025/2, Art. 4(1): the review does not yet apply on 11 December 2026. -/
theorem review_not_applicable_11_december_2026 : reviewApplies ⟨2026, 12, 11⟩ = false := by
  decide

/-! ## Art. 300: revision of the euro amounts -/

/-- Art. 300: rounding up to a multiple of EUR 100 000. -/
def roundUpTo100k (x : Nat) : Nat := (x + eur 100000 - 1) / eur 100000 * eur 100000

/-- Art. 300 first paragraph: the base amount increased by the percentage change of the HICP since
    31 December 2015 (in basis points), rounded up to a multiple of EUR 100 000. -/
def revisedAmount (base hicpChangeBp : Nat) : Nat :=
  roundUpTo100k (base * (10000 + hicpChangeBp) / 10000)

/-- Art. 300 first and second paragraphs: no revision if the change since the previous revision
    is below 5 %. -/
def revise (base current hicpChangeBp changeSinceLastBp : Nat) : Nat :=
  if changeSinceLastBp < 500 then current else revisedAmount base hicpChangeBp

/-- Art. 300: a revision never lowers an amount below its base. -/
theorem base_le_revisedAmount (base bp : Nat) : base ≤ revisedAmount base bp := by
  unfold revisedAmount roundUpTo100k eur
  have h1 : base ≤ base * (10000 + bp) / 10000 := by
    apply (Nat.le_div_iff_mul_le (by decide)).mpr
    rw [Nat.mul_add]; omega
  omega

/-- Art. 4(1) base amounts before the revision published in Notice 2021/C 423/12 (as in the
    consolidated version 02009L0138-20210630). -/
def baseAmounts : List Nat := [eur 5000000, eur 25000000, eur 500000, eur 2500000]

/-- Art. 129(1)(d) base amounts set by Directive 2014/51/EU (M5), before the 2021 revision. -/
def baseFloors : List Nat := [eur 2500000, eur 3700000, eur 3600000, eur 1200000]

/-! ## Art. 4: exclusion from scope due to size -/

/-- Art. 4(1)(a), (b), (c) and (e): the euro amounts. -/
structure SizeThresholds where
  /-- Art. 4(1)(a): annual gross written premium income. -/
  premium : Nat
  /-- Art. 4(1)(b): technical provisions gross of reinsurance recoverables. -/
  provisions : Nat
  /-- Art. 4(1)(c): technical provisions of the group. -/
  groupProvisions : Nat
  /-- Art. 4(1)(e): reinsurance premiums. -/
  reinsurancePremium : Nat
  /-- Art. 4(1)(e): reinsurance technical provisions. -/
  reinsuranceProvisions : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1) as adapted by Notice 2021/C 423/12 (Art. 300), in force until 29 January 2027. -/
def thresholds2021 : SizeThresholds :=
  ⟨eur 5400000, eur 26600000, eur 26600000, eur 600000, eur 2700000⟩

/-- Art. 4(1) as amended by Directive (EU) 2025/2 Art. 1(2), from 30 January 2027; point (e)
    keeps the 2021 amounts. -/
def thresholds2027 : SizeThresholds :=
  ⟨eur 15000000, eur 50000000, eur 50000000, eur 600000, eur 2700000⟩

/-- Art. 4(1) with the date switch of Directive (EU) 2025/2 Art. 4(1). -/
def sizeThresholds (d : Date) : SizeThresholds :=
  if reviewApplies d then thresholds2027 else thresholds2021

/-- Art. 4(1): the figures of an insurance undertaking for one year, in cents. -/
structure SizeFigures where
  /-- Art. 4(1)(a): annual gross written premium income. -/
  premium : Nat
  /-- Art. 4(1)(b): technical provisions gross of reinsurance recoverables (Art. 76). -/
  provisions : Nat
  /-- Art. 4(1)(c): technical provisions of its group, 0 if it does not belong to a group. -/
  groupProvisions : Nat
  /-- Art. 4(1)(d): it covers liability, credit or suretyship risks that are not ancillary
      risks within the meaning of Art. 16(1). -/
  liabilityCreditSurety : Bool
  /-- Art. 4(1)(e): gross written premiums of its reinsurance operations. -/
  reinsurancePremium : Nat
  /-- Art. 4(1)(e): technical provisions of its reinsurance operations. -/
  reinsuranceProvisions : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): premiums do not exceed the amount. -/
def condPremium (t : SizeThresholds) (f : SizeFigures) : Bool := decide (f.premium ≤ t.premium)

/-- Art. 4(1)(b): technical provisions do not exceed the amount. -/
def condProvisions (t : SizeThresholds) (f : SizeFigures) : Bool :=
  decide (f.provisions ≤ t.provisions)

/-- Art. 4(1)(c): group technical provisions do not exceed the amount. -/
def condGroup (t : SizeThresholds) (f : SizeFigures) : Bool :=
  decide (f.groupProvisions ≤ t.groupProvisions)

/-- Art. 4(1)(d): no liability, credit or suretyship business beyond ancillary risks. -/
def condLines (f : SizeFigures) : Bool := !f.liabilityCreditSurety

/-- Art. 4(1)(e): reinsurance operations within all four limits (see Assumptions). -/
def condReinsurance (t : SizeThresholds) (f : SizeFigures) : Bool :=
  decide (f.reinsurancePremium ≤ t.reinsurancePremium) &&
  decide (f.reinsuranceProvisions ≤ t.reinsuranceProvisions) &&
  decide (f.reinsurancePremium * 10 ≤ f.premium) &&
  decide (f.reinsuranceProvisions * 10 ≤ f.provisions)

/-- Art. 4(1): all the conditions are fulfilled. -/
def meetsSizeConditions (t : SizeThresholds) (f : SizeFigures) : Bool :=
  condPremium t f && condProvisions t f && condGroup t f && condLines f && condReinsurance t f

/-- Art. 4(2): "any of the amounts set out in paragraph 1 is exceeded" (points (a), (b), (c)
    and (e) carry amounts). -/
def exceedsAnyAmount (t : SizeThresholds) (f : SizeFigures) : Bool :=
  !(condPremium t f && condProvisions t f && condGroup t f && condReinsurance t f)

/-- Art. 4(1): the exclusion requires every condition. -/
theorem meetsSizeConditions_iff (t : SizeThresholds) (f : SizeFigures) :
    meetsSizeConditions t f = true ↔
      condPremium t f = true ∧ condProvisions t f = true ∧ condGroup t f = true ∧
      condLines f = true ∧ condReinsurance t f = true := by
  simp only [meetsSizeConditions, Bool.and_eq_true, and_assoc]

/-- Art. 4(1)(a): premiums above the amount defeat the exclusion, whatever the rest. -/
theorem not_meets_of_premium {t : SizeThresholds} {f : SizeFigures}
    (h : t.premium < f.premium) : meetsSizeConditions t f = false := by
  have : condPremium t f = false := by
    simp only [condPremium, decide_eq_false_iff_not]; omega
  simp only [meetsSizeConditions, this, Bool.false_and]

/-- Art. 4(1)(d): liability, credit or suretyship business defeats the exclusion. -/
theorem not_meets_of_lines {t : SizeThresholds} {f : SizeFigures}
    (h : f.liabilityCreditSurety = true) : meetsSizeConditions t f = false := by
  simp only [meetsSizeConditions, condLines, h, Bool.not_true, Bool.and_false, Bool.false_and]

/-- Art. 4(1) and Directive (EU) 2025/2 Art. 1(2): every threshold rises or stays, so an
    undertaking that met the conditions before 30 January 2027 still meets them after. -/
theorem meets2027_of_meets2021 {f : SizeFigures}
    (h : meetsSizeConditions thresholds2021 f = true) :
    meetsSizeConditions thresholds2027 f = true := by
  rw [meetsSizeConditions_iff] at h ⊢
  obtain ⟨ha, hb, hc, hd, he⟩ := h
  refine ⟨?_, ?_, ?_, hd, he⟩
  · exact decide_eq_true (Nat.le_trans (of_decide_eq_true ha) (by decide))
  · exact decide_eq_true (Nat.le_trans (of_decide_eq_true hb) (by decide))
  · exact decide_eq_true (Nat.le_trans (of_decide_eq_true hc) (by decide))

/-- Art. 4(2): any amount exceeded in each of the three most recent years (the history lists
    the years most recent first). -/
def exceededThreeYears : List Bool → Bool
  | a :: b :: c :: _ => a && b && c
  | _ => false

/-- Art. 4(4)(a): no amount exceeded in any of the three previous years. -/
def clearThreeYears : List Bool → Bool
  | a :: b :: c :: _ => !a && !b && !c
  | _ => false

/-- Art. 4(2) and (4)(a): the two histories exclude each other. -/
theorem not_exceeded_and_clear (h : List Bool) :
    ¬ (exceededThreeYears h = true ∧ clearThreeYears h = true) := by
  match h with
  | [] => simp [exceededThreeYears]
  | [_] => simp [exceededThreeYears]
  | [_, _] => simp [exceededThreeYears]
  | a :: _ :: _ :: _ =>
    cases a <;> simp [exceededThreeYears, clearThreeYears]

/-- Art. 4(1), (2), (4) second subparagraph and (5): whether the Directive applies next year to an
    insurance undertaking that was excluded. A reinsurance undertaking is never excluded (Art. 4(1)
    names insurance undertakings only). -/
def appliesToExcluded (reinsurer crossBorder optedIn : Bool) (history : List Bool) : Bool :=
  reinsurer || crossBorder || optedIn || exceededThreeYears history

/-- Art. 4(4): the Directive ceases to apply when the supervisory authority has verified that no
    amount was exceeded in the three previous years and none is expected to be exceeded in the
    next five years; not while the undertaking acts under Arts. 145 to 149, nor if it chooses to
    stay authorised (Art. 4(5)). -/
def ceasesToApply (verified expectedToExceed crossBorder staysAuthorised : Bool)
    (history : List Bool) : Bool :=
  verified && clearThreeYears history && !expectedToExceed && !crossBorder && !staysAuthorised

/-- Art. 4(3) and (5): the Directive applies to an applicant expected to exceed an amount within
    five years, to one that does not meet the conditions, or to one that applies for
    authorisation anyway. -/
def appliesToApplicant (t : SizeThresholds) (f : SizeFigures)
    (reinsurer crossBorder expectedToExceed seeksAuthorisation : Bool) : Bool :=
  reinsurer || crossBorder || expectedToExceed || seeksAuthorisation ||
    !meetsSizeConditions t f

/-- Art. 4(2) and (4): the Directive cannot both start and cease to apply on the same history. -/
theorem not_ceases_of_exceeded {v e c s : Bool} {h : List Bool}
    (hx : exceededThreeYears h = true) : ceasesToApply v e c s h = false := by
  have hc : clearThreeYears h = false := by
    cases hh : clearThreeYears h
    · rfl
    · exact absurd ⟨hx, hh⟩ (not_exceeded_and_clear h)
  simp only [ceasesToApply, hc, Bool.and_false, Bool.false_and]

/-! ## Arts. 29a to 29e: small and non-complex undertakings (from 30 January 2027) -/

/-- Art. 29a(1): the figures of one financial year, in cents (ratios in basis points). -/
structure SNCUFigures where
  /-- Art. 29a(1)(a): technical provisions from life activities (Art. 76). -/
  lifeProvisions : Nat
  /-- Art. 29a(1): technical provisions from non-life activities. -/
  nonLifeProvisions : Nat
  /-- Art. 29a(1): annual gross written premiums from life activities. -/
  lifePremium : Nat
  /-- Art. 29a(1)(b)(iii): annual gross written premiums from non-life activities. -/
  nonLifePremium : Nat
  /-- Art. 29a(1)(a)(i): the interest rate risk submodule of Art. 105(5)(a). -/
  interestRateRisk : Nat
  /-- Art. 29a(1)(a)(ii): premiums from business in Member States other than the home one. -/
  foreignPremium : Nat
  /-- Art. 29a(1)(a)(iv): market risk module plus the listed counterparty and intangible
      charges. -/
  investmentRisk : Nat
  /-- Art. 29a(1)(a)(iv): total investments. -/
  totalInvestments : Nat
  /-- Art. 29a(1)(a)(v): reinsurance accepted. -/
  reinsuranceAccepted : Nat
  /-- Art. 29a(1)(b)(i): average combined ratio net of reinsurance over three years, in basis
      points. -/
  combinedRatioBp : Nat
  /-- Art. 29a(1)(b)(iv): premiums in classes 5 to 7, 11, 12, 14 and 15 of Annex I Part A. -/
  riskyClassesPremium : Nat
  /-- Art. 29a(1)(a)(vi): the Solvency Capital Requirement is complied with. -/
  scrComplied : Bool
  deriving DecidableEq, Repr

/-- Art. 29a(1): total technical provisions. -/
def SNCUFigures.totalProvisions (f : SNCUFigures) : Nat := f.lifeProvisions + f.nonLifeProvisions

/-- Art. 29a(1): total annual gross written premiums. -/
def SNCUFigures.totalPremium (f : SNCUFigures) : Nat := f.lifePremium + f.nonLifePremium

/-- Art. 29a(1)(a), (b) and (c): the three sets of criteria. -/
inductive SNCUProfile where
  /-- Art. 29a(1)(a): life provisions 20 % or more, non-life premiums below 40 %. -/
  | lifeOriented
  /-- Art. 29a(1)(b): non-life premiums 40 % or more, life provisions below 20 %. -/
  | nonLifeOriented
  /-- Art. 29a(1)(c): both shares at or above the thresholds. -/
  | mixed
  deriving DecidableEq, Repr

/-- Art. 29a(1)(a) and (c): life provisions are 20 % or more of the total. -/
def lifeHeavy (f : SNCUFigures) : Bool := decide (f.totalProvisions ≤ 5 * f.lifeProvisions)

/-- Art. 29a(1)(b) and (c): non-life premiums are 40 % or more of the total. -/
def nonLifeHeavy (f : SNCUFigures) : Bool := decide (2 * f.totalPremium ≤ 5 * f.nonLifePremium)

/-- Art. 29a(1): which set of criteria applies; `none` in the gap (see Assumptions). -/
def profile (f : SNCUFigures) : Option SNCUProfile :=
  match lifeHeavy f, nonLifeHeavy f with
  | true, false => some .lifeOriented
  | false, true => some .nonLifeOriented
  | true, true => some .mixed
  | false, false => none

/-- Art. 29a(1)(a)(i) and (c)(i): interest rate risk at most 5 % of technical provisions. -/
def interestRateOk (f : SNCUFigures) : Bool :=
  decide (20 * f.interestRateRisk ≤ f.totalProvisions)

/-- Art. 29a(1)(a)(ii), (b)(ii), (c)(v), lenient reading: lower than at least one of
    EUR 20 000 000 and 10 % of total premiums. -/
def foreignPremiumOk (f : SNCUFigures) : Bool :=
  decide (f.foreignPremium < eur 20000000) || decide (10 * f.foreignPremium < f.totalPremium)

/-- Art. 29a(1)(a)(ii), strict reading: lower than both thresholds. -/
def foreignPremiumOkStrict (f : SNCUFigures) : Bool :=
  decide (f.foreignPremium < eur 20000000) && decide (10 * f.foreignPremium < f.totalPremium)

/-- Art. 29a(1)(a)(ii): the strict reading implies the lenient one. -/
theorem foreignPremiumOk_of_strict {f : SNCUFigures} (h : foreignPremiumOkStrict f = true) :
    foreignPremiumOk f = true := by
  simp only [foreignPremiumOkStrict, Bool.and_eq_true] at h
  simp only [foreignPremiumOk, h.1, Bool.true_or]

/-- Art. 29a(1)(a)(iii) and (c)(iii): life provisions at most EUR 1 000 000 000. -/
def lifeProvisionsOk (f : SNCUFigures) : Bool := decide (f.lifeProvisions ≤ eur 1000000000)

/-- Art. 29a(1)(a)(iv), (b)(v), (c)(vii): investment risk charges at most 20 % of total
    investments. -/
def investmentOk (f : SNCUFigures) : Bool := decide (5 * f.investmentRisk ≤ f.totalInvestments)

/-- Art. 29a(1)(a)(v), (b)(vi), (c)(viii): reinsurance accepted at most 50 % of premiums. -/
def reinsuranceOk (f : SNCUFigures) : Bool := decide (2 * f.reinsuranceAccepted ≤ f.totalPremium)

/-- Art. 29a(1)(b)(i) and (c)(ii): average combined ratio below 100 %. -/
def combinedRatioOk (f : SNCUFigures) : Bool := decide (f.combinedRatioBp < 10000)

/-- Art. 29a(1)(b)(iii) and (c)(iv): non-life premiums at most EUR 100 000 000. -/
def nonLifePremiumOk (f : SNCUFigures) : Bool := decide (f.nonLifePremium ≤ eur 100000000)

/-- Art. 29a(1)(b)(iv) and (c)(vi): classes 5 to 7, 11, 12, 14 and 15 at most 30 % of non-life
    premiums. -/
def riskyClassesOk (f : SNCUFigures) : Bool :=
  decide (10 * f.riskyClassesPremium ≤ 3 * f.nonLifePremium)

/-- Art. 29a(1) first subparagraph, with the second subparagraph: the criteria of one year. For
    captives the foreign-business and reinsurance criteria do not apply. -/
def meetsCriteria (captive : Bool) (f : SNCUFigures) : Bool :=
  let foreign := captive || foreignPremiumOk f
  let reins := captive || reinsuranceOk f
  match profile f with
  | some .lifeOriented =>
    interestRateOk f && foreign && lifeProvisionsOk f && investmentOk f && reins && f.scrComplied
  | some .nonLifeOriented =>
    combinedRatioOk f && foreign && nonLifePremiumOk f && riskyClassesOk f && investmentOk f &&
      reins && f.scrComplied
  | some .mixed =>
    interestRateOk f && combinedRatioOk f && lifeProvisionsOk f && nonLifePremiumOk f &&
      foreign && riskyClassesOk f && investmentOk f && reins && f.scrComplied
  | none => false

/-- Art. 29a(1) third subparagraph and (3): status facts of the undertaking. -/
structure SNCUStatus where
  /-- Art. 29a(1) second subparagraph: captive insurance or reinsurance undertaking. -/
  captive : Bool
  /-- Art. 29a(1) third subparagraph: insured persons are group entities or (below 5 % of
      provisions) natural persons eligible under group policies, and no compulsory third-party
      liability insurance. -/
  captiveDerogation : Bool
  /-- Art. 29a(3)(a): uses an approved partial or full internal model. -/
  internalModel : Bool
  /-- Art. 29a(3)(b): parent of a financial conglomerate or of a group under group supervision
      that is not a small and non-complex group. -/
  groupParent : Bool
  /-- Art. 29a(3)(c): parent of an undertaking referred to in Art. 228(1)(a) to (e). -/
  parentOfFinancialSector : Bool
  /-- Art. 29a(3)(d): assets of the group pension funds it manages, in cents. -/
  groupPensionAssets : Nat
  deriving DecidableEq, Repr

/-- Art. 29a(3): undertakings never classified as small and non-complex. -/
def neverSNCU (s : SNCUStatus) : Bool :=
  s.internalModel || s.groupParent || s.parentOfFinancialSector ||
    decide (eur 1000000000 < s.groupPensionAssets)

/-- Art. 29a(1) and (3): eligible on the figures of the two financial years before
    classification (`y1`, `y2`), or under the captive derogation. -/
def eligibleSNCU (s : SNCUStatus) (y1 y2 : SNCUFigures) : Bool :=
  !neverSNCU s &&
    ((meetsCriteria s.captive y1 && meetsCriteria s.captive y2) ||
      (s.captive && s.captiveDerogation))

/-- Arts. 29a and 29b with Directive (EU) 2025/2 Art. 4(1): no classification before
    30 January 2027. -/
def classifiableSNCU (d : Date) (s : SNCUStatus) (y1 y2 : SNCUFigures) : Bool :=
  reviewApplies d && eligibleSNCU s y1 y2

/-- Art. 29a(3): an internal model user is never small and non-complex. -/
theorem not_eligible_of_internalModel {s : SNCUStatus} (h : s.internalModel = true)
    (y1 y2 : SNCUFigures) : eligibleSNCU s y1 y2 = false := by
  simp only [eligibleSNCU, neverSNCU, h, Bool.true_or, Bool.not_true, Bool.false_and]

/-- Art. 29a(1): the gap; a composite outside points (a) to (c) cannot meet the criteria. -/
theorem profile_gap {f : SNCUFigures} (h : profile f = none) (c : Bool) :
    meetsCriteria c f = false := by
  simp only [meetsCriteria, h]

/-- Art. 29b(3) and (5): the opposition period in months: four for notifications received in the
    first six months from 30 January 2027, otherwise two. -/
def oppositionMonths (receipt : Date) : Nat :=
  if application2025_2 ≤ receipt && receipt ≤ application2025_2.addMonths 6 then 4 else 2

/-- Art. 29b(3) and (4): the end of the opposition period; absent opposition, the undertaking is
    classified as of this date. -/
def oppositionPeriodEnd (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months (oppositionMonths receipt))

/-- Art. 29b(4): the date of classification, earlier if the authority confirms compliance
    before the end of the period. -/
def classificationDate (hol : List Date) (receipt : Date) (confirmation : Option Date) : Date :=
  match confirmation with
  | some c => if c ≤ oppositionPeriodEnd hol receipt then c else oppositionPeriodEnd hol receipt
  | none => oppositionPeriodEnd hol receipt

/-- Art. 29b(4): a confirming decision never delays the classification. -/
theorem classificationDate_le (hol : List Date) (receipt : Date) (c : Option Date) :
    classificationDate hol receipt c ≤ oppositionPeriodEnd hol receipt := by
  unfold classificationDate
  split
  · split
    · assumption
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 29b(6): classification ceases from the following financial year when non-compliance
    with a criterion has persisted for two consecutive years or an exclusion of Art. 29a(3)
    arises. -/
def ceasesSNCU (yearsNonCompliant : Nat) (exclusionArisen : Bool) : Bool :=
  decide (2 ≤ yearsNonCompliant) || exclusionArisen

/-- Art. 29c(2): serious concern allowing the authority to ask an undertaking to refrain from
    proportionality measures. -/
def seriousConcern (scrBreachOrRisk governanceIneffective materialChange : Bool) : Bool :=
  scrBreachOrRisk || governanceIneffective || materialChange

/-- Art. 29d(2) and (4): the period for deciding on a request to use proportionality measures by
    an undertaking that is not small and non-complex: four months before 31 July 2027, then
    two. -/
def approvalMonths (receipt : Date) : Nat :=
  if receipt < ⟨2027, 7, 31⟩ then 4 else 2

/-- Art. 29e(3): proportionality measures applied by 28 January 2025 may continue for at most
    four financial years. -/
def grandfatherYears : Nat := 4

/-! ## Arts. 93 to 98: own funds -/

/-- Art. 93(1): the three tiers. -/
inductive Tier where
  | tier1
  | tier2
  | tier3
  deriving DecidableEq, Repr

/-- Art. 94: tier of an item from whether it is basic (Art. 88) or ancillary (Art. 89) and
    whether it substantially possesses permanent availability and subordination (Art. 93(1)). -/
def classifyItem (basic availability subordination : Bool) : Tier :=
  if basic then
    if availability && subordination then .tier1 else if subordination then .tier2 else .tier3
  else
    if availability && subordination then .tier2 else .tier3

/-- Art. 94(2) second subparagraph: an ancillary item is never Tier 1. -/
theorem ancillary_not_tier1 (a s : Bool) : classifyItem false a s ≠ .tier1 := by
  cases a <;> cases s <;> decide

/-- Art. 96: specific insurance own-fund items. -/
inductive SpecificItem where
  /-- Art. 96(1): surplus funds under Art. 91(2). -/
  | surplusFunds
  /-- Art. 96(2): letters of credit and guarantees held in trust. -/
  | lettersOfCredit
  /-- Art. 96(3): supplementary calls of shipowners' mutuals (classes 6, 12 and 17). -/
  | shipownersCalls
  /-- Art. 96 second subparagraph: other mutual calls within 12 months, with whether they
      substantially possess the characteristics of Art. 93(1)(a) and (b). -/
  | mutualCalls (characteristics : Bool)
  deriving DecidableEq, Repr

/-- Art. 96 and Art. 94(3): tier of the specific items. -/
def specificTier : SpecificItem → Tier
  | .surplusFunds => .tier1
  | .lettersOfCredit => .tier2
  | .shipownersCalls => .tier2
  | .mutualCalls true => .tier2
  | .mutualCalls false => .tier3

/-- Art. 98: own-fund amounts by tier, in cents. -/
structure OwnFunds where
  /-- Art. 94(1): Tier 1 (basic items only). -/
  tier1 : Nat
  /-- Art. 94(2): basic Tier 2 items. -/
  tier2Basic : Nat
  /-- Art. 94(2) second subparagraph: ancillary Tier 2 items. -/
  tier2Ancillary : Nat
  /-- Art. 94(3): Tier 3 items. -/
  tier3 : Nat
  deriving DecidableEq, Repr

/-- Art. 98(1)(b) with Delegated Regulation 2015/35 Art. 82(1)(b), adopted under Art. 99(a):
    Tier 3 less than 15 % of the SCR, as the largest cent amount strictly below it. -/
def tier3Cap (scr : Nat) : Nat := (scr * 1500 - 1) / 10000

/-- Art. 98(1) with Delegated Regulation 2015/35 Art. 82(1)(c): Tier 2 and Tier 3 together at
    most 50 % of the SCR. -/
def tier23Cap (scr : Nat) : Nat := pct scr 5000

/-- Art. 98(1) and (3): eligible Tier 2 for the SCR. -/
def eligibleTier2 (o : OwnFunds) (scr : Nat) : Nat :=
  min (o.tier2Basic + o.tier2Ancillary) (tier23Cap scr)

/-- Art. 98(1) and (3): eligible Tier 3 for the SCR. -/
def eligibleTier3 (o : OwnFunds) (scr : Nat) : Nat :=
  min o.tier3 (min (tier3Cap scr) (tier23Cap scr - eligibleTier2 o scr))

/-- Art. 98(3): eligible own funds to cover the SCR. -/
def eligibleForSCR (o : OwnFunds) (scr : Nat) : Nat :=
  o.tier1 + eligibleTier2 o scr + eligibleTier3 o scr

/-- Art. 100: the eligible own funds cover the SCR. -/
def coversSCR (o : OwnFunds) (scr : Nat) : Bool := decide (scr ≤ eligibleForSCR o scr)

/-- Art. 98(2) with Delegated Regulation 2015/35 Art. 82(2)(b): basic Tier 2 at most 20 % of the
    MCR. -/
def tier2MCRCap (mcr : Nat) : Nat := pct mcr 2000

/-- Art. 98(4): eligible basic own funds to cover the MCR (no ancillary items, no Tier 3). -/
def eligibleForMCR (o : OwnFunds) (mcr : Nat) : Nat :=
  o.tier1 + min o.tier2Basic (tier2MCRCap mcr)

/-- Art. 128: the eligible basic own funds cover the MCR. -/
def coversMCR (o : OwnFunds) (mcr : Nat) : Bool := decide (mcr ≤ eligibleForMCR o mcr)

/-- Delegated Regulation 2015/35 Art. 82(1)(c): eligible Tier 2 and Tier 3 never exceed half
    the SCR. -/
theorem eligible23_le (o : OwnFunds) (scr : Nat) :
    eligibleTier2 o scr + eligibleTier3 o scr ≤ tier23Cap scr := by
  unfold eligibleTier3 eligibleTier2
  omega

/-- Art. 98(1)(b) with Delegated Regulation 2015/35 Art. 82(1)(b): eligible Tier 3 is less than
    15 % of a positive SCR. -/
theorem eligibleTier3_lt (o : OwnFunds) {scr : Nat} (h : 0 < scr) :
    eligibleTier3 o scr * 10000 < scr * 1500 := by
  unfold eligibleTier3 tier3Cap
  omega

/-- Delegated Regulation 2015/35 Art. 82(1)(a): covering the SCR implies Tier 1 of at least half
    the SCR. -/
theorem tier1_half_of_coversSCR {o : OwnFunds} {scr : Nat} (h : coversSCR o scr = true) :
    scr ≤ 2 * o.tier1 := by
  have h23 := eligible23_le o scr
  have h' : scr ≤ eligibleForSCR o scr := of_decide_eq_true h
  unfold eligibleForSCR at h'
  simp only [tier23Cap, pct] at h23
  omega

/-- Art. 98(1)(a): when the SCR is positive and covered, Tier 1 is more than one third of the
    eligible own funds. -/
theorem tier1_third_of_coversSCR {o : OwnFunds} {scr : Nat} (hs : 0 < scr)
    (h : coversSCR o scr = true) : eligibleForSCR o scr < 3 * o.tier1 := by
  have h23 := eligible23_le o scr
  have h1 := tier1_half_of_coversSCR h
  simp only [tier23Cap, pct] at h23
  unfold eligibleForSCR
  omega

/-- Art. 98(1)(b): when the SCR is positive and covered, Tier 3 is less than one third of the
    eligible own funds. -/
theorem tier3_third_of_coversSCR {o : OwnFunds} {scr : Nat} (hs : 0 < scr)
    (h : coversSCR o scr = true) : 3 * eligibleTier3 o scr < eligibleForSCR o scr := by
  have h3 := eligibleTier3_lt o hs
  simp only [coversSCR, decide_eq_true_eq] at h
  omega

/-- Delegated Regulation 2015/35 Art. 82(2)(a): covering the MCR implies Tier 1 of at least
    80 % of the MCR. -/
theorem tier1_of_coversMCR {o : OwnFunds} {mcr : Nat} (h : coversMCR o mcr = true) :
    8 * mcr ≤ 10 * o.tier1 := by
  have h' : mcr ≤ eligibleForMCR o mcr := of_decide_eq_true h
  unfold eligibleForMCR tier2MCRCap pct at h'
  omega

/-- Art. 98(2): when the MCR is positive and covered, Tier 1 is more than half the eligible
    basic own funds. -/
theorem tier1_half_of_coversMCR {o : OwnFunds} {mcr : Nat} (hm : 0 < mcr)
    (h : coversMCR o mcr = true) : eligibleForMCR o mcr < 2 * o.tier1 := by
  have h1 := tier1_of_coversMCR h
  unfold eligibleForMCR tier2MCRCap pct
  omega

/-! ## Art. 101: the Solvency Capital Requirement -/

/-- Art. 101(3): confidence level of the SCR, in basis points (99.5 %). -/
def scrConfidenceBp : Nat := 9950

/-- Art. 129(1)(c): confidence level of the MCR linear function, in basis points (85 %). -/
def mcrConfidenceBp : Nat := 8500

/-- Arts. 101(3) and 129(1)(c): both are calibrated over a one-year period. -/
def calibrationHorizonMonths : Nat := 12

/-- Art. 101(4): the risks the SCR covers at least. -/
inductive RiskModule where
  | nonLifeUnderwriting
  | lifeUnderwriting
  | healthUnderwriting
  | market
  | credit
  | operational
  deriving DecidableEq, Repr

/-- Art. 101(4): the list of risks covered at least. -/
def minimumRisks : List RiskModule :=
  [.nonLifeUnderwriting, .lifeUnderwriting, .healthUnderwriting, .market, .credit, .operational]

/-- Art. 101(3): a loss level `l` satisfies confidence `c` (basis points) over equally likely
    one-year loss scenarios when the share of scenarios with a larger loss is at most `1 - c`. -/
def withinConfidence (c : Nat) (losses : List Nat) (l : Nat) : Bool :=
  decide ((losses.filter (fun x => decide (l < x))).length * 10000 ≤ (10000 - c) * losses.length)

/-- Art. 101(3): Value-at-Risk at confidence `c`: the smallest scenario loss satisfying the
    confidence level. -/
def valueAtRisk (c : Nat) (losses : List Nat) : Nat :=
  (losses.filter (withinConfidence c losses)).foldr min (losses.foldr max 0)

/-- Art. 101(3): the SCR as the 99.5 % Value-at-Risk of the scenario losses of basic own funds. -/
def scrFromScenarios (losses : List Nat) : Nat := valueAtRisk scrConfidenceBp losses

/-- Helper for Art. 101(3): a higher confidence level is harder to meet. -/
theorem withinConfidence_mono {c₁ c₂ : Nat} (hc : c₁ ≤ c₂) {losses : List Nat} {l : Nat}
    (h : withinConfidence c₂ losses l = true) : withinConfidence c₁ losses l = true := by
  simp only [withinConfidence, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_right _ (by omega))

/-- Helper for Art. 101(3): a fold with `min` is below every element. -/
theorem foldr_min_le_of_mem {t x : Nat} : ∀ {l : List Nat}, x ∈ l → l.foldr min t ≤ x
  | [], h => by simp at h
  | a :: l, h => by
    rw [List.foldr_cons]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.min_le_left _ _
    · exact Nat.le_trans (Nat.min_le_right _ _) (foldr_min_le_of_mem h')

/-- Helper for Art. 101(3): a fold with `min` is below its initial value. -/
theorem foldr_min_le_init {t : Nat} : ∀ (l : List Nat), l.foldr min t ≤ t
  | [] => Nat.le_refl _
  | a :: l => by
    rw [List.foldr_cons]
    exact Nat.le_trans (Nat.min_le_right _ _) (foldr_min_le_init l)

/-- Helper for Art. 101(3): a fold with `min` returns its initial value or an element. -/
theorem foldr_min_mem_or {t : Nat} : ∀ (l : List Nat), l.foldr min t = t ∨ l.foldr min t ∈ l
  | [] => Or.inl rfl
  | a :: l => by
    rw [List.foldr_cons]
    rcases Nat.le_total a (l.foldr min t) with h | h
    · right; rw [Nat.min_eq_left h]; simp
    · rw [Nat.min_eq_right h]
      rcases foldr_min_mem_or l with h' | h'
      · left; exact h'
      · right; exact List.mem_cons_of_mem _ h'

/-- Art. 101(3): Value-at-Risk grows with the confidence level. -/
theorem valueAtRisk_mono {c₁ c₂ : Nat} (hc : c₁ ≤ c₂) (losses : List Nat) :
    valueAtRisk c₁ losses ≤ valueAtRisk c₂ losses := by
  unfold valueAtRisk
  rcases foldr_min_mem_or (t := losses.foldr max 0)
      (losses.filter (withinConfidence c₂ losses)) with h | h
  · rw [h]; exact foldr_min_le_init _
  · apply foldr_min_le_of_mem
    have hm := List.mem_filter.mp h
    exact List.mem_filter.mpr ⟨hm.1, withinConfidence_mono hc hm.2⟩

/-- Arts. 101(3) and 129(1)(c): on the same scenarios, the 85 % calibration of the MCR never
    exceeds the 99.5 % calibration of the SCR. -/
theorem mcrCalibration_le_scrCalibration (losses : List Nat) :
    valueAtRisk mcrConfidenceBp losses ≤ scrFromScenarios losses :=
  valueAtRisk_mono (by decide) losses

/-! ## Art. 129: the Minimum Capital Requirement -/

/-- Art. 129(1)(d) and Art. 73(5): kinds of undertaking for the absolute floor. -/
inductive UndertakingKind where
  /-- Art. 129(1)(d)(i): non-life, including captives; `classes10to15` if it covers risks of
      classes 10 to 15 of Annex I Part A. -/
  | nonLife (classes10to15 : Bool)
  /-- Art. 129(1)(d)(ii): life, including captives. -/
  | life
  /-- Art. 129(1)(d)(iii): reinsurance. -/
  | reinsurance
  /-- Art. 129(1)(d)(iii): captive reinsurance. -/
  | captiveReinsurance
  /-- Art. 129(1)(d)(iv): undertakings pursuing life and non-life activities (Art. 73(5)). -/
  | composite (classes10to15 : Bool)
  deriving DecidableEq, Repr

/-- Art. 129(1)(d)(i) as adapted by Notice 2021/C 423/12. -/
def nonLifeFloor (classes10to15 : Bool) : Nat :=
  if classes10to15 then eur 4000000 else eur 2700000

/-- Art. 129(1)(d) as adapted by Notice 2021/C 423/12 (unchanged by Directive (EU) 2025/2). -/
def absoluteFloor : UndertakingKind → Nat
  | .nonLife c => nonLifeFloor c
  | .life => eur 4000000
  | .reinsurance => eur 3900000
  | .captiveReinsurance => eur 1300000
  | .composite c => nonLifeFloor c + eur 4000000

/-- Art. 129(3): the linear MCR held within 25 % and 45 % of the SCR. -/
def mcrCorridor (scr linear : Nat) : Nat := min (max linear (pct scr 2500)) (pct scr 4500)

/-- Art. 129(1)(d), (2) and (3): the MCR; the absolute floor prevails over the corridor ("without
    prejudice to paragraph 1(d)"). -/
def mcr (k : UndertakingKind) (scr linear : Nat) : Nat :=
  max (mcrCorridor scr linear) (absoluteFloor k)

/-- Art. 129(4): the MCR is calculated at least quarterly, so at least four times a year. -/
def mcrCalculationsPerYear : Nat := 4

/-- Art. 129(4) third subparagraph: whether the 25 % or 45 % limit determines the MCR, in which
    case the undertaking explains why to the supervisory authority. -/
def corridorBinds (k : UndertakingKind) (scr linear : Nat) : Bool :=
  decide (mcr k scr linear ≠ linear) && decide (absoluteFloor k < mcr k scr linear)

/-- Art. 129(1)(d): the MCR is never below the absolute floor. -/
theorem floor_le_mcr (k : UndertakingKind) (scr linear : Nat) :
    absoluteFloor k ≤ mcr k scr linear := Nat.le_max_right _ _

/-- Art. 129(3): the MCR is never below 25 % of the SCR. -/
theorem lower_le_mcr (k : UndertakingKind) (scr linear : Nat) :
    pct scr 2500 ≤ mcr k scr linear := by
  unfold mcr mcrCorridor pct
  omega

/-- Art. 129(3): when the absolute floor is at most 45 % of the SCR, the MCR stays within the
    corridor. -/
theorem mcr_within_corridor {k : UndertakingKind} {scr : Nat} (linear : Nat)
    (h : absoluteFloor k ≤ pct scr 4500) :
    pct scr 2500 ≤ mcr k scr linear ∧ mcr k scr linear ≤ pct scr 4500 := by
  refine ⟨lower_le_mcr k scr linear, ?_⟩
  unfold mcr mcrCorridor
  unfold pct at h ⊢
  omega

/-- Art. 129(2) and (3): a linear MCR inside the corridor and above the floor is the MCR. -/
theorem mcr_eq_linear {k : UndertakingKind} {scr linear : Nat}
    (h1 : pct scr 2500 ≤ linear) (h2 : linear ≤ pct scr 4500) (h3 : absoluteFloor k ≤ linear) :
    mcr k scr linear = linear := by
  unfold mcr mcrCorridor
  omega

/-- Art. 129: the MCR grows with the SCR and with the linear MCR. -/
theorem mcr_mono {k : UndertakingKind} {s₁ s₂ l₁ l₂ : Nat} (hs : s₁ ≤ s₂) (hl : l₁ ≤ l₂) :
    mcr k s₁ l₁ ≤ mcr k s₂ l₂ := by
  have h25 : pct s₁ 2500 ≤ pct s₂ 2500 := by unfold pct; omega
  have h45 : pct s₁ 4500 ≤ pct s₂ 4500 := by unfold pct; omega
  unfold mcr mcrCorridor
  omega

/-- Art. 129(1)(d)(iv): the floor of a composite is the sum of the non-life and life floors. -/
theorem composite_floor (c : Bool) :
    absoluteFloor (.composite c) = absoluteFloor (.nonLife c) + absoluteFloor .life := rfl

/-- Art. 129: counterexample to "the MCR never exceeds the SCR": a small life undertaking with an
    SCR of EUR 3 000 000 has an MCR of EUR 4 000 000, the absolute floor. -/
theorem mcr_may_exceed_scr : eur 3000000 < mcr .life (eur 3000000) (eur 500000) := by decide

/-- Art. 129(3): counterexample to the unconditional 45 % cap; the floor breaks it. -/
theorem mcr_above_cap : pct (eur 3000000) 4500 < mcr .life (eur 3000000) (eur 500000) := by
  decide

/-- Art. 129(3): non-vacuity of `mcr_within_corridor`: a life undertaking with an SCR of
    EUR 20 000 000 meets its hypothesis. -/
theorem mcr_within_corridor_witness : absoluteFloor .life ≤ pct (eur 20000000) 4500 := by decide

/-! ## Arts. 138 and 139: non-compliance -/

/-- Arts. 138(1) and 139(1): undertakings inform the supervisor immediately of a breach or of a
    risk of breach within the following three months. -/
def riskHorizonMonths : Nat := 3

/-- Arts. 138(1) and 139(1): whether the duty to inform arises. -/
def mustInform (breach : Bool) (monthsToExpectedBreach : Option Nat) : Bool :=
  breach || match monthsToExpectedBreach with
    | some m => decide (m ≤ riskHorizonMonths)
    | none => false

/-- Art. 138(4) second subparagraph: the conditions of an exceptional adverse situation. -/
inductive AdverseCondition where
  /-- Art. 138(4)(a): an unforeseen, sharp and steep fall in financial markets. -/
  | marketFall
  /-- Art. 138(4)(b): a persistent low interest rate environment. -/
  | lowRates
  /-- Art. 138(4)(c): a high-impact catastrophic event. -/
  | catastrophe
  deriving DecidableEq, Repr

/-- Art. 138(4): EIOPA may declare an exceptional adverse situation when undertakings with a
    significant share of the market or of the affected lines are seriously affected by at least
    one condition. -/
def exceptionalSituation (significantShare : Bool) (conditions : List AdverseCondition) : Bool :=
  significantShare && !conditions.isEmpty

/-- Art. 138(4) fourth and fifth subparagraphs: progress reports every three months; the
    extension is withdrawn if a report shows no significant progress. -/
def progressReportMonths : Nat := 3

/-- Art. 138(4) fifth subparagraph: whether the exceptional extension is kept. -/
def extensionKept (reportsShowProgress : List Bool) : Bool := reportsShowProgress.all id

/-- Art. 138(2): the recovery plan is due within two months of the observation. -/
def scrRecoveryPlanDeadline (hol : List Date) (observation : Date) : Date :=
  periodEndDate hol observation (.months 2)

/-- Art. 138(3) and (4): the extensions granted by the supervisory authority. -/
structure SCRExtension where
  /-- Art. 138(3) second subparagraph: three more months. -/
  threeMonths : Bool
  /-- Art. 138(4): months granted in an exceptional adverse situation declared by EIOPA (capped
      at seven years). -/
  exceptionalMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 138(3) and (4): the recovery period in months (see Assumptions). -/
def scrRecoveryMonths (e : SCRExtension) : Nat :=
  if 0 < e.exceptionalMonths then 9 + min e.exceptionalMonths 84
  else if e.threeMonths then 9 else 6

/-- Art. 138(3): compliance with the SCR is due within the recovery period. -/
def scrComplianceDeadline (hol : List Date) (observation : Date) (e : SCRExtension) : Date :=
  periodEndDate hol observation (.months (scrRecoveryMonths e))

/-- Art. 139(2): the short-term finance scheme is due within one month. -/
def mcrSchemeDeadline (hol : List Date) (observation : Date) : Date :=
  periodEndDate hol observation (.months 1)

/-- Art. 139(2): compliance with the MCR is due within three months. -/
def mcrComplianceDeadline (hol : List Date) (observation : Date) : Date :=
  periodEndDate hol observation (.months 3)

/-- Art. 138(3) and (4): the recovery period lies between six and 93 months. -/
theorem scrRecoveryMonths_bounds (e : SCRExtension) :
    6 ≤ scrRecoveryMonths e ∧ scrRecoveryMonths e ≤ 93 := by
  unfold scrRecoveryMonths
  split
  · omega
  · split <;> omega

/-- Art. 138(4), other reading: if the seven years were a total, the period would be at most
    84 months; our reading never gives less than that reading. -/
def scrRecoveryMonthsTotal (e : SCRExtension) : Nat :=
  if 0 < e.exceptionalMonths then max 9 (min e.exceptionalMonths 84)
  else if e.threeMonths then 9 else 6

/-- Art. 138(4): the reading adopted is at least as generous as the other one. -/
theorem scrRecoveryMonthsTotal_le (e : SCRExtension) :
    scrRecoveryMonthsTotal e ≤ scrRecoveryMonths e := by
  unfold scrRecoveryMonthsTotal scrRecoveryMonths
  split
  · omega
  · exact Nat.le_refl _

/-- Arts. 138(2) and 139(2): the MCR finance scheme is due no later than the SCR recovery
    plan. -/
theorem mcrScheme_le_scrPlan (hol : List Date) {obs : Date} (hd : obs.Valid) :
    mcrSchemeDeadline hol obs ≤ scrRecoveryPlanDeadline hol obs :=
  periodEndDate_months_mono hol hd (by decide) (by decide)

/-- Arts. 138(3) and 139(2): MCR compliance is due no later than SCR compliance, whatever the
    extensions. -/
theorem mcrCompliance_le_scrCompliance (hol : List Date) {obs : Date} (hd : obs.Valid)
    (e : SCRExtension) : mcrComplianceDeadline hol obs ≤ scrComplianceDeadline hol obs e :=
  periodEndDate_months_mono hol hd (by decide) (by have := scrRecoveryMonths_bounds e; omega)

/-- Art. 138(2) and (3): the recovery plan is due no later than compliance. -/
theorem scrPlan_le_scrCompliance (hol : List Date) {obs : Date} (hd : obs.Valid)
    (e : SCRExtension) : scrRecoveryPlanDeadline hol obs ≤ scrComplianceDeadline hol obs e :=
  periodEndDate_months_mono hol hd (by decide) (by have := scrRecoveryMonths_bounds e; omega)

/-- Art. 139(2): the finance scheme is due no later than MCR compliance. -/
theorem mcrScheme_le_mcrCompliance (hol : List Date) {obs : Date} (hd : obs.Valid) :
    mcrSchemeDeadline hol obs ≤ mcrComplianceDeadline hol obs :=
  periodEndDate_months_mono hol hd (by decide) (by decide)

/-- Arts. 138 and 139: counterexample to "every MCR deadline precedes every SCR deadline": MCR
    compliance (three months) falls after the SCR recovery plan (two months). -/
theorem mcrCompliance_after_scrPlan :
    scrRecoveryPlanDeadline [] ⟨2026, 3, 2⟩ < mcrComplianceDeadline [] ⟨2026, 3, 2⟩ := by
  decide

/-- Art. 139(1) and (2) as replaced by Directive (EU) 2025/2 Art. 1(58): from 30 January 2027 a
    finance scheme is also required on an observed risk of non-compliance. -/
def mcrSchemeRequired (d : Date) (breach riskOfBreach : Bool) : Bool :=
  breach || (reviewApplies d && riskOfBreach)

/-- Art. 139(3): what the home supervisor must do about the free disposal of assets. -/
inductive AssetDuty where
  /-- Art. 139(3) before 30 January 2027: it may restrict or prohibit. -/
  | may
  /-- Art. 139(3) from 30 January 2027: it shall consider restricting or prohibiting. -/
  | mustConsider
  /-- Art. 139(3) from 30 January 2027: no duty yet. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 139(3), with the date switch: from 30 January 2027 the duty arises if no winding-up
    proceeding is opened within two months of receipt of the information. -/
def mcrAssetDuty (d : Date) (twoMonthsElapsed windingUpOpened : Bool) : AssetDuty :=
  if reviewApplies d then
    (if twoMonthsElapsed && !windingUpOpened then .mustConsider else .none)
  else .may

/-! ## Art. 144: withdrawal of authorisation -/

/-- Art. 144(1): facts relevant to withdrawal. -/
structure WithdrawalFacts where
  /-- Art. 144(1)(a): months since authorisation without making use of it. -/
  monthsUnused : Nat
  /-- Art. 144(1)(a): the undertaking expressly renounces the authorisation. -/
  renounced : Bool
  /-- Art. 144(1)(a): months during which it has ceased to pursue business. -/
  monthsCeased : Nat
  /-- Art. 144(1)(a): national law makes the authorisation lapse in those cases. -/
  lapseByLaw : Bool
  /-- Art. 144(1)(b): it no longer fulfils the conditions for authorisation. -/
  conditionsNotMet : Bool
  /-- Art. 144(1)(c): it fails seriously in its obligations. -/
  seriousFailure : Bool
  /-- Art. 144(1) second subparagraph: the MCR is not complied with. -/
  mcrBreach : Bool
  /-- Art. 144(1) second subparagraph: the finance scheme is manifestly inadequate. -/
  schemeInadequate : Bool
  /-- Art. 144(1) second subparagraph: the approved scheme is not complied with within three
      months of the observation. -/
  schemeFailed : Bool
  deriving DecidableEq, Repr

/-- Art. 144(1) first subparagraph: the supervisory authority may withdraw. -/
def mayWithdraw (f : WithdrawalFacts) : Bool :=
  (!f.lapseByLaw &&
      (decide (12 ≤ f.monthsUnused) || f.renounced || decide (6 < f.monthsCeased))) ||
    f.conditionsNotMet || f.seriousFailure

/-- Art. 144(1) second subparagraph: the supervisory authority shall withdraw. -/
def mustWithdraw (f : WithdrawalFacts) : Bool :=
  f.mcrBreach && (f.schemeInadequate || f.schemeFailed)

/-- Art. 144(1): a withdrawal is lawful on either ground. -/
def withdrawalLawful (f : WithdrawalFacts) : Bool := mayWithdraw f || mustWithdraw f

/-- Art. 144(1): a mandatory withdrawal is always lawful. -/
theorem lawful_of_must {f : WithdrawalFacts} (h : mustWithdraw f = true) :
    withdrawalLawful f = true := by
  simp only [withdrawalLawful, h, Bool.or_true]

/-- Art. 144(1) second subparagraph: withdrawal is mandatory only on an MCR breach; an SCR breach
    alone (Art. 138) never forces it. -/
theorem mcrBreach_of_must {f : WithdrawalFacts} (h : mustWithdraw f = true) :
    f.mcrBreach = true := by
  simp only [mustWithdraw, Bool.and_eq_true] at h
  exact h.1

/-- Art. 144(1)(a): ceasing business for exactly six months is not enough. -/
theorem six_months_ceased_not_enough :
    mayWithdraw ⟨0, false, 6, false, false, false, false, false, false⟩ = false := by decide

/-- Art. 144(4) added by Directive (EU) 2025/2 Art. 1(60): from 30 January 2027 a withdrawn
    undertaking remains subject to supervision until winding-up proceedings are opened. -/
def supervisedAfterWithdrawal (d : Date) (windingUpOpened : Bool) : Bool :=
  reviewApplies d && !windingUpOpened

end EuLaw.Finance.SolvencyII
