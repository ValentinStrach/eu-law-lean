import EuLawLean.InternalMarket.ChipsAct

/-!
# Regulation (EU) 2023/1781 (Chips Act): tests

Realistic cases run through `EuLaw.InternalMarket.ChipsAct`: the dates of the Regulation, the
funding of the Chips for Europe Initiative, ECIC founding and statute amendments, applications
for the status of integrated production facility or open EU foundry, a crisis stage with its
measures, priority-rated orders, common purchasing, Board voting, and the penalties with their
limitation periods.
-/

namespace EuLaw.InternalMarket.ChipsActTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.ChipsAct
open EuLaw.Competition (MemberState)

/-! ## Dates (Arts. 37, 40, 41) -/

-- Art. 41: published on 18 September 2023, in force on 21 September 2023.
#guard inForce == ⟨2023, 9, 21⟩
-- Art. 37(2): the delegation runs from 19 September 2023, before entry into force.
#guard decide (delegationStart < inForce)
-- Art. 40(1): first evaluation by 20 September 2026, the next by 20 September 2030.
#guard evaluationDue 0 == ⟨2026, 9, 20⟩
#guard evaluationDue 1 == ⟨2030, 9, 20⟩

/-! ## Initiative (Arts. 2(7), 3, 4, 12, 39) -/

-- Art. 3(2): EUR 1.725 billion plus EUR 1.575 billion.
#guard initiativeFundingCents == 330000000000
-- Art. 3(1): the Initiative covers 2027 but not 2028.
#guard initiativeYear 2027 && !initiativeYear 2028
-- Art. 12(1): pilot lines are run through the Chips Joint Undertaking, the Chips Fund is not.
#guard implementer .pilotLines == .chipsJointUndertaking
#guard implementer .chipsFund == .investEUAndEIC
-- Art. 4(3): building a clean room is capacity building (Digital Europe).
#guard fundedBy .capacityBuilding == .digitalEurope
-- Art. 2(7): TRL 3 to 8.
#guard !pilotLineTRL 2 && pilotLineTRL 3 && pilotLineTRL 8 && !pilotLineTRL 9

/-! ## ECIC (Arts. 7 and 8) -/

def belgium : FoundingMember := ⟨.BE, true⟩
def frenchLab : FoundingMember := ⟨.FR, false⟩
def dutchUniversity : FoundingMember := ⟨.NL, false⟩
def germanInstitute : FoundingMember := ⟨.DE, false⟩
def germanFirm : FoundingMember := ⟨.DE, false⟩
def germanState : FoundingMember := ⟨.DE, true⟩

-- Art. 7(2)(d): a Member State and two research bodies from two other Member States.
#guard validFounding [belgium, frenchLab, dutchUniversity]
-- Art. 7(2)(d): three members all from Germany are not enough.
#guard !validFounding [germanInstitute, germanFirm, germanState]
-- Art. 7(2)(d): two members are not enough.
#guard !validFounding [belgium, frenchLab]
-- Art. 7(2)(e): a Member State without contribution is an observer without a vote.
#guard joinRole (.memberState false) == .observer && !hasVote (joinRole (.memberState false))
#guard joinRole .legalEntity == .member

-- Art. 7(7): an amendment adopted on Monday 2 March 2026 is notified by 12 March 2026.
#guard Date.ofDays (amendmentNotificationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 12⟩
-- Art. 7(7): received on 12 March 2026, it takes effect on 12 May 2026 absent objection.
#guard (amendmentEffectiveFrom [] ⟨2026, 3, 12⟩ .silent).map Date.ofDays == some ⟨2026, 5, 12⟩
-- Art. 7(7): a waiver on 20 March 2026 lets it take effect on 21 March 2026.
#guard (amendmentEffectiveFrom [] ⟨2026, 3, 12⟩ (.waived ⟨2026, 3, 20⟩)).map Date.ofDays ==
  some ⟨2026, 3, 21⟩
#guard amendmentEffectiveFrom [] ⟨2026, 3, 12⟩ .objected == none

-- Art. 8(2): EUR 2 million contributed, plus a fixed EUR 1 million in the statutes.
#guard memberLiabilityCap 200000000 (.fixedAbove 100000000) == some 300000000
#guard memberLiabilityCap 200000000 .limitedToContribution == some 200000000
#guard memberLiabilityCap 200000000 .unlimited == none
-- Art. 8(3), Art. 10(2): the Union is not liable; insolvency follows the law of the seat.
#guard !unionLiableForECIC
#guard governingLaw true true == .seatLaw && governingLaw true false == .unionLaw

