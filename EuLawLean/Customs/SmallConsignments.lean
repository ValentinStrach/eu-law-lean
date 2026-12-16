import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Flat rate import charges on small non-commercial consignments: Regulation (EEC) No 3539/73

Source: Council Regulation (EEC) No 3539/73 of 18 December 1973 on the rate of import charges
collected on small non-commercial consignments of agricultural products and goods coming under
Regulation (EEC) No 1059/69, OJ L 361, 29.12.1973, p. 8, CELEX 31973R3539, ELI
<https://eur-lex.europa.eu/eli/reg/1973/3539/oj>, retrieved from CELLAR on 16 December 2026
(no consolidated version exists; the CELEX text carries version 31973R3539). Legal basis:
Arts. 43 and 235 EEC.

Checked figures and rules:
* Recital and Art. 1(1): Part II B of the preliminary provisions of the Common Customs Tariff
  (Annex to Regulation (EEC) No 950/68) charges, where the interested party does not demand
  the normal rate, a flat rate of 10 % ad valorem on goods sent in small consignments to
  private individuals, provided the importations are not of a commercial nature. In such
  cases the flat rate charge is collected in place of the common agricultural policy import
  charges and of the charges on goods under Regulation (EEC) No 1059/69.
* Art. 1(2): when the same transaction is liable to several different charges, the flat rate
  charge is collected for the whole of them.
* Art. 1(3): Art. 1(1) does not apply when the addressee asks, before the flat rate charge is
  imposed, to be charged the appropriate import charges.
* Art. 2: entry into force on the day following publication (published 29 December 1973, so
  in force on 30 December 1973).

Assumptions:
* The 10 % rate and the value limit of the small consignment regime live in the Common
  Customs Tariff, not in this Regulation: the rate is modelled as the recital states it,
  and the CCT itself (Regulation 950/68) is not modelled.
* The flat rate charge on a value is rounded down to the cent; the text says nothing about
  rounding, and the exact multiple-of-ten cases are proved separately.
* The normal charges of a transaction are given as a list of (kind, amount in cents); the
  comparison between the flat charge and their total is left to the caller.
