import EuLawLean.Fisheries.Allocation1999

/-!
# Tests for Regulation (EC) No 1570/1999: allocation amendments

Concrete cases: the Annex operations, the area rename and the exceptions.
-/

namespace EuLaw.Fisheries.Allocation1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(1): the table operations.
#guard replaced.length == 3
#guard deleted.length == 1
#guard inserted.length == 2
#guard replaced.length - deleted.length + inserted.length == 4

-- Art. 1(2): the rename.
#guard oldArea == "VIIIabd"
#guard newArea == "VIIIabde"
#guard newArea.length - oldArea.length == 1

-- Art. 2: the exceptions.
#guard exceptedLandings.length == 4
#guard art5Applies true == false
#guard art5Applies false == true

end EuLaw.Fisheries.Allocation1999
