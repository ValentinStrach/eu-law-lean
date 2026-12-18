import EuLawLean.Institutions.Weightings2004

/-! Concrete cases for Regulation 257/2005. -/

open EuLaw.Institutions.Weightings2004
open EuLaw.Time

-- Art. 1: weightings in basis points.
#guard weightingBp 877 == 8770
#guard available 0 == false
#guard available 877 == true

-- Art. 2: payments and recovery.
#guard adjustment true == "back-payment"
#guard adjustment false == "downward adjustment"
#guard adjustmentDate.toDays < recoveryStart.toDays
#guard recoveryStart.toDays < inForceOn.toDays

-- Art. 3: entry on publication day.
#guard inForceOn == ⟨2005, 2, 17⟩
#guard inForceOn == publishedOn
#guard spreadEnd == ⟨2006, 2, 17⟩
