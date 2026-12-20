import EuLawLean.Customs.HighQualityBeefQuota

/-! Concrete cases for Regulation 1149/2002. -/

open EuLaw.Customs.HighQualityBeefQuota
open EuLaw.Time

-- Art. 1: quota, positions and duty.
#guard quotaT == 1000
#guard cnPositions.length == 2
#guard dutyBp == 2000
#guard covered true true == true

-- Art. 1(3): the quota year.
#guard quotaYearStart.toDays < quotaYearEnd.toDays
#guard quotaYearStart.addMonths 12 == ⟨2003, 7, 1⟩

-- Arts. 2 and 3: certificate and entry into force.
#guard mayUse false == false
#guard publishedOn.toDays < quotaYearStart.toDays
