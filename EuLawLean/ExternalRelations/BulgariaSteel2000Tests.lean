import EuLawLean.ExternalRelations.BulgariaSteel2000

/-!
# Regulation (EC) No 1335/2000: tests

Worked cases for `BulgariaSteel2000.lean`.
-/

namespace EuLaw.ExternalRelations.BulgariaSteel2000Tests

open EuLaw.Time EuLaw.ExternalRelations.BulgariaSteel2000

#guard periodStart.addMonths 12 == (⟨2001, 1, 1⟩ : Date)
#guard (⟨1999, 12, 31⟩ : Date).toDays + 1 == periodStart.toDays
#guard periodStart < entryOn publication && entryOn publication < periodEnd
#guard appliesFrom < entryOn publication
#guard (entryOn publication).toDays - appliesFrom.toDays == 178

end EuLaw.ExternalRelations.BulgariaSteel2000Tests
