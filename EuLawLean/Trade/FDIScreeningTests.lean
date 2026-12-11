import EuLawLean.Trade.FDIScreening

/-!
# Tests for Regulation (EU) 2019/452 on the screening of foreign direct investments

Realistic cases for Arts. 2, 4, 6, 7, 8, 9 and 17, the Annex as replaced by Delegated
Regulation 2026/2565, and the transition to Regulation 2026/1386. Names are fictitious.
-/

namespace EuLaw.Trade.FDIScreening.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.FDIScreening
open EuLaw.Competition (MemberState Undertaking million)

-- Fixtures

/-- Art. 2(1), (7): a state-owned port operator of a third country buys 60 % of a Greek container
    terminal. -/
def portDeal : Investment :=
  { investor := ⟨.undertaking, true, true⟩, lastingDirectLinks := true,
    effectiveParticipation := true, economicActivityInMemberState := true }

/-- Art. 2(1), (7) and C-106/22: a Hungarian subsidiary of a group headed in a third country buys
    a Hungarian quarry company. -/
def quarryDeal : Investment :=
  { investor := ⟨.undertaking, false, true⟩, lastingDirectLinks := true,
    effectiveParticipation := true, economicActivityInMemberState := true }

/-- Art. 2(1): a third-country pension fund buys 2 % of listed shares, with no lasting link. -/
def portfolioDeal : Investment :=
  { investor := ⟨.undertaking, true, false⟩, lastingDirectLinks := false,
    effectiveParticipation := false, economicActivityInMemberState := true }

/-- Art. 2(2): a third-country national takes a controlling stake in a data centre. -/
def dataCentreDeal : Investment :=
  { investor := ⟨.naturalPerson, true, false⟩, lastingDirectLinks := true,
    effectiveParticipation := true, economicActivityInMemberState := true }

/-- Art. 4: the facts of the port deal. -/
def portFacts : FactorFacts :=
  { criticalInfrastructure := true, criticalTechnologies := false, criticalInputs := false,
    sensitiveInformation := true, mediaFreedom := false,
    government := ⟨false, true, false⟩, priorActivities := false, criminalRisk := false }

/-- Art. 6(3): nine Member States consider their security affected. -/
def nineConcerned (m : MemberState) : Bool :=
  [MemberState.DE, .FR, .IT, .ES, .NL, .BE, .AT, .PL, .EL].contains m

/-- Art. 6(3): eight Member States consider their security affected. -/
def eightConcerned (m : MemberState) : Bool :=
  [MemberState.DE, .FR, .IT, .ES, .NL, .BE, .AT, .PL].contains m

/-- Art. 6(1), Reg 139/2004 Art. 1(2): two large undertakings with a Union dimension. -/
def bigUndertaking : Undertaking :=
  { worldwide := 6000 * million, union := 300 * million, national := fun _ => 10 * million }

/-- Art. 9(2): a notification lacking the source of funding. -/
def partialInfo : Information := ⟨true, true, true, true, false, true⟩

-- Art. 2: definitions
#guard portDeal.isFDI
#guard !quarryDeal.isFDI
#guard !portfolioDeal.isFDI
#guard dataCentreDeal.isFDI

-- Art. 4: factors present in the port deal
#guard portFacts.present == [.criticalInfrastructure, .sensitiveInformation, .governmentControl]
#guard Factor.governmentControl.paragraph == 2
#guard Factor.mediaFreedom.paragraph == 1

-- Art. 6(6)-(7): notification received Wednesday 10 December 2025, Christmas holidays
-- 15 days: Thursday 25 December is a holiday, so Monday 29 December
#guard intentionDeadline christmas2025 ⟨2025, 12, 10⟩ == (⟨2025, 12, 29⟩ : Date).toDays
-- 35 days: Wednesday 14 January 2026
#guard commentDeadline christmas2025 ⟨2025, 12, 10⟩ == (⟨2026, 1, 14⟩ : Date).toDays
-- Late Commission opinion: five days after, Monday 19 January 2026
#guard commissionLateDeadline christmas2025 ⟨2025, 12, 10⟩ none == (⟨2026, 1, 19⟩ : Date).toDays
-- Additional information received Tuesday 20 January 2026: 20 days, Monday 9 February 2026
#guard art6Deadline christmas2025 ⟨2025, 12, 10⟩ (some ⟨2026, 1, 20⟩) == (⟨2026, 2, 9⟩ : Date).toDays
#guard commissionLateDeadline christmas2025 ⟨2025, 12, 10⟩ (some ⟨2026, 1, 20⟩) == (⟨2026, 2, 16⟩ : Date).toDays
-- Counterexample: quick additional information shortens the period
#guard art6Deadline [] ⟨2026, 1, 5⟩ (some ⟨2026, 1, 6⟩) == (⟨2026, 1, 26⟩ : Date).toDays
#guard commentDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 2, 9⟩ : Date).toDays

