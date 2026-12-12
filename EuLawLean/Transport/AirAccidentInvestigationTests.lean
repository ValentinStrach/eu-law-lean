import EuLawLean.Transport.AirAccidentInvestigation

/-!
# Regulation (EU) No 996/2010: concrete cases

Aircraft, occurrences and dates are realistic illustrations; masses in kg, times in minutes on a
common time scale, holidays from `Reg1182_71.christmas2025` where relevant.
-/

namespace EuLaw.Transport.AirAccidentInvestigationTests

open EuLaw.Time
open EuLaw.Transport.AirAccidentInvestigation

/-! ## Arts. 24 to 26: dates -/

-- Art. 26: published 12 November 2010, in force 2 December 2010.
#guard inForce == ⟨2010, 12, 2⟩
-- Art. 25: Directive 94/56/EC is repealed from that day, not the day before.
#guard directive94_56Repealed ⟨2010, 12, 2⟩
#guard !directive94_56Repealed ⟨2010, 12, 1⟩

/-! ## Art. 2: injuries and classification -/

-- Art. 2(5): death on day 30 is a fatal injury, death on day 31 is not.
#guard Injury.fatal { deathAfterDays := some 30 }
#guard !Injury.fatal { deathAfterDays := some 31 }
-- Art. 2(17)(a): 49 hours in hospital from day 2 is serious; 48 hours is not; from day 8 is not.
#guard Injury.serious { hospitalHours := 49, hospitalStartDays := 2 }
#guard !Injury.serious { hospitalHours := 48, hospitalStartDays := 0 }
#guard !Injury.serious { hospitalHours := 72, hospitalStartDays := 8 }
-- Art. 2(17)(e): first degree burns over 6 % of the body are serious; over exactly 5 % they are
-- not ("more than 5 %").
#guard Injury.serious { burnSurfaceBp := 600 }
#guard !Injury.serious { burnSurfaceBp := 500 }

/-- Art. 2(1)(a), 2(17)(b): a passenger with a fractured femur after a hard landing. -/
def femur : Casualty := { injury := { qualifyingFracture := true }, cause := .inAircraft }
/-- Art. 2(1)(a): a passenger with a fatal heart attack in flight (natural causes). -/
def heartAttack : Casualty := { injury := { deathAfterDays := some 0 }, cause := .naturalCauses }
/-- Art. 2(1)(a): a stowaway in the wheel well. -/
def stowaway : Casualty :=
  { injury := { deathAfterDays := some 0 }, cause := .inAircraft, stowawayOutside := true }

/-- Art. 2(1)(a): a hard landing with the fractured passenger. -/
def hardLanding : Occurrence := { casualties := [femur] }
/-- Art. 2(1)(a): the in-flight heart attack, nothing else. -/
def medicalDeath : Occurrence := { casualties := [heartAttack], affectsSafety := false }
/-- Art. 2(1)(a): the stowaway found dead on arrival. -/
def wheelWell : Occurrence := { casualties := [stowaway] }
/-- Art. 2(1)(b): a bird strike denting the radome. -/
def birdStrike : Occurrence := { damage := .excludedMinor, affectsSafety := true }
/-- Art. 2(1)(b): a tail strike damaging the rear pressure bulkhead. -/
def tailStrike : Occurrence := { damage := .substantial }
/-- Art. 2(16) and Annex: a near collision requiring an avoidance manoeuvre. -/
def nearMiss : Occurrence := { highProbability := true, affectsSafety := true }
/-- Art. 2(1): a fire in a hangar during maintenance, outside the operation window. -/
def hangarFire : Occurrence := { inOperation := false, damage := .substantial, affectsSafety := true }

-- Art. 2(1)(a): an onboard fracture makes an accident.
#guard classify hardLanding == .accident
-- Art. 2(1)(a): natural causes and stowaways are excepted.
#guard classify medicalDeath == .other
#guard classify wheelWell == .other
-- Art. 2(1)(b): a bird strike with minor damage is not an accident, but an incident.
#guard classify birdStrike == .incident
#guard classify tailStrike == .accident
-- Art. 2(16): an airprox requiring avoidance is a serious incident.
#guard classify nearMiss == .seriousIncident
-- Art. 2(1): a fire in the hangar outside the operation window is not an accident.
#guard classify hangarFire == .incident
-- Annex: 16 examples.
#guard AnnexExample.all.length == 16

