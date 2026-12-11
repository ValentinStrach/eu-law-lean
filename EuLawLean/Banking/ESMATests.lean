import EuLawLean.Banking.ESMA

/-!
# Tests for the ESMA Regulation 1095/2010 (`EuLaw.Banking.ESMA`)

Dates are computed under Regulation 1182/71 with no public holidays unless a list is given.
Weekdays: 1 January 2027 is a Friday.
-/

namespace EuLaw.Banking.ESMA.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Banking.ESMA
open EuLaw.Institutions (Vote)

/-! ## Art. 1 and Art. 8(2) -/

#guard ScopeAct.dir2014_65.withinScope false
#guard ScopeAct.reg1060_2009.withinScope false
#guard !ScopeAct.dir2002_65.withinScope false
#guard ScopeAct.dir2002_87.withinScope true
#guard !ScopeAct.other.withinScope true
#guard mayActOnUncoveredIssue .derivatives false
#guard !mayActOnUncoveredIssue .governanceAuditReporting false
#guard DirectlySupervised.creditRatingAgency.conferringAct == "Regulation (EC) No 1060/2009"
#guard !DirectlySupervised.tradeRepository.conferredByThisRegulation
#guard Instrument.decisionToParticipant.appealable true
#guard Instrument.productIntervention.binding
#guard !Instrument.guideline.binding
#guard !Instrument.noActionMeasure.binding
#guard Instrument.qaAnswer.reasonedAdviceOpen
#guard courtContestsBoardOfAppeal .decisionToAuthority true
#guard !courtContestsBoardOfAppeal .guideline true

/-! ## Art. 9(5): product intervention -/

#guard interventionAllowed true true false
#guard interventionAllowed true false true
#guard !interventionAllowed true false false
#guard !interventionAllowed false true true
-- Measure renewed on Monday 1 February 2027: six months end Sunday 1 August 2027, moved to
-- Monday 2 August.
#guard Date.ofDays (reviewDeadline [] ⟨2027, 2, 1⟩ 1 true true) == ⟨2027, 8, 2⟩
-- After two consecutive renewals, with analysis, annual renewal: Tuesday 1 February 2028.
#guard Date.ofDays (reviewDeadline [] ⟨2027, 2, 1⟩ 2 true true) == ⟨2028, 2, 1⟩
-- Without the impact analysis the six-month rule stays.
#guard reviewMonths 5 false true == 6
#guard meroniCompliant true true
#guard !meroniCompliant true false

/-! ## Arts. 10 to 19 (EBA definitions, same text) -/

-- ITS received Friday 15 January 2027, extended: Saturday 15 May 2027, moved to Monday 17 May.
#guard Date.ofDays (EBA.commissionDeadline [] ⟨2027, 1, 15⟩ .its true) == ⟨2027, 5, 17⟩
#guard Date.ofDays (EBA.commissionDeadline [] ⟨2027, 1, 15⟩ .rts true) == ⟨2027, 4, 15⟩
-- Art. 13: RTS notified Monday 30 November 2026, three months: Monday 1 March 2027.
#guard Date.ofDays (EBA.objectionDeadline [] ⟨2026, 11, 30⟩ false) == ⟨2027, 3, 1⟩
-- Art. 14(2): non-endorsement notice Friday 15 January 2027: ad hoc meeting by Monday 15 February.
#guard Date.ofDays (EBA.adHocMeetingDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 2, 15⟩
-- Art. 16(3): guideline issued Monday 4 January 2027; confirmation by Thursday 4 March 2027.
#guard Date.ofDays (EBA.confirmationDeadline [] ⟨2027, 1, 4⟩) == ⟨2027, 3, 4⟩
-- Art. 17(3): recommendation received Monday 4 January 2027: reply by Monday 18 January.
#guard Date.ofDays (EBA.replyDeadline [] ⟨2027, 1, 4⟩) == ⟨2027, 1, 18⟩
-- Art. 60(2): decision notified Monday 4 January 2027: three months end Sunday 4 April 2027,
-- moved to Monday 5 April; with Monday 5 April as a holiday, Tuesday 6 April.
#guard Date.ofDays (EBA.appealDeadline [] (some ⟨2027, 1, 4⟩) ⟨2027, 1, 1⟩) == ⟨2027, 4, 5⟩
#guard Date.ofDays (EBA.appealDeadline [⟨2027, 4, 5⟩] (some ⟨2027, 1, 4⟩) ⟨2027, 1, 1⟩) ==
  ⟨2027, 4, 6⟩

/-! ## Art. 44: Board of Supervisors -/

