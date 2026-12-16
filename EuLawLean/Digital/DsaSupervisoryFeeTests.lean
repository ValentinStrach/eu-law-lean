import EuLawLean.Digital.DsaSupervisoryFee

/-!
# Tests for Regulation (EU) 2023/1127: DSA supervisory fees

Concrete cases: the cost-year shift, the rounding, the designation coefficient, the fee
cap and the interest.
-/

namespace EuLaw.Digital.DsaSupervisoryFee

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the cost basis.
#guard costYear 2024 == 2025
#guard adjustedCosts 1000 1200 == 1200
#guard adjustedCosts 1000 800 == 1000

-- Art. 4: the coefficients.
#guard round100k 2734567 == 2700000
#guard round100k 99999 == 0
#guard designationBp 365 365 == 10000
#guard designationBp 0 365 == 0
#guard designationBp 365 366 == 9972

-- Art. 5: the cap.
#guard feeCap 1000000000 == 500000
#guard withinCap 500000 1000000000 == true
#guard withinCap 500001 1000000000 == false

-- Interest and entry.
#guard defaultInterestBp 400 == 750
#guard entryDate == ⟨2023, 6, 29⟩

end EuLaw.Digital.DsaSupervisoryFee
