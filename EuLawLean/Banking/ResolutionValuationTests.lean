import EuLawLean.Banking.ResolutionValuation

/-! Tests for Delegated Regulation (EU) 2018/345 on the valuation of assets and liabilities. -/

namespace EuLaw.Banking.ResolutionValuation

open EuLaw.Time

-- Arts. 2, 7 and 9: principles and discounting.
#guard assumptionOk true true == true
#guard assumptionOk false true == false
#guard affected true == true
#guard discounted 100 0 == 100
#guard discounted 100 5 == 95

-- Art. 3: valuation dates.
#guard valuationDates.length == 2

-- Art. 5: group arrangements.
#guard groupImpact true == true

-- Art. 6: the report.
#guard reportElements.length == 3

-- Arts. 11 to 13: basis and buffer.
#guard basisChosen "bridge institution" == true
#guard estimate "x" == true
#guard withBuffer 200 100 == 300
#guard withBuffer 200 0 == 200

end EuLaw.Banking.ResolutionValuation
