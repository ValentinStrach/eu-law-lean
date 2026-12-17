import EuLawLean.Agriculture.RuralDevelopmentTransition

/-!
# Regulation (EU) No 1310/2013: tests

Worked cases for `RuralDevelopmentTransition.lean`: the 2014 commitment, the 2014 window, the
Croatian year, the caps, the advance date and the entry into force.
-/

namespace EuLaw.Agriculture.RuralDevelopmentTransitionTests

open EuLaw.Time EuLaw.Agriculture.RuralDevelopmentTransition

/-! ## Art. 1: new commitments -/

#guard commitmentAllowed ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩
#guard !commitmentAllowed ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩
#guard !commitmentAllowed ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩

/-! ## Art. 2: continued application -/

#guard continues ⟨2014, 12, 31⟩
#guard continues ⟨2014, 6, 1⟩
#guard !continues ⟨2015, 1, 1⟩

/-! ## Art. 3: eligibility -/

#guard eafrdEligible false true ⟨2014, 1, 1⟩
#guard eafrdEligible false true ⟨2015, 12, 31⟩
#guard !eafrdEligible false true ⟨2016, 1, 1⟩
#guard !eafrdEligible false true ⟨2013, 12, 31⟩
#guard !eafrdEligible false false ⟨2015, 12, 31⟩
#guard eafrdEligible false false ⟨2016, 1, 1⟩
#guard eafrdEligible true true ⟨2016, 12, 31⟩
#guard !eafrdEligible true true ⟨2017, 1, 1⟩

/-! ## Arts. 5 and 6: caps and the advance date -/

#guard contributionCapPct true == 95
#guard contributionCapPct false == 85
#guard advanceCapPct true == 80
#guard advanceCapPct false == 50
#guard advanceAllowed ⟨2014, 10, 16⟩
#guard !advanceAllowed ⟨2014, 10, 15⟩

/-! ## Art. 11: entry into force and application -/

#guard publication == ⟨2013, 12, 20⟩
#guard entryOn publication == ⟨2013, 12, 20⟩
#guard entryOn ⟨2026, 5, 1⟩ == ⟨2026, 5, 1⟩
#guard entryOn publication < applicationStart

end EuLaw.Agriculture.RuralDevelopmentTransitionTests
