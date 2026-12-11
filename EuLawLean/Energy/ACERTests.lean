import EuLawLean.Energy.ACER

/-!
# ACER (Regulation 2019/942): tests

Worked cases for `ACER.lean`. Cases, parties and dates are invented. Holidays are empty unless
stated (weekends still count as non-working days under Art. 3(4) of Regulation 1182/71).
-/

namespace EuLaw.Energy.ACERTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.ACER

/-! ## Art. 47 and Art. 2 -/

#guard entryIntoForce == ⟨2019, 7, 4⟩
#guard publication.addDays 20 == entryIntoForce
-- REMIT decisions and TEN-E cost allocation decisions need no favourable opinion (Art. 24(2)).
#guard Basis.art12.isIndividualDecision && !Basis.art12.needsFavourableOpinion
#guard Basis.art11d.isIndividualDecision && !Basis.art11d.needsFavourableOpinion
-- Approving terms and conditions does need it.
#guard Basis.art5_2to4.isIndividualDecision && Basis.art5_2to4.needsFavourableOpinion
#guard !directorMayAdopt .art5_2to4 false && directorMayAdopt .art5_2to4 true
#guard directorMayAdopt .art12 false
-- An Art. 9(2) opinion is neither an individual decision nor subject to the favourable opinion.
#guard !Basis.art9_2.isIndividualDecision && !Basis.art9_2.needsFavourableOpinion
#guard !Basis.art12.borGuidance && Basis.art6_10.borGuidance

/-! ## Art. 3(2): information decisions -/

def infoOk : InfoDecision := ⟨true, true, true, false⟩
def infoRepeat : InfoDecision := ⟨true, true, true, true⟩
def infoNoLimit : InfoDecision := ⟨true, true, false, false⟩

#guard infoOk.binding
#guard !infoRepeat.binding
#guard !infoNoLimit.binding

/-! ## Art. 4(7), (8) -/

-- Reasoned opinion received Thursday 15 January 2026: the regulators have until 15 May 2026.
#guard art4_7Deadline [] ⟨2026, 1, 15⟩ == (⟨2026, 5, 15⟩ : Date).toDays
-- Non-compliance identified on 2 February 2026: remedy by Monday 4 May 2026.
#guard art4_8Deadline [] ⟨2026, 2, 2⟩ == (⟨2026, 5, 4⟩ : Date).toDays
#guard art4_8Recommendation [] ⟨2026, 2, 2⟩ (some ⟨2026, 6, 1⟩) true
#guard !art4_8Recommendation [] ⟨2026, 2, 2⟩ (some ⟨2026, 4, 20⟩) true
#guard art4_8Recommendation [] ⟨2026, 2, 2⟩ (some ⟨2026, 4, 20⟩) false
#guard art4_8Recommendation [] ⟨2026, 2, 2⟩ none true

/-! ## Art. 6(10): six-month fallback, extension, four-month cases -/

-- Case referred to the last regulator on Thursday 15 January 2026: six months end on Wednesday
-- 15 July 2026; an agreement on 16 July is late, unless the period was extended by three months.
#guard agreementDeadline [] ⟨2026, 1, 15⟩ false 0 == (⟨2026, 7, 15⟩ : Date).toDays
#guard deadlocked [] ⟨2026, 1, 15⟩ false 0 (some ⟨2026, 7, 16⟩) ⟨2026, 7, 16⟩
#guard !deadlocked [] ⟨2026, 1, 15⟩ false 3 (some ⟨2026, 7, 16⟩) ⟨2026, 7, 16⟩
#guard agreementDeadline [] ⟨2026, 1, 15⟩ false 3 == (⟨2026, 10, 15⟩ : Date).toDays
-- An extension of more than six months counts as six.
#guard agreementMonths false 9 == 12
-- Four-month cases (Art. 4(7)): no extension possible.
#guard agreementDeadline [] ⟨2026, 1, 15⟩ true 6 == (⟨2026, 5, 15⟩ : Date).toDays
-- No agreement yet: pending on 1 July 2026, deadlocked from 16 July 2026.
#guard !deadlocked [] ⟨2026, 1, 15⟩ false 0 none ⟨2026, 7, 1⟩
#guard !deadlocked [] ⟨2026, 1, 15⟩ false 0 none ⟨2026, 7, 15⟩
#guard deadlocked [] ⟨2026, 1, 15⟩ false 0 none ⟨2026, 7, 16⟩
#guard (CrossBorderCase.mk .legislativeAct 3 0 (deadlocked [] ⟨2026, 1, 15⟩ false 0 none ⟨2026, 7, 1⟩)).acerCompetent == false
#guard (CrossBorderCase.mk .legislativeAct 3 0 (deadlocked [] ⟨2026, 1, 15⟩ false 0 none ⟨2026, 7, 16⟩)).acerCompetent

