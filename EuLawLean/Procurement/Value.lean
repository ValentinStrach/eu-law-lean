import EuLawLean.Procurement.Thresholds

/-!
# Directive 2014/24/EU: estimated value of a procurement (Art. 5)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026); Art. 5 has never
been amended.

* Art. 5(1): the estimated value is the total amount payable, net of VAT, "including any form of
  option and any renewals of the contracts as explicitly set out in the procurement documents",
  plus prizes or payments to candidates or tenderers.
* Art. 5(3): the method of calculation may not be chosen, and a procurement may not be
  subdivided, so as to escape the Directive, unless justified by objective reasons.
* Art. 5(4): the value is assessed when the call for competition is sent.
* Art. 5(5): framework agreements and dynamic purchasing systems: maximum estimated value of all
  contracts envisaged for the total term.
* Art. 5(7): works: cost of the works plus supplies and services made available to the
  contractor by the contracting authority and necessary for the works.
* Art. 5(8) and (9): where a work, services or similar supplies are divided into lots, the
  total value of all lots counts; if the aggregate is at or above the threshold, the Directive
  applies to each lot.
* Art. 5(10): "small lots" exemption: lots may be awarded outside the Directive if each is below
  EUR 80 000 (supplies or services) or EUR 1 000 000 (works), provided the aggregate value of
  the lots so awarded does not exceed 20 % of the aggregate value of all lots. (Correction of
  the brief: the text sets a 20 % ceiling on the exempt lots, which is the same as requiring the
  lots awarded under the Directive to be at least 80 % of the total.)
* Art. 5(12): leasing, hire, rental or hire purchase of products: fixed term up to 12 months:
  total for the term; longer: total including residual value; no fixed term: monthly value x 48.
* Art. 5(14): services without a total price: fixed term up to 48 months: total for the full
  term; no fixed term or longer than 48 months: monthly value x 48.

CJEU: Art. 5(8) codifies the functional approach of *Commission v France* (C-16/98, lots of a
single work), and *Autalhäusl* C-574/10 (EU:C:2012:131) on aggregating services that form a
single procurement; whether several purchases form one "proposed work" or one "provision of
services" is an input here (the functional, economic and technical unity test is not modelled).

Arithmetic: euros as natural numbers; the 20 % test is `100 * exempt ≤ 20 * total`, exact.
Assumption: the options and renewals given are exactly those "explicitly set out in the
procurement documents"; each is valued at its maximum.
-/

namespace EuLaw.Procurement.Value

open EuLaw.Procurement

/-- Sum of a list of amounts. -/
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

theorem total_append (a b : List Nat) : total (a ++ b) = total a + total b := by
  induction a with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih]; omega

/-- The elements of an estimate under Art. 5(1). -/
structure Estimate where
  /-- Amount payable for the base contract, net of VAT. -/
  base : Nat
  /-- Options explicitly set out in the procurement documents (maximum value of each). -/
  options : List Nat := []
  /-- Renewals explicitly set out in the procurement documents. -/
  renewals : List Nat := []
  /-- Prizes or payments to candidates or tenderers. -/
  prizes : Nat := 0
  /-- Art. 5(7), works only: supplies and services made available by the authority. -/
  suppliedByAuthority : Nat := 0
  deriving Repr

/-- Art. 5(1) and 5(7): the estimated value. -/
def Estimate.value (e : Estimate) : Nat :=
  e.base + total e.options + total e.renewals + e.prizes + e.suppliedByAuthority

/-- Art. 4 with Art. 5: the procurement is covered by the Directive. -/
def Estimate.covered (t : Thresholds) (p : Procurement) (e : Estimate) : Bool :=
  t.covered p e.value

/-- Adding an option never lowers the estimated value. -/
theorem value_le_addOption (e : Estimate) (o : Nat) :
    e.value ≤ { e with options := o :: e.options }.value := by
  simp [Estimate.value, total]

