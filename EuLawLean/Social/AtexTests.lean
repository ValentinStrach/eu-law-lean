import EuLawLean.Social.Atex

/-!
# Tests for Directive 1999/92/EC: explosive atmospheres

Concrete cases: the six zones, the protection hierarchy, the document elements, the
transposition deadline and the entry date.
-/

namespace EuLaw.Social.Atex

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex I: the zones.
#guard zoneOf .gasVapourMist .continuousOrFrequent == "0"
#guard zoneOf .gasVapourMist .occasional == "1"
#guard zoneOf .gasVapourMist .unlikely == "2"
#guard zoneOf .dust .continuousOrFrequent == "20"
#guard zoneOf .dust .occasional == "21"
#guard zoneOf .dust .unlikely == "22"

-- Arts. 3 to 8: the steps, factors and document.
#guard protectionSteps.head? == some .preventFormation
#guard assessmentFactors.length == 3
#guard coordinationRequired true == true
#guard documentElements.length == 6
#guard documentComplete [true, true, true, true, true, true] == true
#guard documentComplete [true, true, true, true, true, false] == false

-- Arts. 13 and 14: the transposition deadline and the entry date.
#guard transposedBy ⟨2003, 6, 30⟩ == true
#guard transposedBy ⟨2003, 7, 1⟩ == false
#guard entryDate == ⟨2000, 1, 28⟩

end EuLaw.Social.Atex
