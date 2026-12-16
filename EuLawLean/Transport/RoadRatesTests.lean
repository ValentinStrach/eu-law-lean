import EuLawLean.Transport.RoadRates

/-!
# Tests for Regulation (EEC) No 4058/89: road haulage rates

Concrete cases: the free-agreement date, the reporting duty and the assistance rule.
-/

namespace EuLaw.Transport.RoadRates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the free-agreement regime from 1 January 1990.
#guard freeRates ⟨1989, 12, 31⟩ == false
#guard freeRates ⟨1990, 1, 1⟩ == true
#guard freeRates ⟨2026, 1, 1⟩ == true

-- Art. 3: the reporting duty.
#guard reportRequired true == true
#guard reportRequired false == false
#guard rateReporters.length == 4

-- Art. 4: the assistance.
#guard mutualAssistance true true == true
#guard mutualAssistance true false == false

end EuLaw.Transport.RoadRates
