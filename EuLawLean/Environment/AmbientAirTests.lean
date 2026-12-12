import EuLawLean.Environment.AmbientAir

/-! # Directive (EU) 2024/2881, Arts. 7, 8, 13 to 15 and 30 to 32 -/

namespace EuLaw.Environment.AmbientAir

#guard entryIntoForce == ⟨2024, 12, 10⟩
#guard handover == ⟨2026, 12, 12⟩
#guard appliesFromHandover 4 35 && !appliesFromHandover 4 34
#guard appliesFromHandover 17 3 && !appliesFromHandover 17 4
#guard appliesFromHandover 13 4 && !appliesFromHandover 13 3
#guard scheduled ⟨2026, 12, 10⟩ .pm25 .year == none
#guard scheduled ⟨2026, 12, 11⟩ .pm25 .year == some ⟨.limit, ug 25, 0⟩
#guard scheduled ⟨2029, 12, 31⟩ .bap .year == some ⟨.target, 1000, 0⟩
#guard scheduled ⟨2030, 1, 1⟩ .bap .year == some ⟨.limit, 1000, 0⟩
#guard standard false .arsenic .year == some ⟨.target, ng 6, 0⟩
#guard standard true .cadmium .year == some ⟨.limit, ng 5, 0⟩
#guard standard true .nickel .year == some ⟨.limit, ng 20, 0⟩
#guard standard true .pm25 .year == some ⟨.limit, ug 10, 0⟩
#guard standard false .pm25 .day == none
#guard standard true .pm25 .day == some ⟨.limit, ug 25, 18⟩
#guard standard true .pm10 .year == some ⟨.limit, ug 20, 0⟩
#guard standard false .pm10 .day == some ⟨.limit, ug 50, 35⟩
#guard standard true .no2 .day == some ⟨.limit, ug 50, 18⟩
#guard standard false .no2 .hour == some ⟨.limit, ug 200, 18⟩
#guard standard true .so2 .hour == some ⟨.limit, ug 350, 3⟩
#guard standard false .so2 .hour == some ⟨.limit, ug 350, 24⟩
#guard standard true .benzene .year == some ⟨.limit, 3400000, 0⟩
#guard standard true .co .day == some ⟨.limit, 4000000000, 18⟩
#guard standard true .lead .year == some ⟨.limit, 500000, 0⟩

-- The first and last windows both count. One extra picogram in the total matters.
#guard dailyMax (List.replicate 30 (mg 10)) == none
#guard dailyMax (List.replicate 31 (mg 10)) == some ⟨mg 80, 8⟩
#guard dailyMax (mg 11 :: List.replicate 30 (mg 10)) == some ⟨mg 81, 8⟩
#guard dailyMax (List.replicate 30 (mg 10) ++ [mg 10 + 1]) == some ⟨mg 80 + 1, 8⟩
#guard !(Mean.above ⟨mg 80, 8⟩ (mg 10))
#guard Mean.above ⟨mg 80 + 1, 8⟩ (mg 10)

private def pmDay : Standard := ⟨.limit, ug 45, 18⟩
private def days (n v : Nat) : Series :=
  ⟨List.replicate n ⟨v, 1⟩ ++ List.replicate (365 - n) ⟨ug 30, 1⟩, true⟩

#guard standard true .pm10 .day == some pmDay
#guard stationExceeds pmDay .day (days 19 (ug 45)) == some false
#guard stationExceeds pmDay .day (days 18 (ug 46)) == some false
#guard stationExceeds pmDay .day (days 19 (ug 46)) == some true
-- A lower daily SO2 threshold can coexist with more permitted exceedances.
#guard (standard false .so2 .day).bind (stationExceeds · .day (days 4 (ug 126))) == some true
#guard (standard true .so2 .day).bind (stationExceeds · .day (days 4 (ug 126))) == some false
#guard stationNetworkExceeds pmDay .day [] true == none
#guard stationNetworkExceeds pmDay .day [days 18 (ug 46)] false == none
#guard stationNetworkExceeds pmDay .day [days 18 (ug 46), ⟨[], false⟩] true == none
#guard stationNetworkExceeds pmDay .day [days 19 (ug 46), ⟨[], false⟩] false == some true
#guard stationNetworkExceeds pmDay .day [days 18 (ug 46), days 1 (ug 47)] true == some false
#guard stationExceeds ⟨.limit, ng 500, 0⟩ .year ⟨[⟨1, 0⟩], true⟩ == none
#guard stationExceeds ⟨.limit, ng 500, 0⟩ .year ⟨[⟨1, 1⟩, ⟨1, 1⟩], true⟩ == none
#guard criticalLevelsMet (ug 20) (ug 20) (ug 30)
#guard !criticalLevelsMet (ug 20) (ug 20 + 1) (ug 30)

#guard aboveInYear (.health .cadmium) ⟨[⟨2501, 1⟩], true⟩ == some true
#guard aboveInYear (.health .bap) ⟨[⟨300, 1⟩], true⟩ == some false
#guard aboveInYear .winterSO2 ⟨[⟨ug 8, 1⟩], true⟩ == some false
#guard aboveInYear .annualNOx ⟨[⟨ng 19501, 1⟩], true⟩ == some true
#guard aboveInYear (.health .co) (days 3 (mg 5)) == some false
#guard aboveInYear .ozone (days 4 (ug 101)) == some true
#guard fixedMeasurementTrigger [some true, some true, some true, none, some false] == some true
#guard fixedMeasurementTrigger [some true, some true, none, none, some false] == none
#guard fixedMeasurementTrigger ([true, false, true, true, false].map some) == some true
#guard fixedMeasurementTrigger ([true, false, true, false, false].map some) == some false
#guard reviewDue 5 false && reviewDue 2 true && !reviewDue 4 false

#guard triggers .so2 200000000 99999999 0 (List.replicate 3 (ug 351)) == none
#guard triggers .so2 200000000 100000000 0 (List.replicate 3 (ug 350)) == some ⟨true, false, false⟩
#guard triggers .no2 50000000 50000000 0 [ug 201, ug 200, ug 201] == some ⟨true, false, false⟩
#guard triggers .no2 50000000 50000000 0 (List.replicate 3 (ug 201)) == some ⟨true, true, true⟩
#guard triggers .pm10 50000000 50000000 4 [ug 91] == none
#guard triggers .pm10 50000000 50000000 1 [ug 91] == some ⟨true, true, true⟩
#guard triggers .pm25 50000000 50000000 2 [ug 51, ug 50] == some ⟨true, false, false⟩
#guard triggers .ozone 0 0 0 [ug 180] == some ⟨false, false, false⟩
#guard triggers .ozone 0 0 0 [ug 241] == some ⟨true, true, false⟩
#guard alertRun .ozone 0 true == some 3

#guard triggers .ozone 0 0 0 [ug 241, ug 242, ug 250] == some ⟨true, true, true⟩
#guard triggers .ozone 0 0 0 [ug 241, ug 240, ug 250] == some ⟨true, true, false⟩
#guard shortTermPlan .ozone true true false == .mayRefrain
#guard shortTermPlan .pm25 true true true == .mayLimitToProtectionAndInformation
#guard shortTermPlan .so2 true true true == .required
#guard shortTermPlan .no2 false false false == .noRisk
#guard modelResponse true false false == .reportingOptional
#guard modelResponse false false false == .useModel
#guard modelResponse false true false == .useModelAndRequireMeasurement
#guard modelResponse false true true == .verifyWithAdditional
#guard additionalByYear 2028 true == 2030 && additionalByYear 2028 false == 2029

end EuLaw.Environment.AmbientAir
