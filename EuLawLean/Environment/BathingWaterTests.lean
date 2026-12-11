import EuLawLean.Environment.BathingWater

/-! Tests for Directive 2006/7/EC (bathing water quality), consolidated 02006L0007-20140101. -/

namespace EuLaw.Environment.BathingWater

open EuLaw.Time

-- Arts. 17, 18 and 19: dates.
#guard entryIntoForce == ⟨2006, 3, 24⟩
#guard transpositionDeadline == ⟨2008, 3, 24⟩
#guard repealOf76_160 == ⟨2014, 12, 31⟩

-- Arts. 5(2), 5(3), 6(1), 13 and 14, Mayotte time limits from Directive 2013/64/EU.
#guard firstClassificationDeadline .general ⟨2015, 9, 30⟩ == ⟨2015, 9, 30⟩
#guard firstClassificationDeadline .mayotte ⟨2015, 9, 30⟩ == ⟨2019, 12, 31⟩
#guard sufficientDeadline .mayotte ⟨2015, 9, 30⟩ == ⟨2031, 12, 31⟩
#guard profileDeadline .general == ⟨2011, 3, 24⟩
#guard profileDeadline .mayotte == ⟨2015, 6, 30⟩
#guard mayotteFirstNotification == ⟨2014, 6, 30⟩
#guard annualReportDeadline 2025 == ⟨2025, 12, 31⟩
#guard summaryReportDeadline 2026 == ⟨2026, 4, 30⟩
#guard observationsDeadline == ⟨2014, 12, 31⟩

-- Arts. 3(1), 3(4) and 12(3) for a season starting on 1 June.
#guard firstIdentificationBefore 6 1 == ⟨2008, 6, 1⟩
#guard firstCalendarBefore 6 1 == ⟨2008, 6, 1⟩
#guard informationFrom 6 1 == ⟨2012, 6, 1⟩
-- A season starting on 15 March: the 2006 season began before entry into force, so it is not full.
#guard firstCalendarBefore 3 15 == ⟨2009, 3, 15⟩
-- A season starting on 24 March itself is not "after" 24 March 2008.
#guard informationFrom 3 24 == ⟨2013, 3, 24⟩

-- Art. 1(3): scope.
def beach : Site := ⟨true, true, false, false, none⟩
def lido : Site := ⟨true, true, false, false, some .poolOrSpa⟩
def closedLake : Site := ⟨true, true, false, true, none⟩
#guard beach.isBathingWater
#guard !lido.isBathingWater
#guard !closedLake.isBathingWater
#guard !({ beach with largeNumberExpected := false } : Site).isBathingWater

-- Art. 2(3), (8) and (9).
def summer2025 : Season := ⟨⟨2025, 6, 1⟩, ⟨2025, 9, 30⟩⟩
#guard isPermanent ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ summer2025
#guard !isPermanent ⟨2025, 7, 1⟩ ⟨2025, 12, 31⟩ summer2025
#guard (⟨true, 48, true⟩ : PollutionEvent).isShortTerm
#guard !(⟨true, 96, true⟩ : PollutionEvent).isShortTerm
#guard !(⟨false, 24, true⟩ : PollutionEvent).isShortTerm
#guard isAbnormal 10
#guard !isAbnormal 2
#guard maySuspendCalendar 10 true
#guard !maySuspendCalendar 2 true

-- Annex IV: seasons and samples.
def july8weeks : Season := ⟨⟨2025, 7, 1⟩, ⟨2025, 8, 25⟩⟩
def july57days : Season := ⟨⟨2025, 7, 1⟩, ⟨2025, 8, 26⟩⟩
#guard summer2025.lengthDays == 122
#guard minSamplesPerSeason summer2025 false == 4
#guard minSamplesPerSeason summer2025 true == 3
#guard july8weeks.lengthDays == 56
#guard minSamplesPerSeason july8weeks false == 3
#guard minSamplesPerSeason july57days false == 4

def goodCalendar : Calendar :=
  ⟨⟨2025, 5, 28⟩, true, [⟨2025, 6, 15⟩, ⟨2025, 7, 10⟩, ⟨2025, 8, 5⟩, ⟨2025, 9, 1⟩]⟩
-- 5 June to 20 July exceeds one month.
def gappyCalendar : Calendar :=
  ⟨⟨2025, 5, 28⟩, true, [⟨2025, 6, 5⟩, ⟨2025, 7, 20⟩, ⟨2025, 8, 10⟩]⟩
