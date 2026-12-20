import EuLawLean.Agriculture.HopsAid1995

/-! Concrete cases for Regulation 1601/96. -/

open EuLaw.Agriculture.HopsAid1995
open EuLaw.Time

-- Art. 1: eligibility and the harvest date.
#guard eligible true false == true
#guard eligible false true == true
#guard eligible false false == false
#guard harvestYearEnd.toDays < adoptedOn.toDays

-- Art. 2: entry into force.
#guard inForceOn == ⟨1996, 8, 19⟩
