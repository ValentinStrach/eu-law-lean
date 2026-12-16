import EuLawLean.Customs.NewsprintDuties

/-!
# Tests for Regulation (EC) No 1644/95: newsprint duties

Concrete cases: the two codes, the two schedules and the duration.
-/

namespace EuLaw.Customs.NewsprintDuties

-- Art. 1: the codes.
#guard cnCodes == ["4801 00 10", "4801 00 90"]

-- Annex: the first schedule.
#guard schedule1 == [45, 45, 40, 35, 25, 15, 5, 0]
#guard schedule1[7]? == some 0

-- Annex: the second schedule read.
#guard schedule2Prefix == [65, 55, 45]

-- Art. 3: the duration.
#guard ratesStillApply false == true
#guard ratesStillApply true == false

end EuLaw.Customs.NewsprintDuties
