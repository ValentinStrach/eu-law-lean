import EuLawLean.Agriculture.PigCarcasePricePortugal

/-! Concrete cases for Regulation 3657/90. -/

open EuLaw.Agriculture.PigCarcasePricePortugal
open EuLaw.Time

-- Art. 1: the basic price is the common price.
#guard basicPrice 150 == 150

-- Art. 2: the date of application.
#guard commonApplies ⟨1990, 12, 31⟩ == false
#guard commonApplies ⟨1991, 1, 1⟩ == true
#guard inForceOn.toDays - publishedOn.toDays == 5
