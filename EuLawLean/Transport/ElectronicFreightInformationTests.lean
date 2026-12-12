import EuLawLean.Transport.ElectronicFreightInformation

namespace EuLaw.Transport.ElectronicFreightInformation.Tests

open EuLaw.Environment.WasteShipments (intraUnionRegime)
open EuLaw.Time

-- Art. 18 and Arts. 5, 7, 8: distinguish entry, general application and acceptance.
#guard entryIntoForce == ⟨2020, 8, 20⟩
#guard appliesFrom .dataSets == ⟨2020, 8, 20⟩
#guard appliesFrom .other == ⟨2024, 8, 21⟩
#guard firstActsInForce == ⟨2025, 1, 9⟩
#guard generalAcceptance == ⟨2027, 7, 9⟩
#guard wasteAcceptance == ⟨2026, 5, 21⟩

-- A responsible haulier in Union territory supplies cabotage evidence to a competent
-- roadside inspector. The operator runs its own certified platform and communicates the link.
private def roadside : Control :=
  { carriageOnUnionTerritory := true, responsibleOperator := true,
    competentAuthorityNeedingAccess := true, humanReadableRequested := false }

private def cabotage : Material := .initial .roadCabotage

private def selfHosted : ElectronicPresentation :=
  { certifiedPlatform := true, provider := .notUsed, machineReadable := true,
    authenticatedSecureAccessToPlatformSource := true, uniqueShipmentLinkCommunicated := true,
    display := none }

-- Art. 5(1): no general obligation at general application or the day before the deadline.
#guard acceptance generalApplication roadside cabotage (some selfHosted) == .notYetMandatory
#guard acceptance ⟨2027, 7, 8⟩ roadside cabotage (some selfHosted) == .notYetMandatory
#guard acceptance ⟨2027, 7, 9⟩ roadside cabotage (some selfHosted) == .mandatory
#guard acceptance generalAcceptance roadside (.additional .roadCabotage) (some selfHosted) == .mandatory
-- Paper and other statutory channels are assessed under their own rules, as are customs checks.
#guard acceptance generalAcceptance roadside cabotage none == .otherChannel
#guard acceptance generalAcceptance roadside (.initial .other) (some selfHosted) == .outsideScope
#guard acceptance generalAcceptance { roadside with carriageOnUnionTerritory := false }
  cabotage (some selfHosted) == .outsideScope
#guard acceptance generalAcceptance { roadside with competentAuthorityNeedingAccess := false }
  cabotage (some selfHosted) == .outsideScope

-- Annex I A: information from the listed aviation security consignment provision is covered.
-- Annex I B: a listed Austrian §17 freight requirement is covered; an unlisted rule is not.
#guard acceptance generalAcceptance roadside (.initial .aviationSecurity) (some selfHosted) == .mandatory
#guard acceptance generalAcceptance roadside (.initial (.national true)) (some selfHosted) == .mandatory
#guard acceptance generalAcceptance roadside (.initial (.national false)) (some selfHosted) == .outsideScope

-- Arts. 4(2)-(3): if outsourced, the provider as well as the platform needs certification.
#guard acceptance generalAcceptance roadside cabotage (some { selfHosted with provider := .certified })
  == .mandatory
#guard acceptance generalAcceptance roadside cabotage (some { selfHosted with provider := .uncertified })
  == .presentationDeficient
#guard acceptance generalAcceptance roadside cabotage
  (some { selfHosted with certifiedPlatform := false, provider := .certified }) == .presentationDeficient
#guard acceptance generalAcceptance roadside cabotage
  (some { selfHosted with uniqueShipmentLinkCommunicated := false }) == .presentationDeficient
#guard acceptance generalAcceptance roadside cabotage
  (some { selfHosted with authenticatedSecureAccessToPlatformSource := false }) == .presentationDeficient

-- Art. 4(2), (4): a second, human-readable display is required only when requested.
private def displayCheck := { roadside with humanReadableRequested := true }
private def cabTablet : Display :=
  { readableWithoutFurtherProcessing := true, onTheSpot := true, onOperatorOwnedScreen := true }
private def withTablet := { selfHosted with display := some cabTablet }

#guard acceptance generalAcceptance displayCheck cabotage (some selfHosted) == .presentationDeficient
#guard acceptance generalAcceptance displayCheck cabotage (some withTablet) == .mandatory
#guard acceptance generalAcceptance displayCheck cabotage
  (some { selfHosted with display := some { cabTablet with onOperatorOwnedScreen := false } })
    == .presentationDeficient
#guard acceptance generalAcceptance displayCheck cabotage
  (some { selfHosted with display := some { cabTablet with onTheSpot := false } }) == .presentationDeficient
#guard acceptance generalAcceptance displayCheck cabotage
  (some { withTablet with machineReadable := false }) == .presentationDeficient

-- Art. 5(1a): for an intra-Union movement document under 2024/1157, acceptance starts
-- earlier, including follow-up information. Cabotage information about the same lorry
-- remains on the general timetable.
private def wasteMovement (ack : Option Date) (day : Date) : Material :=
  .additional (.waste .movementDocumentArt16_1 (intraUnionRegime ack day))

#guard !(Requirement.waste .annexVIIArt18_4 .reg2024_1157).acceptanceDue ⟨2026, 5, 20⟩
#guard acceptance wasteAcceptance roadside (wasteMovement none wasteAcceptance)
  (some selfHosted) == .mandatory
#guard acceptance wasteAcceptance roadside cabotage (some selfHosted) == .notYetMandatory
-- Art. 85(3) of 2024/1157: destination's acknowledgement of an old notification on
-- 20 May 2026 keeps the shipment in the old regime. Acknowledgement on 21 May does not.
#guard acceptance wasteAcceptance roadside (wasteMovement (some ⟨2026, 5, 20⟩) wasteAcceptance)
  (some selfHosted) == .outsideScope
#guard acceptance wasteAcceptance roadside (wasteMovement (some wasteAcceptance) wasteAcceptance)
  (some selfHosted) == .mandatory

-- Art. 5(3): the stamp required by the underlying provision is supplied electronically
-- under the Arts. 7 and 8 specifications. Optional validation does not create that duty.
#guard electronicValidationDue ⟨2026, 12, 12⟩ roadside .combinedTransport true (some selfHosted)
#guard !electronicValidationDue generalAcceptance roadside .combinedTransport false (some selfHosted)
#guard !electronicValidationDue generalAcceptance roadside (.national false) true (some selfHosted)
#guard !electronicValidationDue ⟨2026, 5, 20⟩ roadside (.waste .movementDocumentArt16_1 .reg2024_1157)
  true (some selfHosted)
#guard !electronicValidationDue ⟨2025, 1, 8⟩ roadside (.national true) true (some selfHosted)
#guard !validationCompliant true false true && !validationCompliant true true false
#guard validationCompliant true true true

-- Art. 5(4) applies at entry into force. Readiness for only some authorities is insufficient.
#guard stateReadinessCompliant ⟨2020, 8, 19⟩ false false
#guard !stateReadinessCompliant entryIntoForce false true
#guard !stateReadinessCompliant entryIntoForce true false
#guard stateReadinessCompliant entryIntoForce true true

-- Art. 6: a service provider that restricts reading but allows unauthorised processing fails.
#guard !commercialConfidentialityCompliant true true false
#guard commercialConfidentialityCompliant true true true

end EuLaw.Transport.ElectronicFreightInformation.Tests
