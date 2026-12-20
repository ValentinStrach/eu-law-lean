import EuLawLean.Agriculture.BroilerWelfare

/-! Concrete cases for Directive 2007/43/EC. -/

open EuLaw.Agriculture.BroilerWelfare
open EuLaw.Time

-- Art. 1: the 500-chicken threshold.
#guard covered 500 == true
#guard covered 499 == false

-- Art. 3: the density limits.
#guard withinLimit 33 baseMaxKgM2 == true
#guard withinLimit 34 baseMaxKgM2 == false
#guard withinLimit 39 derogationMaxKgM2 == true
#guard derogationMaxKgM2 + extraKgM2 == 42

-- Art. 2: mortality.
#guard mortalityAbove 100 1000 100 == false
#guard mortalityAbove 101 1000 100 == true

-- Art. 4: training experience.
#guard mayRecognise ⟨2010, 1, 1⟩ == true
#guard mayRecognise ⟨2010, 7, 1⟩ == false
