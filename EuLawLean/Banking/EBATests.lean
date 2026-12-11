import EuLawLean.Banking.EBA

/-!
# Tests for the EBA Regulation 1093/2010 (`EuLaw.Banking.EBA`)

Dates are computed under Regulation 1182/71 with no public holidays unless a list is given.
Weekdays: 1 January 2027 is a Friday.
-/

namespace EuLaw.Banking.EBA.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Banking.EBA
open EuLaw.Institutions (Vote)

/-! ## Art. 1 and Art. 8(2) -/

#guard ScopeAct.reg575_2013.withinScope false
#guard !ScopeAct.dir2002_65.withinScope false
#guard ScopeAct.dir2002_65.withinScope true
#guard mayActOnUncoveredIssue .investmentFirm true
#guard !mayActOnUncoveredIssue .other true
-- C-911/19: guidelines are not open to annulment, but their validity is reviewable.
#guard !Instrument.guideline.annullable && Instrument.guideline.validityReviewable
#guard Instrument.decisionToInstitution.appealable true
#guard !Instrument.qaAnswer.binding
#guard Instrument.qaAnswer.reasonedAdviceOpen
#guard courtTarget .decisionToAuthority true == .boardOfAppealDecision
#guard courtTarget .guideline true == .authorityAct

/-! ## Arts. 10 to 15 -/

-- RTS received Friday 15 January 2027: decision by Thursday 15 April 2027, no extension.
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .rts false) == ⟨2027, 4, 15⟩
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .rts true) == ⟨2027, 4, 15⟩
-- ITS with the one-month extension: Saturday 15 May 2027, moved to Monday 17 May.
#guard Date.ofDays (commissionDeadline [] ⟨2027, 1, 15⟩ .its true) == ⟨2027, 5, 17⟩
-- Six weeks from Monday 3 May 2027: Monday 14 June 2027.
#guard Date.ofDays (resubmissionDeadline [] ⟨2027, 5, 3⟩) == ⟨2027, 6, 14⟩
#guard mayDepartFromDraft true none true
#guard mayDepartFromDraft true (some false) true
#guard !mayDepartFromDraft true none false
#guard !mayAdoptWithoutDraft true false true
#guard mayAdoptWithoutDraft true true true
#guard !consultationRequired false true
-- Art. 13: RTS notified Monday 30 November 2026. Three months: Sunday 28 February 2027, moved
-- to Monday 1 March. Extended: six months, Sunday 30 May 2027, moved to Monday 31 May.
#guard Date.ofDays (objectionDeadline [] ⟨2026, 11, 30⟩ false) == ⟨2027, 3, 1⟩
#guard Date.ofDays (objectionDeadline [] ⟨2026, 11, 30⟩ true) == ⟨2027, 5, 31⟩
-- Counterexample to "the extended period ends three months after the first period's last
-- day": that reading gives Friday 28 May 2027, three days earlier (assumption of the module).
#guard Date.ofDays (periodEnd [] ⟨2027, 2, 28⟩ (.months 3)) == ⟨2027, 5, 28⟩
#guard objectionDeadline [] ⟨2026, 11, 30⟩ true != periodEnd [] ⟨2027, 2, 28⟩ (.months 3)

def scrutinyObjected : Scrutiny := ⟨⟨2026, 11, 30⟩, false, some ⟨2027, 2, 20⟩, none, false⟩
def scrutinyLate : Scrutiny := ⟨⟨2026, 11, 30⟩, false, none, some ⟨2027, 3, 2⟩, false⟩
def scrutinyWaived : Scrutiny := ⟨⟨2026, 11, 30⟩, false, none, none, true⟩

#guard scrutinyObjected.blocked []
#guard !scrutinyObjected.mayPublishOn [] ⟨2027, 6, 1⟩
#guard !scrutinyLate.blocked []
#guard scrutinyLate.mayPublishOn [] ⟨2027, 3, 2⟩
#guard !scrutinyLate.mayPublishOn [] ⟨2027, 3, 1⟩
#guard scrutinyWaived.mayPublishOn [] ⟨2026, 12, 15⟩
#guard !scrutinyApplies .its
#guard Date.ofDays (adHocMeetingDeadline [] ⟨2027, 4, 15⟩) == ⟨2027, 5, 17⟩

