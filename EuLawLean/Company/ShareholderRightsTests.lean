import EuLawLean.Company.ShareholderRights

/-!
# Directive 2007/36/EC: tests

Fictitious listed companies and general meetings run through `EuLaw.Company.ShareholderRights`:
notice periods for annual and extraordinary meetings, second convocations and early intervention
meetings; record dates under different national notice periods; agenda requests by individual and
collective shareholders; identification thresholds; the remuneration policy cycle; related party
transactions split to stay below a materiality ratio. National choices (thresholds, deadlines,
options) are assumptions of the tests, not the law of a particular Member State.
-/

namespace EuLaw.Company.ShareholderRightsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Company.ShareholderRights

-- Dates (Arts. 3a(7), 3f, 3k, 14b, 14c, 15, 16)
#guard entryIntoForce == ⟨2007, 8, 3⟩
#guard transpositionDeadline == ⟨2009, 8, 3⟩
#guard proxyRestrictionDeadline true == ⟨2012, 8, 3⟩
#guard proxyRestrictionDeadline false == ⟨2009, 8, 3⟩
#guard srd2InForce == ⟨2017, 6, 9⟩
#guard chapterIaDeadline == ⟨2020, 9, 3⟩
#guard decide (srd2Transposition < chapterIaDeadline)
#guard decide (reviewInvestorsReport < reviewProxyAndChapterIaReport)
#guard esapRequired ⟨2030, 1, 9⟩ .votingResults == false
#guard esapRequired ⟨2030, 1, 10⟩ .remunerationReport == true
#guard decide (collectionBodyDeadline < esapFrom)
#guard penaltiesNotifiedInTime ⟨2019, 6, 10⟩ == true
#guard penaltiesNotifiedInTime ⟨2019, 6, 11⟩ == false

-- Scope (Art. 1)
def listedSA : Company := { registeredOffice := some "FR", admittedToRegulatedMarket := true }
def unlisted : Company := { registeredOffice := some "FR", admittedToRegulatedMarket := false }
def listedUcits : Company :=
  { registeredOffice := some "LU", admittedToRegulatedMarket := true, exemptType := some .ucits }
def usListed : Company := { registeredOffice := none, admittedToRegulatedMarket := true }
#guard applies listedSA false .chapterII == true
#guard applies unlisted false .chapterII == false
#guard applies usListed false .chapterII == false
#guard applies listedUcits true .chapterII == false
#guard applies listedUcits true .chapterIb == true
#guard applies listedUcits false .chapterII == true
#guard competentState listedUcits == some "LU"
#guard proxyAdvisorState none (some "IE") (some "DE") == some "IE"
#guard proxyAdvisorState none none (some "DE") == some "DE"
#guard proxyAdvisorState (some "FR") (some "IE") none == some "FR"
-- Insurance resolution is added on 30 January 2027 (Directive 2025/1, Art. 89).
#guard resolutionDisapplies ⟨2026, 12, 11⟩ .irrd == false
#guard resolutionDisapplies ⟨2027, 1, 30⟩ .irrd == true
#guard resolutionDisapplies ⟨2026, 12, 11⟩ .brrd == true

-- Directors and identity (Art. 2(i), (j))
#guard isDirector false .deputyCeo == true
#guard isDirector false .similarFunction == false
#guard isDirector true .similarFunction == true
#guard IdentityInfo.complete ⟨true, false, true⟩ false == true
#guard IdentityInfo.complete ⟨true, false, true⟩ true == false

-- Identification (Art. 3a): 0.5 % = 50 bp is the ceiling.
#guard identificationThresholdValid (some 50) == true
#guard identificationThresholdValid (some 51) == false
#guard identificationThresholdValid none == true
-- 4 000 of 1 000 000 shares is 0.4 %: identifiable without threshold or at 0.25 %, not at 0.5 %.
#guard identifiable none 4000 1000000 4000 1000000 == true
#guard identifiable (some 25) 4000 1000000 4000 1000000 == true
#guard identifiable (some 50) 4000 1000000 4000 1000000 == false
-- Exactly 0.5 % is not "more than" 0.5 %.
#guard identifiable (some 50) 5000 1000000 5000 1000000 == false
-- Double voting rights: 0.4 % of shares but 0.6 % of the votes.
#guard identifiable (some 50) 4000 1000000 8000 1330000 == true
#guard storageLimit ⟨2026, 3, 31⟩ == ⟨2027, 3, 31⟩
#guard storageLawful ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ false == false
#guard storageLawful ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ true == true
#guard chainResponds [true, true, true] true == true
#guard chainResponds [true, false] true == false

