import EuLawLean.Food.MicrobiologicalCriteria

/-!
# Tests: Regulation (EC) No 2073/2005 on microbiological criteria

Concrete cases for the control levels (Art. 1), the criteria (Art. 2), shelf-life studies
(Art. 3), sampling frequency (Art. 4), methods (Art. 5), labelling (Art. 6), unsatisfactory
results (Art. 7), the transitional derogation (Art. 8), trends (Art. 9) and entry into force
(Art. 12).
-/

namespace EuLaw.Food.MicrobiologicalCriteria

open EuLaw.Time

/-! ## Arts. 1 to 3: control, criteria, shelf-life -/

#guard controlEffective true false == false
#guard appliesToMarket true == false
#guard shelfLifeStudyRequired true true == true
#guard shelfLifeStudyRequired true false == false

/-! ## Arts. 4 and 5: sampling and methods -/

#guard samplingFrequencyOk 10 10 == true
#guard samplingFrequencyOk 9 10 == false
#guard methodAcceptable true false == false
#guard certificationValid 5 == true
#guard certificationValid 6 == false

/-! ## Arts. 6 to 8: labelling, unsatisfactory results, derogation -/

#guard cookingLabelRequired true (⟨2009, 12, 31⟩ : Date) == true
#guard cookingLabelRequired true (⟨2010, 1, 1⟩ : Date) == false
#guard cookingLabelRequired false (⟨2010, 1, 1⟩ : Date) == true
#guard furtherProcessingAllowed true == false
#guard otherUseAllowed true false == false
#guard sampleAcceptable 1 == true
#guard sampleAcceptable 2 == false

/-! ## Arts. 9 to 12: trends and entry into force -/

#guard actionNeeded false == false
#guard reviewNeeded true == true
#guard inForceAfterRepeal true == false
#guard inForce.toDays == (⟨2006, 1, 11⟩ : Date).toDays
#guard appliesFrom.toDays < inForce.toDays

end EuLaw.Food.MicrobiologicalCriteria
