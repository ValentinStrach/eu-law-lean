import EuLawLean.CriminalProcedure.FreezingConfiscationOrders

/-!
# Regulation (EU) 2018/1805: tests

Worked cases for `FreezingConfiscationOrders.lean`. The cases are invented and typical of the
Regulation: an urgent freezing of a bank account suspected of holding fraud proceeds, a
confiscation order sent to a State where the conduct is not an offence, a trial in absentia, the
acquittal case of C-8/24, and the sharing of money obtained by the executing State.
-/

namespace EuLaw.CriminalProcedure.FreezingConfiscationOrdersTests

open EuLaw.Time EuLaw.CriminalProcedure.FreezingConfiscationOrders
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.InvestigationOrder (AnnexD IssuingAuthority)
open EuLaw.GDPR.Breach (minuteOf)

/-! ## Dates and Member States (Arts. 24, 38 to 41, recitals 56 and 57) -/

-- Art. 41: published 28 November 2018, in force 18 December 2018, applies from 19 December 2020.
#guard entryIntoForce == ⟨2018, 12, 18⟩
#guard applicationDate == ⟨2020, 12, 19⟩
-- Art. 38: reports in 2025, 2030, 2035.
#guard reportDue 0 == ⟨2025, 12, 20⟩
#guard reportDue 2 == ⟨2035, 12, 20⟩
-- Art. 40: a certificate sent on 18 December 2020 stays under the Framework Decisions.
#guard governing .otherMemberState .otherMemberState ⟨2020, 12, 18⟩ == .frameworkDecisions
#guard governing .otherMemberState .otherMemberState ⟨2020, 12, 19⟩ == .regulation
-- Recitals 56 and 57: Ireland and Denmark are outside, also in 2026.
#guard governing .ireland .otherMemberState ⟨2026, 12, 11⟩ == .frameworkDecisions
#guard governing .otherMemberState .denmark ⟨2026, 12, 11⟩ == .frameworkDecisions

/-! ## Scope (Arts. 1 and 2, C-8/24) -/

-- Art. 2(8)(a): a police freezing order validated by a prosecutor is covered; unvalidated not.
#guard (FreezingOrder.mk (.other true) true .criminal).covered
#guard !(FreezingOrder.mk (.other false) true .criminal).covered
#guard (FreezingOrder.mk .prosecutor true .criminal).covered
-- Art. 1(4): an administrative freezing of assets is outside.
#guard !(FreezingOrder.mk .court true .administrative).covered

-- C-8/24: a confiscation in a judgment acquitting the defendants, of proceeds of another offence.
def acquittalOrder : ConfiscationOrder :=
  { final := true, byCourt := true, followingCriminalProceedings := true,
    finalDeprivation := true, inAcquittal := true, offenderNotIndicted := true }
#guard acquittalOrder.covered
-- Art. 2(2): an order not yet final is not a confiscation order.
def notFinal : ConfiscationOrder := { acquittalOrder with final := false }
#guard !notFinal.covered
-- Art. 2(3)(d): property subject to non-conviction-based confiscation.
#guard (PropertyBasis.otherPowers true).withoutConviction
#guard !(PropertyBasis.directivePowers .proceeds).withoutConviction

/-! ## Art. 3: double criminality -/

#guard art3List.length == 32
-- Fraud carrying five years in the issuing State: no double criminality check.
def fraud5y : Offence := { category := some .fraud, maxSentenceMonths := 60,
                           offenceInExecutingState := false }
#guard fraud5y.listed
#guard !fraud5y.dualCriminalityGround
-- The same category with a 35-month maximum: double criminality may be required.
def fraud35m : Offence := { fraud5y with maxSentenceMonths := 35 }
#guard !fraud35m.listed
#guard fraud35m.dualCriminalityGround
-- Exactly three years is enough.
#guard ({ fraud5y with maxSentenceMonths := 36 } : Offence).listed
-- A tax offence where the executing State has no tax of the same kind: no ground.
def vatOffence : Offence := { offenceInExecutingState := false, taxKindOnly := true }
#guard !vatOffence.dualCriminalityGround

/-! ## Arts. 8 and 19: grounds for refusal -/

-- A listed offence with no other issue: no ground, the order must be recognised.
def plainFacts : Facts := { offence := fraud5y }
#guard plainFacts.grounds .freezing == []
#guard plainFacts.grounds .confiscation == []
#guard plainFacts.mustRecognise .confiscation true

