import EuLawLean.Fisheries.BluefinTuna

/-!
# Tests for Regulation (EU) 2023/2053 (bluefin tuna multiannual management plan)

Realistic cases for `EuLaw.Fisheries.BluefinTuna`. Quotas, counts and dates are illustrative.
-/

namespace EuLaw.Fisheries.BluefinTuna.Tests

open EuLaw.Time EuLaw.Fisheries.BluefinTuna

-- Fixtures: purse seiners of several flags
def frenchSeiner : PurseSeineTrip := ⟨.other, .other, true, false, false⟩
def greekSeiner : PurseSeineTrip := ⟨.GR, .eastMed, true, true, false⟩
def greekNoRequest : PurseSeineTrip := { greekSeiner with requested := false }
def croatianFarming : PurseSeineTrip := ⟨.HR, .adriatic, true, true, false⟩
def croatianFresh : PurseSeineTrip := { croatianFarming with forFarming := false }
def cantabrianFarming : PurseSeineTrip := ⟨.ES, .cantabrian, true, false, false⟩
def canaryPilotSeiner : PurseSeineTrip := ⟨.ES, .fao34, true, true, true⟩

-- Art. 17(1) (as replaced by 2026/497): 19 May to 1 July
#guard purseSeineOpen frenchSeiner ⟨2026, 5, 18⟩ 0 == false
#guard purseSeineOpen frenchSeiner ⟨2026, 5, 19⟩ 0 == true
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 1⟩ 0 == true
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 2⟩ 0 == false
-- Art. 17(4): three days lost to weather, then a cap of 10 days
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 4⟩ 3 == true
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 5⟩ 3 == false
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 11⟩ 15 == true
#guard purseSeineOpen frenchSeiner ⟨2026, 7, 12⟩ 15 == false
-- Art. 17(2): Greece, on request, from 15 May
#guard purseSeineOpen greekSeiner ⟨2026, 5, 15⟩ 0 == true
#guard purseSeineOpen greekNoRequest ⟨2026, 5, 15⟩ 0 == false
-- Art. 17(3): Croatia, farming, until 15 July
#guard purseSeineOpen croatianFarming ⟨2026, 7, 15⟩ 0 == true
#guard purseSeineOpen croatianFarming ⟨2026, 7, 16⟩ 0 == false
#guard purseSeineOpen croatianFresh ⟨2026, 7, 15⟩ 0 == false
-- Art. 17(4a): Cantabrian Sea, farming, until 31 August, no weather extension
#guard purseSeineOpen cantabrianFarming ⟨2026, 8, 31⟩ 0 == true
#guard purseSeineOpen cantabrianFarming ⟨2026, 9, 1⟩ 5 == false
-- Art. 17(4b): Canary Islands pilot only in 2026
#guard purseSeineOpen canaryPilotSeiner ⟨2026, 3, 15⟩ 0 == true
#guard purseSeineOpen canaryPilotSeiner ⟨2027, 3, 15⟩ 0 == false
#guard basis canaryPilotSeiner 2027 == .para1
-- Art. 17(5): large-scale pelagic longliners, 1 January to 31 May
#guard longlineOpen false ⟨2026, 5, 31⟩ == some true
#guard longlineOpen false ⟨2026, 6, 1⟩ == some false
#guard longlineOpen true ⟨2026, 3, 1⟩ == none
-- Art. 17(6): a national season for handliners
#guard nationalOpen ⟨6, 1, 10, 15⟩ ⟨2026, 9, 1⟩ == true

-- Art. 19: minimum sizes
#guard undersized .general (.weight 29999) == true
#guard undersized .general (.weight 30000) == false
#guard undersized .general (.forkLength 1150) == false
#guard undersized .derogation (.weight 8000) == false
#guard undersized .derogation (.forkLength 749) == true
#guard undersized .franceBiscay (.weight 6399) == true
#guard undersized .franceBiscay (.forkLength 700) == false
#guard undersized .croatiaAdriatic (.forkLength 660) == false
-- Art. 20: 5 % tolerance for 8 to 30 kg fish, only for vessels fishing actively
#guard mayRetainGeneral true (.weight 12000) 5 100 == true
#guard mayRetainGeneral true (.weight 12000) 6 100 == false
#guard mayRetainGeneral false (.weight 12000) 1 100 == false
#guard mayRetainGeneral true (.weight 7900) 1 100 == false
#guard mayRetainGeneral false (.weight 31000) 0 1 == true
-- Annex I
#guard annexICapacityLawful true 50 55 == true
#guard annexICapacityLawful true 50 56 == false
#guard annexICapacityLawful false 50 51 == false
#guard sectorShareLawful (.medArtisanal true) 1000000 40000 == true
#guard sectorShareLawful (.medArtisanal false) 1000000 40000 == false
#guard sectorShareLawful .baitTroll 1000000 70000 == true
#guard sectorShareLawful .adriaticFarming 1000000 900001 == false
#guard franceBiscayLawful 1650 100000 == true
#guard franceBiscayLawful 1700 50000 == false
#guard croatiaLowShareLawful 70 1000 == true
#guard croatiaLowShareLawful 71 1000 == false