/-! ## Art. 3: scope -/

-- Art. 3(1)(a): an accident in France.
#guard inScope .accident { inMemberState := true }
-- Art. 3(1)(b): a Union airline accident in the high seas area of a third State not investigated
-- by that State.
#guard inScope .accident { unionAircraft := true }
#guard !inScope .accident { unionAircraft := true, investigatedElsewhere := true }
-- Art. 3(1)(c): the State of Design is a Member State (e.g. an Airbus accident abroad).
#guard inScope .accident { investigatedElsewhere := true, memberStateRoles := [.design, .manufacture] }
-- Art. 3(3): a police helicopter, unless the Member State opts in.
#guard !inScope .accident { inMemberState := true, stateService := true }
#guard inScope .accident { inMemberState := true, stateService := true, stateServiceOptIn := true }
-- Art. 3(1): an incident that is not serious is out of scope.
#guard !inScope .incident { inMemberState := true }

/-! ## Art. 4: the authority -/

#guard Authority.compliant {}
-- Art. 4(2): an authority within the licensing department of the civil aviation authority.
#guard !Authority.compliant { dependentOn := [.licensing] }
-- Art. 4(3): an authority that takes ministerial instructions.
#guard !Authority.compliant { takesInstructions := true }

/-! ## Art. 5: obligation to investigate -/

/-- Art. 5(1): an A320 (78 000 kg) runway excursion in Spain. -/
def a320 : Case := { mtomKg := 78000 }
/-- Art. 5(5): a Cessna 172 (1 157 kg) forced landing in a field in Belgium, nobody injured. -/
def c172 : Case := { mtomKg := 1157 }
/-- Art. 5(5): the same with a seriously injured pilot. -/
def c172Injured : Case := { mtomKg := 1157, fatalOrSeriousInjury := true }
/-- Art. 5(5): a King Air 200 (5 670 kg), no injuries. -/
def kingAir : Case := { mtomKg := 5670 }
/-- Art. 5(5): a light twin of exactly 2 250 kg, no injuries. -/
def boundary : Case := { mtomKg := 2250 }
/-- Art. 5(5): 2 251 kg, just above the threshold. -/
def boundaryPlus : Case := { mtomKg := 2251 }
/-- Art. 5(5): a drone needing neither certificate nor declaration under Art. 56(1) and (5) of
    Regulation 2018/1139. -/
def openDrone : Case := { unmanned := true }
/-- Art. 5(5): a drone operated under a declaration (Art. 56(5) of Regulation 2018/1139). -/
def declaredDrone : Case := { unmanned := true, uasRoute := .declaration }
/-- Art. 5(2): an aircraft registered in Ireland lost over the ocean, location not established. -/
def lostOverOcean : Case := { location := .undetermined, registeredInMemberState := true, mtomKg := 40000 }
/-- Art. 5(2): a third-country registered aircraft lost over the ocean. -/
def lostForeign : Case := { location := .undetermined, mtomKg := 40000 }
/-- An Annex I aircraft (vintage glider) outside Regulation 2018/1139. -/
def annexIGlider : Case := { under2018_1139 := false, mtomKg := 300 }

#guard duty .accident a320 == .mandatory
#guard duty .seriousIncident a320 == .mandatory
#guard duty .accident c172 == .mayDecline
#guard duty .accident c172Injured == .mandatory
#guard duty .accident kingAir == .mandatory
-- Art. 5(5): "less than or equal to 2 250 kg".
#guard duty .accident boundary == .mayDecline
#guard duty .accident boundaryPlus == .mandatory
#guard duty .accident openDrone == .mayDecline
#guard duty .accident declaredDrone == .mandatory
-- Art. 5(2): the State of Registry investigates.
#guard duty .accident lostOverOcean == .mandatory
#guard !lostOverOcean.investigatedByStateOfOccurrence
#guard duty .accident lostForeign == .notUnderArt5
-- Art. 5(4): incidents and other aircraft are discretionary.
#guard duty .incident a320 == .discretionary
#guard duty .accident annexIGlider == .discretionary
/-- Third-country occurrence of a Union aircraft: Art. 3(1)(b) and the standards, not Art. 5. -/
def abroad : Case := { location := .thirdCountry, mtomKg := 78000 }
#guard duty .accident abroad == .notUnderArt5

