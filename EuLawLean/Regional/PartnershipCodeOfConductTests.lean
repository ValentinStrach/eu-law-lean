import EuLawLean.Regional.PartnershipCodeOfConduct

/-! Tests for Delegated Regulation (EU) No 240/2014 on the partnership code of conduct. -/

namespace EuLaw.Regional.PartnershipCodeOfConduct

open EuLaw.Time

-- Arts. 2 to 9: partners and preparation.
#guard representative true == true
#guard identified "PA" "city" == true
#guard consulted true == true
#guard involvedInPreparation true == true
#guard agreementInforms true == true
#guard involvedInProgrammes true == true
#guard programmeInforms true == true

-- Arts. 10 to 13: monitoring committee and conflicts of interest.
#guard committeeMembers.length == 4
#guard committeeMembers.contains .partners == true
#guard rulesInclude "conflicts" == true
#guard conflictFree true == false
#guard conflictFree false == true
#guard avoided true == true

-- Arts. 14 to 19: reports, evaluation, capacity and entry into force.
#guard inProgressReport true == true
#guard inMonitoring true == true
#guard inEvaluation false true == true
#guard capacityExamined false == true
#guard communityOfPractice == "European Community of Practice"

end EuLaw.Regional.PartnershipCodeOfConduct
