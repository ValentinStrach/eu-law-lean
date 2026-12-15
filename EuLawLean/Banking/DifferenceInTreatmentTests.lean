import EuLawLean.Banking.DifferenceInTreatment

/-! Tests for Delegated Regulation (EU) 2018/344 on the valuation of differences in treatment. -/

namespace EuLaw.Banking.DifferenceInTreatment

open EuLaw.Time

-- Art. 1: information dates.
#guard knownAt ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ == true
#guard knownAt ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ == false

-- Art. 3: the difference.
#guard difference 100 80 == 20
#guard difference 80 100 == 0
#guard noCreditorWorseOff 100 100 == true
#guard noCreditorWorseOff 100 99 == false

-- Art. 4: discounting.
#guard discounted 100 0 == 100
#guard discounted 100 5 == 95
#guard presentValue [50, 50] 0 == 100

-- Arts. 2 and 6: inventory and report.
#guard inventoryTypes.length == 4
#guard reportElements.length == 3

end EuLaw.Banking.DifferenceInTreatment
