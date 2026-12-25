import EuLawLean.Finance.InsuranceRecoveryResolution

/-!
# Tests for the IRRD module (Directive (EU) 2025/1)

Realistic cases: the dates around 25 December 2026 and 30 January 2027, the market coverage of a
small national market of five insurers (Arts. 5(2) and 9(2)), who must plan (Arts. 5(3), 9(2)),
plan deadlines (Arts. 5(4), 6), plan content (Art. 5(6)), failing or likely to fail with Solvency
II own funds (Art. 19(4)), the public interest test and the outcome (Arts. 19, 21), the tools
(Arts. 26, 27, 30, 32), the write-down exclusions and waterfall (Arts. 35, 38) and the no
creditor worse off safeguard (Arts. 55 to 57).
-/

namespace EuLaw.Finance.InsuranceRecoveryResolutionTests

open EuLaw.Time EuLaw.Finance.InsuranceRecoveryResolution
open EuLaw.Finance.SolvencyII (eur OwnFunds)

/-! ## Dates (Arts. 100, 101) -/

#guard entryIntoForce == ⟨2025, 1, 28⟩
#guard !applies modelDate
#guard !applies ⟨2027, 1, 29⟩
#guard applies ⟨2027, 1, 30⟩
#guard transpositionDeadline.addDays 1 == application
-- The Commission review report is due three years after transposition.
#guard transpositionDeadline.addMonths 36 == reviewReport

/-! ## Market coverage (Arts. 5(2), 9(2)) -/

-- Life market (gross technical provisions, EUR million) and non-life market (gross written
-- premiums, EUR million) of a small Member State.
def lifeLeader : MarketEntry := ⟨eur 30000000000, eur 500000000, true, false, true, false⟩
def composite : MarketEntry := ⟨eur 15000000000, eur 2000000000, true, false, false, false⟩
def groupSub : MarketEntry := ⟨eur 10000000000, eur 1500000000, false, true, false, true⟩
def motorInsurer : MarketEntry := ⟨0, eur 1000000000, false, false, false, false⟩
def localMutual : MarketEntry := ⟨eur 5000000000, eur 500000000, false, false, false, false⟩
def market : List MarketEntry := [lifeLeader, composite, groupSub, motorInsurer, localMutual]

-- Life: 45 of 60 billion covered individually (75 %); non-life: 2.5 of 5.5 billion (45 %).
#guard marketTotal (·.lifeProvisions) market == eur 60000000000
#guard coveredSum (countsForRecovery false) (·.nonLifePremiums) market == eur 2500000000
#guard !recoveryCoverageMet false market
-- Counting the subsidiary covered by its group plan: non-life 4 of 5.5 billion (72.7 %).
#guard recoveryCoverageMet true market
-- Resolution planning: life 30 of 60 billion (50 %) but non-life 0.5 of 5.5 billion (9 %).
#guard !resolutionCoverageMet false market
#guard !resolutionCoverageMet true market
-- Adding the composite to resolution planning: non-life 2.5 or 4 of 5.5 billion.
def market2 : List MarketEntry :=
  [lifeLeader, { composite with resolutionPlanning := true }, groupSub, motorInsurer, localMutual]
#guard resolutionCoverageMet false market2
-- Exactly 60 % meets the threshold, 59.99 % does not.
#guard meetsShare 6000 10000 recoveryShareBp
#guard !meetsShare 5999 10000 recoveryShareBp

/-! ## Who must plan (Arts. 5(1), 5(3), 9) -/

def largeInsurer : PlanningFacts := ⟨true, true, false, false, false, false, false⟩
def smallMutual : PlanningFacts := ⟨true, false, true, false, false, false, false⟩
#guard resolutionPlanRequired largeInsurer
#guard individualRecoveryPlanRequired largeInsurer
-- A small and non-complex localMutual is exempt unless it is a particular regional risk.
#guard !recoveryPlanningSubject smallMutual
#guard recoveryPlanningSubject { smallMutual with particularRiskSupervisor := true }
-- A subsidiary covered by the group plan has no individual plan.
#guard !individualRecoveryPlanRequired { largeInsurer with inGroupRecoveryPlanning := true }

/-! ## Deadlines (Arts. 5(4), 6) -/

-- First plan submitted on 30 June 2027: review by 30 March 2028.
#guard reviewDeadline ⟨2027, 6, 30⟩ == ⟨2028, 3, 30⟩
-- Deficiencies notified on 31 March 2028: revised plan by 31 May 2028, or 30 June 2028.
#guard revisedPlanDeadline ⟨2028, 3, 31⟩ false == ⟨2028, 5, 31⟩
#guard revisedPlanDeadline ⟨2028, 3, 31⟩ true == ⟨2028, 6, 30⟩
-- Regular update due two years after the last one.
#guard nextUpdateDue ⟨2027, 6, 30⟩ == ⟨2029, 6, 30⟩
#guard !updateDue ⟨2027, 6, 30⟩ ⟨2028, 12, 1⟩ false false
#guard updateDue ⟨2027, 6, 30⟩ ⟨2028, 12, 1⟩ true false
#guard updateDue ⟨2027, 6, 30⟩ ⟨2029, 6, 30⟩ false false

/-! ## Plan content (Art. 5(5) to (10)) -/

