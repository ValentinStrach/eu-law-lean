import EuLawLean.IP.SemiconductorTopographies

/-! Concrete cases for Directive 87/54/EEC. -/

open EuLaw.IP.SemiconductorTopographies
open EuLaw.Time

-- Art. 1: the product conditions.
#guard isSemiconductorProduct true true true true == true
#guard isSemiconductorProduct false true true true == false
#guard exploitationMethods.length == 5

-- Art. 2: protectability.
#guard protectable true true false == true
#guard protectable true false false == false
#guard protectable false true true == false

-- Art. 3: entitlement.
#guard employerHolds true false == true
#guard employerHolds true true == false
#guard entitled false true == true
#guard firstExploitationEntitled true true true == true
#guard abeyanceMonths false == 1
#guard abeyanceMonths true == 2
#guard furtherAbeyanceMonths true == 4

-- Art. 4: registration.
#guard registeredInTime ⟨2000, 1, 1⟩ ⟨2002, 1, 1⟩ == true
#guard registeredInTime ⟨2000, 1, 1⟩ ⟨2002, 1, 2⟩ == false
#guard mayDiscloseDeposit true false == false
#guard feeWithinCosts 100 100 == true
#guard feeWithinCosts 101 100 == false

-- Art. 5: exceptions.
#guard privateReproductionPermitted true true == true
#guard outsideRights false false true == true
#guard exhausted false true == true
#guard mayExploit false == true
#guard remunerationDue true == true

-- Art. 6: no automatic licence.
#guard licenceAdmissible false == false

-- Art. 7: duration.
#guard durationEnd ⟨1987, 5, 4⟩ == ⟨1997, 12, 31⟩
#guard nonExploitationCutoff ⟨1985, 6, 1⟩ == ⟨2000, 6, 1⟩

-- Arts. 10 and 11.
#guard copyrightRestricts 2 == true
#guard copyrightRestricts 3 == false
#guard transpositionDeadline == ⟨1987, 11, 7⟩