def deadlock : CrossBorderCase := ⟨.legislativeAct, 3, 0, true⟩
def agreed : CrossBorderCase := ⟨.before2019, 3, 0, false⟩
def jointRequest : CrossBorderCase := ⟨.gasNetworkCodes, 3, 3, false⟩
def partialRequest : CrossBorderCase := ⟨.implementingAct, 3, 2, false⟩
def delegatedDeadlock : CrossBorderCase := ⟨.electricityDelegated, 5, 2, true⟩
def delegatedSixty : CrossBorderCase := ⟨.electricityDelegated, 5, 3, false⟩
def delegatedPair : CrossBorderCase := ⟨.electricityDelegated, 2, 1, false⟩
def single : CrossBorderCase := ⟨.legislativeAct, 1, 1, true⟩

#guard deadlock.acerCompetent
#guard !agreed.acerCompetent
#guard jointRequest.acerCompetent
#guard !partialRequest.acerCompetent
#guard !delegatedDeadlock.acerCompetent
#guard delegatedSixty.acerCompetent
#guard delegatedPair.acerCompetent
#guard !single.acerCompetent
-- 60 % thresholds.
#guard voluntaryRequest 5 3 && voluntaryRequest 10 6 && voluntaryRequest 2 1
#guard !voluntaryRequest 4 2 && !voluntaryRequest 9 5 && !voluntaryRequest 3 1

/-! ## Art. 6(12), 6(6), 6(7) -/

-- Referred to ACER on Monday 20 July 2026: decision by Wednesday 20 January 2027.
#guard acerDeadline [] ⟨2026, 7, 20⟩ false == (⟨2027, 1, 20⟩ : Date).toDays
#guard acerDeadline [] ⟨2026, 7, 20⟩ true == (⟨2026, 11, 20⟩ : Date).toDays
#guard art6_7Deadline [] ⟨2026, 3, 10⟩ == (⟨2026, 6, 10⟩ : Date).toDays
#guard art6_6Deadline [] ⟨2026, 3, 10⟩ == (⟨2026, 7, 10⟩ : Date).toDays

/-! ## Art. 5: terms and conditions or methodologies -/

def allRegs : TcmCase := ⟨.listed, .allRegulators, false, false, false⟩
def regional : TcmCase := ⟨.listed, .region, false, false, false⟩
def regionalImpact : TcmCase := ⟨.listed, .region, false, false, true⟩
def regionalStuck : TcmCase := ⟨.listed, .region, true, false, false⟩
def delegatedAgreed : TcmCase := ⟨.delegatedAfter2019, .allRegulators, false, false, false⟩
def delegatedStuck : TcmCase := ⟨.delegatedAfter2019, .region, true, false, false⟩

#guard allRegs.approver == .acer
#guard regional.approver == .regulators
#guard regionalImpact.approver == .acer
#guard regionalStuck.approver == .acer
#guard delegatedAgreed.approver == .regulators
#guard delegatedStuck.approver == .acer
-- Regional proposal submitted Friday 11 December 2026: notify ACER by Friday 18 December.
#guard art5_3NotificationDeadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 18⟩ : Date).toDays
-- Network code giving ACER six months from referral on 1 June 2026 (ends Tuesday 1 December).
#guard art5_6Deadline [] ⟨2026, 6, 1⟩ 6 == (⟨2026, 12, 1⟩ : Date).toDays

