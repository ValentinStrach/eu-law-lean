import EuLawLean.Economy.ECBSanctions

/-!
# Powers of the ECB to impose sanctions (Regulation (EC) No 2532/98): tests

Worked cases for `ECBSanctions.lean`, checked against the consolidated text
01998R2532-20150204. Amounts in euro cents. The undertakings, turnovers, profits and dates are
hypothetical. The holiday list is a sample (1 January, Good Friday, Easter Monday, 1 May,
9 May, 25 and 26 December 2026), not an official ECB calendar.
-/

namespace EuLaw.Economy.ECBSanctionsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Economy.ECBSanctions

def hol : List Date :=
  [⟨2026, 1, 1⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 9⟩, ⟨2026, 12, 25⟩,
    ⟨2026, 12, 26⟩]

/-! ## Art. 1(3): undertakings -/

-- A Frankfurt branch of a bank with its head office outside the euro area, bound by the ECB
-- minimum reserve Regulation: an undertaking.
def branch : Person := ⟨false, true, true⟩
#guard branch.isUndertaking

-- A ministry acting in the exercise of its public powers: not an undertaking.
def ministry : Person := ⟨true, true, true⟩
#guard !ministry.isUndertaking

-- A bank established only outside the euro area: not an undertaking.
#guard !(Person.isUndertaking ⟨false, false, true⟩)

-- Art. 1a(2): the regime follows the task.
#guard regimeOf false == .general
#guard regimeOf true == .supervisory

/-! ## Art. 2(1): general limits -/

-- A minimum reserve breach: fines up to EUR 500 000.
def reserveCase : Case := { regime := .general }
#guard reserveCase.fineCap == 50000000
#guard reserveCase.fineWithinLimit 50000000
#guard !reserveCase.fineWithinLimit 50000001
#guard reserveCase.dailyCap == 1000000

-- Arts. 2(1), 6(1): a specific Council Regulation setting a different cap prevails.
def specificCase : Case := { regime := .general, specificFineCap := some 20000000 }
#guard specificCase.fineCap == 20000000

-- Art. 2(1)(b): decision notified on 2 March 2026; the six months give 184 days.
#guard penaltyWindow ⟨2026, 3, 2⟩ == 184
#guard penaltyWindow ⟨2026, 8, 31⟩ == 181
-- An infringement continuing 200 complete days: only 184 days are charged, at most
-- EUR 1 840 000.
#guard penaltyDays ⟨2026, 3, 2⟩ 200 == 184
#guard reserveCase.maxPenalty ⟨2026, 3, 2⟩ 200 == 184000000
-- Ceasing after 40 complete days: 40 days.
#guard reserveCase.maxPenalty ⟨2026, 3, 2⟩ 40 == 40000000
#guard reserveCase.penaltyWithinLimit ⟨2026, 3, 2⟩ 40 1000000 40
#guard !reserveCase.penaltyWithinLimit ⟨2026, 3, 2⟩ 40 1000000 41
#guard !reserveCase.penaltyWithinLimit ⟨2026, 3, 2⟩ 200 1000001 10

/-! ## Art. 4a: supervisory limits -/

-- A significant bank with a turnover of EUR 2 billion, profits of EUR 5 million: the cap is
-- 10 % of turnover, EUR 200 million.
def bank : Turnover := ⟨200000000000, none⟩
def bankCase : Case := { regime := .supervisory, profits := some 500000000, turnover := bank }
#guard bankCase.fineCap == 20000000000
-- Profits of EUR 150 million: twice the profits, EUR 300 million, is higher.
#guard supervisoryFineCap (some 15000000000) bank == 30000000000
-- Profits that cannot be determined: 10 % of turnover.
#guard supervisoryFineCap none bank == 20000000000

-- Art. 4a(2)(a): a subsidiary with EUR 1 billion of its own and a parent with EUR 50 billion of
-- consolidated turnover: cap EUR 5 billion.
def subsidiary : Turnover := ⟨100000000000, some 5000000000000⟩
#guard supervisoryFineCap none subsidiary == 500000000000

-- Art. 4a(1)(b), (2)(b): average daily turnover EUR 5 479 452.05, cap EUR 273 972.60 a day.
#guard bank.averageDaily == 547945205
#guard bankCase.dailyCap == 27397260
-- 184 days from the stipulated date of 2 March 2026.
#guard bankCase.maxPenalty ⟨2026, 3, 2⟩ 365 == 27397260 * 184

-- A small bank with EUR 10 000 of turnover: cap EUR 1 000, below the general EUR 500 000.
#guard supervisoryFineCap none ⟨1000000, none⟩ == 100000

/-! ## Art. 2(2) to (4) -/

def thorough : Assessment :=
  ⟨true, [.seriousness, .size], [.conduct, .seriousness, .size]⟩
