import EuLawLean.Fisheries.ExportRefunds

/-! Tests for Regulation (EEC) No 110/76 on export refunds on fishery products. -/

namespace EuLaw.Fisheries.ExportRefunds

open EuLaw.Time

-- Arts. 2 and 3: criteria.
#guard fixingFactors.length == 3
#guard mostFavourable [1, 2] == true
#guard worldPriceSources.length == 2

-- Arts. 4 and 5: fixing.
#guard refundFor 100 0 == 100
#guard refundFor 100 10 == 110
#guard fixingMonths == 3
#guard intervalOk 3 == true
#guard intervalOk 4 == false

-- Arts. 6 and 7: origin and destination.
#guard refundAllowed true == false
#guard refundAllowed false == true
#guard refundPaid true true == true
#guard refundPaid true false == false
#guard destinationOk true false false == false
#guard destinationOk true false true == true

-- Arts. 8 and 9: repeal and entry into force.
#guard repealedRegulation == "165/71"
#guard entryDate == ⟨1976, 2, 1⟩

end EuLaw.Fisheries.ExportRefunds
