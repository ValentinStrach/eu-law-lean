import EuLawLean.Finance.AIFMD

/-!
# Tests for the AIFMD module (Directive 2011/61/EU, consolidated 16 April 2026)

Realistic cases: a small venture capital manager under the registration regime, a private
equity house acquiring a German Mittelstand company, a private credit fund under the 2024/927
loan origination rules, a legacy direct lending fund, delegation and depositary arrangements, and
the marketing passport.
-/

namespace EuLaw.Finance.AIFMD.Tests

open EuLaw.Time EuLaw.Finance.AIFMD

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-- Helper for the tests: Christmas and New Year holidays 2026-2027. -/
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-! ## Scope (Arts. 2 and 3) -/

-- Art. 3(2)(a): EUR 90 million including leverage is sub-threshold.
#guard subThreshold (mio 90) false
-- Art. 3(2)(b): EUR 450 million of closed-ended unleveraged private equity funds.
#guard subThreshold (mio 450) true
-- Art. 3(2): EUR 150 million with leverage or redemption rights is above the threshold.
#guard !subThreshold (mio 150) false
-- Art. 3(2)(b): EUR 600 million is above even the 500 million threshold.
#guard !subThreshold (mio 600) true
-- Exactly EUR 100 million still qualifies.
#guard subThreshold (mio 100) false

-- Arts. 2(3) and 3: regimes.
#guard regime .holdingCompany false (mio 2000) false false == .outOfScope
#guard regime .securitisationSpe false 0 false false == .outOfScope
#guard regime .manager true (mio 2000) false false == .intragroupExempt
#guard regime .manager false (mio 80) false false == .registrationOnly
#guard regime .manager false (mio 80) false true == .fullAuthorisation
#guard regime .manager false (mio 2000) false false == .fullAuthorisation

-- Art. 3(3): threshold exceeded on 2 March 2026, application by Wednesday 1 April 2026.
#guard Date.ofDays (applyForAuthorisationBy [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 1⟩

-- Directive (EU) 2024/927 Art. 3(1): 2024/927 rules from 16 April 2026, Art. 24 from 16 April 2027.
#guard !amendApplies ⟨2026, 4, 15⟩
#guard amendApplies ⟨2026, 4, 16⟩
#guard !reportingApplies ⟨2027, 4, 15⟩
#guard reportingApplies ⟨2027, 4, 16⟩

/-! ## Authorisation (Art. 8) -/

-- Complete application on 15 June 2026: decision by Tuesday 15 September.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 15⟩ 0) == ⟨2026, 9, 15⟩
-- Prolonged by three months: Tuesday 15 December 2026.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 15⟩ 3) == ⟨2026, 12, 15⟩
-- A prolongation of five months is capped at three.
#guard decisionDeadline [] ⟨2026, 6, 15⟩ 5 == decisionDeadline [] ⟨2026, 6, 15⟩ 3

-- Art. 8(5) third subparagraph: missing information sent on 1 September, authorised 15 September.
#guard mayStartManaging ⟨2026, 9, 15⟩ none ⟨2026, 9, 15⟩
#guard !mayStartManaging ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 10, 1⟩
#guard mayStartManaging ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 10, 2⟩

-- Art. 8(1): two full-time EU-domiciled managers; one is not enough.
def goodApp : Application :=
  { meetsConditions := true, capitalOk := true, qualifiedPersons := 2,
    shareholdersSuitable := true, sameMemberState := true, supervisionPrevented := false }
#guard goodApp.authorisable
#guard !({ goodApp with qualifiedPersons := 1 }).authorisable
#guard !({ goodApp with sameMemberState := false }).authorisable

/-! ## Capital (Art. 9) -/

