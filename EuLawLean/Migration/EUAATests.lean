import EuLawLean.Migration.EUAA

/-!
# Regulation (EU) 2021/2303 (European Union Agency for Asylum): tests

Invented but realistic cases checked with `#guard`: dates of application, the Annex I reserve
pool, Management Board votes, the Executive Director, monitoring deadlines, the assistance
chain around Christmas 2026, a Council decision under Art. 22 and complaints under Art. 51.
The replacement date of Regulation (EU) No 604/2013 used below (12 June 2026) is a
hypothetical input, not a fact asserted by the model.
-/

namespace EuLaw.Migration.EUAA.Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Migration.EUAA
open EuLaw.Competition.MergerProcedure (addWorkingDays)

-- Helper for Arts. 17, 18, 20 and 22: Christmas Day and New Year's Day as holidays.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- Hypothetical replacement date of Regulation 604/2013.
def repl : Option Date := some ⟨2026, 6, 12⟩

/-! ## Art. 73, Art. 70, Art. 2 -/

#guard entryIntoForce == ⟨2022, 1, 19⟩
#guard !applies repl .monitoring ⟨2023, 12, 30⟩ && applies repl .monitoring ⟨2023, 12, 31⟩
#guard followUpStart repl == some ⟨2026, 6, 12⟩
-- Replaced before 31 December 2023: the follow-up applies from that date.
#guard followUpStart (some ⟨2023, 6, 1⟩) == some ⟨2023, 12, 31⟩
#guard !applies none .followUp ⟨2026, 12, 11⟩
#guard !applies repl .followUp ⟨2026, 6, 11⟩ && applies repl .followUp ⟨2026, 6, 12⟩
#guard reviewReportDue ⟨2026, 6, 12⟩ == ⟨2026, 9, 12⟩
#guard evaluationDue 0 == ⟨2025, 1, 20⟩ && evaluationDue 1 == ⟨2030, 1, 20⟩
#guard !continuationConsidered 0 && continuationConsidered 1
#guard (tasksAt ⟨2023, 12, 30⟩).length == 18 && (tasksAt ⟨2023, 12, 31⟩).length == 19
#guard Task.monitoring.point == "q" && Task.resettlement.point == "s"

/-! ## Annex I and Arts. 19 and 20 -/

#guard reserveContribution .germany == 86 && reserveContribution .cyprus == 3
#guard reserveContribution .ireland == 0 && !bound .denmark
#guard availableReserve .greece == 475 && availableReserve .germany == 414
-- Germany was exempted from 20 experts under Art. 19(8): not under an Art. 22 decision.
#guard owedContribution false .germany 20 == 66 && owedContribution true .germany 20 == 86
#guard durationOk 30 20 && !durationOk 30 90 && durationOk 45 90

/-! ## Management Board -/

#guard votingMembers == 27
#guard adopted .monitoringProgramme 14 && !adopted .monitoringProgramme 13
#guard adopted .budget 18 && !adopted .budget 17
#guard adopted .reservePoolProfiles 21 && !adopted .reservePoolProfiles 20
#guard adopted .reservePoolExemption 21 && !adopted .reservePoolExemption 20
#guard executiveBoardMay .monitoringProgramme && !executiveBoardMay .budget
#guard (Participant.memberState .greece).votes && !(Participant.memberState .denmark).votes
#guard !Participant.unhcr.votes && !Participant.executiveDirector.votes
#guard meetingRequested 27 9 && !meetingRequested 27 8 && !ordinaryMeetingsOk 1
#guard memberTermEnd ⟨2026, 1, 15⟩ == ⟨2030, 1, 15⟩
#guard chairTermEnd ⟨2026, 1, 15⟩ none == ⟨2030, 1, 15⟩
#guard chairTermEnd ⟨2026, 1, 15⟩ (some ⟨2027, 3, 1⟩) == ⟨2027, 3, 1⟩
#guard chairMayRenew 1 && !chairMayRenew 2

/-! ## Executive Director -/

def appointment : Appointment := ⟨3, true, true, 18⟩
def tooFew : Appointment := ⟨2, true, true, 27⟩

#guard appointment.valid && !tooFew.valid
#guard mustExplain 2 (some 1) && !mustExplain 1 (some 1) && !mustExplain 2 none
#guard edTermEnd ⟨2027, 6, 1⟩ 0 == ⟨2032, 6, 1⟩ && edTermEnd ⟨2027, 6, 1⟩ 60 == ⟨2037, 6, 1⟩
#guard mayExtend false true 60 18 && !mayExtend false true 61 27 && !mayExtend true true 12 27
#guard !mayExtend false false 12 27 && !mayReapply true
#guard mayRemove true 18 && !mayRemove true 17 && !mayRemove false 27
#guard deputyAppointmentValid 3 18 && !deputyAppointmentValid 2 27
#guard froAppointmentValid true 14 && !froAppointmentValid false 27

/-! ## Monitoring (Arts. 14 and 15) -/

