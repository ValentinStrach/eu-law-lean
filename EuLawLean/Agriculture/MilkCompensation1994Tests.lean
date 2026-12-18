import EuLawLean.Agriculture.MilkCompensation1994

/-! Concrete cases for Regulation 777/94. -/

open EuLaw.Agriculture.MilkCompensation1994
open EuLaw.Time

-- Art. 1: cap and treatment.
#guard maxEcuPer100Kg == 10
#guard perKgCents * 100 == maxEcuPer100Kg * 100
#guard treatment false == .reallocation
#guard treatment true == .compensation
#guard scheme false == "compensation of Article 2(5)"

-- Art. 2: entry into force.
#guard inForceOn == ⟨1994, 4, 15⟩
