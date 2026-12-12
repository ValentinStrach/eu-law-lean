import EuLawLean.Programmes.CERV

/-!
# CERV Programme (Regulation (EU) 2021/692): tests

Worked cases for `CERV.lean`. Figures of Art. 7 checked against the OJ text; dates against the
calendar.
-/

namespace EuLaw.Programmes.CERVTests

open EuLaw.Time EuLaw.Programmes.CERV

/-! ## Period and dates -/

#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 10⟩
#guard inPeriod ⟨2027, 12, 31⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2020, 12, 31⟩

-- Art. 17(2): interim evaluation due by 1 January 2025; Art. 17(3): final by 31 December 2031.
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩

-- Art. 18(2): a delegated act amending Annex II may be adopted in 2027, not in 2028.
#guard mayAdoptDelegated ⟨2027, 6, 30⟩
#guard !mayAdoptDelegated ⟨2028, 1, 15⟩

-- Art. 18(6): notified on 15 March 2027 (a Monday): objection period ends 15 May 2027, a
-- Saturday, so Reg. 1182/71 Art. 3(4) moves it to Monday 17 May 2027; extended: 15 July 2027.
#guard Date.ofDays (objectionEnd [] ⟨2027, 3, 15⟩ false) == ⟨2027, 5, 17⟩
#guard Date.ofDays (objectionEnd [] ⟨2027, 3, 15⟩ true) == ⟨2027, 7, 15⟩
#guard delegatedInForce [] ⟨2027, 3, 15⟩ false false false ⟨2027, 5, 18⟩
#guard !delegatedInForce [] ⟨2027, 3, 15⟩ false false false ⟨2027, 5, 17⟩
-- Both institutions declare early that they will not object: in force at once.
#guard delegatedInForce [] ⟨2027, 3, 15⟩ false false true ⟨2027, 4, 1⟩
-- Extension asked: not yet in force in June.
#guard !delegatedInForce [] ⟨2027, 3, 15⟩ true false false ⟨2027, 6, 1⟩

/-! ## Budget -/

#guard envelope == 641705000
#guard additional == 800000000
#guard share envelope 4634 == 297366097
#guard share additional 2307 == 184560000

-- A plan for the additional allocation within the Art. 7(4) maxima, and one exceeding line (d).
#guard withinAdditional (fun | .a => 344000000 | .b => 184560000 | .c => 191440000 | .d => 80000000)
#guard !withinAdditional (fun | .d => 90000000 | _ => 0)

-- Art. 7(4)(d): the 10 % reserve may finance the Daphne strand; the envelope has no line (d).
#guard mayFinance true .daphne .d
#guard !mayFinance false .daphne .d
#guard mayFinance false .daphne .b
#guard !mayFinance true .citizens .a

/-! ## Minimum shares -/

-- Art. 7(5): EUR 100 million under line (a): 55 million to CSOs, 25 million of which local.
#guard CsoUse.complies ⟨100000000, 55000000, 25000000⟩
-- Local and regional below 40 % of the CSO amount: 20 of 55 million is 36 %.
#guard !CsoUse.complies ⟨100000000, 55000000, 20000000⟩
-- Exactly 50 % and 40 % of it: complies.
#guard CsoUse.complies ⟨100000000, 50000000, 20000000⟩

-- Art. 7(6) and 7(8): line (b) of EUR 169 410 120: 35 % to gender-based violence and 8 % to
-- women's rights is below the nominal shares but within ten points.
#guard EqualityUse.complies ⟨169410120, 59293542, 13552810⟩
#guard !EqualityUse.meetsNominal ⟨169410120, 59293542, 13552810⟩
-- 29 % to gender-based violence: more than ten points below 40 %.
#guard !EqualityUse.complies ⟨100, 29, 20⟩

-- Art. 7(7): 60 % democratic participation, 20 % remembrance: complies under both readings.
#guard CitizensUse.complies ⟨100, 60, 20⟩
#guard CitizensUse.remembranceTargetReading ⟨100, 60, 20⟩
-- 30 % remembrance: fine under the floor reading, too much under the target reading.
#guard CitizensUse.complies ⟨100, 60, 30⟩
#guard !CitizensUse.remembranceTargetReading ⟨100, 60, 30⟩
-- 50 % democratic participation: below 55 %.
#guard !CitizensUse.complies ⟨100, 50, 20⟩

