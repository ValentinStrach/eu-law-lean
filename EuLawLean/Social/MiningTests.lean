import EuLawLean.Social.Mining

/-!
# Tests for Directive 92/104/EEC: mineral-extracting industries

Concrete cases: the escape and alarm conjunctions, the nine-year deadline for existing
workplaces, the dredging exemption and the transposition deadline.
-/

namespace EuLaw.Social.Mining

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 5, 6 and 12: the conjunctions and the dredging exemption.
#guard escapeProvided true true == true
#guard escapeProvided true false == false
#guard alarmEnabled true true true == true
#guard alarmEnabled false true true == false
#guard dredgingExempt true true == true
#guard dredgingExempt true false == false
#guard dredgingExempt false false == true

-- Art. 10: the existing-workplace deadline.
#guard worksDeadline true ⟨1994, 12, 3⟩ == ⟨2003, 12, 3⟩
#guard worksDeadline false ⟨1994, 12, 3⟩ == ⟨1994, 12, 3⟩

-- Art. 13: transposition by 3 December 1994.
#guard transposedBy ⟨1994, 12, 3⟩ == true
#guard transposedBy ⟨1994, 12, 4⟩ == false

end EuLaw.Social.Mining
