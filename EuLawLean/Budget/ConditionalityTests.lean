import EuLawLean.Budget.Conditionality

/-!
# Regulation (EU, Euratom) 2020/2092: tests with stylised cases

Every case is invented: dates, Member States and programmes are not those of any real
procedure. No public holidays are assumed unless stated.
-/

namespace EuLaw.Budget.ConditionalityTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Budget.Conditionality
open EuLaw.Institutions (Ballot Vote)

/-- Day number of a date, to compare with the deadlines. -/
def day (d : Date) : Nat := d.toDays

/-! ## Art. 10 and Art. 9: dates -/

#guard entryIntoForce == ⟨2021, 1, 11⟩
#guard applicationDate == ⟨2021, 1, 1⟩
#guard reportDeadline == ⟨2024, 1, 12⟩

/-! ## Art. 4: conditions -/

/-- Art. 4(2)(a) and (d): captured procurement authorities, courts unable to review them,
serious risk to cohesion funds with a genuine link. -/
def captured : Situation :=
  { indications := [.judicialIndependence], breached := [.judicialProtection, .legality],
    concerns := [.implementingAuthorities, .judicialReview], effect := .seriousRisk,
    sufficientlyDirect := true }
#guard captured.conditionsMet

/-- Art. 4(1): a general press-freedom concern with no link to the budget. -/
def generalConcern : Situation :=
  { indications := [.limitedRemedies], breached := [.equality], concerns := [.otherRelevant],
    effect := .seriousRisk, sufficientlyDirect := false }
#guard !generalConcern.conditionsMet

-- Art. 3: indications alone, nothing established under Art. 4.
#guard !({ indications := [.judicialIndependence, .arbitraryDecisions, .limitedRemedies] } : Situation).conditionsMet
-- Art. 4(1): no effect and no serious risk.
#guard !({ captured with effect := .none } : Situation).conditionsMet
-- Art. 4(2): a breach that concerns none of the listed matters.
#guard !({ captured with concerns := [] } : Situation).conditionsMet

/-! ## Art. 5: measures -/

-- Art. 5(1)(b)(ii): suspension of commitments of a cohesion programme.
#guard mayAdopt captured .suspendCommitments .shared .other
-- Art. 5(1)(a)(ii): a ban on new commitments with a regional authority as recipient.
#guard mayAdopt captured .noNewCommitments .directOrIndirect (.government (.publicAuthority .regional))
-- Art. 5(1)(a): a private grant recipient under direct management cannot be targeted.
#guard !mayAdopt captured .noNewCommitments .directOrIndirect .other
-- Art. 5(1): a shared-management measure does not fit direct management.
#guard !mayAdopt captured .reducePrefinancing .directOrIndirect (.government .memberStateOrganisation)
-- Art. 5(1): no measure without the Art. 4 conditions.
#guard !mayAdopt generalConcern .suspendCommitments .shared .other
-- Art. 5(2): obligations towards final recipients persist unless the decision provides otherwise.
#guard obligationsPersist false
#guard !obligationsPersist true
-- Art. 5(2): quarterly reports after an adoption on 15 December 2026.
#guard reportDate ⟨2026, 12, 15⟩ 1 == ⟨2027, 3, 15⟩
#guard reportDate ⟨2026, 12, 15⟩ 4 == ⟨2027, 12, 15⟩
-- Art. 5(3): untargeted measures are not proportionate.
#guard !({ impactConsidered := true, gravityConsidered := true, targeted := false, notExcessive := true } : Proportionality).ok
#guard ({ impactConsidered := true, gravityConsidered := true, targeted := true, notExcessive := true } : Proportionality).ok
-- Art. 5(4): information without proof of a formal national complaint is not admissible.
#guard !informationAdmissible false

/-! ## Art. 6: procedure -/

-- Art. 6(1): reasonable grounds, but infringement proceedings would be more effective.
#guard !notifies true true
#guard notifies true false

-- Art. 6(5): notification on 19 November 2026; limits between 19 December 2026 and 19 February 2027.
#guard limitValid ⟨2026, 11, 19⟩ ⟨2027, 1, 19⟩
#guard limitValid ⟨2026, 11, 19⟩ ⟨2026, 12, 19⟩
#guard limitValid ⟨2026, 11, 19⟩ ⟨2027, 2, 19⟩
#guard !limitValid ⟨2026, 11, 19⟩ ⟨2026, 12, 10⟩
#guard !limitValid ⟨2026, 11, 19⟩ ⟨2027, 3, 1⟩

