import EuLawLean.Programmes.Step

/-!
# Tests: Regulation (EU) 2024/795 on the STEP

Concrete cases for the sectors and criticality (Art. 2), the envelope (Art. 3), the Seal
(Art. 4) and the evaluation dates (Arts. 8 and 20).
-/

namespace EuLaw.Programmes.Step

open EuLaw.Time

#guard sectors.length == 4
#guard isCritical true false == true
#guard isCritical false false == false
#guard envelope == 1500000000
#guard sealAwarded true false == false
#guard mayCombine true == false
#guard reportItems.length == 4
#guard amendedActs.length == 11
#guard interimEvaluation.toDays < finalEvaluation.toDays
#guard inForce.toDays == (⟨2024, 3, 1⟩ : Date).toDays

end EuLaw.Programmes.Step
