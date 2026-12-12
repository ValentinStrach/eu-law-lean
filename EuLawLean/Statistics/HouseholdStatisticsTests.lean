import EuLawLean.Statistics.HouseholdStatistics

/-!
# Checks for Regulation (EU) 2019/1700

The dates below use empty public holiday lists unless a date is supplied.
The conditional cases describe assumed survey facts, not actual national filings.
-/

namespace EuLaw.Statistics.HouseholdStatistics.Tests

open EuLaw.Time

/-! ## Scope, Art. 1 to Art. 5 and Art. 20 to Art. 25 -/

#guard inScope true true false
#guard !inScope true true true
#guard entryIntoForce == ⟨2019, 11, 3⟩
#guard !governed .labour ⟨2020, 12, 31⟩ true
#guard governed .education ⟨2021, 1, 1⟩ false
#guard !governed .consumption ⟨2024, 12, 31⟩ true
#guard governed .consumption ⟨2025, 1, 1⟩ false
#guard !governed .timeUse ⟨2025, 1, 1⟩ false
#guard governed .timeUse ⟨2025, 1, 1⟩ true
#guard (topics .education).contains .participation
#guard !(topics .education).contains .informationSociety
#guard (topics .ict).contains .incomeConsumptionWealth

-- The adult survey changes regime. The UOE collection does not.
#guard Education.domainNumber ⟨2020, 12, 31⟩ .adultLearning == 2
#guard Education.domainNumber ⟨2021, 1, 1⟩ .adultLearning == 0
#guard iessDomain .adultLearning == some .education
#guard iessDomain .educationSystems == none
#guard iessDomain .enterpriseICT == none
#guard iessDomain .householdICT == some .ict
#guard iessDomain .otherHealthSurvey == none
#guard iessDomain .householdHealth == some .health
#guard oldTransmissionSurvives .income1177 ⟨2020, 12, 30⟩
#guard !oldTransmissionSurvives .income1177 ⟨2020, 12, 31⟩
#guard oldTransmissionSurvives .health1338 ⟨2020, 12, 31⟩
#guard !oldTransmissionSurvives .health1338 ⟨2021, 1, 1⟩
#guard measureSaved .education452 ⟨2020, 12, 31⟩ false false false
#guard !measureSaved .education452 ⟨2020, 12, 31⟩ false true false
#guard !measureSaved .ict808 ⟨2021, 1, 1⟩ false false false
#guard referenceRedirected .labour577 ⟨2020, 12, 31⟩
#guard !referenceRedirected .education452 ⟨2021, 1, 1⟩

-- Twelve months of residence or, for new arrivals, intended stay.
#guard inPopulation (.established 12 false 0) true
#guard !inPopulation (.established 11 true 11) true
#guard inPopulation (.established 1 true 12) true
#guard !inPopulation (.established 1 false 12) true
#guard admissibleUnit (.privateMember (.undetermined true))
#guard !inPopulation (.undetermined true) false
#guard admissibleUnit (.extension true true)
#guard !admissibleUnit (.extension true false)

-- Cross-survey population and age boundaries.
#guard breakdownsOK true false false false true
#guard !breakdownsOK false false false true true
#guard !conscriptIncluded .labour 6 true true
#guard conscriptIncluded .health 11 false false
#guard !conscriptIncluded .health 12 true false
#guard conscriptIncluded .health 12 true true
#guard !sameHousehold false true true
#guard sameHousehold true true true
#guard personAgeBand .livingConditions 3
#guard !personAgeBand .health 14
#guard personAgeBand .health 15
#guard personAgeBand .consumption 90
#guard !ictHousehold2026 [15, 75]
#guard ictHousehold2026 [15, 74, 75]
#guard aesHouseholdOK [18, 69] true false
#guard !aesHouseholdOK [17, 69] true false
#guard !aesHouseholdOK [18, 70] true false
#guard !aesHouseholdOK [18, 40, 69] true false
#guard aesHouseholdOK [18, 40, 69] true true
#guard labourInformation 5 false .technicalOrHousehold
#guard labourInformation 89 false .otherQuarterlyAnnualBiennial
#guard !labourInformation 90 false .otherQuarterlyAnnualBiennial
#guard !labourInformation 49 true .pensions
#guard labourInformation 50 false .pensions
#guard !labourInformation 65 false .workOrganisation
#guard labourInformation 65 true .workOrganisation
#guard residualHealthInterviewOK 10 200
#guard !residualHealthInterviewOK 10 201

/-! ## Sources, frames, overlaps and precision (Art. 9, Art. 12, Annexes II-III) -/

