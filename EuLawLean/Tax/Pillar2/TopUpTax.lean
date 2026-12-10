import EuLawLean.Time.Calendar

/-!
# Directive (EU) 2022/2523 (Pillar Two): effective tax rate, top-up tax, IIR and UTPR

Source: Council Directive (EU) 2022/2523 of 15 December 2022 (adoption date as corrected by
corrigendum 32022L2523R(01), OJ L 13, 16.1.2023, p. 9), OJ L 328, 22.12.2022, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2523>, text retrieved from
CELLAR on 10 December 2026. The Directive has not been amended at that date (EUR-Lex lists only
corrigenda, R(02) to R(06) for other language versions). The formulas of Arts. 14(5), 26 and 27
are images in the HTML; they were read from those images.

Legal status of the 2026 changes (see `EuLaw.Tax.Pillar2.Scope` for details): the OECD/G20
Inclusive Framework "Side-by-Side Package" of 5 January 2026 was not transposed by amending the
Directive. Commission Notice C/2026/253 (OJ C, 12.1.2026) confirms its application through
Art. 32 (qualifying international agreement on safe harbours). Nothing below is changed by it:
safe harbours deem the top-up tax computed here to be zero.

* Art. 3(21) (definition): minimum tax rate 15 %.
* Art. 26(1): effective tax rate of a jurisdiction = adjusted covered taxes / net qualifying
  income, computed only if there is net qualifying income (jurisdictional blending).
* Art. 27(2): top-up tax percentage = minimum tax rate - effective tax rate, "the positive
  percentage point difference, if any".
* Art. 27(4): excess profit = net qualifying income - substance-based income exclusion, "the
  positive amount, if any".
* Art. 27(3): jurisdictional top-up tax = (top-up tax percentage x excess profit) + additional
  top-up tax (Art. 29) - domestic top-up tax (Art. 11 or a third-country QDMTT), "the positive
  amount, if any".
* Art. 27(5): top-up tax of a constituent entity = jurisdictional top-up tax x its qualifying
  income / aggregate qualifying income of the constituent entities of the jurisdiction.
* Art. 28(3), (4): payroll carve-out 5 % of eligible payroll costs; tangible asset carve-out 5 %
  of the carrying value of eligible tangible assets (average of beginning and end of the year,
  Art. 28(5)). Art. 28(2): the filing constituent entity may elect not to apply it (rates 0).
* Art. 48: transitional rates "for each fiscal year beginning from 31 December" of the calendar
  year in the table: payroll 10 % (2023), 9.8, 9.6, 9.4, 9.2, 9.0 (2028), 8.2, 7.4, 6.6,
  5.8 % (2032); tangible assets 8 % (2023), 7.8, 7.6, 7.4, 7.2, 7.0 (2028), 6.6, 6.2, 5.8,
  5.4 % (2032).
* Art. 9(1), (2): IIR top-up tax = top-up tax of the low-taxed constituent entity x the parent
  entity's allocable share; allocable share = (qualifying income - income attributable to other
  owners) / qualifying income. Art. 10: offset for top-up tax due by an intermediate or
  partially-owned parent entity. Art. 11(2): QDMTT credit against IIR top-up tax, "up to zero".
* Art. 14(2)-(4): total UTPR top-up tax = sum of the top-up taxes of the low-taxed constituent
  entities, each reduced to zero if all ownership interests are held by parents applying a
  qualified IIR, otherwise reduced by the allocable share brought into charge under a qualified
  IIR. Art. 14(5): UTPR percentage of a Member State = 50 % x its employees / employees in all
  UTPR jurisdictions + 50 % x its tangible assets / tangible assets in all UTPR jurisdictions.

## Arithmetic and rounding