-- Art. 6(6): no reply by the limit of 19 January 2027: indicative assessment by 19 February.
#guard assessmentEnd [] ⟨2027, 1, 19⟩ none == day ⟨2027, 2, 19⟩
-- Art. 6(7): intention letter of Monday 1 March 2027: observations by Thursday 1 April.
#guard observationsEnd [] ⟨2027, 3, 1⟩ == day ⟨2027, 4, 1⟩
-- Art. 6(9): observations received on 25 March 2027: proposal by Monday 26 April
-- (25 April 2027 is a Sunday).
#guard proposalEnd [] ⟨2027, 3, 1⟩ (some ⟨2027, 3, 25⟩) == day ⟨2027, 4, 26⟩
-- Art. 6(9): no observations: one month after 1 April, so 3 May (1 May is a Saturday).
#guard proposalEnd [] ⟨2027, 3, 1⟩ none == day ⟨2027, 5, 3⟩
-- Art. 6(10): proposal of Tuesday 20 April 2027: Council by 20 May, or 20 July if extended.
#guard councilEnd [] ⟨2027, 4, 20⟩ false == day ⟨2027, 5, 20⟩
#guard councilEnd [] ⟨2027, 4, 20⟩ true == day ⟨2027, 7, 20⟩
-- Art. 6(10) with Regulation 1182/71: a proposal of 1 December 2025 with the Christmas
-- holidays; one month ends on Thursday 1 January 2026, a holiday, so Friday 2 January.
#guard councilEnd christmas2025 ⟨2025, 12, 1⟩ false == day ⟨2026, 1, 2⟩

/-- Arts. 6(5) to 6(10): a procedure that respects every time limit. -/
def timely : Procedure :=
  { notification := ⟨2026, 11, 19⟩, limit := ⟨2027, 1, 19⟩, intention := ⟨2027, 3, 1⟩,
    observations := some ⟨2027, 3, 25⟩, proposal := ⟨2027, 4, 20⟩, exceptional := false,
    decision := ⟨2027, 5, 18⟩ }
#guard timely.inTime []

/-- Art. 6(10): a decision two months after the proposal without exceptional circumstances. -/
def late : Procedure := { timely with decision := ⟨2027, 6, 21⟩ }
#guard !late.inTime []
-- The same decision is in time when the period is extended.
#guard ({ late with exceptional := true } : Procedure).inTime []
-- Art. 6(7): observations received on 5 April 2027, after the period ending 1 April, are late.
#guard !({ timely with observations := some ⟨2027, 4, 5⟩ } : Procedure).inTime []

/-! ## Art. 4(2)(g): EPPO participation -/

-- Belgium, an original participant, took part in the EPPO in 2023.
#guard eppoCooperationRelevant .BE ⟨2023, 1, 1⟩

/-! ## Art. 6(11): qualified majority -/

/-- Art. 6(11): 20 of 27 members, each with the same stylised population, vote in favour. -/
def ballotYes : Ballot := List.replicate 20 (10, Vote.inFavour) ++ List.replicate 7 (10, Vote.against)
#guard decide (councilAdopts ballotYes)

/-- Art. 6(11): 14 members in favour are fewer than fifteen. -/
def ballotNo : Ballot := List.replicate 14 (10, Vote.inFavour) ++ List.replicate 13 (10, Vote.against)
#guard !decide (councilAdopts ballotNo)

/-! ## Art. 7: lifting -/

-- Art. 7(2): measures adopted on Tuesday 15 December 2026: reassessment by 15 December 2027.
#guard reassessmentEnd [] ⟨2026, 12, 15⟩ == day ⟨2027, 12, 15⟩
-- Art. 7(2): notification of new remedial measures on 10 June 2027: reply by 12 July
-- (10 July 2027 is a Saturday).
#guard replyEnd [] ⟨2027, 6, 10⟩ false == some (day ⟨2027, 7, 12⟩)
#guard replyEnd [] ⟨2027, 6, 10⟩ true == none
#guard outcome .remediedInPart == .proposeAdapting
#guard outcome .notRemedied == .reasonedDecision
-- Art. 7(3): commitments suspended in 2027 may be re-entered up to 2029, not in 2030.
#guard mayReenter 2027 2029
#guard !mayReenter 2027 2030
#guard reentryApplies .suspendCommitments
#guard !reentryApplies .reducePrefinancing

end EuLaw.Budget.ConditionalityTests
