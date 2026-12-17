import EuLawLean.Banking.OwnFundsRequirements2014

/-!
# Delegated Regulation (EU) No 241/2014: tests

Worked cases for `OwnFundsRequirements2014.lean`.
-/

namespace EuLaw.Banking.OwnFundsRequirements2014Tests

open EuLaw.Banking.OwnFundsRequirements2014

#guard withinCap 125 100 dividendMultipleCapPct
#guard !withinCap 126 100 dividendMultipleCapPct
#guard isLowPayout 29
#guard !isLowPayout 30
#guard withinCap 10 100 permissionCapPct
#guard !withinCap 11 100 permissionCapPct
#guard isMaterial 100
#guard !isMaterial 99
#guard permissionCapPct < lowPayoutThresholdPct
#guard lowPayoutThresholdPct < materialChangeThresholdPct
#guard materialChangeThresholdPct < dividendMultipleCapPct

end EuLaw.Banking.OwnFundsRequirements2014Tests
