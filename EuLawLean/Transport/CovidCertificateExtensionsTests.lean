import EuLawLean.Transport.CovidCertificateExtensions

/-!
# Tests: Regulation (EU) 2021/267 on the temporary transport certificate measures

Concrete cases for the extensions (Arts. 2 and 3), the deadlines and entry into force
(Art. 19).
-/

namespace EuLaw.Transport.CovidCertificateExtensions

open EuLaw.Time

#guard windowStart.toDays < windowEnd.toDays
#guard extensionSixMonths < extensionTenMonths
#guard sixMonthsOrJuly ⟨2021, 6, 30⟩ == (⟨2021, 12, 30⟩ : Date).toDays
#guard optOutDeadline.toDays < requestDeadline.toDays
#guard inForce.toDays == (⟨2021, 2, 23⟩ : Date).toDays

end EuLaw.Transport.CovidCertificateExtensions