/-! ## Art. 16 -/

#guard validAddressees .guideline .allAuthorities
#guard !validAddressees .guideline (.someAuthorities 3)
#guard validAddressees .recommendation (.someInstitutions 1)
#guard !validAddressees .recommendation (.someInstitutions 0)
-- Guideline issued Wednesday 21 October 2026: confirm by Monday 21 December 2026.
#guard Date.ofDays (confirmationDeadline [] ⟨2026, 10, 21⟩) == ⟨2026, 12, 21⟩

def confirmOnTime : Confirmation := ⟨⟨2026, 10, 21⟩, some (⟨2026, 12, 21⟩, .complies), false⟩
def confirmLate : Confirmation := ⟨⟨2026, 10, 21⟩, some (⟨2026, 12, 22⟩, .complies), false⟩
def explainNoReasons : Confirmation :=
  ⟨⟨2026, 10, 21⟩, some (⟨2026, 12, 1⟩, .doesNotIntendToComply), false⟩
def explainReasons : Confirmation :=
  ⟨⟨2026, 10, 21⟩, some (⟨2026, 12, 1⟩, .doesNotIntendToComply), true⟩

#guard confirmOnTime.dutyMet []
#guard !confirmLate.dutyMet []
#guard !explainNoReasons.dutyMet []
#guard explainReasons.dutyMet []
#guard explainReasons.publishedAsNonCompliant
#guard !confirmOnTime.publishedAsNonCompliant

/-! ## Art. 17 -/

-- Investigation opened Monday 1 March 2027: recommendation by Saturday 1 May, moved to Monday
-- 3 May 2027.
#guard Date.ofDays (recommendationDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 5, 3⟩
-- Recommendation received Monday 10 May 2027: ten working days end Monday 24 May; with Whit
-- Monday 17 May 2027 as a holiday, Tuesday 25 May.
#guard Date.ofDays (replyDeadline [] ⟨2027, 5, 10⟩) == ⟨2027, 5, 24⟩
#guard Date.ofDays (replyDeadline [⟨2027, 5, 17⟩] ⟨2027, 5, 10⟩) == ⟨2027, 5, 25⟩
-- Recommendation adopted Monday 3 May 2027: formal opinion by Tuesday 3 August, or Friday
-- 3 September 2027 if extended.
#guard Date.ofDays (formalOpinionDeadline [] ⟨2027, 5, 3⟩ false) == ⟨2027, 8, 3⟩
#guard Date.ofDays (formalOpinionDeadline [] ⟨2027, 5, 3⟩ true) == ⟨2027, 9, 3⟩

def caseOk : BreachCase := ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, none, some ⟨2027, 7, 20⟩, false⟩
def caseEarly : BreachCase := ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, none, some ⟨2027, 6, 1⟩, false⟩
def caseComplied : BreachCase :=
  ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, some ⟨2027, 5, 20⟩, some ⟨2027, 7, 20⟩, false⟩
def caseTooLate : BreachCase :=
  ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, none, some ⟨2027, 8, 20⟩, false⟩
def caseExtended : BreachCase :=
  ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 3⟩, ⟨2027, 5, 5⟩, none, some ⟨2027, 8, 20⟩, true⟩

#guard caseOk.recommendationTimely []
#guard caseOk.opinionTimely []
#guard !caseEarly.opinionTimely []
#guard !caseComplied.opinionTimely []
#guard !caseTooLate.opinionTimely []
#guard caseExtended.opinionTimely []
#guard InstitutionDecision.allowed ⟨true, true, true, true, true⟩
#guard !InstitutionDecision.allowed ⟨false, true, true, true, true⟩
#guard !InstitutionDecision.allowed ⟨true, true, true, false, true⟩
#guard governing true == .ebaDecision

/-! ## Arts. 18 and 19 -/

def emergencyFeb : Emergency := ⟨⟨2027, 2, 1⟩, 0, none⟩
def emergencyRenewed : Emergency := ⟨⟨2027, 2, 1⟩, 1, none⟩
def emergencyEnded : Emergency := ⟨⟨2027, 2, 1⟩, 1, some ⟨2027, 3, 10⟩⟩

