import EuLawLean.Company.SeSceMeetings

/-!
# Tests: Regulation (EU) 2020/699 on SE and SCE general meetings

Concrete cases for the meeting deadline (Arts. 1 and 2) and entry into force (Art. 3).
-/

namespace EuLaw.Company.SeSceMeetings

open EuLaw.Time

#guard seDeadline ⟨2019, 12, 31⟩ == sceDeadline ⟨2019, 12, 31⟩
#guard deadline ⟨2019, 12, 31⟩ == cap.toDays
#guard deadline ⟨2020, 6, 30⟩ == cap.toDays
#guard inForce.toDays < cap.toDays

end EuLaw.Company.SeSceMeetings
