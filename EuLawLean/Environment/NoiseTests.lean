import EuLawLean.Environment.Noise

/-! Tests for Directive 2002/49/EC (Environmental Noise Directive), consolidated
02002L0049-20210729. -/

namespace EuLaw.Environment.Noise

open EuLaw.Time

-- Arts. 1(2), 4(2), 5(4), 10(1), 14(1) and 15: dates.
#guard entryIntoForce == ⟨2002, 7, 18⟩
#guard transpositionDeadline == ⟨2004, 7, 18⟩
#guard sourceMeasuresReport == ⟨2004, 1, 18⟩
#guard competentAuthoritiesInfo == limitValuesInfo

-- Arts. 2 and 3(a): road traffic outdoors is covered; neighbours and natural sound are not.
def roadSound : Sound := ⟨.roadTraffic, true, true⟩
def neighbourSound : Sound := ⟨.neighbours, true, true⟩
def birdsong : Sound := ⟨.natural, true, true⟩
def cabinNoise : Sound := ⟨.insideTransport, false, true⟩
#guard roadSound.covered
#guard !neighbourSound.covered
#guard !birdsong.covered
#guard !cabinNoise.covered

-- Annex I(1): energies; +10 dB is an exact factor 10.
-- Lden tests use the illustrative penalties 5 dB and 10 dB (not read: the formula is an image).
#guard energy 60 == 1000000 * 10 ^ 6
#guard energy 63 == 10 * energy 53
#guard energy 65 == 3162278 * 10 ^ 6

-- Annex I(1): Lday 60, Levening 55, Lnight 50 dB weigh equally: Lden 60 dB.
#guard lden .standard .illustrative 60 55 50 == 60
#guard ldenAtLeast .standard .illustrative 60 55 50 60
#guard !ldenAtLeast .standard .illustrative 60 55 50 61
-- A busy road: Lday 65, Levening 62, Lnight 57 dB gives Lden of about 66,1 dB.
#guard lden .standard .illustrative 65 62 57 == 66
-- Daytime noise only: Lday 60 dB gives Lden of about 57,0 dB, floor 56.
#guard lden .standard .illustrative 60 0 0 == 56
-- Night noise only: Lnight 50 dB gives Lden of about 55,2 dB.
#guard lden .standard .illustrative 0 0 50 == 55
-- A quiet evening does not pull Lden below Lday minus 4 dB.
#guard ldenAtLeast .standard .illustrative 70 30 30 66

-- Annex I(1): periods.
#guard Periods.standard.allowed
#guard (⟨13, 3, 8⟩ : Periods).allowed
#guard (⟨12, 2, 10⟩ : Periods).allowed
#guard (⟨14, 2, 8⟩ : Periods).allowed
#guard !(⟨12, 1, 11⟩ : Periods).allowed
#guard !(⟨11, 5, 8⟩ : Periods).allowed
#guard !(⟨12, 4, 9⟩ : Periods).allowed
#guard lden ⟨13, 3, 8⟩ .illustrative 60 55 50 == 60
-- Default 07.00 to 19.00, 19.00 to 23.00, 23.00 to 07.00.
#guard timeOfDay .standard 7 7 == .day
#guard timeOfDay .standard 7 18 == .day
#guard timeOfDay .standard 7 19 == .evening
#guard timeOfDay .standard 7 22 == .evening
#guard timeOfDay .standard 7 23 == .night
#guard timeOfDay .standard 7 0 == .night
#guard timeOfDay .standard 7 6 == .night
-- A Member State moving one evening hour to the day.
#guard timeOfDay ⟨13, 3, 8⟩ 7 19 == .day
#guard timeOfDay ⟨13, 3, 8⟩ 7 20 == .evening
-- Day starting at 06.00.
#guard timeOfDay .standard 6 6 == .day
#guard timeOfDay .standard 6 22 == .night

-- Annex I(1): assessment heights in centimetres.
#guard heightAllowed .strategicComputation 400
#guard heightAllowed .strategicComputation 380
#guard heightAllowed .strategicComputation 420
#guard !heightAllowed .strategicComputation 370
#guard !heightAllowed .strategicComputation 421
#guard heightAllowed .strategicMeasurement 150
#guard !heightAllowed .strategicMeasurement 149
#guard incidentLevel 68 == 65

-- Annex I(3): examples of special cases.
#guard operatesSmallProportion 2 12
#guard !operatesSmallProportion 3 12
#guard fewEvents 6 8
#guard !fewEvents 8 8

