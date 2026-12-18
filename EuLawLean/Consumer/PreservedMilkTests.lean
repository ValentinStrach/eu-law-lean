import EuLawLean.Consumer.PreservedMilk

/-! Concrete cases for Directive 2001/114/EC. -/

open EuLaw.Consumer.PreservedMilk
open EuLaw.Time

-- Annex I: the fat classes at their boundaries.
#guard condensedClass 150 == .highFat
#guard condensedClass 149 == .standard
#guard condensedClass 74 == .partlySkimmed
#guard condensedClass 9 == .skimmed
#guard driedClass 420 == .highFat
#guard driedClass 419 == .standard
#guard driedClass 16 == .partlySkimmed
#guard driedClass 15 == .skimmed

-- Annex I: the composition limits.
#guard admixtureWithin 25 100 == true
#guard admixtureWithin 26 100 == false
#guard lactoseWithin 3 == true
#guard lactoseWithin 4 == false

-- Art. 3 and Arts. 8, 9: labelling and dates.
#guard outerOnly 20 == false
#guard transpositionBy.addMonths 12 == prohibitionFrom
#guard publishedOn.toDays < transpositionBy.toDays
