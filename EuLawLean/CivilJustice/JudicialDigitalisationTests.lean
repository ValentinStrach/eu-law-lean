import EuLawLean.CivilJustice.JudicialDigitalisation

/-! # Regulation 2023/2844: civil hearings, access to remote sessions and payment of fees -/

namespace EuLaw.CivilJustice.JudicialDigitalisationTests

open EuLaw.Time EuLaw.Institutions EuLaw.CivilJustice.JudicialDigitalisation

-- Art. 26(1)-(4): the implementing act in this example is hypothetical. A claim filed
-- the day before the threshold stays on the prior rules even if a hearing comes later.
#guard inForce == ⟨2024, 1, 16⟩
#guard !communicationRulesApply none ⟨2030, 3, 10⟩
#guard !communicationRulesApply (some ⟨2026, 12, 10⟩) ⟨2028, 12, 31⟩
#guard communicationRulesApply (some ⟨2026, 12, 10⟩) ⟨2029, 1, 1⟩

-- Art. 5(1): an Irish court hears a commercial dispute. Both parties are in Ireland.
-- The representative in Belgium requests remote participation.
private def commercial : Hearing := {
  forum := .ireland
  locations := [.ireland, .ireland, .belgium]
  initiation := .representativeRequest
  decisionDate := ⟨2025, 5, 1⟩
}
#guard commercial.route == .decisionRequired
#guard ({ commercial with decisionDate := ⟨2025, 4, 30⟩ }).route == .outsideRegulation
#guard ({ commercial with forum := .denmark }).route == .outsideRegulation
#guard ({ commercial with locations := [.ireland, .ireland] }).route == .noDecisionRequired
#guard ({ commercial with initiation := .ownInitiative false }).route == .noDecisionRequired
#guard ({ commercial with initiation := .ownInitiative true }).route == .decisionRequired
#guard ({ commercial with initiation := .none }).route == .noDecisionRequired
#guard ({ commercial with rule := .takingEvidence }).route == .outsideRegulation
#guard ({ commercial with rule := .smallClaims }).route == .specificProvision
#guard ({ commercial with rule := .accountPreservation }).route == .specificProvision

-- Art. 5(1), recitals 33 and 35: the decision must address all three factors. A party
-- may disagree with remote attendance and still have had its views duly considered.
private def considered : DecisionRecord := {
  consideredAvailability := true
  consideredPartiesViews := true
  consideredAppropriateness := true
}
#guard commercial.decisionCompliant none == some false
#guard commercial.decisionCompliant (some considered) == some true
#guard commercial.decisionCompliant (some { considered with consideredPartiesViews := false }) == some false
#guard commercial.decisionCompliant (some { considered with refusedSolelyForLackOfNationalRules := true })
  == some false
#guard ({ commercial with rule := .takingEvidence }).decisionCompliant none == none

-- Arts. 2(6) and 5(2)-(4): an interpreter and a disability adjustment are needed.
private def conference : HearingTechnology := {
  simultaneousTwoWayImageAndSound := true
  identityCanBeChecked := true
  confidentialityAndDataSecurityStandardsMet := true
  interpretationNeeded := true
  interpretationAvailable := true
}
private def counsel : ParticipantAccess := { canJoin := true }
private def client : ParticipantAccess := {
  canJoin := true, disabilityAdjustmentsNeeded := true, adjustmentsProvided := true
}
private def hearing : RemoteSession := {
  technology := conference
  participants := [client, counsel]
  forumProcedureFollowed := true
  forumRecordingRulesFollowed := true
}
#guard hearing.compliant
#guard !({ hearing with participants := [counsel, { client with adjustmentsProvided := false }] }).compliant
#guard !({ hearing with participants := [client, { counsel with canJoin := false }] }).compliant
#guard !({ hearing with technology := { conference with simultaneousTwoWayImageAndSound := false } }).compliant
#guard !({ hearing with technology := { conference with interpretationAvailable := false } }).compliant
#guard !({ hearing with technology := { conference with confidentialityAndDataSecurityStandardsMet := false } }).compliant
#guard !({ hearing with forumRecordingRulesFollowed := false }).compliant
private def recording : Recording := {
  securelyMade := true, securelyStored := true, publiclyDisseminated := false
}
#guard ({ hearing with recording := some recording }).compliant
#guard !({ hearing with recording := some { recording with publiclyDisseminated := true } }).compliant
#guard !({ hearing with recording := some { recording with securelyStored := false } }).compliant

-- Arts. 2(5) and 9: a national debit card only works locally. A second channel accepts
-- payment in the remaining States. Only the card can also use the access point.
private def debitCard : PaymentMethod := {
  worksFrom := [.france], accessibilityRulesMet := true
  allowsAccessPoint := true, availableThroughAccessPoint := true
}
private def bankTransfer : PaymentMethod := {
  worksFrom := allStates.filter (· != .france), accessibilityRulesMet := true
  allowsAccessPoint := false, availableThroughAccessPoint := false
}
private def smallClaimsFee := assessFees .france ⟨2025, 5, 1⟩ "32007R0861"
#guard annexI.length == 13
#guard smallClaimsFee [] == some false
#guard smallClaimsFee [debitCard] == some false
#guard smallClaimsFee [debitCard, bankTransfer] == some true
#guard smallClaimsFee [{ debitCard with availableThroughAccessPoint := false }, bankTransfer] == some false
#guard smallClaimsFee [debitCard, { bankTransfer with accessibilityRulesMet := false }] == some false
#guard assessFees .france ⟨2025, 4, 30⟩ "32007R0861" [] == none
#guard assessFees .ireland ⟨2025, 5, 1⟩ "32020R1783" [] == none
#guard assessFees .denmark ⟨2025, 5, 1⟩ "32007R0861" [] == none

end EuLaw.CivilJustice.JudicialDigitalisationTests