-- External AIFM with EUR 100 million: EUR 125 000.
#guard capitalRequirement false (mio 100) == eur 125000
-- External AIFM with EUR 1 billion: 125 000 + 0,02 % of 750 million = EUR 275 000.
#guard capitalRequirement false (mio 1000) == eur 275000
-- Internally managed AIF with EUR 1 billion: 300 000 + 150 000 = EUR 450 000.
#guard capitalRequirement true (mio 1000) == eur 450000
-- EUR 100 billion: capped at EUR 10 million.
#guard capitalRequirement false (mio 100000) == eur 10000000
-- Art. 9(4): EUR 800 million own, 300 million delegated out, 500 million managed for others.
#guard ({ managed := mio 800, delegatedOut := mio 300, underDelegation := mio 500 } : Portfolios).value == mio 1100
-- Art. 9(6): guarantee of EUR 1 million covers at most half of the EUR 150 000 additional amount.
#guard guaranteeRelief false (mio 1000) (mio 1) == eur 75000
-- Art. 9(5): floor of Regulation 2019/2033 at EUR 400 000 wins over EUR 275 000.
#guard ownFundsRequirement false (mio 1000) (eur 400000) 0 == eur 400000
-- Art. 9(7) and (10).
#guard professionalLiabilityCovered false true
#guard !professionalLiabilityCovered false false
#guard !capitalRulesApply true

/-! ## Loan origination (Arts. 4, 15, 16 and 61(6)) -/

-- Art. 4(1)(at): 60 % of NAV in originated loans makes the AIF loan-originating, 40 % does not.
#guard loanOriginating false 600 1000
#guard !loanOriginating false 400 1000
#guard loanOriginating true 0 1000

-- Art. 15(4b): 175 % for an open-ended fund, 300 % for a closed-ended fund.
#guard leverageWithinLimit true 1750 0 1000
#guard !leverageWithinLimit true 1760 0 1000
#guard leverageWithinLimit false 3000 0 1000
#guard !leverageWithinLimit false 3500 0 1000
-- Borrowing of 600 fully covered by capital commitments does not count: 2 900 / 1 000.
#guard leverageWithinLimit false 3500 600 1000

-- Art. 15(4a): 20 % of capital to another AIF is fine, 20,1 % is not.
#guard singleBorrowerOk .aif 200 1000
#guard !singleBorrowerOk .aif 201 1000
#guard singleBorrowerOk .other 900 1000

-- Art. 15(4c) and (4d): first subscription 4 May 2026, limit from 4 May 2028 at the latest.
#guard limitDateValid ⟨2026, 5, 4⟩ ⟨2028, 5, 4⟩ 0
#guard !limitDateValid ⟨2026, 5, 4⟩ ⟨2028, 5, 5⟩ 0
#guard limitDateValid ⟨2026, 5, 4⟩ ⟨2029, 5, 4⟩ 12
#guard !limitDateValid ⟨2026, 5, 4⟩ ⟨2029, 5, 4⟩ 13
#guard suspensionValid ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩
#guard !suspensionValid ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩

-- Art. 16(2a) and (2b).
#guard structureOk false false
#guard !structureOk true false
#guard lmtSelectionOk ⟨2026, 12, 11⟩ false [2, 3]
#guard !lmtSelectionOk ⟨2026, 12, 11⟩ false [5, 6]
#guard lmtSelectionOk ⟨2026, 1, 11⟩ false [5, 6]

-- Art. 61(6): a direct lending fund constituted 1 June 2023 that raised new capital in 2025.
#guard !fundLimitsApply ⟨2023, 6, 1⟩ ⟨2026, 12, 11⟩ true false
#guard !fundLimitsApply ⟨2023, 6, 1⟩ ⟨2029, 4, 16⟩ true false
#guard fundLimitsApply ⟨2023, 6, 1⟩ ⟨2029, 4, 17⟩ true false
-- Without new capital: never bound; with an opt-in: bound now.
#guard !fundLimitsApply ⟨2023, 6, 1⟩ ⟨2035, 1, 1⟩ false false
#guard fundLimitsApply ⟨2023, 6, 1⟩ ⟨2026, 12, 11⟩ false true
-- A fund constituted on 1 January 2025: bound from 16 April 2026.
#guard !fundLimitsApply ⟨2025, 1, 1⟩ ⟨2026, 4, 15⟩ true false
#guard fundLimitsApply ⟨2025, 1, 1⟩ ⟨2026, 12, 11⟩ true false
-- Art. 61(6) second subparagraph: legacy open-ended fund at 200 % may not increase leverage.
#guard !legacyChangeOk 20000 21000 17500
#guard legacyChangeOk 20000 19000 17500
#guard legacyChangeOk 15000 17500 17500
#guard !legacyChangeOk 15000 18000 17500

