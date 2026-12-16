import EuLawLean.Company.Esrs

/-!
# Tests for Regulation (EU) 2023/2772: the ESRS standards

Concrete cases: the twelve standards and their groups, the double-materiality rule and
the dates of Art. 2.
-/

namespace EuLaw.Company.Esrs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex I: the standards.
#guard standards.length == 12
#guard environmental.length == 5
#guard social.length == 4
#guard governance == ["ESRS G1"]
#guard (standards.map (·.1)).contains "ESRS E4" == true
#guard (standards.map (·.1)).contains "ESRS E6" == false

-- ESRS 1: double materiality.
#guard reportable true false == true
#guard reportable false true == true
#guard reportable false false == false

-- Art. 2: entry into force and application.
#guard entryDate == ⟨2023, 12, 25⟩
#guard appliesFrom == ⟨2024, 1, 1⟩

end EuLaw.Company.Esrs
