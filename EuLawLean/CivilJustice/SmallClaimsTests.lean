import EuLawLean.CivilJustice.SmallClaims

/-!
# European Small Claims Procedure, Regulation 861/2007: tests

Cross-border small claims, one modelled on C-627/17 (facts simplified), the others on typical
situations. Persons are fictitious. Periods use French public holidays of 2026 (Easter Monday,
1 May, 8 May, Ascension).
-/

namespace EuLaw.CivilJustice.SmallClaims.Tests

open EuLaw.CivilJustice.SmallClaims
open EuLaw.Time

-- French public holidays used for the periods
def frHol : List Date := [⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 8⟩, ⟨2026, 5, 14⟩]

-- Entry into force and application in time (Art. 29)
#guard entryIntoForce == ⟨2007, 8, 1⟩
#guard applies ⟨2009, 1, 1⟩
#guard !applies ⟨2008, 12, 31⟩

-- Value of the claim (Art. 2(1)): interest, expenses and disbursements are excluded
def flight : Claim := { principal := 480000, interest := 40000, expenses := 15000, disbursements := 5000 }
#guard flight.inScope
#guard flight.total == 540000
#guard ({ principal := 500000 } : Claim).inScope
#guard !({ principal := 500001 } : Claim).inScope
#guard !({ principal := 600000, interest := 0 } : Claim).inScope

-- Excluded matters (Art. 2(1) and 2(2))
#guard !({ principal := 100000, matter := .employment } : Claim).inScope
#guard !({ principal := 100000, matter := .privacyPersonality } : Claim).inScope
#guard !({ principal := 100000, matter := .tenancy } : Claim).inScope
#guard ({ principal := 100000, matter := .tenancyMonetary } : Claim).inScope
#guard !({ principal := 100000, matter := .actaIureImperii } : Claim).inScope
#guard !({ principal := 100000, matter := .arbitration } : Claim).inScope

-- Cross-border case (Art. 3): a Polish consumer sues an Irish airline in Poland
def airline : Case where
  claim := { principal := 60000, interest := 2500 }
  claimant := { domicile := .PL }
  defendant := { domicile := .IE }
  court := .PL
  received := ⟨2026, 3, 2⟩
#guard airline.crossBorder
#guard airline.inScope
#guard commence airline true false false == .proceed
#guard commence airline false false false == .rectify
#guard commence airline true true false == .dismiss
#guard afterRectification false == .dismiss

-- C-627/17: both parties in Slovakia, Slovak court: not cross-border, national procedure
def energy : Case where
  claim := { principal := 9932 }
  claimant := { domicile := .SK }
  defendant := { domicile := .SK }
  court := .SK
  received := ⟨2017, 6, 1⟩
#guard !energy.crossBorder
#guard !energy.inScope
#guard commence energy true false false == .nationalProcedure
#guard commence energy true false true == .withdrawn

-- Habitual residence abroad suffices (Art. 3(1)); Denmark is a third State (assumption)
#guard ({ energy with claimant := { domicile := .SK, habitualResidence := .AT } } : Case).inScope
#guard !({ energy with claimant := { domicile := .DK } } : Case).inScope

-- Received before 1 January 2009: not applicable (Art. 29)
#guard !({ airline with received := ⟨2008, 12, 31⟩ } : Case).inScope

-- Counterclaims (Art. 5(7))
#guard track airline none == .european
#guard track airline (some { principal := 300000 }) == .european
#guard track airline (some { principal := 700000 }) == .national
#guard track energy none == .national

