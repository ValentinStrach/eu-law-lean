import EuLawLean.Customs.FisheryDutySuspension

/-!
# Tests for Regulation (EC) No 1140/2004: fishery duty suspension

Concrete cases: the covered codes, the origin benefit, the duty and the entry rule.
-/

namespace EuLaw.Customs.FisheryDutySuspension

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex: the codes.
#guard coveredCode "3" == true
#guard coveredCode "1604 11 00" == true
#guard coveredCode "9999" == false
#guard preparedCodes.length == 10

-- Arts. 1 and 2: the origin.
#guard benefits "Ceuta" == true
#guard benefits "Melilla" == true
#guard benefits "Canada" == false

-- Art. 1: the duty.
#guard applicableDuty 12 true == 0
#guard applicableDuty 12 false == 12

-- Art. 3: the entry.
#guard entryRule ⟨2026, 1, 1⟩ == ⟨2026, 1, 4⟩

end EuLaw.Customs.FisheryDutySuspension
