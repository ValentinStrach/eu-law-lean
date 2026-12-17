import EuLawLean.Agriculture.FinlandLessFavouredAreas1995

/-!
# Decision 95/412/EC: tests

Worked cases for `FinlandLessFavouredAreas1995.lean`.
-/

namespace EuLaw.Agriculture.FinlandLessFavouredAreas1995Tests

open EuLaw.Agriculture.FinlandLessFavouredAreas1995

#guard annexes.length == 3
#guard citedParagraphs.length == 3
#guard 5 ∈ citedParagraphs
#guard !bindsAllMemberStates addressees
#guard 3 ∉ articleNumbers

end EuLaw.Agriculture.FinlandLessFavouredAreas1995Tests
