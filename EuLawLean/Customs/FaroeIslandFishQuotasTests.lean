import EuLawLean.Customs.FaroeIslandFishQuotas

/-! Concrete cases for Regulation 669/97. -/

open EuLaw.Customs.FaroeIslandFishQuotas
open EuLaw.Time

-- Art. 1: the annual period.
#guard (periodEnd 1997).toDays - (periodStart 1997).toDays + 1 == 365
#guard originating true == true

-- Art. 3: drawings.
#guard mayDraw true true == true
#guard mayDraw false true == false
#guard draw 100 40 == 40
#guard draw 100 150 == 100

-- Art. 5: forbidden measures.
#guard mayAdopt "transfer" == false
#guard mayAdopt "technical adaptation" == true

-- Arts. 6, 9 and 10: deferral, repeal, entry into force.
#guard deferMonths false == 3
#guard inForce .reg1983_95 == false
#guard inForceOn == ⟨1997, 4, 19⟩
#guard appliesFrom.toDays < publishedOn.toDays
