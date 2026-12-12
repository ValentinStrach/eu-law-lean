import EuLawLean.Fisheries.EFCA

/-!
# Tests for Regulation (EU) 2019/473 (European Fisheries Control Agency)

Realistic cases for `EuLaw.Fisheries.EFCA`. Dates, vote counts and shares are illustrative,
not taken from a particular joint deployment plan or Board decision. Holidays are given as
lists of dates where they matter.
-/

namespace EuLaw.Fisheries.EFCA.Tests

open EuLaw.Time EuLaw.Fisheries.EFCA

-- Art. 50 and Art. 27(4)
#guard inForce == ⟨2019, 4, 14⟩
#guard amendment2023InForce == ⟨2024, 1, 9⟩
#guard seat == "Vigo, Spain"

-- Art. 3: mission
#guard allMissions.length == 12
#guard Mission.amendedBy2023_2842 .otherAgencies
#guard !Mission.amendedBy2023_2842 .coastGuard

-- Art. 4: international tasks
#guard mayActInternationally .agreementTasks false
#guard !mayActInternationally .cooperateThirdCountries false
#guard mayActInternationally .assistRelations true

-- Arts. 6 and 7: requests
#guard !mayProvideContractualServices false
#guard mayAssist .riskAnalysis []
#guard mayAssist .inspectionMethodologies [.commission]
#guard mayAssist .complianceAssistance [.memberState]
#guard !mayAssist .complianceAssistance [.commission]

-- Art. 8: coast guard functions
#guard mayProvideCoastGuardSupport .surveillance false false
#guard !mayProvideCoastGuardSupport .capacitySharing true false
#guard mayProvideCoastGuardSupport .capacitySharing true true
#guard !workingArrangementApproved true true false

-- Arts. 9 and 10: basis of joint deployment plans
#guard establishesPlan .specific false
#guard !establishesPlan .international false
#guard establishesPlan .international true

-- Art. 11: content of a plan
def fullPlan : PlanContent := ⟨true, true, true, true, true, true⟩
def noEntryRules : PlanContent := ⟨true, true, true, true, true, false⟩
#guard fullPlan.complete
#guard !noEntryRules.complete

-- Art. 12(1): means for 2027 notified before 15 October 2026
#guard (meansNotification 2026).met ⟨2026, 10, 14⟩
#guard !(meansNotification 2026).met ⟨2026, 10, 15⟩

-- Art. 12(2): Decision notified on Friday 13 March 2026; one month ends Monday 13 April 2026
#guard Date.ofDays (meansForProgrammeDeadline [] ⟨2026, 3, 13⟩) == ⟨2026, 4, 13⟩
-- a holiday of the Agency on 13 April would move it to Tuesday 14 April (Reg 1182/71 Art. 3(4))
#guard Date.ofDays (meansForProgrammeDeadline [⟨2026, 4, 13⟩] ⟨2026, 3, 13⟩) == ⟨2026, 4, 14⟩

-- Art. 13(1): notifications received 14 April 2026; draft plan due Tuesday 14 July 2026
#guard Date.ofDays (draftPlanDeadline [] ⟨2026, 4, 14⟩) == ⟨2026, 7, 14⟩

-- Art. 13(2): interest of a coastal State and of a flag State
def coastal : Interest := ⟨6000, 3000, 500, 1000⟩
def flagState : Interest := ⟨0, 1500, 4000, 3500⟩
def watersHeavy : Weights := ⟨3, 1, 1, 1⟩
def fleetHeavy : Weights := ⟨1, 1, 2, 2⟩
#guard interestScore watersHeavy coastal > interestScore watersHeavy flagState
#guard interestScore fleetHeavy coastal < interestScore fleetHeavy flagState

-- Art. 13(3): shortfall of means
#guard mustNotifyShortfall 3 5
#guard !mustNotifyShortfall 5 5

-- Art. 13(4): draft notified Monday 7 September 2026; fifteen working days end Monday
-- 28 September 2026
#guard Date.ofDays (objectionDeadline [] ⟨2026, 9, 7⟩) == ⟨2026, 9, 28⟩
#guard timelyObjection [] ⟨2026, 9, 7⟩ ⟨2026, 9, 28⟩
#guard !timelyObjection [] ⟨2026, 9, 7⟩ ⟨2026, 9, 29⟩
#guard adopter [] ⟨2026, 9, 7⟩ [] == .executiveDirector
#guard adopter [] ⟨2026, 9, 7⟩ [⟨2026, 9, 29⟩] == .executiveDirector
#guard adopter [] ⟨2026, 9, 7⟩ [⟨2026, 9, 29⟩, ⟨2026, 9, 21⟩] == .commission

-- Art. 14(3) and Art. 16
#guard commandOfCommittedMeans == .nationalAuthorities
#guard mayRequestCoordination 2 false
#guard !mayRequestCoordination 3 true
#guard !mayRequestCoordination 1 false