def yes1 : Head := ⟨1, true, .inFavour⟩
def no1 : Head := ⟨1, true, .against⟩
def abs1 : Head := ⟨1, true, .abstain⟩
def away1 : Head := ⟨1, false, .inFavour⟩

def board21_6 : Board := ⟨List.replicate 21 yes1 ++ List.replicate 6 no1, .abstain⟩
def board18_9 : Board := ⟨List.replicate 18 yes1 ++ List.replicate 9 no1, .against⟩
def board17_10 : Board := ⟨List.replicate 17 yes1 ++ List.replicate 10 no1, .inFavour⟩
-- 14 heads in favour, 13 against, the Chairperson against.
def board14_14 : Board := ⟨List.replicate 14 yes1 ++ List.replicate 13 no1, .against⟩
-- 3 in favour, 5 against, 19 abstaining, the Chairperson abstaining.
def boardFew : Board :=
  ⟨List.replicate 3 yes1 ++ List.replicate 5 no1 ++ List.replicate 19 abs1, .abstain⟩
-- 15 present in favour, 12 absent (counted as abstaining).
def boardAbsent : Board := ⟨List.replicate 15 yes1 ++ List.replicate 12 away1, .abstain⟩

#guard adopted .emergency board21_6
#guard adopted .other board21_6
-- Same split under the EBA rule: 21 participating in favour, 6 non-participating against: the
-- double simple majority of EBA Art. 44(1) fifth subparagraph fails.
def ebaSplit : EBA.Board :=
  List.replicate 21 ⟨10, true, true, .inFavour⟩ ++ List.replicate 6 ⟨10, false, true, .against⟩
#guard !EBA.adopted .emergency ebaSplit
-- Qualified majority: 18 of 27 heads (pop 1 each) is 66.7 % of the population; 17 is 63 %.
#guard adopted .standardsOrBudget board18_9
#guard adopted .interventionReconsideration board18_9
#guard !adopted .standardsOrBudget board17_10
-- The Chairperson does not vote on a qualified majority (Art. 44(1) third subparagraph).
#guard qualifiedMajority { board17_10 with chair := .inFavour } == qualifiedMajority board17_10
-- The Chairperson counts for the simple majority (assumption): 14 of 28 is not a majority,
-- although 14 of the 27 heads would be.
#guard !simpleMajority board14_14
#guard 2 * 14 > 27
-- Three quarters: 21 of 28 is exactly three quarters.
#guard adopted .panels board21_6
#guard !adopted .panels board18_9
-- Written procedure: 5 against out of 8 votes cast is an objection; out of 28 members it is not.
#guard objectsByCast boardFew
#guard !objectsByMembers boardFew
#guard !adopted .writtenProcedure boardFew
-- Three objectors to the written procedure: decided by simple majority instead.
#guard !adopted .writtenProcedure boardFew 3
#guard adopted .writtenProcedure board21_6 3
-- Absent members count as abstaining: 15 of 28 is a simple majority.
#guard simpleMajority boardAbsent
#guard adopted .writtenProcedure boardAbsent
-- Eight working days from Monday 4 January 2027: Thursday 14 January 2027.
#guard Date.ofDays (writtenVoteDeadline [] ⟨2027, 1, 4⟩) == ⟨2027, 1, 14⟩
-- With a holiday on Wednesday 6 January: Friday 15 January.
#guard Date.ofDays (writtenVoteDeadline [⟨2027, 1, 6⟩] ⟨2027, 1, 4⟩) == ⟨2027, 1, 15⟩

/-! ## Art. 48: Chairperson -/

#guard chairTermEnd ⟨2027, 3, 1⟩ false == ⟨2032, 3, 1⟩
#guard chairTermEnd ⟨2027, 3, 1⟩ true == ⟨2037, 3, 1⟩
#guard evaluationStart ⟨2027, 3, 1⟩ == ⟨2031, 6, 1⟩
#guard inEvaluationWindow ⟨2027, 3, 1⟩ ⟨2031, 12, 15⟩
#guard !inEvaluationWindow ⟨2027, 3, 1⟩ ⟨2031, 5, 31⟩
#guard !inEvaluationWindow ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩
#guard mayExtendTerm 0
#guard !mayExtendTerm 1

/-! ## Art. 58(6) -/

#guard (EBA.AppealVote.mk 4 1).adopted true
#guard !(EBA.AppealVote.mk 5 0).adopted true
#guard (EBA.AppealVote.mk 4 0).adopted false

end EuLaw.Banking.ESMA.Tests