/-! ## Grants and cumulative funding -/

-- A EUR 250 000 action at the usual 90 % rate: EUR 225 000 grant.
#guard grant 250000 90 == 225000
-- Rounding down: 90 % of EUR 1 001 is EUR 900.
#guard grant 1001 90 == 900

-- Art. 13(1): CERV EUR 60 000 on staff costs, ESF+ EUR 30 000 on equipment, for EUR 100 000.
def cervC : Contribution := ⟨"CERV", 60000, [1, 2]⟩
def esfC : Contribution := ⟨"ESF+", 30000, [3]⟩
#guard cumulativeOk 100000 [cervC, esfC]
-- Same cost item 2 funded twice: refused.
#guard !cumulativeOk 100000 [cervC, ⟨"Erasmus+", 10000, [2]⟩]
-- Total above the eligible costs: refused.
#guard !cumulativeOk 80000 [cervC, esfC]

-- Art. 13(2): above threshold but unfunded for lack of budget: Seal of Excellence.
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, true, false⟩

-- Art. 7(10) and recital 27: a civil society project began before the June 2021 call.
-- The need to begin early and the limited continuity finding are separate conditions.
#guard costEligibleInTime ⟨2021, 1, 1⟩ ⟨2021, 6, 15⟩ (.ongoingAction true true)
#guard !costEligibleInTime ⟨2020, 12, 31⟩ ⟨2021, 6, 15⟩ (.ongoingAction true true)
#guard costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 15⟩ (.ongoingAction true true)
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 15⟩ (.ongoingAction false true)
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 15⟩ .completedAction
-- A February 2026 invoice predates a May application outside the start-up derogation.
#guard !costEligibleInTime ⟨2026, 2, 1⟩ ⟨2026, 5, 5⟩ (.ongoingAction true false)
#guard costEligibleInTime ⟨2026, 5, 5⟩ ⟨2026, 5, 5⟩ (.ongoingAction true false)
#guard costEligibleInTime ⟨2026, 9, 1⟩ ⟨2026, 5, 5⟩ .prospectiveAction

-- Financial Regulation Art. 196(4): the application date and the financial year both matter.
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 15⟩ (.operatingGrant ⟨2021, 1, 1⟩)
#guard !costEligibleInTime ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ (.operatingGrant ⟨2026, 4, 1⟩)
#guard costEligibleInTime ⟨2026, 4, 1⟩ ⟨2026, 3, 1⟩ (.operatingGrant ⟨2026, 4, 1⟩)

/-! ## Association and eligible entities -/

-- Norway (EEA EFTA) under the EEA Agreement; Ukraine (candidate) with an agreement in force;
-- a third country whose agreement would give it a vote in the programme committee.
#guard associated ⟨.eeaEfta, true, none⟩
#guard associated ⟨.candidate, true, none⟩
#guard !associated ⟨.neighbourhood, false, none⟩
#guard associated ⟨.other, false, some ⟨true, true, true, true⟩⟩
#guard !associated ⟨.other, false, some ⟨true, true, false, true⟩⟩
#guard !associated ⟨.memberState, true, none⟩

-- Art. 14: an NGO from an associated country under the Daphne strand, not Union values.
#guard eligible .associatedThirdCountry .daphne
#guard !eligible .associatedThirdCountry .unionValues
#guard eligible .oct .unionValues
#guard eligible .internationalOrganisation .citizens
#guard !eligible .otherThirdCountry .equalityRights

-- Art. 14(3): Equinet operating grant without a call, from line (b) only.
#guard withoutCallAllowed true true .b
#guard !withoutCallAllowed true true .a
#guard !withoutCallAllowed false true .b

/-! ## Transition -/

#guard mayInitiate .rec1381 ⟨2020, 11, 30⟩
#guard !mayInitiate .rec1381 ⟨2021, 2, 1⟩
#guard mayInitiate .cerv ⟨2021, 2, 1⟩
#guard governingRules .efc390 == .efc390
-- Art. 24(3): management of a town-twinning project still running in 2028.
#guard post2027AppropriationOk true false
#guard !post2027AppropriationOk false false

example : entryIntoForce = ⟨2021, 5, 5⟩ := rfl
example : applicationDate < entryIntoForce := applies_before_in_force

end EuLaw.Programmes.CERVTests
