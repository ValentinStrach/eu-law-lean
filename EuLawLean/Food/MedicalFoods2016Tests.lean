import EuLawLean.Food.MedicalFoods2016

/-!
# Tests for the food for special medical purposes

Concrete cases for Commission Delegated Regulation (EU) 2016/128, checked with `#guard`.
-/

namespace EuLaw.Food.MedicalFoods2016

open EuLaw.Time

-- Art. 11: entry into force on 22 February 2016, twenty days after the OJ of 2 February 2016.
#guard entryDate == ⟨2016, 2, 22⟩

-- Art. 11: application from 22 February 2019 and 22 February 2020.
#guard applicationDate == ⟨2019, 2, 22⟩
#guard infantApplicationDate == ⟨2020, 2, 22⟩

-- Art. 2(1): the incomplete food is not a sole source.
#guard soleSourceSuitable .incomplete == false
#guard soleSourceSuitable .completeStandard == true

-- Art. 3: default maximum 10 micrograms per kg, control level 3.
#guard maxResidue none == 10
#guard controlLevelMicrograms == 3

-- Art. 5(2): nine particulars, four with the important notice.
#guard particulars.length == 9
#guard importantNotice.length == 4

-- Art. 7: a claim breaks compliance.
#guard claimsCompliant true == false

-- Art. 8: no infant picture, no point-of-sale advertising, no samples to pregnant women.
#guard pictureAllowed .infant == false
#guard advertisingAllowed .pointOfSale == false
#guard samplesAllowed .pregnantWoman == false

-- Art. 9: the national exemption removes the notification.
#guard notificationRequired true true == false
#guard notificationRequired true false == true

end EuLaw.Food.MedicalFoods2016
