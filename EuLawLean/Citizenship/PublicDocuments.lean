import EuLawLean.Citizenship.EPElections
import EuLawLean.Institutions.Languages
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.InternalMarket.IMI
import EuLawLean.Time.Reg1182_71

/-!
# Public documents circulating in the Union (Regulation (EU) 2016/1191)

OJ L 200, 26.7.2016, p. 1, CELEX 32016R1191.
<https://eur-lex.europa.eu/eli/reg/2016/1191/oj>
Checked on 12 December 2026 against the English OJ and the consolidation
<https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:02016R1191-20160726>.
EUR-Lex records only corrigenda 32016R1191R(01) (FI) and 32016R1191R(02) (NL,
Art. 24(1)(f)). The English article cache therefore uses the original act.
No further amendment or pending proposal to amend this act was identified.
Art. 26 review topics do not extend the scope.

This models presentations under the current EU-27 regime. Dates are valid civil dates.
The parties supply national-law findings (authority, entitlement, local languages,
notifications, election requirements and holidays). Electronic documents use the same
rules where the medium is admitted nationally (recital 9). No duty to create a missing
national document is inferred (recital 7). The results describe only this Regulation's
protections. Other Union rules remain applicable under Art. 17. A negative answer
does not authorise a demand or require a refusal.

The annexes are represented by their subjects and structural requirements. The model
does not parse individual boxes, verify signatures or decide the evidential value of a
particular document. The communication rules cover selected duties and dates only.
-/

namespace EuLaw.Citizenship.PublicDocuments

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Institutions.Languages
open EuLaw.Citizenship.EPElections
open EuLaw.InternalMarket

/-- Art. 27(1). The twentieth day after publication is a calendar date. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce ⟨2016, 7, 26⟩ (some .twentiethDay)

/-- Art. 27(2)(a)-(c). Separate the early information duties from the operative rules. -/
inductive Provision where
  | nationalHeadings | portalModels | publishedHeadings | imiInformation | nationalLists | general
  deriving DecidableEq, Repr

/-- Art. 27(2). The dates are inclusive, including the Saturday in February 2019. -/
def applicableFrom : Provision → Date
  | .nationalHeadings => ⟨2017, 2, 16⟩                        -- Art. 24(2)
  | .portalModels | .publishedHeadings => ⟨2018, 2, 16⟩      -- Art. 12 and Art. 24(3)
  | .imiInformation | .nationalLists => ⟨2018, 8, 16⟩         -- Art. 22 and Art. 24(1)
  | .general => ⟨2019, 2, 16⟩

/-- Art. 27(1)-(2). Every phase starts after entry into force. -/
theorem inForce_before_application (p : Provision) : entryIntoForce < applicableFrom p := by
  cases p <;> decide

/-! ## Scope and certified copies -/

/-- Art. 3(1)(e). The place of presentation, irrespective of where the agent drew up the act. -/
inductive Venue where
  | receivingState | receivingMissionInThirdState | elsewhere
  deriving DecidableEq, Repr

/-- Art. 3(1)(a)-(e), recitals 10, 11 and 17. An official certificate placed on a private
instrument is distinct from the underlying instrument. The mission category presumes an
agent acting officially. ICCS means a civil status document under the relevant conventions. -/
inductive Kind where
  | judicial | administrative | notarial | officialCertificate
  | diplomaticOrConsular (venue : Venue)
  | privateInstrument | passport | identityCard | iccsCivilStatus | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(a)-(e). Cross-border presentation is tested separately in Art. 2. -/
def Kind.isPublic : Kind → Bool
  | .judicial | .administrative | .notarial | .officialCertificate => true
  | .diplomaticOrConsular v => v != .elsewhere
  | _ => false

/-- Art. 2(1)(a)-(m), recitals 12-16. Name includes a change of name. A judgment dissolving
a marriage and a certificate of current marital status have different primary purposes. -/
inductive Fact where
  | birth | alive | death | name | marriage | capacityToMarry | maritalStatus
  | divorce | legalSeparation | marriageAnnulment
  | partnership | capacityToPartner | partnershipStatus
  | partnershipDissolution | partnershipSeparation | partnershipAnnulment
  | parenthood | adoption | domicileOrResidence | nationality | noCriminalRecord | other
  deriving DecidableEq, Repr

/-- Art. 2(2). European Parliament and municipal elections each include voting and standing. -/
inductive Election where
  | europeanVote | europeanCandidacy | municipalVote | municipalCandidacy | other
  deriving DecidableEq, Repr

