import EuLawLean.Agriculture.DenmarkLessFavouredAreas1998

/-!
# Directive 98/9/EC: tests

Worked cases for `DenmarkLessFavouredAreas1998.lean`.
-/

namespace EuLaw.Agriculture.DenmarkLessFavouredAreas1998Tests

open EuLaw.Time EuLaw.Agriculture.DenmarkLessFavouredAreas1998

#guard frameworkArticle == 25
#guard includedInCommunityList
#guard entryOn publication == (⟨1998, 1, 29⟩ : Date)
#guard !bindsAllMemberStates addressees

end EuLaw.Agriculture.DenmarkLessFavouredAreas1998Tests