#guard sourcesOK true false true false false false false true
#guard !sourcesOK true true true true true true false true
#guard !linkageRequired true true false true
#guard !samplingOK .health true (.national true true true true true true false)
#guard samplingOK .health false (.alternative true true true)
#guard !samplingOK .health true (.alternative true true true)
#guard !samplingOK .health false (.otherScheme true true)
#guard !samplingOK .timeUse false (.otherScheme true false)
#guard samplingOK .consumption false (.otherScheme true true)

private def design : LabourDesign := ⟨true, true, true, 200, 1000, 500, 1000, true, false⟩

#guard labourSampleOK design
#guard !labourSampleOK { design with sameQuarterShared := 199 }
#guard !labourSampleOK { design with consecutiveShared := 499 }
#guard !labourSampleOK { design with proportionalMonthsByRegion := false }
#guard !labourSampleOK { design with fullSample := false }
#guard labourSampleOK { design with fullSample := false, subsamplingUnderArt7 := true }
#guard !overlap 0 0 20
#guard !overlap 20 101 20
#guard rotationOK 4 false false true
#guard !rotationOK 5 true true false
#guard rotationOK 6 true true false
#guard !rotationOK 6 true false false
#guard reportingPeriodsOK .consumption 12 false false
#guard !reportingPeriodsOK .timeUse 12 false true
#guard !reportingPeriodsOK .consumption 11 true true
#guard reportingPeriodsOK .timeUse 12 true true
#guard nationalRotationOK .germany 2022 3 false false true
#guard !nationalRotationOK .germany 2023 3 false false true
#guard mayotteExcluded .labour 2023
#guard !mayotteExcluded .labour 2024

-- Negative f(N) ends between 332 and 333 thousand. At one million,
-- national unemployment has f(N) = 3300, so a 1 percent SE at p = 1/2 fails.
#guard precision .unemployment 332 50 1 100 == .exempt
#guard precision .unemployment 333 50 1 100 == .met
#guard precision .unemployment 1000 50 1 100 == .missed
#guard precision .employment 1000 500 8 1000 == .met
#guard precision .regionalUnemployment 0 50 1 100 == .undefined
#guard precision .regionalUnemployment 150 500 15 1000 == .met
#guard precision .regionalUnemployment 300 500 15 1000 == .missed
-- At one million, the persistent poverty f(N) is 1350. Exact equality
-- for p = 1/7 and s = 1/105: 15 * 90 = 1350.
#guard precision .persistentPoverty 1000 15 1 105 == .met
#guard precision .persistentPoverty 1001 15 1 105 == .missed
#guard precision .formalEducation 1000 1 1 100 == .missed
#guard precision .onlineOrders 1000 101 0 100 == .undefined
#guard !regionalPovertyRequired 499999 600000 true
#guard regionalPovertyRequired 500000 600000 true
#guard !regionalPovertyRequired 90000 99999 false
#guard regionalPovertyRequired 90000 100000 false
#guard poolingOK .timeUse 3
#guard !poolingOK .health 2
#guard !poolingOK .consumption 4

/-! ## Changes, scheduling and lead times (Arts. 3, 4, 6, 7, 8 and 10) -/

#guard topicChangeOK .labour 21 2 false
#guard !topicChangeOK .labour 20 2 false
#guard topicChangeOK .labour 20 2 true
#guard !topicChangeOK .health 20 3 true
#guard variableChangeOK .ict 100 100 105 11 true
#guard !variableChangeOK .ict 100 100 106 11 true
#guard !variableChangeOK .health 100 100 105 11 true
#guard !variableChangeOK .labour 19 19 20 1 false
#guard timelyActs .ict ⟨2024, 1, 1⟩ ⟨2025, 7, 1⟩ ⟨2025, 7, 1⟩ ⟨2026, 1, 1⟩
#guard !timelyActs .ict ⟨2024, 1, 2⟩ ⟨2025, 7, 1⟩ ⟨2025, 7, 1⟩ ⟨2026, 1, 1⟩
#guard !timelyActs .health ⟨2022, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ ⟨2025, 1, 1⟩
#guard planned .quarterly 2020 == none
#guard planned .ict 2037 == none
#guard planned (.labour .lf2ya) 2025 == some true
#guard planned (.labour .lf2yb) 2025 == some false
#guard planned (.labour .lf8yb) 2023 == some true
#guard planned (.labour .lf8yb) 2031 == some true
#guard planned (.labour .adHoc) 2026 == some true
#guard planned (.living .adHoc) 2026 == some false
#guard planned (.living .ilc3yc) 2029 == some true
#guard planned (.living .ilc6ya) 2034 == some true
#guard planned .health 2031 == some true
#guard planned .timeUse 2032 == some true
#guard planned .consumption 2025 == some false
#guard planned .consumption 2026 == some true
#guard planned .consumption 2030 == some true
#guard planned .consumption 2031 == some false
#guard planShiftOK .consumption 2025 2026 true
#guard !planShiftOK .ict 2025 2026 true
#guard !planShiftOK .education 2028 2030 true
#guard !planShiftOK .health 2025 2024 false
#guard firstConsumptionOK 2025 1
#guard firstConsumptionOK 2026 3
#guard !firstConsumptionOK 2027 2
#guard !firstConsumptionOK 2028 1
#guard educationWindow 2028 ⟨2028, 7, 1⟩ ⟨2029, 3, 31⟩
#guard !educationWindow 2028 ⟨2028, 6, 30⟩ ⟨2029, 3, 31⟩
#guard !educationWindow 2028 ⟨2028, 7, 1⟩ ⟨2029, 4, 1⟩

