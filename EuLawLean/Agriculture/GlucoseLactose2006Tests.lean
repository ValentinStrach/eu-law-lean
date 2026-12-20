import EuLawLean.Agriculture.GlucoseLactose2006

/-! Concrete cases for Regulation 1667/2006. -/

open EuLaw.Agriculture.GlucoseLactose2006
open EuLaw.Time

-- Arts. 1 and 2: the codes.
#guard glucoseCodes.length == 5
#guard glucoseCodes.eraseDups.length == 5
#guard lactoseCodes.length == 2
#guard glucoseCodes.all (fun c => c ∉ lactoseCodes)

-- Arts. 1 to 3: the treatment and amendments.
#guard treated false true == true
#guard extendsOnAmendment true == false

-- Arts. 4 and 5: repeal and entry into force.
#guard inForce .reg2730_75 == false
#guard inForceOn == ⟨2006, 12, 1⟩
