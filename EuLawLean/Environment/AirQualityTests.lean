import EuLawLean.Environment.AirQuality

/-! Tests for Directive 2008/50/EC on ambient air quality, consolidated 02008L0050-20150918. -/

namespace EuLaw.Environment.AirQuality

open EuLaw.Time

-- Arts. 31, 33, 34 and Art. 31(1) of Directive 2024/2881.
#guard entryIntoForce == ⟨2008, 6, 11⟩
#guard inForce ⟨2008, 6, 11⟩
#guard !inForce ⟨2008, 6, 10⟩
#guard inForce ⟨2026, 12, 11⟩
#guard !inForce ⟨2026, 12, 12⟩
#guard obligationsApplyFrom == ⟨2010, 6, 11⟩

-- Annex XI: the figures.
#guard standard .pm10Day == ⟨50000, 35⟩
#guard standard .pm10Year == ⟨40000, 0⟩
#guard standard .no2Hour == ⟨200000, 18⟩
#guard standard .coEightHour == ⟨10000000, 0⟩
#guard standard .leadYear == ⟨500, 0⟩
#guard attainmentDate .no2Year == ⟨2010, 1, 1⟩
#guard attainmentDate .pm25Year == ⟨2015, 1, 1⟩
#guard allObjectives.length == 12

-- Annex XI footnote 3: lead near a contaminated industrial site.
#guard leadLimitAt true 800 ⟨2009, 6, 1⟩ == 1000
#guard leadLimitAt true 1200 ⟨2009, 6, 1⟩ == 500
#guard leadLimitAt true 800 ⟨2010, 1, 1⟩ == 500

-- PM10 daily: 36 days above 50 µg/m3 at one station is an exceedance, 35 days is not.
def pm10Bad : List Nat := List.replicate 36 55000 ++ List.replicate 300 30000
def pm10Ok : List Nat := List.replicate 35 55000 ++ List.replicate 300 30000
#guard (standard .pm10Day).exceededBy pm10Bad
#guard !(standard .pm10Day).exceededBy pm10Ok
-- A level equal to the limit value does not exceed it.
#guard !(standard .pm10Day).exceededBy (List.replicate 40 50000)

-- C-723/17: one station of three above 40 µg/m3 NO2 annual is enough.
def no2Stations : List (List Nat) := [[32000], [38000], [41000]]
#guard zoneExceeds .no2Year no2Stations
#guard !zoneExceeds .no2Year [[32000], [38000], [40000]]

-- Art. 13(1): NO2 applies from 2010; a postponement to 1 January 2015 lifts 2012.
def no2Zone2009 : ZoneYear := { objective := .no2Year, year := 2009, points := no2Stations }
def no2Zone2010 : ZoneYear := { objective := .no2Year, year := 2010, points := no2Stations }
def no2Zone2012Postponed : ZoneYear :=
  { objective := .no2Year, year := 2012, points := no2Stations, postponedTo := some ⟨2015, 1, 1⟩ }
#guard no2Zone2009.art13Breach == some false
#guard no2Zone2010.art13Breach == some true
#guard no2Zone2012Postponed.art13Breach == some false
-- C-404/13 point 2: a plan without postponement does not cure the breach.
#guard ({ no2Zone2010 with planUnder23 := true }).art13Breach == some true

-- Art. 12: maintain levels below the limit values.
#guard maintainDuty .no2Year [[32000], [38000]]
#guard !maintainDuty .noxVegetation [[10000]]

-- Annex XI margins: NO2 10 % in 2008 (limit 40 + 4), 0 from 2010.
#guard marginAt .no2Year 2008 == ⟨10, 100⟩
#guard marginAt .no2Year 2000 == ⟨50, 100⟩
#guard marginAt .no2Year 2010 == Margin.zero
#guard marginAt .benzeneYear 2007 == ⟨3, 5⟩
#guard marginAt .pm25Year 2008 == ⟨20, 100⟩
#guard marginAt .pm25Year 2009 == ⟨6, 35⟩
#guard marginAt .pm25Year 2015 == Margin.zero
#guard marginAt .pm10Year 2008 == Margin.zero

-- Art. 23(1): plan required where limit plus margin is exceeded.
#guard !planRequired .no2Year 2008 [[43000]]
#guard planRequired .no2Year 2008 [[45000]]
#guard planRequired .no2Year 2010 [[41000]]
-- Benzene 2007: limit 5 plus 3 µg/m3.
#guard !planRequired .benzeneYear 2007 [[7900]]
#guard planRequired .benzeneYear 2007 [[8100]]
-- PM2,5: 26 µg/m3 needs no plan in 2009 (limit plus 6/35) but does in 2012 (target value).
#guard !planRequired .pm25Year 2009 [[26000]]
#guard planRequired .pm25Year 2012 [[26000]]
-- Critical levels are not covered by Art. 23.
#guard !planRequired .noxVegetation 2012 [[40000]]

