import EuLawLean.Customs.CodifiedTrq

/-!
# Tests for Regulation (EU) 2015/754: tariff quotas for beef, pigmeat, poultrymeat, wheat
and brans

Concrete cases: the quota volumes and duties of Arts. 1 to 6, the delegation dates of
Art. 9, the written-procedure termination of Art. 10(3) and the dates of Art. 12.
-/

namespace EuLaw.Customs.CodifiedTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 to 6: volumes and rates.
#guard quotaVolume .beef == 20000
#guard quotaVolume .pigmeat == 7000
#guard quotaVolume .poultrymeat == 15500
#guard quotaVolume .turkey == 2500
#guard quotaVolume .wheat == 300000
#guard quotaVolume .brans == 475000
#guard (quotaGroups.map quotaVolume).sum == 820000
#guard adValoremBp .beef == 2000
#guard adValoremBp .wheat == 0
#guard bransDutyCents true == 3060
#guard bransDutyCents false == 6225
#guard bransLowRate "23024010" == true
#guard bransLowRate "23023090" == false
#guard (cnCodes .wheat).contains "10019900" == true
#guard (cnCodes .beef).contains "02061095" == true
#guard (quotaGroups.flatMap cnCodes).length == 19

-- Art. 9: the delegation dates.
#guard delegationPeriodEnd == ⟨2019, 4, 9⟩
#guard reportDeadline == ⟨2018, 7, 9⟩
#guard oppositionDeadline == ⟨2019, 1, 9⟩
#guard tacitExtension false == true
#guard tacitExtension true == false

-- Art. 10(3): the written procedure.
#guard atLeastQuarter 40 10 == true
#guard atLeastQuarter 40 9 == false
#guard terminateWritten true false == true
#guard terminateWritten false true == true
#guard terminateWritten false false == false

-- Art. 12: entry into force on 8 June 2015, twenty days after publication.
#guard entryDate == ⟨2015, 6, 8⟩

end EuLaw.Customs.CodifiedTrq
