import EuLawLean.Social.SeafarersHours

/-!
# Tests for Directive 1999/95/EC: seafarers' hours of work at EU ports

Concrete cases: the enforced clause range, the EU-only requirements, the detention
conditions and the dates.
-/

namespace EuLaw.Social.SeafarersHours

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 2: clauses and coverage.
#guard inEnforcedRange 1 == true
#guard inEnforcedRange 12 == true
#guard inEnforcedRange 13 == false
#guard enforceable true false == true
#guard enforceable false false == false
#guard covered false == true
#guard covered true == false

-- Art. 5: the detention conditions.
#guard mayLeave true false == true
#guard mayLeave false true == true
#guard mayLeave false false == false

-- Art. 11: non-Member-State ships.
#guard appliesToNonEU true true == true
#guard appliesToNonEU true false == false
#guard appliesToNonEU false true == false

-- Arts. 10 and 12: the dates.
#guard transposedBy ⟨2002, 6, 30⟩ == true
#guard transposedBy ⟨2002, 7, 1⟩ == false
#guard entryDate == ⟨2000, 1, 20⟩

end EuLaw.Social.SeafarersHours