/-! ## Integrated production facilities and open EU foundries (Arts. 13 to 18) -/

-- A new 300 mm fab with a node not yet present in the Union.
def newFab : Facility := {}
-- An equipment maker building a first-of-a-kind lithography component plant.
def equipmentPlant : Facility := { activity := .equipmentOrKeyComponents }
-- A foundry open to unrelated customers, with functional separation.
def openFoundry : Facility := { offersCapacityToUnrelated := true, functionalSeparation := true }
-- The same foundry without functional separation.
def leakyFoundry : Facility := { openFoundry with functionalSeparation := false }
-- A fab replicating a mature process already produced in the Union.
def matureFab : Facility := { novelInUnion := false }

#guard eligibleForStatus { status := .integratedProductionFacility, facility := newFab }
#guard eligibleForStatus { status := .integratedProductionFacility, facility := equipmentPlant }
-- Art. 14(1): an equipment plant cannot be an open EU foundry.
#guard !eligibleForStatus { status := .openEUFoundry, facility := equipmentPlant }
-- Art. 14(1): a captive fab is not an open EU foundry.
#guard !eligibleForStatus { status := .openEUFoundry, facility := newFab }
#guard eligibleForStatus { status := .openEUFoundry, facility := openFoundry }
-- Art. 14(4): no functional separation, no status.
#guard !eligibleForStatus { status := .openEUFoundry, facility := leakyFoundry }
-- Art. 2(11), Art. 13(2): a mature process is not first-of-a-kind.
#guard !eligibleForStatus { status := .integratedProductionFacility, facility := matureFab }
-- Art. 15(2)(c): no proven experience.
#guard !eligibleForStatus
  { status := .integratedProductionFacility, facility := newFab, provenExperience := false }

-- Art. 15(3): complete on 15 January 2026, decision by 15 July 2026.
#guard (decisionDeadline [] (some ⟨2026, 1, 15⟩)).map Date.ofDays == some ⟨2026, 7, 15⟩
#guard decisionDeadline [] none == none

-- Art. 15(3), (7), (8): status for 20 years from 1 October 2025, repealed on 1 March 2030.
def repealed : StatusRecord :=
  { grantedOn := ⟨2025, 10, 1⟩, durationYears := 20, repealedOn := some ⟨2030, 3, 1⟩ }
#guard repealed.holds ⟨2029, 6, 1⟩ && repealed.boundByArt26 ⟨2029, 6, 1⟩
#guard !repealed.holds ⟨2031, 6, 1⟩ && repealed.boundByArt26 ⟨2031, 6, 1⟩
#guard !repealed.boundByArt26 ⟨2045, 10, 1⟩
-- Art. 15(5): a review cutting the duration to 10 years ends the obligation in 2035.
#guard !({ repealed with reviewedYears := some 10 }).boundByArt26 ⟨2036, 1, 1⟩

-- Art. 15(7): incorrect information justifies repeal after consulting the Board.
#guard mayRepeal true true false true
#guard !mayRepeal true true false false
#guard mayRepeal false false true true && !mayRepeal false false false true

-- Art. 18(2), (3).
#guard highestNationalSignificance ⟨true, false⟩ && !highestNationalSignificance ⟨false, true⟩
#guard overridingPublicInterestAvailable ⟨false, true⟩

/-! ## Monitoring and crisis (Arts. 19 to 24, Annex IV) -/

-- Arts. 19(5), 20(3): mapping requests are voluntary; Art. 25 requests are binding.
#guard !binding .mapping && !binding .monitoring && binding .crisis
-- Art. 19(3): reviewed on 1 March 2026, next review by 1 March 2028.
#guard earlyWarningReviewDue ⟨2026, 3, 1⟩ == ⟨2028, 3, 1⟩
#guard criticalSectors.length == 13 && criticalSectors.contains .health

-- Art. 23(1): both conditions are needed.
#guard crisisOccurs ⟨true, true⟩ && !crisisOccurs ⟨true, false⟩
#guard mayProposeActivation ⟨true, true⟩ true true && !mayProposeActivation ⟨true, true⟩ true false
-- Art. 23(3): 12 months is the maximum.
#guard validActivation true 12 && !validActivation true 13 && !validActivation false 6