/-! ## Art. 11(d): TEN-E cost allocation (reused) -/

#guard costAllocationDeadline ⟨2026, 3, 2⟩ false == ⟨2026, 6, 2⟩
#guard costAllocationDeadline ⟨2026, 3, 2⟩ true == ⟨2026, 8, 2⟩

/-! ## Arts. 16 to 18 and 22: bodies and votes -/

#guard seat == "Ljubljana, Slovenia" && representative == .director
#guard Body.boardOfAppeal.tasksArticle == 28 && Body.administrativeBoard.tasksArticle == 19
-- Board of Regulators: 18 of 27, 17 of 25 present; abstentions count against.
#guard borAdopts ⟨27, 18⟩ && !borAdopts ⟨27, 17⟩
#guard borAdopts ⟨25, 17⟩ && !borAdopts ⟨25, 16⟩
#guard !borAdopts ⟨28, 28⟩ && !borAdopts ⟨0, 0⟩
-- Administrative Board: two thirds of those present (Art. 18(5)) or of all nine members.
#guard abAdopts ⟨9, 6⟩ && abAdopts ⟨7, 5⟩ && !abAdopts ⟨8, 5⟩
#guard abAdoptsOfMembers 6 && !abAdoptsOfMembers 5
#guard abAdopts ⟨6, 4⟩ && !abAdoptsOfMembers 4
#guard abMeetingRequested 3 && !abMeetingRequested 2

/-! ## Terms of office and the Director (Art. 23) -/

#guard abMemberTerm.maxMonths == some 96 && borChairTerm.maxMonths == none

def director : Mandate := ⟨⟨2021, 6, 1⟩, 0⟩
def extendedDirector : Mandate := ⟨⟨2021, 6, 1⟩, 5⟩
def overExtended : Mandate := ⟨⟨2021, 6, 1⟩, 6⟩

#guard director.initialEnd == ⟨2026, 6, 1⟩ && director.endDate == ⟨2026, 6, 1⟩
#guard extendedDirector.endDate == ⟨2031, 6, 1⟩ && extendedDirector.valid
#guard !overExtended.valid
-- Commission assessment in the nine months before 1 June 2026.
#guard director.assessmentInWindow ⟨2025, 10, 1⟩
#guard !director.assessmentInWindow ⟨2025, 8, 31⟩
#guard !director.assessmentInWindow ⟨2026, 6, 1⟩
-- Not extended: stays until a successor is appointed (Art. 23(6)).
#guard director.inOffice none ⟨2026, 9, 1⟩
#guard !director.inOffice (some ⟨2026, 8, 1⟩) ⟨2026, 9, 1⟩
#guard !extendedDirector.inOffice none ⟨2031, 6, 2⟩
#guard director.mayRunAgain && !extendedDirector.mayRunAgain
#guard appointmentValid 3 true true && !appointmentValid 2 true true
#guard mayRemoveDirector 6 true && !mayRemoveDirector 6 false && !mayRemoveDirector 5 true

/-! ## Art. 22(6) -/

#guard agendaInTime ⟨2026, 11, 26⟩ ⟨2026, 12, 10⟩
#guard !agendaInTime ⟨2026, 11, 27⟩ ⟨2026, 12, 10⟩
#guard minutesInTime ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ && !minutesInTime ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩

/-! ## Arts. 25 to 29: Board of Appeal -/

#guard boaAdopts 4 && !boaAdopts 3 && !boaAdopts 7
#guard rulesOpinionDeadline [] ⟨2026, 3, 10⟩ == (⟨2026, 6, 10⟩ : Date).toDays
#guard (MemberSituation.mk false false true).excluded
#guard !(MemberSituation.mk false false false).excluded
#guard (Objection.mk false true false false).admissible
#guard !(Objection.mk true false true false).admissible
#guard !(Objection.mk true false false true).admissible

