import EuLawLean.Tax.BorisSystem

/-!
# Tests for Regulation (EU) 2021/369: BORIS technical specifications

Concrete cases: the annex section list, the shared information kinds and the entry date.
-/

namespace EuLaw.Tax.BorisSystem

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex: sections and terms.
#guard annexSections.length == 14
#guard annexSections.head? == some "subject matter"
#guard annexSections.getLast? == some "transcription and transliteration rules"
#guard definedTerms.length == 5

-- Annex: the shared information.
#guard sharedKinds true == ["minimum mandatory", "additional"]
#guard sharedKinds false == ["minimum mandatory"]

-- Art. 2: entry into force on the twentieth day after publication of 2 March 2021.
#guard entryDate == ⟨2021, 3, 22⟩

end EuLaw.Tax.BorisSystem
