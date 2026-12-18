import EuLawLean.Agriculture.MeatDomesticMarket1988

namespace EuLaw.Agriculture.MeatDomesticMarket1988Tests

open EuLaw.Agriculture.MeatDomesticMarket1988

/-! Concrete cases for Council Directive 88/409/EEC. -/

/-! ### Art. 1: personal-needs slaughter -/

#guard PersonalSlaughter.exempt ⟨true, true⟩ == true
#guard PersonalSlaughter.exempt ⟨true, false⟩ == false
#guard PersonalSlaughter.exempt ⟨false, true⟩ == false
#guard PersonalSlaughter.exempt ⟨false, false⟩ == false

/-! ### Art. 2 and Art. 6: dates -/

#guard approvedEstablishmentDate == ⟨1996, 1, 1⟩
#guard transpositionDeadline == ⟨1991, 1, 1⟩
#guard adoptionDate == ⟨1988, 6, 15⟩
#guard transpositionDeadline.toDays < approvedEstablishmentDate.toDays

/-! ### Art. 3: charged controls -/

#guard chargedControls == [6, 8, 9]
#guard chargedControls.contains 6 == true
#guard chargedControls.contains 9 == true
#guard chargedControls.contains 7 == false

/-! ### Art. 4: fee categories -/

#guard feeScopes.length == 2
#guard feeScopes.contains .domesticApproved == true
#guard feeScopes.contains .poultry16a == true

/-! ### Art. 5: Council deadline -/

#guard councilDecisionDeadline == ⟨1989, 10, 1⟩
#guard councilDecisionDeadline.toDays < transpositionDeadline.toDays

/-! ### Art. 6: the Greek extension -/

#guard greeceTranspositionDeadline == ⟨1993, 1, 1⟩
#guard greeceTranspositionDeadline == transpositionDeadline.addMonths 24
#guard (greeceTranspositionDeadline.toDays - transpositionDeadline.toDays) == 731

end EuLaw.Agriculture.MeatDomesticMarket1988Tests