-- The example private credit fund on 11 December 2026: limits bind, ramp-up still running.
#guard exampleFund.compliant ⟨2026, 12, 11⟩
-- After the ramp-up, 25 % to a bank breaches Art. 15(4a).
def bankHeavy : LoanFund := { exampleFund with borrowers := [(.financialUndertaking, 250)] }
#guard bankHeavy.compliant ⟨2027, 5, 3⟩
#guard !bankHeavy.compliant ⟨2027, 5, 4⟩
-- During liquidation the limit ceases to apply.
#guard ({ bankHeavy with liquidating := true }).compliant ⟨2028, 1, 1⟩
-- Open-ended at 200 % without demonstrated liquidity management fails.
def openFund : LoanFund := { exampleFund with openEnded := true, exposure := 2000 }
#guard !openFund.compliant ⟨2026, 12, 11⟩
-- Solely shareholder loans of 140 % of capital: leverage limit off.
def shFund : LoanFund :=
  { exampleFund with exposure := 5000, solelyShareholderLoans := true, shareholderLoans := 1400 }
#guard shFund.compliant ⟨2026, 12, 11⟩

-- Art. 15(4e).
#guard !ProhibitedBorrower.depositaryOrDelegate.allowed
#guard (ProhibitedBorrower.groupEntity true true).allowed
#guard !(ProhibitedBorrower.groupEntity false true).allowed
#guard ProhibitedBorrower.unrelated.allowed

-- Art. 15(4i): 5 % retention; a five-year loan until maturity, a ten-year loan for eight years.
#guard retentionOk 50 1000
#guard !retentionOk 49 1000
#guard Date.ofDays (retentionUntil ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false) == ⟨2031, 1, 10⟩
#guard Date.ofDays (retentionUntil ⟨2026, 1, 10⟩ ⟨2036, 1, 10⟩ false) == ⟨2034, 1, 10⟩
#guard Date.ofDays (retentionUntil ⟨2026, 1, 10⟩ ⟨2036, 1, 10⟩ true) == ⟨2036, 1, 10⟩
#guard !(RetentionDerogation.deterioration false).available
#guard RetentionDerogation.liquidation.available
-- Art. 61(6) fifth subparagraph: a loan originated in March 2024 is outside the per-loan rules.
#guard !loanRulesApply ⟨2024, 3, 1⟩ ⟨2026, 12, 11⟩
#guard loanRulesApply ⟨2026, 5, 1⟩ ⟨2026, 12, 11⟩

/-! ## Delegation (Art. 20) -/

def pmDelegation : Delegation :=
  { notified := true, objectiveReasons := true, sufficientResources := true,
    portfolioOrRisk := true, authorisedAssetManager := true, priorApproval := false,
    thirdCountry := true, cooperation := true, effectiveSupervision := true,
    depositary := false, unmanagedConflict := false, letterBox := false,
    distributorOwnBehalf := false }
-- Portfolio management delegated to a supervised US adviser with an MoU in place.
#guard pmDelegation.permitted
#guard !({ pmDelegation with cooperation := false }).permitted
#guard !({ pmDelegation with letterBox := true }).permitted
#guard !({ pmDelegation with notified := false }).permitted
#guard subDelegationPermitted true true pmDelegation
#guard !subDelegationPermitted false true pmDelegation
-- Art. 20(6a): a MiFID distributor acting on its own behalf is not a delegate.
#guard !({ pmDelegation with distributorOwnBehalf := true }).isDelegation ⟨2026, 12, 11⟩

/-! ## Depositary (Art. 21) -/

#guard DepositaryKind.creditInstitution.eligible false false
#guard DepositaryKind.professionalEntity.eligible true true
#guard !DepositaryKind.professionalEntity.eligible false true
#guard !primeBrokerOk true false
-- Art. 21(5a): a Luxembourg bank for a Maltese AIF where the local market holds EUR 40 billion.
#guard euAifLocationOk ⟨2026, 12, 11⟩ false .creditInstitution true true true (mio 40000)
#guard !euAifLocationOk ⟨2026, 12, 11⟩ false .creditInstitution true true true (mio 60000)
#guard !euAifLocationOk ⟨2026, 1, 11⟩ false .creditInstitution true true true (mio 40000)
#guard !euAifLocationOk ⟨2026, 12, 11⟩ false .investmentFirm true true true (mio 40000)
-- Art. 21(6): third country listed on 1 March 2027, new depositary by 1 March 2029.
#guard Date.ofDays (replacementDeadline ⟨2027, 3, 1⟩) == ⟨2029, 3, 1⟩
#guard liableForLoss false false
#guard !liableForLoss true false

