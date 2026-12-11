import EuLawLean.Migration.EuLISA

/-!
# Regulation (EU) 2018/1726 (eu-LISA): tests

Stylised cases checked with `#guard`: the systems and their task articles, the sites, a
Management Board of 27 Member States and 2 Commission representatives voting on general and
system-specific questions, the Executive Director's term, Advisory Groups, data protection and
the annual budget calendar. Which Member State is bound by which system, the association
arrangements, the EPPO start date and all names and dates of persons are hypothetical inputs.
-/

namespace EuLaw.Migration.EuLISA.Tests

open EuLaw.Time EuLaw.Migration.EuLISA

/-! ## Dates (Arts. 56 to 58) -/

#guard entryIntoForce == ⟨2018, 12, 11⟩
#guard !applies false ⟨2021, 6, 1⟩ ⟨2018, 12, 10⟩ && applies false ⟨2021, 6, 1⟩ ⟨2018, 12, 11⟩
-- EPPO-related provisions with a hypothetical start date of 1 June 2021.
#guard !applies true ⟨2021, 6, 1⟩ ⟨2019, 1, 1⟩ && applies true ⟨2021, 6, 1⟩ ⟨2021, 6, 1⟩
-- Art. 56: extension decided on 1 November 2018 runs to 31 October 2022.
#guard transitionalDirectorEnd ⟨2022, 11, 15⟩ (some ⟨2018, 11, 1⟩) == ⟨2022, 10, 31⟩
#guard transitionalDirectorEnd ⟨2022, 11, 15⟩ (some ⟨2018, 12, 11⟩) == ⟨2022, 11, 15⟩
#guard transitionalDirectorEnd ⟨2022, 11, 15⟩ none == ⟨2022, 11, 15⟩

/-! ## Systems (Arts. 1 to 9, 13a, 14) -/

#guard mandate .sisII == .operational && mandate .etias == .preparationDevelopmentOrOperation
#guard mandate .eCodex == .developmentOperationEvolution && mandate .apiRouter == .conferredTasks
#guard taskArticle .etias == "Art. 7" && taskArticle .ecrisRI == "Art. 8a"
#guard taskArticle .pruemRouter == "Art. 8d" && taskArticle (.other "Reg X") == "Art. 9"
#guard governingAct .etias == "Regulation (EU) 2018/1240"
#guard governingAct .ees == "Regulation (EU) 2017/2226"
#guard trainingTask .eurodac && !trainingTask .pruemRouter && !trainingTask .apiRouter
#guard schengenEvaluationTraining .etias && !schengenEvaluationTraining .eurodac
#guard researchMonitored .jitsPlatform && !researchMonitored .pruemRouter
#guard mayEntrustOther true true && !mayEntrustOther true false
#guard !mayExchangeData false && repositoryMayHold true && !repositoryMayHold false
#guard HorizontalTask.pilots.article == "Art. 15"

/-! ## Arts. 10 and 11 -/

#guard duplicationAllowed true true true true && !duplicationAllowed true true true false
#guard commResponsible true .budget == .commission && commResponsible false .budget == .agency
#guard commResponsible true .security == .shared && commResponsible true .encryptionKeys == .agency
#guard mayOutsource .maintenance && !mayOutsource .encryptionKeys

/-! ## Pilot projects and support (Arts. 15, 16) -/

def pilotMay : PilotRequest := ⟨⟨2027, 2, 1⟩, ⟨2027, 5, 1⟩, true, true, true⟩
def pilotEarly : PilotRequest := ⟨⟨2027, 2, 1⟩, ⟨2027, 4, 30⟩, true, true, true⟩

-- Art. 15(1): three months between informing Parliament and Council and the request.
#guard pilotAllowed pilotMay && !pilotAllowed pilotEarly
#guard pilotAppropriationsOk 2027 2028 && !pilotAppropriationsOk 2027 2029
#guard proofOfConceptAllowed .council true true true
#guard !proofOfConceptAllowed .memberState true true true
#guard testingAllowed true && !testingAllowed false
#guard adHocSupport true == .transmittedToAgency
#guard adHocSupport false == .memberStateInformedNegative

