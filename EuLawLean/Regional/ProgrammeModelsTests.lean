import EuLawLean.Regional.ProgrammeModels

/-! Tests for Implementing Regulation (EU) No 288/2014 on programme models. -/

namespace EuLaw.Regional.ProgrammeModels

open EuLaw.Time

-- Art. 1: the two models.
#guard models.length == 2
#guard annexOf .operational == 1
#guard annexOf .cooperation == 2

-- Annex I: field characteristics.
#guard fieldTypes.length == 6
#guard validType "D" == true
#guard validType "X" == false
#guard inputModes.length == 3
#guard fits ⟨"S", some 5⟩ "abcde" == true
#guard fits ⟨"S", some 5⟩ "abcdef" == false
#guard fits ⟨"S", none⟩ "anything" == true
#guard fits numericField "2026" == true
#guard fits numericField "12345" == false

end EuLaw.Regional.ProgrammeModels