-- Time limits under Regulation 1182/71 (Arts. 5 and 7)
-- Form received Monday 2 March 2026: dispatch to the defendant by Monday 16 March
#guard Date.ofDays (dispatchToDefendantBy frHol ⟨2026, 3, 2⟩) == ⟨2026, 3, 16⟩
-- Served Friday 20 March: 30 days end on Sunday 19 April, extended to Monday 20 April
#guard Date.ofDays (responseDeadline frHol ⟨2026, 3, 20⟩) == ⟨2026, 4, 20⟩
#guard responseInTime frHol ⟨2026, 3, 20⟩ ⟨2026, 4, 20⟩
#guard !responseInTime frHol ⟨2026, 3, 20⟩ ⟨2026, 4, 21⟩
-- Served Friday 6 March: Sunday 5 April, then Easter Monday, so Tuesday 7 April
#guard Date.ofDays (responseDeadline frHol ⟨2026, 3, 6⟩) == ⟨2026, 4, 7⟩
-- An extension of 10 days granted under Art. 14(2)
#guard responseInTime frHol ⟨2026, 3, 20⟩ ⟨2026, 4, 28⟩ 10
-- Response received Monday 20 April: copy to the claimant by 4 May, judgment or step by 20 May
#guard Date.ofDays (dispatchToClaimantBy frHol ⟨2026, 4, 20⟩) == ⟨2026, 5, 4⟩
#guard Date.ofDays (conclusionBy frHol ⟨2026, 4, 20⟩) == ⟨2026, 5, 20⟩
-- Default judgment (Art. 7(3))
#guard defaultJudgment frHol ⟨2026, 3, 20⟩ none
#guard defaultJudgment frHol ⟨2026, 3, 20⟩ (some ⟨2026, 4, 22⟩)
#guard !defaultJudgment frHol ⟨2026, 3, 20⟩ (some ⟨2026, 4, 15⟩)

-- Steps under Art. 7(1): summons Monday 1 June, hearing by Wednesday 1 July
#guard (Step.summonHearing ⟨2026, 6, 1⟩ ⟨2026, 6, 25⟩).lawful frHol
#guard !(Step.summonHearing ⟨2026, 6, 1⟩ ⟨2026, 7, 3⟩).lawful frHol
#guard (Step.furtherDetails 30).lawful frHol
#guard !(Step.furtherDetails 45).lawful frHol
#guard Date.ofDays (judgmentAfterHearingBy frHol ⟨2026, 6, 25⟩) == ⟨2026, 7, 27⟩

-- Extension (Art. 14(2)) and court limits (Art. 14(3))
#guard TimeLimit.response.extendable && TimeLimit.conclusion.extendable
#guard !TimeLimit.dispatchToDefendant.extendable && !TimeLimit.review.extendable
#guard TimeLimit.judgmentAfterHearing.courtLimit && !TimeLimit.response.courtLimit

-- Oral hearing (Arts. 5(1a) and 8)
#guard oralHearing true false false
#guard oralHearing false true false
#guard !oralHearing false true true
#guard hearingMode true false == .distance
#guard hearingMode true true == .physical
#guard hearingMode false false == .physical
#guard distanceRequestGrounded true true
#guard !representationMandatory

-- Service (Art. 13)
#guard ServiceMethod.postal.valid false true true
#guard !ServiceMethod.accessPoint.valid false true true
#guard ServiceMethod.accessPoint.valid true true true
#guard !ServiceMethod.orderForPaymentMethod.valid false true true
#guard ServiceMethod.orderForPaymentMethod.valid false false false

-- Fees and costs (Arts. 15a and 16; C-554/17)
#guard feeCompliant 3500 3500 false
#guard !feeCompliant 5000 3500 false
#guard costBearer .claimantWins == .defendant
#guard costBearer .partialSuccess == .nationalLaw
#guard ({ incurred := 120000, excluded := 45000 } : Costs).award == 75000
#guard ({ incurred := 10000, excluded := 20000 } : Costs).award == 0

-- Review (Art. 18): acquainted Thursday 10 September 2026; 30 days end Saturday 10 October
#guard Date.ofDays (reviewDeadline frHol ⟨2026, 9, 10⟩ none) == ⟨2026, 10, 12⟩
-- Bank account frozen on Tuesday 1 September: the period runs from then, ending 1 October
#guard Date.ofDays (reviewDeadline frHol ⟨2026, 9, 10⟩ (some ⟨2026, 9, 1⟩)) == ⟨2026, 10, 1⟩
def notServed : ReviewGrounds := { notServedInTime := true }
#guard review frHol ⟨2026, 9, 10⟩ none ⟨2026, 10, 5⟩ notServed == .nullAndVoid
#guard review frHol ⟨2026, 9, 10⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 10, 5⟩ notServed == .remainsInForce
#guard review frHol ⟨2026, 9, 10⟩ none ⟨2026, 10, 5⟩ { notServed with failedToChallenge := true } == .remainsInForce
#guard review frHol ⟨2026, 9, 10⟩ none ⟨2026, 10, 5⟩ { forceMajeure := true } == .nullAndVoid
#guard review frHol ⟨2026, 9, 10⟩ none ⟨2026, 10, 5⟩ {} == .remainsInForce

