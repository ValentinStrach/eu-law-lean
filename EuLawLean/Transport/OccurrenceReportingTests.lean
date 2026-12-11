import EuLawLean.Transport.OccurrenceReporting

/-!
# Regulation (EU) No 376/2014: concrete cases

Flights, persons and organisations are invented illustrations. No public holidays are assumed
unless stated.
-/

namespace EuLaw.Transport.OccurrenceReporting.Tests

open EuLaw.Time EuLaw.Transport.OccurrenceReporting

/-! ## Art. 24, Art. 16(13), Art. 18: dates -/

#guard inForce == ⟨2014, 5, 14⟩
-- Art. 24(3): implementing acts in force before 15 November 2015, so the fixed date governs.
#guard appliesFrom ⟨2015, 7, 1⟩ == ⟨2015, 11, 15⟩
-- Art. 24(3): a hypothetical later implementing act postpones application.
#guard appliesFrom ⟨2016, 1, 10⟩ == ⟨2016, 1, 10⟩
-- Arts. 22 and 23: the old rules on 14 November 2015, not on 15 November 2015.
#guard repealedRulesApply ⟨2015, 7, 1⟩ ⟨2015, 11, 14⟩
#guard !repealedRulesApply ⟨2015, 7, 1⟩ ⟨2015, 11, 15⟩
-- Art. 7(2): not before the risk classification acts are in force.
#guard !art7_2Applies none ⟨2026, 12, 11⟩
#guard art7_2Applies (some ⟨2020, 1, 1⟩) ⟨2026, 12, 11⟩
-- Art. 16(13): 15 May 2019, 2024, 2029.
#guard art16ReportDate 0 == ⟨2019, 5, 15⟩
#guard art16ReportDate 2 == ⟨2029, 5, 15⟩
-- Art. 18(2): the second five-year period of the delegation starts on 14 May 2019.
#guard delegationPeriodStart 1 == ⟨2019, 5, 14⟩
-- Art. 18(5): notified 3 March 2027, two months, or four if extended.
#guard objectionPeriodEnd ⟨2027, 3, 3⟩ false == ⟨2027, 5, 3⟩
#guard objectionPeriodEnd ⟨2027, 3, 3⟩ true == ⟨2027, 7, 3⟩
#guard riskSchemeDeadline < evaluationDeadline

/-! ## Art. 3(2): scope -/

/-- A 1 kg camera drone in the open category, near miss with nobody hurt: excluded. -/
def openDrone : Involvement := { unmanned := true }
/-- The same drone hits a pedestrian, who is seriously injured. -/
def openDroneInjury : Involvement := { openDrone with fatalOrSeriousInjury := true }
/-- The same drone in a near collision with a helicopter. -/
def openDroneHelicopter : Involvement := { openDrone with otherAircraftInvolved := true }
/-- A drone operated under a declaration (Art. 56(5) of Regulation 2018/1139). -/
def declaredDrone : Involvement := { unmanned := true, uasRoute := .declaration }
/-- An airliner on a scheduled flight. -/
def airliner : Involvement := {}
/-- A firefighting aircraft outside Regulation 2018/1139. -/
def stateAircraft : Involvement := { under2018_1139 := false }

#guard !inScope false openDrone
#guard inScope false openDroneInjury
#guard inScope false openDroneHelicopter
#guard inScope false declaredDrone
#guard inScope false airliner
#guard !inScope false stateAircraft
#guard inScope true stateAircraft
-- Assumption 5: the Member State extension does not reach the excluded drone.
#guard !inScope true openDrone

/-! ## Art. 4: mandatory reporting -/

/-- A runway excursion at landing, significant risk. -/
def runwayExcursion : Occurrence := { category := some .takeOffLanding, significantRisk := true }
/-- A minor galley defect, no significant risk. -/
def galleyDefect : Occurrence := { category := some .systemMalfunction, significantRisk := false }
/-- A hazard perceived by a passenger: a loose panel in the terminal near the apron. -/
def looseHazard : Occurrence := { category := none, significantRisk := true }

#guard runwayExcursion.mandatory
#guard !galleyDefect.mandatory
#guard !looseHazard.mandatory
#guard Category.groundHandling.group == .aerodrome
#guard Category.all.length == 18

