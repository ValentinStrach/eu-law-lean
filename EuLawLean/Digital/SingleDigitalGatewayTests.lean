import EuLawLean.Digital.SingleDigitalGateway

/-!
# Tests for Regulation (EU) 2018/1724 (single digital gateway)

Dates are checked against Art. 39 and the amending acts read on CELLAR (2022/868, 2024/1028,
2024/1252, 2024/1735, 2024/3228, Directive 2025/2205). Users, authorities and exchanges are
illustrative.
-/

namespace EuLaw.Digital.SingleDigitalGatewayTests

open EuLaw.Time EuLaw.Digital.SingleDigitalGateway

/-! ## Timeline (Arts. 14(9), 22, 36, 39) -/

#guard inForce = ⟨2018, 12, 11⟩
#guard appliesFrom 2 0 = ⟨2020, 12, 12⟩
#guard appliesFrom 9 0 = ⟨2020, 12, 12⟩
#guard appliesFrom 25 1 = ⟨2020, 12, 12⟩
#guard appliesFrom 6 0 = ⟨2023, 12, 12⟩
#guard appliesFrom 15 0 = ⟨2023, 12, 12⟩
#guard appliesFrom 14 7 = ⟨2023, 12, 12⟩
#guard appliesFrom 14 10 = ⟨2023, 12, 12⟩
-- Arts. 14(9), 14(11), 18(5), 24(4), 25(5) and unlisted articles: from entry into force.
#guard appliesFrom 14 9 = ⟨2018, 12, 11⟩
#guard appliesFrom 14 11 = ⟨2018, 12, 11⟩
#guard appliesFrom 18 5 = ⟨2018, 12, 11⟩
#guard appliesFrom 24 4 = ⟨2018, 12, 11⟩
#guard appliesFrom 25 5 = ⟨2018, 12, 11⟩
#guard appliesFrom 22 0 = ⟨2018, 12, 11⟩
#guard appliesFrom 36 0 = ⟨2018, 12, 11⟩
-- The day before and the day of application of Art. 6.
#guard !applies 6 0 ⟨2023, 12, 11⟩
#guard applies 6 0 ⟨2023, 12, 12⟩
-- Municipal authorities: two more years for the information of Arts. 2, 9 to 11.
#guard informationDeadline .municipal = ⟨2022, 12, 12⟩
#guard informationDeadline .regional = ⟨2020, 12, 12⟩
#guard informationDeadline .union = ⟨2020, 12, 12⟩
#guard logoDeadline = ⟨2019, 6, 12⟩
#guard technicalSystemActsDeadline = ⟨2021, 6, 12⟩
#guard reviewDue 0 = ⟨2022, 12, 12⟩
#guard reviewDue 2 = ⟨2026, 12, 12⟩

/-! ## Users (Art. 3) -/

-- A Union citizen; a Ukrainian national residing in Poland; a US company with no EU office.
#guard ({ unionCitizen := true } : Person).eligibleUser
#guard ({ residentInMemberState := true } : Person).eligibleUser
#guard !({} : Person).eligibleUser
-- A French national moving to Germany is cross-border; a purely French situation is not.
#guard isCrossBorder [.memberState .FR, .memberState .DE]
#guard !isCrossBorder [.memberState .FR, .memberState .FR]
#guard isCrossBorder [.memberState .IT, .outsideUnion]
#guard !isCrossBorder []
#guard interfaceLanguages.length = 24
#guard provider .national = .memberStateWebpages
#guard provider .union = .yourEuropePortal

/-! ## Annex I -/

#guard (areasOn inForce).length = 17
#guard (areasOn ⟨2024, 5, 22⟩).length = 17
#guard (areasOn ⟨2024, 5, 23⟩).length = 18
#guard (areasOn ⟨2024, 6, 29⟩).length = 19
#guard Area.criticalRawMaterialsProjects.letter = "AJ"
#guard Area.services.points ⟨2026, 5, 19⟩ = 3
#guard Area.services.points ⟨2026, 5, 20⟩ = 4
#guard (Area.all.map (Area.points ⟨2026, 12, 11⟩)).foldl (· + ·) 0 = 98

/-! ## Annex II -/