-- Art. 18(1)(a): the defendant received the claim form and the hearing summons on time.
-- The summons directed her to the wrong courthouse, preventing her from defending the claim.
-- She did not appear and sought review the day after learning of the judgment.
private def wrongCourthouse : ReviewGrounds := { hearingSummonsPreventedDefence := true }
#guard review frHol ⟨2026, 3, 2⟩ none ⟨2026, 3, 3⟩ wrongCourthouse == .nullAndVoid
#guard review frHol ⟨2026, 3, 2⟩ none ⟨2026, 3, 3⟩
    { wrongCourthouse with failedToChallenge := true } == .remainsInForce
#guard review frHol ⟨2026, 3, 2⟩ none ⟨2026, 3, 3⟩
    { wrongCourthouse with enteredAppearance := true } == .remainsInForce
-- A late summons also qualifies. In written proceedings the manner of service alone can
-- suffice: the copy of the claim form arrived on time but was illegible, preventing a defence.
#guard review frHol ⟨2026, 3, 2⟩ none ⟨2026, 3, 3⟩ { notSummonedInTime := true } == .nullAndVoid
#guard review frHol ⟨2026, 3, 2⟩ none ⟨2026, 3, 3⟩ { claimServicePreventedDefence := true } == .nullAndVoid

-- Art. 18(2): the defendant learned of the judgment on 2 March but could first react on
-- 16 March. A 6 April application precedes the 15 April deadline.
private def learnedJudgment : Date := ⟨2026, 3, 2⟩
private def firstAbleToReact : Date := ⟨2026, 3, 16⟩
#guard Date.ofDays (reviewDeadline frHol learnedJudgment none firstAbleToReact) == ⟨2026, 4, 15⟩
#guard review frHol learnedJudgment none ⟨2026, 4, 6⟩ notServed firstAbleToReact == .nullAndVoid
#guard reviewInTime frHol learnedJudgment none ⟨2026, 4, 15⟩ firstAbleToReact
#guard !reviewInTime frHol learnedJudgment none ⟨2026, 4, 16⟩ firstAbleToReact
-- A freeze on 10 March starts the clock even though the defendant still could not react.
#guard Date.ofDays (reviewDeadline frHol learnedJudgment (some ⟨2026, 3, 10⟩) firstAbleToReact) ==
  ⟨2026, 4, 9⟩
-- Being able to react before learning the judgment's contents does not start the period.
#guard reviewStart ⟨2026, 3, 16⟩ none (ableToReactOn := ⟨2026, 3, 2⟩) == ⟨2026, 3, 16⟩

-- Recognition and enforcement (Arts. 20 to 23a)
#guard recognisedWithoutDeclaration .PL .IE
#guard !recognisedWithoutDeclaration .PL .DK
#guard !recognisedWithoutDeclaration .PL .CH
#guard certificateExtraCost == 0
#guard enforcementFileComplete { judgmentCopy := true, certificateCopy := true, translationNeeded := true, translation := true }
#guard !enforcementFileComplete { judgmentCopy := true, certificateCopy := true, translationNeeded := true, translation := false }
#guard !securityRequirable true
def earlier : OrderForPayment.EarlierDecision := { sameCauseAndParties := true, recognisable := true, couldNotBeRaised := true }
#guard enforcementRefused true (some earlier)
#guard !enforcementRefused true (some { earlier with couldNotBeRaised := false })
#guard stayAvailable false true false false .security
#guard !stayAvailable false true false false .stay
#guard stayAvailable true false false true .stay
#guard !stayAvailable false false false true .protectiveOnly
#guard settlementRecognised .PL .IE true true
#guard !settlementRecognised .PL .IE true false

end EuLaw.CivilJustice.SmallClaims.Tests
