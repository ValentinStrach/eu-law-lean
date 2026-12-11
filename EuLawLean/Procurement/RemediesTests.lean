import EuLawLean.Procurement.Remedies

/-!
# Tests: Directive 89/665/EEC (Remedies Directive)

Invented tenders in December 2026 and early 2027. Monday 7 December 2026; public holidays
25 and 26 December 2026 and 1 January 2027 (as in many Member States).
-/

namespace EuLaw.Procurement.Remedies.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.Remedies

/-- Holidays used in the tests (Art. 2 of Regulation 1182/71 makes them national). -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-- A Member State counting under Regulation 1182/71 with the 15-day rule (Art. 2a(2)). -/
def ms : Transposition := { holidays := hol }

/-- The same with plain calendar counting. -/
def msCal : Transposition := { holidays := hol, counting := .calendar }

/-- The same with the 10-days-from-receipt rule. -/
def msReceipt : Transposition := { holidays := hol, otherRule := .tenFromReceipt }

/-- Award decision of Monday 7 December 2026 by e-mail (Art. 2a(2)). -/
def emailDec7 : Communication := { sent := ⟨2026, 12, 7⟩, received := ⟨2026, 12, 7⟩, means := .electronic }

/-- The same decision by post, received Monday 14 December (Art. 2a(2)). -/
def postDec7 : Communication := { sent := ⟨2026, 12, 7⟩, received := ⟨2026, 12, 14⟩, means := .other }

/-! ## Standstill (Art. 2a(2)) -/

-- E-mail on 7 December: the period runs from 8 December and its tenth day is Thursday
-- 17 December; the contract may be signed on 18 December, not on 17 December.
#guard Date.ofDays (standstillEnd ms emailDec7) == ⟨2026, 12, 17⟩
#guard !afterStandstill ms emailDec7 ⟨2026, 12, 17⟩
#guard afterStandstill ms emailDec7 ⟨2026, 12, 18⟩
-- Post, 15 days from sending: Tuesday 22 December.
#guard Date.ofDays (standstillEnd ms postDec7) == ⟨2026, 12, 22⟩
-- Post, 10 days from receipt on 14 December: Thursday 24 December.
#guard Date.ofDays (standstillEnd msReceipt postDec7) == ⟨2026, 12, 24⟩
-- E-mail on 15 December: the tenth day is Friday 25 December (holiday); under 1182/71 the
-- period runs to Monday 28 December, with calendar counting it ends on 25 December.
#guard Date.ofDays (standstillEnd ms { emailDec7 with sent := ⟨2026, 12, 15⟩ }) == ⟨2026, 12, 28⟩
#guard Date.ofDays (standstillEnd msCal { emailDec7 with sent := ⟨2026, 12, 15⟩ }) == ⟨2026, 12, 25⟩

/-- Counterexample (Art. 2a(2)): the 15-day period for non-electronic communication ends later
    than the 10-day electronic period for a decision sent the same day. -/
theorem post_ends_later : standstillEnd ms emailDec7 < standstillEnd ms postDec7 := by decide

/-- Counterexample (Art. 2a(2)): the 10-days-from-receipt rule can end later than the 15-day rule,
    when the post takes a week. -/
theorem receipt_rule_can_end_later : standstillEnd ms postDec7 < standstillEnd msReceipt postDec7 := by
  decide

/-! ## Ineffectiveness (Arts. 2b, 2d, 2e) -/

/-- An open tender for school buses with two concerned losing tenderers; the contract is signed
    on 15 December, inside the standstill period, the losing tenderer could not apply in time,
    and its tender was wrongly scored (Art. 2d(1)(b)). -/
def buses : Award :=
  { decision := some emailDec7, concluded := ⟨2026, 12, 15⟩,
    otherTenderers := [{}, {}], deprivedOfRemedies := true, substantiveInfringement := true,
    affectedChances := true }

#guard standstillBreach ms buses
#guard outcome ms buses == .ineffective
-- Non-vacuity witness for `ineffective_of_standstill_breach`.
example : groundB ms buses = true ∧ outcome ms buses = .ineffective :=
  ineffective_of_standstill_breach ms buses emailDec7 rfl (by decide) (by decide) rfl rfl rfl
    (by decide)
