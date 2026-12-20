import EuLawLean.Consumer.FruitJuices

/-! Concrete cases for Directive 2001/112/EC. -/

open EuLaw.Consumer.FruitJuices
open EuLaw.Time

-- Art. 3: the fruit names in descending order.
#guard ordered 3 5 == [5, 3]
#guard (ordered 7 2).head? == some 7
#guard mayReplaceNames 3 == true
#guard mayReplaceNames 2 == false

-- Art. 3(6): the concentrate wording.
#guard concentrateWording .pure == none
#guard concentrateWording .fromConcentrate == some "from concentrate(s)"

-- Art. 3(5), (7) and Art. 6: restoration, nectar, manufacturing.
#guard ingredientListRequired true == false
#guard fruitContentDeclared true == true
#guard mayManufacture true false == false

-- Art. 7a: the delegation dates.
#guard delegationEnd == ⟨2018, 10, 28⟩
#guard reportDue.toDays < delegationEnd.toDays
