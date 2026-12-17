import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 1694/77: temporary suspension for Turkish wine

Source: Council Regulation (EEC) No 1694/77 of 25 July 1977 extending for the sixth time the
system of temporary partial suspension of the Common Customs Tariff duties on wine of fresh
grapes originating in Turkey, OJ L 188, 28.7.1977, p. 1, ELI
<http://data.europa.eu/eli/reg/1977/1694/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31977R1694>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX); applicable
  until a definitive tariff system is implemented for Turkey (Art. 2).

## Provisions modelled

* Art. 1(1): the duty on Turkish wine is 60 % of the Common Customs Tariff duty, modelled as
  exact integer arithmetic, proved never above the CCT duty and strictly below it for a
  positive duty, with an example.
* Art. 1(2): the reduction applies only if the conditions of the wine market organisation are
  met, modelled as an `Option`: a reduced duty when they are, none when they are not.
* Art. 2: the temporary regime applies exactly while no definitive system is in place, both
  cases proved.
* Art. 2: the date chain - adoption on 25 July 1977, OJ publication on 28 July 1977, entry
  into force on 1 September 1977 - proved strictly ordered, with the 35-day gap between
  publication and entry computed.

## Assumptions and readings

* Duties are in hundredths of a unit, the percentage applied with integer division.
* The conditions of Regulation 816/70 are an external reference, modelled by a Boolean.
-/

namespace EuLaw.Customs.TurkishWine1977

open EuLaw.Time

/-! ## Art. 1: the reduced duty -/

/-- The percentage of the CCT duty, 60 %. -/
def suspensionPct : Nat := 60

/-- The duty after the suspension, in hundredths, with integer division. -/
def reducedDuty (cctDuty : Nat) : Nat :=
  cctDuty * suspensionPct / 100

/-- The reduced duty never exceeds the CCT one. -/
theorem reduced_le (d : Nat) : reducedDuty d ≤ d := by
  unfold reducedDuty suspensionPct
  have h : d * 60 ≤ d * 100 := Nat.mul_le_mul_left d (by decide)
  calc d * 60 / 100 ≤ d * 100 / 100 := Nat.div_le_div_right h
    _ = d := Nat.mul_div_left d (n := 100) (by decide)

/-- For a positive duty the reduction is strict. -/
theorem reduced_strict {d : Nat} (h : 0 < d) : reducedDuty d < d := by
  unfold reducedDuty suspensionPct
  rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 100)]
  exact Nat.mul_lt_mul_of_pos_left (by decide : 60 < 100) h

/-- A CCT duty of 100 gives 60. -/
theorem example_100 : reducedDuty 100 = 60 := by decide

/-- The reduction is applied only if the conditions of the wine market organisation are
    met: a reduced duty when they are, none otherwise. -/
def dutyIf (conditionsMet : Bool) (cctDuty : Nat) : Option Nat :=
  if conditionsMet then some (reducedDuty cctDuty) else none

/-- Conditions met: the reduced duty. -/
theorem conditions_met : dutyIf true 100 = some 60 := rfl

/-- Conditions not met: no reduced duty. -/
theorem conditions_not_met : dutyIf false 100 = none := rfl

/-! ## Art. 2: the temporary regime -/

/-- The regime applies until a definitive tariff system is implemented for Turkey. -/
def temporaryApplies (definitiveInPlace : Bool) : Bool :=
  !definitiveInPlace

/-- It applies while no definitive system is in place. -/
theorem applies_meanwhile : temporaryApplies false = true := rfl

/-- It stops once the definitive system is implemented. -/
theorem stops_when_definitive : temporaryApplies true = false := rfl

/-! ## Art. 2: the dates -/

/-- Adopted on 25 July 1977. -/
def adoptionDate : Date := ⟨1977, 7, 25⟩

/-- Published in OJ L 188 of 28 July 1977. -/
def publicationDate : Date := ⟨1977, 7, 28⟩

/-- Entered into force on 1 September 1977. -/
def entryDate : Date := ⟨1977, 9, 1⟩

/-- Adoption precedes publication. -/
theorem adoption_before_publication : adoptionDate < publicationDate := by decide

/-- Publication precedes entry into force. -/
theorem publication_before_entry : publicationDate < entryDate := by decide

/-- The chain is strict. -/
theorem chain : adoptionDate < publicationDate ∧ publicationDate < entryDate :=
  ⟨by decide, by decide⟩

/-- Thirty-five days between publication and entry into force. -/
theorem gap_days : entryDate.toDays - publicationDate.toDays = 35 := by decide

end EuLaw.Customs.TurkishWine1977