-- Pre-season sample on the first day of the season.
def lateCalendar : Calendar :=
  ⟨⟨2025, 6, 1⟩, true, [⟨2025, 6, 15⟩, ⟨2025, 7, 10⟩, ⟨2025, 8, 5⟩]⟩
-- Only three samples for a long season.
def thinCalendar : Calendar :=
  ⟨⟨2025, 5, 28⟩, true, [⟨2025, 6, 20⟩, ⟨2025, 7, 15⟩]⟩
#guard calendarOk summer2025 false goodCalendar
#guard !calendarOk summer2025 false gappyCalendar
#guard !calendarOk summer2025 false lateCalendar
#guard !calendarOk summer2025 false thinCalendar
-- With reduced frequency three samples suffice; the spread over the season is not checked.
#guard calendarOk summer2025 true thinCalendar
-- Three samples suffice in a region with special geographical constraints, if the gaps are short.
def islandCalendar : Calendar := ⟨⟨2025, 5, 28⟩, true, [⟨2025, 6, 25⟩, ⟨2025, 7, 20⟩]⟩
#guard calendarOk ⟨⟨2025, 6, 1⟩, ⟨2025, 8, 15⟩⟩ true islandCalendar

-- Art. 3(3).
#guard monitoringPointOk false true
#guard !monitoringPointOk false false

-- Art. 3(4): Thursday 10 July 2025 plus four days is Monday 14 July.
#guard samplingDeadline [] ⟨2025, 7, 10⟩ == ⟨2025, 7, 14⟩
-- Tuesday 8 July 2025 plus four days is Saturday 12 July, so Monday 14 July.
#guard samplingDeadline [] ⟨2025, 7, 8⟩ == ⟨2025, 7, 14⟩
#guard sampledInTime [] ⟨2025, 7, 8⟩ ⟨2025, 7, 14⟩
#guard !sampledInTime [] ⟨2025, 7, 8⟩ ⟨2025, 7, 15⟩
-- With Monday 14 July a public holiday, the period ends on Tuesday 15 July.
#guard sampledInTime [⟨2025, 7, 14⟩] ⟨2025, 7, 8⟩ ⟨2025, 7, 15⟩

-- Annex IV point 4: replacement sample seven days after the end of the pollution.
#guard replacementSampleDate ⟨2025, 7, 30⟩ == ⟨2025, 8, 6⟩

-- Art. 4(2).
#guard assessmentYears .fourSeasons 2025 == [2022, 2023, 2024, 2025]
#guard assessmentYears .threeSeasons 2025 == [2023, 2024, 2025]
#guard periodChangeAllowed (some 2020) 2025 true
#guard !periodChangeAllowed (some 2021) 2025 true
#guard periodChangeAllowed none 2025 true
#guard !periodChangeAllowed none 2025 false

-- Art. 4(3) and (4).
#guard dataSetAdequate .fourSeasons none ⟨16, 4, false, false⟩
#guard !dataSetAdequate .fourSeasons none ⟨15, 4, false, false⟩
#guard dataSetAdequate .fourSeasons none ⟨12, 4, true, false⟩
#guard dataSetAdequate .fourSeasons (some .newlyIdentified) ⟨8, 2, true, true⟩
#guard !dataSetAdequate .fourSeasons none ⟨8, 2, true, true⟩
#guard !dataSetAdequate .fourSeasons (some .newlyIdentified) ⟨8, 2, false, false⟩
#guard dataSetAdequate .fourSeasons (some .changesAffectingClassification) ⟨16, 3, false, false⟩
#guard dataSetAdequate .threeSeasons none ⟨16, 3, false, false⟩
#guard !dataSetAdequate .threeSeasons none ⟨12, 3, false, false⟩

-- Art. 4(5).
#guard mayGroup true true true
#guard !mayGroup true false true

-- Annex I.
#guard limit .inland .excellent .intestinalEnterococci == 200
#guard limit .inland .good .eColi == 1000
#guard limit .inland .sufficient .intestinalEnterococci == 330
#guard limit .coastalOrTransitional .sufficient .intestinalEnterococci == 185
#guard limit .coastalOrTransitional .good .eColi == 500
#guard limit .coastalOrTransitional .sufficient .eColi == 500
#guard referenceMethods .eColi == ["ISO 9308-3", "ISO 9308-1"]