/-- Art. 2(2). The relevant directive determines whether this evidence may be required.
The input includes the conditions under Directive 93/109/EC or 94/80/EC respectively. -/
structure ElectoralUse where
  election : Election
  residence : MemberState
  mayBeRequired : Bool

/-- Art. 2(2). The host State is both the State of residence and the electoral forum.
A dual national holding its nationality fails the non-national condition. -/
def ElectoralUse.qualifies (e : ElectoralUse) (host : MemberState)
    (nationalities : List MemberState) : Bool :=
  e.election != .other && e.mayBeRequired && e.residence == host &&
    !nationalities.isEmpty && !nationalities.contains host

/-- Art. 2(1)-(4) and Art. 3(2). A missing issuer denotes a third country. Both authority
findings include entities acting officially under national authorisation. Only primary
purposes belong in the list. Nationalities lists all EU nationalities of the person. -/
structure Document where
  presented : Date
  issuer : Option MemberState
  host : MemberState
  kind : Kind
  lawfullyIssuedByAuthority : Bool
  forHostAuthority : Bool
  primary : List Fact
  nationalities : List MemberState := []
  election : Option ElectoralUse := none
  recognitionOfEffects : Bool := false

/-- Art. 2(1)(m). The special nationality test applies only to a clean record certificate. -/
def Document.qualifiesFor (d : Document) : Fact → Bool
  | .noCriminalRecord => d.issuer.any fun s => d.nationalities.contains s
  | .other => false
  | _ => true

/-- Art. 1(1), Art. 2(1)-(4) and Art. 27(2). The electoral route is independent of
the list of primary facts. The relevant event is presentation, even for an older document. -/
def Document.covered (d : Document) : Bool :=
  decide (applicableFrom .general ≤ d.presented) &&
    d.issuer.any (· != d.host) && d.kind.isPublic && d.lawfullyIssuedByAuthority &&
    d.forHostAuthority && !d.recognitionOfEffects &&
    (d.primary.any d.qualifiesFor || d.election.any (·.qualifies d.host d.nationalities))

/-- Art. 2(4). The same document cannot rely on the Regulation to establish legal effects. -/
theorem recognition_excluded (d : Document) :
    { d with recognitionOfEffects := true : Document }.covered = false := by
  simp [Document.covered]

/-- Art. 2(1)(m). A clean record alone cannot support coverage outside a State of nationality. -/
theorem foreign_record_excluded (d : Document) (s : MemberState)
    (h : s ∉ d.nationalities) :
    { d with issuer := some s, primary := [.noCriminalRecord], election := none
      : Document }.covered = false := by
  simp [Document.covered, Document.qualifiesFor, h]

/-- Art. 3(7) and recital 8. Attestation covers accuracy and completeness separately. -/
structure Certification where
  state : MemberState
  empowered : Bool
  signed : Bool
  attestsAccuracy : Bool
  attestsCompleteness : Bool
  directlyFromOriginal : Bool

/-- Art. 3(7). Even a competent authority of a different Member State will not do. -/
def Certification.validFor (c : Certification) (d : Document) : Bool :=
  d.issuer == some c.state && c.empowered && c.signed && c.attestsAccuracy &&
    c.attestsCompleteness && c.directlyFromOriginal

/-- Art. 3(7) and Art. 4. A purported copy must first qualify as a certified copy. -/
inductive Paper where
  | original | copy (certification : Certification)

/-- Art. 2(3), Art. 3(7) and Art. 4. Scope follows the original even for a copy. -/
def Paper.covered (p : Paper) (d : Document) : Bool :=
  d.covered && match p with
    | .original => true
    | .copy c => c.validFor d

/-- Art. 2(3)(a)-(b). No certification in a Member State cures third-country origin. -/
theorem third_country_excluded (p : Paper) (d : Document) :
    p.covered { d with issuer := none } = false := by
  simp [Paper.covered, Document.covered]

/-- Art. 3(7) and recital 8. The chain must end at the original after just one step. -/
theorem copy_of_copy_excluded (c : Certification) (d : Document) :
    (Paper.copy { c with directlyFromOriginal := false }).covered d = false := by
  simp [Paper.covered, Certification.validFor]

/-- Art. 3(3)-(4). Legalisation authenticates the signature, capacity and any seal or stamp.
The similar formality is the Apostille Convention certificate. -/
inductive Authentication where
  | legalisation | apostille
  deriving DecidableEq, Repr

/-- Art. 1(1), second subparagraph, Art. 4 and Art. 19(3). Only compulsory authentication
is barred. A person remains free to use another applicable system voluntarily. -/
def authenticationBarred (d : Document) (p : Paper) (_ : Authentication)
    (compulsory : Bool) : Bool :=
  p.covered d && compulsory

