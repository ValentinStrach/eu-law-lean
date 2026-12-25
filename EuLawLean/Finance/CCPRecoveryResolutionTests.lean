import EuLawLean.Finance.CCPRecoveryResolution

/-!
# Tests for the CCP Recovery and Resolution Regulation (Regulation (EU) 2021/23)

Worked cases for a Union CCP clearing interest rate swaps: dates of application, recovery plan
review and assessment deadlines, the second skin in the game after the EMIR default waterfall,
early intervention, the conditions for resolution, gains reduction and resolution cash calls,
write-down of shares and debt, the sale and bridge CCP rules and the no creditor worse off
payment. Amounts are in EUR million unless stated otherwise.
-/

namespace EuLaw.Finance.CCPRecoveryResolutionTests

open EuLaw.Time EuLaw.Finance EuLaw.Finance.CCPRecoveryResolution

/-! ## Dates of application (Art. 97) -/

-- Art. 9(14), second skin in the game: not yet required on 1 December 2022.
#guard appliesFrom 9 14 == ⟨2023, 2, 12⟩
#guard applies 9 14 ⟨2022, 12, 1⟩ == false
#guard applies 9 14 ⟨2023, 2, 12⟩ == true
-- Art. 9(1), duty to have a recovery plan: from 12 February 2022.
#guard applies 9 1 ⟨2022, 3, 1⟩ == true
-- Art. 12, resolution plans: only from 12 August 2022.
#guard applies 12 0 ⟨2022, 3, 1⟩ == false
-- Art. 10(5) is not in the early list; Art. 11 is.
#guard appliesFrom 10 5 == generalApplication
#guard appliesFrom 11 0 == earlyRecoveryFrom
-- Art. 95 (MiFIR amendment) applied retroactively from 4 July 2020; Art. 87(2) on entry into
-- force.
#guard appliesFrom 95 0 == ⟨2020, 7, 4⟩
#guard appliesFrom 87 2 == ⟨2021, 2, 11⟩
-- Art. 20, recompense: with the second skin, from 12 February 2023.
#guard appliesFrom 20 1 == secondSkinFrom

/-! ## Recovery plans (Arts. 9, 10) -/

/-- A complete plan of a commercial CCP. -/
def goodPlan : RecoveryPlan :=
  { defaultEvents := true, nonDefaultEvents := true, combinedEvents := true,
    matchedBookFullAllocation := true, nonDefaultLossAbsorption := true, replenishment := true,
    indicators := true, assumesPublicSupport := false, unlimitedExposures := false,
    boardApproved := true, recoveryCashCall := true, gainsReduction := true }

#guard goodPlan.compliant false == true
-- Relying on central bank emergency liquidity is fatal (Art. 9(11)(a)).
#guard { goodPlan with assumesPublicSupport := true }.compliant false == false
-- No cash call: fine for an EMIR Art. 1(4) entity, not for a commercial CCP (Art. 9(22)).
#guard { goodPlan with recoveryCashCall := false }.compliant true == true
#guard { goodPlan with recoveryCashCall := false }.compliant false == false

-- Art. 9(9): reviewed on 30 June 2025; a merger on 3 November 2025 brings the review forward.
#guard nextReviewDue ⟨2025, 6, 30⟩ ⟨2025, 11, 3⟩ true == ⟨2025, 11, 3⟩
#guard nextReviewDue ⟨2025, 6, 30⟩ ⟨2025, 11, 3⟩ false == ⟨2026, 6, 30⟩
-- Art. 10(2): submitted 31 March 2025, assessed by 30 September 2025.
#guard assessmentDeadline ⟨2025, 3, 31⟩ == ⟨2025, 9, 30⟩
-- Art. 10(5): transmitted 15 April 2025, recommendations by 15 June 2025.
#guard recommendationDeadline ⟨2025, 4, 15⟩ == ⟨2025, 6, 15⟩
-- Art. 10(8): revised plan, two months or three with the extension.
#guard revisedPlanDeadline ⟨2025, 10, 15⟩ false == ⟨2025, 12, 15⟩
#guard revisedPlanDeadline ⟨2025, 10, 15⟩ true == ⟨2026, 1, 15⟩
-- Art. 10(4): a comfort letter from the parent does not count.
#guard parentalSupportCounts false == false
-- Art. 9(6): indicators met but the CCP does not act: a notifiable deviation.
#guard deviatesFromIndicators true false == true
#guard deviatesFromIndicators true true == false