-- Art. 5(1) to (3).
#guard !otherIndicatorsAllowed .strategicMapping
#guard otherIndicatorsAllowed .noiseZoning
#guard nationalDataUsable false ⟨2004, 6, 30⟩ ⟨2007, 6, 30⟩
#guard !nationalDataUsable false ⟨2004, 6, 29⟩ ⟨2007, 6, 30⟩
#guard !nationalDataUsable true ⟨2006, 6, 30⟩ ⟨2007, 6, 30⟩

-- Art. 3(k), (n), (o), (p): strict thresholds.
def city : Candidate := ⟨.agglomeration, 2000000, true⟩
def town : Candidate := ⟨.agglomeration, 150000, true⟩
def smallTown : Candidate := ⟨.agglomeration, 100000, true⟩
def motorway : Candidate := ⟨.road, 8000000, true⟩
def regionalRoad : Candidate := ⟨.road, 3500000, true⟩
def undesignatedRoad : Candidate := ⟨.road, 3500000, false⟩
def mainLine : Candidate := ⟨.railway, 45000, true⟩
def hub : Candidate := ⟨.airport, airportMovements 26000 26000 1500, true⟩
def flyingSchoolField : Candidate := ⟨.airport, airportMovements 26000 26000 2500, true⟩
#guard city.isMajor
#guard town.isMajor
#guard !smallTown.isMajor
#guard (⟨.agglomeration, 100001, true⟩ : Candidate).isMajor
#guard regionalRoad.isMajor
#guard !undesignatedRoad.isMajor
#guard !(⟨.road, 3000000, true⟩ : Candidate).isMajor
#guard mainLine.isMajor
#guard !(⟨.railway, 30000, true⟩ : Candidate).isMajor
#guard hub.size == 50500
#guard hub.isMajor
-- Training flights on light aircraft do not count: 49 500 movements.
#guard !flyingSchoolField.isMajor

-- Art. 7(1) and (2): first stage 2007, second stage from 2012.
#guard mapRequired 0 city
#guard !mapRequired 0 town
#guard mapRequired 1 town
#guard mapRequired 3 town
#guard mapRequired 0 motorway
#guard !mapRequired 0 regionalRoad
#guard mapRequired 1 regionalRoad
#guard !mapRequired 0 mainLine
#guard mapRequired 1 mainLine
#guard mapRequired 0 hub
#guard !mapRequired 1 hub
#guard !mapRequired 1 smallTown
#guard (⟨.road, 6000000, true⟩ : Candidate) |> mapRequired 0 |> not
#guard (⟨.road, 6000001, true⟩ : Candidate) |> mapRequired 0
-- Art. 8(1) and (2); C-683/20: Art. 8(2) plans for major roads and railways.
#guard planRequired 1 regionalRoad
#guard planRequired 1 mainLine
#guard !planRequired 0 mainLine
#guard planRequired 0 hub

-- Art. 7: mapping rounds and reference years.
#guard mapDeadline 0 == ⟨2007, 6, 30⟩
#guard mapDeadline 1 == ⟨2012, 6, 30⟩
#guard mapDeadline 3 == ⟨2022, 6, 30⟩
#guard mapDeadline 4 == ⟨2027, 6, 30⟩
#guard mapReferenceYear 0 == 2006
#guard mapReferenceYear 3 == 2021
#guard firstStageListDeadline 0 == ⟨2005, 6, 30⟩
#guard firstStageListDeadline 1 == ⟨2010, 6, 30⟩
#guard fullListDeadline == ⟨2008, 12, 31⟩
#guard mapReviewDue ⟨2012, 6, 30⟩ == ⟨2017, 6, 30⟩
#guard mapReviewDue ⟨2016, 2, 29⟩ == ⟨2021, 2, 28⟩

-- Art. 8: plans come 384 and 383 days after the mapping deadlines, not one year.
#guard planDeadline 0 == some ⟨2008, 7, 18⟩
#guard planDeadline 1 == some ⟨2013, 7, 18⟩
#guard planDeadline 2 == none
#guard (⟨2008, 7, 18⟩ : Date).toDays - (mapDeadline 0).toDays == 384
#guard (⟨2013, 7, 18⟩ : Date).toDays - (mapDeadline 1).toDays == 383

-- Art. 8(5): five-year reviews and the 2023 postponement.
#guard planReviewDue ⟨2013, 7, 18⟩ == ⟨2018, 7, 18⟩
#guard planReviewDue ⟨2018, 7, 18⟩ == ⟨2024, 7, 18⟩
#guard planReviewDue ⟨2018, 1, 1⟩ == ⟨2024, 7, 18⟩
#guard planReviewDue ⟨2017, 12, 31⟩ == ⟨2022, 12, 31⟩
#guard planReviewDue ⟨2019, 3, 1⟩ == ⟨2024, 3, 1⟩
#guard !planReviewRequired false ⟨2018, 7, 18⟩ ⟨2023, 12, 31⟩
#guard planReviewRequired false ⟨2018, 7, 18⟩ ⟨2024, 7, 18⟩
#guard planReviewRequired true ⟨2018, 7, 18⟩ ⟨2019, 1, 1⟩

