import EuLawLean.Institutions.OmbudsmanReg

/-!
# Tests for Regulation (EU, Euratom) 2021/1163: the Ombudsman's duties

Concrete cases: the Art. 2 complaint rules, the Art. 4 opinion deadlines, the dismissal
and election heights, and the dates of Art. 19.
-/

namespace EuLaw.Institutions.OmbudsmanReg

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: complainants and admissibility.
#guard complainants.length == 3
#guard complaintInTime ⟨2021, 3, 10⟩ ⟨2023, 3, 10⟩ == true
#guard complaintInTime ⟨2021, 3, 10⟩ ⟨2023, 3, 11⟩ == false
#guard complaintAdmissible true true true == true
#guard complaintAdmissible false true true == false
#guard complaintAdmissible true false true == false
#guard complaintAdmissible true true false == false
#guard staffAdmissible true true == true
#guard staffAdmissible false true == false

-- Art. 4: the opinion deadlines.
#guard extensionOk 2 == true
#guard extensionOk 3 == false
#guard opinionInTime ⟨2024, 2, 29⟩ ⟨2024, 5, 29⟩ false == true
#guard opinionInTime ⟨2024, 2, 29⟩ ⟨2024, 5, 30⟩ false == false
#guard opinionInTime ⟨2024, 2, 29⟩ ⟨2024, 7, 29⟩ true == true
#guard opinionInTime ⟨2024, 2, 29⟩ ⟨2024, 7, 30⟩ true == false

-- Arts. 6 and 9: access and secrecy.
#guard accessRegulationsApply false == true
#guard accessRegulationsApply true == false
#guard secrecyHolds false == true
#guard secrecyHolds true == false

-- Arts. 11 to 13: candidates, election, dismissal.
#guard candidateConditions.length == 5
#guard electionInTime ⟨2023, 11, 1⟩ ⟨2024, 2, 1⟩ == true
#guard electionInTime ⟨2023, 11, 1⟩ ⟨2024, 2, 2⟩ == false
#guard dismissalRequestOk true == true
#guard dismissalRequestOk false == false
#guard staysInOffice false false == true
#guard staysInOffice true false == false
#guard staysInOffice false true == false

-- Art. 19: entry into force on the twentieth day after publication.
#guard entryDate == ⟨2021, 8, 5⟩

end EuLaw.Institutions.OmbudsmanReg
