import EuLawLean.Fisheries.PreservedTunaStandards

/-! Tests for Regulation (EEC) No 1536/92 on preserved tuna and bonito. -/

namespace EuLaw.Fisheries.PreservedTunaStandards

open EuLaw.Time

-- Arts. 2 and 3: products and presentations.
#guard listed .tuna true == true
#guard listed .bonito false == false
#guard flakesMaxBp == 1800
#guard flakesOk 1800 == true
#guard flakesOk 1801 == false

-- Arts. 4 and 6: covering media and ratios.
#guard minRatioPercent "olive oil" == 70
#guard minRatioPercent "other" == 65
#guard minRatioPercent "culinary" == 25
#guard oliveOnly true == true
#guard ratioOk 700 1000 70 == true
#guard ratioOk 690 1000 70 == false

-- Art. 5: labelling.
#guard notAssociated true false == true
#guard notAssociated true true == false
#guard naturalLabel false == false

-- Art. 9: transition.
#guard transitionalYears == 3
#guard stockSaleable true == true

end EuLaw.Fisheries.PreservedTunaStandards
