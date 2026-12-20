import EuLawLean.Agriculture.LithuaniaAgreementProcedures1995

namespace EuLaw.Agriculture.LithuaniaAgreementProcedures1995Tests

open EuLaw.Agriculture.LithuaniaAgreementProcedures1995
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1277/95. -/

/-! ### Art. 1: products and cooperation -/

#guard coveredByProcedure true true == true
#guard coveredByProcedure true false == false
#guard coveredByProcedure false true == false
#guard coveredByProcedure false false == false
#guard mayTakeCooperationMeasure true == true
#guard mayTakeCooperationMeasure false == false

/-! ### Art. 2: dates -/

#guard publicationDate == ⟨1995, 6, 7⟩
#guard entryDate == ⟨1995, 6, 8⟩
#guard applicationDate == ⟨1995, 1, 1⟩
#guard adoptionDate == ⟨1995, 5, 29⟩
#guard applicationDate.toDays < publicationDate.toDays
#guard applicationDate.toDays < entryDate.toDays
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.LithuaniaAgreementProcedures1995Tests
