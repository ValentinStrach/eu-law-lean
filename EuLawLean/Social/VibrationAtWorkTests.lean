import EuLawLean.Social.VibrationAtWork

/-!
# Directive 2002/44/EC: tests

Worked cases for `VibrationAtWork.lean`.
-/

namespace EuLaw.Social.VibrationAtWorkTests

open EuLaw.Time EuLaw.Social.VibrationAtWork

#guard handArmLimit == 500
#guard handArmAction == 250
#guard wholeBodyLimit == 115
#guard wholeBodyAction == 50
#guard handArmLimit == 2 * handArmAction
#guard wholeBodyLimit != 2 * wholeBodyAction
#guard wholeBodyLimitVdv == 2100
#guard wholeBodyActionVdv == 910
#guard !exceeds handArmAction 250
#guard exceeds handArmAction 251
#guard !exceeds wholeBodyLimit 115
#guard exceeds wholeBodyLimit 116
#guard publication == ⟨2002, 7, 6⟩
#guard transpositionDeadline == ⟨2005, 7, 6⟩
#guard entryOn publication == ⟨2002, 7, 6⟩

end EuLaw.Social.VibrationAtWorkTests
