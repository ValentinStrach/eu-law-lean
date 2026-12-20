import EuLawLean.Customs.CommonTransit1988

/-! Concrete cases for Regulation 1811/88. -/

open EuLaw.Customs.CommonTransit1988
open EuLaw.Time

-- Art. 1: parties and Appendices.
#guard conventionParties.length == 7
#guard amendedAppendices.length == 3
#guard appliesInCommunity false == false

-- Arts. 1 and 2: dates.
#guard conventionDate.toDays < adoptedOn.toDays
#guard inForceOn == ⟨1988, 6, 29⟩
