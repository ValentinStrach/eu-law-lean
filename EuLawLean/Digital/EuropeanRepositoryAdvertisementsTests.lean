import EuLawLean.Digital.EuropeanRepositoryAdvertisements

/-! Tests for Implementing Regulation (EU) 2026/818 on the European repository for political
    advertisements. -/

namespace EuLaw.Digital.EuropeanRepositoryAdvertisements

open EuLaw.Time

#guard technicalItems.length == 4
#guard interoperable true true true == true
#guard interoperable true true false == false
#guard standardMetadata "Core Vocabularies" == true
#guard standardMetadata "ad hoc" == false
#guard authenticated true true == true
#guard authenticated false true == false
#guard apiRequest true true == true
#guard apiRequest false true == false
#guard fieldsComplete 3 3 == true
#guard fieldsComplete 3 2 == false
#guard entryDate ⟨2026, 4, 10⟩ == ⟨2026, 4, 30⟩

end EuLaw.Digital.EuropeanRepositoryAdvertisements
