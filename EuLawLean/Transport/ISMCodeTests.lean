import EuLawLean.Transport.ISMCode

/-!
# Regulation (EC) No 336/2006: tests

Worked cases for `ISMCode.lean`.
-/

namespace EuLaw.Transport.ISMCodeTests

open EuLaw.Time EuLaw.Transport.ISMCode

#guard validityMonths == 60
#guard lastValidDay ⟨2026, 1, 1⟩ == ⟨2031, 1, 1⟩
#guard reportingCycleMonths == 24
#guard consolidatedReportMonths == 6
#guard repealDate == ⟨2006, 3, 24⟩
#guard applicationDate == ⟨2008, 3, 24⟩
#guard applicationDate == repealDate.addMonths 24
#guard stillValid false false
#guard !stillValid true false
#guard !stillValid false true

end EuLaw.Transport.ISMCodeTests