def apiGroup : CommonComponent := ⟨5, true, true, true, true⟩
def smallGroup : CommonComponent := ⟨4, true, true, true, true⟩
def noApproval : CommonComponent := ⟨9, false, true, true, true⟩

#guard commonComponentAllowed apiGroup && !commonComponentAllowed smallGroup
#guard !commonComponentAllowed noApproval
#guard mayJoinCommonComponent true true true && !mayJoinCommonComponent false true true

/-! ## Sites (Art. 17) -/

#guard Site.tallinn.role == .seat && Site.tallinn.country == "Estonia"
#guard taskSite .etias == .strasbourg && Site.sanktJohann.role == .backupSite
#guard secondSiteJustified .sanktJohann true true && !secondSiteJustified .strasbourg true false
#guard simultaneousOperationOk true

/-! ## Management Board (Arts. 20 to 23) -/

-- A Member State bound by every system.
def full : Member := ⟨.memberState false, fun _ => true, fun _ => false, fun _ => false⟩
-- A hypothetical Member State not bound by the VIS, the EES or ETIAS.
def partly : Member :=
  ⟨.memberState false, fun s => s != .vis && s != .ees && s != .etias, fun _ => false,
   fun _ => false⟩
-- Denmark, bound by none as Union law, implementing the EES and SIS II under Protocol No 22.
def denmark : Member :=
  ⟨.memberState true, fun _ => false, fun s => s == .ees || s == .sisII, fun _ => false⟩
def commission : Member := ⟨.commission, fun _ => false, fun _ => false, fun _ => false⟩
-- An associated country whose hypothetical arrangement gives no vote.
def associated : Member := ⟨.associated, fun _ => true, fun _ => false, fun _ => false⟩

def board : List Member :=
  List.replicate 25 full ++ [partly, denmark, commission, commission] ++
    List.replicate 4 associated

#guard board.length == 33 && boardMembers 27 == 29
#guard entitled board .general == 29
#guard entitled board (.concerns .ees) == 28
#guard entitled board (.concerns .vis) == 27
#guard entitled board (.concerns .ecrisTCN) == 28
-- Art. 19(1)(b): budget needs 20 of 29.
#guard adopted .budget board .general 20 && !adopted .budget board .general 19
-- Art. 23(1): ordinary decisions need 15 of 29; abstentions count against.
#guard adopted .other board .general 15 && !adopted .other board .general 14
-- On the EES, 28 may vote: 15 for a majority, 19 for two thirds.
#guard Majority.simple.minVotes 28 == 15 && Majority.twoThirds.minVotes 28 == 19
#guard adopted .notConcerningSystem board (.concerns .ees) 19
#guard !adopted .notConcerningSystem board (.concerns .ees) 18
#guard !adopted .other board .general 30
#guard Decision.appointDirector.majority == .twoThirds && Decision.other.majority == .simple
#guard voterForSeat true == .alternate && voterForSeat false == .member

-- Art. 21(1): only members of fully bound Member States may chair.
#guard chairEligible namedSystems full && !chairEligible namedSystems partly
#guard !chairEligible namedSystems denmark && !chairEligible namedSystems commission
#guard chairTermEnd ⟨2026, 1, 1⟩ false none == ⟨2030, 1, 1⟩
#guard chairTermEnd ⟨2026, 1, 1⟩ true none == ⟨2034, 1, 1⟩
#guard chairTermEnd ⟨2026, 1, 1⟩ true (some ⟨2028, 6, 30⟩) == ⟨2028, 6, 30⟩

-- Art. 22(3): one third of 29 voting members is 10.
#guard extraMeeting false false false 10 29 && !extraMeeting false false false 9 29
#guard extraMeeting false true false 0 29
#guard ordinaryMeetingsOk 2 && !ordinaryMeetingsOk 1
#guard boardObservers .etias == [.europol, .ebcg]
#guard boardObservers .ecris2019_816 == [.eurojust, .europol, .eppo]

