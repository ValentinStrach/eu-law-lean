import EuLawLean.Institutions.DenmarkOptOutAlignment

/-! Tests for Regulation (EC) No 1103/2008, aligning comitology provisions without Denmark. -/

namespace EuLaw.Institutions.DenmarkOptOutAlignment

open EuLaw.Time

-- Art. 1: the exclusion.
#guard excludedState == "Denmark"
#guard concerned "Denmark" == false
#guard concerned "France" == true
#guard concernedCount 27 == 26
#guard isMember "Denmark" == true

-- Arts. 2 and 3: the adaptation.
#guard requiresScrutiny true true == true
#guard redirect "44/2001" == true

-- The Annex.
#guard firstInstrument == "44/2001"
#guard mayUpdateForms "Annex I" == true

end EuLaw.Institutions.DenmarkOptOutAlignment
