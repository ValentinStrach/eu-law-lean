import EuLawLean.Banking.SSM

/-!
# SSM Regulation 1024/2013: tests

Invented institutions in an invented participating Member State with a GDP of EUR 400 billion
(amounts in euro). The holiday list is illustrative (24, 25 and 31 December 2026 and
1 January 2027), not the ECB's published calendar. 11 December 2026 is a Friday.
-/

namespace EuLaw.Banking.SSMTests

open EuLaw.Time EuLaw.Banking.SSM
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-! ## Art. 6(4): significance -/

-- A plain institution with no criterion met, used as the base of the fixtures.
def base : Entity :=
  { totalAssets := 1000000000, gdp := 400000000000, ncaNotified := false, ecbConfirmed := false,
    subsidiariesInSeveralStates := false, significantCrossBorderShare := false,
    ecbOwnInitiative := false, directAssistance := false, rankInState := 10,
    particularCircumstances := false }

def large : Entity := { base with totalAssets := 45000000000 }
def exactly30 : Entity := { base with totalAssets := 30000000000 }
def justAbove30 : Entity := { base with totalAssets := 30000000001 }
def largeExcepted : Entity := { large with particularCircumstances := true }

-- Small State (GDP EUR 20 billion): 4.9 billion is 24.5 % of GDP but below EUR 5 billion.
def smallState : Entity := { base with gdp := 20000000000 }
def below5 : Entity := { smallState with totalAssets := 4900000000 }
def exactly5 : Entity := { smallState with totalAssets := 5000000000 }
-- Exactly 20 % of GDP does not exceed 20 %.
def exactly20pc : Entity := { base with totalAssets := 6000000000, gdp := 30000000000 }

def topTwoSmall : Entity := { base with totalAssets := 2000000000, rankInState := 2 }
def topTwoExcepted : Entity := { topTwoSmall with particularCircumstances := true }
def esm : Entity := { base with directAssistance := true, particularCircumstances := true }
def domestic : Entity := { base with ncaNotified := true, ecbConfirmed := true }
def notifiedOnly : Entity := { base with ncaNotified := true }
def crossBorder : Entity :=
  { base with subsidiariesInSeveralStates := true, significantCrossBorderShare := true,
              ecbOwnInitiative := true }
def crossBorderNoDecision : Entity := { crossBorder with ecbOwnInitiative := false }

#guard significant large
#guard !significant exactly30
#guard significant justAbove30
#guard !significant largeExcepted
#guard !gdpCriterion below5
#guard lessSignificant below5
#guard gdpCriterion exactly5
#guard significant exactly5
#guard !gdpCriterion exactly20pc
#guard !significant base
-- Counterexample to "small means less significant": one of the three largest in its State.
#guard significant topTwoSmall
#guard !sizeCriterion topTwoSmall && !gdpCriterion topTwoSmall
#guard !significant topTwoExcepted
-- Direct ESM assistance prevails over particular circumstances.
#guard significant esm
#guard significant domestic
#guard !significant notifiedOnly
#guard significant crossBorder
#guard !significant crossBorderNoDecision

/-! ## Arts. 4, 6(5) and 6(6): allocation of tasks -/

#guard Task.all.length = 9
#guard Task.supervisoryReview.allocated below5 false = .nca
#guard Task.supervisoryReview.allocated below5 true = .ecb
#guard Task.authorisation.allocated below5 false = .ecb
#guard Task.qualifyingHoldings.allocated below5 false = .ecb
#guard Task.conglomerate.allocated below5 false = .ecb
#guard Task.governance.allocated large false = .ecb
#guard (Task.all.filter (fun t => t.allocated below5 false == .nca)).length = 6
#guard directlySupervisedByECB below5 true && lessSignificant below5

/-! ## Art. 1 and Art. 2(1): scope -/

#guard inScope true false false
#guard inScope false true false
#guard !inScope true false true
#guard participating false true
#guard !participating false false

/-! ## Working days (illustrative holidays) -/

def hol : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]
def dec11 : Nat := (⟨2026, 12, 11⟩ : Date).toDays

/-! ## Art. 5: macroprudential notices -/

