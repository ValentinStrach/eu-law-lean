import EuLawLean.Customs.CannedTunaQuota2003

/-! Concrete cases for Regulation 975/2003. -/

open EuLaw.Customs.CannedTunaQuota2003
open EuLaw.Time

-- Arts. 1 to 3: rate, volumes and shares.
#guard tariffRateBp == 1200
#guard cnCodes.length == 3
#guard secondYearT - firstYearT == 750
#guard shareBp .thailand + shareBp .philippines + shareBp .indonesia + shareBp .other == 10000
#guard shareBp .thailand == 5200
#guard orderNumbers.eraseDups.length == 4

-- Art. 4: certificates.
#guard certificateRequired .thailand == true
#guard certificateRequired .other == false

-- Art. 6: revision and extension.
#guard revisionDeadline.addMonths 3 == ⟨2005, 6, 30⟩

-- Arts. 8 and 9: entry into force.
#guard inForceOn == ⟨2003, 6, 27⟩
#guard quotaStart.toDays - inForceOn.toDays == 4
