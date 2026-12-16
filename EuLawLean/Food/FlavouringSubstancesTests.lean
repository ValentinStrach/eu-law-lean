import EuLawLean.Food.FlavouringSubstances

/-!
# Tests: Regulation (EU) No 872/2012 on the Union list of flavouring substances

Concrete cases for the footnotes (Art. 1), the list (Arts. 2 and 3), the marketing of
substances under evaluation (Art. 4), updates (Art. 5), the continuing old rules (Arts. 6 and
7), infant foods (Art. 9) and entry into force (Art. 10).
-/

namespace EuLaw.Food.FlavouringSubstances

open EuLaw.Time

/-! ## Art. 1: evaluated and under evaluation -/

#guard isEvaluated .none_ == true
#guard isUnderEvaluation .f1 == true
#guard isUnderEvaluation .none_ == false

/-! ## Arts. 2 to 5: the list and updates -/

#guard mayMarket .removed == false
#guard mayMarket .underEvaluation == true
#guard statusOf .f4 == .underEvaluation
#guard updateAllowed false == false

/-! ## Arts. 6 to 8: continuing old rules -/

#guard oldRulesApply .f2 == true
#guard oldRulesApply .none_ == false

/-! ## Art. 9: infant foods -/

#guard nationalInfantRule true true false == false
#guard nationalInfantRule true true true == true

/-! ## Art. 10: entry into force -/

#guard inForce.toDays == (⟨2012, 10, 22⟩ : Date).toDays
#guard inForce.toDays < application.toDays

end EuLaw.Food.FlavouringSubstances
