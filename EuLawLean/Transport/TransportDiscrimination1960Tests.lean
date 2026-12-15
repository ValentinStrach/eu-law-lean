import EuLawLean.Transport.TransportDiscrimination1960

/-! Tests for Regulation No 11 of 1960 on discrimination in transport rates. -/

namespace EuLaw.Transport.TransportDiscrimination1960

-- Arts. 1 to 3: scope.
#guard modes.length == 3
#guard covered .road true == true
#guard covered .road false == false
#guard fromOrToMemberState false true == true
#guard eachCarrier ["A", "B"] == 2

-- Art. 4: discrimination.
#guard nonDiscriminatory 100 100 == true
#guard nonDiscriminatory 100 110 == false
#guard rateDifference 100 110 == 10
#guard rateDifference 110 100 == 10
#guard rateDifference 100 100 == 0

-- Art. 6: transport document.
#guard documentFields.length == 5
#guard documentComplete 5 5 == true
#guard documentComplete 5 4 == false

-- Arts. 19, 20, 22 and 25.
#guard isCriminal "penalty" == false
#guard decisionPossible true == true
#guard responsibleFor "act" == true
#guard unlimitedJurisdiction 100 == true

-- Art. 26: implementation.
#guard implementationMeasures "x" == true

end EuLaw.Transport.TransportDiscrimination1960