/-! ## Second skin in the game (Art. 9(14)) -/

-- Risk-based capital requirement of EUR 200 million: between EUR 20 and 50 million (in cents).
#guard secondSkinMin (EMIR.mio 200) == EMIR.mio 20
#guard secondSkinMax (EMIR.mio 200) == EMIR.mio 50
#guard secondSkinWithinBounds (EMIR.mio 30) (EMIR.mio 200) == true
#guard secondSkinWithinBounds (EMIR.mio 15) (EMIR.mio 200) == false
#guard secondSkinWithinBounds (EMIR.mio 60) (EMIR.mio 200) == false

/-- EMIR Art. 45 resources of the CCP: defaulter's margin 300, defaulter's default fund 50,
    first skin 20, survivors' default fund 400, survivors' margins 5000. -/
def res : EMIR.Resources := ⟨300, 50, 20, 400, 0, 5000⟩

-- A default loss of 900 in January 2024: the waterfall takes 770, the second skin 30, the
-- members 100 through recovery cash calls and gains reduction.
#guard (recover ⟨2024, 1, 10⟩ .default res 30 800 900).waterfall.total == 770
#guard (recover ⟨2024, 1, 10⟩ .default res 30 800 900).secondSkin == 30
#guard (recover ⟨2024, 1, 10⟩ .default res 30 800 900).members == 100
#guard (recover ⟨2024, 1, 10⟩ .default res 30 800 900).uncovered == 0
-- The same loss in December 2022, before Art. 9(14) applied: members bear 130.
#guard (recover ⟨2022, 12, 1⟩ .default res 30 800 900).secondSkin == 0
#guard (recover ⟨2022, 12, 1⟩ .default res 30 800 900).members == 130
-- A loss of 2000 exceeds recovery capacity: 400 uncovered (Art. 22(3)(c) territory).
#guard (recover ⟨2024, 1, 10⟩ .default res 30 800 2000).uncovered == 400
-- A cyber-attack loss of 50 (non-default event): no default fund, second skin then members.
#guard (recover ⟨2024, 1, 10⟩ .nonDefault res 30 800 50).waterfall.total == 0
#guard (recover ⟨2024, 1, 10⟩ .nonDefault res 30 800 50).secondSkin == 30
#guard (recover ⟨2024, 1, 10⟩ .nonDefault res 30 800 50).members == 20
-- Art. 18(5): a loss of 900 reaches the survivors' default fund; 360 does not.
#guard mustInformOfSurvivorsDF (EMIR.waterfall res 900) == true
#guard mustInformOfSurvivorsDF (EMIR.waterfall res 360) == false

/-! ## Early intervention (Arts. 18 to 20) -/

/-- A CCP likely to breach its capital requirements next month. -/
def stressed : EarlyInterventionFacts := ⟨true, false, false⟩
/-- A CCP with no trigger. -/
def calm : EarlyInterventionFacts := ⟨false, false, false⟩
/-- Point (i) justified by continuity of critical functions. -/
def piOk : PointIFacts := ⟨true, false, true, false, false⟩

#guard measureAllowed stressed .replenish piOk == true
#guard measureAllowed calm .replenish piOk == false
#guard measureAllowed stressed .implementRecoveryMeasures piOk == true
-- Point (i) without public interest, or to transfer another CCP's property: refused.
#guard measureAllowed stressed .implementRecoveryMeasures { piOk with publicInterest := false }
  == false
#guard measureAllowed stressed .implementRecoveryMeasures { piOk with transfersOtherCCP := true }
  == false
-- Art. 19(1): removal only if Art. 18 measures were not sufficient.
#guard removalAllowed true false true == true
#guard removalAllowed true false false == false
-- Art. 20: recompense after a non-default recovery with gains reduction, no resolution.
#guard recompenseAvailable ⟨2024, 5, 1⟩ .nonDefault true false == true
#guard recompenseAvailable ⟨2024, 5, 1⟩ .nonDefault true true == false
#guard recompenseAvailable ⟨2022, 9, 1⟩ .nonDefault true false == false
#guard recompenseBase 70 25 == 45