Amounts are natural numbers of euros. Rates are exact: carve-out rates are in per mille (9.8 % is
98), the minimum tax rate is the literal 15 in percent. Every amount is computed as one exact
fraction, divided (rounded down) once at the end:
`baseTopUpTax = (15 N - 100 T) (1000 N - S) / (100 (1000 N))` where `N` is net qualifying income,
`T` adjusted covered taxes, `S` the substance-based income exclusion in thousandths of a euro.
Truncated subtraction on `Nat` is exactly "the positive difference/amount, if any". The ETR is
reported in basis points rounded down for display only; it is never used in the computation.

## Calendar reading of Art. 48 (flagged)

The EU table is keyed on "fiscal years beginning from 31 December" of the listed year, while the
OECD Model Rules (Art. 9.2) key on fiscal years "beginning in" the listed year. Read literally,
a calendar-year fiscal year starting 1 January 2026 begins from 31 December 2025, so the EU row
"2025" applies (payroll 9.6 %, assets 7.6 %), where the OECD rules give 9.4 % and 7.4 %. This
file follows the EU text (`carveOutRates`); `oecdCarveOutRates` gives the OECD reading for
comparison. National transpositions may differ; check them.

## Assumptions

* Net qualifying income, adjusted covered taxes, eligible payroll and assets are inputs, already
  computed under Chapters III and IV; adjusted covered taxes are assumed non-negative (negative
  covered taxes are handled by Art. 29(3), not modelled).
* Additional top-up tax (Art. 29) and domestic top-up tax are inputs.
* UTPR jurisdictions are given already filtered by Art. 14(8) and Art. 50(3) (a jurisdiction
  with a UTPR percentage deemed zero is left out of the list), and their employee and tangible
  asset totals are positive.

Not modelled: Chapters III and IV (computation of qualifying income and covered taxes),
investment entities, minority-owned entities (Art. 31), stateless entities, Art. 29
recomputations, the denial-of-deduction carry-forward of Art. 12(2).
-/

namespace EuLaw.Tax.Pillar2

open EuLaw.Time

/-! ## Substance-based income exclusion rates (Arts. 28 and 48) -/

/-- Carve-out rates in per mille (thousandths). -/
structure CarveOutRates where
  /-- Art. 28(3): payroll carve-out rate. -/
  payroll : Nat
  /-- Art. 28(4): tangible asset carve-out rate. -/
  assets : Nat
  deriving DecidableEq, Repr

/-- Art. 28(3), (4): 5 % and 5 %. -/
def standardRates : CarveOutRates := ⟨50, 50⟩

/-- Art. 28(2): election not to apply the substance-based income exclusion. -/
def noCarveOut : CarveOutRates := ⟨0, 0⟩

/-- Art. 48(1), (2): rates for the table row of calendar year `y`; `standardRates` after 2032. -/
def art48Rates (y : Nat) : CarveOutRates :=
  match y with
  | 2023 => ⟨100, 80⟩
  | 2024 => ⟨98, 78⟩
  | 2025 => ⟨96, 76⟩
  | 2026 => ⟨94, 74⟩
  | 2027 => ⟨92, 72⟩
  | 2028 => ⟨90, 70⟩
  | 2029 => ⟨82, 66⟩
  | 2030 => ⟨74, 62⟩
  | 2031 => ⟨66, 58⟩
  | 2032 => ⟨58, 54⟩
  | _ => standardRates

/-- Art. 48: the table row of a fiscal year starting on `start`: the calendar year `y` with
    31 December `y` ≤ `start` < 31 December `y + 1` (for a valid date). -/
def art48Row (start : Date) : Nat :=
  if start.month = 12 ∧ start.day = 31 then start.year else start.year - 1

/-- Arts. 28 and 48: carve-out rates for a fiscal year starting on `start`; `none` for a fiscal
    year beginning before 31 December 2023, to which the Directive does not apply (Art. 56). -/
def carveOutRates (start : Date) : Option CarveOutRates :=
  let y := art48Row start
  if y < 2023 then none else some (art48Rates y)

