import EuLawLean.Customs.TurkeyAssociationDecisions

/-! Concrete cases for Regulation 428/73. -/

open EuLaw.Customs.TurkeyAssociationDecisions
open EuLaw.Time

-- Art. 1: the Decisions and their application.
#guard decisions.length == 2
#guard decidedOn.toDays < publishedOn.toDays
#guard appliesFrom ⟨1973, 1, 1⟩ == ⟨1973, 1, 1⟩
#guard protocolArticles.length == 2

-- Art. 1: the territorial scope.
#guard appliesTerritorially false == true
#guard appliesTerritorially true == false

-- Art. 2: entry into force.
#guard inForceOn == ⟨1973, 3, 8⟩