/-- Art. 4. The exemption is identical for a qualifying copy and its original. -/
theorem certified_same_exemption (d : Document) (c : Certification)
    (hc : c.validFor d = true) (a : Authentication) :
    authenticationBarred d (.copy c) a true = authenticationBarred d .original a true := by
  simp [authenticationBarred, Paper.covered, hc]

/-- Art. 3(5) and Art. 5(1). Requiring the original bars an additional certified-copy
requirement. Copies and translations are the two other formalities, each with its own test. -/
def extraCopyBarred (d : Document) (originalRequired : Bool) : Bool :=
  d.covered && originalRequired

/-- Art. 5(2) read with Art. 3(7). Acceptance is compulsory only where copies are permitted.
The original-issuing State is necessarily different from the host. -/
def mustAcceptCopy (d : Document) (c : Certification) (copiesPermitted : Bool) : Bool :=
  copiesPermitted && (Paper.copy c).covered d

/-- Art. 5(2) and Art. 4. Every copy with a right to acceptance also escapes apostille. -/
theorem accepted_copy_exempt (d : Document) (c : Certification) (permitted : Bool)
    (h : mustAcceptCopy d c permitted = true) :
    authenticationBarred d (.copy c) .apostille true = true := by
  simpa only [authenticationBarred, Bool.and_true] using (Bool.and_eq_true_iff.mp h).2

/-! ## Translation and multilingual standard forms -/

/-- Art. 6(1)(a) and Art. 10(1)-(2). A local or expressly accepted language need not be
one of the languages of the Union institutions. -/
inductive Language where
  | eu (code : Lang) | other (code : String)
  deriving DecidableEq, Repr

/-- Art. 6(1)(a), Art. 10 and Art. 24(1)(a). At each end use the State's official
language or, in a multilingual State, the official languages of the particular place. -/
structure LanguagesAtPlaces where
  issue : List Language
  presentation : List Language
  expresslyAccepted : List Language

/-- Art. 6(1)(a). Express acceptance is an independent way to dispense with translation. -/
def LanguagesAtPlaces.accepts (l : LanguagesAtPlaces) (language : Language) : Bool :=
  l.presentation.contains language || l.expresslyAccepted.contains language

/-- Art. 1(2), Art. 7(1) and Art. 9(2). The eleven subjects in Annexes I to XI, in order. -/
inductive Annex where
  | I | II | III | IV | V | VI | VII | VIII | IX | X | XI
  deriving DecidableEq, Repr

/-- Art. 6(1)(b), Art. 7(1) and Art. 9(2). Each model form has a specific subject. -/
def Annex.subject : Annex → Fact
  | .I => .birth
  | .II => .alive
  | .III => .death
  | .IV => .marriage
  | .V => .capacityToMarry
  | .VI => .maritalStatus
  | .VII => .partnership
  | .VIII => .capacityToPartner
  | .IX => .partnershipStatus
  | .X => .domicileOrResidence
  | .XI => .noCriminalRecord

/-- Art. 7(1) and Art. 24(1)(c). Notification concerns this document type in its issuing
State. Assume the subject of the form is one of the primary facts on a multi-fact document. -/
def eligibleForForm (d : Document) (a : Annex) (notified : Bool) : Bool :=
  d.covered && notified && d.primary.contains a.subject && d.qualifiesFor a.subject

/-- Art. 7(1). The duty to supply a form requires a request by a person entitled to the
document. The recipient need not reconstruct that request to rely on an issued form. -/
def formOwed (d : Document) (a : Annex) (notified requested entitled : Bool) : Bool :=
  eligibleForForm d a notified && requested && entitled

/-- Art. 7(1) and Art. 2(1)(f). A divorce judgment alone has no standard form, even
though it can qualify for the Art. 4 exemption. -/
theorem divorce_has_no_form (d : Document) (a : Annex) (n r e : Bool) :
    formOwed { d with primary := [.divorce] } a n r e = false := by
  cases a <;> simp [formOwed, eligibleForForm, Annex.subject]

/-- Art. 8(1)-(3). The last two cases include every kind of extract or copy and the
multilingual coded civil status certificate in Art. 8(2)(a)-(e). -/
inductive FormUse where
  | attachedAid | autonomous | civilStatusExtractOrCopy | civilStatusCertificate
  deriving DecidableEq, Repr

