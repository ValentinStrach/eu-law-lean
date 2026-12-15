import EuLawLean.Customs.FisheryTrq

/-!
# Tests for Regulation (EU) 2023/2720: autonomous tariff quotas for fishery products

Concrete cases: the Art. 4 conditions with the notwithstanding rule, the Annex quota
figures, the quota period and the dates of Art. 6.
-/

namespace EuLaw.Customs.FisheryTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: availability.
#guard quotaAvailable ⟨true, false, false, false, false⟩ == true
#guard quotaAvailable ⟨true, false, true, true, false⟩ == true
#guard quotaAvailable ⟨false, false, false, false, false⟩ == false
#guard quotaAvailable ⟨true, true, true, true, false⟩ == false
#guard quotaAvailable ⟨true, false, false, false, true⟩ == false
#guard quotaAvailable ⟨true, false, true, false, false⟩ == false
#guard minimalOperations.contains "glazing" == true
#guard minimalOperations.contains "filleting" == false
#guard permittedProcessing.contains "pasteurisation" == true
#guard permittedProcessing.contains "glazing" == false

-- Annex: the Order numbers and their volumes and duties.
#guard quotaOf "09.2503" == some (7500, 0)
#guard quotaOf "09.2504" == some (10000, 500)
#guard quotaOf "09.2505" == some (5000, 750)
#guard quotaOf "09.2508" == some (75000, 0)
#guard quotaOf "09.2515" == some (10000, 0)
#guard quotaOf "09.2757" == none
#guard (quotas.map (·.2.1)).sum == 903600

-- Annex: the quota period.
#guard inQuotaPeriod ⟨2024, 1, 1⟩ == true
#guard inQuotaPeriod ⟨2027, 12, 31⟩ == true
#guard inQuotaPeriod ⟨2023, 12, 26⟩ == false
#guard inQuotaPeriod ⟨2028, 6, 30⟩ == false

-- Art. 6: entry into force twenty days after publication of 6 December 2023.
#guard entryDate == ⟨2023, 12, 26⟩
#guard entryDate.toDays < quotaPeriodStart.toDays

end EuLaw.Customs.FisheryTrq
