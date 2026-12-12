import EuLawLean.Environment.MaritimeSpatialPlanning

/-! Tests for Directive 2014/89/EU (maritime spatial planning), original text 32014L0089 (no
amending act recorded). -/

namespace EuLaw.Environment.MaritimeSpatialPlanning

open EuLaw.Time

-- Art. 16: published 28 August 2014, in force 17 September 2014.
#guard entryIntoForce == ⟨2014, 9, 17⟩
-- Art. 15: the fixed deadlines.
#guard transpositionDeadline == ⟨2016, 9, 18⟩
#guard authorityDesignationDeadline == ⟨2016, 9, 18⟩
#guard planDeadline == ⟨2021, 3, 31⟩
#guard planDeadline.weekday == .wednesday
-- Art. 14(2): reports in 2022, 2026, 2030.
#guard commissionReport 0 == ⟨2022, 3, 31⟩
#guard commissionReport 1 == ⟨2026, 3, 31⟩
#guard commissionReport 2 == ⟨2030, 3, 31⟩

-- Art. 3(4): territorial sea beyond the coastal waters.
def territorialSea : MarineStrategy.Waters := ⟨true, true, false, false, false⟩
-- Waters adjacent to an overseas country or territory, not coastal waters.
def overseas : MarineStrategy.Waters := ⟨true, true, true, false, false⟩
-- WFD coastal waters (one nautical mile) whose aspect is covered by Directive 2000/60/EC.
def harbourWaters : MarineStrategy.Waters := ⟨false, true, false, true, true⟩
#guard marineWaters territorialSea
#guard !marineWaters overseas
#guard marineWaters harbourWaters
#guard !harbourWaters.marine

-- Art. 2(1): a harbour under town and country planning, communicated in the plan: excluded.
def harbourCommunicated : Area := ⟨harbourWaters, true, true⟩
def harbourSilent : Area := ⟨harbourWaters, true, false⟩
def offshoreZoned : Area := ⟨territorialSea, true, true⟩
#guard !applies harbourCommunicated false
-- Not communicated in the plan: the Directive still applies.
#guard applies harbourSilent false
-- Beyond coastal waters, town and country planning does not exclude the area.
#guard applies offshoreZoned false
-- Art. 2(2): a naval exercise area used solely for defence.
#guard !applies offshoreZoned true

-- Art. 15(4): a landlocked Member State (e.g. Austria) has no obligation.
#guard !mustTransposeAndImplement true
#guard mustTransposeAndImplement false

-- Art. 5(2).
#guard objectivesOk [.energyAtSea, .maritimeTransport, .fisheriesAquaculture, .environment]
#guard objectivesOk [.sustainableTourism, .environment, .energyAtSea, .maritimeTransport, .fisheriesAquaculture]
#guard !objectivesOk [.energyAtSea, .maritimeTransport, .fisheriesAquaculture]

-- Art. 6(2).
def noData : Process := { fullProcess with bestData := false }
#guard meetsMinimum fullProcess
#guard !meetsMinimum noData

-- Art. 7(1): integrated coastal management with its outcome reflected in the plan.
#guard landSeaOk false true true
#guard landSeaOk true false false
#guard !landSeaOk false false false

-- Art. 6(3): plan of 31 March 2021, review by 31 March 2031.
#guard reviewDeadline ⟨2021, 3, 31⟩ == ⟨2031, 3, 31⟩
-- A plan of 29 February 2024 must be reviewed by 28 February 2034.
#guard reviewDeadline ⟨2024, 2, 29⟩ == ⟨2034, 2, 28⟩
#guard reviewInterval 72 == 72
#guard reviewInterval 180 == 120
#guard reviewsCompliant [⟨2021, 3, 31⟩, ⟨2027, 6, 1⟩, ⟨2037, 5, 31⟩]
#guard !reviewsCompliant [⟨2021, 3, 31⟩, ⟨2031, 4, 1⟩]
#guard reviewsCompliant [⟨2021, 3, 31⟩, ⟨2031, 3, 31⟩]

-- Art. 8.
#guard meetsArt8 ⟨true, true, [.fishing, .cablesAndPipelines]⟩
#guard !meetsArt8 ⟨false, true, allUses⟩

-- Art. 9.
#guard participationOk ⟨true, true, true, true⟩
#guard !participationOk ⟨true, true, true, false⟩

-- Art. 10 and 11.
#guard dataOk true true [.physicalData]
#guard !dataOk false true [.activityData]
#guard cooperationOk true [.regionalStructure, .otherMethod]
#guard !cooperationOk true []
#guard cooperationOk false []

-- Art. 3(3) and Annex, point (5): Baltic and North-East Atlantic regions.
#guard sharesRegion [.baltic, .northEastAtlantic] [.baltic]
#guard !sharesRegion [.mediterranean] [.baltic, .northEastAtlantic]
#guard (requiredItems false (sharesRegion [.blackSea] [.blackSea])).length == 4
-- Art. 13 and the Annex.
#guard (requiredItems false false).length == 3
#guard (requiredItems true true).length == 5
#guard listComplete false true [.nameAndAddress, .legalStatus, .responsibilities, .regionalCoordination]
#guard !listComplete true true [.nameAndAddress, .legalStatus, .responsibilities, .regionalCoordination]
#guard designationTimely ⟨2016, 9, 18⟩
#guard !designationTimely ⟨2016, 9, 19⟩
-- Art. 13(3): a change effective 15 January 2025 is notified by 15 July 2025 (a Tuesday).
#guard changeNotificationDeadline [] ⟨2025, 1, 15⟩ == ⟨2025, 7, 15⟩
-- Art. 14(1): a plan published 30 November 2024: copies by 28 February 2025 (Friday), no
-- 30 February.
#guard copiesDeadline [] ⟨2024, 11, 30⟩ == ⟨2025, 2, 28⟩
-- Copies due on a Sunday roll to Monday: published 13 June 2026, due 14 September 2026.
#guard (⟨2026, 9, 13⟩ : Date).weekday == .sunday
#guard copiesDeadline [] ⟨2026, 6, 13⟩ == ⟨2026, 9, 14⟩

-- Art. 15: implementation records.
def onTime : Implementation := ⟨false, some ⟨2016, 9, 1⟩, some ⟨2016, 6, 1⟩, some ⟨2021, 3, 30⟩⟩
def latePlanState : Implementation := ⟨false, some ⟨2016, 9, 1⟩, some ⟨2016, 6, 1⟩, some ⟨2022, 5, 1⟩⟩
def noPlanState : Implementation := ⟨false, some ⟨2017, 1, 10⟩, some ⟨2016, 9, 18⟩, none⟩
def landlockedState : Implementation := ⟨true, none, none, none⟩
#guard breaches onTime ⟨2026, 12, 11⟩ == []
#guard breaches latePlanState ⟨2026, 12, 11⟩ == [.latePlan]
#guard breaches latePlanState ⟨2021, 3, 31⟩ == []
#guard breaches latePlanState ⟨2021, 4, 1⟩ == [.latePlan]
#guard breaches noPlanState ⟨2021, 6, 1⟩ == [.lateTransposition, .latePlan]
#guard breaches noPlanState ⟨2016, 9, 19⟩ == [.lateTransposition]
#guard breaches landlockedState ⟨2026, 12, 11⟩ == []

end EuLaw.Environment.MaritimeSpatialPlanning