/-! ## Arts. 7 to 10 -/

-- Art. 7(1): a chairman chosen on 1 March 2026 serves until 1 March 2029.
#guard chairmanTermEnd ⟨2026, 3, 1⟩ == ⟨2029, 3, 1⟩
-- Art. 8(1): EASA advises the investigator-in-charge, or the accredited representative abroad.
#guard art8Invitation false true false == some .adviserToInvestigatorInCharge
#guard art8Invitation false false true == some .adviserToAccreditedRepresentative
#guard art8Invitation true true false == none
-- Art. 8(2)(d), (e): no cockpit voice read-outs, no work on causes.
#guard !Activity.cockpitVoiceOrImageReadOut.art8Entitled
#guard !Activity.causesOrRecommendations.art8Entitled
#guard Activity.flightDataReadOut.art8Entitled
-- Art. 9(1): the operator who knows of a serious incident notifies; a passenger is not a person
-- involved.
#guard mustNotify (some .operator) true .seriousIncident
#guard !mustNotify none true .accident
#guard art9_2Notifiees.length == 5
-- Art. 10(1): the State of Design states its intention; a State only providing facilities not.
#guard StateRole.design.mustStateIntention
#guard !StateRole.providingAssistance.mustStateIntention

/-! ## Arts. 12 and 13 -/

-- Art. 12(1): request on Monday 1 December 2025; 2 weeks end Monday 15 December 2025.
#guard Date.ofDays (judicialAgreementLimit [] ⟨2025, 12, 1⟩) == ⟨2025, 12, 15⟩
#guard mayExamineWithoutAgreement [] ⟨2025, 12, 1⟩ ⟨2025, 12, 16⟩ false false
#guard !mayExamineWithoutAgreement [] ⟨2025, 12, 1⟩ ⟨2025, 12, 15⟩ false false
#guard !mayExamineWithoutAgreement [] ⟨2025, 12, 1⟩ ⟨2025, 12, 20⟩ true false
-- Request on Thursday 11 December 2025: the 2 weeks end on Christmas Day, so Monday 29 December.
#guard Date.ofDays (judicialAgreementLimit Reg1182_71.christmas2025 ⟨2025, 12, 11⟩) == ⟨2025, 12, 29⟩
-- Art. 13(2): firefighters may move the wreckage for safety reasons.
#guard maySiteBeModified true false false
#guard !maySiteBeModified false false false

/-! ## Arts. 14 and 15 -/

-- Art. 14(1)(g): a cockpit voice recording sought by a prosecutor needs a disclosure decision.
#guard !mayUse .cockpitVoiceAndImage .other false false false
#guard mayUse .cockpitVoiceAndImage .other false false true
-- Art. 14(2)(b): ATC recordings may be used for a safety study.
#guard mayUse .atcRecordings .safetyImprovement false false false
#guard !mayUse .atcRecordings .other false false false
-- Art. 14(2), second subparagraph: flight data for maintenance, or de-identified for anything.
#guard mayUse .flightDataRecorder .airworthinessOrMaintenance false false false
#guard !mayUse .flightDataRecorder .other false false false
#guard mayUse .flightDataRecorder .other false true false
-- Art. 14(2)(c): covering letters are protected only on request.
#guard mayUse .coveringLetters .other false false false
#guard !mayUse .coveringLetters .other true false false
-- Art. 15(3): factual information goes to EASA, witness statements do not.
#guard releasableToAuthorities none false
#guard !releasableToAuthorities (some .statements) false
#guard releasableToAuthorities (some .flightDataRecorder) false
#guard !releasableToAuthorities none true
-- Art. 15(5): families informed on 10 March, publication on 12 March.
#guard forwardedFirst (some ⟨2026, 3, 10⟩) ⟨2026, 3, 12⟩
#guard !forwardedFirst (some ⟨2026, 3, 13⟩) ⟨2026, 3, 12⟩

/-! ## Art. 16: reports and interim statements -/