-- Confirmation of votes (Art. 3c(2))
#guard confirmationDeadlineValid ⟨2026, 5, 20⟩ ⟨2026, 8, 20⟩ == true
#guard confirmationDeadlineValid ⟨2026, 5, 20⟩ ⟨2026, 8, 21⟩ == false

-- Comply or explain (Arts. 3g, 3j)
#guard engagementCompliant false false true == true
#guard engagementCompliant true false false == false
#guard proxyAdvisorCompliant true false true == false
#guard proxyAdvisorCompliant false false true == true

-- Notice (Art. 5(1)): AGM on 30 June 2026 needs convocation by 9 June.
def agm : Date := ⟨2026, 6, 30⟩
#guard convocationTimely .annual .none ⟨2026, 6, 9⟩ agm == true
#guard convocationTimely .annual .none ⟨2026, 6, 10⟩ agm == false
-- An extraordinary meeting with e-voting and a 70 % decision: 14 days.
def eVoting : ShortNotice := ⟨true, true, 70, 100, true⟩
#guard minNoticeDays .other eVoting == 14
#guard convocationTimely .other eVoting ⟨2026, 6, 16⟩ agm == true
#guard convocationTimely .other eVoting ⟨2026, 6, 17⟩ agm == false
-- Not for an AGM, not without e-voting, not below two thirds, not after the next AGM.
#guard minNoticeDays .annual eVoting == 21
#guard minNoticeDays .other { eVoting with electronicVoting := false } == 21
#guard minNoticeDays .other { eVoting with votesFor := 66 } == 21
#guard minNoticeDays .other { eVoting with votesFor := 67, represented := 100 } == 14
#guard minNoticeDays .other { eVoting with beforeNextAGM := false } == 21
#guard minNoticeDays .other { eVoting with msOption := false } == 21
-- Second convocation for lack of quorum: 10 days if nothing new is added.
#guard secondNoticeDays ⟨true, true, false⟩ .annual .none == 10
#guard secondNoticeDays ⟨true, true, true⟩ .annual .none == 21
#guard secondNoticeDays ⟨false, true, false⟩ .other eVoting == 14

-- Convocation content and website (Art. 5(3), (4))
def fullConvocation : Convocation := ⟨true, true, true, false, true, true, true⟩
#guard fullConvocation.complete false true == true
#guard fullConvocation.complete true true == false
#guard (WebsiteItems.complete ⟨true, true, true, true, false⟩ true) == true
#guard (WebsiteItems.complete ⟨true, true, true, true, false⟩ false) == false
-- Convocation on 1 June: website from 9 June at the latest; from 16 June when lawfully later.
#guard websiteCompliant ⟨2026, 6, 1⟩ agm ⟨2026, 6, 9⟩ agm == true
#guard websiteCompliant ⟨2026, 6, 1⟩ agm ⟨2026, 6, 10⟩ agm == false
#guard websiteCompliant ⟨2026, 6, 1⟩ agm ⟨2026, 6, 9⟩ ⟨2026, 6, 29⟩ == false
#guard websiteCompliant ⟨2026, 6, 16⟩ agm ⟨2026, 6, 16⟩ agm == true

-- Early intervention capital increase (Art. 5(5)): meeting after the tenth day.
def bankEI : EarlyIntervention := ⟨700, 1000, true, true⟩
#guard earlyInterventionNoticeOk bankEI ⟨2026, 3, 2⟩ ⟨2026, 3, 13⟩ == true
#guard earlyInterventionNoticeOk bankEI ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ == false
#guard earlyInterventionNoticeOk { bankEI with votesFor := 600 } ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ == false
#guard earlyInterventionNoticeOk { bankEI with necessary := false } ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ == false
#guard singleDatesRequired true == false