/-- OECD Model Rules Art. 9.2, for comparison: rates for fiscal years beginning in year `y`. -/
def oecdCarveOutRates (y : Nat) : Option CarveOutRates :=
  if y < 2023 then none else some (art48Rates y)

/-- The EU reading is one table row behind the OECD reading for a fiscal year starting on
    1 January. -/
theorem carveOutRates_jan1 (y : Nat) :
    carveOutRates ⟨y, 1, 1⟩ = oecdCarveOutRates (y - 1) := by
  simp [carveOutRates, art48Row, oecdCarveOutRates]

/-- Art. 48 rates never fall below the standard 5 %. -/
theorem art48Rates_ge (y : Nat) :
    50 ≤ (art48Rates y).payroll ∧ 50 ≤ (art48Rates y).assets := by
  unfold art48Rates
  split <;> simp [standardRates]

/-! ## Jurisdictional computation (Arts. 26 to 28) -/

/-- The figures of one jurisdiction for one fiscal year, in euros. -/
structure Jurisdiction where
  /-- Art. 26(2): net qualifying income (0 if there is a net qualifying loss). -/
  netQualifyingIncome : Nat
  /-- Art. 26(1): adjusted covered taxes of the constituent entities. -/
  adjustedCoveredTaxes : Nat
  /-- Art. 28(3): eligible payroll costs of eligible employees. -/
  eligiblePayroll : Nat
  /-- Art. 28(4), (5): average carrying value of eligible tangible assets. -/
  eligibleAssets : Nat
  /-- Art. 27(3)(a), Art. 29: additional top-up tax. -/
  additionalTopUpTax : Nat := 0
  /-- Art. 27(3)(b): qualified domestic top-up tax. -/
  domesticTopUpTax : Nat := 0
  deriving DecidableEq, Repr

namespace Jurisdiction

variable (r : CarveOutRates) (j : Jurisdiction)

/-- Art. 26(1): effective tax rate in basis points, rounded down (display only); 0 if there is
    no net qualifying income. -/
def etrBasisPoints : Nat := j.adjustedCoveredTaxes * 10000 / j.netQualifyingIncome

/-- The jurisdiction is low-taxed: net qualifying income and ETR below 15 % (Art. 3, definition
    of low-tax jurisdiction). -/
def lowTaxed : Bool := 0 < j.netQualifyingIncome && 100 * j.adjustedCoveredTaxes < 15 * j.netQualifyingIncome

/-- Art. 28(2)-(4): substance-based income exclusion in thousandths of a euro (exact). -/
def sbieMille : Nat := j.eligiblePayroll * r.payroll + j.eligibleAssets * r.assets

/-- Art. 28: substance-based income exclusion in euros, rounded down (display only). -/
def sbie : Nat := sbieMille r j / 1000

/-- Art. 27(4): excess profit in thousandths of a euro, the positive amount if any. -/
def excessProfitMille : Nat := 1000 * j.netQualifyingIncome - sbieMille r j

/-- Art. 27(2): numerator of the top-up tax percentage; the percentage is this divided by
    `100 * netQualifyingIncome`. -/
def topUpPctNum : Nat := 15 * j.netQualifyingIncome - 100 * j.adjustedCoveredTaxes

/-- Art. 27(3), first term: top-up tax percentage x excess profit, in euros, rounded down. -/
def baseTopUpTax : Nat :=
  topUpPctNum j * excessProfitMille r j / (100 * (1000 * j.netQualifyingIncome))

/-- Art. 27(3): jurisdictional top-up tax. -/
def jurisdictionalTopUpTax : Nat :=
  baseTopUpTax r j + j.additionalTopUpTax - j.domesticTopUpTax

end Jurisdiction

/-! ## Theorems on the jurisdictional top-up tax -/

namespace Jurisdiction

