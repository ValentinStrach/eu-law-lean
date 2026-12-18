import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Special arrangements for imports of olive oil from Morocco:
Council Regulation (EC) No 2006/97

Source: Council Regulation (EC) No 2006/97 of 9 October 1997 laying down certain rules for
the application of the special arrangements for imports of olive oil originating in
Morocco, OJ L 284, 16.10.1997, p. 13, ELI <http://data.europa.eu/eli/reg/1997/2006/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the rules for the special arrangements for Moroccan olive oil.
* Art. 2(1): the unrefined olive oil of CN codes 1509 10 10, 1509 10 90 and 1510 00 10,
  wholly obtained in Morocco and transported directly, gets a reduction of ECU 0,7245 per
  100 kg.
* Art. 2(2): a further reduction equal to the Moroccan special export charge, the text
  reading "not exceeding ECU 14,60 per 100 kilograms, plus ECU 14,60 per 100 kilograms",
  an ambiguous wording recorded here with both readings (a cap of ECU 14,60 and a cap of
  ECU 29,20).
* Art. 2(3): the further reduction applies only on proof that the charge is reflected in
  the import price.
* Art. 3: the refined oil reductions, ECU 4,661 for CN 1509 90 00 and ECU 8,754 for
  CN 1510 00 90.
* Art. 6: Regulation 1521/76 repealed.
* Art. 7: entry into force on the day following publication (16 October 1997, so
  17 October 1997), application from 1 July 1997, so retroactively.

Assumptions: amounts in ten-thousandths of an ECU per 100 kg. Not modelled: the detailed
implementing rules of Art. 4.

The basic reduction and the refined reductions are the same as in the parallel Regulations
for Algeria (2005/97) and Lebanon (2007/97); the cap wording differs from one act to the
other, each figure being taken from its own act.
-/

namespace EuLaw.Customs.MoroccoOliveOil

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and adjustments (Arts. 1 and 5) -/

/-- Art. 1: the Regulation concerns olive oil originating in Morocco. -/
def inScope (moroccanOil : Bool) : Bool :=
  moroccanOil

/-- Moroccan oil is in scope. -/
theorem moroccan_yes : inScope true = true := rfl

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

/-- Ordered: the 1509 refined one lowest, the 1510 one highest. -/
theorem reductions_ordered :
    reduction .refined1509 < reduction .unrefined ∧
    reduction .unrefined < reduction .refined1510 := by decide

/-- Every reduction is positive. -/
theorem all_positive (p : Product) : 0 < reduction p := by
  cases p <;> decide

/-! ## The two readings of the cap (Art. 2(2)) -/

/-- The cap as a single ECU 14,60. -/
def capStrict : Nat := 14600

/-- The cap if the printed "plus ECU 14,60" is added, ECU 29,20. -/
def capWithPlus : Nat := 14600 + 14600

/-- The second reading is the double of the first. -/
theorem cap_double : capWithPlus = 2 * capStrict := by decide

/-- The two readings differ. -/
theorem caps_differ : capStrict ≠ capWithPlus := by decide

/-- The special reduction under the strict reading. -/
def specialStrict (charge : Nat) : Nat :=
  min charge capStrict

/-- Under the plus reading. -/
def specialWithPlus (charge : Nat) : Nat :=
  min charge capWithPlus

/-- The plus reading never gives less. -/
theorem plus_never_less (c : Nat) : specialStrict c ≤ specialWithPlus c := by
  unfold specialStrict specialWithPlus capStrict capWithPlus
  omega

/-- A charge above both caps is capped more generously under the plus reading. -/
theorem plus_example : specialStrict 50000 = 14600 ∧ specialWithPlus 50000 = 29200 := by
  decide

/-- The basic reduction is below the strict cap. -/
theorem base_below_cap : reduction .unrefined < capStrict := by decide

/-- The special reduction applies only on proof that the charge is reflected in the price
    (Art. 2(3)). -/
def specialApplies (proofReflected : Bool) : Bool :=
  proofReflected

/-- With the proof. -/
theorem with_proof : specialApplies true = true := rfl

/-- Without it. -/
theorem without_proof : specialApplies false = false := rfl

/-- The origin and transport conditions (Art. 2(1)). -/
def basicApplies (whollyObtained directTransport : Bool) : Bool :=
  whollyObtained && directTransport

/-- With both. -/
theorem basic_all : basicApplies true true = true := rfl

/-- Without direct transport, no. -/
theorem no_direct (a : Bool) : basicApplies a false = false := by
  cases a <;> rfl

/-! ## Repeal and entry into force (Arts. 6 and 7) -/

/-- The repealed Regulation 1521/76 and this one. -/
inductive Act where
  | reg1521_76
  | reg2006_97

/-- Only this one remains in force. -/
def inForce : Act → Bool
  | .reg1521_76 => false
  | .reg2006_97 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg1521_76 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg2006_97 = true := rfl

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

end EuLaw.Customs.MoroccoOliveOil
