import EuLawLean.Customs.RussianWoodQuotas

/-! Concrete cases for Regulation 1217/2012. -/

open EuLaw.Customs.RussianWoodQuotas
open EuLaw.Time

-- Arts. 1 and 2: the committee's scope.
#guard mayExamine true false == true
#guard mayExamine false true == true
#guard mayExamine false false == false
#guard implementingEffect == .preserved

-- Art. 3: entry into force.
#guard inForceOn == ⟨2012, 12, 20⟩