-- Agenda items (Art. 6)
#guard stakeValid 500 == true
#guard stakeValid 501 == false
-- 3 % stake on a capital of 10 000 000 shares: a 2 % holder alone fails, with a 1.5 % ally passes.
#guard meetsStake 300 [200000] 10000000 == false
#guard meetsStake 300 [200000, 150000] 10000000 == true
#guard itemAdmissible false true == true
#guard itemAdmissible false false == false
#guard agmOnlyLimitValid true false == false
#guard agmOnlyLimitValid true true == true
-- Deadline 22 days before the meeting, or 10 days after a convocation 30 days ahead.
def dlMeeting : AgendaDeadline := ⟨.meeting, 22⟩
#guard requestTimely dlMeeting ⟨2026, 5, 31⟩ agm ⟨2026, 6, 8⟩ == true
#guard requestTimely dlMeeting ⟨2026, 5, 31⟩ agm ⟨2026, 6, 9⟩ == false
#guard revisedAgendaTimely ⟨2026, 6, 15⟩ (some ⟨2026, 6, 16⟩) false == true
#guard revisedAgendaTimely ⟨2026, 6, 16⟩ (some ⟨2026, 6, 16⟩) true == false

-- Record date (Art. 7)
#guard recordDateRequired true true == false
#guard recordDateRequired false true == true
-- 21-day notice: record date at most 12 days before; 14-day notice: at most 5 days.
#guard recordRuleValid 8 21 12 == true
#guard recordRuleValid 8 21 13 == false
#guard recordRuleValid 8 14 5 == true
#guard recordRuleValid 8 14 6 == false
-- National 30-day notice with a record date 21 days before the meeting.
#guard recordRuleValid 8 30 21 == true
-- Second convocation at 10 days: 6 clear days allow 3 days before, 8 clear days allow only 1.
#guard recordRuleValid (clearDays true true) 10 3 == true
#guard recordRuleValid (clearDays true false) 10 3 == false
#guard recordRuleValid (clearDays true false) 10 1 == true
-- 31 days before is never valid.
#guard recordRuleValid 8 60 31 == false
-- AGM on 30 June: latest convocation 9 June, record date 18 June (8 clear days 10 to 17 June).
#guard recordDateOk 8 (agm.toDays - 21) (⟨2026, 6, 18⟩ : Date).toDays agm.toDays == true
#guard recordDateOk 8 (agm.toDays - 21) (⟨2026, 6, 17⟩ : Date).toDays agm.toDays == false
-- Shares sold after the record date still carry the votes.
def recordD : Date := ⟨2026, 6, 18⟩
def ledger : List Trade := [⟨(⟨2026, 1, 5⟩ : Date).toDays, 1000, 0⟩, ⟨(⟨2026, 6, 1⟩ : Date).toDays, 0, 400⟩]
def afterRecord : List Trade := [⟨(⟨2026, 6, 20⟩ : Date).toDays, 0, 600⟩]
#guard votesAtMeeting ledger recordD == 600
#guard votesAtMeeting (ledger ++ afterRecord) recordD == 600

-- Remuneration policy (Art. 9a)
#guard payBasis .binding true false == .newPolicy
#guard payBasis .binding false true == .existingPolicy
#guard payBasis .binding false false == .existingPractices
#guard payBasis .advisory false true == .submittedPolicy
#guard mustResubmit false == true
#guard nextPolicyVoteDeadline ⟨2024, 5, 15⟩ == ⟨2028, 5, 15⟩
#guard policyVoteDue ⟨2024, 5, 15⟩ ⟨2028, 5, 14⟩ false == false
#guard policyVoteDue ⟨2024, 5, 15⟩ ⟨2028, 5, 15⟩ false == true
#guard policyVoteDue ⟨2024, 5, 15⟩ ⟨2025, 5, 15⟩ true == true
#guard voteScheduleOk [⟨2020, 6, 1⟩, ⟨2024, 5, 30⟩, ⟨2026, 5, 20⟩] == true
#guard voteScheduleOk [⟨2020, 6, 1⟩, ⟨2024, 6, 2⟩] == false
#guard derogationAllowed true true true false == false
#guard PolicyContent.complete ⟨true, true, false, true, true, true⟩ false true == true
#guard PolicyContent.complete ⟨true, true, false, true, true, true⟩ true true == false