#guard (annexIIOn inForce).length = 21
#guard (annexIIOn ⟨2023, 9, 23⟩).length = 21
#guard (annexIIOn ⟨2023, 9, 24⟩).length = 23
#guard (annexIIOn ⟨2024, 6, 29⟩).length = 25
#guard (annexIIOn ⟨2025, 11, 24⟩).length = 25
#guard (annexIIOn ⟨2025, 11, 25⟩).length = 26
#guard (annexIIOn ⟨2026, 5, 20⟩).length = 27
#guard (annexIIOn inForce).contains .birthProof
#guard (annexIIOn inForce).contains .vehicleRegistration
#guard (annexIIOn inForce).contains .pensionClaim
#guard (annexIIOn inForce).contains .studyFinance
#guard !(annexIIOn inForce).contains .dataAltruism
#guard Procedure.drivingLicence.lifeEvent = .moving
#guard Procedure.shortTermRentalRegistration.lifeEvent = .business
#guard Procedure.shortTermRentalRegistration.output = "Issuance of a registration number"
#guard BusinessStep.initialBusinessRegisterRegistration.procedure = none
#guard BusinessStep.activityNotification.procedure = some .businessActivity

/-! ## Art. 6 -/

-- A Spanish birth certificate request fully online.
def onlineBirth : Implementation := {}
#guard onlineBirth.fullyOnline
#guard compliesArt6 ⟨2024, 3, 1⟩ .birthProof true onlineBirth
-- A vehicle registration with paper output by post, no legal requirement: not compliant.
def paperVehicle : Implementation := { outputElectronic := false }
#guard !paperVehicle.compliant
#guard !compliesArt6 ⟨2024, 3, 1⟩ .vehicleRegistration true paperVehicle
-- Before 12 December 2023 there was no Art. 6 duty.
#guard compliesArt6 ⟨2023, 12, 11⟩ .vehicleRegistration true paperVehicle
-- Physical delivery of a licence plate document required by national law: compliant, notified.
def lawfulPaper : Implementation := { outputElectronic := false, physicalDeliveryRequiredByLaw := true }
#guard lawfulPaper.compliant
#guard lawfulPaper.notificationRequired
-- Presence in person for fraud prevention, strictly necessary and non-discriminatory.
def fraudCheck : Implementation := { electronicIdentification := false, inPersonStep := some .fraud, presenceStrictlyNecessary := true, presenceNonDiscriminatory := true }
#guard fraudCheck.compliant
#guard !fraudCheck.fullyOnline
#guard fraudCheck.notificationRequired
-- The same presence, not strictly necessary: not compliant.
def fraudCheckWide : Implementation := { fraudCheck with presenceStrictlyNecessary := false }
#guard !fraudCheckWide.compliant
-- Immediate output: no acknowledgement of receipt needed.
def immediate : Implementation := { automaticAcknowledgement := false, outputImmediate := true }
#guard immediate.compliant
-- A procedure not established in the Member State (e.g. no vignette): no duty.
#guard compliesArt6 ⟨2024, 3, 1⟩ .roadCharges false paperVehicle

/-! ## Art. 13 -/

#guard compliesArt13 ⟨2024, 1, 10⟩ true {}
#guard !compliesArt13 ⟨2024, 1, 10⟩ true { crossBorderPayment := false }
#guard compliesArt13 ⟨2024, 1, 10⟩ false { crossBorderPayment := false }
#guard mustAcceptDigitalisedCopy false true
#guard !mustAcceptDigitalisedCopy true true

/-! ## Art. 14: once-only -/

