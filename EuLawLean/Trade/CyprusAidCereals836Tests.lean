import EuLawLean.Trade.CyprusAidCereals836

/-!
# Tests for the cereals and rice for Cyprus

Concrete cases for Council Regulation (EEC) No 836/76, checked with `#guard`.
-/

namespace EuLaw.Trade.CyprusAidCereals836

open EuLaw.Time

-- Art. 2: entry into force on 13 April 1976, the third day after the OJ of 10 April 1976.
#guard entryDate == ⟨1976, 4, 13⟩

-- Art. 1: two distinct products.
#guard products.length == 2

-- Art. 1: another procedure only under the derogation.
#guard procedureAllowed false .other == false
#guard procedureAllowed true .other == true

end EuLaw.Trade.CyprusAidCereals836