/-- Art. 27(1), (2): no top-up tax when the ETR is at least 15 %. -/
theorem baseTopUpTax_eq_zero_of_etr_ge (r : CarveOutRates) (j : Jurisdiction)
    (h : 15 * j.netQualifyingIncome ≤ 100 * j.adjustedCoveredTaxes) : baseTopUpTax r j = 0 := by
  have h0 : topUpPctNum j = 0 := by unfold topUpPctNum; omega
  simp [baseTopUpTax, h0]

/-- With no additional top-up tax, the jurisdictional top-up tax is zero when the ETR is at
    least 15 %. -/
theorem jurisdictionalTopUpTax_eq_zero_of_etr_ge (r : CarveOutRates) (j : Jurisdiction)
    (h : 15 * j.netQualifyingIncome ≤ 100 * j.adjustedCoveredTaxes)
    (ha : j.additionalTopUpTax = 0) : jurisdictionalTopUpTax r j = 0 := by
  simp [jurisdictionalTopUpTax, baseTopUpTax_eq_zero_of_etr_ge r j h, ha]

/-- A jurisdiction that is not low-taxed has no base top-up tax. -/
theorem baseTopUpTax_eq_zero_of_not_lowTaxed (r : CarveOutRates) (j : Jurisdiction)
    (h : j.lowTaxed = false) : baseTopUpTax r j = 0 := by
  simp only [lowTaxed, Bool.and_eq_false_iff, decide_eq_false_iff_not] at h
  rcases h with h | h
  · have : j.netQualifyingIncome = 0 := by omega
    simp [baseTopUpTax, this]
  · exact baseTopUpTax_eq_zero_of_etr_ge r j (by omega)

/-- The top-up tax never exceeds 15 % of net qualifying income (rounded down). -/
theorem baseTopUpTax_le (r : CarveOutRates) (j : Jurisdiction) :
    baseTopUpTax r j ≤ 15 * j.netQualifyingIncome / 100 := by
  unfold baseTopUpTax
  by_cases hN : j.netQualifyingIncome = 0
  · simp [hN]
  · have h1 : topUpPctNum j ≤ 15 * j.netQualifyingIncome := by unfold topUpPctNum; omega
    have h2 : excessProfitMille r j ≤ 1000 * j.netQualifyingIncome := by
      unfold excessProfitMille; omega
    have hpos : 0 < 1000 * j.netQualifyingIncome := by omega
    calc topUpPctNum j * excessProfitMille r j / (100 * (1000 * j.netQualifyingIncome))
        ≤ 15 * j.netQualifyingIncome * (1000 * j.netQualifyingIncome) /
            (100 * (1000 * j.netQualifyingIncome)) :=
          Nat.div_le_div_right (Nat.mul_le_mul h1 h2)
      _ = 15 * j.netQualifyingIncome / 100 := Nat.mul_div_mul_right _ _ hpos

/-- The jurisdictional top-up tax never exceeds 15 % of net qualifying income plus the
    additional top-up tax. -/
theorem jurisdictionalTopUpTax_le (r : CarveOutRates) (j : Jurisdiction) :
    jurisdictionalTopUpTax r j ≤ 15 * j.netQualifyingIncome / 100 + j.additionalTopUpTax := by
  have := baseTopUpTax_le r j
  unfold jurisdictionalTopUpTax
  omega

/-- More covered taxes never increase the top-up tax. -/
theorem baseTopUpTax_antitone_taxes (r : CarveOutRates) (j : Jurisdiction) {t : Nat}
    (h : j.adjustedCoveredTaxes ≤ t) :
    baseTopUpTax r { j with adjustedCoveredTaxes := t } ≤ baseTopUpTax r j := by
  unfold baseTopUpTax topUpPctNum excessProfitMille sbieMille
  dsimp only
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))

/-- More covered taxes never increase the jurisdictional top-up tax. -/
theorem jurisdictionalTopUpTax_antitone_taxes (r : CarveOutRates) (j : Jurisdiction) {t : Nat}
    (h : j.adjustedCoveredTaxes ≤ t) :
    jurisdictionalTopUpTax r { j with adjustedCoveredTaxes := t } ≤ jurisdictionalTopUpTax r j := by
  have := baseTopUpTax_antitone_taxes r j h
  unfold jurisdictionalTopUpTax
  dsimp only at this ⊢
  omega

