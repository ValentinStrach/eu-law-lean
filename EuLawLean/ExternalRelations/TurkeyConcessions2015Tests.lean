import EuLawLean.ExternalRelations.TurkeyConcessions2015

namespace EuLaw.ExternalRelations.TurkeyConcessions2015Tests

open EuLaw.ExternalRelations.TurkeyConcessions2015
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2015/756. -/

/-! ### Art. 1: quotas and the watermelon window -/

#guard watermelonQuotaTonnes == 14000
#guard tomatoQuotaTonnes == 30000
#guard inWatermelonWindow 6 16 == true
#guard inWatermelonWindow 6 15 == false
#guard inWatermelonWindow 3 31 == true
#guard inWatermelonWindow 4 1 == false
#guard inWatermelonWindow 1 1 == true
#guard inWatermelonWindow 12 31 == true
#guard quotaAvailable true == false
#guard quotaAvailable false == true

/-! ### Art. 2 and Art. 3 -/

#guard mayTerminateSuspension true == true
#guard mayTerminateSuspension false == false
#guard quarterRequests 25 100 == true
#guard quarterRequests 24 100 == false
#guard writtenProcedureEnds true false == true
#guard writtenProcedureEnds false true == true
#guard writtenProcedureEnds false false == false

/-! ### Art. 4 and Art. 5 -/

#guard repealedWithAmendment.length == 2
#guard publicationDate == ⟨2015, 5, 19⟩
#guard entryDate.toDays == (⟨2015, 6, 8⟩ : Date).toDays

end EuLaw.ExternalRelations.TurkeyConcessions2015Tests
