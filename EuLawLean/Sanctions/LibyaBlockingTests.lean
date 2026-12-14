import EuLawLean.Sanctions.LibyaBlocking

/-! Tests for Regulation (EEC) No 3275/93, the Libya blocking statute. -/

namespace EuLaw.Sanctions.LibyaBlocking

open EuLaw.Time

-- Art. 1: claim forms.
#guard claimForms.length == 5
#guard libyaPersonCategories == 5

-- Arts. 2 and 3: prohibition and exceptions.
#guard maySatisfy false == false
#guard maySatisfy true == true
#guard prohibitionReaches "body of a Member State" == true
#guard prohibitionReaches "third country" == false
#guard exceptions.length == 6
#guard excepted .employment == true

-- Art. 4: burden.
#guard burdenOfProof "defendant" == "claimant"

-- Art. 6: dates.
#guard publication == ⟨1993, 11, 30⟩
#guard applicationDate == ⟨1993, 12, 1⟩

end EuLaw.Sanctions.LibyaBlocking