-- Art. 6(3): the Commission's duty to issue an opinion
#guard concernedCount nineConcerned == 9
#guard commissionMustIssue true nineConcerned
#guard !commissionMustIssue true eightConcerned
#guard !commissionMustIssue false nineConcerned

-- Art. 6(1): indication of the Merger Regulation
#guard mergerIndication [bigUndertaking, bigUndertaking]
#guard !mergerIndication [bigUndertaking]

-- Art. 6(8)
#guard earlyDecisionAllowed true true true
#guard !earlyDecisionAllowed true true false

-- Art. 7(6): information received Monday 2 March 2026, Easter holidays 3 and 6 April 2026
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard art7Deadline easter2026 ⟨2026, 3, 2⟩ == (⟨2026, 4, 7⟩ : Date).toDays
#guard art7CommissionDeadline easter2026 ⟨2026, 3, 2⟩ true == (⟨2026, 4, 21⟩ : Date).toDays
#guard art7CommissionDeadline easter2026 ⟨2026, 3, 2⟩ false == (⟨2026, 4, 7⟩ : Date).toDays

-- Art. 7(8), (10): FDI completed Monday 30 June 2025, window ends Wednesday 30 September 2026
#guard art7Available [] (some ⟨2025, 6, 30⟩) ⟨2026, 9, 30⟩
#guard !art7Available [] (some ⟨2025, 6, 30⟩) ⟨2026, 10, 1⟩
#guard !art7Available [] (some ⟨2019, 4, 9⟩) ⟨2019, 5, 1⟩
#guard art7Available [] none ⟨2027, 1, 1⟩

-- Art. 8 and Annex
#guard unionInterest ⟨2026, 12, 11⟩ .ipcei == some true
#guard unionInterest ⟨2026, 12, 11⟩ .copernicus == some false
#guard unionInterest ⟨2025, 1, 1⟩ .copernicus == some true
#guard unionInterest ⟨2025, 1, 1⟩ .euratom2021 == some true
#guard unionInterest ⟨2026, 12, 7⟩ .euratom2026 == some true
#guard annexAt ⟨2021, 1, 1⟩ == none
#guard explanationRequired true false
#guard !explanationRequired false false

-- Art. 9(2)
#guard !partialInfo.complete
#guard ({ partialInfo with funding := true }).complete

-- Art. 17 and Regulation 2026/1386: which regime governs
#guard governing ⟨2020, 6, 1⟩ true false == .none
#guard governing ⟨2027, 6, 1⟩ true false == .reg2019_452
#guard governing ⟨2027, 6, 1⟩ false false == .none
#guard governing ⟨2028, 2, 1⟩ true (transitional false (some ⟨2027, 12, 1⟩)) == .reg2019_452
#guard governing ⟨2028, 2, 1⟩ true (transitional true none) == .reg2019_452
#guard governing ⟨2028, 2, 1⟩ true (transitional false (some ⟨2028, 1, 18⟩)) == .reg2026_1386
#guard governing ⟨2028, 2, 1⟩ false (transitional false (some ⟨2027, 12, 1⟩)) == .none

-- Arts. 3(7), 5, 15, 16
#guard mechanismNotificationDeadline [] ⟨2026, 3, 1⟩ == (⟨2026, 3, 31⟩ : Date).toDays
#guard annualReportDue 2026 == ⟨2026, 3, 31⟩
#guard evaluationDue 1 == ⟨2028, 10, 12⟩
#guard objectionDeadline [] ⟨2026, 9, 9⟩ false == (⟨2026, 11, 9⟩ : Date).toDays
#guard objectionDeadline [] ⟨2026, 9, 9⟩ true == (⟨2027, 1, 11⟩ : Date).toDays

end EuLaw.Trade.FDIScreening.Tests
