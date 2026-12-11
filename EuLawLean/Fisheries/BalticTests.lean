import EuLawLean.Fisheries.Baltic

/-!
# Tests for Regulation (EU) 2016/1139 (Baltic multiannual plan)

Realistic cases for `EuLaw.Fisheries.Baltic`. The reference points and ranges below are
illustrative orders of magnitude, not figures from a particular ICES advice (the Regulation itself
no longer contains any since its Annexes were deleted by Regulation 2019/472).
-/

namespace EuLaw.Fisheries.Baltic.Tests

open EuLaw.Time EuLaw.Fisheries.Baltic

-- Art. 1(1): which stock a catch belongs to
#guard stockOf .cod .sd24 == some .westernCod
#guard stockOf .cod .sd25 == some .easternCod
#guard stockOf .herring .sd28_1 == some .rigaHerring
#guard stockOf .herring .sd28_2 == some .centralHerring
#guard stockOf .herring .sd31 == some .bothniaHerring
#guard stockOf .herring .sd22 == some .westernHerring
#guard stockOf .sprat .sd30 == some .sprat
#guard stockOf .plaice .sd24 == none

-- Art. 2(1): pelagic stocks
#guard Stock.pelagic .sprat
#guard Stock.pelagic .rigaHerring
#guard !Stock.pelagic .easternCod

-- Art. 1(2) and (3): by-catch flatfish and salmon
#guard role .flounder .sd26 true == .flatfishBycatch
#guard role .flounder .sd26 false == .outside
#guard role .salmon .sd30 false == .salmonLandingObligation
#guard role .cod .sd26 true == .stockConcerned .easternCod

-- Fixtures: a herring-like stock (F 0.21 to 0.30, point value 0.26; Blim 430 000 t, MSY Btrigger
-- 600 000 t)
def herringRanges : WesternWaters.FRanges := ⟨210, 260, 300⟩
def herringRefs : WesternWaters.RefPoints := ⟨430000, 600000⟩
def noGround : WesternWaters.Grounds := ⟨false, false, 100000, 90000⟩
def bigCut : WesternWaters.Grounds := ⟨false, false, 100000, 75000⟩
def atPoint : WesternWaters.Decision := ⟨260, 300, []⟩
def inUpper : WesternWaters.Decision := ⟨300, 400, []⟩
def tooRisky : WesternWaters.Decision := ⟨200, 500, []⟩
def closure : WesternWaters.Decision := ⟨50, 300, [.suspendTargetedFishery]⟩
def noMeasure : WesternWaters.Decision := ⟨50, 300, []⟩

-- Status (Arts. 4(5) and 5)
#guard WesternWaters.status herringRefs 700000 == .aboveTrigger
#guard WesternWaters.status herringRefs 500000 == .belowTrigger
#guard WesternWaters.status herringRefs 400000 == .belowBlim

-- Art. 4(3): the FMSY point value is lawful above MSY Btrigger
#guard lawful herringRanges herringRefs noGround 700000 atPoint
-- Art. 4(5): upper range only with a ground; (c) a cut of 25 % qualifies
#guard !lawful herringRanges herringRefs noGround 700000 inUpper
#guard lawful herringRanges herringRefs bigCut 700000 inUpper
-- Art. 4(6): 5 % probability of falling below Blim is too much
#guard !lawful herringRanges herringRefs noGround 700000 tooRisky
-- Art. 5(1): below MSY Btrigger the point value is no longer lawful (ceiling 0.216)
#guard WesternWaters.maxF herringRanges herringRefs noGround 500000 == 216
#guard !lawful herringRanges herringRefs bigCut 500000 atPoint
-- Art. 5(2): below Blim a further remedial measure is required
#guard lawful herringRanges herringRefs noGround 400000 closure
#guard !lawful herringRanges herringRefs noGround 400000 noMeasure