/-- A larger substance-based income exclusion never increases the top-up tax. -/
theorem baseTopUpTax_antitone_sbie (r r' : CarveOutRates) (j j' : Jurisdiction)
    (hN : j'.netQualifyingIncome = j.netQualifyingIncome)
    (hT : j'.adjustedCoveredTaxes = j.adjustedCoveredTaxes)
    (h : sbieMille r j ≤ sbieMille r' j') : baseTopUpTax r' j' ≤ baseTopUpTax r j := by
  unfold baseTopUpTax topUpPctNum excessProfitMille
  rw [hN, hT]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Art. 28(2): the substance-based income exclusion never increases the top-up tax compared
    with the election not to apply it. -/
theorem baseTopUpTax_le_noCarveOut (r : CarveOutRates) (j : Jurisdiction) :
    baseTopUpTax r j ≤ baseTopUpTax noCarveOut j :=
  baseTopUpTax_antitone_sbie noCarveOut r j j rfl rfl (by simp [sbieMille, noCarveOut])

/-- Higher eligible payroll never increases the top-up tax. -/
theorem baseTopUpTax_antitone_payroll (r : CarveOutRates) (j : Jurisdiction) {p : Nat}
    (h : j.eligiblePayroll ≤ p) :
    baseTopUpTax r { j with eligiblePayroll := p } ≤ baseTopUpTax r j :=
  baseTopUpTax_antitone_sbie r r j _ rfl rfl
    (by unfold sbieMille; exact Nat.add_le_add_right (Nat.mul_le_mul_right _ h) _)

/-- Higher eligible tangible assets never increase the top-up tax. -/
theorem baseTopUpTax_antitone_assets (r : CarveOutRates) (j : Jurisdiction) {a : Nat}
    (h : j.eligibleAssets ≤ a) :
    baseTopUpTax r { j with eligibleAssets := a } ≤ baseTopUpTax r j :=
  baseTopUpTax_antitone_sbie r r j _ rfl rfl
    (by unfold sbieMille; exact Nat.add_le_add_left (Nat.mul_le_mul_right _ h) _)

/-- Art. 27(3): the domestic top-up tax credit never makes the top-up tax negative: over the
    integers, the result is `max 0 (base + additional - domestic)`. -/
theorem jurisdictionalTopUpTax_int (r : CarveOutRates) (j : Jurisdiction) :
    (jurisdictionalTopUpTax r j : Int) =
      max 0 ((baseTopUpTax r j : Int) + j.additionalTopUpTax - j.domesticTopUpTax) := by
  unfold jurisdictionalTopUpTax
  omega

/-- A larger domestic top-up tax never increases the jurisdictional top-up tax. -/
theorem jurisdictionalTopUpTax_antitone_domestic (r : CarveOutRates) (j : Jurisdiction) {q : Nat}
    (h : j.domesticTopUpTax ≤ q) :
    jurisdictionalTopUpTax r { j with domesticTopUpTax := q } ≤ jurisdictionalTopUpTax r j := by
  unfold jurisdictionalTopUpTax baseTopUpTax topUpPctNum excessProfitMille sbieMille
  dsimp only
  omega

/-- A domestic top-up tax covering the whole liability leaves no top-up tax. -/
theorem jurisdictionalTopUpTax_eq_zero_of_domestic (r : CarveOutRates) (j : Jurisdiction)
    (h : baseTopUpTax r j + j.additionalTopUpTax ≤ j.domesticTopUpTax) :
    jurisdictionalTopUpTax r j = 0 := by
  unfold jurisdictionalTopUpTax
  omega

end Jurisdiction

/-! ## Sums -/

/-- Sum of a list of natural numbers. -/
def sumNat (l : List Nat) : Nat := l.foldr (· + ·) 0

@[simp] theorem sumNat_nil : sumNat [] = 0 := rfl
@[simp] theorem sumNat_cons (a : Nat) (l : List Nat) : sumNat (a :: l) = a + sumNat l := rfl

theorem add_div_le_div_add (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  by_cases hc : c = 0
  · simp [hc]
  · apply (Nat.le_div_iff_mul_le (by omega)).2
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self a c
    have := Nat.div_mul_le_self b c
    omega

/-- Rounding each term down never gives more than rounding the sum down. -/
theorem sumNat_map_div_le (l : List Nat) (c : Nat) :
    sumNat (l.map (· / c)) ≤ sumNat l / c := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons, sumNat_cons]
    exact Nat.le_trans (Nat.add_le_add_left ih _) (add_div_le_div_add _ _ _)

theorem sumNat_map_mul_left {α : Type} (l : List α) (f : α → Nat) (t : Nat) :
    sumNat (l.map (fun x => t * f x)) = t * sumNat (l.map f) := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons, sumNat_cons, ih, Nat.mul_add]

/-! ## Allocation to constituent entities and the IIR (Arts. 9, 10, 11(2), 27(5)) -/

/-- Art. 27(5): top-up tax of a constituent entity with qualifying income `qi`, out of an
    aggregate qualifying income `aggregate`, rounded down. -/
def entityTopUpTax (jurisdictional qi aggregate : Nat) : Nat := jurisdictional * qi / aggregate

/-- The top-up taxes allocated to constituent entities never exceed the jurisdictional
    top-up tax (they sum to it up to rounding). -/
theorem entityTopUpTax_sum_le (jurisdictional : Nat) (qis : List Nat) (h : 0 < sumNat qis) :
    sumNat (qis.map (fun qi => entityTopUpTax jurisdictional qi (sumNat qis))) ≤ jurisdictional := by
  have h1 := sumNat_map_div_le (qis.map (fun qi => jurisdictional * qi)) (sumNat qis)
  rw [List.map_map] at h1
  have h2 := sumNat_map_mul_left qis id jurisdictional
  simp only [List.map_id_fun, id] at h2
  rw [h2, Nat.mul_div_cancel _ h] at h1
  exact h1

/-- Art. 9(1), (2): IIR top-up tax of a parent entity in respect of a low-taxed constituent
    entity: the entity's top-up tax x (qualifying income - income attributable to other owners)
    / qualifying income, rounded down. -/
def iirTopUpTax (entityTopUp qi otherOwners : Nat) : Nat := entityTopUp * (qi - otherOwners) / qi

/-- Art. 10: IIR offset for the part due by a lower-tier parent applying a qualified IIR. -/
def iirAfterOffset (iir dueByLowerParent : Nat) : Nat := iir - dueByLowerParent

/-- Art. 11(2): QDMTT credit against the IIR top-up tax, "reduced, up to zero". -/
def iirAfterDomestic (iir domestic : Nat) : Nat := iir - domestic

/-- The allocable share is at most 100 %. -/
theorem iirTopUpTax_le (e qi o : Nat) : iirTopUpTax e qi o ≤ e := by
  unfold iirTopUpTax
  by_cases hq : qi = 0
  · simp [hq]
  · exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left e (Nat.sub_le qi o)))
      (Nat.le_of_eq (Nat.mul_div_cancel _ (by omega)))

