import EuLawLean.Chemicals.BiocideChanges

/-!
# Tests: Regulation (EU) No 354/2013 on changes of biocidal products

Concrete cases for the classification and grouping (Arts. 2 and 4), the information
requirements (Art. 5), the notification and time limits (Arts. 6 to 13, 9a), the coordination
group (Art. 10), the implementation gates (Arts. 14 to 16), monitoring (Art. 17) and entry
into force (Art. 18).
-/

namespace EuLaw.Chemicals.BiocideChanges

open EuLaw.Time

/-! ## Art. 1: scope -/

#guard inScope true true == true
#guard inScope false true == false

/-! ## Arts. 2 and 4: categories and grouping -/

#guard rank .administrative < rank .major
#guard groupCategory [.administrative, .minor] == .minor
#guard groupCategory [.major, .minor] == .major
#guard groupCategory [.administrative] == .administrative
#guard groupCategory [] == .administrative

/-! ## Art. 4: procedure article per route -/

#guard procedureArticle false .administrative == 6
#guard procedureArticle false .minor == 7
#guard procedureArticle false .major == 8
#guard procedureArticle true .administrative == 11
#guard procedureArticle true .minor == 12
#guard procedureArticle true .major == 13

/-! ## Art. 5: information requirements -/

/-- A complete application without a classification opinion. -/
def sampleApplication : ChangeApplication :=
  { form := { affectedListed := true, memberStatesListed := true, referenceConfirmed := true, draftSummary := true }, changesDescribed := true, relationsDescribed := true, supportingDocuments := true, opinionRelevant := false, opinionAvailable := false }

#guard applicationComplete sampleApplication == true
#guard applicationComplete { sampleApplication with supportingDocuments := false } == false
#guard applicationComplete { sampleApplication with opinionRelevant := true } == false
#guard applicationComplete { sampleApplication with opinionRelevant := true, opinionAvailable := true } == true

/-! ## Art. 6: deemed agreement -/

#guard deemedAgreed false 1 == true
#guard deemedAgreed true 30 == false
#guard deemedAgreed true 31 == true

/-! ## Arts. 6 to 13: time limits -/

#guard majorEvaluationDays == 2 * minorEvaluationDays
#guard minorDisagreementDays < majorDisagreementDays
#guard validationDays < minorEvaluationDays
#guard feeUnpaidRejects false 29 == false
#guard feeUnpaidRejects false 30 == true
#guard feeUnpaidRejects true 30 == false

/-! ## Arts. 6 and 11: notification windows -/

#guard (notificationDeadline ⟨2013, 9, 1⟩ .section1).toDays == (⟨2013, 9, 1⟩ : Date).toDays

/-! ## Art. 9: notification of the Member States -/

#guard allNotified ["FR", "DE", "IT"] ["FR", "DE"] == false
#guard allNotified ["FR", "DE"] ["DE", "FR"] == true

/-! ## Art. 10: coordination group -/

#guard refersToGroup false true == true
#guard refersToGroup false false == false

/-! ## Arts. 14 to 16: implementation -/

#guard earliestImplementation 10 == 10
#guard earliestImplementation 100 == 45
#guard implementationGate .minor == .opinionOrAgreement
#guard implementationGate .major == .afterAgreement

/-! ## Art. 17: monitoring -/

#guard suppliesInfo true false == false
#guard suppliesInfo false false == true

/-! ## Art. 18: entry into force -/

#guard inForce.toDays == published.toDays + 20
#guard inForce.toDays < appliesFrom.toDays

end EuLaw.Chemicals.BiocideChanges