#guard Date.ofDays (macroObjectionDeadline hol dec11) = ⟨2026, 12, 18⟩
#guard Date.ofDays (macroDecisionEarliest hol dec11) = ⟨2026, 12, 29⟩
#guard ecbBufferAllowed 100 150
#guard !ecbBufferAllowed 150 100

/-! ## Art. 14: authorisation -/

def app : AuthorisationCase :=
  { nationalConditionsMet := true, unionConditionsMet := true, draftNotified := dec11,
    extended := false, objection := none }
def appExtended : AuthorisationCase := { app with extended := true }
def objectedLastDay : AuthorisationCase :=
  { app with unionConditionsMet := false, objection := some (⟨2026, 12, 29⟩ : Date).toDays }
def objectedLate : AuthorisationCase :=
  { objectedLastDay with objection := some (⟨2026, 12, 30⟩ : Date).toDays }
def objectedExtended : AuthorisationCase := { objectedLate with extended := true }
def nationalFail : AuthorisationCase := { app with nationalConditionsMet := false }

#guard Date.ofDays (app.deadline hol) = ⟨2026, 12, 29⟩
#guard Date.ofDays (appExtended.deadline hol) = ⟨2027, 1, 14⟩
#guard app.outcome hol = .granted
#guard objectedLastDay.outcome hol = .objectedByEcb
#guard objectedLastDay.objectionLawful
#guard objectedLate.outcome hol = .granted
#guard objectedExtended.outcome hol = .objectedByEcb
#guard nationalFail.outcome hol = .rejectedByNca
#guard !({ app with objection := some dec11 } : AuthorisationCase).objectionLawful

def withdrawalBlocked : Withdrawal :=
  { unionLawGround := true, nationalObjection := true, agreedPeriodEnded := false,
    actionsNotImplemented := false }
#guard !withdrawalBlocked.mayProceed
#guard ({ withdrawalBlocked with actionsNotImplemented := true } : Withdrawal).mayProceed
#guard ({ withdrawalBlocked with nationalObjection := false } : Withdrawal).mayProceed

/-! ## Art. 15: qualifying holdings -/

#guard qhForwardedInTime hol dec11 (⟨2026, 12, 29⟩ : Date).toDays
#guard !qhForwardedInTime hol dec11 (⟨2026, 12, 28⟩ : Date).toDays

/-! ## Art. 16: powers -/

def likelyIn9 : Circumstances := { breach := false, likelyBreachWithin := some 9, reviewDeficiency := false }
def likelyIn18 : Circumstances := { likelyIn9 with likelyBreachWithin := some 18 }
#guard likelyIn9.triggered
#guard !likelyIn18.triggered
#guard Power.all.length = 13
#guard !Power.restrictDistributions.mayUse likelyIn18 false
#guard Power.restrictDistributions.mayUse likelyIn9 false
#guard !Power.removeManagement.mayUse likelyIn9 false
#guard Power.removeManagement.mayUse likelyIn9 true
#guard !Power.removeManagement.mayUse likelyIn18 true

/-! ## Art. 18: penalties -/

-- Profits of EUR 150 million, turnover EUR 2 billion: caps 300 and 200 million.
def breachA : Breach :=
  { intentionalOrNegligent := true, directlyApplicable := true, profits := some 150000000,
    ownTurnover := 2000000000, parentTurnover := none }
def breachSub : Breach := { breachA with parentTurnover := some 10000000000 }
def breachNoProfit : Breach := { breachA with profits := none }

#guard breachA.maxFine = 300000000
#guard breachA.withinCaps 250000000
#guard !breachA.withinCaps 350000000
#guard breachSub.maxFine = 1000000000
#guard breachNoProfit.maxFine = 200000000
#guard !breachNoProfit.withinCaps 250000000
#guard breachA.ecbMayFine
#guard !({ breachA with directlyApplicable := false } : Breach).ecbMayFine

/-! ## Art. 7: close cooperation -/

def request : CloseCooperationRequest :=
  { notified := true, undertakesToAbide := true, undertakesToInform := true,
    nationalLegislation := true }