-- Annex II: classification (values enterococci90, enterococci95, eColi90, eColi95).
def none' : ShortTermPollution := ShortTermPollution.none
#guard classify .inland ⟨100, 150, 200, 300⟩ none' == .excellent
#guard classify .inland ⟨250, 350, 600, 800⟩ none' == .good
#guard classify .inland ⟨300, 450, 800, 1100⟩ none' == .sufficient
#guard classify .inland ⟨400, 500, 800, 1100⟩ none' == .poor
-- Good on column C but over column D: poor under the cumulative reading.
#guard classify .inland ⟨350, 400, 100, 100⟩ none' == .poor
#guard literalPoor .inland ⟨350, 400, 100, 100⟩
#guard literalQualifies .inland ⟨350, 400, 100, 100⟩ none' .good
-- Coastal waters: values equal to the limits are "equal to or better".
#guard classify .coastalOrTransitional ⟨80, 100, 200, 250⟩ none' == .excellent
#guard classify .coastalOrTransitional ⟨80, 101, 200, 250⟩ none' == .good
#guard classify .coastalOrTransitional ⟨80, 101, 501, 501⟩ none' == .poor
-- The same values are excellent inland but only good on the coast.
#guard classify .inland ⟨150, 190, 300, 450⟩ none' == .excellent
#guard classify .coastalOrTransitional ⟨150, 190, 300, 450⟩ none' == .good

-- Annex II point 2.2(iii): 15 % or one sample per season, whichever is greater.
def stpFine : ShortTermPollution := ⟨true, true, true, 2, 16, 4⟩
def stpTooMany : ShortTermPollution := ⟨true, true, true, 5, 16, 4⟩
def stpOnePerSeason : ShortTermPollution := ⟨true, true, true, 4, 16, 4⟩
def stpFifteenPercent : ShortTermPollution := ⟨true, true, true, 6, 40, 4⟩
def stpNoMeasures : ShortTermPollution := ⟨true, false, true, 0, 16, 4⟩
#guard stpFine.ok
#guard !stpTooMany.ok
#guard stpOnePerSeason.ok
#guard stpFifteenPercent.ok
#guard !stpNoMeasures.ok
#guard classify .inland ⟨100, 150, 200, 300⟩ stpFine == .excellent
#guard classify .inland ⟨100, 150, 200, 300⟩ stpTooMany == .poor
#guard classify .inland ⟨100, 150, 200, 300⟩ stpNoMeasures == .poor

-- Art. 5(4).
#guard consecutivePoor [.good, .poor, .poor] == 2
#guard consecutivePoor [.poor, .poor, .sufficient] == 0
#guard permanentMeasureRequired [.good, .poor, .poor, .poor, .poor, .poor]
#guard !permanentMeasureRequired [.poor, .poor, .poor, .poor]
#guard permanentMeasureAllowed [.poor] true
#guard !permanentMeasureAllowed [.good] true
#guard !permanentMeasureAllowed [.poor, .poor] false

def allMeasures : PoorMeasures := ⟨true, true, true, true⟩
def noSign : PoorMeasures := ⟨true, true, true, false⟩
#guard art5Compliant ⟨[.sufficient, .poor], allMeasures, false⟩
#guard !art5Compliant ⟨[.sufficient, .poor], noSign, false⟩
#guard art5Compliant ⟨[.good, .sufficient], noSign, false⟩
#guard !art5Compliant ⟨[.poor, .poor, .poor, .poor, .poor], allMeasures, false⟩
#guard art5Compliant ⟨[.poor, .poor, .poor, .poor, .poor], allMeasures, true⟩

-- Annex III point 2.
#guard profileReviewDue .good 2020 2024 false false
#guard !profileReviewDue .good 2020 2023 false false
#guard profileReviewDue .poor 2023 2025 false false
#guard !profileReviewDue .excellent 2010 2030 false false
#guard profileReviewDue .excellent 2010 2030 true false
#guard profileReviewDue .sufficient 2024 2025 false true

-- Arts. 7, 8, 9 and 12(1).
#guard art7MeasuresRequired true true true
#guard art8Duties true true false == (true, false)
#guard art9Duties false true == (false, true)
#guard (onSiteItems ⟨false, false, false, false⟩).length == 3
#guard (onSiteItems ⟨true, false, true, false⟩).length == 5
#guard OnSiteItem.declassificationNotice ∈ onSiteItems ⟨false, false, false, true⟩

end EuLaw.Environment.BathingWater
