import EuLawLean.Digital.BEREC

/-!
# Tests for Regulation (EU) 2018/1971 (BEREC and the BEREC Office)

Dates of the Regulation are checked against the Official Journal. Ballots, mandates and amounts
are illustrative. Holiday lists are empty (weekends only) unless stated. 2 March 2026 is a Monday;
Easter Sunday 2026 is 5 April (Good Friday 3 April, Easter Monday 6 April).
-/

namespace EuLaw.Digital.BERECTests

open EuLaw.Time EuLaw.Institutions EuLaw.Digital.BEREC

/-! ## Timeline (Arts. 36, 41, 47, 48, 49, 52) -/

#guard entryIntoForce = ⟨2018, 12, 20⟩
#guard entryIntoForce = directorTransition
#guard evaluationDeadline 0 = ⟨2023, 12, 21⟩
#guard evaluationDeadline 1 = ⟨2028, 12, 21⟩
#guard decide (rulesDeadline < informationSystemDeadline)
#guard decide (informationSystemDeadline < headquartersAgreementDeadline)
#guard readReference .reg1211_2009 = .reg2018_1971
#guard seat = "Riga"

/-! ## Majorities (Arts. 12, 19) -/

-- Board of Regulators: 27 members; Management Board: 28.
#guard boardOfRegulatorsSize memberStates = 27
#guard managementBoardSize memberStates = 28
#guard Majority.twoThirds.minYes 27 = 18
#guard Majority.simple.minYes 27 = 14
#guard Majority.twoThirds.minYes 28 = 19
#guard Majority.simple.minYes 28 = 15
#guard Majority.twoThirds.reached 27 18
#guard !Majority.twoThirds.reached 27 17
#guard Majority.simple.reached 27 14
#guard !Majority.simple.reached 27 13

-- Ballots: populations are irrelevant (one vote each), set to 0.
def ballot (yes against abstain : Nat) : Ballot :=
  List.replicate yes (0, .inFavour) ++ List.replicate against (0, .against) ++
    List.replicate abstain (0, .abstain)

-- Opinion on a draft national measure (Art. 4(1)(c)(ii)): 18 of 27 suffice, 17 do not.
#guard boardAdopts (.opinion .draftNationalMeasures) none (ballot 18 9 0)
#guard !boardAdopts (.opinion .draftNationalMeasures) none (ballot 17 0 10)
-- Abstentions count like votes against: 17 in favour and 10 abstaining fail as 17 to 10.
def cii : BoRDecision := .opinion .draftNationalMeasures
#guard boardAdopts cii none (ballot 17 0 10) == boardAdopts cii none (ballot 17 10 0)
-- Termination rates opinion (point (c)(v)) also needs two thirds; cross-border disputes do not.
#guard !boardAdopts (.opinion .terminationRates) none (ballot 14 13 0)
#guard boardAdopts (.opinion .crossBorderDisputes) none (ballot 14 13 0)
-- Guidelines: (d)(i) needs two thirds, (d)(xiii) open internet only a simple majority.
#guard !boardAdopts (.guideline .notificationTemplate) none (ballot 14 13 0)
#guard boardAdopts (.guideline .openInternet) none (ballot 14 13 0)
#guard boardAdopts (.guideline .qualityOfService) none (ballot 18 0 9)
#guard !boardAdopts (.guideline .qualityOfService) none (ballot 17 0 10)
-- A point (e) guideline and other decisions: simple majority of the members, not of the votes.
#guard boardAdopts .otherGuideline none (ballot 14 0 13)
#guard !boardAdopts .other none (ballot 13 1 13)
-- Chair (Art. 10(1)) and rules of procedure (Art. 9(h)): two thirds.
#guard !boardAdopts .chairAppointment none (ballot 17 10 0)
#guard boardAdopts .rulesOfProcedure none (ballot 18 9 0)

-- Art. 12(1), third subparagraph: derogation for Art. 76(2) measures leading to Art. 33(5).
def derogationMet : Art12Derogation :=
  { underArt76_2 := true, launchesArt33_5 := true, decidedCaseByCase := true }
def derogationNot76 : Art12Derogation :=
  { underArt76_2 := false, launchesArt33_5 := true, decidedCaseByCase := true }
#guard boardAdopts (.opinion .draftNationalMeasures) (some derogationMet) (ballot 14 13 0)
#guard !boardAdopts (.opinion .draftNationalMeasures) (some derogationNot76) (ballot 14 13 0)
-- The derogation has no effect on a guideline.
#guard !boardAdopts (.guideline .coInvestment) (some derogationMet) (ballot 14 13 0)

/-! ## Seats (Arts. 12(2), 42(2)) -/

def seatPresent : Seat :=
  { memberPresent := true, alternatePresent := false, delegated := false, isChair := false,
    conflictOfInterest := false, vote := .inFavour }
