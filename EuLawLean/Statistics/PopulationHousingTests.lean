import EuLawLean.Statistics.PopulationHousing

/-!
# Population and housing statistics, Regulation (EU) 2025/2458

Examples use nominal deadlines unless a holiday calendar is supplied explicitly.
-/

namespace EuLaw.Statistics.PopulationHousing.Tests

open EuLaw.Time

/- Art. 2(2), Art. 3(1) to (5). History, intention and expectation are alternatives.
   Absence of a usual residence and unresolved evidence have different consequences. -/
#guard usualResidence ⟨true, true, false, 0, 0⟩
#guard usualResidence ⟨true, false, true, 12, 0⟩
#guard usualResidence ⟨true, false, true, 0, 12⟩
#guard !usualResidence ⟨true, false, true, 11, 11⟩
#guard !usualResidence ⟨true, false, false, 24, 24⟩
#guard !usualResidence ⟨false, true, true, 24, 24⟩

private def here : Location := fun _ => true
private def elsewhere : Location := fun _ => false
private def sameRegion : Location := fun l => l == .national || l == .nuts3

#guard inPopulation .national here (.established elsewhere) == some false
#guard inPopulation .national elsewhere (.established here) == some true
#guard inPopulation .nuts3 here (.established sameRegion) == some true
#guard inPopulation .lau here (.established sameRegion) == some false
#guard inPopulation .grid here .noResidence == some true
#guard inPopulation .grid here .unknown == none

/- Art. 2(4) to (7). Only changes of usual residence count. -/
#guard movement true false true == some .immigration
#guard movement true true false == some .emigration
#guard movement true true true == some .internal
#guard movement true false false == none
#guard movement false true true == none

/- Arts. 19 to 21. A legacy obligation is saved even if the reference period
   ends years later. No such statutory saving for the amended migration act. -/
#guard entryIntoForce == ⟨2026, 1, 1⟩
#guard application == ⟨2028, 1, 1⟩
#guard resolveReference .census763 ⟨2027, 12, 31⟩ == "32008R0763"
#guard resolveReference .demography1260 application == "32025R2458"
#guard resolveReference .census763 application == "32025R2458"
#guard savedObligation ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩
#guard savedObligation ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩
#guard savedObligation ⟨2027, 12, 31⟩ application
#guard savedObligation ⟨2027, 12, 31⟩ ⟨2029, 6, 30⟩
#guard !savedObligation application application
#guard !savedObligation application ⟨2028, 12, 31⟩
#guard !savedObligation ⟨2027, 12, 31⟩ ⟨2027, 12, 30⟩
#guard !savedObligation ⟨2027, 2, 29⟩ application
#guard Migration.art3Owed .period 2027 && !Migration.art3Owed .deadline 2027
#guard !commonLists 2027 && commonLists 2028

/- Art. 5(1), (2) and Annex. Verify cardinality, including the two split rows. -/
private def topics : List Topic :=
  [.basic, .socioeconomic, .liveBirths, .legalAbortions, .deaths, .infantDeaths,
   .lateFoetalDeaths, .partnerships, .partners, .dissolutions, .immigrants, .emigrants,
   .internalMigration, .acquiredCitizenship, .lostCitizenship, .livingQuarters, .buildings,
   .energy, .occupiedDwellings, .occupancyUse, .families, .households, .householdSituation]

#guard topics.eraseDups.length == 23
#guard (topics.flatMap Topic.rows).length == 44
#guard ((topics.flatMap Topic.rows).filter (·.voluntary)).length == 4
#guard Topic.householdSituation.domain == .familiesAndHouseholds
#guard Topic.occupancyUse.domain == .housing
#guard requiresAgeSex .person .ordinary && !requiresAgeSex .person .total
#guard requiresAgeSex .vitalEvent .ageSexOnly && !requiresAgeSex .vitalEvent .ordinary

/- Arts. 3(7), 6(5) and Annex notes 1 to 5. The first national stock has two
   deliveries. Only the six-month estimate supplies the Council figure. -/
#guard dueDates .basic (.year 2026) .national == []
#guard dueDates .basic (.year 2027) .national == [⟨2028, 2, 29⟩, ⟨2028, 6, 30⟩]
#guard dueDates .basic (.year 2028) .national == [⟨2029, 3, 1⟩, ⟨2029, 6, 30⟩]
#guard (required .basic (.year 2027) .national).map (·.estimate) == [.total, .ageSexOnly]
#guard (required .basic (.year 2027) .national).map (councilSource .basic) == [false, true]
#guard dueDates .basic (.year 2027) .nuts3 == [⟨2028, 12, 31⟩]
#guard dueDates .basic (.year 2027) .grid == [⟨2029, 12, 31⟩]
#guard dueDates .basic (.year 2027) .lau == []
#guard dueDates .socioeconomic (.year 2027) .nuts3 == []
#guard dueDates .households (.year 2027) .national == []
#guard dueDates .immigrants (.year 2027) .national == []
#guard dueDates .immigrants (.quarter 2027 3) .national == []

