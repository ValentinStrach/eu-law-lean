import EuLawLean.Agriculture.TraceElements

/-!
# Tests: Directive 89/530/EEC on trace elements in fertilisers

Concrete cases for the elements and marking (Art. 1), packaging (Art. 2), declaration
(Art. 3), national indications (Art. 5), water-soluble content (Art. 6), tolerances
(Art. 7) and inclusion after Annex adaptation (Art. 8).
-/

namespace EuLaw.Agriculture.TraceElements

/-! ## Art. 1: elements and marking -/

#guard declaredOrder.length == 7
#guard mayMark [.b] true false == true
#guard mayMark [.b] false true == false
#guard mayMark [.cu, .zn] false true == true
#guard mayMark [.cu, .zn] true false == false

/-! ## Arts. 2 and 3: packaging and declaration -/

#guard mayMarketPackaged false == false
#guard declarationRequired true 9 10 == false
#guard declarationRequired true 10 10 == true
#guard declarationRequired false 20 10 == false

/-! ## Arts. 5 to 7: indications, content, tolerances -/

#guard nationalDoseRateAllowed true == false
#guard waterSolubleDeclared 50 100 == true
#guard waterSolubleDeclared 49 100 == false
#guard waterSolubleDeclared 100 100 == true
#guard toleranceHundredths 300 == 40
#guard toleranceHundredths 200 == 40
#guard toleranceHundredths 100 == 20
#guard toleranceHundredths 200 == 40

/-! ## Art. 8: inclusion after Annex adaptation -/

#guard mayInclude false true == false
#guard mayInclude true false == false
#guard mayInclude true true == true

end EuLaw.Agriculture.TraceElements
