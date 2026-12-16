import EuLawLean.Fisheries.ToothfishCds

/-!
# Tests for Regulation (EC) No 1035/2001: Dissostichus catch documentation

Concrete cases: the TARIC scope, the document requirements and prohibitions, and the
entry date.
-/

namespace EuLaw.Fisheries.ToothfishCds

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the scope.
#guard taricCodes.length == 5
#guard covered "0302698800" == true
#guard covered "0301110000" == false

-- Arts. 10, 11 and 17: the documents and prohibitions.
#guard movementAllowed false == false
#guard movementAllowed true == true
#guard validated true == true
#guard movementAllowedChecked true false == false
#guard movementAllowedChecked true true == true

-- Art. 26: entry into force on 20 June 2001.
#guard entryDate == ⟨2001, 6, 20⟩

end EuLaw.Fisheries.ToothfishCds
