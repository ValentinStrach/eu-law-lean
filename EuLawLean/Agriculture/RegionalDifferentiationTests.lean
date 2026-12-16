import EuLawLean.Agriculture.RegionalDifferentiation

/-!
# Tests for Directive 73/440/EEC: regional differentiation

Concrete cases: the two area thresholds, the reference period, the age groups and the
mutual exclusion.
-/

namespace EuLaw.Agriculture.RegionalDifferentiation

-- Art. 1(1): the main-occupation threshold.
#guard areaQualifies 7500 == true
#guard areaQualifies 7499 == false

-- Art. 1(2)(b): the released-land threshold.
#guard releasedQualifies 7000 == true
#guard releasedQualifies 6999 == false
#guard releasedQualifies 7200 && !areaQualifies 7200

-- Art. 1(2)(b): the reference period.
#guard referencePeriodOk 12 == true
#guard referencePeriodOk 11 == false

-- Art. 3(2): the age groups.
#guard ageGroups.length == 3
#guard combinationAllowed 2 == true
#guard combinationAllowed 1 == false

-- Art. 1(4): the mutual exclusion.
#guard guidanceApplies false false == true
#guard guidanceApplies true false == false

end EuLaw.Agriculture.RegionalDifferentiation
