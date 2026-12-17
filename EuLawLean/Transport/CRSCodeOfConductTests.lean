import EuLawLean.Transport.CRSCodeOfConduct

/-!
# Regulation (EC) No 80/2009: tests

Worked cases for `CRSCodeOfConduct.lean`.
-/

namespace EuLaw.Transport.CRSCodeOfConductTests

open EuLaw.Transport.CRSCodeOfConduct

-- Air products covered, rail only alongside them.
#guard productCovered .air false
#guard productCovered .rail true
#guard !productCovered .rail false

-- The ranking ignores identity: two carriers of equal attributes, different names.
#guard rank ⟨"alpha", 5⟩ == rank ⟨"beta", 5⟩
#guard rank ⟨"alpha", 5⟩ != rank ⟨"alpha", 6⟩

-- Entry into force dates.
#guard adoptionDate == ⟨2008, 12, 18⟩
#guard entryDate == ⟨2009, 3, 29⟩
#guard adoptionDate < entryDate

end EuLaw.Transport.CRSCodeOfConductTests
