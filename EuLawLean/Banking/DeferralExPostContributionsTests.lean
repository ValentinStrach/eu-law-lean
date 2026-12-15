import EuLawLean.Banking.DeferralExPostContributions

/-! Tests for Delegated Regulation (EU) 2016/778 on the deferral of ex post contributions. -/

namespace EuLaw.Banking.DeferralExPostContributions

open EuLaw.Time

-- Arts. 2 and 3: deferral.
#guard maxDeferralMonths == 6
#guard deferralAllowed 6 == true
#guard deferralAllowed 7 == false
#guard requested true == true
#guard likelyBreach false true false == true
#guard likelyBreach false false false == false

-- Art. 4: solvency.
#guard ownFundsAfter 100 30 == 70
#guard ownFundsAfter 30 100 == 0
#guard requirementMet 100 30 50 == true
#guard requirementMet 100 30 80 == false

-- Art. 5: liquidity.
#guard adjustedOutflows 100 50 == 150
#guard liquidityMet 200 100 50 == true
#guard liquidityMet 140 100 50 == false

-- Arts. 6 and 7: critical functions and core business lines.
#guard isCritical true true == true
#guard isCritical false true == false
#guard isCore true == true
#guard isCore false == false

end EuLaw.Banking.DeferralExPostContributions