#guard request.conditionsMet
#guard !({ request with nationalLegislation := false } : CloseCooperationRequest).conditionsMet
#guard closeCooperationApplies ⟨2027, 1, 2⟩ = ⟨2027, 1, 16⟩
#guard instructionTimeframeValid 48 false
#guard !instructionTimeframeValid 24 false
#guard instructionTimeframeValid 24 true
#guard !mayTerminateAfterWarning [] ⟨2027, 3, 1⟩ (⟨2027, 3, 16⟩ : Date).toDays
#guard mayTerminateAfterWarning [] ⟨2027, 3, 1⟩ (⟨2027, 3, 17⟩ : Date).toDays
#guard !threeYearsLapsed [] ⟨2027, 3, 1⟩ (⟨2030, 3, 1⟩ : Date).toDays
#guard threeYearsLapsed [] ⟨2027, 3, 1⟩ (⟨2030, 3, 2⟩ : Date).toDays
#guard terminationDateValid [] ⟨2030, 3, 2⟩ (⟨2030, 6, 2⟩ : Date).toDays
-- 2 June 2030 is a Sunday, so the three months run to Monday 3 June (Reg 1182/71 Art. 3(4)).
#guard terminationDateValid [] ⟨2030, 3, 2⟩ (⟨2030, 6, 3⟩ : Date).toDays
#guard !terminationDateValid [] ⟨2030, 3, 2⟩ (⟨2030, 6, 4⟩ : Date).toDays
#guard Date.ofDays (disagreementDeadline hol dec11) = ⟨2026, 12, 18⟩
#guard Date.ofDays (gcDecisionDeadline hol (⟨2026, 12, 18⟩ : Date).toDays) = ⟨2026, 12, 29⟩

/-! ## Art. 24: Administrative Board of Review -/

def review : ReviewRequest :=
  { addressee := true, directAndIndividualConcern := false, againstReviewDecision := false,
    writtenWithGrounds := true, notified := ⟨2026, 12, 11⟩,
    lodged := (⟨2027, 1, 11⟩ : Date).toDays }
#guard Date.ofDays (reviewRequestDeadline hol ⟨2026, 12, 11⟩) = ⟨2027, 1, 11⟩
#guard review.admissible hol
#guard !({ review with lodged := (⟨2027, 1, 12⟩ : Date).toDays } : ReviewRequest).admissible hol
#guard !({ review with addressee := false } : ReviewRequest).admissible hol
#guard !({ review with againstReviewDecision := true } : ReviewRequest).admissible hol
#guard Date.ofDays (aborOpinionDeadline hol ⟨2027, 1, 8⟩) = ⟨2027, 3, 8⟩
#guard aborDecides 3 && !aborDecides 2
#guard !contestedDecisionSuspended false true

/-! ## Arts. 25 and 26: separation and the Supervisory Board -/

#guard !({ monetaryItems := 2, supervisoryItems := 1 } : GCMeeting).separated
#guard ({ monetaryItems := 0, supervisoryItems := 4 } : GCMeeting).separated
#guard boardSize 21 = 27
#guard boardDecides 27 14 false
#guard !boardDecides 27 13 true
#guard boardDecides 26 13 true
#guard !boardDecides 26 13 false
#guard steeringCommitteeValid 10 && !steeringCommitteeValid 11
#guard !deemedAdopted hol dec11 (some (⟨2026, 12, 29⟩ : Date).toDays)
#guard deemedAdopted hol dec11 (some (⟨2026, 12, 30⟩ : Date).toDays)
#guard !deemedAdoptedEmergency 100 (some 148)
#guard deemedAdoptedEmergency 100 (some 149)

/-! ## Arts. 32 to 34: dates -/

#guard inForce = ⟨2013, 11, 3⟩
#guard !ecbMayAdoptDecisions ⟨2014, 11, 3⟩ false
#guard ecbMayAdoptDecisions ⟨2014, 11, 3⟩ true
#guard !ecbMayAdoptDecisions ⟨2013, 11, 2⟩ true
#guard ecbMayAdoptDecisions ⟨2014, 11, 4⟩ false
#guard deemedAuthorised ⟨2010, 6, 1⟩
#guard dualVoting ⟨2015, 12, 31⟩ && !dualVoting ⟨2016, 1, 1⟩
#guard [2015, 2016, 2018, 2021, 2024, 2027].map reviewYear = [true, false, true, true, true, true]

end EuLaw.Banking.SSMTests
