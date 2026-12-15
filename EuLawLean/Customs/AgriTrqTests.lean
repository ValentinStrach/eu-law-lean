import EuLawLean.Customs.AgriTrq

/-!
# Tests for Regulation (EU) 2021/2283: autonomous tariff quotas for agricultural and
industrial products

Concrete cases: the Art. 1 suspension conditions, the Annex quota figures, the quota
periods and the dates of Art. 5.
-/

namespace EuLaw.Customs.AgriTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: suspension.
#guard suspensionApplies ⟨true, false, false⟩ == true
#guard suspensionApplies ⟨false, false, false⟩ == false
#guard suspensionApplies ⟨true, true, false⟩ == false
#guard suspensionApplies ⟨true, false, true⟩ == false
#guard exclusionOrderNos.contains "09.2600" == true
#guard exclusionOrderNos.contains "09.2835" == true

-- Annex: rows, volumes, duties.
#guard quotaOf "09.2010" == some (155000, .kilograms, 0)
#guard quotaOf "09.2032" == some (521, .tonnes, 0)
#guard quotaOf "09.2516" == some (75, .tonnes, 0)
#guard quotaOf "09.2585" == some (60000, .tonnes, 200)
#guard quotaOf "09.2922" == some (10000, .tonnes, 0)
#guard quotaOf "09.2742" == none
#guard totalVolume .tonnes == 2718852
#guard totalVolume .kilograms == 12706400
#guard totalVolume .pieces == 32368900
#guard totalVolume .squareMeters == 3483000
#guard withinVolume "09.2585" 60000 == true
#guard withinVolume "09.2585" 60001 == false
#guard withinVolume "09.2010" 155000 == true

-- Annex: periods.
#guard quotaPeriod "09.2518" 2027 == some (⟨2027, 7, 1⟩, ⟨2027, 12, 31⟩)
#guard quotaPeriod "09.2029" 2027 == some (⟨2027, 1, 1⟩, ⟨2027, 12, 31⟩)
#guard quotaPeriod "09.9999" 2027 == none
#guard halfYearOrders.contains "09.2519" == true
#guard halfYearOrders.contains "09.2010" == false

-- Art. 5: entry into force the day after publication.
#guard entryDate == ⟨2021, 12, 23⟩

end EuLaw.Customs.AgriTrq
