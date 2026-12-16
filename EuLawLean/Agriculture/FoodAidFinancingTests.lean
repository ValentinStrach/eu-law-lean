import EuLawLean.Agriculture.FoodAidFinancing

/-!
# Tests for Regulation (EEC) No 2681/74: Community financing of food-aid expenditure

Concrete cases: the administrative exclusion of Art. 1, the two budget lines of Art. 2,
the advance rule of Art. 3 and the dates of Art. 6.
-/

namespace EuLaw.Agriculture.FoodAidFinancing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 2: financing and charging.
#guard financed false == true
#guard financed true == false
#guard chargedTo true == .eaggfGuarantee
#guard chargedTo false == .title9FoodAid

-- Art. 3: advances on request.
#guard advancesGranted true == true
#guard advancesGranted false == false

-- Art. 6: entry into force on the third day after publication of 25 October 1974.
#guard entryDate == ⟨1974, 10, 28⟩

end EuLaw.Agriculture.FoodAidFinancing