/- Arts. 6 and 7. First quarter, last quarter and the voluntary weekly series.
   The 120-day estimate is for immigrants only. -/
#guard dueDates .liveBirths (.quarter 2028 0) .national == [⟨2028, 5, 30⟩]
#guard dueDates .deaths (.quarter 2028 0) .national == [⟨2028, 5, 30⟩]
#guard dueDates .immigrants (.quarter 2028 0) .national == [⟨2028, 7, 29⟩]
#guard dueDates .emigrants (.quarter 2028 0) .national == []
#guard dueDates .liveBirths (.quarter 2028 3) .national == [⟨2029, 3, 1⟩]
#guard (schedule .deaths (.quarter 2028 1) .national).map (·.series) ==
  [.quarterlyMonths, .quarterlyWeeks]
#guard (required .deaths (.quarter 2028 1) .national).map (·.series) == [.quarterlyMonths]
#guard workingDueDates [⟨2028, 7, 31⟩] .immigrants (.quarter 2028 0) .national ==
  [⟨2028, 8, 1⟩]

/- Annual flows. In particular acquisition has no note 4, while loss does. -/
#guard dueDates .liveBirths (.year 2028) .national == []
#guard dueDates .liveBirths (.year 2028) .lau == [⟨2029, 12, 31⟩]
#guard dueDates .deaths (.year 2036) .nuts3 == [⟨2037, 10, 31⟩]
#guard dueDates .infantDeaths (.year 2034) .national == [⟨2035, 12, 31⟩]
#guard dueDates .infantDeaths (.year 2035) .national == [⟨2036, 9, 30⟩]
#guard dueDates .infantDeaths (.year 2035) .national true == [⟨2036, 12, 31⟩]
#guard dueDates .acquiredCitizenship (.year 2028) .national == [⟨2029, 9, 30⟩]
#guard dueDates .lostCitizenship (.year 2028) .national == [⟨2029, 12, 31⟩]
#guard dueDates .lostCitizenship (.year 2036) .national == [⟨2037, 9, 30⟩]
#guard dueDates .immigrants (.year 2028) .national == [⟨2029, 6, 30⟩]
#guard dueDates .emigrants (.year 2028) .nuts3 == [⟨2029, 12, 31⟩]
#guard dueDates .internalMigration (.year 2028) .national == []
#guard dueDates .internalMigration (.year 2028) .nuts3 == [⟨2029, 12, 31⟩]
#guard [Topic.partnerships, .partners, .dissolutions].all fun t =>
  dueDates t (.year 2028) .national == [⟨2029, 12, 31⟩]
#guard [Topic.legalAbortions, .lateFoetalDeaths].all fun t =>
  (schedule t (.year 2028) .national).length == 1 && (required t (.year 2028) .national).isEmpty

/- Art. 2(31) to (33). Year-end point versus event year, leap February and weeks. -/
#guard references .annualStock (.year 2027) == [.point ⟨2027, 12, 31⟩]
#guard references .annualFlow (.year 2028) == [.period ⟨2028, 1, 1⟩ ⟨2028, 12, 31⟩]
#guard references .quarterlyMonths (.quarter 2028 0) ==
  [.period ⟨2028, 1, 1⟩ ⟨2028, 1, 31⟩, .period ⟨2028, 2, 1⟩ ⟨2028, 2, 29⟩,
   .period ⟨2028, 3, 1⟩ ⟨2028, 3, 31⟩]
#guard references .quarterlyWeeks (.quarter 2028 3) == [.weeksOf (.quarter 2028 4)]

/- Art. 6(2) to (5). Coexisting annual, multi-annual and decennial duties.
   The optional grid applies to socioeconomic characteristics only. -/