-- Decision notified Tuesday 10 March 2026: two months end on Sunday 10 May, so Monday 11 May.
#guard appealDeadline [] (some ⟨2026, 3, 10⟩) ⟨2026, 3, 12⟩ == (⟨2026, 5, 11⟩ : Date).toDays
-- Not notified: the period runs from publication.
#guard appealDeadline [] none ⟨2026, 3, 12⟩ == (⟨2026, 5, 12⟩ : Date).toDays
-- Notified 25 October 2025: 25 and 26 December are holidays, then a weekend: Monday 29 December.
#guard appealDeadline christmas2025 (some ⟨2025, 10, 25⟩) ⟨2025, 10, 25⟩ == (⟨2025, 12, 29⟩ : Date).toDays
-- Appeal lodged Friday 8 May 2026: the Board decides by Tuesday 8 September 2026.
#guard boardDeadline [] ⟨2026, 5, 8⟩ == (⟨2026, 9, 8⟩ : Date).toDays

def tsoAppeal : Appeal := ⟨.art6_10, true, true, some ⟨2026, 3, 10⟩, ⟨2026, 3, 12⟩, ⟨2026, 5, 8⟩⟩
def lateAppeal : Appeal := { tsoAppeal with lodged := ⟨2026, 5, 12⟩ }
def opinionAppeal : Appeal := { tsoAppeal with basis := .art9_2 }
def bystanderAppeal : Appeal := { tsoAppeal with addresseeOrConcerned := false }

#guard tsoAppeal.admissible []
#guard tsoAppeal.outcome [] true == .remitted
#guard tsoAppeal.outcome [] false == .confirmed
#guard lateAppeal.outcome [] true == .inadmissible
#guard opinionAppeal.outcome [] true == .inadmissible
#guard bystanderAppeal.outcome [] true == .inadmissible
#guard contestedDecisionApplies false && !contestedDecisionApplies true
#guard !courtActionAvailable .art6_10 false && courtActionAvailable .art6_10 true

/-! ## Art. 14 -/

#guard (Procedure.mk true true true true).compliant
#guard !(Procedure.mk true false true true).compliant
#guard MeetingDocument.agenda.mustPublish false && !MeetingDocument.minutes.mustPublish false

/-! ## Arts. 31 to 35: budget, fees, accounts -/

#guard Revenue.voluntaryContribution.needsCommissionAgreement
#guard !Revenue.fees.needsCommissionAgreement
#guard (Budget.mk 2026 2_500_000_000 2_500_000_000).balanced
#guard !(Budget.mk 2026 2_500_000_000 2_400_000_000).balanced
#guard (Budget.mk 2026 1 1).covers ⟨2026, 12, 31⟩ && !(Budget.mk 2026 1 1).covers ⟨2027, 1, 1⟩
#guard FeePayer.registeredReportingMechanism.pays && !FeePayer.marketParticipant.pays
#guard feesCompliant 1_000_00 900_00 true true && !feesCompliant 800_00 900_00 true true
#guard !feesCompliant 1_000_00 900_00 false true
#guard januaryDeadline 2027 == ⟨2027, 1, 31⟩ && programmingDocumentDue 2026 == ⟨2026, 12, 31⟩
#guard annualReportDue 2027 == ⟨2027, 7, 1⟩
-- Two weeks from Friday 11 December 2026.
#guard projectOpinionDeadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 25⟩ : Date).toDays
-- Financial year 2026.
#guard provisionalAccountsDue 2026 == ⟨2027, 3, 1⟩ && managementReportDue 2026 == ⟨2027, 3, 31⟩
#guard finalAccountsDue 2026 == ⟨2027, 7, 1⟩ && finalAccountsPublished 2026 == ⟨2027, 11, 15⟩
#guard replyToAuditorsDue 2026 == ⟨2027, 9, 30⟩ && dischargeLastDay 2026 == ⟨2028, 5, 14⟩

/-! ## Review clauses -/

#guard threeYearReport 0 == ⟨2023, 10, 31⟩ && threeYearReport 1 == ⟨2026, 10, 31⟩
#guard independenceReport 1 == ⟨2026, 7, 5⟩
#guard evaluation 1 == ⟨2029, 7, 5⟩ && regulationReport 1 == ⟨2030, 10, 31⟩

end EuLaw.Energy.ACERTests
