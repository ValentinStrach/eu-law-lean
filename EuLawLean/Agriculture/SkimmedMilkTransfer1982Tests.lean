import EuLawLean.Agriculture.SkimmedMilkTransfer1982

/-!
# Regulation (EEC) No 2099/82: tests

Worked cases for `SkimmedMilkTransfer1982.lean`.
-/

namespace EuLaw.Agriculture.SkimmedMilkTransfer1982Tests

open EuLaw.Time EuLaw.Agriculture.SkimmedMilkTransfer1982

#guard quantityTonnes * 1000 == 10000000
#guard beforeDeadline ⟨1983, 3, 31⟩
#guard !beforeDeadline ⟨1983, 4, 1⟩
#guard permittedUses.length == 2
#guard !"feed for cattle" ∈ permittedUses
#guard netEntry 0 0 == 0
#guard entryOn publication < takeoverDeadline

end EuLaw.Agriculture.SkimmedMilkTransfer1982Tests
