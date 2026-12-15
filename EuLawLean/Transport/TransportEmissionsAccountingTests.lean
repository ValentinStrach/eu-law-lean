import EuLawLean.Transport.TransportEmissionsAccounting

/-! Tests for Regulation (EU) 2026/1030 on GHG accounting of transport services. -/

namespace EuLaw.Transport.TransportEmissionsAccounting

open EuLaw.Time

-- Art. 1: scope.
#guard covered true false == true
#guard covered false true == true
#guard covered false false == false

-- Arts. 3 and 4: methodology and data.
#guard commonMethodology "EN ISO" == true
#guard dataChoice true == "primary"
#guard dataChoice false == "secondary"

-- Arts. 5 to 8: databases and tool.
#guard coreDatabase != centralDatabase
#guard thirdPartyApproved true == true
#guard toolLimit == ⟨2030, 6, 2⟩
#guard publication == ⟨2026, 5, 12⟩
#guard applicationDate == ⟨2030, 12, 2⟩

-- Art. 10: disclosure.
#guard statement.startsWith "Greenhouse gas emissions" == true
#guard beforeService true == true
#guard optionalInfo "x" == true

-- Arts. 11 to 16: certification and verification.
#guard certifiedBy "body" == true
#guard verified "output" == true
#guard accreditedBy true == true
#guard otherActAccreditation "maritime" == true

-- Arts. 18 to 20.
#guard examinationArticle == 5
#guard voteCount 10 3 == 10
#guard reported true true == true

end EuLaw.Transport.TransportEmissionsAccounting
