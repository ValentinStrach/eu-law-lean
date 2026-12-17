import EuLawLean.Fisheries.MauritaniaProtocol2008

/-!
# Regulation (EC) No 704/2008: tests

Worked cases for `MauritaniaProtocol2008.lean`.
-/

namespace EuLaw.Fisheries.MauritaniaProtocol2008Tests

open EuLaw.Time EuLaw.Fisheries.MauritaniaProtocol2008

#guard periodStart.addMonths 48 == (⟨2012, 8, 1⟩ : Date)
#guard entryOn publication == (⟨2008, 8, 7⟩ : Date)
#guard periodStart < entryOn publication
#guard (entryOn publication).toDays - periodStart.toDays == 6

end EuLaw.Fisheries.MauritaniaProtocol2008Tests