* A request made after the charge has been imposed is too late (Art. 1(3): "prior to the
  imposition"), so the flat rate still applies.
-/

namespace EuLaw.Customs.SmallConsignments

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The charges the flat rate replaces (Art. 1(1)) -/

/-- The kinds of import charge a transaction can be liable to. -/
inductive ChargeKind where
  /-- Customs duty: already charged at the CCT flat rate by Part II B(1). -/
  | customsDuty
  /-- A common agricultural policy import charge (levy, import charge). -/
  | cap
  /-- A charge on goods under Regulation (EEC) No 1059/69 (processed agricultural goods). -/
  | processedGoods
  deriving DecidableEq, Repr

/-- Art. 1(1): the flat rate is collected in place of the agricultural import charges and of
    the charges on goods under Regulation 1059/69. Customs duty is charged at the same flat
    rate already, so it is not replaced a second time. -/
def replacedByFlat : ChargeKind → Bool
  | .customsDuty => false
  | .cap => true
  | .processedGoods => true

/-- Art. 1(1): agricultural import charges are replaced by the flat rate. -/
theorem cap_replaced : replacedByFlat .cap = true := rfl

/-- Art. 1(1): the charges on goods under Regulation 1059/69 are replaced by the flat rate. -/
theorem processed_replaced : replacedByFlat .processedGoods = true := rfl

/-- Art. 1(1): customs duty is not replaced a second time. -/
theorem customs_not_replaced : replacedByFlat .customsDuty = false := rfl

/-! ## The consignment and the flat rate -/

/-- A consignment sent to a private individual. -/
structure Consignment where
  /-- Intrinsic value, in cents. -/
  valueCents : Nat
  /-- The importation is of a commercial nature (CCT Part II B(2)). -/
  commercial : Bool := false
  /-- The addressee asked for the normal import charges (Art. 1(3)). -/
  requestedNormal : Bool := false
  /-- The charge has already been imposed. -/
  imposed : Bool := false
  /-- The charges the transaction is liable to under the normal regime, with their amounts
      in cents. -/
  charges : List (ChargeKind × Nat) := []
  deriving Repr

/-- Art. 1(3): the request counts only if it comes before the imposition of the charge. -/
def optionExercised (c : Consignment) : Bool := c.requestedNormal && !c.imposed

/-- CCT Part II B(2) and Art. 1(3): the flat rate applies to a non-commercial importation
    whose addressee did not ask in time for the normal charges. -/
def flatApplies (c : Consignment) : Bool := !c.commercial && !optionExercised c

/-- The CCT flat rate as the recital states it: 10 % ad valorem, in basis points. -/
def flatRateBp : Nat := 1000

/-- The flat rate charge in cents on a value in cents (10 %, rounded down to the cent). -/
def flatChargeCents (valueCents : Nat) : Nat := valueCents / 10

/-- Total of the normal charges, in cents. -/
def normalTotal (c : Consignment) : Nat := (c.charges.map Prod.snd).foldl (· + ·) 0

/-- The import charges payable on a consignment, in cents: one flat rate charge, or the
    normal charges item by item. -/
def payableCents (c : Consignment) : Nat :=
  if flatApplies c then flatChargeCents c.valueCents else normalTotal c

/-! ## Theorems -/

/-- The flat rate is at most 10 % of the value, whatever the rounding. -/
theorem flat_le_ten_percent (v : Nat) : flatChargeCents v * 10 ≤ v :=
  Nat.div_mul_le_self v 10

/-- On a value that is a whole number of units of ten cents, the 10 % flat charge is exact. -/
theorem flat_exact_on_whole_units (v : Nat) : flatChargeCents (v * 10) = v :=
  Nat.mul_div_left v (n := 10) (by decide)

/-- The flat charge is strictly below the value of any positive consignment. -/
theorem flat_lt_value (v : Nat) (h : 0 < v) : flatChargeCents v < v :=
  Nat.div_lt_self h (by decide)

/-- The charges a transaction is liable to do not affect whether the flat rate applies. -/
theorem flatApplies_charges (c : Consignment) (l : List (ChargeKind × Nat)) :
    flatApplies { c with charges := l } = flatApplies c := rfl

/-- Art. 1(2): under the flat rate, one charge covers all the charges, whatever their number
    and their amounts: doubling the itemised charges does not change what is paid. -/
theorem one_flat_charge_for_all (c : Consignment) (h : flatApplies c = true) :
    payableCents { c with charges := c.charges ++ c.charges } = payableCents c := by
  simp [payableCents, flatApplies_charges, h]

/-- Art. 1(1): under the flat rate no agricultural or 1059/69 charge is collected on top of
    it, whatever its amount. -/
theorem no_charge_on_top (c : Consignment) (h : flatApplies c = true) (k : ChargeKind)
    (a : Nat) :
    payableCents { c with charges := (k, a) :: c.charges } = payableCents c := by
  simp [payableCents, flatApplies_charges, h]

/-- Art. 1(2): under the flat rate, what is paid does not depend on the charges at all. -/
theorem flat_independent_of_charges (c : Consignment) (h : flatApplies c = true)
    (l : List (ChargeKind × Nat)) :
    payableCents { c with charges := l } = flatChargeCents c.valueCents := by
  simp [payableCents, flatApplies_charges, h]

/-- Art. 1(3): a request made before the imposition of the charge excludes the flat rate. -/
theorem timely_request_excludes_flat (c : Consignment) (hr : c.requestedNormal = true)
    (hi : c.imposed = false) : flatApplies c = false := by
  simp [flatApplies, optionExercised, hr, hi]

/-- Art. 1(3): a request made after the imposition is too late for a non-commercial
    consignment, the flat rate still applies. -/
theorem late_request_ignored (c : Consignment) (hr : c.requestedNormal = true)
    (hi : c.imposed = true) (hc : c.commercial = false) : flatApplies c = true := by
  simp [flatApplies, optionExercised, hr, hi, hc]

/-- Art. 1(3): when the addressee validly asks for the normal charges, they are what is paid. -/
theorem normal_charges_when_requested (c : Consignment) (hr : c.requestedNormal = true)
    (hi : c.imposed = false) : payableCents c = normalTotal c := by
  simp [payableCents, flatApplies, optionExercised, hr, hi]

/-- CCT Part II B(2): the flat rate is reserved to non-commercial importations. -/
theorem commercial_no_flat (c : Consignment) (hc : c.commercial = true) :
    flatApplies c = false := by
  simp [flatApplies, hc]

/-- Art. 1(2): several itemised charges are summed in the normal regime. -/
theorem normal_total_two (c : Consignment) (k l : ChargeKind) (a b : Nat) :
    normalTotal { c with charges := [(k, a), (l, b)] } = a + b := by
  simp [normalTotal]

/-! ## Entry into force (Art. 2) -/

/-- Publication of the Regulation in the Official Journal (OJ L 361, 29.12.1973, p. 8). -/
def published : Date := ⟨1973, 12, 29⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 30 December 1973. -/
theorem inForce_day : inForce.toDays = (⟨1973, 12, 30⟩ : Date).toDays := by decide

end EuLaw.Customs.SmallConsignments