-- A Portuguese student applies for study finance in the Netherlands and explicitly asks the
-- Dutch authority to fetch the Portuguese diploma; previewed and confirmed.
def diploma : Exchange := { date := ⟨2024, 9, 1⟩, scope := .annexII .studyFinance, requestingState := .NL, issuingState := .PT }
#guard diploma.governed
#guard verdict diploma = .lawful
#guard diploma.authorityMustRequest
#guard deemedAuthentic diploma
-- The same exchange without any request and without legal basis: unlawful.
def diplomaNoRequest : Exchange := { diploma with request := noRequest }
#guard verdict diplomaNoRequest = .unlawful
#guard !diplomaNoRequest.authorityMustRequest
-- The user declined after the preview: unlawful.
def diplomaDeclined : Exchange := { diploma with userProceeded := false }
#guard verdict diplomaDeclined = .unlawful
-- Union or national law provides otherwise (Art. 14(4)) and allows no preview (Art. 14(5)).
def byLaw : Exchange := { diploma with request := noRequest, lawProvidesOtherwise := true, previewWaivedByLaw := true, previewed := false, userProceeded := false }
#guard verdict byLaw = .lawful
-- Law waives the request but not the preview, and the user did not preview: unlawful.
def byLawNoPreview : Exchange := { byLaw with previewWaivedByLaw := false }
#guard verdict byLawNoPreview = .unlawful
-- Nothing transmitted: lawful (the user submitted directly, Art. 14(4)).
def direct : Exchange := { diplomaNoRequest with transmitted := false }
#guard verdict direct = .lawful
#guard directSubmissionAllowed direct
-- An explicit request that is not freely given: permitted under Art. 14(4), no duty under 14(7).
def pressured : Exchange := { diploma with request := { freelyGiven := false } }
#guard pressured.usePermitted
#guard !pressured.authorityMustRequest
-- Before 12 December 2023, outside the scope, same Member State, Art. 14(10): not governed.
#guard verdict { diplomaNoRequest with date := ⟨2023, 12, 11⟩ } = .notGoverned
#guard verdict { diplomaNoRequest with scope := .other } = .notGoverned
#guard verdict { diplomaNoRequest with issuingState := .NL } = .notGoverned
#guard verdict { diplomaNoRequest with unionOwnMechanism := true } = .notGoverned
-- Public procurement (Directive 2014/24) is in scope.
#guard ({ diploma with scope := .publicProcurement } : Exchange).governed
-- Data altruism registration is in scope only from 24 September 2023 (and Art. 14 from 2023).
#guard (Scope.annexII .dataAltruism).covered ⟨2023, 9, 24⟩
#guard !(Scope.annexII .dataAltruism).covered ⟨2023, 9, 23⟩
-- Art. 14(2): issuing duty.
#guard issuerMustMakeAvailable ⟨2024, 1, 1⟩ true true true
#guard !issuerMustMakeAvailable ⟨2024, 1, 1⟩ true false true
-- Art. 14(8): only what was requested; purpose limitation.
#guard madeAvailable ["diploma"] ["diploma", "transcript"] = ["diploma"]
#guard useAllowed (.annexII .studyFinance) (.annexII .studyFinance)
#guard !useAllowed (.annexII .studyFinance) (.annexII .incomeTax)

/-! ## Art. 15 and IMI (Art. 35) -/

#guard imiVerification ⟨2024, 1, 1⟩ true true false true true
#guard !imiVerification ⟨2024, 1, 1⟩ true true true true true
#guard !imiVerification ⟨2023, 1, 1⟩ false true true true true
-- Point 12 of the Annex to Regulation 1024/2012 lists Arts. 6(4), 15 and 19.
#guard EuLaw.InternalMarket.IMI.listed ⟨2024, 1, 1⟩ .singleDigitalGateway "Art. 15"
#guard EuLaw.InternalMarket.IMI.listed ⟨2024, 1, 1⟩ .singleDigitalGateway "Art. 6(4)"
#guard !EuLaw.InternalMarket.IMI.listed ⟨2024, 1, 1⟩ .singleDigitalGateway "Art. 14"

/-! ## Quality, translation, feedback (Arts. 7, 9 to 12, 16, 22, 25) -/

#guard ({} : InformationQuality).compliant
#guard !({ dated := false } : InformationQuality).compliant
#guard (missingElements ProcedureElement.all [.steps, .authority]).length = 7
#guard art16Compliant true true true
#guard !art16Compliant true false true
#guard privateLinkEligible true true true
#guard !privateLinkEligible true false true
#guard translationLanguageAllowed .en .en none
#guard translationLanguageAllowed .de .en (some .de)
#guard !translationLanguageAllowed .fr .en (some .de)
#guard translationReasonsRequired .de .en
#guard feedbackToolRequired true false
#guard !feedbackToolRequired true true
#guard mustShareOwnFeedback true
#guard mayUseQualityLabel true
#guard !mayUseQualityLabel false
#guard AssistanceService.adrEntitiesList.point = 7
#guard AssistanceService.adrEntitiesList.insertedBy.fromDate = ⟨2025, 1, 19⟩

end EuLaw.Digital.SingleDigitalGatewayTests
