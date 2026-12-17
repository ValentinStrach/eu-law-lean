import EuLawLean.Statistics.LFSModules2008

/-!
# Regulation (EC) No 365/2008: tests

Worked cases for `LFSModules2008.lean`.
-/

namespace EuLaw.Statistics.LFSModules2008Tests

open EuLaw.Time EuLaw.Statistics.LFSModules2008

#guard modules.length == 3
#guard modules.map (·.referenceYear) == [2010, 2011, 2012]
#guard (⟨2011, 3, 31⟩ : Date) < ⟨2012, 3, 31⟩
#guard (⟨2009, 12, 1⟩ : Date) < ⟨2010, 12, 1⟩
#guard regionsConcerned ⟨"x", ⟨2008, 12, 1⟩, 2010, ⟨2011, 3, 31⟩⟩ == "All"
#guard entryOn publication == (⟨2008, 5, 1⟩ : Date)
#guard entryOn publication < (⟨2008, 12, 1⟩ : Date)

end EuLaw.Statistics.LFSModules2008Tests
