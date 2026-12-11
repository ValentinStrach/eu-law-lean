import EuLawLean.Banking.EIOPA

/-!
# Tests for the EIOPA Regulation 1094/2010 (`EuLaw.Banking.EIOPA`)

Dates are computed under Regulation 1182/71 with no public holidays unless a list is given.
Weekdays: 1 January 2027 is a Friday.
-/

namespace EuLaw.Banking.EIOPA.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Banking EuLaw.Banking.EIOPA
open EuLaw.Institutions (Vote)

/-! ## Art. 1 and Art. 8(2) -/

#guard ScopeAct.dir2009_138.withinScope false false
-- Title IV of Solvency II (reorganisation and winding-up) is outside the scope.
#guard !ScopeAct.dir2009_138.withinScope true true
#guard ScopeAct.dir2016_2341.withinScope false false
#guard !ScopeAct.dir2002_65.withinScope false false
#guard ScopeAct.dir2002_65.withinScope false true
#guard !ScopeAct.other.withinScope false true
#guard mayActOnUncoveredIssue .iorp true
#guard !mayActOnUncoveredIssue .other true
#guard Instrument.decisionToInstitution.appealable true
#guard !Instrument.supervisoryPriorityRecommendation.binding
#guard Instrument.qaAnswer.reasonedAdviceOpen
#guard !Instrument.warning.reasonedAdviceOpen

/-! ## Art. 9(5) -/

#guard reviewIntervalMonths 1 true == 6
#guard reviewIntervalMonths 2 true == 12
#guard reviewIntervalMonths 3 false == 6
-- Prohibition decided Friday 15 January 2027: review by 15 July 2027.
#guard nextReviewBy ⟨2027, 1, 15⟩ 0 false == ⟨2027, 7, 15⟩
-- After two renewals and a decision on annual renewal: review by 15 January 2028.
#guard nextReviewBy ⟨2027, 1, 15⟩ 2 true == ⟨2028, 1, 15⟩

/-! ## Arts. 10 to 15 -/

-- RTS received Friday 15 January 2027: decision by Thursday 15 April 2027, no extension.
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .rts false) == ⟨2027, 4, 15⟩
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .rts true) == ⟨2027, 4, 15⟩
-- ITS extended: Saturday 15 May 2027, moved to Monday 17 May.
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .its true) == ⟨2027, 5, 17⟩
-- Six weeks from Monday 3 May 2027: Monday 14 June 2027.
#guard Date.ofDays (resubmissionDeadline [] ⟨2027, 5, 3⟩) == ⟨2027, 6, 14⟩
#guard EBA.mayDepartFromDraft true none true
#guard !EBA.mayDepartFromDraft true (some true) true
#guard !EBA.mayAdoptWithoutDraft true false true
-- Art. 13: RTS notified Monday 30 November 2026. Three months: Sunday 28 February 2027, moved to
-- Monday 1 March. Extended: Sunday 30 May 2027, moved to Monday 31 May.
#guard Date.ofDays (objectionDeadline [] ⟨2026, 11, 30⟩ false) == ⟨2027, 3, 1⟩
#guard Date.ofDays (objectionDeadline [] ⟨2026, 11, 30⟩ true) == ⟨2027, 5, 31⟩
-- Art. 14(2): notice Thursday 15 April 2027: meeting invitation by Monday 17 May 2027.
#guard Date.ofDays (adHocMeetingDeadline [] ⟨2027, 4, 15⟩) == ⟨2027, 5, 17⟩

def scrutinyCouncil : EBA.Scrutiny := ⟨⟨2026, 11, 30⟩, true, none, some ⟨2027, 5, 31⟩, false⟩
def scrutinyLate : EBA.Scrutiny := ⟨⟨2026, 11, 30⟩, false, none, some ⟨2027, 3, 2⟩, false⟩

-- A Council objection on the last day of the extended period blocks the RTS.
#guard scrutinyCouncil.blocked []
#guard !scrutinyLate.blocked []
#guard scrutinyLate.mayPublishOn [] ⟨2027, 3, 2⟩

/-! ## Arts. 16 and 16a -/

