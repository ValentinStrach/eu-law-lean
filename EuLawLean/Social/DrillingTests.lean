import EuLawLean.Social.Drilling

/-!
# Tests for Directive 92/91/EEC: drilling industries

Concrete cases: the escape and alarm conjunctions, the five-year deadline for existing
workplaces and the transposition deadline.
-/

namespace EuLaw.Social.Drilling

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 5 and 6: the conjunctions.
#guard escapeProvided true true == true
#guard escapeProvided false true == false
#guard alarmEnabled true true true == true
#guard alarmEnabled true false true == false

-- Art. 10: the existing-workplace deadline.
#guard worksDeadline true ⟨1994, 11, 3⟩ == ⟨1999, 11, 3⟩
#guard worksDeadline false ⟨1994, 11, 3⟩ == ⟨1994, 11, 3⟩

-- Art. 12: transposition by 3 November 1994.
#guard transposedBy ⟨1994, 11, 3⟩ == true
#guard transposedBy ⟨1994, 11, 4⟩ == false

end EuLaw.Social.Drilling
