import EuLawLean.Institutions.ComitologyAlignment2009

/-! Tests for Regulation (EC) No 219/2009 on the comitology alignment. -/

namespace EuLaw.Institutions.ComitologyAlignment2009

open EuLaw.Time

#guard continuingOperations == .management
#guard supplementingMeasure == .scrutiny
#guard requiresScrutiny true true == true
#guard requiresScrutiny false true == false
#guard scrutinyArticle == "5a"
#guard limitedByArticle == "Art. 15(2) second indent"
#guard firstArea == "Humanitarian aid"
#guard firstInstrument == "1257/96"
#guard redirect "1257/96" == true

end EuLaw.Institutions.ComitologyAlignment2009