-- Art. 17(6) and (7): data received on 10 January 2020
#guard mayStoreIdentifiable ⟨2020, 1, 10⟩ .missionTasks none true ⟨2025, 1, 10⟩
#guard !mayStoreIdentifiable ⟨2020, 1, 10⟩ .missionTasks none true ⟨2025, 1, 11⟩
#guard mayStoreIdentifiable ⟨2020, 1, 10⟩ .proceedings (some ⟨2027, 3, 1⟩) true ⟨2027, 3, 1⟩
#guard mustAnonymiseIfRetained ⟨2020, 1, 10⟩ .proceedings (some ⟨2027, 3, 1⟩) true ⟨2027, 3, 2⟩
#guard mustAnonymiseIfRetained ⟨2024, 1, 10⟩ .controlAndInspection none false ⟨2024, 6, 1⟩

-- Art. 19
#guard mayBeUnionInspector true true

-- Arts. 22 and 23: emergency unit
#guard commissionMayIdentify false 2
#guard !commissionMayIdentify false 1
#guard agencyNotified true true false
#guard !agencyNotified true false false
#guard emergencyUnitSetUp false true

-- Art. 33: composition with 27 Member States
#guard boardMembers euMemberStates == 34
#guard votingMembers euMemberStates == 33
#guard boardAlternates euMemberStates == 34
#guard MemberKind.mayChair .commission
#guard !MemberKind.mayChair .memberState
#guard MemberKind.mayBeDeputyChair .parliament

-- Art. 34(2): Chair elected 1 February 2025, membership ending 31 December 2026
#guard chairTermEnd ⟨2025, 2, 1⟩ ⟨2026, 12, 31⟩ == ⟨2026, 12, 31⟩
#guard chairTermEnd ⟨2025, 2, 1⟩ ⟨2030, 1, 31⟩ == ⟨2028, 2, 1⟩
#guard mayRenewChair 0
#guard !mayRenewChair 1

-- Art. 35(3): meetings
#guard extraordinaryMeeting false true 0 27
#guard extraordinaryMeeting false false 9 27
#guard !extraordinaryMeeting false false 8 27

-- Arts. 36 and 37: voting
#guard absoluteMajority 17 33
#guard !absoluteMajority 16 33
#guard mayVote .memberState false
#guard !mayVote .memberState true
#guard !mayVote .parliament false

-- Art. 39: Executive Director
#guard mayAppoint 3 true 22 euMemberStates
#guard !mayAppoint 3 true 21 euMemberStates
#guard !mayAppoint 3 false 30 euMemberStates
#guard dismissalOnAgenda false 11 euMemberStates
#guard !dismissalOnAgenda false 10 euMemberStates
#guard mayDismiss true 22 euMemberStates
#guard mayExtend false true 25 euMemberStates
#guard !mayExtend true true 33 euMemberStates
#guard executiveDirectorTermEnd ⟨2025, 9, 1⟩ false == ⟨2030, 9, 1⟩
#guard executiveDirectorTermEnd ⟨2025, 9, 1⟩ true == ⟨2035, 9, 1⟩
#guard executiveDirectorMaxYears == 10

-- Art. 40: Advisory Board
#guard !mayJoinAdvisoryBoard true
#guard advisoryMeetingsSufficient 1
#guard !advisoryMeetingsSufficient 0

-- Annual calendar for financial year 2027 (Arts. 32, 38, 44 and 45)
#guard (draftProgrammingDocument 2026).met ⟨2026, 1, 31⟩
#guard (statementOfEstimates 2026).met ⟨2026, 3, 31⟩
#guard !(statementOfEstimates 2026).met ⟨2026, 4, 1⟩
#guard (programmingDocumentAdoption 2026).met ⟨2026, 11, 27⟩
#guard (finalBudget 2026).met ⟨2026, 12, 18⟩
#guard !(finalBudget 2026).met ⟨2027, 1, 1⟩
#guard (provisionalAccounts 2027).met ⟨2028, 3, 1⟩
#guard (provisionalToAuditors 2027).met ⟨2028, 3, 31⟩
#guard (generalReport 2027).met ⟨2028, 6, 25⟩
#guard !(finalAccounts 2027).met ⟨2028, 7, 2⟩
#guard (replyToAuditors 2027).met ⟨2028, 9, 30⟩
#guard (discharge 2027).met ⟨2029, 4, 29⟩
#guard !(discharge 2027).met ⟨2029, 4, 30⟩

-- Art. 44: revenue and budgetary authority opinion
#guard allRevenueSources.length == 5
#guard balanced 2_850_000_000 2_850_000_000
#guard !balanced 2_850_000_000 2_900_000_000
-- project notified Monday 2 November 2026; six weeks end Monday 14 December 2026
#guard Date.ofDays (projectOpinionDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 12, 14⟩

-- Art. 48: evaluation every five years at least
#guard evaluationDueBy ⟨2021, 6, 30⟩ == ⟨2026, 6, 30⟩
#guard evaluationTimely ⟨2021, 6, 30⟩ ⟨2026, 6, 30⟩
#guard !evaluationTimely ⟨2021, 6, 30⟩ ⟨2026, 7, 1⟩

end EuLaw.Fisheries.EFCA.Tests