-- Art. 23(1): communication two years after the end of the first exceedance year.
#guard planCommunicationDeadline 2011 == ⟨2013, 12, 31⟩

-- C-488/15 (Bulgaria, PM10 from 2007): Art. 13 breached each year; the duty to keep the
-- exceedance period as short as possible runs from 11 June 2010, not from the end of 2009.
def sofia2007 : ZoneYear := { objective := .pm10Day, year := 2007, points := [pm10Bad] }
def sofia2014 : ZoneYear := { objective := .pm10Day, year := 2014, points := [pm10Bad] }
#guard sofia2007.art13Breach == some true
#guard sofia2014.art13Breach == some true
#guard shortestPeriodDutyFrom .pm10Day none == ⟨2010, 6, 11⟩
#guard planCommunicationDeadline 2007 == ⟨2009, 12, 31⟩
#guard shortestPeriodDutyFrom .no2Year (some ⟨2015, 1, 1⟩) == ⟨2015, 1, 1⟩
#guard shortestPeriodDutyFrom .pm25Year none == ⟨2015, 1, 1⟩

-- Art. 22: NO2 postponement notified on 15 March 2011; the nine months end on
-- Thursday 15 December 2011.
def no2Post : Postponement :=
  { objective := .no2Year, newDeadline := ⟨2015, 1, 1⟩, planEstablished := true,
    annexXVBInfo := true, showsConformity := true, received := ⟨2011, 3, 15⟩ }
def no2PostObjected : Postponement := { no2Post with objectionOn := some ⟨2011, 12, 1⟩ }
def no2PostLateObjection : Postponement := { no2Post with objectionOn := some ⟨2011, 12, 16⟩ }
def no2PostTooLong : Postponement := { no2Post with newDeadline := ⟨2015, 6, 1⟩ }
#guard objectionPeriodEnd [] no2Post == ⟨2011, 12, 15⟩
#guard no2Post.conditionsMet
#guard postponementEffective [] no2Post ⟨2012, 1, 1⟩
#guard !postponementEffective [] no2Post ⟨2011, 12, 15⟩
#guard !postponementEffective [] no2PostObjected ⟨2012, 1, 1⟩
#guard postponementEffective [] no2PostLateObjection ⟨2012, 1, 1⟩
#guard !postponementEffective [] no2PostTooLong ⟨2012, 1, 1⟩
-- PM10 exemption: only until 11 June 2011, and only on a listed ground.
def pm10Exempt : Postponement :=
  { objective := .pm10Day, newDeadline := ⟨2011, 6, 11⟩, planEstablished := true,
    annexXVBInfo := true, showsConformity := true,
    pm10Ground := some .adverseClimaticConditions, allAppropriateMeasures := true,
    received := ⟨2009, 1, 30⟩ }
#guard pm10Exempt.conditionsMet
#guard !({ pm10Exempt with pm10Ground := none }).conditionsMet
#guard !({ pm10Exempt with newDeadline := ⟨2012, 1, 1⟩ }).withinPower
-- Art. 22(2) and (4): once the cut-off arrives, the Commission's past silence still
-- constitutes non-objection, but can no longer make an expired exemption effective.
#guard postponementEffective [] pm10Exempt ⟨2011, 6, 10⟩
#guard !postponementEffective [] pm10Exempt ⟨2011, 6, 11⟩
#guard deemedSatisfied [] pm10Exempt ⟨2025, 1, 1⟩
#guard !postponementEffective [] pm10Exempt ⟨2025, 1, 1⟩
#guard !postponementEffective [] no2Post ⟨2015, 1, 1⟩

-- C-336/16, paras. 109-115, and COM(2008) 403, para. 20: same 36 readings of 60 µg/m³.
-- With an effective daily exemption they give a different answer before and after the
-- cut-off. Each illustrative station-year is otherwise valid with no other excess days.
private def datesFrom (start : Date) (n : Nat) : List Date := (List.range n).map start.addDays
private def pm10Transition (points : List (List Nat)) (dates : List (List Date)) : ZoneYear :=
  { objective := .pm10Day, year := 2011, points := points, dailyDates := dates,
    postponedTo := some pm10Exempt.newDeadline }

