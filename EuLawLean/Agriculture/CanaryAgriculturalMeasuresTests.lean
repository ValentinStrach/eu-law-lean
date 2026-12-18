import EuLawLean.Agriculture.CanaryAgriculturalMeasures

/-! Concrete cases for Regulation 2915/86. -/

open EuLaw.Agriculture.CanaryIslandsAgriculturalMeasures
open EuLaw.Time

-- Art. 1: the five measures and the fishery exclusion.
#guard appliedMeasures.length == 5
#guard appliedMeasures.eraseDups.length == 5
#guard fruitArticles.length == 3
#guard processingApplies true == false
#guard processingApplies false == true

-- Art. 2: entry into force and retroactivity.
#guard inForceOn == ⟨1986, 9, 27⟩
#guard appliesFrom.toDays < publishedOn.toDays