-- An unlisted offence not punishable in the executing State.
def unlisted : Facts := { offence := { offenceInExecutingState := false } }
#guard unlisted.grounds .freezing == [.dualCriminality]
#guard unlisted.mayRefuse .freezing true
-- Art. 8(2): no refusal before consultation.
#guard !unlisted.mayRefuse .freezing false

-- Art. 19(1)(d): offence partly committed in the executing State and not an offence there.
def territorial : Facts :=
  { offence := fraud5y, outsideIssuingState := true, partlyInExecutingState := true }
#guard territorial.grounds .confiscation == [.territoriality]

-- Art. 19(1)(g): conviction in absentia, no exception stated: ground (confiscation only).
def absent : Facts := { offence := fraud5y, linkedToConviction := true, absentAtTrial := true }
#guard absent.grounds .confiscation == [.inAbsentia]
#guard absent.grounds .freezing == []
-- Art. 19(1)(g)(i): summoned in person: no ground.
#guard ({ absent with summonedOrAware := true } : Facts).grounds .confiscation == []
-- Non-conviction-based confiscation: the in-absentia ground does not apply.
#guard ({ absent with linkedToConviction := false } : Facts).grounds .confiscation == []

-- C-8/24: alleged breach in the issuing State, judgment sufficiently served, no appeal there.
def c824 : Facts :=
  { offence := fraud5y, manifestBreach := true, breachInIssuingState := true,
    servedSufficiently := true, remediesUnused := true }
#guard c824.grounds .confiscation == []
-- The same breach where the person did use the remedies: ground (h) remains available.
#guard ({ c824 with remediesUnused := false } : Facts).grounds .confiscation == [.fundamentalRights]

-- Art. 19(1)(e) and several grounds at once, in the order of Art. 19(1).
def many : Facts :=
  { offence := { offenceInExecutingState := false }, neBisInIdem := true, affectedRightsBar := true }
#guard many.grounds .confiscation == [.neBisInIdem, .affectedRights, .dualCriminality]
#guard many.grounds .freezing == [.neBisInIdem, .dualCriminality]

-- Art. 8(4): stop of execution only after discussion without a solution.
#guard mayStopFreezing true true false false
#guard !mayStopFreezing true true true false

/-! ## Arts. 5 and 15: several executing States -/

#guard ({ amountOfMoney := false, itemsInDifferentStates := true } : Transmission).severalAllowed
#guard !({ amountOfMoney := true, itemsInDifferentStates := true } : Transmission).severalAllowed
#guard ({ amountOfMoney := true, specificNeed := true } : Transmission).severalAllowed

/-! ## Art. 9(3): urgent freezing of a bank account -/

-- Received on Monday 2 March 2026 at 10:30: decision before Wednesday 4 March at 11:00.
def received : Nat := minuteOf ⟨2026, 3, 2⟩ 10 30
#guard urgentDecisionDeadline received == minuteOf ⟨2026, 3, 4⟩ 11 0
-- Decision on 4 March at 09:15, execution before 6 March at 10:00.
def decided : Nat := minuteOf ⟨2026, 3, 4⟩ 9 15
#guard urgentExecutionDeadline decided == minuteOf ⟨2026, 3, 6⟩ 10 0
def tl : UrgentTimeline := ⟨received, decided, minuteOf ⟨2026, 3, 6⟩ 9 59⟩
#guard tl.onTime
def tlLate : UrgentTimeline := ⟨received, decided, minuteOf ⟨2026, 3, 6⟩ 10 0⟩
#guard !tlLate.onTime
#guard (missedLimitDuties true).length == 3

/-! ## Art. 20(1): 45 days for a confiscation order -/

-- Received Monday 5 January 2026: last day Thursday 19 February 2026.
#guard confiscationDecisionDeadline [] ⟨2026, 1, 5⟩ == ⟨2026, 2, 19⟩
-- Received Wednesday 7 January 2026: day 45 is Saturday 21 February, moved to Monday 23.
#guard confiscationDecisionDeadline [] ⟨2026, 1, 7⟩ == ⟨2026, 2, 23⟩
-- With a public holiday on 23 February, Tuesday 24 February.
#guard confiscationDecisionDeadline [⟨2026, 2, 23⟩] ⟨2026, 1, 7⟩ == ⟨2026, 2, 24⟩
#guard confiscationDecisionOnTime [] ⟨2026, 1, 7⟩ ⟨2026, 2, 23⟩
#guard !confiscationDecisionOnTime [] ⟨2026, 1, 7⟩ ⟨2026, 2, 24⟩

/-! ## Art. 12(2): six weeks to answer a request to limit the freezing period -/

