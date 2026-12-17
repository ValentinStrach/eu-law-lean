import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2002/44/EC: vibration at work

Source: Directive 2002/44/EC of the European Parliament and of the Council of 25 June 2002 on the
minimum health and safety requirements regarding the exposure of workers to the risks arising
from physical agents (vibration), OJ L 177, 6.7.2002, p. 13, ELI
<http://data.europa.eu/eli/dir/2002/44/oj>, consolidated version of 26 July 2019
(`02002L0044-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02002L0044-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2008 and 2019 (the consolidated text used here).
* Art. 15: entry into force on the publication day, 6 July 2002; Art. 14 gave the Member States
  until 6 July 2005 to transpose it.

## Provisions modelled

* Art. 3(1): hand-arm vibration, the daily exposure limit value of 5 m/s² and the action value
  of 2.5 m/s² (hundredths), proved ordered, the limit proved exactly twice the action value.
* Art. 3(2): whole-body vibration, the limit of 1.15 m/s² and the action value of 0.5 m/s²,
  proved ordered and proved NOT twice the action value, the limit proved above the hand-arm
  action value but below the hand-arm limit; the alternative vibration dose values of 21 and
  9.1 m/s^1.75 proved ordered.
* Exceedance of a value proved strict at each boundary.
* Art. 14: transposition no later than 6 July 2005, proved to be exactly 36 months after
  publication.
* Art. 15: entry into force on the publication day itself, by the `.dayOfPublication` rule,
  proved before the transposition deadline.

## Assumptions and readings

* Acceleration values are in hundredths of m/s² (1.15 is 115), the dose values in hundredths of
  m/s^1.75, so the comparisons are exact integer ones.
* The choice between acceleration and dose value belongs to the Member State (Art. 3(2)), both
  alternatives being modelled for the whole-body case.
* Not modelled: Arts. 1, 2, 4 to 13, 14(2) and 16 (definitions, employer obligations,
  derogations, health surveillance, addressees).
-/

namespace EuLaw.Social.VibrationAtWork

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the values, in hundredths of m/s² -/

/-- Art. 3(1)(a): the hand-arm daily exposure limit value, 5 m/s². -/
def handArmLimit : Nat := 500

/-- Art. 3(1)(b): the hand-arm daily exposure action value, 2.5 m/s². -/
def handArmAction : Nat := 250

/-- Art. 3(2)(a): the whole-body daily exposure limit value, 1.15 m/s². -/
def wholeBodyLimit : Nat := 115

/-- Art. 3(2)(b): the whole-body daily exposure action value, 0.5 m/s². -/
def wholeBodyAction : Nat := 50

/-- The hand-arm action value is below its limit. -/
theorem hand_arm_ordered : handArmAction < handArmLimit := by decide

/-- The whole-body action value is below its limit. -/
theorem whole_body_ordered : wholeBodyAction < wholeBodyLimit := by decide

/-- The hand-arm limit is exactly twice its action value (5 against 2.5). -/
theorem hand_arm_exactly_double : handArmLimit = 2 * handArmAction := rfl

/-- The whole-body limit is not twice its action value (1.15 against 1.0). -/
theorem whole_body_not_double : wholeBodyLimit ≠ 2 * wholeBodyAction := by decide

/-- The hand-arm limit is above the whole-body one. -/
theorem whole_body_limit_below_hand_arm : wholeBodyLimit < handArmLimit := by decide

/-- Art. 3(2): the alternative vibration dose values, 21 and 9.1 m/s^1.75, in hundredths. -/
def wholeBodyLimitVdv : Nat := 2100

/-- The dose action value, 9.1. -/
def wholeBodyActionVdv : Nat := 910

/-- They are ordered like their acceleration counterparts. -/
theorem vdv_ordered : wholeBodyActionVdv < wholeBodyLimitVdv := by decide

/-! ## Exceedance -/

/-- A value is exceeded when the measurement is strictly above it. -/
def exceeds (value measured : Nat) : Bool :=
  decide (value < measured)

/-- At the hand-arm action value, nothing is exceeded. -/
theorem at_action : exceeds handArmAction 250 = false := by decide

/-- One hundredth above, it is. -/
theorem above_action : exceeds handArmAction 251 = true := by decide

/-- At the whole-body limit, nothing is exceeded. -/
theorem at_limit : exceeds wholeBodyLimit 115 = false := by decide

/-- Above it, it is. -/
theorem above_limit : exceeds wholeBodyLimit 116 = true := by decide

/-- A measurement of 1.20 exceeds the whole-body limit but not the hand-arm action value. -/
theorem between_the_two : exceeds wholeBodyLimit 120 = true ∧ exceeds handArmAction 120 = false :=
  ⟨by decide, by decide⟩

/-! ## Arts. 14 and 15: dates -/

/-- OJ L 177 of 6 July 2002. -/
def publication : Date := ⟨2002, 7, 6⟩

/-- Art. 14(1): transposition no later than 6 July 2005. -/
def transpositionDeadline : Date := ⟨2005, 7, 6⟩

/-- Exactly three years after publication (36 months). -/
theorem transposition_three_years : transpositionDeadline = publication.addMonths 36 := by
  decide

/-- Art. 15: entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Directive entered into force on 6 July 2002. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2002, 7, 6⟩ := rfl

/-- Transposition was due three years later. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by decide

end EuLaw.Social.VibrationAtWork
