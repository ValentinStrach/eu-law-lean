import EuLawLean.Agriculture.GeographicalIndications1996

/-! Concrete cases for Regulation 1107/96. -/

open EuLaw.Agriculture.GeographicalIndications1996
open EuLaw.Time

-- Art. 1: the statuses and the two levels of protection.
#guard statusOf true false == .registered
#guard statusOf false true == .pending
#guard statusOf false false == .notForwarded
#guard unionProtected .pending == false
#guard nationallyProtected .pending == true

-- Art. 1: the marks.
#guard registrationAffectsMarks == false
#guard markValid true == true

-- Art. 2: entry into force.
#guard entryOn ⟨1996, 6, 21⟩ == ⟨1996, 6, 21⟩
