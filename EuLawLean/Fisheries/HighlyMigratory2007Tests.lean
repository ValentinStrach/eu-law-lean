import EuLawLean.Fisheries.HighlyMigratory2007

/-!
# Regulation (EC) No 520/2007: tests

Worked cases for `HighlyMigratory2007.lean`.
-/

namespace EuLaw.Fisheries.HighlyMigratory2007Tests

open EuLaw.Time EuLaw.Fisheries.HighlyMigratory2007

#guard highlyMigratorySpecies.length == 18
#guard "Cetaceans (whales and porpoises)" ∈ highlyMigratorySpecies
#guard inScope true true
#guard !inScope true false
#guard !mayEncircle true true false
#guard mayEncircle true true true
#guard mayEncircle true false false
#guard comitologyProvisions.length == 2
#guard publication == (⟨2007, 5, 12⟩ : Date)
#guard entryOn publication == (⟨2007, 6, 1⟩ : Date)

end EuLaw.Fisheries.HighlyMigratory2007Tests