private def beforeJune := datesFrom ⟨2011, 4, 1⟩ 36
private def fromJuly := datesFrom ⟨2011, 7, 1⟩ 36
private def elevatedDays := [List.replicate 36 60000]
#guard (pm10Transition elevatedDays [beforeJune]).pm10Breach .includingTemporaryMargin == some false
#guard (pm10Transition elevatedDays [fromJuly]).art13Breach == some true
#guard (pm10Transition elevatedDays [fromJuly]).pm10Breach .includingTemporaryMargin == some true
#guard (pm10Transition elevatedDays []).art13Breach == none
#guard (pm10Transition elevatedDays [List.replicate 36 ⟨2011, 7, 1⟩]).art13Breach == none
#guard (pm10Transition elevatedDays [datesFrom ⟨2010, 7, 1⟩ 36]).art13Breach == none
#guard (pm10Transition (elevatedDays ++ elevatedDays) [fromJuly]).art13Breach == some true
#guard (pm10Transition (elevatedDays ++ elevatedDays) [beforeJune]).art13Breach == none

-- 35 days at 76 before June plus one day of 60. Moving only the date of the
-- last reading from 10 June to 11 June creates the 36th countable day for this station.
private def mixedValues := [List.replicate 35 76000 ++ [60000]]
private def withLastDay (last : Date) := [datesFrom ⟨2011, 4, 1⟩ 35 ++ [last]]
#guard (pm10Transition mixedValues (withLastDay ⟨2011, 6, 10⟩)).pm10Breach .includingTemporaryMargin == some false
#guard (pm10Transition mixedValues (withLastDay ⟨2011, 6, 11⟩)).pm10Breach .includingTemporaryMargin == some true
#guard (pm10Transition mixedValues (withLastDay ⟨2011, 6, 11⟩)).art13Breach == some true
-- A breach confined to the temporary regime is recorded under the combined test alone.
#guard (pm10Transition [List.replicate 36 76000] [beforeJune]).art13Breach == some false
#guard (pm10Transition [List.replicate 36 76000] [beforeJune]).pm10Breach .includingTemporaryMargin == some true
#guard (pm10Transition [List.replicate 35 75000 ++ [50000]]
  (withLastDay ⟨2011, 6, 11⟩)).pm10Breach .includingTemporaryMargin == some false
-- Counts do not move between stations.
#guard (pm10Transition [List.replicate 18 76000, List.replicate 18 60000]
  [beforeJune.take 18, fromJuly.take 18]).pm10Breach .includingTemporaryMargin == some false

-- COM(2008) 403, para. 20: if the *annual* PM10 limit is covered by the exemption, 48
-- applies to the whole 2011 mean. From 2012 the annual limit is 40. A daily-only grant
-- does not alter the annual limit. Whole-year annual means need no dates for daily samples.
private def annualPM10 (year mean : Nat) (annualExemption : Option Date) : ZoneYear :=
  { objective := .pm10Year, year := year, points := [[mean]], postponedTo := annualExemption }
#guard (annualPM10 2011 48000 (some pm10Exempt.newDeadline)).pm10Breach .includingTemporaryMargin == some false
#guard (annualPM10 2011 49000 (some pm10Exempt.newDeadline)).pm10Breach .includingTemporaryMargin == some true
#guard (annualPM10 2011 49000 (some pm10Exempt.newDeadline)).art13Breach == some false
#guard (annualPM10 2011 44000 none).art13Breach == some true
#guard (annualPM10 2012 40000 (some pm10Exempt.newDeadline)).art13Breach == some false
#guard (annualPM10 2012 41000 (some pm10Exempt.newDeadline)).art13Breach == some true
-- No postponement for SO2.
#guard !({ no2Post with objective := .so2Day }).withinPower
-- Art. 22(3): NO2 annual at most 40 + 50 % during the postponement.
#guard art22_3Respected .no2Year [[59000], [45000]]
#guard !art22_3Respected .no2Year [[61000]]
-- C-404/13 point 1.
#guard failsArt22_1 true false
#guard !failsArt22_1 true true

-- Arts. 20 and 21: natural and sanding contributions.
def sandingDay : Reading := { measured := 62000, natural := 5000, sanding := 10000 }
#guard sandingDay.forCompliance == 57000
#guard sandingDay.forPlan == 47000

-- Annex II and Art. 5: classification.
#guard classify [true, true, false, true, false] [] == .aboveUpper
#guard classify [true, true, false, false, false] [true, true, true] == .betweenThresholds
-- Only the previous five years count.
#guard classify [true, true, false, false, false, true] [false] == .belowLower
#guard strictest [.belowLower, .betweenThresholds, .belowLower] == .betweenThresholds
#guard fixedMeasurementsMandatory .aboveUpper
#guard modellingAloneSuffices .belowLower
#guard (uat .no2Year).map Standard.value == some 32000
#guard (lat .noxVegetation).map Standard.value == some 19500
#guard (uat .so2Hour).isNone
#guard reviewDue ⟨2015, 3, 1⟩ ⟨2020, 2, 28⟩ false == false
#guard reviewDue ⟨2015, 3, 1⟩ ⟨2020, 3, 1⟩ false
#guard reviewDue ⟨2015, 3, 1⟩ ⟨2016, 1, 1⟩ true

