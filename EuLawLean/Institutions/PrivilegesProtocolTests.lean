import EuLawLean.Institutions.PrivilegesProtocol

/-!
# Tests for Regulation (EEC, Euratom, ECSC) No 549/69: privileges and immunities

Concrete cases: the Art. 12 letters by status, the local staff exclusions and the
institution groups.
-/

namespace EuLaw.Institutions.PrivilegesProtocol

-- Art. 1: the Art. 12 letters.
#guard art12Letters .localStaff == ["a"]
#guard art12Letters .nonActive == ["a", "c"]
#guard art12Letters .activeOfficial == ["a", "b", "c"]
#guard art12a true == false
#guard art12a false == true

-- Arts. 2 and 3: the local staff exclusions.
#guard art13Covered true == false
#guard art13Covered false == true
#guard art14Covered true == false

-- Arts. 4, 4b and 4c: the institution groups.
#guard sameConditionBodies.length == 3
#guard sameConditionBodies.length * coveredGroups.length == 6

end EuLaw.Institutions.PrivilegesProtocol
