import EuLawLean.Institutions.ComitologyAlignment2008

/-! Tests for Regulation (EC) No 1137/2008 on the regulatory procedure with scrutiny. -/

namespace EuLaw.Institutions.ComitologyAlignment2008

open EuLaw.Time

-- Art. 1: the scrutiny procedure.
#guard withScrutiny true true == true
#guard withScrutiny false true == false
#guard scrutinyArticle == "5a"
#guard amendingDecision == "2006/512/EC"

-- The Annex.
#guard policyAreas.length == 2
#guard coffeeDirective == "1999/4/EC"

-- The family.
#guard alignmentActs.length == 3
#guard (alignmentActs.filter (·.scrutiny)).length == 1
#guard (alignmentActs.filter (fun a => a.year = 2003)).length == 2

-- Art. 2.
#guard redirect "old" "new" == true

end EuLaw.Institutions.ComitologyAlignment2008
