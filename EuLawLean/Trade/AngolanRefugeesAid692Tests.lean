import EuLawLean.Trade.AngolanRefugeesAid692

/-!
# Tests for the cereals for Angolan refugees

Concrete cases for Council Regulation (EEC) No 692/76, checked with `#guard`.
-/

namespace EuLaw.Trade.AngolanRefugeesAid692

open EuLaw.Time

-- Art. 2: entry into force on 2 April 1976, the third day after the OJ of 30 March 1976.
#guard entryDate == ⟨1976, 4, 2⟩

-- Art. 1: another procedure only under the derogation, tendering always.
#guard procedureAllowed false .other == false
#guard procedureAllowed true .other == true
#guard procedureAllowed false .tendering == true

end EuLaw.Trade.AngolanRefugeesAid692
