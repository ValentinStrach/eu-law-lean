import EuLawLean.Trade.IcelandOriginRules

/-!
# Tests for Regulation (EEC) No 2840/89: EEC-Iceland origin rules

Concrete cases: the retroactive application, the covered dates and the committee tasks.
-/

namespace EuLaw.Trade.IcelandOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 3: the dates.
#guard entryDate == ⟨1989, 9, 30⟩
#guard appliesFrom == ⟨1988, 1, 1⟩

-- Art. 1: the covered dates.
#guard covered ⟨1988, 1, 1⟩ == true
#guard covered ⟨1987, 12, 31⟩ == false
#guard covered ⟨1989, 9, 30⟩ == true

-- Art. 2: the committee tasks.
#guard committeeTasks.length == 2
#guard committeeTasks.eraseDups.length == 2

end EuLaw.Trade.IcelandOriginRules