/-- Art. 16(6), (7): an accident on Thursday 12 June 2025. -/
def occ : Date := ⟨2025, 6, 12⟩
#guard anniversary occ 1 == ⟨2026, 6, 12⟩
#guard anniversary occ 2 == ⟨2027, 6, 12⟩
-- Art. 16(6): 12 June 2026 is a Friday, so the 12 months end that day.
#guard Date.ofDays (finalReportTarget [] occ) == ⟨2026, 6, 12⟩
-- Art. 16(7): the second anniversary, Saturday 12 June 2027, moves to Monday 14 June 2027.
#guard Date.ofDays (statementDeadline [] occ 2) == ⟨2027, 6, 14⟩
-- Final report published on 1 May 2026: no interim statement.
#guard !interimRequired [] occ (some ⟨2026, 5, 1⟩) 1
-- Final report published on 30 September 2027: statements due on both anniversaries.
#guard interimRequired [] occ (some ⟨2027, 9, 30⟩) 1
#guard interimRequired [] occ (some ⟨2027, 9, 30⟩) 2
#guard !interimRequired [] occ (some ⟨2027, 9, 30⟩) 3
#guard interimCompliant [] occ (some ⟨2027, 9, 30⟩) [⟨2026, 6, 12⟩, ⟨2027, 6, 14⟩] 3
-- Only one statement: the second anniversary is missed.
#guard !interimCompliant [] occ (some ⟨2027, 9, 30⟩) [⟨2026, 6, 12⟩] 3
-- A statement one day after the anniversary is late.
#guard !interimCompliant [] occ none [⟨2026, 6, 13⟩] 1

/-- Art. 16(6), (7): an accident on Friday 13 June 2025; the anniversary is a Saturday. -/
def occSat : Date := ⟨2025, 6, 13⟩
-- The 12 months end on Monday 15 June 2026: a report that day needs no statement, a day later
-- it does.
#guard Date.ofDays (finalReportTarget [] occSat) == ⟨2026, 6, 15⟩
#guard !interimRequired [] occSat (some ⟨2026, 6, 15⟩) 1
#guard interimRequired [] occSat (some ⟨2026, 6, 16⟩) 1
-- Art. 16(8)(c): report online, so only a notification to the Commission and EASA.
#guard commissionTransmission true == .notification
#guard commissionTransmission false == .copy

/-! ## Art. 18: safety recommendations -/

-- Letter received Monday 2 March 2026: 90 days end Sunday 31 May, so Monday 1 June 2026.
#guard Date.ofDays (replyDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 6, 1⟩
#guard replyOnTime [] ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩
#guard !replyOnTime [] ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩
-- Reply received 1 June 2026: 60 days end Friday 31 July 2026.
#guard Date.ofDays (assessmentDeadline [] ⟨2026, 6, 1⟩) == ⟨2026, 7, 31⟩
-- Art. 18(2): disagreement with no action needs a justification.
#guard justificationRequired false true
#guard !justificationRequired true true

/-! ## Art. 20: passenger lists -/

-- A Union airline's flight to the Union, a third-country airline's flight leaving the Union.
#guard art20Applies .union false true
#guard art20Applies .thirdCountry true false
#guard !art20Applies .thirdCountry false true
-- Notified at 14:37 (minute 877): deadline at 17:00 (minute 1020).
#guard passengerListDeadline 877 == 1020
#guard passengerListOnTime 877 1019
#guard !passengerListOnTime 877 1020
#guard listRecipients true == [.investigationAuthority, .relativesLiaisonAuthority, .medicalUnits]
-- Art. 20(3): emergency contacts not for marketing.
#guard !contactUseAllowed true false true
#guard contactUseAllowed true false false
-- Art. 20(4): no name before relatives are informed, and none if they object.
#guard !namePublishable false false
#guard !namePublishable true true
#guard namePublishable true false

/-! ## Art. 21: victims and relatives -/

#guard planDuty true true == .compulsory
#guard planDuty false true == .encouraged
#guard mayAppointReferencePerson false false true
#guard mayAppointExpert true true
#guard !mayAppointExpert true false
#guard (expertRights true).length == 5
#guard expertRights false == []

end EuLaw.Transport.AirAccidentInvestigationTests