-- A crisis stage activated on 1 March 2027 for six months.
def stage : CrisisStage := { activatedOn := ⟨2027, 3, 1⟩, months := 6 }
def prolonged : CrisisStage := { stage with prolongations := [3] }
def terminated : CrisisStage := { stage with terminatedOn := some ⟨2027, 6, 15⟩ }

#guard !stage.isActive ⟨2027, 2, 28⟩ && stage.isActive ⟨2027, 3, 1⟩
#guard stage.isActive ⟨2027, 8, 31⟩ && !stage.isActive ⟨2027, 9, 1⟩
-- Art. 23(4): prolonged by three months, until 30 November 2027.
#guard prolonged.isActive ⟨2027, 11, 30⟩ && !prolonged.isActive ⟨2027, 12, 1⟩
-- Art. 23(5), (7): terminated on 15 June 2027.
#guard terminated.isActive ⟨2027, 6, 14⟩ && !terminated.isActive ⟨2027, 6, 15⟩
-- Art. 23(8): mapping update due by 1 March 2028 after the six-month stage.
#guard mappingUpdateDue stage == ⟨2028, 3, 1⟩
-- Art. 23(3): reports every three months.
#guard nextCrisisReportDue ⟨2027, 3, 1⟩ == ⟨2027, 6, 1⟩
-- Arts. 23(7), 24(1): measures only during the stage.
#guard measureAvailable (some stage) ⟨2027, 4, 1⟩ .priorityRatedOrder
#guard !measureAvailable (some stage) ⟨2027, 10, 1⟩ .commonPurchasing
#guard !measureAvailable none ⟨2027, 4, 1⟩ .informationGathering
-- Art. 24(2): information gathering is not restricted to critical sectors.
#guard !restrictedToCriticalSectors .informationGathering
#guard restrictedToCriticalSectors .commonPurchasing
-- Art. 22(2): preventive actions without a crisis stage.
#guard (preventiveActions true).length == 3 && preventiveActions false == []

/-! ## Information gathering (Art. 25) -/

def request : InfoRequest := { timeLimit := some ⟨2027, 4, 30⟩ }
#guard validInfoRequest true request && !validInfoRequest false request
#guard !validInfoRequest true { request with nationalSecurity := true }
#guard !validInfoRequest true { request with timeLimit := none }
-- Art. 25(6): a correct reply on 28 April 2027 is fine; one on 5 May 2027 is late.
#guard !replyInBreach request { repliedOn := some ⟨2027, 4, 28⟩ }
#guard replyInBreach request { repliedOn := some ⟨2027, 5, 5⟩ }
#guard replyInBreach request { repliedOn := some ⟨2027, 4, 28⟩, accurateAndComplete := false }
#guard replyInBreach request { repliedOn := none }
-- Art. 25(6): sufficient reasons excuse the failure.
#guard !replyInBreach request { repliedOn := none, sufficientReasons := true }

/-! ## Priority-rated orders (Art. 26) -/

-- A hospital equipment maker in the health sector that diversified its suppliers in vain.
def hospitalSupplier : Beneficiary := { sector := some .health }
def order : OrderDecision := { beneficiary := hospitalSupplier }

#guard mayIssueOrder order
#guard !mayIssueOrder { order with crisisActive := false }
#guard !mayIssueOrder { order with recipient := .other }
#guard mayIssueOrder { order with recipient := .acceptedWithPublicSupport }
#guard mayIssueOrder { order with recipient := .thirdCountryOrderSubject true }
#guard !mayIssueOrder { order with recipient := .thirdCountryOrderSubject false }
-- Art. 26(4): a games-console maker is outside the critical sectors.
#guard !mayIssueOrder { order with beneficiary := { sector := none } }
#guard !mayIssueOrder { order with beneficiary := { hospitalSupplier with mitigatedInVain := false } }
-- Art. 26(6): no order without a hearing, or where capacity is lacking.
#guard !mayIssueOrder { order with heard := false }
#guard !mayIssueOrder { order with unableToPerform := true }
-- Art. 26(7): 1 000 wafers not delivered, 800 of them because of the order.
#guard residualLiability 1000 800 == 200

/-! ## Common purchasing (Art. 27) -/

