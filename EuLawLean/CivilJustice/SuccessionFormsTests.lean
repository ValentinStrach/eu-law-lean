import EuLawLean.CivilJustice.SuccessionForms

/-! # Cross-border succession form cases under Implementing Regulation 1329/2014 -/

namespace EuLaw.CivilJustice.SuccessionForms.Tests

open EuLaw.Time

-- Art. 2 and Regulation 650/2012 Art. 83(1). A German authority issues for use in Lithuania.
private def succession : CrossBorderUse := ⟨⟨2015, 8, 17⟩, .DE, .LT⟩
#guard entryIntoForce == ⟨2015, 8, 17⟩
#guard succession.inScope
#guard !({ succession with death := ⟨2015, 8, 16⟩ } : CrossBorderUse).inScope
#guard !({ succession with issuingState := .DK } : CrossBorderUse).inScope
#guard !({ succession with intendedState := .IE } : CrossBorderUse).inScope
#guard !({ succession with intendedState := .UK } : CrossBorderUse).inScope
#guard !({ succession with intendedState := .DE } : CrossBorderUse).inScope

-- Art. 1: the same Form II describes effects or supports enforcement of an authentic instrument.
#guard standardForm .decisionAttestation == .I
#guard standardForm .authenticInstrumentEvidence == .II
#guard standardForm .authenticInstrumentEnforcement == .II
#guard standardForm .settlementAttestation == .III
#guard standardForm .certificateApplication == .IV
#guard standardForm .certificateIssue == .V
#guard useOfStandardForm .authenticInstrumentEvidence == .evidentiaryAttestationOnRequest
#guard useOfStandardForm .authenticInstrumentEnforcement == .normallyProducedForEnforcement
#guard useOfStandardForm .certificateApplication == .optionalApplicationFormat
#guard useOfStandardForm .certificateIssue == .mandatoryIssueFormat

-- Reg 650/2012 Arts. 46 and 47. A decision and a court settlement need different attestations.
#guard enforcementPresentation .decision (some .I) .none == .satisfied
#guard enforcementPresentation .courtSettlement (some .I) .none == .outstanding
#guard enforcementPresentation .courtSettlement (some .III) .none == .satisfied
#guard enforcementPresentation .authenticInstrument (some .II) .none == .satisfied
#guard enforcementPresentation .decision none .setTime == .furtherTime
#guard enforcementPresentation .decision none .acceptEquivalentDocument == .satisfied
#guard enforcementPresentation .decision none (.dispense true) == .satisfied
#guard enforcementPresentation .decision none (.dispense false) == .outstanding

-- Form IV, Annex 4. A represented charitable foundation applies as a direct legatee.
-- A former spouse and a further, different beneficiary are known. A different authority
-- has already dealt with the succession.
private def applicationFacts : ApplicationFacts :=
  { differentAuthorityHandledSuccession := true, anyLegalPersonApplicant := true,
    anyApplicantRepresented := true, deceasedHadSpousePartnerOrEx := true,
    possibleBeneficiaryOtherThanApplicantOrSpousePartnerOrEx := true }
#guard applicationFacts.requiredAnnexes == [.I, .II, .III, .IV, .V]
#guard ({ deceasedHadSpousePartnerOrEx := true } : ApplicationFacts).requiredAnnexes == [.IV]
#guard ({} : ApplicationFacts).requiredAnnexes.isEmpty
#guard applicationAnnexCheck applicationFacts (.formIV [.I, .II, .IV, .V]) == some false
#guard applicationAnnexCheck applicationFacts (.formIV [.V, .IV, .III, .II, .I]) == some true

-- Brisch, C-102/18. A letter supplies the necessary information and authentic copies. Choosing
-- the optional template gives a separate result for its attachments. A letter still needs the
-- relevant information and documents.
private def check := checkApplication succession applicationFacts
#guard check .other true [.originalOrAuthenticCopy] == ⟨true, none⟩
#guard check (.formIV []) true [.originalOrAuthenticCopy] == ⟨true, some false⟩
#guard check (.formIV [.I, .II, .III, .IV, .V]) true [.originalOrAuthenticCopy] == ⟨true, some true⟩
#guard !(check .other false []).sufficientContent
#guard !(check .other true [.missing]).sufficientContent
#guard (check .other true [.otherEvidence true true]).sufficientContent
#guard !(check .other true [.otherEvidence true false]).sufficientContent
#guard !(check .other true [.otherEvidence false true]).sufficientContent

-- Form V uses different annex numbers. A represented legal-person legatee requires I, II and V.
-- The former spouse of the deceased does not itself establish a property regime at death.
private def legatee : CertificateFacts :=
  { anyLegalPersonApplicant := true, anyApplicantRepresented := true,
    certifyingDirectLegateeStatusOrRights := true }
#guard legatee.requiredAnnexes == [.I, .II, .V]
#guard certificateFormComplies succession legatee (some .V) [.I, .II, .V] []
#guard !certificateFormComplies succession legatee (some .IV) [.I, .II, .V] []
#guard !certificateFormComplies succession legatee none [.I, .II, .V] []
#guard !certificateFormComplies succession legatee (some .V) [.I, .II] []
#guard !certificateFormComplies { succession with intendedState := .DK }
  legatee (some .V) [.I, .II, .V] []
#guard ({ matrimonialOrEquivalentRegimeAtDeath := true } : CertificateFacts).requiredAnnexes == [.III]
private def heirAndExecutor : CertificateFacts :=
  { certifyingHeirStatusOrRights := true, certifyingExecutorOrAdministratorPowers := true }
#guard heirAndExecutor.requiredAnnexes == [.IV, .VI]

-- Marwanak, C-873/24. For registration on the certificate alone, the foreign land register
-- requires the Lithuanian property to be identified. The German issuer must include the
-- identification and the heir annex. Even a possible separate land-register document cannot
-- replace that identification in the certificate. No requirement follows from this holding
-- for a property if there is no such registration purpose or local-law requirement.
private def parcel : LandRegistration := ⟨.LT, true, true, false⟩
private def identified := { parcel with propertyIdentifiedInCertificate := true }
#guard !certificateFormComplies succession {} (some .V) [.IV] [parcel]
#guard !certificateFormComplies succession {} (some .V) [] [identified]
#guard certificateFormComplies succession {} (some .V) [.IV] [identified]
#guard !certificateFormComplies succession {} (some .V) [.IV] [identified, parcel]
#guard ({ parcel with certificateSoughtToRegisterOwnership := false } :
  LandRegistration).identificationSatisfied .DE
#guard ({ parcel with localLawRequiresIdentificationForCertificateAlone := false } :
  LandRegistration).identificationSatisfied .DE

end EuLaw.CivilJustice.SuccessionForms.Tests
