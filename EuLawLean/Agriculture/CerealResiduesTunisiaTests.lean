import EuLawLean.Agriculture.CerealResiduesTunisia

/-! Concrete cases for Regulation 1513/76. -/

open EuLaw.Agriculture.CerealResiduesTunisia
open EuLaw.Time

-- Art. 1: the 60 % reduction of the three-month average.
#guard reductionAmount 1000 == 600
#guard reductionAmount 0 == 0
#guard average3 5 5 5 == 5
#guard reducedLevy 1000 600 == 400
#guard reducedLevy 1000 0 == 1000

-- Art. 2: the proof condition.
#guard mayApplyReduction false == false
#guard mayApplyReduction true == true

-- Art. 4: the fixed component.
#guard fixedComponentDue == 0

-- Art. 5: entry into force and publication.
#guard inForce false == false
#guard inForce true == true
#guard publishedOn == ⟨1976, 6, 28⟩
#guard adoptedOn.toDays < publishedOn.toDays
