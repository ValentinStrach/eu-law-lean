import EuLawLean.Agriculture.AcpBananaFramework

/-! Concrete cases for Regulation 856/1999. -/

open EuLaw.Agriculture.AcpBananaFramework
open EuLaw.Time

-- Arts. 1 and 2: the period and the suppliers.
#guard frameworkStart.toDays < frameworkEnd.toDays
#guard frameworkEnd == ⟨2009, 1, 1⟩
#guard traditionalSuppliers.length == 12
#guard decide ("Somalia" ∈ traditionalSuppliers)

-- Arts. 3 and 4: the aims and Somalia.
#guard [Aim.competitiveness, Aim.diversification].length == 2
#guard specialRegard true == true

-- Art. 5: the committee thresholds.
#guard needsCommittee 200000000 == false
#guard needsCommittee 200000001 == true
#guard increaseOver20 100 120 == false
#guard increaseOver20 100 121 == true

-- Art. 7: the reduction coefficient.
#guard effectiveReduction 0 == 1500
#guard effectiveReduction 1500 == 0
#guard effectiveReduction 2000 == 0
