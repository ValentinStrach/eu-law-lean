import EuLawLean.Statistics.EuropeanAccounts95

/-! Concrete cases for Regulation 2223/96. -/

open EuLaw.Statistics.EuropeanAccounts95
open EuLaw.Time

-- Arts. 1 and 2: components and amendment conditions.
#guard components.length == 2
#guard amendmentAdmissible false false false == true
#guard amendmentAdmissible true false false == false
#guard amendmentAdmissible false true false == false
#guard amendmentAdmissible false false true == false

-- Art. 3: the report before the expiry.
#guard reportDeadline.toDays < extraPeriodsExpiry.toDays

-- Arts. 4 to 6: committee.
#guard deferMonths false == 3
#guard cooperatingCommittees.length == 2

-- Arts. 7 and 8: application and transitional rules.
#guard usesSecondEdition ⟨1999, 3, 31⟩ == true
#guard usesSecondEdition ⟨1999, 4, 1⟩ == false
#guard edpUsesSecondEdition ⟨1999, 9, 1⟩ == true
#guard edpUsesSecondEdition ⟨1999, 9, 2⟩ == false
#guard ownResourcesSystem true == "ESA second edition"

-- Art. 9: entry into force.
#guard inForceOn == ⟨1996, 12, 20⟩
#guard inForceOn.toDays < firstTransmission.toDays
