import EuLawLean.Agriculture.LessFavouredAreasUK1984

/-!
# Directive 84/169/EEC: tests

Worked cases for `LessFavouredAreasUK1984.lean`.
-/

namespace EuLaw.Agriculture.LessFavouredAreasUK1984Tests

open EuLaw.Agriculture.LessFavouredAreasUK1984

#guard citedParagraphs.length == 2
#guard 5 ∈ citedParagraphs
#guard addressees.length == 1
#guard !bindsAllMemberStates addressees

end EuLaw.Agriculture.LessFavouredAreasUK1984Tests
