import EuLawLean.Chemicals.ReachTestMethods

/-! Concrete cases for Regulation 440/2008. -/

open EuLaw.Chemicals.ReachTestMethods
open EuLaw.Time

-- Art. 1: the Annex is the source.
#guard methodSource true == true
#guard methodSource false == false

-- Art. 2: the three review aims.
#guard reviewAims true false false == true
#guard reviewAims false true false == true
#guard reviewAims false false true == true
#guard reviewAims false false false == false

-- Art. 3: references to Annex V.
#guard resolves true == "this Regulation"
#guard resolves false == "unchanged"

-- Art. 4: entry on 1 June 2008, the first day of application.
#guard inForceOn == ⟨2008, 6, 1⟩
#guard inForceOn == appliesFrom
#guard (entryOn ⟨2008, 5, 31⟩).toDays == (⟨2008, 6, 1⟩ : Date).toDays