def missing : Assessment := ⟨true, [.seriousness, .priorSanctions], [.seriousness]⟩
#guard thorough.sound
#guard !missing.sound
#guard fineLawful reserveCase thorough 30000000
#guard !fineLawful reserveCase missing 30000000
#guard !fineLawful reserveCase thorough 60000000
#guard Circumstance.all.length == 6

-- Art. 2(4): the reporting duty remains unless the decision exempts.
#guard dutyRemains true false
#guard !dutyRemains true true

/-! ## Art. 3: general procedure -/

#guard mayInitiate .ecb none false
#guard mayInitiate .ecb (some .ncb) true
#guard mayInitiate .ncb (some .ecb) true
#guard !mayInitiate .ncb none false
#guard Power.all.length == 4

#guard Notification.complete ⟨true, true, true, true⟩
#guard !Notification.complete ⟨true, true, true, false⟩
#guard !Notification.complete ⟨true, false, false, false⟩

-- Art. 3(3): notified Monday 2 March 2026; the defence limit may not end before 1 April.
#guard periodEnd hol ⟨2026, 3, 2⟩ (.days 30) == Date.toDays ⟨2026, 4, 1⟩
#guard defenceLimitLawful hol ⟨2026, 3, 2⟩ (Date.toDays ⟨2026, 4, 1⟩)
#guard !defenceLimitLawful hol ⟨2026, 3, 2⟩ (Date.toDays ⟨2026, 3, 31⟩)

-- Art. 3(6): Executive Board decision received on 2 March 2026; request by 1 April. Received
-- on 6 March: the thirtieth day is Easter Sunday 5 April, Easter Monday is a holiday, so
-- Tuesday 7 April.
#guard reviewRequestDeadline hol ⟨2026, 3, 2⟩ == Date.toDays ⟨2026, 4, 1⟩
#guard reviewRequestDeadline hol ⟨2026, 3, 6⟩ == Date.toDays ⟨2026, 4, 7⟩

-- Art. 3(8)(a): no request: final from 2 April 2026; enforcement must start by 2 October.
def noRequest : Review := { received := ⟨2026, 3, 2⟩ }
#guard noRequest.finalFrom hol == Date.toDays ⟨2026, 4, 2⟩
#guard !noRequest.mayEnforce hol (Date.toDays ⟨2026, 4, 1⟩)
#guard noRequest.mayEnforce hol (Date.toDays ⟨2026, 4, 2⟩)
#guard enforcementStartDeadline hol (noRequest.finalFrom hol) == Date.toDays ⟨2026, 10, 2⟩

-- Art. 3(7), (8)(b): request on 20 March; the Governing Council has until 20 May.
def silent : Review := { received := ⟨2026, 3, 2⟩, request := some ⟨2026, 3, 20⟩ }
#guard councilDecisionDeadline hol ⟨2026, 3, 20⟩ == Date.toDays ⟨2026, 5, 20⟩
#guard silent.finalFrom hol == Date.toDays ⟨2026, 5, 21⟩
#guard silent.judicialReviewOfBoardDecision hol (Date.toDays ⟨2026, 5, 21⟩)
#guard !silent.judicialReviewOfBoardDecision hol (Date.toDays ⟨2026, 5, 20⟩)
-- Decision notified on 12 May: final that day.
def decided : Review := { silent with councilNotified := some ⟨2026, 5, 12⟩ }
#guard decided.finalFrom hol == Date.toDays ⟨2026, 5, 12⟩
#guard !decided.judicialReviewOfBoardDecision hol (Date.toDays ⟨2026, 6, 1⟩)
-- A request on 2 April is late and changes nothing.
def late : Review := { received := ⟨2026, 3, 2⟩, request := some ⟨2026, 4, 2⟩ }
#guard late.finalFrom hol == noRequest.finalFrom hol

-- Art. 3(10), (11).
#guard !nationalProcedureAllowed true false
#guard nationalProcedureAllowed true true
#guard nationalProcedureAllowed false false
#guard bearsCosts true

/-! ## Art. 4: general time limits -/

-- Infringement ended 31 January 2022, known on 10 February 2026: the five years end on
-- Sunday 31 January 2027, so Monday 1 February 2027, before the one year from knowledge.
#guard initiationDeadline hol ⟨2026, 2, 10⟩ ⟨2022, 1, 31⟩ == Date.toDays ⟨2027, 2, 1⟩
-- Infringement ended 30 June 2025: one year from knowledge, 10 February 2027.
#guard initiationDeadline hol ⟨2026, 2, 10⟩ ⟨2025, 6, 30⟩ == Date.toDays ⟨2027, 2, 10⟩
-- Art. 4(2): initiated on 2 March 2026, sanction by 2 March 2027.
#guard sanctionDeadline hol ⟨2026, 3, 2⟩ == Date.toDays ⟨2027, 3, 2⟩