/-- A wholly-owned low-taxed constituent entity: the parent bears its whole top-up tax. -/
theorem iirTopUpTax_wholly_owned (e qi : Nat) (h : 0 < qi) : iirTopUpTax e qi 0 = e := by
  simp [iirTopUpTax, Nat.mul_div_cancel _ h]

/-! ## UTPR (Art. 14) -/

/-- Art. 14(2)-(4): UTPR top-up tax of a low-taxed constituent entity. -/
def utprTopUpOfEntity (entityTopUp iirCharged : Nat) (allHeldByIirParents : Bool) : Nat :=
  if allHeldByIirParents then 0 else entityTopUp - iirCharged

/-- The UTPR top-up tax of an entity never exceeds its top-up tax. -/
theorem utprTopUpOfEntity_le (e i : Nat) (b : Bool) : utprTopUpOfEntity e i b ≤ e := by
  unfold utprTopUpOfEntity; split <;> omega

/-- The IIR and the UTPR together never collect more than the entity's top-up tax when the
    IIR charge is the allocable share (`i ≤ e`). -/
theorem iir_add_utpr_le (e i : Nat) (b : Bool) (h : i ≤ e) : i + utprTopUpOfEntity e i b ≤ e := by
  unfold utprTopUpOfEntity; split <;> omega

