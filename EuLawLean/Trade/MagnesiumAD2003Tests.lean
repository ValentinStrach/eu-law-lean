import EuLawLean.Trade.MagnesiumAD2003

namespace EuLaw.Trade.MagnesiumAD2003Tests

open EuLaw.Trade.MagnesiumAD2003
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 579/2003. -/

/-! ### Art. 1: termination -/

#guard coveredCnCodes == ["8104 11 00", "ex 8104 19 00"]
#guard terminates true false == true
#guard terminates true true == false
#guard terminates false false == false
#guard withdrawalDate.toDays < investigationNoticeDate.toDays

/-! ### The user industry replies -/

#guard userIndustryReplies == 7
#guard opposed 7 7 == 0
#guard opposed 7 6 == 1

/-! ### Retroactivity -/

#guard retroactiveRepeal true == false
#guard retroactiveRepeal false == false

/-! ### Art. 2: entry into force -/

#guard publicationDate == ⟨2003, 4, 1⟩
#guard entryDate == publicationDate

end EuLaw.Trade.MagnesiumAD2003Tests
