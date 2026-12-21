import EuLawLean.Trade.BicyclePartsExtension71

/-!
# Tests for the bicycle parts extension

Concrete cases for Council Regulation (EC) No 71/97, checked with `#guard`.
-/

namespace EuLaw.Trade.BicyclePartsExtension71

open EuLaw.Time

-- Art. 5: entry into force on 19 January 1997, the day after the OJ of 18 January 1997.
#guard entryDate == ⟨1997, 1, 19⟩

-- Art. 1: nine essential parts.
#guard essentialParts.length == 9

-- Art. 2(2): consigned from China it is deemed Chinese unless a certificate shows otherwise.
#guard deemedChinese true false == true
#guard deemedChinese true true == false

-- Art. 3: a circumventing assembly gets no exemption.
#guard exemptionPossible true == false

-- Art. 4: four headings whose registration is discontinued.
#guard discontinuedHeadings.length == 4

end EuLaw.Trade.BicyclePartsExtension71
