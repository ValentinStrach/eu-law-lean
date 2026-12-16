import EuLawLean.Fisheries.DeepSeaTacs

/-!
# Tests for Regulation (EC) No 2270/2004: deep-sea opportunities

Concrete cases: the effort cap, the transit speed, the (a) polygon and the landing table.
-/

namespace EuLaw.Fisheries.DeepSeaTacs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 8: the effort cap.
#guard effortCap 1000 == 900
#guard withinCap 1000 900 == true
#guard withinCap 1000 901 == false

-- Art. 7: the transit speed.
#guard transitOk 8 == true
#guard transitOk 7 == false

-- Art. 7: the (a) polygon.
#guard areaAPositions.length == 6
#guard areaAPositions.dropLast.eraseDups.length == 5

-- Art. 6: the landing table.
#guard canLand true false == false
#guard canLand true true == true
#guard canLand false false == true

end EuLaw.Fisheries.DeepSeaTacs
