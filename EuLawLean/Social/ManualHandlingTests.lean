import EuLawLean.Social.ManualHandling

/-!
# Tests for Directive 90/269/EEC: manual handling of loads

Concrete cases: the handling operations, the avoidance-first rule, the Annex factor
counts, the delegation dates and the transposition deadline.
-/

namespace EuLaw.Social.ManualHandling

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 2 and 3: operations and the avoidance-first rule.
#guard handlingOperations.length == 6
#guard isHandling "pushing" == true
#guard isHandling "stacking" == false
#guard assessmentRequired false == true
#guard assessmentRequired true == false

-- Annexes I and II and Art. 6: the factor counts.
#guard annexIGroups.length == 4
#guard annexIIFactors.length == 3
#guard loadInformation.length == 2

-- Arts. 8a to 9: delegation dates and transposition.
#guard delegationEnd == ⟨2024, 7, 26⟩
#guard reportDeadline == ⟨2023, 10, 26⟩
#guard oppositionDeadline == ⟨2024, 4, 26⟩
#guard transposedBy ⟨1992, 12, 31⟩ == true
#guard transposedBy ⟨1993, 1, 1⟩ == false

end EuLaw.Social.ManualHandling
