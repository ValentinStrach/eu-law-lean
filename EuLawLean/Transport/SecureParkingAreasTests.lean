import EuLawLean.Transport.SecureParkingAreas

/-!
# Tests: Regulation (EU) 2022/1012 on safe and secure parking areas

Concrete cases for certification (Art. 1), the security levels (Annex I), the audits
(Art. 2), the revision (Art. 3) and entry into force (Art. 4).
-/

namespace EuLaw.Transport.SecureParkingAreas

open EuLaw.Time

#guard certified true true == true
#guard certified false true == false
#guard validLevel 1 == true
#guard validLevel 4 == true
#guard validLevel 0 == false
#guard validLevel 5 == false
#guard securityLevels.length == 4
#guard auditKinds.length == 3
#guard certificateIssued false == false
#guard revisionDate.toDays == adopted.toDays + 1461
#guard inForce.toDays == (⟨2022, 7, 18⟩ : Date).toDays

end EuLaw.Transport.SecureParkingAreas