#guard emergencyFeb.inForce ⟨2027, 2, 15⟩
#guard !emergencyFeb.inForce ⟨2027, 3, 1⟩
#guard emergencyRenewed.inForce ⟨2027, 3, 15⟩
#guard !emergencyEnded.inForce ⟨2027, 3, 15⟩
#guard emergencyDecisionAllowed true true true
#guard !emergencyDecisionAllowed false true true
#guard !emergencyInstitutionDecisionAllowed true true true false true
-- Request received Monday 4 January 2027: disagreement to be notified after Thursday 4 March.
#guard !mustNotifyDisagreement [] ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ false
#guard mustNotifyDisagreement [] ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ false
#guard !mustNotifyDisagreement [] ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ true
#guard !(Mediation.mk ⟨2027, 4, 30⟩ false).mayDecide ⟨2027, 4, 30⟩
#guard (Mediation.mk ⟨2027, 4, 30⟩ false).mayDecide ⟨2027, 5, 3⟩
#guard mediationInstitutionDecisionAllowed true true true

/-! ## Art. 44: hypothetical board of 21 participating and 6 non-participating members -/

def yesP : Member := ⟨10, true, true, .inFavour⟩
def yesN : Member := ⟨10, false, true, .inFavour⟩
def noN : Member := ⟨10, false, true, .against⟩
def noP : Member := ⟨10, true, true, .against⟩

-- All participating in favour, all non-participating against.
def boardSplit : Board := List.replicate 21 yesP ++ List.replicate 6 noN
-- Four non-participating in favour, two against.
def boardBoth : Board := List.replicate 21 yesP ++ List.replicate 4 yesN ++ List.replicate 2 noN
-- 23 participating and 4 non-participating (Art. 44(3b) second subparagraph).
def boardFour : Board := List.replicate 23 yesP ++ List.replicate 4 noN
def boardFourOne : Board := List.replicate 23 yesP ++ List.replicate 3 noN ++ [yesN]
-- 20 in favour of 27.
def boardTwenty : Board := List.replicate 20 yesP ++ List.replicate 1 noP ++ List.replicate 6 noN

-- Counterexample: a qualified majority in the Council sense is not enough under Art. 44(1).
#guard decide (EuLaw.Institutions.Qmv (ballot boardSplit))
#guard !adopted .standardsOrBudget boardSplit
#guard adopted .standardsOrBudget boardBoth
#guard adopted .other boardSplit
#guard !adopted .emergency boardSplit
#guard adopted .emergency boardBoth
#guard !adopted .breachOrMediation boardSplit
#guard adopted .breachOrMediation boardBoth
#guard adopted .breachOrMediation boardBoth true
#guard !adopted .breachOrMediation boardFour
#guard adopted .breachOrMediation boardFourOne
#guard adopted .panels boardSplit
#guard !adopted .panels boardTwenty

/-! ## Arts. 58 and 60 -/

#guard !AppealVote.adopted ⟨4, 0⟩ true
#guard AppealVote.adopted ⟨4, 0⟩ false
#guard AppealVote.adopted ⟨4, 1⟩ true
#guard !AppealVote.adopted ⟨3, 2⟩ true
-- Decision notified Wednesday 10 March 2027: appeal by Thursday 10 June 2027.
#guard Date.ofDays (appealDeadline [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩) == ⟨2027, 6, 10⟩
#guard appealTimely [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩ ⟨2027, 6, 10⟩
#guard !appealTimely [] (some ⟨2027, 3, 10⟩) ⟨2027, 3, 31⟩ ⟨2027, 6, 11⟩
-- No notification: period runs from publication on 31 March 2027, to Wednesday 30 June.
#guard Date.ofDays (appealDeadline [] none ⟨2027, 3, 31⟩) == ⟨2027, 6, 30⟩
-- Appeal lodged Thursday 10 June 2027: Board of Appeal decides by Friday 10 September 2027.
#guard Date.ofDays (boardDecisionDeadline [] ⟨2027, 6, 10⟩) == ⟨2027, 9, 10⟩
#guard contestedDecisionApplies false
#guard !contestedDecisionApplies true

end EuLaw.Banking.EBA.Tests
