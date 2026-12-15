import EuLawLean.Finance.ShortSellingDisclosure

/-! Tests for Implementing Regulation (EU) No 827/2012 on the disclosure of net short positions. -/

namespace EuLaw.Finance.ShortSellingDisclosure

open EuLaw.Time

-- Arts. 9 and 10: lead times.
#guard leadDays == 35
#guard meetsLead 35 35 == true
#guard meetsLead 34 35 == false
#guard meetsLead 40 35 == true
#guard periodYears == 2

-- Art. 4: transmission.
#guard transmissionOk true true true == true
#guard transmissionOk true true false == false
#guard systemBy "ESMA" == true

-- Arts. 2 and 3: website and format.
#guard centralWebsite "A" == centralWebsite "B"
#guard quartersPerYear == 4
#guard format == "Annex II"

-- Arts. 5 to 8.
#guard bindingForDuration true == true
#guard thirdPartyTypes.length == 3

-- Arts. 11 and 13: dates.
#guard effectiveDate 2026 == ⟨2026, 4, 1⟩
#guard entryDate ⟨2012, 9, 18⟩ == ⟨2012, 9, 19⟩
#guard applicationDate == ⟨2012, 11, 1⟩

end EuLaw.Finance.ShortSellingDisclosure