-- Art. 7: delegations; salmon only high survival
#guard landingDelegationCovers .salmon .highSurvival
#guard !landingDelegationCovers .salmon .deMinimis
#guard landingDelegationCovers .cod .deMinimis
#guard !landingObligationApplies .recreational ⟨true, false⟩
#guard landingObligationApplies .commercial ⟨true, false⟩

-- Art. 6 and 8
#guard flatfishDelegationAvailable .turbot true
#guard !flatfishDelegationAvailable .cod true
#guard !technicalDelegationAvailable true

-- Art. 8a: Danish cod trawlers withdrawn on 1 March 2021
#guard cessationSupportAllowed ⟨true, true, true⟩
#guard !cessationSupportAllowed ⟨true, true, false⟩
#guard reducedCeiling 12000 1500 == 10500
#guard referenceCapacity 10000 9800 9600 9400 9200 == 9600
#guard !reallocationAllowed ⟨2021, 3, 1⟩ ⟨2026, 2, 28⟩ 2
#guard reallocationAllowed ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ 0
#guard reallocationAllowed ⟨2021, 3, 1⟩ ⟨2024, 3, 1⟩ 3
#guard Stock.capacityStock .westernHerring
#guard !Stock.capacityStock .sprat

-- Art. 9(2): joint recommendations for 2027 due by 1 July 2026
#guard jointRecommendationsFor 2027 == ⟨2026, 7, 1⟩

-- Arts. 11 and 14: fixtures
def polishCodTrawler : Trip := ⟨2400, 3000, 0, true⟩
def finnishHerringTrawler : Trip := ⟨3200, 0, 40000, false⟩
def smallGillnetter : Trip := ⟨750, 200, 0, true⟩
def sprattBorderline : Trip := ⟨1500, 0, 2000, false⟩
def sprattBelow : Trip := ⟨1500, 0, 1999, false⟩

#guard priorNotificationRequired polishCodTrawler
#guard designatedPortRequired polishCodTrawler
#guard priorNotificationRequired finnishHerringTrawler
#guard designatedPortRequired finnishHerringTrawler
#guard !priorNotificationRequired smallGillnetter
#guard !designatedPortRequired smallGillnetter
#guard priorNotificationRequired sprattBorderline
#guard !priorNotificationRequired sprattBelow
#guard !designatedPortRequired sprattBorderline
-- Art. 11(2): one hour notice, or an earlier entry permitted
#guard notificationTimely 60 false
#guard !notificationTimely 45 false
#guard notificationTimely 45 true
-- Art. 12: logbook from 8 m when targeting cod
#guard logbookRequired polishCodTrawler
#guard !logbookRequired smallGillnetter
#guard !logbookRequired finnishHerringTrawler

-- Art. 13: 20 % per species, until 10 January 2028
#guard toleranceRegime false ⟨2026, 12, 11⟩ == .balticUnsorted
#guard Control.withinTolerance (toleranceRegime false ⟨2026, 12, 11⟩) ⟨10000, 10000⟩ ⟨1180, 1000⟩
#guard !Control.withinTolerance (toleranceRegime false ⟨2026, 12, 11⟩) ⟨10000, 10000⟩ ⟨1210, 1000⟩
#guard toleranceRegime true ⟨2026, 12, 11⟩ == .unsortedListedPort

-- Arts. 15 and 16
#guard evaluationDue 0 == ⟨2019, 7, 21⟩
#guard evaluationDue 2 == ⟨2029, 7, 21⟩
#guard delegationEnd 2 == ⟨2031, 7, 20⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

-- Art. 18 (spent Art. 16a of Regulation 2187/2005)
#guard !art16aLawful ⟨2018, 6, 1⟩ true .other 0 false
#guard art16aLawful ⟨2018, 6, 1⟩ true .gillnet 157 false
#guard !art16aLawful ⟨2018, 6, 1⟩ true .gillnet 156 false
#guard !art16aLawful ⟨2018, 6, 1⟩ true .driftingLines 0 true
#guard art16aLawful ⟨2018, 11, 1⟩ true .other 0 true

end EuLaw.Fisheries.Baltic.Tests
