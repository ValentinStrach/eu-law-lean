import EuLawLean.Nuclear.TcaRights

/-!
# Tests: Regulation (Euratom) 2023/1479 on the TCA rights

Concrete cases for the measures (Art. 1), the exercise of the rights (Art. 2), the committee
(Art. 3) and the dates (Arts. 4 and 5).
-/

namespace EuLaw.Nuclear.TcaRights

open EuLaw.Time

#guard measureKinds.length == 2
#guard programmesAffected 0 == false
#guard measureValid true false == false
#guard measureChanges.length == 3
#guard requestHandled false false == false
#guard urgencyWithExamination false == false
#guard inForce.toDays == (⟨2023, 8, 8⟩ : Date).toDays
#guard inForce.toDays < reviewDeadline.toDays

end EuLaw.Nuclear.TcaRights