-- An SCR recovery plan submitted in March 2019 triggers point (g) in a plan of June 2027; one of
-- March 2017 does not.
#guard scrPlanInLastTenYears ⟨2027, 6, 30⟩ [⟨2019, 3, 15⟩]
#guard !scrPlanInLastTenYears ⟨2027, 6, 30⟩ [⟨2017, 3, 15⟩]
def plan : RecoveryPlan := ⟨true, true, true, true, true, true, true, false, false, true⟩
#guard plan.submittable false
#guard !plan.submittable true
#guard !(({ plan with assumesPublicSupport := true }).contentComplete false)
-- SCR of EUR 100 million covered by EUR 80 million Tier 1 and EUR 15 million Tier 2: breach,
-- remedial action required.
#guard remedialActionRequired ⟨eur 80000000, eur 15000000, 0, 0⟩ (eur 100000000)
#guard !remedialActionRequired ⟨eur 90000000, eur 15000000, 0, 0⟩ (eur 100000000)
#guard mustNotify true false
#guard !mustNotify false false

/-! ## Conditions for resolution (Arts. 19, 21) -/

-- MCR of EUR 40 million; Tier 1 of EUR 30 million and basic Tier 2 of EUR 20 million: only
-- EUR 8 million of Tier 2 is eligible (20 %), so EUR 38 million: breach.
#guard mcrBreached ⟨eur 30000000, eur 20000000, 0, 0⟩ (eur 40000000)
def failing : FoltfFacts := { mcrBreach := true, noProspectOfRestoration := true }
#guard failing.foltf
#guard !({ mcrBreach := true } : FoltfFacts).foltf
def pi : PublicInterestFacts := ⟨[.policyHolders, .criticalFunctions], .worse⟩
def noPi : PublicInterestFacts := ⟨[.policyHolders], .same⟩
#guard outcome ⟨2027, 3, 1⟩ failing false pi == .resolution
#guard outcome ⟨2027, 3, 1⟩ failing false noPi == .windingUp
#guard outcome ⟨2027, 3, 1⟩ failing true pi == .alternativeMeasure
#guard outcome ⟨2027, 3, 1⟩ {} false pi == .noResolution
#guard outcome modelDate failing false pi == .notYetApplicable
-- Holding company resolved because its subsidiary fails (Art. 20(3)).
#guard mayTakeResolutionAction .holdingCompany false true true true
#guard !mayTakeResolutionAction .thirdCountryBranch true false false false

/-! ## Tools (Arts. 26, 27, 30, 32) -/

#guard actionLawful [.bridgeUndertaking, .writeDownConversion] true
#guard !actionLawful [.assetLiabilitySeparation] false
#guard actionLawful [.solventRunOff, .assetLiabilitySeparation] false
#guard residualWoundUp [.saleOfBusiness] true
#guard !residualWoundUp [.saleOfBusiness] false
#guard !residualWoundUp [.saleOfBusiness, .writeDownConversion] true
#guard !mayUnderwriteNewBusiness [.solventRunOff]
#guard !runOffStartLawful true false
#guard separationPermitted [.solventRunOff] false true false
#guard !separationPermitted [] true true true
-- Bridge receiving EUR 900 million of liabilities against EUR 1 billion of assets.
#guard bridgeTransferLawful (eur 900000000) (eur 1000000000)
#guard !bridgeTransferLawful (eur 1100000000) (eur 1000000000)

/-! ## Write-down or conversion (Arts. 35, 36, 38) -/

-- Secured loan of EUR 50 million with EUR 40 million collateral: EUR 10 million eligible.
#guard eligibleAmount false ⟨.secured, eur 50000000, eur 40000000⟩ == eur 10000000
-- Overnight interbank liability: excluded; seven-day maturity: eligible.
#guard eligibleAmount false ⟨.institution false 1, eur 5000000, 0⟩ == 0
#guard eligibleAmount false ⟨.institution false 7, eur 5000000, 0⟩ == eur 5000000
-- Life claims covered by assets: eligible unless the Member State excludes them; then only the
-- part above the special register assets.
#guard eligibleAmount false ⟨.coveredInsuranceClaim, eur 100000000, eur 90000000⟩ ==
  eur 100000000
#guard eligibleAmount true ⟨.coveredInsuranceClaim, eur 100000000, eur 90000000⟩ == eur 10000000
#guard !shareholderActionAllowed false .dilute
-- Loss of EUR 250 million over Tier 1 (100), Tier 2 (50), Tier 3 (20), subordinated debt (40),
-- insurance claims (1 000), in EUR million.
#guard writeDown 250 [100, 50, 20, 40, 1000] == [100, 50, 20, 40, 40]
#guard writeDown 120 [100, 50, 20, 40, 1000] == [100, 20, 0, 0, 0]

/-! ## No creditor worse off (Arts. 55 to 57) -/

-- A policy holder would have received EUR 70 000 in insolvency but needed EUR 5 000 to replace
-- the policy; in resolution the restructured policy is worth EUR 60 000: EUR 5 000 is due.
def holder : Treatment := ⟨eur 70000, eur 5000, eur 60000⟩
#guard holder.worseOff
#guard compensation .policyHolder false holder == eur 5000
#guard compensation .policyHolder false { holder with actual := eur 66000 } == 0
-- The guarantee scheme is paid only where national law makes it relevant.
#guard compensation .guaranteeScheme false holder == 0
#guard compensation .guaranteeScheme true holder == eur 5000

end EuLaw.Finance.InsuranceRecoveryResolutionTests