/-! ## Executive Director (Arts. 24 to 26) -/

def term : DirectorTerm := ⟨⟨2027, 1, 16⟩, 60⟩
def overlong : DirectorTerm := ⟨⟨2027, 1, 16⟩, 61⟩

#guard term.lawful && term.totalMonths == 120 && term.endDate == ⟨2037, 1, 16⟩
#guard !overlong.lawful
#guard (⟨⟨2027, 1, 16⟩, 0⟩ : DirectorTerm).endDate == ⟨2032, 1, 16⟩
#guard !mayApplyAgain true && mayApplyAgain false

def chosen : Appointment := ⟨3, true, true, some 0, 1, true⟩
def silent : Appointment := ⟨3, true, true, some 0, 1, false⟩
def preferredChosen : Appointment := ⟨4, true, true, some 2, 2, false⟩

#guard appointmentLawful chosen 20 29 && !appointmentLawful chosen 19 29
#guard !appointmentLawful silent 25 29 && appointmentLawful preferredChosen 20 29
#guard extensionHearingOk ⟨2031, 12, 20⟩ ⟨2032, 1, 10⟩
#guard !extensionHearingOk ⟨2031, 11, 1⟩ ⟨2032, 1, 10⟩
#guard removalLawful false true 20 29 && !removalLawful false false 29 29
#guard deputyListOk 3 && !deputyListOk 2
#guard localOfficeAllowed true true true false && !localOfficeAllowed true true true true

/-! ## Advisory Groups (Art. 27) -/

#guard namedGroups.length == 9 && groupTermMonths == 48
#guard groupRepresentatives .eesEtias == [.europol, .ebcg]
#guard groupRepresentatives .apiPnr == []
#guard !mayJoinGroup true && mayJoinGroup false
#guard groupOpinion false 5 9 && !groupOpinion false 4 9 && groupOpinion true 0 9

/-! ## Staff, languages, data protection (Arts. 28, 33 to 36, 41) -/

#guard !interimStaffAllowed true
#guard (requiredLanguages .annualActivityReport).length == 24
#guard requiredLanguages .other == []
#guard replyLanguage .et == .et
#guard mayProcess .administrative true && !mayProcess .operationalManagement false
#guard (applicableRules .operationalManagement).length == 2
#guard onwardTransmissionAllowed true true && !onwardTransmissionAllowed true false

/-! ## Evaluation and budget (Arts. 39, 44 to 47) -/

#guard evaluationDue 0 == ⟨2023, 12, 12⟩ && evaluationDue 1 == ⟨2028, 12, 12⟩
-- Financial year 2027.
#guard Step.draftProgramming.deadline 2027 == ⟨2026, 1, 31⟩
#guard Step.programmingAdopted.deadline 2027 == ⟨2026, 11, 29⟩
#guard Step.discharge.deadline 2027 == ⟨2029, 5, 14⟩
#guard Step.finalAccounts.onTime 2027 ⟨2028, 7, 1⟩ && !Step.finalAccounts.onTime 2027 ⟨2028, 7, 2⟩
#guard Step.programmingAdopted.onTime 2027 ⟨2026, 11, 29⟩
#guard !Step.programmingAdopted.onTime 2027 ⟨2026, 11, 30⟩

-- Art. 45(9): received on Friday 11 December 2026; two weeks end on Friday 25 December, a
-- holiday, so the period ends on Monday 28 December 2026.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

#guard opinionNoticeDeadline hol ⟨2026, 12, 11⟩ == (⟨2026, 12, 28⟩ : Date).toDays
#guard !mayProceed hol ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ false
#guard mayProceed hol ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ false
#guard !mayProceed hol ⟨2026, 12, 11⟩ ⟨2027, 3, 1⟩ true
#guard balanced 25000000000 25000000000 && !balanced 25000000000 24999999999

end EuLaw.Migration.EuLISA.Tests
