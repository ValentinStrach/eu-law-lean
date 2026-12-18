import EuLawLean.ExternalRelations.MaltaTradeArrangements1980

namespace EuLaw.ExternalRelations.MaltaTradeArrangements1980Tests

open EuLaw.ExternalRelations.MaltaTradeArrangements1980
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 3508/80. -/

/-! ### Art. 1: the extension -/

#guard extendedInstruments.length == 3
#guard arrangementsContinue false == true
#guard arrangementsContinue true == false

/-! ### Art. 2: entry into force and application -/

#guard expiryDate == ⟨1980, 12, 31⟩
#guard applicationDate == ⟨1981, 1, 1⟩
#guard entryDate == ⟨1981, 1, 1⟩

end EuLaw.ExternalRelations.MaltaTradeArrangements1980Tests
