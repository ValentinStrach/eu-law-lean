import EuLawLean.IP.TradeMark

/-!
# Implementing Regulation (EU) 2018/626: EU trade mark applications

[Official text](https://eur-lex.europa.eu/eli/reg_impl/2018/626/oj/eng), CELEX 32018R0626,
OJ L 104, 24 April 2018. CELLAR lists the original text in force with no amending or
correcting act at 12 December 2026. [Regulation (EU) 2017/1001, consolidation of 1 December 2025, 02017R1001-20251201](https://eur-lex.europa.eu/eli/reg/2017/1001/2025-12-01/eng)
(EUTMR) supplies the substantive priority rules, Office languages and separate filing-date test.
The presentation assessment concerns formal compliance, not registrability, fee payment, the
date accorded to a deficient application, the deadline to remedy it, or a decision of refusal.

For paper filings the dimensional facts are in micrometres, without rounding. For electronic
files supply compliance with the Executive Director's technical specifications in force at
submission. The [EUIPO examination guidelines, Part B, section 2](https://guidelines.euipo.europa.eu/binary/2319054/2000130000)
distinguish a computer-generated model from a sheet of static shape views, including a JPEG.
[Decision EX-17-3](https://euipo.europa.eu/tunnel-web/secure/webdav/guest/document_library/contentPdfs/law_and_practice/decisions_president/EX-17-3consolidated_en.pdf)
implements reduced priority and seniority documentation. The model assesses documentary support
separately from substantive entitlement. Publication and the later rules on registration, transfer, surrender, contents of certification
regulations, other proceedings and international registration are outside scope.
-/

namespace EuLaw.IP.TradeMarkApplications

open EuLaw.Time
open EuLaw.IP.TradeMark (Language MarkKind officeEnd exhibitionPriorityValid)

/-- Arts. 37 and 39(1), (2)(a): apply Title II from entry into force, except to applications
entered or Madrid designations of the Union made before 1 October 2017. For such ongoing
proceedings the old rules specified by Art. 37 continue. The event cannot postdate assessment. -/
def titleIIApplies (enteredOrDesignated assessment : Date) : Bool :=
  decide (TradeMark.eutmrApplication ≤ enteredOrDesignated ∧
    enteredOrDesignated ≤ assessment ∧ (Date.mk 2018 5 14) ≤ assessment)

/-- Art. 3(3)-(4): the type of the sign, as legally characterised. The two forms of
contourless colour mark share the colour indication. Other signs are assessed under para. 4. -/
inductive MarkType where
  | word | figurative | shape | position | pattern | colour | sound | motion | multimedia
  | hologram | other
  deriving DecidableEq, Repr

/-- Art. 3(3)(c),(g)-(j): a video, an audio file and an audiovisual representation combining
the claimed images and sound have different uses. These alternatives describe what was supplied. -/
inductive SoundForm where
  | reproducingAudio | accurateMusicalNotation | other
  deriving DecidableEq, Repr
inductive MotionForm where
  | reproducingVideo | sequentialStillsShowingMovement | other
  deriving DecidableEq, Repr
inductive HologramForm where
  | reproducingVideo | graphicOrPhotographicViews (wholeEffectIdentified : Bool) | other
  deriving Repr
inductive ShapeForm where
  | staticGraphicOrPhotographic (views : Nat) | computerGeneratedModel | other
  deriving Repr

/-- Art. 3(3)-(4),(9): submitted representation. Descriptive booleans are findings on the
sign actually reproduced; e.g. a word mark requires standard script and layout without
graphic features or colour. A specimen alone is distinct from any proper reproduction. -/
inductive Depiction where
  | word (plainStandardScriptAndLayout : Bool)
  | figurative (allElementsAndApplicableColoursShown : Bool)
  | shape (form : ShapeForm)
  | position (positionAndSizeOrProportionIdentified unrelatedElementsVisuallyDisclaimed : Bool)
  | pattern (regularRepetitionShown : Bool)
  | singleColour (colourReproduced recognisedCode : Bool)
  | colourCombination (systematicUniformPredeterminedArrangement recognisedCodes : Bool)
  | sound (form : SoundForm)
  | motion (form : MotionForm)
  | multimedia (audiovisualFileCombiningImageAndSound : Bool)
  | hologram (form : HologramForm)
  | otherRepresentation
  | specimenAlone
  deriving Repr

/-- Art. 3(3)-(4),(9): the category represented by this submission. The application cannot
avoid the specific requirements for a listed sign by merely labelling it as an 'other' mark. -/
def Depiction.markType : Depiction → Option MarkType
  | .word _ => some .word
  | .figurative _ => some .figurative
  | .shape _ => some .shape
  | .position .. => some .position
  | .pattern _ => some .pattern
  | .singleColour .. | .colourCombination .. => some .colour
  | .sound _ => some .sound
  | .motion _ => some .motion
  | .multimedia _ => some .multimedia
  | .hologram _ => some .hologram
  | .otherRepresentation => some .other
  | .specimenAlone => none

/-- Art. 3(5)-(6): filing medium. A paper representation has one separate sheet with all
views; the least margin is measured over all four sides. -/
inductive Medium where
  | electronic (meetsApplicableTechnicalSpecifications : Bool)
  | paper (oneSeparateSheetWithAllViews : Bool) (height width leastMargin : Nat)
  deriving Repr

/-- Art. 3(5)-(6): for paper the maximum dimensions are 297 by 210 mm and each margin
must be at least 25 mm. Digital files must meet the applicable Office specifications. -/
def Medium.compliant : Medium → Bool
  | .electronic compliant => compliant
  | .paper one h w m => one && decide (h ≤ 297_000 ∧ w ≤ 210_000 ∧ 25_000 ≤ m)

/-- Art. 3(3)-(6): digital-only files and an electronic computer-generated shape model
require an electronic medium; a static graphic may be filed on paper or electronically. -/
def Medium.isElectronic : Medium → Bool
  | .electronic _ => true
  | .paper .. => false

/-- Art. 3(3)-(4),(9): formal requirements particular to the type of sign. Broken or dotted
lines are preferred for position marks; other effective visual disclaimers are possible.
Static shape views follow the six-view rule for paper and the EUIPO's cited JPEG practice.
No such count is imposed on the perspectives obtainable by rotating a digital model.
For combinations of colours see also [C-49/02, Heidelberger Bauchemie, paras 33-36](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62002CJ0049). -/
def Depiction.formCompliant (d : Depiction) (m : Medium) : Bool :=
  match d with
  | .word ok | .figurative ok | .pattern ok => ok
  | .shape (.staticGraphicOrPhotographic n) => decide (0 < n ∧ n ≤ 6)
  | .shape .computerGeneratedModel => m.isElectronic
  | .shape .other | .specimenAlone => false
  | .position identified disclaimed => identified && disclaimed
  | .singleColour reproduced code => reproduced && code
  | .colourCombination arrangement codes => arrangement && codes
  | .sound .reproducingAudio | .motion .reproducingVideo | .hologram .reproducingVideo =>
    m.isElectronic
  | .sound .accurateMusicalNotation | .motion .sequentialStillsShowingMovement => true
  | .sound .other | .motion .other | .hologram .other => false
  | .multimedia combined => combined && m.isElectronic
  | .hologram (.graphicOrPhotographicViews whole) => whole
  | .otherRepresentation => true

/-- Art. 3(3)(c): even a compliant sheet cannot support a seventh distinct view of a
shape mark on paper. This limit does not generalise to the views of a hologram. -/
theorem excess_paper_shape_views_fail (n h w margin : Nat) (one : Bool) (excess : 6 < n) :
    (Depiction.shape (.staticGraphicOrPhotographic n)).formCompliant (.paper one h w margin) = false := by
  simp [Depiction.formCompliant, Nat.not_le_of_lt excess]

/-- Art. 3(2)-(4): optional descriptions may explain these representations. For motion
marks that possibility concerns the sequence of stills. An optional description must
accord with the representation and cannot expand the subject matter of protection. -/
def Depiction.allowsDescription : Depiction → Bool
  | .position .. | .pattern _ | .colourCombination .. | .motion .sequentialStillsShowingMovement
  | .otherRepresentation => true
  | _ => false

/-- Art. 3(1)-(9): the subject and type declaration are distinct from the reproduction.
The Art. 3(1) finding encompasses generally available technology and clear, precise,
self-contained, easily accessible, intelligible, durable and objective reproduction.
Orientation and scalability concern the applicable features of the actual representation. -/
structure Representation where
  subject : MarkType
  indicated : Option MarkType
  depiction : Depiction
  medium : Medium
  meetsRegisterStandard : Bool
  /-- Art. 3(7): orientation obvious or 'top' indicated on each reproduction. -/
  orientationClearOrEachMarkedTop : Bool := true
  /-- Art. 3(8): where applicable, quality allows reduction to a size not less than 8 by 8 cm
  or enlargement to a size not greater than 8 by 8 cm. This concerns reproduction quality,
  not a maximum physical size for the original sheet. -/
  scalableWhereApplicable : Bool := true
  /-- Art. 3(2): if supplied, a description fits the specific permitted purpose, agrees with
  the reproduction, and does not enlarge its scope. -/
  descriptionWithinScope : Option Bool := none
  deriving Repr

/-- Art. 3: a matching type indication is compulsory for listed signs. An unlisted sign can
qualify under the general Register standard without a type indication. -/
def Representation.compliant (r : Representation) : Bool :=
  let typeIndicated := r.indicated == some r.subject || (r.subject == .other && r.indicated.isNone)
  typeIndicated && r.depiction.markType == some r.subject && r.meetsRegisterStandard &&
    r.medium.compliant && r.depiction.formCompliant r.medium && r.orientationClearOrEachMarkedTop &&
    r.scalableWhereApplicable && r.descriptionWithinScope.all (fun ok => r.depiction.allowsDescription && ok)

/-- Art. 3(9): depositing a physical specimen alone cannot establish proper representation of
any type of mark, even where an applicant can describe what the specimen looks like. -/
theorem specimen_never_suffices (r : Representation) :
    ({r with depiction := .specimenAlone} : Representation).compliant = false := by
  simp [Representation.compliant, Depiction.formCompliant]

/-- Art. 3(2): attaching a description that extends the representation never cures it. -/
theorem extending_description_fails (r : Representation) :
    ({r with descriptionWithinScope := some false} : Representation).compliant = false := by
  simp [Representation.compliant]

/-- Art. 2(1)(b),(e): first address listed unless another listed address is designated for
service. For multiple representatives the same rule applies across their business addresses. -/
def serviceAddress (addresses : List Nat) (designated : Option Nat) : Option Nat :=
  (designated.filter addresses.contains).orElse (fun _ => addresses.head?)

/-- Art. 2(1)(b): the name is required also when an existing Office ID is used.
`properName` means the given and family names for an individual or official designation with
legal form for a legal person. A company registration number is distinct from an EUIPO ID. -/
structure Applicant where
  properName : Bool
  officeID : Bool
  addresses : List Nat
  stateOfDomicileSeatOrEstablishment : Bool
  deriving Repr

/-- Art. 2(1)(b): a name and a previous Office identification number suffice for these
identity particulars. Optional national identification numbers do not replace either. -/
def Applicant.identified (a : Applicant) : Bool :=
  a.properName && (a.officeID || (!a.addresses.isEmpty && a.stateOfDomicileSeatOrEstablishment))

/-- Art. 2(1)(e), referring back to (b): the representative can give a name and a previously
assigned Office number instead of repeating the business address (EUIPO guidelines B.2, §7). -/
structure Representative where
  named : Bool
  officeID : Bool
  businessAddress : Bool
  deriving Repr

/-- Art. 2(1)(j) and Art. 4(2), EUTMR Art. 146(2): the five languages of the Office. -/
def officeLanguage (l : Language) : Bool := [Language.de, .en, .es, .fr, .it].contains l

/-- Art. 2(1)(j), EUTMR Art. 146(1)-(3): the first language must be official in the Union;
the second is a different language from among the five Office languages. The shared Language
type also has Luxembourgish and Turkish for national procedures. -/
def languagesValid (first second : Language) : Bool :=
  ![Language.lb, .tr].contains first && officeLanguage second && first != second

/-- Art. 2(1)(f)-(h): particulars of each optional claim made with the application. Point (f) specifies the date and country.
For an ordinary priority claim EUTMR Art. 35(1) additionally requires the earlier file number as well as date and
country. For seniority, read the effective date wording in Art. 2(1)(h) in light of
EUTMR Art. 39(2) and EUIPO Guidelines, Part B, Section 2, point 13.2: require the filing
date of the earlier registration in the declaration. The later examination of evidence
can check both filing and registration dates. -/
inductive ClaimNotice where
  | priority (declared date country number : Bool)
  | exhibition (declared exhibitionName firstDisplayDate : Bool)
  | seniority (declared states earlierFilingDate registrationNumber goodsOrServices : Bool)
  deriving Repr

/-- Art. 2(1)(f)-(h): missing optional claim particulars are distinguished from deficiencies
in the underlying application. An unclaimed priority requires no declaration. -/
def ClaimNotice.complete : ClaimNotice → Bool
  | .priority declared date country number => declared && date && country && number
  | .exhibition declared name date => declared && name && date
  | .seniority declared states date number goods => declared && states && date && number && goods

/-- Art. 2: facts of a filed application. `goodsAndServicesIdentified` means a nonempty
indication sufficiently clear and precise under EUTMR Art. 33(2). Office database terms are
optional. The signature must satisfy Art. 63(1) of Delegated Regulation 2018/625. -/
structure Application where
  requestedEURegistration : Bool
  applicants : List Applicant
  goodsAndServicesIdentified : Bool
  representation : Representation
  representatives : List Representative := []
  category : MarkKind := .individual
  indicatedCategory : Option MarkKind := none
  languages : Option (Language × Language)
  signedByApplicantOrRepresentative : Bool
  claimsAtFiling : List ClaimNotice := []
  deriving Repr

/-- Art. 2(1)(a)-(e),(i)-(k): general form requirements. Collective and certification marks
must be identified as such. Optional requests for a search report, claims of acquired
distinctiveness, appointment of a common representative and subsequent Office requests for
contact details do not form part of this test. It does not award or deny a filing date. -/
def Application.generalFormComplete (a : Application) : Bool :=
  a.requestedEURegistration && !a.applicants.isEmpty && a.applicants.all Applicant.identified &&
    a.goodsAndServicesIdentified && a.representation.compliant &&
    a.representatives.all (fun r => r.named && (r.officeID || r.businessAddress)) &&
    (a.indicatedCategory == some a.category || (a.category == .individual && a.indicatedCategory.isNone)) &&
    a.languages.any (fun (first, second) => languagesValid first second) &&
    a.signedByApplicantOrRepresentative

/-- Art. 2(1)(f)-(h): check accompanying declarations independently of the general form. -/
def Application.claimNoticesComplete (a : Application) : Bool := a.claimsAtFiling.all ClaimNotice.complete

/-- Art. 2 and Art. 39(2)(a): results of the two separate at-filing checks in a proceeding
to which Title II applies. A missing ancillary declaration is not by itself a loss of the
application's filing date. -/
structure ApplicationReview where
  generalFormComplete : Bool
  claimNoticesComplete : Bool
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 39: assess the direct EU application at the relevant time. No Title II
result is returned for a case governed by the earlier procedure. -/
def Application.review (a : Application) (entered assessment : Date) : Option ApplicationReview :=
  if titleIIApplies entered assessment then some ⟨a.generalFormComplete, a.claimNoticesComplete⟩
  else none

/-- Art. 2(1)(f)-(h): deficient or omitted ancillary declarations do not alter the separate
assessment of the general form. Remedies and effects on the particular claim are separate. -/
theorem claims_do_not_change_general_form (a : Application) (claims : List ClaimNotice) :
    ({a with claimsAtFiling := claims} : Application).generalFormComplete = a.generalFormComplete := rfl

/-- Art. 2(3), EUTMR Arts. 75(1) and 84(1): for collective and certification marks the
regulations of use may be lodged with the application or within two months of filing. An
individual mark has no such requirement. A later Office cure is outside this timing test. -/
def regulationsOfUseOnTime (closed : List Date) (category : MarkKind) (filing : Date)
    (received : Option Date) : Bool :=
  category == .individual || received.any (fun d => decide (filing ≤ d ∧ d.toDays ≤ officeEnd closed filing 2))

/-- Art. 4(1),(3), Art. 6 and Decision EX-17-3 Arts. 3, 7: an acceptable document may
be the relevant application or registration copy, official bulletin extract, or a printout
of the competent central industrial property office's database. -/
inductive RecordSource where
  | copyOfRelevantFile | officialBulletinExtract | competentOfficeDatabase | other
  deriving DecidableEq, Repr

/-- Arts. 4 and 6: receipt of an earlier document usable for this claim, including one
already on this file. `prescribedParticulars` includes the earlier filing date and number,
proprietor/applicant, mark and goods or services. For priority it includes the country;
for seniority it includes the registration date and any applicable priority date. -/
structure EarlierDocument where
  received : Date
  source : RecordSource
  prescribedParticulars : Bool
  /-- EX-17-3 Arts. 3 and 7: a colour representation or colour-only claim in the underlying
  record is faithfully reproduced where applicable. -/
  coloursFaithfullyRecorded : Bool
  deriving Repr

/-- Art. 4(1),(3), Art. 6 and EX-17-3 Arts. 3, 7: a timely but unofficial or materially
incomplete document is insufficient on the ordinary documentary route. -/
def EarlierDocument.sufficientBy (d : EarlierDocument) (endDay : Nat) : Bool :=
  d.source != .other && d.prescribedParticulars && d.coloursFaithfullyRecorded &&
    decide (d.received.toDays ≤ endDay)

/-- Art. 4(1),(3) and Art. 6, EUTMR Arts. 35(3) and 39(7); Decision EX-17-3 Arts. 1-3, 5-7.
These tests concern the initial documentary requirement. When the Office has verified all
particulars in the competent central office's records (or the International Bureau for the
relevant seniority registration), no duplicate copy is due. Deficiency notices, their cure
periods and final loss of rights are separate. -/
structure EarlierEvidence where
  officialRecordVerified : Bool
  officialRecordInUnionLanguage : Bool
  document : Option EarlierDocument
  deriving Repr

/-- Art. 4(1),(3): ordinary priority uses three months from the EU filing. For the online
route, EX-17-3 Art. 2(2) specifies availability in a Union language. -/
def EarlierEvidence.priorityProof (e : EarlierEvidence) (closed : List Date) (filing : Date) : Bool :=
  (e.officialRecordVerified && e.officialRecordInUnionLanguage) ||
    e.document.any (·.sufficientBy (officeEnd closed filing 3))

/-- Art. 6: pre-registration seniority uses receipt of the claim, even when claimed after
the EUTM application. EX-17-3 Art. 6(2) requires the information to be available on the
relevant official site. It does not impose Art. 2(2)'s priority-specific language condition. -/
def EarlierEvidence.seniorityProof (e : EarlierEvidence) (closed : List Date) (claimReceived : Date) :
    Bool :=
  e.officialRecordVerified || e.document.any (·.sufficientBy (officeEnd closed claimReceived 3))

/-- Art. 4(2): test an express Office request under this paragraph for translation of a
previous application into an Office language used as the first or second application language.
The date is the limit actually fixed by the Office, independently of the three-month document
period. The caller supplies any applicable request; this does not infer a demand merely from
the source language. Decision EX-17-3 Art. 4 further addresses non-Union-language evidence. -/
def meetsTranslationRequest (originalInOfficeLanguage : Bool) (first second : Language)
    (requestDeadline : Option Date) (translation : Option (Language × Date)) : Bool :=
  originalInOfficeLanguage || requestDeadline.all (fun last => translation.any (fun (lang, filed) =>
    officeLanguage lang && (lang == first || lang == second) && decide (filed ≤ last)))

/-- Art. 5: evidence for exhibition priority. The opening date is compulsory; where first
public use occurred on another date, the certificate must also state that date. -/
structure ExhibitionCertificate where
  received : Date
  issuedAtExhibitionByCompetentIndustrialPropertyAuthority : Bool
  attestsMarkUsedForClaimedGoodsOrServices : Bool
  openingStated : Option Date
  firstPublicUseStated : Option Date
  identificationOfActualUseDulyCertified : Bool
  deriving Repr

/-- Art. 5: timely and properly authenticated certificate for the relevant display.
An identification of actual use must accompany it and itself be duly certified. -/
def ExhibitionCertificate.sufficient (c : ExhibitionCertificate) (closed : List Date)
    (opening display filing : Date) : Bool :=
  c.issuedAtExhibitionByCompetentIndustrialPropertyAuthority &&
    c.attestsMarkUsedForClaimedGoodsOrServices && c.identificationOfActualUseDulyCertified &&
    c.openingStated == some opening &&
    (c.firstPublicUseStated == some display || (display == opening && c.firstPublicUseStated.isNone)) &&
    decide (filing ≤ c.received ∧ c.received.toDays ≤ officeEnd closed filing 3)

/-- Arts. 2(1)(g), 5, and EUTMR Art. 38: priority date for a properly declared and supported
claim based on a qualifying international exhibition, within six months of first display.
`declaredAtFiling` means the claim made with the application identified the exhibition
and actual first display of the relevant goods or services under this mark.
If a separate first-filing priority period exists, the exhibition cannot extend it.
No qualifying certificate on the record yields no established exhibition date here. -/
def exhibitionPrecedence (closed : List Date) (qualifyingExhibition declaredAtFiling : Bool)
    (opening display filing : Date) (certificate : Option ExhibitionCertificate)
    (firstFilingPriorityEnd : Option Nat := none) : Option Date :=
  if qualifyingExhibition && declaredAtFiling && decide (display ≤ filing) &&
      exhibitionPriorityValid closed display filing firstFilingPriorityEnd &&
      certificate.any (fun c => c.sufficient closed opening display filing)
  then some display else none

/-- Art. 5: an exhibition name and first-display date asserted in the application cannot
themselves establish the exhibition priority without the required evidence. -/
theorem exhibition_notice_alone_insufficient (closed : List Date) (qualifies declared : Bool)
    (opening display filing : Date) (priorEnd : Option Nat) :
    exhibitionPrecedence closed qualifies declared opening display filing none priorEnd = none := by
  simp [exhibitionPrecedence]

/-- Arts. 4(1) and 6: a deficient document cannot establish either claim on the documentary
route, however promptly it was supplied. -/
theorem unofficial_document_insufficient (d : EarlierDocument) (last : Nat) :
    ({ d with source := .other } : EarlierDocument).sufficientBy last = false := by
  simp [EarlierDocument.sufficientBy]

end EuLaw.IP.TradeMarkApplications
