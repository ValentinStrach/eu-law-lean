import EuLawLean.Banking.ExAnteContributions

/-! Tests for Delegated Regulation (EU) 2015/63 on ex-ante resolution contributions. -/

namespace EuLaw.Banking.ExAnteContributions

open EuLaw.Time

-- Arts. 6 and 7: pillars and weights.
#guard pillars.length == 4
#guard pillarWeight .riskExposure == 5000
#guard pillarWeight .additional == 2000
#guard additionalWeight "trading" == 4500
#guard additionalWeight "previousSupport" == 1000

-- Art. 9: the multiplier.
#guard validMultiplier 8 == true
#guard validMultiplier 15 == true
#guard validMultiplier 7 == false
#guard validMultiplier 16 == false
#guard annualContribution 1000 10 == 1000

-- Art. 10: lump sums.
#guard smallInstitution 999999999 == true
#guard smallInstitution 1000000000 == false
#guard lumpSum 500000000 10000000 == 1000
#guard lumpSum 500000000 80000000 == 2000
#guard lumpSum 2000000000 10000000 == 0
#guard secondBandLumpSum == 2 * firstBandLumpSum

-- Arts. 16 and 21.
#guard reportLimit 2026 == ⟨2026, 1, 31⟩

end EuLaw.Banking.ExAnteContributions