#guard shortNoticeLawful true 0 72 && !shortNoticeLawful true 0 71 && !shortNoticeLawful false 0 200
#guard monitoredEveryFiveYears [2024] 2028 && !monitoredEveryFiveYears [2024] 2029
#guard monitoredEveryFiveYears [2024, 2029] 2033 && !monitoredEveryFiveYears [2024, 2029] 2034
#guard monitoredEveryFiveYears [] 2027 && !monitoredEveryFiveYears [] 2028
-- Findings received on Friday 15 January 2027: comments by Monday 15 February 2027.
#guard Date.ofDays (findingsCommentsEnd [] ⟨2027, 1, 15⟩) == ⟨2027, 2, 15⟩
-- Draft recommendations in an Art. 15(2) case: 15 days end on Saturday 30 January, so Monday.
#guard Date.ofDays (draftCommentsEnd [] ⟨2027, 1, 15⟩ true) == ⟨2027, 2, 1⟩
#guard Date.ofDays (draftCommentsEnd [] ⟨2027, 1, 15⟩ false) == ⟨2027, 2, 15⟩
#guard commissionRecommendations repl ⟨2027, 3, 1⟩ false true
#guard !commissionRecommendations repl ⟨2027, 3, 1⟩ true true
#guard !commissionRecommendations none ⟨2027, 3, 1⟩ false true
#guard councilProposalPossible repl ⟨2027, 3, 1⟩ true false

/-! ## Assistance (Arts. 16 to 20) -/

-- A request under Art. 16(1)(b) received on Friday 11 December 2026.
def receipt : Nat := Date.toDays ⟨2026, 12, 11⟩
def decided : Nat := decisionDay hol receipt false
def planAgreed : Nat := addWorkingDays hol decided 5

#guard Date.ofDays decided == ⟨2026, 12, 16⟩
#guard planDay hol .requestPressure decided == some planAgreed
#guard Date.ofDays planAgreed == ⟨2026, 12, 23⟩
-- Reserve pool: 7 working days skipping Christmas and New Year: Tuesday 5 January 2027.
#guard Date.ofDays (reserveDeploymentDay hol planAgreed) == ⟨2027, 1, 5⟩
#guard Date.ofDays (reserveDeploymentDay [] planAgreed) == ⟨2027, 1, 1⟩
#guard reserveDeploymentDay hol planAgreed == addWorkingDays hol receipt 15
-- With Agency experts sent under Art. 17(4): decision by Friday 18 December.
#guard Date.ofDays (decisionDay hol receipt true) == ⟨2026, 12, 18⟩
#guard planDay hol .migrationManagement decided == none
#guard Basis.requestPressure.usesReservePool && !Basis.requestCEAS.usesReservePool
#guard !decisionApplies .councilDecision && decisionApplies .ownInitiative
-- Evaluation reports: measures end Wednesday 31 March 2027; 60 days end on Sunday 30 May.
#guard Date.ofDays (evaluationReportEnd [] ⟨2027, 3, 31⟩) == ⟨2027, 5, 31⟩

def fullPlan : List PlanElement :=
  [.situation, .duration, .location, .logistics, .tasks, .instructions, .composition,
   .technicalEquipment, .capacityBuilding, .applications, .reporting, .referral, .complaints]

#guard planComplete false fullPlan && !planComplete true fullPlan
#guard !planComplete false (fullPlan.erase .complaints)

def violations : SuspensionFacts := ⟨false, false, true, true⟩
def violationsUnconsulted : SuspensionFacts := ⟨false, false, true, false⟩

#guard mustSuspend violations && !mustSuspend violationsUnconsulted
#guard mustSuspend ⟨false, true, false, false⟩

/-! ## Art. 22 -/

def pressureNoAction : Art22Facts := ⟨true, true, true, false, true⟩
def pressureButActing : Art22Facts := ⟨true, true, false, false, true⟩
def ignoresRecs : Art22Facts := ⟨true, false, false, true, true⟩
def noProposal : Art22Facts := ⟨true, true, true, false, false⟩

#guard councilMayAdopt repl ⟨2027, 2, 1⟩ pressureNoAction
#guard councilMayAdopt repl ⟨2027, 2, 1⟩ ignoresRecs
#guard !councilMayAdopt repl ⟨2027, 2, 1⟩ pressureButActing
#guard !councilMayAdopt repl ⟨2027, 2, 1⟩ noProposal
#guard !councilMayAdopt none ⟨2027, 2, 1⟩ pressureNoAction
-- Council decision on Monday 1 February 2027: details Thursday 4, plan Tuesday 9, reserve
-- pool by Thursday 18 February.
def council : Nat := Date.toDays ⟨2027, 2, 1⟩
#guard Date.ofDays (art22DetailsDay [] council) == ⟨2027, 2, 4⟩
#guard Date.ofDays (art22PlanDay [] (art22DetailsDay [] council)) == ⟨2027, 2, 9⟩
#guard Date.ofDays (reserveDeploymentDay [] (art22PlanDay [] (art22DetailsDay [] council))) == ⟨2027, 2, 18⟩

/-! ## Art. 51: complaints -/

def complaint : Complaint :=
  { directlyAffected := true, supportTeamExpert := true, inWriting := true,
    substantiated := true, challengesNationalDecision := false, defects := [],
    expert := .seconded }
def anonymousComplaint : Complaint := { complaint with defects := [.anonymous] }
def againstRefusal : Complaint := { complaint with challengesNationalDecision := true }
def aboutStaff : Complaint := { complaint with expert := .agencyStaff }
def notAffected : Complaint := { complaint with directlyAffected := false }

#guard complaint.admissible && notice complaint == .registered
#guard forwardedTo complaint == [.executiveDirector, .homeMemberState]
#guard forwardedTo aboutStaff == [.executiveDirector]
#guard !anonymousComplaint.admissible && !againstRefusal.admissible && !notAffected.admissible
#guard notice againstRefusal == .inadmissibleWithReasons && forwardedTo againstRefusal == []
#guard followUpBy .seconded == .homeMemberState && followUpBy .agencyStaff == .executiveDirector
#guard removal .memberStateExpert == .requestMemberState && removal .other == .removeDirectly

end EuLaw.Migration.EUAA.Tests
