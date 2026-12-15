import EuLawLean.Economy.ECBForeignReserveCall

/-! Tests for Regulation (EC) No 1010/2000 on further calls of foreign reserve assets. -/

namespace EuLaw.Economy.ECBForeignReserveCall

open EuLaw.Time

-- Art. 1: definitions.
#guard participating true == true
#guard participating false == false

-- Art. 2(1): the cap.
#guard additionalCapMillions == 50000
#guard allowed 50000 == true
#guard allowed 50001 == false
#guard callPossible true == true

-- Art. 2(2): the transfer formula.
#guard transferAmount 100 1 2 == 50
#guard transferAmount 100 2 2 == 100
#guard transferAmount 100 1 0 == 0

-- Art. 3: entry into force.
#guard entryDate ⟨2000, 5, 16⟩ == ⟨2000, 5, 17⟩

end EuLaw.Economy.ECBForeignReserveCall
