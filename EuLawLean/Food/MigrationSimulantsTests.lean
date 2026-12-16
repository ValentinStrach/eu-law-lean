import EuLawLean.Food.MigrationSimulants

/-!
# Tests: Directive 85/572/EEC on migration testing simulants

Concrete cases for the Annex conditions (Art. 1), substance-specific procedures (Art. 2),
adaptations (Art. 3), transposition (Art. 4) and addressees (Art. 5).
-/

namespace EuLaw.Food.MigrationSimulants

/-! ## Art. 1: simulant and concentration -/

#guard usesAnnex true == true
#guard conditionComplete ⟨true, false⟩ == false
#guard conditionComplete ⟨false, true⟩ == false
#guard conditionComplete ⟨true, true⟩ == true

/-! ## Arts. 2 to 5: procedures, adaptations, transposition, addressees -/

#guard specificProcedureAllowed true true == true
#guard specificProcedureAllowed true false == false
#guard adaptationAllowed false == false
#guard transpositionTied false == false
#guard addressed false == false
#guard addressed true == true

end EuLaw.Food.MigrationSimulants