/-- Art. 9(1)-(5) and Art. 10. Standard text and coded headings are checked as blocks
against the corresponding annex. The glossary covers both sets of headings. -/
structure FormText where
  title : Bool
  legalBasis : Bool
  stateReference : Bool
  importantNotice : Bool
  noteToIssuer : Bool
  standardCodedHeadings : Bool
  signatureBox : Bool
  countryPartApplicable : Bool
  relevantCodedCountryHeadings : Bool
  glossary : List Lang
  completedIn : Language
  standardLanguages : List Lang
  countryLanguages : List Lang
  singleForm : Bool

/-- Art. 9(1)-(3), (5). Check all seven standard elements, national headings where
applicable and the multilingual glossary in every Union language. -/
def FormText.hasContents (t : FormText) : Bool :=
  t.title && t.legalBasis && t.stateReference && t.importantNotice && t.noteToIssuer &&
    t.standardCodedHeadings && t.signatureBox &&
    (!t.countryPartApplicable || t.relevantCodedCountryHeadings) &&
    Lang.all.all (fun l => t.glossary.contains l)

/-- Art. 10(1)-(3). Completion is local to the issuer. Both heading sets must share
an appropriate EU language for each end of the journey, on the same form. -/
def FormText.languagesValid (t : FormText) (l : LanguagesAtPlaces) : Bool :=
  let hasPart := fun (place : List Language) =>
    t.standardLanguages.any fun lang =>
      place.contains (.eu lang) && (!t.countryPartApplicable || t.countryLanguages.contains lang)
  l.issue.contains t.completedIn && hasPart l.issue && hasPart l.presentation && t.singleForm

/-- Art. 7(2) and Art. 8(1)-(3). Attachment here means attachment to this very document.
The signature box and an actual signature are different requirements. -/
structure Form where
  annex : Annex
  notified : Bool
  issuedIn : MemberState
  issuedByAuthority : Bool
  dated : Bool
  signed : Bool
  sealApplicable : Bool
  sealedOrStamped : Bool
  useAs : FormUse
  contents : FormText

/-- Art. 7(1)-(2), Art. 8, Art. 9 and Art. 10. Check a presented aid independently of
the receiving authority's assessment of sufficiency under Art. 6(1)(b). For Art. 7(2)
follow the issuing-State rule explained by the European e-Justice Portal
<https://online-forms.e-justice.europa.eu/public-documents_en>. -/
def Form.validFor (f : Form) (d : Document) (l : LanguagesAtPlaces) : Bool :=
  eligibleForForm d f.annex f.notified && d.issuer == some f.issuedIn &&
    f.issuedByAuthority && f.dated && f.signed &&
    (!f.sealApplicable || f.sealedOrStamped) && f.useAs == .attachedAid &&
    f.issuedIn != d.host && f.contents.hasContents && f.contents.languagesValid l

/-- Art. 8(1). Even an otherwise complete standard form has no autonomous legal value. -/
theorem standalone_invalid (f : Form) (d : Document) (l : LanguagesAtPlaces) :
    { f with useAs := .autonomous : Form }.validFor d l = false := by
  simp [Form.validFor]

/-- Art. 6(1)(a)-(b), recitals 24-25. This is the waiver for the document. An exceptional
need to translate or transliterate entries on the aid itself is a separate question. -/
def translationWaived (d : Document) (p : Paper) (l : LanguagesAtPlaces)
    (language : Language) (form : Option Form) (sufficient : Bool) : Bool :=
  p.covered d && (l.accepts language || (sufficient && form.any (·.validFor d l)))

/-- Art. 6(1). Without sufficient information in the aid, only the language route remains. -/
theorem insufficient_iff (d : Document) (p : Paper) (l : LanguagesAtPlaces)
    (language : Language) (form : Option Form) :
    translationWaived d p l language form false = true ↔
      p.covered d = true ∧ l.accepts language = true := by
  simp [translationWaived]

/-- Art. 4 and Art. 6(1). A document enjoying a translation waiver also benefits from
both authentication exemptions, whichever route supplied the waiver. -/
theorem waiver_implies_exemption (d : Document) (p : Paper) (l : LanguagesAtPlaces)
    (language : Language) (form : Option Form) (sufficient : Bool) (a : Authentication)
    (h : translationWaived d p l language form sufficient = true) :
    authenticationBarred d p a true = true := by
  simpa only [authenticationBarred, Bool.and_true] using (Bool.and_eq_true_iff.mp h).1

/-- Art. 6(2). A qualification under any Member State's law suffices for a certified
translation. It need not come from the issuing or receiving State. -/
def mustAcceptTranslation (d : Document) (p : Paper) (certified : Bool)
    (qualifiedIn : Option MemberState) : Bool :=
  p.covered d && certified && qualifiedIn.isSome