-- Art. 8(7) and Annex V.
def fullParticipation : Participation := ⟨true, true, true, true, true⟩
def lateConsultation : Participation := ⟨true, false, true, true, true⟩
#guard fullParticipation.compliant
#guard !lateConsultation.compliant
#guard PlanElement.all.length == 12
#guard meetsAnnexV true PlanElement.all
#guard meetsAnnexV false (PlanElement.all.filter (· != .financialInformation))
#guard !meetsAnnexV true (PlanElement.all.filter (· != .financialInformation))
#guard !meetsAnnexV false (PlanElement.all.filter (· != .consultationRecord))

-- Annex IV(8): separate maps for agglomerations.
#guard agglomerationMapsComplete [.roadTraffic, .railTraffic, .airTraffic, .industrialSite]
#guard !agglomerationMapsComplete [.roadTraffic, .railTraffic, .airTraffic]

-- Art. 9.
#guard (⟨true, true, true, true, true, true⟩ : PublicInformation).compliant
#guard !(⟨true, true, true, true, true, false⟩ : PublicInformation).compliant

-- Art. 10(2): six months, with Regulation 1182/71.
-- 30 December 2012 is a Sunday: the 2012 map data are due on Monday 31 December.
#guard mapReportDeadline [] 1 == ⟨2012, 12, 31⟩
#guard mapReportDeadline [] 3 == ⟨2022, 12, 30⟩
-- 30 December 2017 is a Saturday; with 1 January 2018 a holiday, Tuesday 2 January.
#guard mapReportDeadline [⟨2018, 1, 1⟩] 2 == ⟨2018, 1, 2⟩
#guard reportDeadline [] ⟨2008, 7, 18⟩ == ⟨2009, 1, 19⟩
#guard reportDeadline [] ⟨2013, 7, 18⟩ == ⟨2014, 1, 20⟩
#guard reportDeadline [] postponedReview == ⟨2025, 1, 20⟩
#guard reportValid true false false
#guard !reportValid false false false
#guard !reportValid true true false
#guard reportValid true true true

-- Annex VI: bands, rounding, quiet facade, summaries.
#guard ldenBand 54 == 0
#guard ldenBand 55 == 1
#guard ldenBand 59 == 1
#guard ldenBand 60 == 2
#guard ldenBand 74 == 4
#guard ldenBand 75 == 5
#guard ldenBand 90 == 5
#guard lnightBand 44 == 0
#guard lnightBand 49 == 1
#guard lnightBand 50 == 2
#guard lnightBand 69 == 5
#guard lnightBand 70 == 6
#guard lnight45Optional ⟨2009, 7, 17⟩
#guard !lnight45Optional ⟨2009, 7, 18⟩
#guard roundHundreds 5150 == 52
#guard roundHundreds 5249 == 52
#guard roundHundreds 5250 == 53
#guard roundHundreds 49 == 0
#guard roundHundreds 50 == 1
#guard roundHundreds 149 == 1
#guard quietFacade 44 65
#guard !quietFacade 45 65
#guard summaryLengthOk 10
#guard !summaryLengthOk 11
#guard agglomerationContours == [60, 65, 70, 75]
#guard areaThresholds == [55, 65, 75]
#guard !countedForInfrastructure true false
#guard countedForInfrastructure true true
#guard countedForInfrastructure false false

-- Arts. 10(4) and 11.
#guard summaryReportDue 0 == ⟨2009, 7, 18⟩
#guard summaryReportDue 3 == ⟨2024, 7, 18⟩
#guard implementationReportDue 0 == ⟨2009, 7, 18⟩

-- Arts. 6, 12 and 12a.
#guard amendableByDelegatedAct .annexI_3
#guard amendableByDelegatedAct .annexII
#guard !amendableByDelegatedAct .annexI_1
#guard !amendableByDelegatedAct .annexVI
#guard delegationStart.addMonths 60 == delegationPeriodEnd 0
#guard (delegationPeriodEnd 0).addMonths 60 == delegationPeriodEnd 1
#guard (delegationReportDue 0).addMonths 9 == delegationPeriodEnd 0
#guard (oppositionDeadline 1).addMonths 3 == delegationPeriodEnd 1
-- 10 May 2026 is a Sunday: the objection period ends on Monday 11 May.
#guard objectionPeriodEnd [] ⟨2026, 3, 10⟩ false == ⟨2026, 5, 11⟩
#guard objectionPeriodEnd [] ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

end EuLaw.Environment.Noise
