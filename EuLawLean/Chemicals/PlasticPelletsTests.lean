import EuLawLean.Chemicals.PlasticPellets

/-!
# Tests: Regulation (EU) 2025/2365 on plastic pellet losses

Concrete cases for scope (Art. 1), spills and losses (Art. 2), the notification thresholds
(Art. 3), representatives (Art. 4), the risk management plan and its priority order
(Art. 5), certification and its deadlines (Art. 6), permits and EMAS (Arts. 7 and 8),
certifiers (Art. 9), packing (Art. 12), incidents and restoration (Arts. 14 and 15),
penalties and compensation (Arts. 20 and 21) and the application dates (Art. 26).
-/

namespace EuLaw.Chemicals.PlasticPellets

open EuLaw.Time

/-! ## Arts. 1 to 4: scope, definitions, notification, representatives -/

#guard quantityInScope 4 == false
#guard quantityInScope 5 == true
#guard isLoss .toEnvironment == true
#guard isSpill .toEnvironment == false
#guard isLoss .inVehicle == false
#guard detailsRequired 1499 == false
#guard detailsRequired 1500 == true
#guard representationValid true false == false

/-! ## Art. 5: risk management plan and priority -/

#guard planComplete { established := true, implemented := true, notified := true, selfDeclaration := true } == true
#guard planComplete { established := true, implemented := true, notified := true, selfDeclaration := false } == false
#guard actionRank .prevent < actionRank .cleanup
#guard staffPrepared false == false
#guard internalAssessmentRequired .large 1500 == true
#guard internalAssessmentRequired .small 5000 == false

/-! ## Arts. 6 to 9: certification, permits, EMAS, certifiers -/

#guard certificationYear .large == some 2027
#guard certificationYear .micro == none
#guard certificateYears .large < certificateYears .small
#guard certificationRequired 1500 == true
#guard certificationRequired 1499 == false
#guard permitExempts { permit := true, updatedPlan := true, verified := true, inspected := false } == false
#guard emasExempts false == false
#guard certifierValid { establishedInMemberState := true, thirdParty := true, accredited := true } == true

/-! ## Arts. 12 to 21: transport, incidents, restoration, penalties, compensation -/

#guard packingSafe true false == false
#guard incidentHandled true false true == false
#guard restoredInTime 10 10 == true
#guard restoredInTime 11 10 == false
#guard authorityDesignated 0 == false
#guard penaltyPrinciples true true false == false
#guard compensationDue true false == false

/-! ## Art. 26: entry into force and application -/

#guard inForce.toDays == (⟨2025, 12, 16⟩ : Date).toDays
#guard inForce.toDays < appliesFrom.toDays
#guard (⟨2025, 12, 16⟩ : Date).toDays == inForce.toDays

end EuLaw.Chemicals.PlasticPellets
