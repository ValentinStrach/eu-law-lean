import EuLawLean.Food.InfantFormula2016

/-!
# Tests for the infant formula and follow-on formula

Concrete cases for Commission Delegated Regulation (EU) 2016/127, checked with `#guard`.
-/

namespace EuLaw.Food.InfantFormula2016

open EuLaw.Time

-- Art. 14: entry into force on 22 February 2016, twenty days after the OJ of 2 February 2016.
#guard entryDate == ⟨2016, 2, 22⟩

-- Art. 14: application from 22 February 2020 and 22 February 2022 for hydrolysates.
#guard applicationDate == ⟨2020, 2, 22⟩
#guard hydrolysateApplicationDate == ⟨2022, 2, 22⟩

-- Art. 1(2): the sole-source representation is reserved to infant formula.
#guard mayRepresentAsSoleSource .infant == true
#guard mayRepresentAsSoleSource .followOn == false

-- Art. 4: default maximum 10 micrograms per kg, control level 3.
#guard maxResidue none == 10
#guard controlLevelMicrograms == 3

-- Art. 9(2): the lactose-free threshold at 2,5 mg/100 kJ.
#guard lactoseFreeAllowed 25 == true
#guard lactoseFreeAllowed 26 == false

-- Art. 9(3): the DHA statement ends on 22 February 2025.
#guard dhaStatementAllowed ⟨2025, 2, 21⟩ == true
#guard dhaStatementAllowed ⟨2025, 2, 22⟩ == false

-- Art. 10: no point-of-sale advertising.
#guard advertisingAllowed .pointOfSale == false

-- Art. 12: the national exemption removes the notification.
#guard notificationRequired true true == false

end EuLaw.Food.InfantFormula2016