/-! ## Conditions for resolution (Arts. 21, 22) -/

/-- A CCP that cannot pay its liabilities as they fall due. -/
def illiquidCCP : FoltfFacts := ⟨false, false, false, true, false⟩
/-- No public support. -/
def noSupport : SupportFacts := ⟨false, false, false, false, false, false⟩
/-- A precautionary State guarantee meeting Art. 22(4). -/
def guarantee : SupportFacts := ⟨true, true, true, true, true, false⟩
/-- Resolution needed for continuity of critical functions. -/
def pi : PublicInterest := ⟨[.criticalFunctions], true, false⟩

#guard Objective.all.length == 4
#guard illiquidCCP.foltf noSupport == true
#guard resolutionAction illiquidCCP noSupport (.competentAuthority true) false pi false == true
-- Determination by the resolution authority without the necessary tools is not valid.
#guard resolutionAction illiquidCCP noSupport (.resolutionAuthority true false) false pi false
  == false
-- Only a qualifying State guarantee: not failing or likely to fail.
#guard ({ publicSupport := true, authorisationBreach := false, criticalFunctionFailure := false,
          recoveryFails := false, illiquid := false } : FoltfFacts).foltf guarantee == false
-- The same guarantee used to offset losses is extraordinary support.
#guard ({ publicSupport := true, authorisationBreach := false, criticalFunctionFailure := false,
          recoveryFails := false, illiquid := false } : FoltfFacts).foltf
          { guarantee with offsetsLosses := true } == true
-- Insolvency would serve the objectives as well: no resolution.
#guard resolutionAction illiquidCCP noSupport (.competentAuthority true) false
  { pi with insolvencyEquallyGood := true } false == false
-- Art. 22(5): harmful recovery measures, even without failing or likely to fail.
#guard resolutionAction ⟨false, false, false, false, false⟩ noSupport (.competentAuthority true)
  false pi true == true

/-! ## General principles and tools (Arts. 23, 27) -/

#guard validToolSet [.positionLossAllocation, .writeDownConversion] == true
#guard validToolSet [] == false
#guard residualWoundUp [.bridgeCCP] true == true
#guard residualWoundUp [.bridgeCCP, .writeDownConversion] true == false
-- Art. 27(3): outstanding cash calls of 100, of which 60 collectable in time.
#guard enforcedFirst 100 60 false == 60
#guard enforcedFirst 100 60 true == 0
-- Art. 27(5): FOLTF on 10 March 2025, notice 1 March 2026, enforcement 1 July 2026.
#guard deferredEnforcementOk ⟨2025, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true == true
-- Only one month's notice.
#guard deferredEnforcementOk ⟨2025, 3, 10⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true == false
-- After the 18 months (10 September 2026).
#guard deferredEnforcementOk ⟨2025, 3, 10⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 15⟩ true == false
-- Art. 27(7): members bear losses, no write-down, no better sequence: not allowed.
#guard sequencingOk true false false == false
#guard sequencingOk true true false == true
-- Art. 23(1)(a) to (c): loss of 180 over obligations 100, shares 50, two creditor levels.
#guard resolutionLosses 100 50 [200, 300] 180 == [100, 50, 30, 0]

/-! ## Position and loss allocation (Arts. 28 to 31) -/

/-- Bank A: gains 60, default fund 40 in the swap service, 50 in total. -/
def bankA : Member := ⟨1, 60, 40, 50⟩
/-- Bank B: gains 20, default fund 10 and 30. -/
def bankB : Member := ⟨2, 20, 10, 30⟩
/-- Bank C: no gains, default fund 50 and 70. -/
def bankC : Member := ⟨3, 0, 50, 70⟩
/-- The non-defaulting members. -/
def members : List Member := [bankA, bankB, bankC]

