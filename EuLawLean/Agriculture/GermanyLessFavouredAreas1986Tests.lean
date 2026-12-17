import EuLawLean.Agriculture.GermanyLessFavouredAreas1986

/-!
# Directive 86/465/EEC: tests

Worked cases for `GermanyLessFavouredAreas1986.lean`.
-/

namespace EuLaw.Agriculture.GermanyLessFavouredAreas1986Tests

open EuLaw.Agriculture.GermanyLessFavouredAreas1986

#guard citedParagraphs.length == 3
#guard laender.length == 11
#guard laender.eraseDups.length == 11
#guard zoneKinds.length == 3
#guard !bindsAllMemberStates addressees

end EuLaw.Agriculture.GermanyLessFavouredAreas1986Tests