/-- Art. 6(2). Changing the qualifying Member State never
removes the right to acceptance of the certified translation. -/
theorem qualification_portable (d : Document) (p : Paper) (a b : MemberState) :
    mustAcceptTranslation d p true (some a) = mustAcceptTranslation d p true (some b) := rfl

/-- Art. 11. Both inputs are production costs in cents in the same currency.
The underlying document's retail fee plays no role. -/
def formFeeCap (formCost documentCost : Nat) : Nat := min formCost documentCost

/-- Art. 11. A fee at the cap is permitted. -/
def feePermitted (fee formCost documentCost : Nat) : Bool :=
  decide (fee ≤ formFeeCap formCost documentCost)

/-- Art. 11. Neither cost can be exceeded, even when the other is much greater. -/
theorem fee_iff_both_bounds (fee f d : Nat) :
    feePermitted fee f d = true ↔ fee ≤ f ∧ fee ≤ d := by
  unfold feePermitted formFeeCap
  constructor
  · intro h
    have := of_decide_eq_true h
    omega
  · intro h
    exact decide_eq_true (by omega)

/-- Art. 11. Increasing either cost cannot invalidate a previously compliant fee. -/
theorem fee_mono {fee f d f' d' : Nat} (hf : f ≤ f') (hd : d ≤ d')
    (h : feePermitted fee f d = true) : feePermitted fee f' d' = true := by
  rw [fee_iff_both_bounds] at h ⊢
  omega

/-! ## Authenticity checks and administrative cooperation -/

/-- Art. 13 and Art. 18. These are precisely the four provisions added at point 9 of
the Annex to Regulation 1024/2012. -/
inductive Exchange where
  | request | assistance | initialNotice | update
  deriving DecidableEq, Repr

/-- Art. 13. Provision identifiers used by the shared IMI model. -/
def Exchange.provision : Exchange → String
  | .request => "Art. 14"
  | .assistance => "Art. 16"
  | .initialNotice => "Art. 22(1)"
  | .update => "Art. 22(2)"

/-- Art. 18. Verify both the point number and the exact list against the IMI Annex. -/
theorem imi_annex_point_nine :
    ((IMI.entryFor (applicableFrom .general) .publicDocuments).map
      (fun e => (e.point, e.provisions))) =
      some (9, [Exchange.request, .assistance, .initialNotice, .update].map Exchange.provision) := by
  decide

/-- Art. 13, Art. 18 and Art. 27(2)(c). The information duties start before case handling. -/
def mustUseIMI (onDate : Date) (x : Exchange) : Bool :=
  let phase := match x with
    | .initialNotice | .update => Provision.imiInformation
    | .request | .assistance => Provision.general
  decide (applicableFrom phase ≤ onDate) && IMI.mandatoryThroughIMI .publicDocuments &&
    IMI.listed onDate .publicDocuments x.provision

/-- Art. 14(2)(a)-(d). These are examples. A different reasonable ground is possible.
Whether the doubt is reasonable is an input, independent of the time needed to answer. -/
inductive Ground where
  | signature | signatoryCapacity | sealOrStamp | forgeryOrTampering | otherReasonable
  deriving DecidableEq, Repr

/-- Art. 14(1)(a)-(b). The repository check includes looking for available models even
where the repository ultimately has no corresponding specimen. -/
inductive Comparison where
  | pending | dispelled | doubtRemains
  deriving DecidableEq, Repr

/-- Art. 14(1). No further step under this procedure, consult the repository, or use IMI. -/
inductive Step where
  | none | checkModels | requestInformation
  deriving DecidableEq, Repr

/-- Art. 14(1)-(2). A reason to doubt authenticity is necessary but does not by itself
justify skipping comparison with the IMI models. -/
def nextStep (d : Document) (p : Paper) (doubt : Option Ground) (check : Comparison) : Step :=
  if p.covered d && doubt.isSome then
    match check with
    | .pending => .checkModels
    | .dispelled => .none
    | .doubtRemains => .requestInformation
  else .none

/-- Art. 14(1)(b). A request presupposes a covered paper and unresolved reasonable doubt. -/
theorem request_iff (d : Document) (p : Paper) (g : Option Ground) (c : Comparison) :
    nextStep d p g c = .requestInformation ↔
      p.covered d = true ∧ g.isSome = true ∧ c = .doubtRemains := by
  cases hp : p.covered d <;> cases g <;> cases c <;> simp [nextStep, hp]

