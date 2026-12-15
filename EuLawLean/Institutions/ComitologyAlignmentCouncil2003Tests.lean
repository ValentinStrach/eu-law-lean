import EuLawLean.Institutions.ComitologyAlignmentCouncil2003

/-! Tests for Regulation (EC) No 806/2003, the Council comitology alignment. -/

namespace EuLaw.Institutions.ComitologyAlignmentCouncil2003

open EuLaw.Time

-- Arts. 1 to 3: procedures.
#guard annexOf .advisory == 1
#guard annexOf .management == 2
#guard annexOf .regulatory == 3
#guard procedures.length == 3

-- The two alignment Regulations.
#guard alignmentActs.length == 2
#guard alignmentActs.map (·.author) == ["Council", "Council and Parliament"]
#guard (alignmentActs.map (·.date)).head? == some (⟨2003, 4, 14⟩ : Date)
#guard alignsSameProcedures ⟨"32003R0806", "Council", ⟨2003, 4, 14⟩⟩ == true

-- Art. 4: references.
#guard committeeName "old committee" == "the new name"

end EuLaw.Institutions.ComitologyAlignmentCouncil2003
