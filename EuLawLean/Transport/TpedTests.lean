import EuLawLean.Transport.Tped

/-!
# Tests for Directive 2010/35/EU: transportable pressure equipment

Concrete cases: the Pi marking conjunction, the repeal date, the scope exclusions and the
entry date.
-/

namespace EuLaw.Transport.Tped

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2(16): the Pi marking.
#guard piValid true true == true
#guard piValid false true == false
#guard piValid true false == false

-- Arts. 1 and 39: the exclusions and the repeal.
#guard excludedOldNotReassessed true false == true
#guard excludedOldNotReassessed true true == false
#guard excludedInterState true == true
#guard repealed.length == 5

-- Arts. 42 and 43: the dates.
#guard transposedBy ⟨2011, 6, 30⟩ == true
#guard transposedBy ⟨2011, 7, 1⟩ == false
#guard entryDate == ⟨2010, 7, 20⟩

end EuLaw.Transport.Tped