#guard EBA.validAddressees .guideline .allInstitutions
#guard !EBA.validAddressees .recommendation (.someAuthorities 0)
-- Guideline issued Wednesday 21 October 2026: confirm by Monday 21 December 2026.
#guard Date.ofDays (confirmationDeadline [] ⟨2026, 10, 21⟩) == ⟨2026, 12, 21⟩

def explainLate : EBA.Confirmation :=
  ⟨⟨2026, 10, 21⟩, some (⟨2026, 12, 22⟩, .doesNotComply), true⟩

#guard !explainLate.dutyMet []
#guard explainLate.publishedAsNonCompliant
#guard acquisitionOpinionAllowed true true .financialSoundness true
#guard !acquisitionOpinionAllowed true true .moneyLaundering true
#guard !acquisitionOpinionAllowed true true .reputationAcquirer false

/-! ## Art. 17 -/

-- Investigation opened Monday 1 March 2027: recommendation by Monday 3 May 2027.
#guard Date.ofDays (recommendationDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 5, 3⟩
-- Received Monday 10 May 2027: reply by Monday 24 May; Tuesday 25 May if 17 May is a holiday.
#guard Date.ofDays (replyDeadline [] ⟨2027, 5, 10⟩) == ⟨2027, 5, 24⟩
#guard Date.ofDays (replyDeadline [⟨2027, 5, 17⟩] ⟨2027, 5, 10⟩) == ⟨2027, 5, 25⟩
-- Recommendation adopted Monday 3 May 2027: formal opinion by Tuesday 3 August, or Friday
-- 3 September 2027 if extended.
#guard Date.ofDays (formalOpinionDeadline [] ⟨2027, 5, 3⟩ false) == ⟨2027, 8, 3⟩
#guard Date.ofDays (formalOpinionDeadline [] ⟨2027, 5, 3⟩ true) == ⟨2027, 9, 3⟩
-- Received two days after adoption: the Commission has a window.
#guard opinionWindowOpen [] ⟨2027, 5, 3⟩ ⟨2027, 5, 5⟩ false
-- Received Friday 2 July 2027: the compliance month ends Monday 2 August, one day before the
-- deadline. Counterexample: received Monday 5 July, it ends Thursday 5 August, after the
-- unextended deadline of 3 August; only the extension leaves room for a formal opinion.
#guard opinionWindowOpen [] ⟨2027, 5, 3⟩ ⟨2027, 7, 2⟩ false
#guard !opinionWindowOpen [] ⟨2027, 5, 3⟩ ⟨2027, 7, 5⟩ false
#guard opinionWindowOpen [] ⟨2027, 5, 3⟩ ⟨2027, 7, 5⟩ true

def caseOk : EBA.BreachCase :=
  ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, none, some ⟨2027, 7, 20⟩, false⟩

#guard caseOk.recommendationTimely []
#guard caseOk.opinionTimely []
#guard EBA.InstitutionDecision.allowed ⟨true, true, true, true, true⟩
#guard !EBA.InstitutionDecision.allowed ⟨true, false, true, true, true⟩

/-! ## Arts. 18 and 19 -/

def emergencyFeb : Emergency := ⟨⟨2027, 2, 1⟩, 0, none⟩

#guard emergencyFeb.inForce ⟨2027, 2, 15⟩
#guard !emergencyFeb.inForce ⟨2027, 3, 1⟩
-- Request received Monday 4 January 2027: disagreement presumed after Thursday 4 March.
#guard Date.ofDays (presumedDisagreementAfter [] ⟨2027, 1, 4⟩) == ⟨2027, 3, 4⟩
#guard !(EBA.Mediation.mk ⟨2027, 4, 30⟩ false).mayDecide ⟨2027, 4, 30⟩

/-! ## Art. 44: the Chairperson and 27 heads of national authorities (population 10 each) -/

def chairYes : Member := ⟨true, 0, true, .inFavour⟩
def chairNo : Member := ⟨true, 0, true, .against⟩
def chairAway : Member := ⟨true, 0, false, .inFavour⟩
def headYes : Member := ⟨false, 10, true, .inFavour⟩
def headNo : Member := ⟨false, 10, true, .against⟩
def headAway : Member := ⟨false, 10, false, .against⟩