-- Remuneration report (Art. 9b)
#guard reportTreatmentOk .discussion true true == true
#guard reportTreatmentOk .discussion false true == false
#guard reportPublicUntil ⟨2026, 6, 30⟩ == ⟨2036, 6, 30⟩
#guard personalDataPublicUntil ⟨2026, 7, 1⟩ == ⟨2036, 7, 1⟩
#guard comparisonYearsOk 4 == false

-- Related party transactions (Art. 9c): materiality at 2.5 % of assets of EUR 400 million.
def rules : RptRules := { materiality := ⟨250⟩, window := .twelveMonths }
def assets : Nat := 40000000000
-- Three EUR 4 million contracts with the same shareholder: material together (EUR 12 million
-- reaches EUR 10 million) though none is alone.
def r1 : Rpt := { date := ⟨2026, 1, 10⟩, party := "Holding", value := 400000000 }
def r2 : Rpt := { date := ⟨2026, 5, 10⟩, party := "Holding", value := 400000000 }
def r3 : Rpt := { date := ⟨2026, 9, 10⟩, party := "Holding", value := 400000000 }
#guard obligationsApply rules assets [] r3 none == false
#guard obligationsApply rules assets [r1, r2] r3 none == true
-- The first contract is outside the window from 10 January 2027.
def r4 : Rpt := { r3 with date := ⟨2027, 1, 10⟩ }
#guard aggregate .twelveMonths "Holding" r4.date [r1, r2] == 400000000
#guard aggregate (.financialYear 1) "Holding" r3.date [r1, r2] == 800000000
-- A transaction with another party is not aggregated.
#guard aggregate .twelveMonths "Other" r3.date [r1, r2] == 0
-- Ordinary course on market terms, and the remuneration exclusion where the State uses it.
#guard obligationsApply rules assets [r1, r2] { r3 with ordinaryMarket := true } none == false
#guard obligationsApply { rules with includeOrdinary := true } assets [r1, r2] { r3 with ordinaryMarket := true } none == true
#guard obligationsApply { rules with exclusions := [.remuneration] } assets [r1, r2] r3 (some .remuneration) == false
#guard obligationsApply rules assets [r1, r2] r3 (some .remuneration) == true
#guard announcementTimely ⟨2026, 9, 10⟩ ⟨2026, 9, 10⟩ == true
#guard announcementTimely ⟨2026, 9, 11⟩ ⟨2026, 9, 10⟩ == false
#guard fairnessReportOk .board true == false
#guard mayTakePart .director true == false
#guard mayTakePart .shareholder false == false
#guard mayTakePart .shareholder true == true

-- Proxies (Arts. 10, 13)
#guard proxyLimit (some 1) 3 0 == some 3
#guard proxyLimit (some 2) 1 5 == some 5
#guard proxyLimit none 3 0 == none
#guard restrictionPermitted .noInstructions == true
#guard restrictionPermitted .other == false

-- Voting results (Art. 14): meeting on Tuesday 30 June 2026, 15 days ends on 15 July.
def result : VotingResult := ⟨6000000, 10000000, 6000000, 5000000, 900000, 100000⟩
#guard result.proportionBp == 6000
#guard result.consistent == true
#guard publicationPeriodValid 15 == true
#guard publicationPeriodValid 16 == false
#guard Date.ofDays (resultsDeadline [] agm 15) == ⟨2026, 7, 15⟩
-- A national 20-day period is capped at 15.
#guard resultsDeadline [] agm 20 == resultsDeadline [] agm 15
#guard resultsTimely [] agm ⟨2026, 7, 15⟩ 15 == true
#guard resultsTimely [] agm ⟨2026, 7, 16⟩ 15 == false
-- A meeting on Thursday 2 July 2026: day 15 is Friday 17 July; 14 days end on Thursday 16 July.
#guard Date.ofDays (resultsDeadline [] ⟨2026, 7, 2⟩ 14) == ⟨2026, 7, 16⟩

-- Equal treatment, questions (Arts. 4, 9)
#guard equalTreatment [1, 1, 1] == true
#guard equalTreatment [1, 2] == false
#guard answerDeemedGiven true true == true

-- Non-vacuity: a complete short-notice extraordinary meeting exists.
example : minNoticeDays .other eVoting = 14 := by decide
example : eVoting.electronicVoting = true :=
  (shortNotice_conditions (k := .other) (s := eVoting) (by decide)).2.2.1

end EuLaw.Company.ShareholderRightsTests
