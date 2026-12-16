import EuLawLean.ExternalRelations.UKAgreementRights

/-!
# Tests: Regulation (EU) 2023/657 on the Union's rights under the EU-UK agreements

Concrete cases for the covered measures (Art. 1), the exercise of the rights (Art. 2), the
committees (Art. 3) and the review date (Arts. 6 and 7).
-/

namespace EuLaw.ExternalRelations.UKAgreementRights

open EuLaw.Time

#guard coveredMeasures.length == 15
#guard measureValid true false == false
#guard requestHandled false false == false
#guard reviewRequestable 12 == false
#guard reviewRequestable 13 == true
#guard commissionCompetence true == false
#guard measureChanges.length == 3
#guard inForce.toDays == (⟨2023, 4, 11⟩ : Date).toDays

end EuLaw.ExternalRelations.UKAgreementRights
