import EuLawLean.Tax.DAC.Forms

/-! Tests for Implementing Regulation (EU) 2015/2378 on DAC standard forms and formats. -/

namespace EuLaw.Tax.DAC.Forms

open EuLaw.Time

-- Art. 1: the four standard forms.
#guard exchangeKinds.length == 4
#guard formAnnex .requests == "I"
#guard formAnnex .feedback == "IV"

-- Art. 2: the five computerised formats.
#guard automaticExchanges.length == 5
#guard formatAnnex .of8_1 == "V"
#guard formatAnnex .of8_3a == "VI"
#guard formatAnnex .of8ac_2 == "XIV"
#guard formatAnnex .of8ae_5 == "XVII"
#guard formatAnnex .of8ad_6 == "XVIII"

-- Arts. 2a and 2e: the key elements.
#guard rulingKeyElements.length == 3
#guard dac6KeyElements.length == 3
#guard "h" ∈ rulingKeyElements
#guard "h" ∉ dac6KeyElements
#guard "b" ∈ rulingKeyElements ∧ "b" ∈ dac6KeyElements

-- Art. 2b: the CbC linguistic arrangement.
#guard cbcEnglishRequired false
#guard !(cbcEnglishRequired true)

-- Art. 2c: the assessment deadline.
#guard assessmentOnTime 2026 ⟨2026, 4, 30⟩
#guard !(assessmentOnTime 2026 ⟨2026, 5, 1⟩)
#guard assessedYear 2026 == 2025

-- Art. 2d: the statistics deadlines.
#guard statisticsDeadlineApril 2026 == ⟨2026, 4, 1⟩
#guard statisticsDeadlineNovember 2026 == ⟨2026, 11, 1⟩

-- Art. 3: the CCN arrangements.
#guard exchangeProper true false false
#guard !(exchangeProper false false false)
#guard exchangeProper false false true
#guard exchangeProper false true false

-- Art. 4: the repeal and the construing of references.
#guard repealDate == ⟨2016, 1, 1⟩
#guard construed "1156/2012" == "2015/2378"
#guard construed "2011/16" == "2011/16"
#guard construed "2015/2378" == "2015/2378"

-- Art. 5: entry into force and application.
#guard entryIntoForce == ⟨2015, 12, 21⟩
#guard applicationDate == ⟨2016, 1, 1⟩

end EuLaw.Tax.DAC.Forms