/-- Adding a renewal never lowers the estimated value. -/
theorem value_le_addRenewal (e : Estimate) (r : Nat) :
    e.value ≤ { e with renewals := r :: e.renewals }.value := by
  simp [Estimate.value, total]

/-- Options and renewals cannot take a procurement out of the Directive: if it is covered
    without an option, it is covered with it. -/
theorem covered_addOption (t : Thresholds) (p : Procurement) (e : Estimate) (o : Nat)
    (h : Estimate.covered t p e = true) :
    Estimate.covered t p { e with options := o :: e.options } = true :=
  covered_mono t p (value_le_addOption e o) h

/-- The estimated value is never below the base contract: leaving out options can only make the
    estimate wrong in the direction the Directive forbids (Art. 5(3)). -/
theorem base_le_value (e : Estimate) : e.base ≤ e.value := by
  simp [Estimate.value]; omega

/-! ## Lots (Art. 5(8) to (10)) -/

/-- A lot: its estimated value and whether the authority wants to award it outside the
    Directive under Art. 5(10). -/
structure Lot where
  value : Nat
  exempt : Bool := false
  deriving Repr

/-- Aggregate value of all lots (Art. 5(8), (9)). -/
def aggregate (lots : List Lot) : Nat := total (lots.map (·.value))

/-- Aggregate value of the lots awarded outside the Directive. -/
def exemptValue (lots : List Lot) : Nat := total ((lots.filter (·.exempt)).map (·.value))

/-- Art. 5(10): per-lot ceiling: EUR 1 000 000 for works, EUR 80 000 otherwise. -/
def smallLotCeiling : ContractType → Nat
  | .works => 1000000
  | _ => 80000

/-- Art. 5(10): the exemption is correctly used: each exempt lot is below the ceiling and the
    exempt lots together do not exceed 20 % of the aggregate. -/
def smallLotsOk (type : ContractType) (lots : List Lot) : Bool :=
  lots.all (fun l => !l.exempt || decide (l.value < smallLotCeiling type)) &&
  decide (100 * exemptValue lots ≤ 20 * aggregate lots)

/-- Art. 5(8), (9): each lot is subject to the Directive when the aggregate reaches the
    threshold, unless validly exempted under Art. 5(10). -/
def lotCovered (t : Thresholds) (p : Procurement) (lots : List Lot) (l : Lot) : Bool :=
  t.covered p (aggregate lots) && !(l.exempt && smallLotsOk p.type lots)

theorem aggregate_append (a b : List Lot) : aggregate (a ++ b) = aggregate a + aggregate b := by
  simp [aggregate, total_append]

/-- Splitting does not help (Art. 5(3), (8)): dividing a lot into two lots of the same total
    leaves the aggregate unchanged. -/
theorem aggregate_split (pre post : List Lot) (l : Lot) (a b : Nat) (h : a + b = l.value) :
    aggregate (pre ++ ⟨a, l.exempt⟩ :: ⟨b, l.exempt⟩ :: post) = aggregate (pre ++ l :: post) := by
  rw [aggregate_append, aggregate_append]
  simp [aggregate, total]; omega

theorem exemptValue_le_aggregate (lots : List Lot) : exemptValue lots ≤ aggregate lots := by
  induction lots with
  | nil => simp [exemptValue, aggregate, total]
  | cons l ls ih =>
    unfold exemptValue aggregate at *
    cases h : l.exempt <;> simp [List.filter, h, total] <;> omega

/-- Art. 5(10) read the other way: when the exemption is validly used, the lots awarded under
    the Directive are worth at least 80 % of the aggregate. -/
theorem smallLots_eighty (type : ContractType) (lots : List Lot)
    (h : smallLotsOk type lots = true) :
    80 * aggregate lots ≤ 100 * (aggregate lots - exemptValue lots) := by
  simp [smallLotsOk] at h
  have := exemptValue_le_aggregate lots
  have h2 := h.2
  rw [Nat.mul_sub]
  omega

/-- No lot of a covered procurement escapes the Directive without a valid Art. 5(10)
    exemption. -/