-- Signed on 18 December, after the standstill: no ineffectiveness.
#guard outcome ms { buses with concluded := ⟨2026, 12, 18⟩ } == .effective
-- Without the substantive infringement: Art. 2e(1), ineffectiveness or alternative penalties.
#guard outcome ms { buses with substantiveInfringement := false } == .ineffectiveOrPenalties
-- Art. 2d(3): direct economic interests never save the contract; a non-economic general
-- interest does, with alternative penalties; a Member State that did not adopt Art. 2d(3)
-- cannot maintain it.
#guard outcome ms { buses with reason := .economicDirect } == .ineffective
#guard outcome ms { buses with reason := .economicIndirect false } == .ineffective
#guard outcome ms { buses with reason := .economicIndirect true } == .alternativePenalties
#guard outcome ms { buses with reason := .nonEconomic } == .alternativePenalties
#guard outcome { ms with generalInterest := false } { buses with reason := .nonEconomic } ==
  .ineffective
/-- A tenderer whose notified exclusion was held lawful (Art. 2a(2) second subparagraph). -/
def excludedLawful : Tenderer :=
  { excluded := true, exclusionNotified := true, exclusionHeldLawful := true }

/-- A reply of the authority by e-mail on Wednesday 9 December (Art. 1(5)). -/
def reply9 : Communication := { emailDec7 with sent := ⟨2026, 12, 9⟩ }

-- Art. 2b(b): the losing tenderers were definitively excluded (exclusion notified and held
-- lawful), so the awardee is the only tenderer concerned and the standstill may be disapplied.
#guard soleTenderer { buses with otherTenderers := [excludedLawful] }
#guard outcome ms { buses with otherTenderers := [excludedLawful] } == .effective
-- An exclusion not yet notified is not definitive: the tenderer is still concerned.
#guard (({ excluded := true, exclusionHeldLawful := true } : Tenderer).concerned)
-- A candidate informed of its rejection before the award decision is not concerned.
#guard !(({ rejectionInformedBefore := true } : Candidate).concerned)
-- The derogation needs the Member State to adopt it.
#guard outcome { ms with derogationSoleTenderer := false } { buses with otherTenderers := [excludedLawful] } == .ineffective

-- Art. 2(3): an application to an independent body decided on 21 December; signing on
-- 18 December breaches the suspension even though the standstill had expired.
#guard breach23 ms { buses with concluded := ⟨2026, 12, 18⟩, reviewDecision := some ⟨2026, 12, 21⟩ }
#guard !breach23 ms { buses with concluded := ⟨2026, 12, 21⟩, reviewDecision := some ⟨2026, 12, 21⟩ }
-- Art. 1(5): an application to the authority, replied to by e-mail on 9 December, suspends
-- conclusion to the end of 19 December (Saturday, so Monday 21 December under 1182/71).
#guard breach15 ms { buses with concluded := ⟨2026, 12, 18⟩, authorityReply := some reply9 }
#guard !breach15 ms { buses with concluded := ⟨2026, 12, 22⟩, authorityReply := some reply9 }

/-- A direct award of IT services in January 2027 although a contract notice was required
    (Art. 2d(1)(a)), signed on Wednesday 20 January 2027. -/
def directAward : Award :=
  { noticePublished := false, concluded := ⟨2027, 1, 20⟩, authorityConsidersLawful := true }

/-- A VEAT notice published on Monday 4 January 2027 (Art. 3a). -/
def veat : VeatNotice := { published := ⟨2027, 1, 4⟩ }

#guard outcome ms directAward == .ineffective
-- Counterexample: the VEAT notice saves the direct award (Art. 2d(4)).
#guard outcome ms { directAward with veat := some veat } == .effective
-- Concluded on 14 January, the tenth day after publication: not saved.
#guard outcome ms { directAward with veat := some veat, concluded := ⟨2027, 1, 14⟩ } == .ineffective
#guard outcome ms { directAward with veat := some veat, concluded := ⟨2027, 1, 15⟩ } == .effective
-- A notice without the justification of Art. 3a(c) does not save it.
#guard outcome ms { directAward with veat := some { veat with justification := false } } ==
  .ineffective
-- Nor does it if the authority does not itself consider the direct award lawful.
#guard outcome ms { directAward with veat := some veat, authorityConsidersLawful := false } ==
  .ineffective

/-- Counterexample (Art. 2d(4)): the ex ante transparency notice saves a direct award that would
    otherwise be ineffective. -/
theorem veat_saves_direct_award :
    outcome ms directAward = .ineffective ∧
    outcome ms { directAward with veat := some veat } = .effective := by decide

/-- A call-off from a framework agreement without reopening competition in breach of
    Art. 33(4)(c) of Directive 2014/24/EU, for central government services worth EUR 150 000
    (Arts. 2b(c), 2d(1)(c)). -/
