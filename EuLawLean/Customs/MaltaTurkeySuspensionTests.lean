import EuLawLean.Customs.MaltaTurkeySuspension

/-! Concrete cases for Regulation 3010/95. -/

open EuLaw.Customs.MaltaTurkeySuspension
open EuLaw.Time

-- Art. 1: chapters and period.
#guard chapterCovered 24 false == true
#guard chapterCovered 25 false == false
#guard chapterCovered 27 true == true
#guard chapterCovered 27 false == false
#guard periodEnd.toDays - periodStart.toDays + 1 == 365

-- Art. 2: origin agreements.
#guard originAgreement .malta == "EEC-Malta Association Agreement"
#guard originAgreement .turkey == "EEC-Turkey Association Agreement"

-- Arts. 3 and 5: reintroduction and forbidden measures.
#guard mayReintroduce true false == true
#guard mayReintroduce false false == false
#guard mayAdopt .transfer == false
#guard mayAdopt .technicalAdaptation == true

-- Arts. 6 and 8: deferral and dates.
#guard deferMonths false == 3
#guard inForceOn == ⟨1995, 12, 31⟩
#guard publishedOn.toDays > appliesFrom.toDays
