import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2017/1485: electricity transmission system operation

Source: Commission Regulation (EU) 2017/1485 establishing a guideline on electricity transmission
system operation, consolidated version of 15 March 2021 (`02017R1485-20210315`), retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/02017R1485-20210315>) on
17 December 2026, 192 articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 127(2): the nominal frequency is 50 Hz for all synchronous areas.
* The standard frequency range, a symmetrical interval around the nominal frequency, modelled
  in millihertz (50 Hz is 50 000 mHz), with the boundaries proved concretely for a deviation of
  200 mHz (49 800 and 50 200 mHz accepted, 49 799 refused), the nominal frequency proved to be
  in every range, and a general theorem that the narrower 200 mHz range is contained in the
  500 mHz one (the Level 1 and Level 2 FRCE ranges of the GB and IE/NI synchronous areas).
* The unit: 200 mHz is less than one hertz.

## Assumptions and readings

* Frequencies and deviations are in whole millihertz.
* Not modelled: the 191 other articles (the operational agreements, the frequency and voltage
  control, the outage planning, the data exchange and the annex tables, which are graphics in
  the CELLAR text).
-/

namespace EuLaw.Energy.SystemOperation2017

/-- The nominal frequency, 50 Hz, in millihertz. -/
def nominalFrequencyMhz : Nat := 50000

/-- The standard frequency range around the nominal frequency, in millihertz. -/
def inStandardRange (frequencyMhz deviationMhz : Nat) : Bool :=
  decide (nominalFrequencyMhz - deviationMhz ≤ frequencyMhz ∧
    frequencyMhz ≤ nominalFrequencyMhz + deviationMhz)

/-- The nominal frequency itself is in every range. -/
theorem nominal_in_range (d : Nat) : inStandardRange nominalFrequencyMhz d = true := by
  unfold inStandardRange nominalFrequencyMhz
  simp

/-- With 200 mHz of deviation, 49.800 Hz is at the lower edge and accepted. -/
theorem lower_edge : inStandardRange 49800 200 = true := by decide

/-- The upper edge, 50.200 Hz, is accepted too: the interval is symmetric. -/
theorem upper_edge : inStandardRange 50200 200 = true := by decide

/-- One mHz below the lower edge is refused. -/
theorem below_lower_edge : inStandardRange 49799 200 = false := by decide

/-- The Level 1 range (200 mHz) is contained in the Level 2 range (500 mHz). -/
theorem level1_in_level2 {f : Nat} (h : inStandardRange f 200 = true) :
    inStandardRange f 500 = true := by
  unfold inStandardRange nominalFrequencyMhz at *
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- The converse fails at the edges: 50.400 Hz is in the Level 2 range but not in Level 1. -/
theorem level2_not_level1 : inStandardRange 50400 500 = true ∧ inStandardRange 50400 200 = false :=
  ⟨by decide, by decide⟩

/-- Two hundred millihertz is less than a hertz. -/
theorem less_than_a_hertz : 200 < 1000 := by decide

end EuLaw.Energy.SystemOperation2017