def callOffAward : Award :=
  { callOff := true, callOffInfringement := true,
    aboveThreshold := aboveThreshold thresholds2026 { type := .services, authority := .central }
      150000,
    concluded := ⟨2026, 12, 10⟩ }

#guard callOffAward.aboveThreshold
#guard outcome ms callOffAward == .ineffective
-- Art. 2d(5): award decision sent with reasons, standstill respected: saved.
#guard outcome ms
  { callOffAward with authorityConsidersLawful := true, decision := some emailDec7,
                      concluded := ⟨2026, 12, 18⟩ } == .effective
-- Below the threshold (EUR 130 000 against the 2026 central threshold of EUR 140 000): no ground (c).
#guard !aboveThreshold thresholds2026 { type := .services, authority := .central } 130000
#guard outcome ms { callOffAward with aboveThreshold := false } == .effective

-- Art. 2d(2), Art. 2e(2).
#guard Consequence.prospective.requiresPenalties
#guard !Measure.damages.isAlternativePenalty

/-! ## Time limits (Arts. 2c, 2f) and Uniplex -/

-- Art. 2c: review of the e-mailed decision of 7 December possible up to 17 December.
#guard reviewInTime ms emailDec7 ⟨2026, 12, 17⟩
#guard !reviewInTime ms emailDec7 ⟨2026, 12, 18⟩
-- Decision published on 4 January 2027 without individual notification: 14 January.
#guard Date.ofDays (publishedDecisionLimitEnd ms ⟨2027, 1, 4⟩) == ⟨2027, 1, 14⟩
-- C-406/08 Uniplex: a 30-day national limit runs from when the tenderer knew of the
-- infringement (1 February 2027), not from the decision: 3 March 2027.
#guard Date.ofDays (uniplexEnd ms ⟨2027, 2, 1⟩ 30) == ⟨2027, 3, 3⟩

-- Art. 2f: contract concluded on Friday 15 January 2027.
-- Adequate award notice published 1 February 2027: 30 days to Wednesday 3 March 2027.
#guard Date.ofDays (ineffectivenessLimitEnd ms (some ⟨⟨2027, 2, 1⟩, true⟩) ⟨2027, 1, 15⟩) ==
  ⟨2027, 3, 3⟩
-- No justification in the notice: only the six-month long-stop, Thursday 15 July 2027.
#guard Date.ofDays (ineffectivenessLimitEnd ms (some ⟨⟨2027, 2, 1⟩, false⟩) ⟨2027, 1, 15⟩) ==
  ⟨2027, 7, 15⟩
-- A notice published on 1 July 2027: the long-stop still cuts the period on 15 July.
#guard Date.ofDays (ineffectivenessLimitEnd ms (some ⟨⟨2027, 7, 1⟩, true⟩) ⟨2027, 1, 15⟩) ==
  ⟨2027, 7, 15⟩
#guard ineffectivenessInTime ms (some ⟨⟨2027, 2, 1⟩, true⟩) ⟨2027, 1, 15⟩ ⟨2027, 3, 3⟩
#guard !ineffectivenessInTime ms (some ⟨⟨2027, 2, 1⟩, true⟩) ⟨2027, 1, 15⟩ ⟨2027, 3, 4⟩

/-! ## Scope, standing, powers, corrective mechanism (Arts. 1 to 3) -/

#guard inScope thresholds2026 { type := .works, authority := .subCentral } .publicContract 6000000
  false false
#guard !inScope thresholds2026 { type := .works, authority := .subCentral } .publicContract
  6000000 false true
#guard !inScope thresholds2026 { type := .works, authority := .subCentral } .publicContract
  5000000 false false
#guard inScope thresholds2026 { type := .works, authority := .subCentral } .concession 0 true false
#guard hasStanding true .risksHarm
#guard !hasStanding true .noHarm
#guard !hasStanding false .harmed
#guard availablePowers true true == [.damages]
#guard availablePowers true false == requiredPowers
#guard mayRefuseInterim true 10 5
#guard !mayRefuseInterim false 10 5
#guard !nonJudicialBodyCompliant false true false
-- Art. 3: notification received Monday 7 December 2026: reply by Monday 28 December 2026.
#guard Date.ofDays (replyDeadline ms ⟨2026, 12, 7⟩) == ⟨2026, 12, 28⟩
#guard !commissionMayInvoke true true true
#guard followUpDue .suspended false
#guard !followUpDue .corrected true

end EuLaw.Procurement.Remedies.Tests
