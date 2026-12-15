import EuLawLean.Customs.CanaryTrq

/-!
# Tests for Regulation (EU) 2020/1785: autonomous tariff quotas for fishery products into
the Canary Islands

Concrete cases: the Art. 1(2) conditions, the report deadline of Art. 3, the withdrawal
limit and the guarantee fate of Art. 4, the Annex Orders and the dates of Art. 7.
-/

namespace EuLaw.Customs.CanaryTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the application period and the conditions.
#guard inApplicationPeriod ⟨2021, 1, 1⟩ == true
#guard inApplicationPeriod ⟨2027, 12, 31⟩ == true
#guard inApplicationPeriod ⟨2020, 6, 1⟩ == false
#guard inApplicationPeriod ⟨2028, 12, 31⟩ == false
#guard suspendedInFull ⟨true, true, true⟩ == true
#guard suspendedInFull ⟨false, true, true⟩ == false
#guard suspendedInFull ⟨true, false, true⟩ == false
#guard suspendedInFull ⟨true, true, false⟩ == false

-- Art. 3: the Spanish report.
#guard reportedBy ⟨2026, 6, 30⟩ == true
#guard reportedBy ⟨2026, 7, 1⟩ == false

-- Art. 4: the withdrawal limit and the guarantee fate.
#guard withdrawalOk 0 == true
#guard withdrawalOk 12 == true
#guard withdrawalOk 13 == false
#guard guaranteeFate true true == .collected
#guard guaranteeFate false true == .unmaintained
#guard guaranteeFate true false == .released
#guard guaranteeFate false false == .released

-- Annex: the Orders.
#guard quotaOf "09.2997" == some (15000, 0, ["0303", "0304"])
#guard quotaOf "09.2651" == some (15000, 0, ["0306", "0307"])
#guard quotaOf "09.2998" == none
#guard (quotas.map (·.2.1)).sum == 30000

-- Art. 7: entry into force on the third day after publication of 1 December 2020.
#guard entryDate == ⟨2020, 12, 4⟩

end EuLaw.Customs.CanaryTrq