/-! ## Art. 11, Art. 13 and Annex V -/

-- Under the Thursday rule Q1 2021 would only have twelve weeks.
#guard thursdayRuleEnd 2021 .q1 == ⟨2021, 3, 28⟩
#guard quarterEnd 2021 .q1 == ⟨2021, 4, 4⟩
#guard quarterEnd 2021 .q4 == ⟨2022, 1, 2⟩
#guard deadline [] {} 2021 (.quarter .q1) == some ⟨2021, 6, 14⟩
#guard deadline [] {} 2021 (.unemployment 4 .statistics) == none
#guard (deadline [] { firstMonthlyReturn := 4 } 2021 (.unemployment 4 .statistics)).isSome
#guard deadline [] {} 2024 (.unemployment 13 .estimates) == none
#guard deadline [] {} 2024 (.unemployment 11 .estimates) == some ⟨2024, 12, 31⟩
#guard deadline [] {} 2024 (.unemployment 11 .statistics) == some ⟨2024, 12, 31⟩
#guard deadline [] {} 2025 (.health ⟨2025, 2, 29⟩) == none
#guard deadline [] {} 2025 (.health ⟨2005, 12, 31⟩) == none

-- The year of the quarter, not the year the data arrive, sets the lag.
#guard deadline [] {} 2020 (.quarter .q4) == none
#guard deadline [] {} 2023 (.quarter .q4) == some ⟨2024, 3, 11⟩
#guard deadline [] {} 2024 (.quarter .q1) == some ⟨2024, 5, 27⟩
#guard deadline [] {} 2023 (.labour .yearly) == some ⟨2024, 4, 1⟩
#guard deadline [] {} 2024 (.labour .yearly) == some ⟨2025, 3, 17⟩
#guard deadline [] {} 2026 (.labour .yearly) == some ⟨2027, 3, 15⟩
#guard deadline [] {} 2026 (.labour .adHoc) == some ⟨2027, 3, 31⟩
#guard deadline [] {} 2025 (.labour .adHoc) == none
#guard deadline [] {} 2023 .workIncome == some ⟨2025, 3, 31⟩
#guard deadline [] {} 2024 (.unemployment 1 .inputs) == some ⟨2024, 2, 26⟩
#guard deadline [] {} 2024 (.unemployment 1 .statistics) == some ⟨2024, 2, 27⟩
#guard payloadOK (.unemployment 1 .inputs) true true false true
#guard !payloadOK .ict true true false true
#guard !payloadOK .ict false true true true
#guard !payloadOK .ict false true false false
#guard payloadOK .ict false true false true

private def exceptional : Circumstances := { exceptionalIncome := true }

-- Fixed dates, even on a Sunday and in a leap year.
#guard deadline [] {} 2023 (.living .adHoc) == some ⟨2023, 12, 31⟩
#guard deadline [] {} 2023 (.income .revised) == none
#guard deadline [] exceptional 2023 (.income .provisional) == some ⟨2023, 12, 31⟩
#guard deadline [] exceptional 2023 (.income .revised) == some ⟨2024, 2, 28⟩
#guard deadline [] {} 2023 .panel == none
#guard deadline [] { rotationEnds := true } 2023 .panel == some ⟨2024, 10, 31⟩
#guard deadline [] {} 2025 (.health ⟨2025, 12, 31⟩) == some ⟨2026, 9, 30⟩
#guard deadline [] {} 2026 (.health ⟨2026, 12, 31⟩) == none
#guard deadline [] {} 2022 (.education ⟨2023, 3, 31⟩) == some ⟨2023, 10, 2⟩
#guard deadline [⟨2023, 10, 2⟩] {} 2022 (.education ⟨2023, 3, 31⟩) == some ⟨2023, 10, 3⟩
#guard deadline [] {} 2024 .ict == some ⟨2024, 10, 5⟩
#guard deadline [] {} 2032 (.timeUse ⟨2032, 12, 31⟩) == none
#guard deadline [] { timeUseChosen := true } 2032 (.timeUse ⟨2032, 12, 31⟩) ==
  some ⟨2034, 3, 31⟩
