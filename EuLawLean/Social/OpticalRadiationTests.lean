import EuLawLean.Social.OpticalRadiation

/-!
# Directive 2006/25/EC: tests

Worked cases for `OpticalRadiation.lean`.
-/

namespace EuLaw.Social.OpticalRadiationTests

open EuLaw.Time EuLaw.Social.OpticalRadiation

#guard applies false
#guard !applies true
#guard annexFor .nonCoherent == 1
#guard annexFor .laser == 2
#guard mayotteDerogation ⟨2017, 12, 31⟩
#guard !mayotteDerogation ⟨2018, 1, 1⟩
#guard !derogable .generalPrinciples
#guard derogable .specificRequirement
#guard publication == ⟨2006, 4, 27⟩
#guard transpositionDeadline == ⟨2010, 4, 27⟩
#guard entryOn publication == ⟨2006, 4, 27⟩

end EuLaw.Social.OpticalRadiationTests