def seatAlternate : Seat := { seatPresent with memberPresent := false, alternatePresent := true }
def seatAbsent : Seat := { seatPresent with memberPresent := false }
def seatDelegated : Seat := { seatAbsent with delegated := true }
def seatConflict : Seat := { seatPresent with conflictOfInterest := true }
def chairDelegating : Seat := { seatPresent with isChair := true, delegated := true }
def memberDelegatingWhilePresent : Seat := { seatPresent with delegated := true }

#guard seatAlternate.cast = .inFavour
#guard seatAbsent.cast = .abstain
#guard seatDelegated.cast = .inFavour
#guard seatConflict.cast = .abstain
#guard seatDelegated.delegationLawful
#guard chairDelegating.delegationLawful
#guard !memberDelegatingWhilePresent.delegationLawful
-- 18 members present in favour, 9 absent: adopted; one of the 18 has a conflict: not adopted.
def seats18 : List Seat := List.replicate 18 seatPresent ++ List.replicate 9 seatAbsent
def seats17Conflict : List Seat :=
  List.replicate 17 seatPresent ++ [seatConflict] ++ List.replicate 9 seatAbsent
#guard boardAdopts (.opinion .draftNationalMeasures) none (ballotOf seats18)
#guard !boardAdopts (.opinion .draftNationalMeasures) none (ballotOf seats17Conflict)

/-! ## Management Board (Arts. 15 to 19, 32(11)) -/

#guard mbAdopts .annualBudget (ballot 19 9 0)
#guard !mbAdopts .annualBudget (ballot 18 10 0)
#guard mbAdopts .other (ballot 15 13 0)
-- All 27 NRA members in favour, the Commission against: two thirds reached.
#guard mbAdopts .singleProgrammingDocument (ballot 27 1 0)
#guard mbChairpersonIsBoRChair none
#guard !mbChairpersonIsBoRChair (some (ballot 19 9 0))
#guard mbChairpersonIsBoRChair (some (ballot 18 10 0))
#guard directorInManagementBoardDeliberation false
#guard !directorInManagementBoardDeliberation true

/-! ## Chair and meetings (Arts. 10, 11, 18) -/

#guard chairTermsLawful 1
#guard chairTermsLawful 2
#guard !chairTermsLawful 3
#guard chairTermEnd ⟨2026, 1, 1⟩ 1 = ⟨2027, 1, 1⟩
#guard chairTermEnd ⟨2026, 1, 1⟩ 2 = ⟨2028, 1, 1⟩
#guard viceChairsLawful 2
#guard !viceChairsLawful 1
#guard ordinaryMeetingsLawful 2
#guard !ordinaryMeetingsLawful 1
#guard extraordinaryMeetingDue false false 3
#guard !extraordinaryMeetingDue false false 2
#guard extraordinaryMeetingDue false true 0

/-! ## Director (Art. 32, 49(3)) -/

def mandateBase : DirectorMandate := { start := ⟨2026, 9, 1⟩, extensionMonths := 0 }
def mandateExtended : DirectorMandate := { mandateBase with extensionMonths := 60 }
def mandateTooLong : DirectorMandate := { mandateBase with extensionMonths := 61 }

#guard mandateBase.termEnd = ⟨2031, 9, 1⟩
#guard mandateExtended.termEnd = ⟨2036, 9, 1⟩
#guard mandateExtended.lawful
#guard !mandateTooLong.lawful
#guard !mayEnterNewSelection true
def selectionOk : Selection :=
  { openSelection := true, listByChairpersonAlone := false, parliamentStatementInvited := true }
def selectionByChair : Selection := { selectionOk with listByChairpersonAlone := true }
#guard appointmentLawful selectionOk (ballot 19 9 0)
#guard !appointmentLawful selectionByChair (ballot 28 0 0)
#guard !appointmentLawful selectionOk (ballot 18 10 0)
#guard extensionLawful true true mandateExtended (ballot 19 0 9)
#guard !extensionLawful true true mandateTooLong (ballot 28 0 0)
#guard removalLawful true (ballot 19 9 0)
#guard !removalLawful false (ballot 28 0 0)
#guard remainsInOffice false true false
#guard transitionalTenureLawful 120
#guard !transitionalTenureLawful 121

/-! ## Programming, budget and accounts (Arts. 16, 21 to 25, 28) -/

#guard workProgrammeOutlineDeadline 2027 = ⟨2026, 1, 31⟩
#guard workProgrammeFinalDeadline 2027 = ⟨2026, 12, 31⟩
#guard activityReportDeadline 2026 = ⟨2026, 6, 15⟩
#guard draftProgrammingDeadline 2027 = ⟨2027, 1, 31⟩
#guard provisionalAccountsDeadline 2025 = ⟨2026, 3, 1⟩
#guard accountsPublicationDeadline 2025 = ⟨2026, 11, 15⟩
-- Discharge for 2025 must come before 15 May 2027.
#guard dischargeTimely 2025 ⟨2027, 5, 14⟩
#guard !dischargeTimely 2025 ⟨2027, 5, 15⟩

