import EuLawLean.Transport.BulkCarrierLoading2001

namespace EuLaw.Transport.BulkCarrierLoading2001Tests

open EuLaw.Transport.BulkCarrierLoading2001
open EuLaw.Time

/-! Concrete cases for Directive 2001/96/EC. -/

/-! ### Art. 6: the temporary authorisation -/

#guard withinTemporary 0 == true
#guard withinTemporary 12 == true
#guard withinTemporary 13 == false

/-! ### Art. 10: resuming after damage -/

#guard mayResume false false == true
#guard mayResume true false == false
#guard mayResume true true == true

/-! ### Art. 17 and Art. 18: the dates -/

-- 16 January 2002 (a Wednesday) plus 20 days is Tuesday 5 February 2002.
#guard entryDay == (⟨2002, 2, 5⟩ : Date).toDays
#guard transpositionDeadline == ⟨2003, 8, 5⟩
#guard applicationDate == ⟨2004, 3, 1⟩

end EuLaw.Transport.BulkCarrierLoading2001Tests