/-- The captain of an aircraft registered in Ireland. -/
def captain : Reporter := { role := .pilotInCommand }
/-- The first officer while the captain is incapacitated. -/
def firstOfficer : Reporter := { role := .nextCrewMember, picUnable := true }
/-- The first officer while the captain can report. -/
def firstOfficerPicAble : Reporter := { role := .nextCrewMember }
/-- A ramp agent at an airport covered by Regulation 1008/2008. -/
def rampAgent : Reporter := { role := .groundHandling }
/-- A passenger. -/
def passenger : Reporter := { role := .other }

#guard captain.listed
#guard firstOfficer.listed
#guard !firstOfficerPicAble.listed
#guard rampAgent.listed
#guard !passenger.listed
#guard mandatoryChannels true == [.organisation, .agency]
#guard mandatoryChannels false == [.memberState, .agency]

/-- Art. 4(7): the captain becomes aware at 14:20 on 10 March 2027; the hour of awareness does not
    count, so the 72 hours end at 15:00 on 13 March 2027. -/
def aware : Nat := GDPR.Breach.minuteOf ⟨2027, 3, 10⟩ 14 20
#guard reporterDeadline aware == GDPR.Breach.minuteOf ⟨2027, 3, 13⟩ 15 0
#guard reporterCompliant aware (GDPR.Breach.minuteOf ⟨2027, 3, 13⟩ 14 59) false
#guard !reporterCompliant aware (GDPR.Breach.minuteOf ⟨2027, 3, 13⟩ 15 0) false
-- Exceptional circumstances: the captain is hospitalised after the excursion.
#guard reporterCompliant aware (GDPR.Breach.minuteOf ⟨2027, 3, 15⟩ 9 0) true

/-- Art. 4(8): the airline's safety office receives the report at 09:05 on 12 March 2027. -/
def orgAware : Nat := GDPR.Breach.minuteOf ⟨2027, 3, 12⟩ 9 5
#guard orgDeadline orgAware == GDPR.Breach.minuteOf ⟨2027, 3, 15⟩ 10 0
#guard orgWithinLimit orgAware (GDPR.Breach.minuteOf ⟨2027, 3, 15⟩ 9 30)
#guard !orgWithinLimit orgAware (GDPR.Breach.minuteOf ⟨2027, 3, 15⟩ 10 0)
-- Art. 4(9): an Agency-approved organisation reports to the Agency.
#guard orgRecipient true == .agency
#guard orgRecipient false == .competentAuthority

/-! ## Art. 5: voluntary reporting -/

#guard channelFor captain runwayExcursion == .mandatory
#guard channelFor captain galleyDefect == .voluntary
#guard channelFor passenger runwayExcursion == .voluntary
#guard channelFor rampAgent looseHazard == .voluntary
#guard voluntaryTransmission true true false == [.agency]
#guard voluntaryTransmission false true false == [.competentAuthority]
#guard voluntaryTransmission false false true == [.competentAuthority]
#guard voluntaryTransmission false false false == []

/-! ## Arts. 6 and 9: authorities and transfer to the Repository -/

#guard needsPointOfContact [.civilAviationAuthority, .safetyInvestigationAuthority]
#guard !needsPointOfContact [.civilAviationAuthority]
-- Art. 9(1): entered on Monday 4 January 2027, transferred by Wednesday 3 February 2027.
#guard repositoryTransferDue [] ⟨2027, 1, 4⟩ == (⟨2027, 2, 3⟩ : Date).toDays
-- Art. 13(9): stored on 9 April 2027, in the Repository by Wednesday 9 June 2027.
#guard analysisTransferDue [] ⟨2027, 4, 9⟩ == (⟨2027, 6, 9⟩ : Date).toDays

/-! ## Art. 13: follow-up -/

/-- Notified on Friday 12 March 2027 by the captain; the airline is not Agency-approved. -/
def excursionAnalysis : Analysis :=
  { agencyCertified := false, riskIdentified := true, notifiedOn := ⟨2027, 3, 12⟩ }
-- The 30 days end on Sunday 11 April 2027, so Monday 12 April 2027 (Reg 1182/71 Art. 3(4)).
#guard preliminaryDue [] excursionAnalysis == some (⟨2027, 4, 12⟩ : Date).toDays
-- Three months end on Saturday 12 June 2027, so Monday 14 June 2027.
#guard finalDueInPrinciple [] excursionAnalysis == some (⟨2027, 6, 14⟩ : Date).toDays
#guard followUpRecipient excursionAnalysis == some .competentAuthority
#guard followUpRecipient { excursionAnalysis with agencyCertified := true } == some .agency
#guard preliminaryDue [] { excursionAnalysis with riskIdentified := false } == none

