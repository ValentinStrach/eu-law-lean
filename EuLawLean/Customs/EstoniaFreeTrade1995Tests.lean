import EuLawLean.Customs.EstoniaFreeTrade1995

/-! Concrete cases for Regulation 1275/95. -/

open EuLaw.Customs.EstoniaFreeTrade1995
open EuLaw.Time

-- Title and Art. 1: the parties and the charges.
#guard communities.length == 3
#guard subjectToCharges true false == true
#guard subjectToCharges false false == false
#guard mayTakeMeasures false == false

-- Art. 2: the dates.
#guard inForceOn == ⟨1995, 6, 8⟩
#guard appliesFrom.toDays < inForceOn.toDays
#guard 150 < inForceOn.toDays - appliesFrom.toDays
