import EuLawLean.Agriculture.AidLoanCalculation

/-! Tests for Regulation (EEC) No 2364/75 on aid in the form of subsidised loans. -/

namespace EuLaw.Agriculture.AidLoanCalculation

open EuLaw.Time

-- Art. 1: reductions.
#guard reduction 500 200 == 300
#guard reduction 500 500 == 0
#guard reduction 500 0 == 500
#guard reduction 500 700 == 0

-- Art. 2: Member States.
#guard memberStates.length == 8
#guard memberStates.contains "United Kingdom" == true

-- The aid element.
#guard aidElement 10000 500 200 == 300
#guard aidElement 10000 500 500 == 0
#guard aidElement 0 500 200 == 0

-- Art. 3: the decision day.
#guard usesRate ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ == true
#guard usesRate ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ == false

end EuLaw.Agriculture.AidLoanCalculation
