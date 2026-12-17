import EuLawLean.Trade.VesselInjuriousPricing

/-!
# Regulation (EU) 2016/1035: tests

Worked cases for `VesselInjuriousPricing.lean`.
-/

namespace EuLaw.Trade.VesselInjuriousPricingTests

open EuLaw.Time EuLaw.Trade.VesselInjuriousPricing

#guard complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
#guard !complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩
#guard complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard investigationEnd ⟨2026, 1, 1⟩ == ⟨2027, 1, 1⟩
#guard constructedValueEnd ⟨2026, 1, 1⟩ ⟨2025, 6, 1⟩ == ⟨2027, 1, 1⟩
#guard constructedValueEnd ⟨2026, 1, 1⟩ ⟨2026, 9, 1⟩ == ⟨2027, 9, 1⟩
#guard latest ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ == ⟨2026, 2, 1⟩
#guard latest ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ == ⟨2026, 3, 1⟩
#guard countermeasureEntryDays == 30
#guard contractCoverageMonths == 48
#guard vesselCoverageMonths == 48
#guard publication == ⟨2016, 6, 30⟩
#guard entryOn publication == ⟨2016, 7, 20⟩

end EuLaw.Trade.VesselInjuriousPricingTests
