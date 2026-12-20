import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Special arrangements for imports of olive oil from Lebanon:
Council Regulation (EC) No 2007/97

Source: Council Regulation (EC) No 2007/97 of 9 October 1997 laying down certain rules for
the application of the special arrangements for imports of olive oil originating in
Lebanon, OJ L 284, 16.10.1997, p. 15, ELI
<http://data.europa.eu/eli/reg/1997/2007/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 2(1): the customs duty on unrefined olive oil of CN codes 1509 10 10, 1509 10 90 and
  1510 00 10, wholly obtained in Lebanon and transported directly, is reduced by
  ECU 0,7245 per 100 kg.
* Art. 2(2): where Lebanon levies a special export charge, a further reduction equal to
  the charge, capped at ECU 5,796 per 100 kg.
* Art. 2(3): the further reduction applies only on proof that the charge is reflected in
  the import price.
* Art. 3: detailed rules under the Art. 38 procedure of Regulation 136/66.
* Art. 4: adjustments when the special arrangements are amended, under the same procedure.
* Art. 5: Regulation 1620/77 repealed.
* Art. 6: entry into force on the day following publication (16 October 1997, so
  17 October 1997), application from 1 July 1997, so retroactively.

Assumptions: amounts in ten-thousandths of an ECU per 100 kg (ECU 0,7245 = 7245). Not
modelled: the detailed implementing rules.
-/

namespace EuLaw.Customs.LebanonOliveOil

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The reductions (Art. 2) -/

/-- The basic reduction, ECU 0,7245 per 100 kg, in ten-thousandths. -/
def baseReduction : Nat := 7245

/-- The cap on the special-charge reduction, ECU 5,796 per 100 kg. -/
def specialCap : Nat := 57960

/-- The reduction for the special export charge, capped. -/
def specialReduction (charge : Nat) : Nat :=
  min charge specialCap

/-- The special reduction never exceeds the cap. -/
theorem special_le_cap (c : Nat) : specialReduction c ≤ specialCap :=
  Nat.min_le_right c specialCap

/-- Nor the charge. -/
theorem special_le_charge (c : Nat) : specialReduction c ≤ c :=
  Nat.min_le_left c specialCap

/-- A small charge is fully deducted. -/
theorem special_full {c : Nat} (h : c ≤ specialCap) : specialReduction c = c :=
  Nat.min_eq_left h

/-- A large one is capped. -/
theorem special_capped {c : Nat} (h : specialCap ≤ c) : specialReduction c = specialCap :=
  Nat.min_eq_right h

/-- The total reduction, basic plus special. -/
def totalReduction (charge : Nat) : Nat :=
  baseReduction + specialReduction charge

/-- The total never exceeds the basic reduction plus the cap. -/
theorem total_bound (c : Nat) : totalReduction c ≤ 7245 + 57960 :=
  Nat.add_le_add_left (special_le_cap c) baseReduction

/-- The bound is ECU 6,5205 per 100 kg. -/
theorem bound_value : (7245 + 57960 : Nat) = 65205 := by decide

/-- The special reduction applies only on proof that the charge is reflected in the import
    price (Art. 2(3)). -/
def specialApplies (proofReflected : Bool) : Bool :=
  proofReflected

/-- With the proof. -/
theorem with_proof : specialApplies true = true := rfl

/-- Without it. -/
theorem without_proof : specialApplies false = false := rfl

/-! ## The products (Arts. 1 and 2) -/

/-- The three CN codes covered. -/
def cnCodes : List String := ["1509 10 10", "1509 10 90", "1510 00 10"]

/-- Three of them. -/
theorem cn_count : cnCodes.length = 3 := rfl

/-- They are distinct. -/
theorem cn_distinct : cnCodes.eraseDups.length = 3 := by decide

/-- The basic reduction needs the oil wholly obtained in Lebanon and transported directly. -/
def basicApplies (whollyObtained directTransport : Bool) : Bool :=
  whollyObtained && directTransport

/-- With both. -/
theorem basic_all : basicApplies true true = true := rfl

/-- Without direct transport, no. -/
theorem no_direct (a : Bool) : basicApplies a false = false := by
  cases a <;> rfl

/-- Art. 4: adjustments are adopted only when the special arrangements change.
    -/
def adjustmentNeeded (arrangementsAmended : Bool) : Bool :=
  arrangementsAmended

/-- With an amendment. -/
theorem adjustment_yes : adjustmentNeeded true = true := rfl

/-- Without one, none. -/
theorem adjustment_no : adjustmentNeeded false = false := rfl

/-! ## Repeal and entry into force (Arts. 5 and 6) -/

/-- The repealed Regulation 1620/77 is no longer in force, this one is. -/
inductive Act where
  | reg1620_77
  | reg2007_97

/-- The repeal. -/
def inForce : Act → Bool
  | .reg1620_77 => false
  | .reg2007_97 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg1620_77 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg2007_97 = true := rfl

/-- Published on 16 October 1997 (OJ L 284). -/
def publishedOn : Date := ⟨1997, 10, 16⟩

/-- Art. 6: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 17 October 1997. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 10, 17⟩ := by decide

/-- Art. 6: application from 1 July 1997. -/
def appliesFrom : Date := ⟨1997, 7, 1⟩

/-- The application precedes publication: retroactive effect. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By 107 days. -/
theorem retroactive_span : publishedOn.toDays - appliesFrom.toDays = 107 := by decide

end EuLaw.Customs.LebanonOliveOil
