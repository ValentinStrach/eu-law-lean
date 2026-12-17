import EuLawLean.Social.SharpInjuries

/-!
# Directive 2010/32/EU: tests

Worked cases for `SharpInjuries.lean`.
-/

namespace EuLaw.Social.SharpInjuriesTests

open EuLaw.Time EuLaw.Social.SharpInjuries

#guard eliminationMeasures.length == 4
#guard EliminationMeasure.recappingBan ∈ eliminationMeasures
#guard ReductionMeasure.personalProtectiveEquipment ∈ reductionMeasures
#guard !penaltyAdequate false true true
#guard !penaltyAdequate true false true
#guard !penaltyAdequate true true false
#guard penaltyAdequate true true true
#guard publication == ⟨2010, 6, 1⟩
#guard entryOn publication == ⟨2010, 6, 21⟩
#guard entryOn publication < transpositionDeadline

end EuLaw.Social.SharpInjuriesTests