/-- Art. 14(1)(b)(i)-(ii). The first three routes are direct, even when both relevant
authorities are asked. The last is processed through the relevant central authority. -/
inductive Route where
  | issuer | certifier | both | central
  deriving DecidableEq, Repr

/-- Art. 14(1)(b)(i). The certifying authority is relevant only on presentation of a copy.
The separate scope check establishes that it is a qualifying copy. -/
def Route.available (r : Route) (p : Paper) : Bool :=
  match r, p with
  | .certifier, .original | .both, .original => false
  | _, _ => true

/-- Art. 14(3)-(4) and Art. 20(1). The attached electronic image must reproduce the paper
under examination. Charges aggregate any tax, duty or other charge on each side, in cents. -/
structure Inquiry where
  route : Route
  groundsStated : List Ground
  electronicCopyViaIMI : Bool
  competentAuthorities : Bool
  onlyToVerifyAuthenticity : Bool
  requestCharge : Nat
  replyCharge : Nat

/-- Art. 14(1)-(4), Art. 13 and Art. 20(1). Test a completed exchange against the initial
ground, channel, purpose and zero-charge rules. National public access is outside this
test (Art. 20(2)). The timing of the reply is checked separately. -/
def Inquiry.compliant (q : Inquiry) (d : Document) (p : Paper)
    (doubt : Option Ground) (check : Comparison) : Bool :=
  nextStep d p doubt check == .requestInformation && q.route.available p &&
    doubt.any (fun g => q.groundsStated.contains g) && mustUseIMI d.presented .request &&
    q.electronicCopyViaIMI && q.competentAuthorities && q.onlyToVerifyAuthenticity &&
    q.requestCharge == 0 && q.replyCharge == 0