-- Annex V Section A: 1,2 million inhabitants.
#guard minPointsDiffuse 1200000 .aboveUpper true == 6
#guard minPointsDiffuse 1200000 .aboveUpper false == 4
#guard minPointsDiffuse 1200000 .betweenThresholds false == 2
#guard minPointsDiffuse 249999 .aboveUpper false == 1
#guard minPointsDiffuse 250000 .aboveUpper false == 2
#guard minPointsDiffuse 8000000 .aboveUpper true == 15
#guard minPointsDiffuse 8000000 .belowLower true == 0
-- Art. 7(3): reduced by up to 50 %.
#guard reducedMinimum 7 == 4
#guard reducedMinimum 6 == 3
-- Annex V Sections B and C, Art. 6(5), Art. 10(3)(c).
#guard pm25ExposurePoints [1500000] [120000, 90000] == 2
#guard vegetationPoints 50000 .aboveUpper == 3
#guard vegetationPoints 50000 .betweenThresholds == 2
#guard ruralPm25Points 30000 == 1
#guard ruralPm25Points 250000 == 3
#guard ozoneMinPointsSupplemented 5000000 10000 == 3
#guard ozoneMinPointsSupplemented 100000 120000 == 3
#guard art3Tasks.length == 6

-- Annex XII and Arts. 19, 24, 25(4).
#guard alertExceeded .so2 [510000, 520000, 530000]
#guard !alertExceeded .so2 [510000, 490000, 520000, 530000]
#guard alertExceeded .no2 [300000, 410000, 420000, 405000]
#guard alertExceeded .ozone [245000]
#guard !alertExceeded .ozone [235000]
#guard ozoneInformationExceeded [185000]
#guard mustInformPublic [] [] [185000]
#guard !mustInformPublic [400000] [350000] [170000]
#guard shortTermPlan true false false false == .required
#guard shortTermPlan false true true false == .required
#guard shortTermPlan false true false true == .optional
#guard shortTermPlan false false false false == .notRequired
#guard borderInformationRequired true true

-- Annex XIV: AEI bands and targets.
#guard aei [21000, 22000, 23000] == 22000
#guard reductionTarget 22000 == .allMeasuresTo18
#guard reductionTarget 8500 == .percent 0
#guard reductionTarget 8501 == .percent 10
#guard reductionTarget 13000 == .percent 15
#guard reductionTarget 18000 == .percent 20
-- 15 µg/m3 in 2010: 15 % reduction, so at most 12,75 µg/m3 in 2020.
#guard reductionTargetMet 15000 12700 false
#guard !reductionTargetMet 15000 12800 false
#guard reductionTargetMet 15000 12800 true
#guard reductionTargetMet 24000 18000 false
#guard !reductionTargetMet 24000 18500 false
#guard exposureObligationMet 20000
#guard !exposureObligationMet 20001
#guard pm25TargetValue == 25000

-- Annex VII: ozone.
#guard aot40 [90000, 70000, 100000] == 30000
#guard aot40Estimate 10000000 1104 1000 == 11040000
-- 30, 20 and 24 days average 24,7: met; 30, 30, 20 average 26,7: not met.
#guard ozoneHealthTargetMet [30, 20, 24]
#guard !ozoneHealthTargetMet [30, 30, 20]
#guard ozoneHealthTargetMet [20]
#guard !ozoneHealthTargetMet []
#guard ozoneVegetationTargetMet [20000000, 17000000, 16000000]
#guard !ozoneVegetationTargetMet [10000000, 10000000]
#guard daysAbove120 [125000, 110000, 121000] == 2
#guard !ozoneHealthLtoMet [125000, 110000]
#guard ozoneHealthLtoMet [120000, 110000]
#guard ozoneVegetationLtoMet 6000000
#guard ozoneRegime false false == .aboveTarget
#guard ozoneRegime true false == .aboveLtoBelowTarget
#guard ozoneRegime true true == .ltoMet
#guard !ozoneFixedMeasurements [false, false, false, false, false, true]
#guard ozoneFixedMeasurements [false, true]

-- Art. 27(2).
#guard reportDeadline 2020 == ⟨2021, 9, 30⟩

end EuLaw.Environment.AirQuality