-- 15 of 28 in favour, but only 14 heads: simple majority without a qualified majority.
def boardA : Board := chairYes :: (List.replicate 14 headYes ++ List.replicate 13 headNo)
-- 18 heads in favour (66.7 % of the population), the Chairperson against.
def boardB : Board := chairNo :: (List.replicate 18 headYes ++ List.replicate 9 headNo)
-- 21 of 28 in favour: exactly three quarters.
def boardC : Board := chairYes :: (List.replicate 20 headYes ++ List.replicate 7 headNo)
-- Written procedure: 5 objections, 3 approvals, the rest silent.
def boardW : Board :=
  chairAway :: (List.replicate 5 headNo ++ List.replicate 3 headYes ++ List.replicate 19 headAway)

#guard adopted .other boardA
#guard !adopted .standards boardA
-- The Chairperson's vote cannot turn boardA into a qualified majority.
#guard qualifiedMajority boardA == qualifiedMajority (chairNo :: boardA.tail)
#guard adopted .standards boardB
#guard adopted .productIntervention boardB
#guard adopted .budget boardB
-- Art. 18(3), (4): simple majority suffices (no double majority as in the EBA text).
#guard adopted .emergency boardA
#guard !adopted .panels boardB
#guard adopted .panels boardC
-- Art. 44(4): the two readings of the objection threshold differ on boardW.
#guard objectedVotesCast boardW
#guard !objectedByMembers boardW
#guard !adopted .breachMediationPeerReview boardW
#guard adopted .breachMediationPeerReview boardB
-- Three members object to the written procedure: simple majority under Art. 44(1).
#guard !adopted .breachMediationPeerReview boardW 3
#guard adopted .breachMediationPeerReview boardA 3
-- Written procedure launched Monday 1 March 2027: votes by Thursday 11 March 2027.
#guard Date.ofDays (writtenVoteDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 3, 11⟩

/-! ## Arts. 45, 45a and 48 -/

#guard managementBoardAdopted 4 false
#guard !managementBoardAdopted 4 true
#guard managementBoardAdopted 5 true
-- Elected 1 January 2027: term ends 1 July 2029, or 1 January 2032 if extended.
#guard managementBoardTermEnd ⟨2027, 1, 1⟩ false == ⟨2029, 7, 1⟩
#guard managementBoardTermEnd ⟨2027, 1, 1⟩ true == ⟨2032, 1, 1⟩
-- Chairperson taking office 1 March 2027: evaluation from 1 June 2031, term ends 1 March 2032,
-- or 1 March 2037 if extended.
#guard evaluationStart ⟨2027, 3, 1⟩ == ⟨2031, 6, 1⟩
#guard chairTermEnd ⟨2027, 3, 1⟩ false == ⟨2032, 3, 1⟩
#guard chairTermEnd ⟨2027, 3, 1⟩ true == ⟨2037, 3, 1⟩
#guard mayExtendChair 0 true true
#guard !mayExtendChair 1 true true
#guard !mayExtendChair 0 false true

/-! ## Arts. 58 and 60 -/

#guard appealMemberTermEnd ⟨2026, 10, 1⟩ false == ⟨2031, 10, 1⟩
#guard !EBA.AppealVote.adopted ⟨4, 0⟩ true
#guard EBA.AppealVote.adopted ⟨4, 1⟩ true
-- Decision notified Wednesday 10 March 2027: appeal by Thursday 10 June 2027.
#guard Date.ofDays (appealDeadline [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩) == ⟨2027, 6, 10⟩
#guard appealTimely [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩ ⟨2027, 6, 10⟩
#guard !appealTimely [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩ ⟨2027, 6, 11⟩
-- Appeal lodged Thursday 10 June 2027: the Board of Appeal decides by Friday 10 September 2027
-- (three months, not two).
#guard Date.ofDays (boardDecisionDeadline [] ⟨2027, 6, 10⟩) == ⟨2027, 9, 10⟩
#guard Date.ofDays (boardDecisionDeadline [] ⟨2027, 6, 10⟩) != ⟨2027, 8, 10⟩
#guard contestedDecisionApplies false

end EuLaw.Banking.EIOPA.Tests
