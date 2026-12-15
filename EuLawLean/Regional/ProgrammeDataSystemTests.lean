import EuLawLean.Regional.ProgrammeDataSystem

/-! Tests for Implementing Regulation (EU) No 821/2014 on programme contributions and the data
    system. -/

namespace EuLaw.Regional.ProgrammeDataSystem

open EuLaw.Time

-- Art. 1: separate contributions.
#guard separately ["P1", "P2"] == true
#guard separately ["P1", "P1"] == false

-- Arts. 4 and 5: publicity.
#guard monochromeAllowed "website" == false
#guard monochromeAllowed "print" == true
#guard adequateSurface 2500 == true
#guard adequateSurface 2499 == false

-- Arts. 7 to 11: the data system.
#guard accessAllowed true == true
#guard mayModify true == false
#guard mayModify false == true
#guard loggedOperations.length == 3
#guard interoperable "x" == true
#guard systemFunctions.length == 3
#guard documentationEntities.length == 3
#guard securityAspects.length == 3
#guard secured true true true == true
#guard secured true true false == false

end EuLaw.Regional.ProgrammeDataSystem