-- Illustrative budget in cents: EUR 7.5 million Union contribution, EUR 0.2 million from third
-- countries, balanced by staff, administrative and operational expenditure.
def revenue2026 : Revenue :=
  { unionContribution := 750000000, voluntaryContributions := 0, charges := 0,
    thirdCountryContributions := 20000000, other := 0 }
def expenditure2026 : Expenditure :=
  { staff := 500000000, administrative := 120000000, operational := 150000000 }
#guard budgetBalanced revenue2026 expenditure2026
#guard !budgetBalanced revenue2026 { expenditure2026 with operational := 150000001 }

/-! ## Art. 4(4) and (5) -/

#guard consultationPeriodLawful 30 false
#guard !consultationPeriodLawful 29 false
#guard consultationPeriodLawful 10 true
#guard consultationEarliestClose [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 1⟩ : Date).toDays
#guard BerecAct.reasonsForDeviation .guidelineE
#guard !BerecAct.legallyBinding .guidelineD
#guard !commissionExpertsInWorkingGroup .draftNationalMeasures
#guard commissionExpertsInWorkingGroup .contractSummary

/-! ## Code Arts. 32 and 33 (opinions under Art. 4(1)(c)(ii)) -/

-- Draft notified on Monday 2 March 2026: comments by Thursday 2 April.
#guard commentDeadline [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 2⟩ : Date).toDays
-- Commission notification on the same day: BEREC opinion by Monday 13 April, standstill to
-- Tuesday 2 June, Commission recommendation by Thursday 2 July 2026.
#guard art33OpinionDeadline [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 13⟩ : Date).toDays
#guard art33StandstillEnd [] ⟨2026, 3, 2⟩ = (⟨2026, 6, 2⟩ : Date).toDays
#guard art33CommissionDeadline [] ⟨2026, 3, 2⟩ = (⟨2026, 7, 2⟩ : Date).toDays
#guard art33NotificationTimely [] ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩
#guard !art33NotificationTimely [] ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩
-- Notification on Monday 23 February 2026: six weeks end on Easter Monday 6 April, so the
-- deadline moves to Tuesday 7 April when Easter is a holiday.
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard art33OpinionDeadline [] ⟨2026, 2, 23⟩ = (⟨2026, 4, 6⟩ : Date).toDays
#guard art33OpinionDeadline easter2026 ⟨2026, 2, 23⟩ = (⟨2026, 4, 7⟩ : Date).toDays
#guard art33OpinionTimely easter2026 ⟨2026, 2, 23⟩ ⟨2026, 4, 7⟩
#guard !art33OpinionTimely [] ⟨2026, 2, 23⟩ ⟨2026, 4, 7⟩
-- The hypothesis of `art33_opinion_le_standstill` on examples, including the short February.
#guard decide ((⟨2026, 2, 23⟩ : Date).toDays + 42 ≤ ((⟨2026, 2, 23⟩ : Date).addMonths 3).toDays)
def nov30 : Date := ⟨2026, 11, 30⟩
#guard decide (nov30.toDays + 42 ≤ (nov30.addMonths 3).toDays)
#guard decide (art33OpinionDeadline [] ⟨2026, 11, 30⟩ ≤ art33StandstillEnd [] ⟨2026, 11, 30⟩)
-- Art. 32(4): two months from reservations indicated on Thursday 2 April 2026.
#guard art32StandstillEnd [] ⟨2026, 4, 2⟩ = (⟨2026, 6, 2⟩ : Date).toDays
#guard commissionMayRequireWithdrawal true true
#guard !commissionMayRequireWithdrawal true false

/-! ## Art. 35 and C-632/20 P -/

def kosovo : ThirdCountry := { agreementToThatEffect := true, recognisedAsState := false }
def noAgreement : ThirdCountry := { agreementToThatEffect := false, recognisedAsState := true }
def berecArrangement : ParticipationArrangement :=
  { agreedByBerecAndOffice := true, commissionPriorApproval := true,
    authorisedByBoardOfRegulators := true, authorisedByDirector := true }
#guard participationLawful kosovo berecArrangement
#guard !participationLawful kosovo commissionUnilateral
#guard !participationLawful noAgreement berecArrangement
#guard !workingArrangementBinding

/-! ## Arts. 36, 38 -/

-- Application registered on Monday 2 March 2026: reply within 15 working days, Monday 23 March.
#guard accessReplyDeadline [] ⟨2026, 3, 2⟩ none = (⟨2026, 3, 23⟩ : Date).toDays
#guard dataProtectionLaw = .euiRegulation
#guard !mayDisclose true false false
#guard mayDisclose true true false

/-! ## Art. 50 -/

#guard art50CallCapCents = 19
#guard art50SmsCapCents = 6
#guard decide (art50CapsFrom < art50OriginalExpiry)

end EuLaw.Digital.BERECTests