-- Art. 21: by-catch
#guard planLevelLawful 2000 == true
#guard planLevelLawful 2001 == false
#guard withinBycatch 2000 20 100 == true
#guard withinBycatch 2000 21 100 == false
#guard withinBycatch 1000 11 100 == false
#guard unitAllowed .number false == false
#guard chargedTo false == .unionBycatchQuota
#guard bycatchFate true true == .release
#guard bycatchFate true false == .recordOnly
#guard bycatchMarketable (bycatchFate false false) true true == true
#guard bycatchMarketable (bycatchFate false false) true false == false

-- Art. 24: recreational fisheries
def day1 : Date := ⟨2026, 8, 1⟩
def day2 : Date := ⟨2026, 8, 2⟩
#guard recreationalLogLawful [day1, day2] == true
#guard recreationalLogLawful [day1, day2, day1] == false
#guard recreationalDataDue 2026 == ⟨2027, 6, 30⟩
#guard countsAgainstQuota true == true

-- Arts. 6, 8, 10, 11, 13, 15 and 16
#guard individualQuotaRequired 3500 true == true
#guard individualQuotaRequired 2400 true == false
#guard carryOverLawful 1000000 200000 true == true
#guard carryOverLawful 1000000 200001 true == false
#guard carryOverLawful 1000000 1 false == false
-- 50 t overfished: factor 1, no aggravation below 100 t
#guard overfishingDeduction 50000 1000000 false false == 50000
-- 200 t over 1 000 t: factor 1.2, times 1.5 for the multiannual plan
#guard overfishingDeduction 200000 1000000 false false == 360000
#guard minimumQuotaKg true == 0
#guard minimumQuotaKg false == 5000
#guard purseSeineCapacityLawful 1000 1200 == true
#guard purseSeineCapacityLawful 1000 1201 == false
#guard purseSeineCapacityLawful 1000 800 == true
#guard purseSeineCapacityLawful 1000 799 == false
def conversionOk : Conversion := ⟨500, 560, 300, 230, true, true, true⟩
def conversionUp : Conversion := { conversionOk with otherNew := 250 }
#guard conversionLawful conversionOk == true
#guard conversionLawful conversionUp == false
#guard maxFarmInput 100 300 200 250 == 300
#guard plansDeadline 2026 == ⟨2026, 1, 31⟩
#guard plansDeadline 2027 == ⟨2027, 1, 16⟩
#guard carryOverDeclarationDue 2027 == ⟨2027, 5, 25⟩

-- Arts. 30 and 34
#guard jfoQuota [120000, 95000, 80000] == 295000
#guard jfoLawful true true false ⟨2026, 5, 1⟩ ⟨2026, 5, 11⟩ == true
#guard jfoLawful true true false ⟨2026, 5, 2⟩ ⟨2026, 5, 11⟩ == false
#guard jfoLawful true true true ⟨2026, 4, 1⟩ ⟨2026, 5, 11⟩ == false
#guard priorNotificationTimely 0 240 == true
#guard priorNotificationTimely 1 240 == false
-- landing ends at 10:00: hour not counted, 48 hours, first minute after is 11:00 two days later
#guard landingDeclarationDeadline 600 == (10 + 1 + 48) * 60

-- Art. 38: national observers
#guard nationalCoverageLawful .longliner 10 10 2 0 0 == true
#guard nationalCoverageLawful .longliner 10 10 1 0 0 == false
#guard nationalCoverageLawful .longliner 4 4 0 100 20 == true
#guard nationalCoverageLawful .longliner 4 4 0 100 19 == false
#guard nationalCoverageLawful .towing 3 6 5 0 0 == false
-- Art. 39: regional observers, small harvest derogation
#guard regionalObserverRequired .farmHarvest (smallHarvestDerogation true true true 1000 50000) == false
#guard regionalObserverRequired .farmHarvest (smallHarvestDerogation true true true 1001 50000) == true
#guard regionalObserverRequired .farmHarvest (smallHarvestDerogation true true false 500 1000) == true
#guard regionalObserverRequired .caging false == true
#guard regionalObserverRequired .other false == false

-- Arts. 40 and 41: transfers
def cleanTransfer : TransferCheck := ⟨true, true, true, true, true, true, true⟩
def noVms : TransferCheck := { cleanTransfer with towingVms := false }
def overQuota : TransferCheck := { cleanTransfer with sufficientQuota := false }
#guard transferDecision cleanTransfer == .aut
#guard transferDecision noVms == .neg
#guard releaseOrdered overQuota == true
#guard mayBeginTransfer (some (transferDecision cleanTransfer)) == true
#guard mayBeginTransfer none == false
#guard authorisationNumber "HRV" 2026 .aut 15 == "HRV2026AUT15"
#guard authorisationNumber "MLT" 2026 .neg 3 == "MLT2026NEG3"
#guard transferDecisionDeadline 0 == 49 * 60
#guard vmsRemedyDeadline 0 == 73 * 60