-- Art. 30(2): default event, 40 of gains reduced pro rata to gains due (60 and 20 of 80).
#guard gainsReduction .default members 40 bankA == 30
#guard gainsReduction .default members 40 bankB == 10
#guard gainsReduction .default members 40 bankC == 0
-- Art. 30(5): bank A is still owed 30.
#guard gainsStillOwed .default members 40 bankA == 30
-- Art. 28(3): non-default event, 200 requested, capped at default funds of 150, keyed to the
-- default fund contributions; bank B loses at most its gains of 20.
#guard gainsReductionCap .nonDefault members 200 == 150
#guard gainsReduction .nonDefault members 200 bankA == 50
#guard gainsReduction .nonDefault members 200 bankB == 20
-- Art. 31(1): default event, cash call of 150 against the swap default fund (100 in total).
#guard cashCall .default members 150 bankA == 60
#guard cashCall .default members 150 bankB == 15
#guard cashCall .default members 150 bankC == 75
#guard needsImpactAssessment .default members 150 == true
#guard needsImpactAssessment .default members 80 == false
-- Non-default event: all default funds (150 in total); 400 is capped at twice (bank A: 100).
#guard cashCall .nonDefault members 300 bankA == 100
#guard cashCall .nonDefault members 400 bankA == 100
#guard cashCall .nonDefault members 400 bankC == 140
-- Art. 29(1): the defaulter's portfolio was ported, so its contracts cannot be terminated.
#guard terminationAllowed .defaulter true == false
#guard terminationAllowed .affectedService true == true
-- Art. 31(2): bank B pays 5 of 15 and may be placed in default.
#guard mayPlaceInDefault 15 5 == true
#guard lossAllocationAvailable true == false

/-! ## Write-down and conversion (Arts. 32, 33) -/

/-- Shares 100, senior bonds 200, then ordinary unsecured liabilities with excluded items. -/
def claims : List Claim :=
  [⟨0, .ownership, 100⟩, ⟨1, .debtInstrument, 200⟩, ⟨2, .otherUnsecured, 300⟩,
   ⟨2, .initialMargin, 1000⟩, ⟨2, .employeeFixed, 5⟩, ⟨2, .taxSocial true, 7⟩,
   ⟨2, .taxSocial false, 3⟩]

-- Art. 33(4): initial margin, fixed pay and preferred tax claims are excluded.
#guard levelCapacity claims 2 == 303
#guard writeDown claims 2 250 == [100, 150, 0]
#guard writeDown claims 2 700 == [100, 200, 303]
#guard cancelOrDilute 15 == true
#guard conversionAllowed true false == false

/-! ## Sale of business and bridge CCP (Arts. 40, 42, 43) -/

-- Losses imposed: survivors' default fund 300, then cash calls 50, then gains reduction 100.
-- A consideration of 120 repays gains reduction first, then cash calls.
#guard refundConsideration [300, 50, 100] 120 == [0, 20, 100]
#guard remainingConsideration [300, 50, 100] 600 == 150
#guard purchaserAuthorisationDeadline ⟨2025, 1, 31⟩ == ⟨2025, 2, 28⟩
#guard accessPeriodOk 12 == true
#guard accessPeriodOk 13 == false
#guard bridgeBalanced 900 1000 == true
#guard bridgeBalanced 1100 1000 == false
#guard bridgeEligible true true true == true
#guard emirWaiverOk 12 == true
#guard prudentialWaiverMax 5 == 9
-- Art. 43(5), (6): last transfer 20 May 2025.
#guard bridgeTermination ⟨2025, 5, 20⟩ 0 == ⟨2027, 5, 20⟩
#guard bridgeTermination ⟨2025, 5, 20⟩ 1 == ⟨2028, 5, 20⟩
#guard BridgeEnd.periodExpired.woundUp == true
#guard BridgeEnd.merger.woundUp == false

/-! ## No creditor worse off (Arts. 60 to 62) -/

/-- A clearing member that lost 120 in resolution against 50 under the operating rules plus 40
    in insolvency. -/
def v1 : NcwoValuation := ⟨1, 120, 50, 40⟩
/-- A bondholder better off in resolution. -/
def v2 : NcwoValuation := ⟨2, 10, 20, 0⟩

#guard v1.payment == 30
#guard v1.respected == false
#guard v2.payment == 0
#guard paymentAfterCompensation v1 12 == 18
#guard art62Payments [v1, v2] == [(1, (30 : Rat)), (2, 0)]

end EuLaw.Finance.CCPRecoveryResolutionTests
