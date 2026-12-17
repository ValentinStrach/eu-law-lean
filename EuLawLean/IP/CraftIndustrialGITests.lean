import EuLawLean.IP.CraftIndustrialGI

/-!
# Regulation (EU) 2025/1956: tests

Worked cases for `CraftIndustrialGI.lean`.
-/

namespace EuLaw.IP.CraftIndustrialGITests

open EuLaw.Time EuLaw.IP.CraftIndustrialGI

/-! ## Art. 21 -/

#guard effectiveKind .standard true == .union
#guard effectiveKind .standard false == .standard
#guard effectiveKind .union true == .union
#guard effectiveKind .union false == .union

/-! ## Art. 25 -/

#guard requiredOppositionItems.length == 3
#guard requiredOppositionItems.contains .authorisationToNotify
-- Opposition period ending Tuesday 1 September 2026: one month later is Thursday
-- 1 October 2026.
#guard commissionInformationDeadline [] ⟨2026, 9, 1⟩ == (⟨2026, 10, 1⟩ : Date).toDays

/-! ## Art. 29 -/

#guard registerReferenceItems.length == 5
#guard registerReferenceItems.contains .countryOfOrigin

/-! ## Art. 41 -/

#guard publicationChannel false == .itSystem
#guard publicationChannel true == .other

/-! ## Art. 42 -/

#guard publication == ⟨2025, 11, 28⟩
#guard entryDeadline [] publication == (⟨2025, 12, 2⟩ : Date).toDays

end EuLaw.IP.CraftIndustrialGITests
