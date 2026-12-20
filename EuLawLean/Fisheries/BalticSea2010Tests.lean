import EuLawLean.Fisheries.BalticSea2010

/-! Concrete cases for Regulation 1226/2009. -/

open EuLaw.Fisheries.BalticSea2010
open EuLaw.Time

-- Art. 3: subdivisions and days absent.
#guard inBaltic 22 == true
#guard inBaltic 33 == false
#guard daysAbsent 25 == 2

-- Art. 2: scientific investigations.
#guard scientificExempt true == false
#guard informedBodies.length == 4

-- Art. 6: retention.
#guard mayRetain false false true true == true
#guard mayRetain false false false true == false

-- Arts. 7 and 8: highgrading and effort.
#guard mustLand true == true
#guard effortApplies true == false