/-- Art. 14(4). The positive form fee allowed by Art. 11 cannot be transferred to either
side of a verification exchange. -/
theorem inquiry_free (q : Inquiry) (d : Document) (p : Paper) (g : Option Ground)
    (c : Comparison) (h : q.compliant d p g c = true) :
    q.requestCharge = 0 ∧ q.replyCharge = 0 := by
  simp only [Inquiry.compliant, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.2, h.2⟩

/-! ## Time limits and outcomes -/

/-- Art. 14(5), first subparagraph, and recital 36. Lack of IMI registration may explain
central handling. It never gives a direct request ten working days by itself. -/
def Route.workingDays : Route → Nat
  | .central => 10
  | _ => 5

/-- Art. 14(5) and recital 37. Assume receipt starts the clock. Exclude that day and
use holidays where the reply must be made (Regulation 1182/71, Art. 2 and Art. 3(1)-(3)).
Reuse the working-day iterator in the elections module. The result is an inclusive day number. -/
def ordinaryDeadline (hol : List Date) (received : Date) (route : Route) : Nat :=
  nthWorkingDayAfter hol received.toDays route.workingDays

/-- Art. 14(5). Neither the fifth nor the tenth day can expire on a non-working day. -/
theorem deadline_is_working (hol : List Date) (received : Date) (r : Route) :
    isWorkingDay hol (ordinaryDeadline hol received r) = true := by
  have pos : 0 < r.workingDays := by cases r <;> decide
  unfold ordinaryDeadline
  generalize r.workingDays = k at *
  cases k with
  | zero => omega
  | succ k =>
    rw [nthWorkingDayAfter]
    exact nextWorkingDay_isWorking hol _

/-- Art. 14(5). With the same receipt and holidays, central handling strictly increases
the ordinary deadline, regardless of weekends or consecutive public holidays. -/
theorem direct_before_central (hol : List Date) (received : Date) (r : Route)
    (h : r ≠ .central) :
    ordinaryDeadline hol received r < ordinaryDeadline hol received .central := by
  have five : r.workingDays = 5 := by cases r <;> simp_all [Route.workingDays]
  unfold ordinaryDeadline
  rw [five]
  exact Nat.lt_of_lt_of_le (nthWorkingDayAfter_succ_gt hol received.toDays 5)
    (nthWorkingDayAfter_mono hol received.toDays (show 6 ≤ Route.central.workingDays by decide))

/-- Art. 14(5), second subparagraph. The text gives no closed list of impediments.
Each assessment concerns the particular request and its ordinary deadline. An unusual
event that leaves timely performance possible does not trigger the duty to agree. -/
structure Impediment where
  exceptional : Bool
  preventsTimelyReply : Bool

/-- Art. 14(5), second subparagraph. Both conditions trigger the obligation to agree. -/
def Impediment.agreementDue (i : Impediment) : Bool :=
  i.exceptional && i.preventsTimelyReply

/-- Art. 14(5), second subparagraph, and recital 40. An effective agreed end date is
supplied after any calendar adjustments. No fixed extra period is prescribed. -/
structure Extension where
  requestingAuthorityAgrees : Bool
  requestedAuthorityAgrees : Bool
  untilDate : Date

/-- Art. 14(5). A proposal must lengthen the period and be agreed on both sides.
Missing agreement leaves the original outer limit in the calculation. -/
def Extension.effective (e : Extension) (i : Impediment) (ordinary : Nat) : Bool :=
  i.agreementDue && e.requestingAuthorityAgrees && e.requestedAuthorityAgrees &&
    decide (ordinary < e.untilDate.toDays)

/-- Art. 14(5). Apply a qualifying agreement to the route-specific time limit. -/
def replyDeadline (hol : List Date) (received : Date) (r : Route)
    (i : Impediment) (proposal : Option Extension) : Nat :=
  let ordinary := ordinaryDeadline hol received r
  match proposal with
  | some e => if e.effective i ordinary then e.untilDate.toDays else ordinary
  | none => ordinary

/-- Art. 14(5). Precisely when a proposed extension changes the deadline. In particular
neither urgency of the request nor a unilateral announcement suffices. -/
theorem later_iff (hol : List Date) (received : Date) (r : Route)
    (i : Impediment) (e : Extension) :
    ordinaryDeadline hol received r < replyDeadline hol received r i (some e) ↔
      i.exceptional = true ∧ i.preventsTimelyReply = true ∧
      e.requestingAuthorityAgrees = true ∧ e.requestedAuthorityAgrees = true ∧
      ordinaryDeadline hol received r < e.untilDate.toDays := by
  simp [replyDeadline, Extension.effective, Impediment.agreementDue, and_assoc]
  split <;> simp_all

/-- Art. 14(5). An attempted extension can never shorten the applicable time limit. -/
theorem ordinary_le_reply (hol : List Date) (received : Date) (r : Route)
    (i : Impediment) (proposal : Option Extension) :
    ordinaryDeadline hol received r ≤ replyDeadline hol received r i proposal := by
  cases proposal with
  | none => exact Nat.le_refl _
  | some e =>
    simp only [replyDeadline]
    split
    · rename_i h
      exact Nat.le_of_lt (of_decide_eq_true (Bool.and_eq_true_iff.mp h).2)
    · exact Nat.le_refl _

/-- Art. 14(5), first subparagraph. The shortest possible time remains a separate duty,
assessed as an input even when a longer outer limit has been agreed. -/
def replyTimely (hol : List Date) (received replied : Date) (r : Route)
    (i : Impediment) (proposal : Option Extension) (asSoonAsPossible : Bool) : Bool :=
  asSoonAsPossible && decide (received ≤ replied) &&
    decide (replied.toDays ≤ replyDeadline hol received r i proposal)

/-- Art. 14(6) and recitals 38-39. Lost archives or no register can prevent verification.
They neither prove forgery nor automatically extend the deadline. -/
inductive Answer where
  | confirmed | notConfirmed | unableToVerify
  deriving DecidableEq, Repr

/-- Art. 14(6). Lack of confirmation releases the requesting authority from processing.
This does not mandate rejection. For silence assume that the full last day must have
elapsed. A pending request within time is distinct from an inconclusive answer. -/
def releasedFromProcessing (answer : Option Answer) (deadline : Nat) (today : Date) : Bool :=
  match answer with
  | some .confirmed => false
  | some .notConfirmed | some .unableToVerify => true
  | none => decide (deadline < today.toDays)

/-- Art. 14(6) and recital 39. An extension cannot turn timely silence into a release. -/
theorem extension_preserves_wait (hol : List Date) (received today : Date) (r : Route)
    (i : Impediment) (e : Option Extension)
    (h : today.toDays ≤ ordinaryDeadline hol received r) :
    releasedFromProcessing none (replyDeadline hol received r i e) today = false := by
  have bound := Nat.le_trans h (ordinary_le_reply hol received r i e)
  simp [releasedFromProcessing, Nat.not_lt_of_ge bound]

/-! ## Central authorities, notices and review -/

/-- Art. 3(6) and Art. 15(1)-(2). Count distinct designations. With several authorities,
identify one of them to receive and forward communications (zero-based index). -/
def designationsValid (count : Nat) (forwarder : Option Nat) : Bool :=
  match forwarder with
  | none => count == 1
  | some index => decide (index < count)

/-- Art. 15(2). Several designations are insufficient without a forwarding authority. -/
theorem multiple_need_forwarder {n : Nat} (h : 1 < n) :
    designationsValid n none = false := by
  simp [designationsValid, Nat.ne_of_gt h]

/-- Art. 16(a)-(b), read with Art. 13. For a request requiring relay, the central
authority receives and transmits it and supplies necessary information via IMI.
It answers the request itself where necessary. -/
def assistanceComplete (received transmitted suppliedInformation viaIMI
    answerNecessary answered : Bool) : Bool :=
  received && transmitted && suppliedInformation && viaIMI && (!answerNecessary || answered)

/-- Art. 19(1)-(3). Priority over a conflicting agreement is confined to the regulated
matter in relations between Member States party to it. Voluntary use remains possible. -/
def takesPriority (d : Document) (betweenMemberParties matterRegulated voluntary : Bool) : Bool :=
  d.covered && betweenMemberParties && matterRegulated && !voluntary

/-- Art. 22(1)(a)-(c). For common documents give specific features when no model exists.
Models and features are subject to the same disclosure test. -/
inductive IMINotice where
  | authoritiesAndContacts | model | specificFeatures | anonymisedForgery
  deriving DecidableEq, Repr

/-- Art. 22(1)(b). The national availability of a model determines what must be supplied. -/
def commonDocumentNotice (modelExists : Bool) : IMINotice :=
  if modelExists then .model else .specificFeatures

/-- Art. 22(3)(a)-(b). The duty to publish is narrower than communication through IMI
under Art. 22(1)-(2). Absence of a duty here does not itself prohibit disclosure. -/
def IMINotice.mustPublish (publicUnderIssuingLaw : Bool) : IMINotice → Bool
  | .authoritiesAndContacts => true
  | .model | .specificFeatures => publicUnderIssuingLaw
  | .anonymisedForgery => false

/-- Art. 22(1)(b) and (3)(b). Substituting information about features cannot widen
the Commission's duty to publish. -/
theorem features_same_protection (existsModel publicByLaw : Bool) :
    IMINotice.mustPublish publicByLaw (commonDocumentNotice existsModel) = publicByLaw := by
  cases existsModel <;> rfl

/-- Art. 24(1)(a)-(g). The lists of documents and copy-making authorities are indicative.
Translator lists are communicated where they exist. -/
inductive NationalInfo where
  | languages | indicativeDocuments | formDocuments | translators
  | copyAuthorities | identificationMethods | copyFeatures
  deriving DecidableEq, Repr

/-- Art. 24(5). For features of certified copies, publication on the e-Justice Portal
depends on public availability in the State where the copy was made. -/
def NationalInfo.mustPublish (item : NationalInfo) (publicUnderCopyLaw : Bool) : Bool :=
  item != .copyFeatures || publicUnderCopyLaw

/-- Art. 22(1), Art. 24(1)-(3) and Art. 27(2). The initial deadlines coincide with those
provisions' application dates. Changes under Art. 22(2) and Art. 24(4) are ongoing duties. -/
def firstNoticeDue : Provision → Option Date
  | .nationalHeadings => some (applicableFrom .nationalHeadings)
  | .publishedHeadings => some (applicableFrom .publishedHeadings)
  | .imiInformation => some (applicableFrom .imiInformation)
  | .nationalLists => some (applicableFrom .nationalLists)
  | _ => none

/-- Art. 12(a)-(b) and Art. 9(2)-(4). The e-Justice model for a given State and applicable
annex must include the standard part and communicated national headings in every EU
language. Each listed language represents a complete version. -/
def portalModelComplete (standardPart communicatedHeadings : Bool)
    (versions : List Lang) : Bool :=
  standardPart && communicatedHeadings && Lang.all.all (fun l => versions.contains l)

/-- Art. 25(1)-(3) and Art. 24(4). A national change to headings requires notification,
both publications and corresponding changes to the model forms for each Member State. -/
def headingChangeComplete (notified officialJournal portal modelsUpdated : Bool) : Bool :=
  notified && officialJournal && portal && modelsUpdated

/-- Art. 26(2)(a)-(c). The separate assessment of companies, qualifications, disability,
further forms and electronic exchange was due on this date. -/
def assessmentDue : Date := ⟨2021, 2, 16⟩

/-- Art. 26(1). Latest dates on the statutory three-year cycle, indexed from zero.
Earlier reporting is possible. -/
def reviewDue (cycle : Nat) : Date := ⟨2024 + 3 * cycle, 2, 16⟩

end EuLaw.Citizenship.PublicDocuments
