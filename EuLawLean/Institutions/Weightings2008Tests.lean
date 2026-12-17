import EuLawLean.Institutions.Weightings2008

/-!
# Regulation (EC, Euratom) No 672/2008: tests

Worked cases for `Weightings2008.lean`.
-/

namespace EuLaw.Institutions.Weightings2008Tests

open EuLaw.Time EuLaw.Institutions.Weightings2008

#guard remunerationNov07.length == 2
#guard remunerationJan08.length == 3
#guard transfers.length == 5
#guard allWeightings.length == 10
#guard allWeightings.all (fun w => decide (w.basisPoints < 10000))
#guard (allWeightings.map (·.basisPoints)).foldl min 100000 == 6140
#guard (allWeightings.map (·.basisPoints)).foldl max 0 == 8360
#guard firstOfNextMonth ⟨2008, 7, 17⟩ == (⟨2008, 8, 1⟩ : Date)
#guard firstOfNextMonth ⟨2008, 12, 5⟩ == (⟨2009, 1, 1⟩ : Date)
#guard publication < firstOfNextMonth publication
#guard nov07Date < jan08Date
#guard entryOn publication == (⟨2008, 7, 18⟩ : Date)
#guard nov07Date < entryOn publication

end EuLaw.Institutions.Weightings2008Tests
