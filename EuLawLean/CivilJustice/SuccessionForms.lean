import EuLawLean.CivilJustice.Succession

/-!
# Commission Implementing Regulation (EU) No 1329/2014: succession forms

ELI <https://eur-lex.europa.eu/eli/reg_impl/2014/1329/oj>. The English consolidated text
02014R1329-20141216 includes the English corrigendum 32014R1329R(04), OJ L 9, 14.1.2016, p. 14.
The instructions in Annexes 4 and 5 are on pp. 22 and 38 of the
[consolidated forms](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX:02014R1329-20141216).
The enabling provisions are in
[Regulation 650/2012](https://eur-lex.europa.eu/eli/reg/2012/650/2012-07-05/eng),
especially Arts. 46, 47, 59 to 68 and 83(1).

The model selects all five forms, distinguishes their production from their prescribed format,
and checks the conditional attachments on the cover sheets of Forms IV and V. For a certificate
sought to register a foreign immovable it also checks the identification requirement.
The annex tests check which kinds of attachment must be included. They do not transcribe every
field, verify personal details, or count additional sheets for several persons in one category.
National competence, the substantive entitlement asserted, and verification of the information
are separate from these form rules.

* [C-102/18, Brisch](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62018CJ0102),
  paras. 25 to 35: using Form IV to apply is optional. Form V is prescribed
  for the issuing authority (Art. 67(1) of Regulation 650/2012).
* [C-873/24, Marwanak](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62024CJ0873),
  operative part, points 1 to 3: when identifying a foreign immovable in the
  certificate is necessary for its intended registration, neither universal succession nor the
  availability of supplementary documents dispenses the issuing authority from identifying it.
-/

namespace EuLaw.CivilJustice.SuccessionForms

open EuLaw.Time

/-- Art. 2 of Regulation 1329/2014: entry into force coincides with the general application
    date of Regulation 650/2012. -/
def entryIntoForce : Date := Succession.applicationDate

/-- Art. 2 and recitals 2 and 3, with Arts. 62(1), 63(1) and 83(1) of Regulation 650/2012:
    a succession within the temporal scope, with intended use in another participating State.
    The State of intended use can differ from an applicant's residence or nationality. Once
    issued for such use the certificate can also have domestic effects under Art. 62(3). -/
structure CrossBorderUse where
  death : Date
  issuingState : Succession.Country
  intendedState : Succession.Country
  deriving DecidableEq, Repr

/-- Art. 2, read with Arts. 62(1), 63(1) and 83(1) of Regulation 650/2012: this tests cross-border
    use under the Regulation. A person living outside the participating States can qualify. -/
def CrossBorderUse.inScope (c : CrossBorderUse) : Bool :=
  Succession.appliesToDeath c.death && Succession.bound c.issuingState &&
    Succession.bound c.intendedState && c.issuingState != c.intendedState

/-- Art. 1(1) to (5): the five forms in Annexes 1 to 5 respectively. -/
inductive Form where
  | I | II | III | IV | V
  deriving DecidableEq, Repr

/-- Art. 1: the purpose of the form. Art. 1(2) covers two uses of the same authentic-instrument
    attestation under Arts. 59(1) and 60(2) of Regulation 650/2012. -/
inductive Purpose where
  | decisionAttestation | authenticInstrumentEvidence | authenticInstrumentEnforcement
  | settlementAttestation | certificateApplication | certificateIssue
  deriving DecidableEq, Repr

/-- Art. 1(1) to (5): which form is designated when a standard form is used. Whether a party
    has to produce that form depends on the procedure. -/
def standardForm : Purpose → Form
  | .decisionAttestation => .I
  | .authenticInstrumentEvidence | .authenticInstrumentEnforcement => .II
  | .settlementAttestation => .III
  | .certificateApplication => .IV
  | .certificateIssue => .V

/-- Art. 1 and the corresponding provisions of Regulation 650/2012 distinguish the usual
    enforcement attestation, a party's optional request for evidentiary use, the applicant's
    optional format, and the authority's mandatory certificate format. -/
inductive FormUse where
  | normallyProducedForEnforcement | evidentiaryAttestationOnRequest
  | optionalApplicationFormat | mandatoryIssueFormat
  deriving DecidableEq, Repr

/-- Art. 1 and Arts. 46(3), 59(1), 60(2), 61(2), 65(2) and 67(1) of Regulation 650/2012:
    what duty attaches to the designated form. In particular a party may seek Form II to describe
    evidentiary effects without seeking enforcement. -/
def useOfStandardForm : Purpose → FormUse
  | .decisionAttestation | .authenticInstrumentEnforcement | .settlementAttestation =>
    .normallyProducedForEnforcement
  | .authenticInstrumentEvidence => .evidentiaryAttestationOnRequest
  | .certificateApplication => .optionalApplicationFormat
  | .certificateIssue => .mandatoryIssueFormat

/-- Art. 1(1) to (3) and Arts. 46(3), 60(1) to (2) and 61(1) to (2) of Regulation 650/2012:
    documents for which an attestation is normally produced on an application for enforceability. -/
inductive EnforcementDocument where
  | decision | authenticInstrument | courtSettlement
  deriving DecidableEq, Repr

/-- Art. 47(1) of Regulation 650/2012: the authority's discretionary response when an enforcement
    attestation has not been produced. Dispensation is conditional on sufficient information. -/
inductive NonProductionResponse where
  | none | setTime | acceptEquivalentDocument | dispense (hasSufficientInformation : Bool)
  deriving DecidableEq, Repr

/-- Art. 47(1) of Regulation 650/2012: consequences for the attestation requirement alone. -/
inductive Presentation where
  | satisfied | furtherTime | outstanding
  deriving DecidableEq, Repr

/-- Art. 1(1) to (3), read with Arts. 46(3)(b), 47(1), 60(2) and 61(2) of Regulation 650/2012.
    An accepted equivalent means a document actually offered and accepted as equivalent. These
    concessions concern production for enforcement, separate from the form used by its issuer. -/
def enforcementPresentation (document : EnforcementDocument) (submitted : Option Form)
    (response : NonProductionResponse) : Presentation :=
  let purpose := match document with
    | .decision => Purpose.decisionAttestation
    | .authenticInstrument => .authenticInstrumentEnforcement
    | .courtSettlement => .settlementAttestation
  if submitted == some (standardForm purpose) then .satisfied
  else match response with
    | .acceptEquivalentDocument | .dispense true => .satisfied
    | .setTime => .furtherTime
    | .none | .dispense false => .outstanding

/-- Art. 1(4), Annex 4: attachment numbers on the optional Form IV application. -/
inductive ApplicationAnnex where
  | I | II | III | IV | V
  deriving DecidableEq, Repr

/-- Art. 1(4), Annex 4, notice to the applicant: factual triggers for the Form IV annexes. -/
structure ApplicationFacts where
  differentAuthorityHandledSuccession : Bool := false
  anyLegalPersonApplicant : Bool := false
  anyApplicantRepresented : Bool := false
  deceasedHadSpousePartnerOrEx : Bool := false
  possibleBeneficiaryOtherThanApplicantOrSpousePartnerOrEx : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(4), Annex 4: all attachment types required on the standard application in this case.
    A spouse or partner includes a former spouse or partner for annexes IV and V. -/
def ApplicationFacts.requiredAnnexes (a : ApplicationFacts) : List ApplicationAnnex :=
  [.I, .II, .III, .IV, .V].filter fun annex => match annex with
    | .I => a.differentAuthorityHandledSuccession
    | .II => a.anyLegalPersonApplicant
    | .III => a.anyApplicantRepresented
    | .IV => a.deceasedHadSpousePartnerOrEx
    | .V => a.possibleBeneficiaryOtherThanApplicantOrSpousePartnerOrEx

/-- Art. 1(4), Annex 4 and Art. 65(2) of Regulation 650/2012 (Brisch, C-102/18): the applicant
    may supply the necessary information in another format. The printed annex checklist applies
    only if the optional Form IV is chosen. -/
inductive ApplicationFormat where
  | other
  | formIV (attached : List ApplicationAnnex)
  deriving DecidableEq, Repr

/-- Art. 1(4), Annex 4: checks the required attachment types if the applicant uses the standard
    form. An omitted annex is a defect of the template. Substantive completeness is a separate
    question even when the information has been supplied elsewhere. -/
def applicationAnnexCheck (a : ApplicationFacts) : ApplicationFormat → Option Bool
  | .other => none
  | .formIV attached => some (a.requiredAnnexes.all attached.contains)

/-- Art. 1(4), read with Arts. 65(3) and 66(2) of Regulation 650/2012: the support for each
    relevant document. The authority may accept other evidence when authentic copies cannot be
    produced. -/
inductive DocumentarySupport where
  | originalOrAuthenticCopy
  | otherEvidence (unableToProduceAuthenticCopies acceptedByAuthority : Bool)
  | missing
  deriving DecidableEq, Repr

/-- Art. 1(4) and Form IV, section 7, read with Arts. 65(3) and 66(2) of Regulation 650/2012.
    The list has one entry for each relevant document, including ones not yet supplied. -/
def DocumentarySupport.suffices : DocumentarySupport → Bool
  | .originalOrAuthenticCopy => true
  | .otherEvidence unable accepted => unable && accepted
  | .missing => false

/-- Art. 1(4) and Form IV: separate results for the substantive information and for the printed
    annex checklist when the standard form is used. -/
structure ApplicationCheck where
  sufficientContent : Bool
  formIVAnnexesComplete : Option Bool
  deriving DecidableEq, Repr

/-- Art. 1(4) and Art. 65(2) to (3) of Regulation 650/2012: for an otherwise eligible applicant,
    check the known necessary information and supporting evidence. The applicant's choice to
    use Form IV determines whether the printed annex checklist is relevant. -/
def checkApplication (use : CrossBorderUse) (facts : ApplicationFacts) (format : ApplicationFormat)
    (knownNecessaryInformationProvided : Bool) (documents : List DocumentarySupport) :
    ApplicationCheck :=
  { sufficientContent := use.inScope && knownNecessaryInformationProvided &&
      documents.all DocumentarySupport.suffices
    formIVAnnexesComplete := applicationAnnexCheck facts format }

/-- Art. 1(4) and Brisch, C-102/18: identical information and supporting documents receive the
    same substantive assessment when the applicant submits a letter instead of Form IV. -/
theorem application_format_optional (use : CrossBorderUse) (facts : ApplicationFacts)
    (attached : List ApplicationAnnex) (known : Bool) (docs : List DocumentarySupport) :
    (checkApplication use facts .other known docs).sufficientContent =
      (checkApplication use facts (.formIV attached) known docs).sufficientContent := rfl

/-- Art. 1(5), Annex 5: attachment numbers on the certificate issued on Form V. -/
inductive CertificateAnnex where
  | I | II | III | IV | V | VI
  deriving DecidableEq, Repr

/-- Art. 1(5), Annex 5: the first three annexes depend on personal and property-regime facts.
    The last three depend on the elements which the authority is certifying. -/
structure CertificateFacts where
  anyLegalPersonApplicant : Bool := false
  anyApplicantRepresented : Bool := false
  matrimonialOrEquivalentRegimeAtDeath : Bool := false
  certifyingHeirStatusOrRights : Bool := false
  certifyingDirectLegateeStatusOrRights : Bool := false
  certifyingExecutorOrAdministratorPowers : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(5), Annex 5: each applicable attachment type must be included in the certificate. -/
def CertificateFacts.requiredAnnexes (c : CertificateFacts) : List CertificateAnnex :=
  [.I, .II, .III, .IV, .V, .VI].filter fun annex => match annex with
    | .I => c.anyLegalPersonApplicant
    | .II => c.anyApplicantRepresented
    | .III => c.matrimonialOrEquivalentRegimeAtDeath
    | .IV => c.certifyingHeirStatusOrRights
    | .V => c.certifyingDirectLegateeStatusOrRights
    | .VI => c.certifyingExecutorOrAdministratorPowers

/-- Art. 1(5), Form V, Annex IV, point 9, and Art. 68(l) of Regulation 650/2012 (C-873/24,
    Marwanak): a request to identify an immovable for the heir's registration in another
    participating State. National registration requirements and sufficient identification of
    the individual property are external facts. -/
structure LandRegistration where
  propertyState : Succession.Country
  certificateSoughtToRegisterOwnership : Bool
  localLawRequiresIdentificationForCertificateAlone : Bool
  propertyIdentifiedInCertificate : Bool
  deriving DecidableEq, Repr

/-- Art. 1(5), Form V, Annex IV, point 9: a foreign land register may also accept a supplementary
    document, and succession may be universal. Neither displaces the identification needed for
    registration on the certificate alone (C-873/24, operative part, points 1 to 3). The test
    concerns this particular ground for requiring identification, not all Art. 68 content. -/
def LandRegistration.identificationSatisfied (entry : LandRegistration)
    (issuer : Succession.Country) : Bool :=
  !(Succession.bound entry.propertyState && entry.propertyState != issuer &&
    entry.certificateSoughtToRegisterOwnership &&
    entry.localLawRequiresIdentificationForCertificateAlone) || entry.propertyIdentifiedInCertificate

/-- Art. 1(5) and Art. 67(1) of Regulation 650/2012: for an otherwise issuable certificate
    check Form V, the required attachment types, and the specified cross-border registrations.
    The list contains every such registration for an heir for which certification is sought. -/
def certificateFormComplies (use : CrossBorderUse) (c : CertificateFacts) (submitted : Option Form)
    (attached : List CertificateAnnex) (registrations : List LandRegistration) : Bool :=
  let registrationForHeir := registrations.any (fun r => r.certificateSoughtToRegisterOwnership)
  let purposes := { c with
    certifyingHeirStatusOrRights := c.certifyingHeirStatusOrRights || registrationForHeir }
  use.inScope && submitted == some (standardForm .certificateIssue) &&
    purposes.requiredAnnexes.all attached.contains &&
    registrations.all (fun r => r.identificationSatisfied use.issuingState)

/-- Art. 1(5) and Art. 67(1) of Regulation 650/2012: a conforming certificate always uses
    Form V, irrespective of how its applicant applied. -/
theorem certificate_requires_formV (u : CrossBorderUse) (c : CertificateFacts) (f : Option Form)
    (a : List CertificateAnnex) (rs : List LandRegistration)
    (h : certificateFormComplies u c f a rs = true) : f = some .V := by
  simp only [certificateFormComplies, standardForm, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

/-- Art. 1(5), Form V, Annex IV, point 9 and Regulation 650/2012 Art. 68(l), C-873/24:
    every foreign immovable whose registration on this certificate alone requires identification
    is identified in a conforming certificate. This applies to each property in the application. -/
theorem conforming_certificate_identifies_immovable (u : CrossBorderUse) (c : CertificateFacts)
    (f : Option Form) (a : List CertificateAnnex) (rs : List LandRegistration)
    (entry : LandRegistration) (h : certificateFormComplies u c f a rs = true) (member : entry ∈ rs)
    (bound : Succession.bound entry.propertyState = true) (foreign : entry.propertyState ≠ u.issuingState)
    (purpose : entry.certificateSoughtToRegisterOwnership = true)
    (localLaw : entry.localLawRequiresIdentificationForCertificateAlone = true) :
    entry.propertyIdentifiedInCertificate = true := by
  have hall := (Bool.and_eq_true_iff.mp h).2
  have he := List.all_eq_true.mp hall entry member
  simpa [LandRegistration.identificationSatisfied, bound, foreign, purpose, localLaw] using he

end EuLaw.CivilJustice.SuccessionForms