/-! ## Leverage measures (Art. 25(4)) -/

-- Notified Tuesday 1 December 2026: the measure may take effect from Tuesday 15 December.
#guard leverageMeasureNoticeOk [] ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ false
#guard !leverageMeasureNoticeOk [] ⟨2026, 12, 1⟩ ⟨2026, 12, 14⟩ false
#guard leverageMeasureNoticeOk [] ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ true

/-! ## Control of non-listed companies (Arts. 26, 27 and 30) -/

#guard control 5100
#guard !control 5000
#guard controlSectionApplies 6000 false false
#guard !controlSectionApplies 6000 true false
#guard issuerControl 3000 3000

-- Art. 27(1): 9 % to 10 % reaches the first threshold.
#guard mustNotify 900 1000 false false
-- 10 % to 12 % exceeds it.
#guard mustNotify 1000 1200 false false
-- 12 % to 19 % crosses nothing.
#guard !mustNotify 1200 1900 false false
-- 25 % to 19 % falls below 20 %.
#guard mustNotify 2500 1900 false false
-- 50 % to 50,01 %: control acquired, notification due.
#guard mustNotify 5000 5001 false false
-- 74 % to 76 %.
#guard mustNotify 7400 7600 false false
-- Real estate SPV: no notification.
#guard !mustNotify 900 6000 false true

-- Art. 27(5): threshold crossed Tuesday 1 December 2026, notification by Tuesday 15 December.
#guard Date.ofDays (notificationDeadline [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 15⟩
-- Control acquired Friday 18 December 2026, with Christmas holidays: Tuesday 5 January 2027.
#guard Date.ofDays (notificationDeadline xmas ⟨2026, 12, 18⟩) == ⟨2027, 1, 5⟩

-- Art. 30: control acquired 15 January 2026, window until 15 January 2028 inclusive.
#guard strippingWindow ⟨2026, 1, 15⟩ ⟨2028, 1, 15⟩
#guard !strippingWindow ⟨2026, 1, 15⟩ ⟨2028, 1, 16⟩
#guard !strippingWindow ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩

-- Mittelstand target: net assets 120, capital 50, legal reserve 5, profits 20, losses brought
-- forward 4 (EUR million).
def target : Accounts :=
  { netAssets := 120, subscribedCapital := 50, uncalledNotShown := 0,
    undistributableReserves := 5, profits := 20, profitsBroughtForward := 0,
    availableReserves := 0, lossesBroughtForward := 4, placedToReserve := 1 }
-- A dividend of 15 is within profits (20 - 4 - 1) and keeps net assets above 55.
#guard !target.caught 15
-- A dividend of 16 exceeds distributable profits.
#guard target.caught 16
-- A leveraged recap paying 70 would bring net assets below the floor.
#guard target.caught 70
-- Buying back own shares for 60 keeps net assets at the floor of 55 plus 5.
#guard !target.ownSharesCaught 60
#guard target.ownSharesCaught 66
#guard !mayFacilitate ⟨2026, 1, 15⟩ ⟨2027, 6, 1⟩ target 70
#guard mayFacilitate ⟨2026, 1, 15⟩ ⟨2028, 2, 1⟩ target 70
-- Art. 30(3)(b): reserve of 4 on a reduced capital of 40 is exempt; 5 is not.
#guard lossOffsetExempt 4 40
#guard !lossOffsetExempt 5 40

/-! ## Marketing (Arts. 31 and 32) -/

-- Complete file received Monday 2 November 2026: transmission by Monday 30 November.
#guard Date.ofDays (passportTransmissionDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 11, 30⟩
#guard homeMarketingDeadline [] ⟨2026, 11, 2⟩ == passportTransmissionDeadline [] ⟨2026, 11, 2⟩
-- Change information received 2 November: objection by Monday 23 November.
#guard Date.ofDays (changeObjectionDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 11, 23⟩
#guard changeNoticeTimely ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩
#guard !changeNoticeTimely ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩

end EuLaw.Finance.AIFMD.Tests
