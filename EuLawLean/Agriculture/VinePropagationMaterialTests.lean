import EuLawLean.Agriculture.VinePropagationMaterial

/-! Concrete cases for Directive 68/193/EEC. -/

open EuLaw.Agriculture.VinePropagationMaterial
open EuLaw.Time

-- Art. 2: the production chain.
#guard canProduce .initial .basic == true
#guard canProduce .basic .certified == true
#guard canProduce .certified .basic == false
#guard notMarketing.length == 2

-- Art. 3: marketing conditions.
#guard mayMarket .certified true == true
#guard mayMarket .standard true == false
#guard mayMarket .standard false == true
#guard parentPlantDate.toDays < transitionalEnd.toDays
#guard authorisationPurposes.length == 3

-- Arts. 4 and 5a: national requirements and acceptance.
#guard mayImposeStricter false == false
#guard acceptable true true true == true
#guard acceptable true true false == false
