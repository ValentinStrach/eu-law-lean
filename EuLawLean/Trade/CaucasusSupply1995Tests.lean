import EuLawLean.Trade.CaucasusSupply1995

/-!
# Tests for the supply to the Caucasus and Central Asia

Concrete cases for Council Regulation (EC) No 1975/95, checked with `#guard`.
-/

namespace EuLaw.Trade.CaucasusSupply1995

open EuLaw.Time

-- Art. 6: entry into force on 13 August 1995, the day after the OJ of 12 August 1995.
#guard entryDate == ⟨1995, 8, 13⟩

-- Art. 1: five recipient countries.
#guard countries.length == 5

-- Art. 1: intervention first, the market only without stock.
#guard sourceAllowed true .marketMobilisation == false
#guard sourceAllowed false .marketMobilisation == true

-- Art. 3: the 80 million ECU limit at its boundary.
#guard withinBudget 80000000 == true
#guard withinBudget 80000001 == false

-- Art. 2(6): the price needs no disturbance and a counterpart fund.
#guard priceAcceptable false true == true
#guard priceAcceptable true true == false

-- Art. 2(5): no transport cost for the Community when the recipients take the products over.
#guard transportBorneByCommunity true == false

end EuLaw.Trade.CaucasusSupply1995
