import EuLawLean.Institutions.PoliticalPartiesRegister

/-! Concrete cases for Regulation 2015/2401. -/

open EuLaw.Institutions.PoliticalPartiesRegister
open EuLaw.Time EuLaw.Institutions.AccessToDocuments

-- Art. 1: the Register's content.
#guard commonDocuments.length == 5
#guard partyDocuments.length == 5
#guard foundationDocuments.length == 3
#guard registerInformation.length == 13
#guard sevenPersons 6 == false
#guard sevenPersons 7 == true

-- Art. 2: rectification.
#guard mayRequireRectification true false == true
#guard mayRequireRectification false false == false

-- Art. 3: extract deadline.
#guard extractDeadline [] 0 ≥ 10
#guard certification true == true

-- Art. 4: entry into force.
#guard inForceOn == ⟨2015, 12, 29⟩
#guard publishedOn.toDays < inForceOn.toDays
