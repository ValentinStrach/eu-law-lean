import EuLawLean.Social.SafetySigns

/-!
# Tests for Directive 92/58/EEC: safety and health signs at work

Concrete cases: the sign categories, the deadlines of Arts. 5 and 11, the Annex list and
the delegation dates.
-/

namespace EuLaw.Social.SafetySigns

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 2: the ninth directive and the sign categories.
#guard individualDirectiveNumber == 9
#guard signboardCategories.length == 5
#guard occasionalForms.length == 3

-- Art. 3: the residual-hazard rule.
#guard signRequired true == true
#guard signRequired false == false

-- Arts. 5 and 11: the deadlines.
#guard transpositionDeadline == ⟨1994, 6, 24⟩
#guard existingSignsDeadline == ⟨1995, 12, 24⟩
#guard compliantBy ⟨1995, 12, 24⟩ == true
#guard compliantBy ⟨1995, 12, 25⟩ == false

-- Annexes and delegation.
#guard annexes.length == 9
#guard delegationEnd == ⟨2024, 7, 26⟩
#guard reportDeadline == ⟨2023, 10, 26⟩
#guard oppositionDeadline == ⟨2024, 4, 26⟩

end EuLaw.Social.SafetySigns
