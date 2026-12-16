import EuLawLean.ExternalRelations.IPA3

/-!
# Tests: Regulation (EU) 2021/1529 on IPA III

Concrete cases for the objectives (Art. 3), the budget (Art. 4), the committee (Art. 17),
the transition (Art. 19) and entry into force (Art. 20).
-/

namespace EuLaw.ExternalRelations.IPA3

open EuLaw.Time

#guard specificObjectiveCount == 6
#guard thematicPriorityCount == 20
#guard crossBorderPriorityCount == 10
#guard mayContribute 2 == true
#guard mayContribute 1 == false
#guard envelope == 14162000000
#guard writtenTerminated false true == true
#guard committeeCompetent true == false
#guard beyond2027 false == true
#guard appliesFrom.toDays + 180 < (entryOn published).toDays

end EuLaw.ExternalRelations.IPA3