-- Arts. 45d, 46, 46a and 49: caging
-- request on Friday 26 June 2026: three working days end on Wednesday 1 July
#guard cagingReplyDeadline [] ⟨2026, 6, 26⟩ == (⟨2026, 7, 1⟩ : Date).toDays
-- 1 month from 1 July ends on Saturday 1 August, moved to Monday 3 August
#guard cagingAuthorisationDeadline [] ⟨2026, 7, 1⟩ == (⟨2026, 8, 3⟩ : Date).toDays
#guard mustReleaseUnauthorised [] ⟨2026, 7, 1⟩ ⟨2026, 8, 3⟩ false == false
#guard mustReleaseUnauthorised [] ⟨2026, 7, 1⟩ ⟨2026, 8, 4⟩ false == true
#guard mustReleaseUnauthorised [] ⟨2026, 7, 1⟩ ⟨2026, 8, 4⟩ true == false
#guard cagingRefusalGround true true false == true
#guard mayAuthoriseCaging true true true == false
#guard minDistanceTenthsNm ⟨2026, 12, 16⟩ == 10
#guard minDistanceTenthsNm ⟨2026, 12, 17⟩ == 1
#guard cagingDateLawful ⟨2026, 8, 21⟩ false false == true
#guard cagingDateLawful ⟨2026, 8, 22⟩ false false == false
#guard cagingDateLawful ⟨2026, 9, 7⟩ true false == true
#guard cagingDateLawful ⟨2026, 9, 8⟩ true false == false
-- after Regulation 2026/2534: no 7 September backstop
#guard cagingDateLawful ⟨2027, 9, 8⟩ true false == true
#guard cagingDateLawful ⟨2026, 10, 1⟩ false true == true
-- caging on Wednesday 1 July 2026: declaration by Wednesday 8 July
#guard cagingDeclarationDeadline [] ⟨2026, 7, 1⟩ == (⟨2026, 7, 8⟩ : Date).toDays

-- Arts. 50 and 51: investigations and releases
#guard flagInvestigation 100 111 == true
#guard flagInvestigation 100 110 == false
#guard flagInvestigation 100 89 == true
#guard flagInvestigation 100 90 == false
#guard farmInvestigation 100 100 10000 11001 == true
#guard farmInvestigation 100 105 10000 10500 == false
-- results communicated on Wednesday 1 July 2026: 10 working days end on 15 July, the
-- investigation period of 1 month on Monday 3 August
#guard releaseTrigger [] ⟨2026, 7, 1⟩ == (⟨2026, 7, 15⟩ : Date).toDays
#guard investigationDeadline [] ⟨2026, 7, 1⟩ == (⟨2026, 8, 3⟩ : Date).toDays
#guard decide (releaseTrigger [] ⟨2026, 7, 1⟩ < investigationDeadline [] ⟨2026, 7, 1⟩)
#guard excessReleaseRequired [] ⟨2026, 7, 1⟩ ⟨2026, 7, 15⟩ none false == false
#guard excessReleaseRequired [] ⟨2026, 7, 1⟩ ⟨2026, 7, 16⟩ none false == true
#guard excessReleaseRequired [] ⟨2026, 7, 1⟩ ⟨2026, 7, 20⟩ (some ⟨2026, 7, 14⟩) false == false
#guard excessReleaseRequired [] ⟨2026, 7, 1⟩ ⟨2026, 7, 20⟩ (some ⟨2026, 7, 14⟩) true == true
#guard excess 1100 1000 == 100
#guard excess 900 1000 == 0

-- Arts. 56a, 56b and 56e: harvesting and controls in farms
#guard processingNoticeTimely 0 2880 == true
#guard processingNoticeTimely 1 2880 == false
#guard harvestDeclarationDeadline 0 == 49 * 60
#guard intraFarmPresenceRequired ⟨2026, 12, 16⟩ == true
#guard intraFarmPresenceRequired ⟨2026, 12, 17⟩ == false
#guard intraFarmRelease ⟨2027, 1, 10⟩ 1000 1051 == 51
#guard intraFarmRelease ⟨2027, 1, 10⟩ 1000 1050 == 0
#guard intraFarmRelease ⟨2026, 12, 1⟩ 1000 1100 == 0
#guard minRandomControls 0 == 1
#guard minRandomControls 5 == 1
#guard minRandomControls 10 == 1
#guard minRandomControls 11 == 2
#guard minRandomControls 25 == 3
#guard randomControlNoticeLawful 2 == true
#guard randomControlNoticeLawful 3 == false
#guard randomControlRelease true 1000 1040 == 0
#guard randomControlRelease false 1000 1040 == 40
#guard randomControlRelease true 1000 1060 == 60
#guard randomControlRelease true 1000 950 == 0

end EuLaw.Fisheries.BluefinTuna.Tests