#guard deadline [] {} 2024 .consumption == none
#guard deadline [] { consumptionYears := 3 } 2026 .consumption == some ⟨2028, 3, 31⟩
#guard deadline [] { consumptionYears := 3 } 2027 .consumption == none

-- The two labour data sets below have the same transmission date, but
-- different publication lags. The LFY income option still has a six-month lag.
#guard deadline [] {} 2026 (.labour .lf2yb) == deadline [] {} 2026 (.labour .yearly)
#guard publicationMonths (.labour .lf2yb) == 12
#guard publicationMonths (.labour .yearly) == 6
#guard publicationMonths .workIncome == 6
#guard publicationMonths (.unemployment 1 .inputs) == 6
#guard publicationMonths (.living .adHoc) == 12
#guard timetable [] .ict ⟨2026, 10, 5⟩ ==
  ⟨⟨2026, 10, 5⟩, ⟨2027, 1, 5⟩, ⟨2027, 4, 5⟩⟩

/-! ## Art. 19 and Implementing Decision 2020/2050 -/

private def initial : Request :=
  ⟨.derogation, 3, true, false, true, true, false, false, false⟩

#guard requestOK [] ⟨2020, 2, 4⟩ .original initial
#guard !requestOK [] ⟨2020, 2, 5⟩ .original initial
#guard !requestOK [] ⟨2020, 2, 4⟩ .original { initial with sameGroundsAsOtherRoute := true }
#guard !requestOK [] ⟨2020, 2, 4⟩ .original { initial with years := 4 }
#guard requestOK [] ⟨2023, 6, 30⟩ (.renewal ⟨2023, 12, 31⟩)
  { initial with years := 2, evidenceAtExpiry := true }
#guard !requestOK [] ⟨2023, 7, 1⟩ (.renewal ⟨2023, 12, 31⟩)
  { initial with years := 2, evidenceAtExpiry := true }
#guard requestOK [] ⟨2023, 10, 2⟩ (.newAct ⟨2023, 6, 30⟩)
  { initial with route := .alternativeMethod, years := 5, onlyMethod := true,
                 methodDetailedAndComparable := true }

#guard (nationalTimetable [] .greece false {} 2021 (.quarter .q1)).map
  Timetable.transmission == some ⟨2021, 6, 28⟩
#guard override2050 [] .italy false 2022 (.quarter .q1) == none
#guard override2050 [] .italy false 2021 .workIncome == some ⟨2023, 7, 3⟩
#guard livingOverride .germany 2023 == some ⟨2024, 2, 29⟩
#guard livingOverride .germany 2024 == none
#guard livingOverride .spain 2022 == some ⟨2023, 3, 31⟩
#guard livingOverride .spain 2023 == none
#guard override2050 [] .france false 2022 (.living .yearly) == none
#guard override2050 [] .france false 2022 (.income .finalData) == some ⟨2023, 3, 31⟩
#guard override2050 [] .luxembourg false 2022 (.income .revised) == some ⟨2023, 5, 31⟩
#guard nationalTimetable [] .luxembourg false {} 2023 (.income .finalData) == none
#guard (nationalTimetable [] .luxembourg false {} 2023 (.income .provisional)).map
  Timetable.transmission == some ⟨2024, 4, 30⟩
#guard (nationalTimetable [] .luxembourg false {} 2023 (.income .revised)).map
  Timetable.transmission == some ⟨2024, 5, 31⟩
#guard (nationalTimetable [] .luxembourg false {} 2024 (.income .finalData)).map
  Timetable.transmission == some ⟨2024, 12, 31⟩
#guard (nationalTimetable [] .lithuania false {} 2023 (.living .yearly)).map
  Timetable.qualityReport == some ⟨2024, 5, 31⟩
#guard override2050 [] .romania true 2025 (.health ⟨2025, 12, 31⟩) == some ⟨2026, 12, 31⟩
#guard override2050 [] .romania false 2031 (.health ⟨2031, 12, 31⟩) == none
#guard nationalTimetable [] .romania true {} 2032 (.timeUse ⟨2032, 12, 31⟩) == none
#guard (nationalTimetable [] .romania true { timeUseChosen := true } 2032
  (.timeUse ⟨2032, 12, 31⟩)).map Timetable.transmission == some ⟨2034, 8, 31⟩

end EuLaw.Statistics.HouseholdStatistics.Tests
