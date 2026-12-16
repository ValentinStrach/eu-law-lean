import EuLawLean.CivilJustice.EEvidenceRepresentation

/-!
# Tests: Directive (EU) 2023/1544 on designated establishments and legal representatives

Concrete cases for the addressee per provider situation (Art. 3), the language rule
(Art. 4), the penalties (Art. 5) and the dates (Arts. 7 to 9).
-/

namespace EuLaw.CivilJustice.EEvidenceRepresentation

open EuLaw.Time

#guard addresseeFor .establishedInUnion == .designatedEstablishment
#guard addresseeFor .notEstablished == .legalRepresentative
#guard addresseeValid true false == false
#guard liable true false == true
#guard liable true true == false
#guard noAdditionalObligation true == false
#guard languagesValid false == false
#guard authorityDesignated 0 == false
#guard transposition.toDays < evaluation.toDays
#guard inForce.toDays == (⟨2023, 8, 17⟩ : Date).toDays

end EuLaw.CivilJustice.EEvidenceRepresentation