/-- Hypothesis of `prelim_le_final`: three months last at least 30 days, for every day from
    1 January 2027 to 8 February 2031 (including 29 February 2028). -/
def base2027 : Nat := (⟨2027, 1, 1⟩ : Date).toDays
#guard (List.range 1500).all fun k =>
  let e := Date.ofDays (base2027 + k); e.toDays + 30 ≤ (e.addMonths 3).toDays

/-! ## Arts. 10 and 11, Annex II: dissemination -/

#guard pointOfContact true == .competentAuthority
#guard pointOfContact false == .commission
#guard accessRoute .regulatorOrSIA == .fullOnline
#guard accessRoute (.interested .manufacturer) == .requestToPointOfContact
-- C-451/22: a newspaper asking the national authority for occurrence details.
#guard accessRoute .publicOrMedia == .noRight

/-- An engine manufacturer asking about its own engines. -/
def engineMaker : Request := { party := .manufacturer, ownField := true }
/-- A university asking about all runway incursions in the Union. -/
def university : Request := { party := .research, ownField := false }
/-- The same, with a detailed written justification. -/
def universityJustified : Request := { university with writtenJustification := true }
/-- A pilot asking, on a personal basis, about another operator's incidents. -/
def curiousPilot : Request := { party := .pilot, ownField := false }
/-- A manufacturer asking about an ongoing investigation. -/
def ongoing : Request := { engineMaker with ongoingInvestigation := true }

#guard maxForm engineMaker == .nonAggregated
#guard maxForm university == .aggregatedOrAnonymised
#guard maxForm universityJustified == .nonAggregated
#guard maxForm curiousPilot == .refused
#guard maxForm ongoing == .refused
#guard generalDecisionAllowed .operator true false true
#guard !generalDecisionAllowed .operator true true true
#guard !generalDecisionAllowed .pilot true false true

/-! ## Art. 15 -/

#guard usePermitted .safety
#guard !usePermitted .blameOrLiability
#guard !usePermitted .other

/-! ## Art. 16: just culture -/

/-- A controller who inadvertently cleared two aircraft onto converging levels and reported it. -/
def inadvertent : Conduct := {}
/-- A mechanic who signed off a task knowingly not done. -/
def wilful : Conduct := { wilfulMisconduct := true }
/-- A pilot who departed with known contaminated wings, ignoring de-icing, causing damage. -/
def reckless : Conduct :=
  { manifestDisregard := true, profoundFailure := true, foreseeableDamage := true }
/-- Manifest disregard that seriously compromised safety, without profound professional failure. -/
def disregardOnly : Conduct := { manifestDisregard := true, compromisesSafety := true }

#guard !inadvertent.excepted
#guard wilful.excepted
#guard reckless.excepted
-- Assumption 10: the two readings of Art. 16(10)(b) differ here.
#guard !disregardOnly.grossDisregard
#guard disregardOnly.grossDisregardAlt

/-- Art. 16(9): the controller as an employee. -/
def controller : Worker := { conduct := inadvertent }
/-- Art. 16(9): the mechanic as an employee. -/
def mechanic : Worker := { conduct := wilful }
#guard prejudiceBarred controller true
#guard !prejudiceBarred mechanic true
-- Art. 16(9): the employer learned of the matter otherwise than from the report.
#guard !prejudiceBarred controller false

/-- Art. 16(6): the controller's slip, known only from the report. -/
def slip : Infringement := { unpremeditated := true, knownOnlyFromReport := true }
/-- Art. 16(6) and 16(10)(b): the reckless departure, known only from the report. -/
def recklessInfringement : Infringement :=
  { unpremeditated := true, knownOnlyFromReport := true, conduct := reckless }
#guard noProceedings {} slip
#guard !noProceedings {} recklessInfringement
-- Art. 16(6), second subparagraph: a Member State applying the bar without the exceptions.
#guard noProceedings { proceedingsBarWithoutExceptions := true } recklessInfringement
-- "Without prejudice to applicable national criminal law".
#guard !noProceedings {} { slip with criminalLawRequiresProceedings := true }

#guard useBarred {} .disciplinary inadvertent
#guard !useBarred {} .disciplinary reckless
#guard !useBarred {} .criminal inadvertent
#guard useBarred { useBarCivilCriminal := true } .criminal inadvertent

#guard personalDetailsAccess false true
#guard !personalDetailsAccess false false
#guard !databaseRecordAllowed true

end EuLaw.Transport.OccurrenceReporting.Tests
