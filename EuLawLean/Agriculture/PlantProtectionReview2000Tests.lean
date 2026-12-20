import EuLawLean.Agriculture.PlantProtectionReview2000

/-! Concrete cases for Regulation 451/2000. -/

open EuLaw.Agriculture.PlantProtectionReview2000

-- Art. 1: the stages, their Annexes and outcomes.
#guard annexOf .second == "I"
#guard annexOf .third == "II"
#guard outcomeOf .third == .laterPriorityList

-- Recital: the twelve-year period.
#guard programmeYears * 12 == 144

-- Art. 1(4): the Directive procedures.
#guard directiveProcedureApplies false == false