#guard !censusYear 2021 && !multiAnnualYear 2025
#guard multiAnnualYear 2028 && !multiAnnualYear 2030 && censusYear 2031
#guard (required .basic (.year 2031) .nuts3).map (·.series) == [.annualStock, .multiAnnual, .census]
#guard dueDates .basic (.year 2031) .nuts3 == [⟨2032, 12, 31⟩, ⟨2033, 12, 31⟩, ⟨2033, 12, 31⟩]
#guard dueDates .basic (.year 2041) .nuts3 == [⟨2042, 10, 31⟩, ⟨2043, 6, 30⟩, ⟨2043, 6, 30⟩]
#guard dueDates .basic (.year 2035) .grid == [⟨2036, 12, 31⟩]
#guard dueDates .basic (.year 2035) .grid true == [⟨2037, 12, 31⟩]
#guard dueDates .socioeconomic (.year 2028) .grid == []
#guard (schedule .socioeconomic (.year 2028) .grid).map (·.voluntary) == [true]
#guard dueDates .socioeconomic (.year 2038) .nuts3 == [⟨2040, 6, 30⟩]
#guard dueDates .buildings (.year 2028) .grid == [⟨2030, 12, 31⟩]
#guard dueDates .livingQuarters (.year 2028) .lau == []
#guard dueDates .livingQuarters (.year 2031) .lau == [⟨2033, 12, 31⟩]
#guard dueDates .occupiedDwellings (.year 2031) .lau == []
#guard dueDates .occupancyUse (.year 2031) .nuts3 == [⟨2033, 12, 31⟩]
#guard dueDates .families (.year 2031) .lau == [⟨2033, 12, 31⟩]
#guard dueDates .households (.year 2029) .national == [⟨2031, 12, 31⟩]
#guard dueDates .households (.year 2029) .lau == []
#guard dueDates .householdSituation (.year 2031) .nuts3 == [⟨2033, 12, 31⟩, ⟨2033, 12, 31⟩]

/- Arts. 5(2), 6(5) and Annex note 7. A distinct event starts the first deadline. -/
#guard firstEnergyDue none == none
#guard firstEnergyDue (some ⟨2028, 2, 29⟩) == some ⟨2030, 2, 28⟩
#guard !energyWithinDatabase (fun n : Nat => n < 3) [0, 2, 3]
#guard dueDates .energy (.year 2028) .grid == [⟨2030, 12, 31⟩]
#guard dueDates .energy (.year 2031) .lau == [⟨2033, 12, 31⟩]
#guard dueDates .energy (.year 2034) .nuts3 == []
#guard dueDates .energy (.year 2035) .nuts3 == [⟨2036, 12, 31⟩, ⟨2037, 6, 30⟩]
#guard dueDates .energy (.year 2036) .nuts3 == [⟨2037, 12, 31⟩]

/- Arts. 7 and 3(7). National publication, the revision clock and the Council cut-off. -/
#guard !Delivery.compliant ⟨true, true, true, false⟩
#guard transmissionLimit ⟨2028, 6, 30⟩ (some ⟨2028, 5, 1⟩) == ⟨2028, 5, 31⟩
#guard transmissionLimit ⟨2028, 6, 30⟩ (some ⟨2028, 6, 15⟩) == ⟨2028, 6, 30⟩
#guard transmissionLimit ⟨2028, 6, 30⟩ none == ⟨2028, 6, 30⟩
#guard revisionDue .historicalSeries ⟨2028, 2, 15⟩ == ⟨2028, 2, 29⟩
#guard revisionDue .afterInitial ⟨2028, 8, 18⟩ == ⟨2028, 9, 1⟩

private def council : Row := ⟨.annualStock, [.national], .months 6, .ageSexOnly, false⟩
#guard councilRevision .basic council 2027 .afterInitial true ⟨2028, 8, 31⟩
#guard !councilRevision .basic council 2027 .afterInitial true ⟨2028, 9, 1⟩
#guard !councilRevision .basic council 2027 .historicalSeries true ⟨2028, 8, 31⟩
#guard !councilRevision .basic council 2027 .afterInitial false ⟨2028, 8, 31⟩
#guard !councilRevision .households council 2027 .afterInitial true ⟨2028, 8, 31⟩
#guard councilPublication 2027 == ⟨2028, 9, 30⟩

/- Arts. 10(3), 11(6) and 18(1) to (4). Strict threshold, report cycle and grant limits. -/
#guard !listStandstill 100 25 && listStandstill 100 26
#guard earliestListChange ⟨2028, 8, 31⟩ 7 2 == ⟨2030, 2, 28⟩
#guard qualityReportDue 2027 == none && qualityReportDue 2031 == none
#guard [2030, 2033, 2037, 2040].all fun y => qualityReportDue y == some ⟨y, 12, 31⟩
#guard grantConditions (.initial true) 36 true
#guard !grantConditions (.initial true) 37 true
#guard !grantConditions (.subsequent false) 12 true
#guard !grantConditions (.subsequent true) 36 false
#guard requestBy (.initial true) entryIntoForce == ⟨2026, 4, 1⟩
#guard requestBy (.subsequent true) ⟨2030, 8, 31⟩ == ⟨2030, 2, 28⟩

end EuLaw.Statistics.PopulationHousing.Tests