theorem lotCovered_of_not_exempt (t : Thresholds) (p : Procurement) (lots : List Lot) (l : Lot)
    (hc : t.covered p (aggregate lots) = true) (he : l.exempt = false) :
    lotCovered t p lots l = true := by
  simp [lotCovered, hc, he]

/-! ## Contracts without a total price (Art. 5(12), (14)) -/

/-- Art. 5(14): services without a total price: fixed term up to 48 months: monthly value x
    term; no fixed term (`none`) or longer than 48 months: monthly value x 48. -/
def servicesNoTotalPrice (monthly : Nat) (termMonths : Option Nat) : Nat :=
  match termMonths with
  | some m => if m ≤ 48 then monthly * m else monthly * 48
  | none => monthly * 48

/-- Art. 5(14) never counts more than 48 months. -/
theorem servicesNoTotalPrice_le (monthly : Nat) (term : Option Nat) :
    servicesNoTotalPrice monthly term ≤ monthly * 48 := by
  cases term with
  | none => simp [servicesNoTotalPrice]
  | some m =>
    simp only [servicesNoTotalPrice]
    split
    · exact Nat.mul_le_mul_left _ (by omega)
    · exact Nat.le_refl _

/-- Art. 5(12): leasing, hire, rental or hire purchase of products. `residual` is the estimated
    residual value, counted only for fixed terms above 12 months. -/
def leasing (monthly : Nat) (termMonths : Option Nat) (residual : Nat) : Nat :=
  match termMonths with
  | some m => if m ≤ 12 then monthly * m else monthly * m + residual
  | none => monthly * 48

/-! ## Tests -/

-- Cleaning services for a city: 4 years at EUR 48 000, two optional one-year renewals.
#guard ({ base := 192000, renewals := [48000, 48000] } : Estimate).value = 288000
#guard Estimate.covered thresholds2026 ⟨.services, .subCentral, false, true⟩
  { base := 192000, renewals := [48000, 48000] }
-- Without the renewals the base alone (EUR 192 000) would be wrongly below EUR 216 000.
#guard !thresholds2026.covered ⟨.services, .subCentral, false, true⟩ 192000
-- Ministry IT supplies: EUR 132 000 plus an option of EUR 12 000 for extra laptops.
#guard Estimate.covered thresholds2026 ⟨.supplies, .central, false, true⟩
  { base := 132000, options := [12000] }
-- A design contest with EUR 15 000 of prizes.
#guard ({ base := 130000, prizes := 15000 } : Estimate).value = 145000
-- Works: a school in five lots of EUR 1.2m plus a landscaping lot of EUR 600 000 (exempt).
def schoolLots : List Lot :=
  [⟨1200000, false⟩, ⟨1200000, false⟩, ⟨1200000, false⟩, ⟨1200000, false⟩, ⟨1200000, false⟩,
   ⟨600000, true⟩]
#guard aggregate schoolLots = 6600000
#guard smallLotsOk .works schoolLots
#guard !lotCovered thresholds2026 ⟨.works, .subCentral, false, true⟩ schoolLots ⟨600000, true⟩
#guard lotCovered thresholds2026 ⟨.works, .subCentral, false, true⟩ schoolLots ⟨1200000, false⟩
-- Two exempt lots of EUR 900 000 out of EUR 6m: 30 % > 20 %, the exemption fails.
#guard !smallLotsOk .works
  [⟨1050000, false⟩, ⟨1050000, false⟩, ⟨1050000, false⟩, ⟨1050000, false⟩, ⟨900000, true⟩,
   ⟨900000, true⟩]
-- Services without a total price, EUR 5 000 a month, no fixed term: EUR 240 000.
#guard servicesNoTotalPrice 5000 none = 240000
#guard servicesNoTotalPrice 5000 (some 36) = 180000
#guard servicesNoTotalPrice 5000 (some 60) = 240000
#guard leasing 3000 (some 24) 10000 = 82000

end EuLaw.Procurement.Value
