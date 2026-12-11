import EuLawLean.Budget.OLAF

/-!
# Regulation (EU, Euratom) No 883/2013: tests with stylised cases

Every case is invented: dates, persons and projects are not those of any real investigation.
The holiday list is a stylised end-of-year closure of the Office, not its official calendar.
-/

namespace EuLaw.Budget.OLAFTests

open EuLaw.Time EuLaw.Budget.OLAF
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-- Hour `h` of date `d`, counted from day number 0. -/
def at_ (d : Date) (h : Nat) : Nat := d.toDays * 24 + h

/-- A stylised end-of-year closure of the Office, 24 December 2026 to 1 January 2027. -/
def closure2026 : List Date :=
  [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 28⟩, ⟨2026, 12, 29⟩, ⟨2026, 12, 30⟩,
   ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

/-! ## Art. 21: dates -/

#guard entryIntoForce == ⟨2013, 10, 1⟩
#guard amendment2020InForce == ⟨2021, 1, 17⟩
-- Art. 20: Regulation 1073/1999 still applied on 30 September 2013, not on 1 October.
#guard Repealed.reg1073_1999.applies ⟨2013, 9, 30⟩
#guard !Repealed.reg1073_1999.applies ⟨2013, 10, 1⟩
-- Arts. 12c to 12f: applicable from 1 June 2021.
#guard eppoArticlesApply == ⟨2021, 6, 1⟩

/-! ## Arts. 1 and 2: mandate -/

/-- A beneficiary overstates eligible costs of a cohesion project. -/
def overstatedCosts : FinancialInterests.Conduct :=
  { infringesEULaw := true, byEconomicOperator := true,
    prejudice := some .unjustifiedExpenditure }

/-- An infringement with no effect, actual or potential, on any budget. -/
def harmlessBreach : FinancialInterests.Conduct :=
  { infringesEULaw := true, byEconomicOperator := true, prejudice := none }

/-- The cohesion case as a matter for the Office. -/
def cohesionMatter : Matter := { conduct := .irregularity overstatedCosts, budget := .union }

/-- The harmless breach as a matter for the Office. -/
def harmlessMatter : Matter := { conduct := .irregularity harmlessBreach, budget := .union }

/-- Corruption touching only a national budget. -/
def nationalMatter : Matter := { conduct := .corruption, budget := .other }

/-- Fraud on the budget of an agency. -/
def agencyFraud : Matter := { conduct := .fraud, budget := .iboa }

#guard cohesionMatter.inMandate
#guard !harmlessMatter.inMandate
#guard !nationalMatter.inMandate
#guard agencyFraud.inMandate
#guard InstitutionMember.all.length == 7

/-! ## Arts. 3, 4 and 7(4) -/

/-- An on-the-spot check where the staff forgot the written authorisation. -/
def checkNoPaper : OnTheSpotCheck :=
  { writtenAuthorisation := false, informedAtStart := true, operatorResists := false }

/-- A regular check where the operator locks the warehouse. -/
def checkResisted : OnTheSpotCheck :=
  { writtenAuthorisation := true, informedAtStart := true, operatorResists := true }

#guard !checkNoPaper.lawful
#guard checkResisted.lawful && checkResisted.nationalAssistanceDue
#guard !adviserMayDelayAccess

/-- A private phone used for work, with grounds to suspect relevant messages. -/
def phoneWithGrounds : DeviceInspection :=
  { usedForWork := true, conditionsMet := true, reasonableGrounds := true }

/-- A private tablet never used for work. -/
def tabletPrivate : DeviceInspection :=
  { usedForWork := false, conditionsMet := true, reasonableGrounds := true }

#guard phoneWithGrounds.permitted
#guard !tabletPrivate.permitted
#guard Kind.external.art3Applies && !Kind.external.art4Applies
#guard Kind.combined.art3Applies && Kind.combined.art4Applies

/-! ## Art. 5 and Arts. 12d to 12f: opening and the EPPO -/

/-- The EPPO is not involved. -/
def noEPPO : EPPOStatus :=
  { investigatingSameFacts := false, supportRequested := false, complementaryNotified := false,
    objectionLimitExpired := false, objectionInForce := false }

/-- The EPPO investigates the same facts and nothing else happened. -/
def eppoBusy : EPPOStatus := { noEPPO with investigatingSameFacts := true }

/-- Complementary investigation notified, limit expired, no objection. -/
def eppoCleared : EPPOStatus :=
  { eppoBusy with complementaryNotified := true, objectionLimitExpired := true }

/-- Complementary investigation notified, the EPPO objects later. -/
def eppoObjects : EPPOStatus := { eppoCleared with objectionInForce := true }

/-- Complementary investigation notified, limit still running. -/
def eppoPending : EPPOStatus := { eppoBusy with complementaryNotified := true }

/-- The EPPO asks the Office for an administrative investigation in support. -/
def eppoSupport : EPPOStatus := { eppoBusy with supportRequested := true }

/-- An anonymous tip-off about the cohesion case. -/
def tipOff : Opening :=
  { matter := cohesionMatter, sufficientSuspicion := true, source := .anonymous,
    initiator := .ownInitiative, byDirectorGeneral := true, eppo := noEPPO }

/-- The same with the EPPO investigating. -/
def tipOffBusy : Opening := { tipOff with eppo := eppoBusy }

/-- The same, complementary and cleared. -/
def tipOffCleared : Opening := { tipOff with eppo := eppoCleared }

/-- The same, at the request of the EPPO. -/
def tipOffSupport : Opening := { tipOff with eppo := eppoSupport }

/-- The same, with the EPPO's time limit still running. -/
def tipOffPending : Opening := { tipOff with eppo := eppoPending }

#guard tipOff.mayOpen
#guard !tipOffBusy.mayOpen
#guard tipOffCleared.mayOpen
#guard tipOffSupport.mayOpen
#guard !tipOffPending.mayOpen
#guard eppoObjects.mustDiscontinue
#guard !eppoCleared.mustDiscontinue
-- Art. 5(6): suspicion but no opening, so the information goes to the national authorities.
#guard tipOff.mustForward false
#guard !tipOff.mustForward true
-- Art. 5(3): the agency may not run its own parallel inquiry without agreement.
#guard !iboaMayOpenParallel false false
#guard iboaMayOpenParallel false true

-- Art. 5(4): a request received on 15 January 2026; two months end on Sunday 15 March,
-- so the deadline moves to Monday 16 March.
#guard requestDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard !deemedNotOpened [] ⟨2026, 1, 15⟩ (some (⟨2026, 3, 16⟩ : Date).toDays)
#guard deemedNotOpened [] ⟨2026, 1, 15⟩ (some (⟨2026, 3, 17⟩ : Date).toDays)
#guard deemedNotOpened [] ⟨2026, 1, 15⟩ none

/-! ## Art. 7(8): reports to the Supervisory Committee -/

/-- Opened on 31 August 2025. -/
def opened : Date := ⟨2025, 8, 31⟩

#guard reportDay opened 0 == (⟨2026, 8, 31⟩ : Date).toDays
-- Six months later February is too short: the report falls due on its last day.
#guard reportDay opened 1 == (⟨2027, 2, 28⟩ : Date).toDays
#guard reportDay opened 2 == (⟨2027, 8, 31⟩ : Date).toDays
-- Closed on 1 August 2026: within 12 months, no report.
#guard !reportOwed opened (some (⟨2026, 8, 1⟩ : Date).toDays) 0
-- Closed on 15 March 2027: two reports, not a third.
#guard reportOwed opened (some (⟨2027, 3, 15⟩ : Date).toDays) 0
#guard reportOwed opened (some (⟨2027, 3, 15⟩ : Date).toDays) 1
#guard !reportOwed opened (some (⟨2027, 3, 15⟩ : Date).toDays) 2
#guard reportOwed opened none 5

/-! ## Art. 9(2): interview notice -/

/-- A person concerned, invited Monday 2 November 2026 at 10:00 for Monday 16 November. -/
def inviteMonday : Invitation :=
  { interviewee := .personConcerned, setting := .interview, shortening := .standard,
    sent := at_ ⟨2026, 11, 2⟩ 10, held := at_ ⟨2026, 11, 16⟩ 10, listsRights := true }

/-- The same interview fixed for Friday 13 November: only nine working days. -/
def inviteFriday : Invitation := { inviteMonday with held := at_ ⟨2026, 11, 13⟩ 10 }

/-- The same invitation without the list of rights. -/
def inviteNoRights : Invitation := { inviteMonday with listsRights := false }

/-- A witness invited 24 hours ahead. -/
def witness24 : Invitation :=
  { inviteMonday with interviewee := .witness, held := at_ ⟨2026, 11, 3⟩ 10 }

/-- A person concerned invited 24 hours ahead. -/
def concerned24 : Invitation := { witness24 with interviewee := .personConcerned }

/-- The same, on duly reasoned grounds of urgency. -/
def concerned24Urgent : Invitation := { concerned24 with shortening := .urgency }

/-- Urgency with only 23 hours. -/
def concerned23Urgent : Invitation := { concerned24Urgent with held := at_ ⟨2026, 11, 3⟩ 9 }

/-- Statements taken during an on-the-spot check, without notice. -/
def onTheSpotStatement : Invitation :=
  { concerned24 with setting := .onTheSpot, held := at_ ⟨2026, 11, 2⟩ 11 }

#guard inviteMonday.valid []
#guard !inviteFriday.valid []
#guard !inviteNoRights.valid []
#guard witness24.valid []
#guard !concerned24.valid []
#guard concerned24Urgent.valid []
#guard !concerned23Urgent.valid []
#guard onTheSpotStatement.valid []

/-- Invitation sent Thursday 17 December 2026 for Monday 4 January 2027. -/
def inviteChristmas : Invitation :=
  { inviteMonday with sent := at_ ⟨2026, 12, 17⟩ 9, held := at_ ⟨2027, 1, 4⟩ 9 }

-- Without holidays the tenth working day is 31 December, so 4 January is enough...
#guard addWorkingDays [] (⟨2026, 12, 17⟩ : Date).toDays 10 == (⟨2026, 12, 31⟩ : Date).toDays
#guard inviteChristmas.valid []
-- ...but with the closure it is 11 January, and the invitation is too short.
#guard addWorkingDays closure2026 (⟨2026, 12, 17⟩ : Date).toDays 10 ==
  (⟨2027, 1, 11⟩ : Date).toDays
#guard !inviteChristmas.valid closure2026

/-! ## Art. 9(4) and Arts. 12c(7), 12d(1): opportunity to comment -/

/-- Invitation to comment received Monday 2 November 2026, limit 16 November. -/
def commentOk : CommentInvitation :=
  { invited := true, receipt := (⟨2026, 11, 2⟩ : Date).toDays,
    limit := (⟨2026, 11, 16⟩ : Date).toDays, shortening := .standard }

/-- A limit of one week. -/
def commentShort : CommentInvitation := { commentOk with limit := (⟨2026, 11, 9⟩ : Date).toDays }

/-- One week with the express consent of the person concerned. -/
def commentConsent : CommentInvitation := { commentShort with shortening := .expressConsent }

/-- No invitation at all. -/
def commentNone : CommentInvitation := { commentOk with invited := false }

#guard commentOk.mayName []
#guard !commentShort.mayName []
#guard commentConsent.mayName []
#guard !commentNone.mayName []
#guard Closure.completed.art9_4And11Apply
#guard !Closure.discontinuedForEPPO.art9_4And11Apply
#guard !Closure.afterEPPOReport.art9_4And11Apply

/-! ## Arts. 9a and 9b: complaints -/

/-- Aware on 5 October 2026, complaint lodged on 30 October 2026, investigation open. -/
def complaintOk : Complaint :=
  { aware := ⟨2026, 10, 5⟩, closed := none, lodged := (⟨2026, 10, 30⟩ : Date).toDays,
    noticeEnds := none }

/-- Lodged on 6 November 2026: more than a month after awareness. -/
def complaintLate : Complaint := { complaintOk with lodged := (⟨2026, 11, 6⟩ : Date).toDays }

/-- Aware late, but the investigation closed on 1 September 2026. -/
def complaintAfterClosure : Complaint :=
  { complaintOk with aware := ⟨2026, 10, 20⟩, closed := some ⟨2026, 9, 1⟩ }

/-- About the notice period, lodged after it expired on 20 October 2026. -/
def complaintNotice : Complaint :=
  { complaintOk with noticeEnds := some (⟨2026, 10, 20⟩ : Date).toDays }

#guard complaintOk.inTime []
#guard !complaintLate.inTime []
#guard !complaintAfterClosure.inTime []
#guard !complaintNotice.inTime []
#guard controllerTermYears == 5 && !controllerRenewable && !complaintSuspends

-- Complaint received Monday 2 November 2026: admissibility by Monday 16 November.
#guard admissibilityDeadline [] (⟨2026, 11, 2⟩ : Date).toDays == (⟨2026, 11, 16⟩ : Date).toDays
-- Office informed the Controller on 10 December 2026: recommendation by 10 February 2027,
-- or 25 February 2027 if extended.
#guard recommendationDeadline [] ⟨2026, 12, 10⟩ false == (⟨2027, 2, 10⟩ : Date).toDays
#guard recommendationDeadline [] ⟨2026, 12, 10⟩ true == (⟨2027, 2, 25⟩ : Date).toDays
#guard deemedDismissed (⟨2027, 2, 10⟩ : Date).toDays none
#guard !deemedDismissed (⟨2027, 2, 10⟩ : Date).toDays (some (⟨2027, 2, 9⟩ : Date).toDays)

/-! ## Art. 10(3b): access to the report -/

/-- Judicial follow-up recommended; recipients silent for 12 months. -/
def accessSilence : ReportAccess :=
  { judicialFollowUp := true, allConsented := false, objection := false,
    twelveMonthsPassed := true, earlyAuthorisation := false }

/-- A recipient objected. -/
def accessObjected : ReportAccess := { accessSilence with objection := true }

/-- No judicial follow-up: Art. 10(3b) does not apply. -/
def accessNoFollowUp : ReportAccess := { accessSilence with judicialFollowUp := false }

#guard accessSilence.granted
#guard !accessObjected.granted
#guard !accessNoFollowUp.granted
#guard !mayDisclose false false && mayDisclose false true

/-! ## Art. 11 -/

/-- A report missing the estimate of financial impact. -/
def reportNoImpact : Report :=
  { legalBasis := true, proceduralSteps := true, factsAndClassification := true,
    financialImpact := false, guaranteesRespected := true, conclusions := true }

#guard !reportNoImpact.complete
#guard Proceedings.nationalCriminal.admissible && Proceedings.cjeu.admissible
#guard Proceedings.nationalCriminal.sameValueAsNationalInspectors
#guard transmitToJudiciary .internal true && !transmitToJudiciary .external true
-- Closed Friday 11 December 2026 without evidence: inform by 25 December, or with the
-- closure by 5 January 2027.
#guard closureNoticeDeadline [] (⟨2026, 12, 11⟩ : Date).toDays == (⟨2026, 12, 25⟩ : Date).toDays
#guard closureNoticeDeadline closure2026 (⟨2026, 12, 11⟩ : Date).toDays ==
  (⟨2027, 1, 5⟩ : Date).toDays

/-! ## Arts. 12c and 12g -/

/-- A credible report of VAT carousel fraud within the EPPO's competence. -/
def vatCarousel : CriminalInfo :=
  { eppoCompetent := true, manifestlyUnsubstantiated := false, minimumElements := false,
    officeInvestigationOngoing := false }

/-- A manifestly unsubstantiated allegation. -/
def crankLetter : CriminalInfo := { vatCarousel with manifestlyUnsubstantiated := true }

#guard vatCarousel.mustReport && vatCarousel.mayEvaluate
#guard !crankLetter.mustReport
#guard evaluationDeadline [] ⟨2026, 11, 2⟩ == (⟨2027, 1, 4⟩ : Date).toDays
#guard EPPORequest.art12d1.replyDeadline [] (⟨2026, 11, 2⟩ : Date).toDays ==
  (⟨2026, 11, 16⟩ : Date).toDays
#guard EPPORequest.art12f1.replyDeadline [] (⟨2026, 11, 2⟩ : Date).toDays ==
  (⟨2026, 11, 30⟩ : Date).toDays

/-! ## Arts. 15 and 17 -/

#guard committeeMembers == 5 && committeeTermYears == 5
#guard committeeDecides 3 && !committeeDecides 2
#guard committeeMeetsMinimum 10 && !committeeMeetsMinimum 9
#guard directorGeneralTermYears == 7
-- Term ending 31 July 2027: a call on 31 January 2027 is in time, on 1 February it is late.
#guard callInTime ⟨2027, 1, 31⟩ ⟨2027, 7, 31⟩
#guard !callInTime ⟨2027, 2, 1⟩ ⟨2027, 7, 31⟩

end EuLaw.Budget.OLAFTests