/-- Allocation keys of a UTPR jurisdiction (Art. 14(5), (6)). -/
structure UtprJurisdiction where
  /-- Employees, full-time equivalent, including independent contractors. -/
  employees : Nat
  /-- Net book value of tangible assets (no cash, intangible or financial assets). -/
  tangibleAssets : Nat
  deriving DecidableEq, Repr

/-- Employees in all UTPR jurisdictions. -/
def totalEmployees (l : List UtprJurisdiction) : Nat := sumNat (l.map (·.employees))

/-- Tangible assets in all UTPR jurisdictions. -/
def totalAssets (l : List UtprJurisdiction) : Nat := sumNat (l.map (·.tangibleAssets))

/-- Art. 14(5): numerator of the UTPR percentage over the denominator `2 * E * A`:
    `50 % x e / E + 50 % x a / A = (e A + a E) / (2 E A)`. -/
def utprShareNum (E A : Nat) (m : UtprJurisdiction) : Nat := m.employees * A + m.tangibleAssets * E

/-- Art. 14(1), (5): UTPR top-up tax amount allocated to the Member State `m`, rounded down. -/
def utprAllocation (total : Nat) (l : List UtprJurisdiction) (m : UtprJurisdiction) : Nat :=
  total * utprShareNum (totalEmployees l) (totalAssets l) m / (2 * totalEmployees l * totalAssets l)

theorem sumNat_utprShareNum (E A : Nat) (l : List UtprJurisdiction) :
    sumNat (l.map (utprShareNum E A)) = totalEmployees l * A + totalAssets l * E := by
  induction l with
  | nil => simp [totalEmployees, totalAssets]
  | cons m l ih =>
    simp only [List.map_cons, sumNat_cons, ih, totalEmployees, totalAssets, utprShareNum,
      Nat.add_mul]
    omega

/-- Art. 14(5): the UTPR percentages of all UTPR jurisdictions sum to exactly 100 %. -/
theorem utprShares_sum (l : List UtprJurisdiction) :
    sumNat (l.map (utprShareNum (totalEmployees l) (totalAssets l))) =
      2 * totalEmployees l * totalAssets l := by
  rw [sumNat_utprShareNum, Nat.mul_comm (totalAssets l), Nat.two_mul, Nat.add_mul]

/-- The allocated amounts never exceed the total UTPR top-up tax (they sum to it up to
    rounding). -/
theorem utprAllocation_sum_le (total : Nat) (l : List UtprJurisdiction)
    (hE : 0 < totalEmployees l) (hA : 0 < totalAssets l) :
    sumNat (l.map (utprAllocation total l)) ≤ total := by
  have h1 := sumNat_map_div_le
    (l.map (fun m => total * utprShareNum (totalEmployees l) (totalAssets l) m))
    (2 * totalEmployees l * totalAssets l)
  rw [List.map_map] at h1
  rw [sumNat_map_mul_left, utprShares_sum,
    Nat.mul_div_cancel _ (Nat.mul_pos (Nat.mul_pos (by decide) hE) hA)] at h1
  exact h1

end EuLaw.Tax.Pillar2