#guard mayActAsCentralPurchaser { requesting := [.DE, .FR] }
#guard !mayActAsCentralPurchaser { requesting := [.DE, .DE] }
#guard !mayActAsCentralPurchaser { requesting := [.DE, .FR], crisisActive := false }

/-! ## Governance (Arts. 29 to 32) -/

-- Art. 29(2): Germany with two representatives and France with one: two votes.
#guard boardVotes [.representative .DE, .representative .DE, .representative .FR, .chair,
  .observer, .expert] == 2
-- Art. 31(3).
#guard singlePointOfContact ["Ministry"] none == some "Ministry"
#guard singlePointOfContact ["A", "B"] (some "B") == some "B"
-- Art. 32(2), (5).
#guard professionalSecrecy .crisisRequest && !professionalSecrecy .mapping
#guard mayShareWithThirdCountry .crisisRequest true true true
#guard !mayShareWithThirdCountry .application true true true
#guard !mayShareWithThirdCountry .monitoring false true true

/-! ## Penalties (Arts. 33 to 37) -/

-- Art. 33(3): EUR 300 000, EUR 150 000, EUR 50 000 for an SME.
#guard fineCapCents .informationRequest false == some 30000000
#guard fineCapCents .thirdCountryNotice false == some 15000000
#guard fineCapCents .informationRequest true == some 5000000
#guard fineCapCents .priorityOrder false == none
#guard mayPenalise true true true && !mayPenalise false true true

-- Art. 33(4): EUR 10 million daily turnover gives at most EUR 150 000 per working day.
#guard dailyPenaltyCapCents 1000000000 false == 15000000
-- An SME with EUR 200 000 daily turnover: at most EUR 1 000 per working day.
#guard dailyPenaltyCapCents 20000000 true == 100000
-- Ten working days from Monday 1 March 2027 to Monday 15 March 2027.
#guard workingDaysBetween [] ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ == 10
#guard periodicPenaltyCapCents 1000000000 false
  (workingDaysBetween [] ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩) == 150000000
-- Christmas 2025: from Monday 22 December 2025 to Monday 5 January 2026, seven working days.
#guard workingDaysBetween christmas2025 ⟨2025, 12, 22⟩ ⟨2026, 1, 5⟩ == 7
-- Art. 33(6).
#guard definitiveAmountAllowed 1000 600 true && !definitiveAmountAllowed 1000 600 false

-- Art. 34: a late reply on 14 April 2027; the two years end on Saturday 14 April 2029,
-- extended to Monday 16 April 2029.
def lateReply : LimitationCase := { kind := .informationRequest, lastInfringement := ⟨2027, 4, 14⟩ }
#guard Date.ofDays (lateReply.expiry []) == ⟨2029, 4, 16⟩
-- An interruption on 10 January 2028 restarts the two years.
#guard Date.ofDays ({ lateReply with interruptions := [⟨2028, 1, 10⟩] }.expiry []) ==
  ⟨2030, 1, 10⟩
-- Art. 34(5): repeated interruptions stop at four years (14 April 2031).
#guard Date.ofDays ({ lateReply with interruptions := [⟨2028, 1, 10⟩, ⟨2030, 12, 1⟩] }.expiry []) ==
  ⟨2031, 4, 14⟩
-- Art. 34(1)(c): three years for priority-rated orders.
#guard limitationYears .priorityOrder == 3
-- Art. 35: a decision final on 1 June 2028 is enforceable until 1 June 2031.
#guard Date.ofDays (enforcementExpiry [] ⟨2028, 6, 1⟩ [] 0) == ⟨2031, 6, 2⟩

-- Art. 36(2): at least 14 days.
#guard validObservationPeriod 14 && !validObservationPeriod 10
#guard decisionBasisValid [1, 2] [1, 2, 3] && !decisionBasisValid [4] [1, 2, 3]
-- Art. 37(6): notified on 15 January 2027: two months, or four if extended.
#guard Date.ofDays (delegatedObjectionEnd [] ⟨2027, 1, 15⟩ false) == ⟨2027, 3, 15⟩
#guard Date.ofDays (delegatedObjectionEnd [] ⟨2027, 1, 15⟩ true) == ⟨2027, 5, 17⟩
-- Art. 38(2).
#guard procedureFor .priorityOrders == .examination

end EuLaw.InternalMarket.ChipsActTests
