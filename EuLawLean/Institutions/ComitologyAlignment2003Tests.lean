import EuLawLean.Institutions.ComitologyAlignment2003

/-! Tests for Regulation (EC) No 1882/2003 on the comitology alignment. -/

namespace EuLaw.Institutions.ComitologyAlignment2003

open EuLaw.Time

-- Arts. 1 to 3: procedures and Annexes.
#guard annexOf .advisory == 1
#guard annexOf .management == 2
#guard annexOf .regulatory == 3
#guard procedures.length == 3
#guard adapted true == true
#guard adapted false == false

-- Art. 4: references and names.
#guard renamed "old committee" "new committee" == true
#guard renamed "committee" "committee" == false
#guard committeeName "old committee" == "the new name"

end EuLaw.Institutions.ComitologyAlignment2003
