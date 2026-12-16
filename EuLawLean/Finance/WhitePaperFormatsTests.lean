import EuLawLean.Finance.WhitePaperFormats

/-!
# Tests for Regulation (EU) 2024/2984: crypto-asset white paper formats

Concrete cases: the presentation qualities, the format components, the taxonomy tables and
the dates.
-/

namespace EuLaw.Finance.WhitePaperFormats

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the templates and presentation.
#guard paperKinds.length == 3
#guard presentationOk [true, true, true, true] == true
#guard presentationOk [true, true, false, true] == false
#guard omissionOk false == true

-- Art. 2: the format and tables.
#guard singleFileOk 1 == true
#guard singleFileOk 2 == false
#guard identifiedAs true == "ISO 17442 legal entity identifier"
#guard tableFor .assetReferencedToken == "3"

-- Arts. 3 and 4: the modality and the dates.
#guard esmaPublishing == .may
#guard entryDate == ⟨2024, 12, 23⟩
#guard appliesFrom == ⟨2025, 12, 23⟩

end EuLaw.Finance.WhitePaperFormats