-- Request received Monday 2 March 2026: six weeks end Monday 13 April 2026.
#guard limitationResponseDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 4, 13⟩
#guard obligationLapsed [] ⟨2026, 3, 2⟩ none ⟨2026, 4, 14⟩
#guard !obligationLapsed [] ⟨2026, 3, 2⟩ none ⟨2026, 4, 13⟩
#guard !obligationLapsed [] ⟨2026, 3, 2⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 5, 1⟩
#guard obligationLapsed [] ⟨2026, 3, 2⟩ (some ⟨2026, 4, 20⟩) ⟨2026, 5, 1⟩
#guard remainsFrozen false false false
#guard !remainsFrozen false false true

/-! ## Arts. 10 and 21: postponement -/

#guard !(FreezingPostponement.otherProceedings false).allowed
#guard (FreezingPostponement.otherProceedings true).allowed
#guard FreezingPostponement.alreadyFrozen.until == .existingOrderWithdrawn
#guard (ConfiscationPostponement.excessRisk true true).allowed
#guard !(ConfiscationPostponement.excessRisk true false).allowed
#guard ConfiscationPostponement.legalRemedy.until == .groundCeases

/-! ## Arts. 13 and 22: impossibility -/

#guard nonExecutionJustified (some .destroyed) false false
-- Equivalent value indicated and available: no excuse.
#guard !nonExecutionJustified (some .destroyed) true true
#guard nonExecutionJustified (some .destroyed) true false
#guard Impossibility.disappeared.laterExecutable
#guard !Impossibility.destroyed.laterExecutable

/-! ## Arts. 16(2) and 18(4): an order for EUR 10 000 sent to three States -/

#guard executeSequence 1000000 [600000, 600000, 600000] == [600000, 400000, 0]
#guard remainingAmount 1000000 600000 == 400000

/-! ## Art. 29: restitution of frozen property -/

def stolenCar : FrozenRestitution := ⟨true, true, true, true, true⟩
#guard stolenCar.mustRestitute
def carEvidence : FrozenRestitution := { stolenCar with notEvidence := false }
#guard !carEvidence.mustRestitute
#guard carEvidence.mayRefuse true
#guard !carEvidence.mayRefuse false

/-! ## Art. 30: disposal of money -/

-- Art. 30(7)(a): EUR 10 000.00 stays with the executing State.
#guard dispose 1000000 .none none == ⟨0, 0, 1000000, false⟩
-- Art. 30(7)(b): EUR 10 000.01: half to the issuing State, the odd cent stays.
#guard dispose 1000001 .none none == ⟨0, 500000, 500001, false⟩
-- EUR 250 000: EUR 125 000 each.
#guard dispose 25000000 .none none == ⟨0, 12500000, 12500000, false⟩
-- Art. 30(4): EUR 30 000 obtained, EUR 5 000 compensation: the victim first, then half each.
#guard dispose 3000000 (.compensation 500000) none == ⟨500000, 1250000, 1250000, false⟩
-- EUR 25 000 compensation: the EUR 5 000 left stays with the executing State.
#guard dispose 3000000 (.compensation 2500000) none == ⟨2500000, 0, 500000, false⟩
-- Compensation above what was obtained: the victim takes everything.
#guard dispose 3000000 (.compensation 9000000) none == ⟨3000000, 0, 0, false⟩
-- Art. 30(3): restitution, EUR 12 000 obtained from the sale of the property.
#guard dispose 1200000 (.restitution 1200000) none == ⟨1200000, 0, 0, false⟩
-- Art. 30(5): victim proceedings pending: nothing disposed of.
#guard (dispose 3000000 .pending none).deferred
-- Art. 30(7), "unless otherwise agreed": 70 % for the issuing State.
#guard dispose 3000000 .none (some 2100000) == ⟨0, 2100000, 900000, false⟩
-- Art. 30(6): transfer of a car to the issuing State under an order for an amount of money.
#guard !PropertyDisposal.transferToIssuing.allowed { orderForAmountOfMoney := true }
def carConsent : PropertyContext := { orderForAmountOfMoney := true, consentToTransfer := true }
#guard PropertyDisposal.transferToIssuing.allowed carConsent
#guard !PropertyDisposal.otherNational.allowed { orderForAmountOfMoney := false }

/-! ## Arts. 33 and 34 -/

#guard remedySuspensive .confiscation true
#guard !remedySuspensive .freezing true
#guard !challengeAdmissible true
#guard reimbursement 4000000 false == some 4000000
#guard reimbursement 4000000 true == none

end EuLaw.CriminalProcedure.FreezingConfiscationOrdersTests