/-! ## Art. 4b: supervisory procedure -/

def proc : SupervisoryProcedure :=
  { findingsNotified := Date.toDays ⟨2026, 4, 15⟩, informsOfRights := true,
    submissionLimit := Date.toDays ⟨2026, 5, 15⟩, limitReasonable := true, fileAccess := true,
    draftToSupervisoryBoard := Date.toDays ⟨2026, 5, 25⟩,
    draftToGoverningCouncil := Date.toDays ⟨2026, 6, 1⟩ }
#guard proc.defenceRespected
#guard !({ proc with fileAccess := false } : SupervisoryProcedure).defenceRespected
#guard !({ proc with draftToSupervisoryBoard := Date.toDays ⟨2026, 4, 10⟩ } :
  SupervisoryProcedure).defenceRespected
#guard mustConsiderSubmission (Date.toDays ⟨2026, 5, 15⟩) (Date.toDays ⟨2026, 5, 15⟩)
#guard !mustConsiderSubmission (Date.toDays ⟨2026, 5, 15⟩) (Date.toDays ⟨2026, 5, 18⟩)
#guard !fileAccessTo true
#guard !hearingPublic
-- Art. 26(8) SSMR: no objection, adopted; an objection on 10 June (within ten working days),
-- not adopted.
#guard proc.adopted hol
#guard !({ proc with councilObjection := some (Date.toDays ⟨2026, 6, 10⟩) } :
  SupervisoryProcedure).adopted hol
-- Art. 24 SSMR: request to the Administrative Board of Review within one month.
#guard aborRequestDeadline hol ⟨2026, 6, 1⟩ == Date.toDays ⟨2026, 7, 1⟩

/-! ## Art. 4c: supervisory time limits -/

-- Infringement ceased 30 June 2020, no interruption: five years, Monday 30 June 2025.
def ceased : SupervisoryLimitation := { start := ⟨2020, 6, 30⟩ }
#guard ceased.expiry [] == Date.toDays ⟨2025, 6, 30⟩
-- Interruptions notified on 15 May 2024 and 3 April 2028 would run to 2033, but the ten years
-- end on Sunday 30 June 2030, so Monday 1 July 2030.
def interrupted : SupervisoryLimitation :=
  { ceased with interruptions := [⟨2024, 5, 15⟩, ⟨2028, 4, 3⟩] }
#guard interrupted.expiry [] == Date.toDays ⟨2030, 7, 1⟩
#guard !interrupted.timeBarred [] ⟨2030, 7, 1⟩
#guard interrupted.timeBarred [] ⟨2030, 7, 2⟩
-- Art. 4c(3): 400 days before the Administrative Board of Review and the Court.
#guard ({ interrupted with extensionDays := 400 } : SupervisoryLimitation).expiry [] ==
  Date.toDays ⟨2031, 8, 4⟩
-- An act notified after expiry does not revive the period.
#guard ({ ceased with interruptions := [⟨2026, 5, 15⟩] } : SupervisoryLimitation).expiry [] ==
  Date.toDays ⟨2025, 6, 30⟩

-- Art. 4c(4), (5)(a): decision of 15 January 2026, payment due 16 March 2026; five years from
-- the payment deadline end on Sunday 16 March 2031, so Monday 17 March.
def enf : Enforcement := { decision := ⟨2026, 1, 15⟩, paymentDeadline := ⟨2026, 3, 16⟩ }
#guard enf.expiry [] == Date.toDays ⟨2031, 3, 17⟩
-- Counterexample to an absolute limit: enforcement acts in 2030 and 2034 carry the right to
-- 1 June 2039, more than ten years after the decision.
#guard ({ enf with interruptions := [⟨2030, 2, 1⟩, ⟨2034, 6, 1⟩] } : Enforcement).expiry [] ==
  Date.toDays ⟨2039, 6, 1⟩

/-! ## Art. 1a(3): publication -/

def plain : PublicationFacts := ⟨false, false, false⟩
def unstable : PublicationFacts := ⟨true, false, true⟩
#guard modeAllowed plain .named
#guard !modeAllowed plain .anonymised
#guard !modeAllowed unstable .named
#guard modeAllowed unstable .anonymised
#guard modeAllowed unstable .postponed
#guard !modeAllowed ⟨false, true, false⟩ .postponed
#guard mustPublish .supervisory
#guard !mustPublish .general
-- Published 1 July 2026: may be removed from 1 July 2031, not before.
#guard retentionLawful ⟨2026, 7, 1⟩ ⟨2031, 7, 1⟩
#guard !retentionLawful ⟨2026, 7, 1⟩ ⟨2031, 6, 30⟩

/-! ## Art. 7 -/

#guard appliesFrom true == ⟨1998, 11, 27⟩
#guard appliesFrom false == ⟨1999, 1, 1⟩

end EuLaw.Economy.ECBSanctionsTests
