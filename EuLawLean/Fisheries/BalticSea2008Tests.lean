import EuLawLean.Fisheries.BalticSea2008

/-! Concrete cases for Regulation 1404/2007. -/

open EuLaw.Fisheries.BalticSea2008
open EuLaw.Time

-- Art. 3: the divisions and the day absent from port.
#guard balticDivisions.length == 3
#guard daysAbsent 24 == 1
#guard daysAbsent 25 == 2

-- Art. 6: the landing conditions.
#guard mayRetain true true false false == true
#guard mayRetain false false false true == false
#guard mayLandUnsorted true == false

-- Art. 10: the application year.
#guard appliesFrom.toDays < yearEnd.toDays
