import EuLawLean.ExternalRelations.TurkeyAgriculturalImports2015

namespace EuLaw.ExternalRelations.TurkeyAgriculturalImports2015Tests

open EuLaw.ExternalRelations.TurkeyAgriculturalImports2015
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2015/753. -/

/-! ### Art. 2: the price conditions -/

#guard priceConditions.length == 2
#guard priceObserved 100 100 == true
#guard priceObserved 99 100 == false
#guard priceObserved 150 100 == true
#guard preferentialTariffApplies true == true
#guard preferentialTariffApplies false == false

/-! ### Art. 3: the committee -/

#guard quarterRequests 25 100 == true
#guard quarterRequests 24 100 == false
#guard writtenProcedureEnds true false == true
#guard writtenProcedureEnds false true == true
#guard writtenProcedureEnds false false == false

/-! ### Art. 4 and Art. 5 -/

#guard repealedActs == ["779/98", "255/2014 Art. 2"]
#guard correlationTable.length == 3
#guard publicationDate == ⟨2015, 5, 19⟩
#guard entryDate.toDays == (⟨2015, 6, 8⟩ : Date).toDays

end EuLaw.ExternalRelations.TurkeyAgriculturalImports2015Tests
