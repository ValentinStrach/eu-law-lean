import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Special arrangements for imports of olive oil from Algeria:
Council Regulation (EC) No 2005/97

Source: Council Regulation (EC) No 2005/97 of 9 October 1997 laying down certain rules for
the application of the special arrangements for imports of olive oil originating in
Algeria, OJ L 284, 16.10.1997, p. 11, ELI <http://data.europa.eu/eli/reg/1997/2005/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the rules for the special arrangements for Algerian olive oil.
* Art. 2(1): the unrefined olive oil of CN codes 1509 10 10, 1509 10 90 and 1510 00 10,
  wholly obtained in Algeria and transported directly, gets a reduction of ECU 0,7245 per
  100 kg.
* Art. 2(2): a further reduction equal to the Algerian special export charge, capped at
  ECU 14,60 per 100 kg.
* Art. 2(3): the further reduction applies only on proof that the charge is reflected in
  the import price.
* Art. 3: the refined oil reductions, ECU 4,661 per 100 kg for CN 1509 90 00 and
  ECU 8,754 for CN 1510 00 90.
* Art. 6: Regulation 1514/76 repealed.
* Art. 7: entry into force on the day following publication (16 October 1997, so
  17 October 1997), application from 1 July 1997, so retroactively.

Assumptions: amounts in ten-thousandths of an ECU per 100 kg. Not modelled: the detailed
implementing rules of Art. 4.

The basic reduction of ECU 0,7245 is the same as in the parallel Regulation for Lebanon
(2007/97), while the cap differs (ECU 14,60 here against ECU 5,796 there): each figure is
taken from its own act.
-/

namespace EuLaw.Customs.AlgeriaOliveOil

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and adjustments (Arts. 1 and 5) -/

/-- Art. 1: the Regulation concerns olive oil originating in Algeria. -/
def inScope (algerianOil : Bool) : Bool :=
  algerianOil

/-- Algerian oil is in scope. -/
theorem algerian_yes : inScope true = true := rfl

/-- Other oil is not. -/
theorem other_no : inScope false = false := rfl

/-- Art. 5: adjustments are adopted only when the special arrangements are amended. -/
def adjustmentNeeded (arrangementsAmended : Bool) : Bool :=
  arrangementsAmended

/-- With an amendment. -/
theorem adjustment_yes : adjustmentNeeded true = true := rfl

/-- Without one, none. -/
theorem adjustment_no : adjustmentNeeded false = false := rfl

/-! ## The reductions (Arts. 2 and 3) -/

/-- The three kinds of product concerned. -/
inductive Product where
  | unrefined
  | refined1509
  | refined1510
  deriving DecidableEq, Repr

/-- The reduction per 100 kg, in ten-thousandths of an ECU. -/
def reduction : Product → Nat
  | .unrefined => 7245
  | .refined1509 => 4661
  | .refined1510 => 8754

/-- The unrefined reduction. -/
theorem unrefined_value : reduction .unrefined = 7245 := rfl

/-- The 1509 refined reduction. -/
theorem refined1509_value : reduction .refined1509 = 4661 := rfl

/-- The 1510 refined reduction. -/
theorem refined1510_value : reduction .refined1510 = 8754 := rfl

/-- The three reductions are ordered: the 1509 refined one is the lowest, the 1510 one the
    highest. -/
theorem reductions_ordered :
    reduction .refined1509 < reduction .unrefined ∧
    reduction .unrefined < reduction .refined1510 := by decide

/-- Every reduction is positive. -/
theorem all_positive (p : Product) : 0 < reduction p := by
  cases p <;> decide

/-- The three reductions differ. -/
theorem reductions_distinct :
    [reduction .unrefined, reduction .refined1509, reduction .refined1510].eraseDups.length
      = 3 := by decide

/-- The cap on the special-charge reduction, ECU 14,60 per 100 kg. -/
def specialCap : Nat := 14600

/-- The cap is above the basic reduction of unrefined oil. -/
theorem cap_above_base : reduction .unrefined < specialCap := by decide

/-- The special-charge reduction, capped. -/
def specialReduction (charge : Nat) : Nat :=
  min charge specialCap

/-- Never above the cap. -/
theorem special_le_cap (c : Nat) : specialReduction c ≤ specialCap :=
  Nat.min_le_right c specialCap

/-- Never above the charge. -/
theorem special_le_charge (c : Nat) : specialReduction c ≤ c :=
  Nat.min_le_left c specialCap

/-- Below the cap, the charge in full. -/
theorem special_full {c : Nat} (h : c ≤ specialCap) : specialReduction c = c :=
  Nat.min_eq_left h

/-- Above it, the cap. -/
theorem special_capped {c : Nat} (h : specialCap ≤ c) : specialReduction c = specialCap :=
  Nat.min_eq_right h

/-- The special reduction applies only on proof that the charge is reflected in the price
    (Art. 2(3)). -/
def specialApplies (proofReflected : Bool) : Bool :=
  proofReflected

/-- With the proof. -/
theorem with_proof : specialApplies true = true := rfl

/-- Without it. -/
theorem without_proof : specialApplies false = false := rfl

/-- The origin and transport conditions of the basic reduction (Art. 2(1)). -/
def basicApplies (whollyObtained directTransport : Bool) : Bool :=
  whollyObtained && directTransport

/-- With both. -/
theorem basic_all : basicApplies true true = true := rfl

/-- Without direct transport, no. -/
theorem no_direct (a : Bool) : basicApplies a false = false := by
  cases a <;> rfl

/-! ## Repeal and entry into force (Arts. 6 and 7) -/

/-- The repealed Regulation 1514/76 and this one. -/
inductive Act where
  | reg1514_76
  | reg2005_97

/-- Only this one remains in force. -/
def inForce : Act → Bool
  | .reg1514_76 => false
  | .reg2005_97 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg1514_76 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg2005_97 = true := rfl

/-- Published on 16 October 1997 (OJ L 284). -/
def publishedOn : Date := ⟨1997, 10, 16⟩

/-- Art. 7: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 17 October 1997. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 10, 17⟩ := by decide

/-- Art. 7: application from 1 July 1997. -/
def appliesFrom : Date := ⟨1997, 7, 1⟩

/-- The application precedes publication: retroactive effect. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By 107 days. -/
theorem retroactive_span : publishedOn.toDays - appliesFrom.toDays = 107 := by decide

end EuLaw.Customs.AlgeriaOliveOil
