import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Population2026

/-!
# IMI posting declarations and document requests for road transport

Commission Implementing Regulation (EU) 2021/2179, OJ L 443, 10.12.2021, pp. 68–72.
English CELLAR original (CELEX 32021R2179), checked 12 December 2026; no consolidated
version or amending act identified. <https://eur-lex.europa.eu/eli/reg_impl/2021/2179/oj/eng>.
Art. 1 implements the interface for Directive (EU) 2020/1057, Art. 1(11);
Art. 1(13) supplies the declaration retention period and Art. 9 the application date.
<https://eur-lex.europa.eu/eli/dir/2020/1057/oj/eng>.
Operational examples: Commission Road Transport Posting Declaration portal FAQ, in particular
questions 14, 16, 19, 26–36, 44 and 47. <https://www.postingdeclaration.eu/help>.

Scope is the intra-EU procedure for a driver and operator identified in an enforcement file.
Determining whether a carriage is a posting, sanctions, roadside checks and other international
agreements are outside scope. An authenticated operator session represents a user authorised for
that account; an authority represents a body already designated under IMI Regulation 1024/2012,
Art. 5(f). Identity, designation, document contents and statutory sufficiency are supplied facts.
The model represents legal capabilities, not the portal's authentication, logging or storage code.
-/

namespace EuLaw.Transport.DriverDeclarations

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-- Art. 5: twentieth day after publication on 10 December 2021. -/
def entryIntoForce : Date := (⟨2021, 12, 10⟩ : Date).addDays 20

/-- Directive 2020/1057, Art. 9(1): first day of application of the national measures. -/
def postingRulesStart : Date := ⟨2022, 2, 2⟩

/-- Art. 2(1)(1),(3): the authenticated account, including its authorised users. -/
structure OperatorSession where
  operatorId : Nat

/-- Art. 2(2): several competent authorities can be designated in one Member State. -/
structure Authority where
  state : MemberState
  agency : Nat
  deriving DecidableEq, Repr

/-- Arts. 2–3: one identified driver, operator, State of establishment and host.
    One declaration may cover several journeys to the same host (portal FAQ 16, 19). -/
structure PostingFile where
  operatorId : Nat
  driverId : Nat
  establishment : MemberState
  host : MemberState
  deriving DecidableEq, Repr

/-- Art. 2(1)(4)(a), Directive Art. 1(11)(a)(i)–(vii): findings about the information
    actually provided, in addition to the file identifiers and envisaged period. A contact in
    the State of establishment may be the transport manager or another contact person. -/
structure DeclarationData where
  communityLicenceAvailable : Bool
  communityLicenceRecorded : Bool
  contactDetailsInEstablishment : Bool
  residenceAndDrivingLicence : Bool
  employmentStartAndApplicableLaw : Bool
  motorVehiclePlates : Bool
  carriageAndOperationTypes : Bool
  deriving Repr

/-- Art. 2(1)(4)(a): the Community licence number is required where available. -/
def DeclarationData.complete (d : DeclarationData) : Bool :=
  (!d.communityLicenceAvailable || d.communityLicenceRecorded) && d.contactDetailsInEstablishment &&
    d.residenceAndDrivingLicence && d.employmentStartAndApplicableLaw && d.motorVehiclePlates &&
    d.carriageAndOperationTypes

/-- Art. 2(1)(4)(b): both endpoints are posting days. For this date-only model the six-month
    window begins at the start of the first day and ends at the start of the corresponding day
    six calendar months later (clamped to month end if absent). Intraday duration is immaterial. -/
def declarationPeriod (first last : Date) : Bool :=
  first.Valid && last.Valid && first ≤ last && last < first.addMonths 6

/-- Art. 2(1)(4)(a),(b): valid contents and span for submission (or a renewed declaration).
    This is an interface check, not a finding of timely filing. Advance filing was possible
    from the portal opening on 21 January 2022 (portal FAQ), before the posting rules applied. -/
def canSubmit (user : OperatorSession) (file : PostingFile) (data : DeclarationData)
    (filing first last : Date) : Bool :=
  user.operatorId == file.operatorId && file.host != file.establishment &&
    filing.Valid && filing ≥ (⟨2022, 1, 21⟩ : Date) && first ≥ postingRulesStart &&
    data.complete && declarationPeriod first last

/-- Art. 2(2)(a): the competent authorities of the host receive the declaration. -/
def receivesDeclaration (authority : Authority) (file : PostingFile) : Bool :=
  authority.state == file.host

/-- Art. 3(1), Directive Art. 1(11)(c), first subparagraph: the closed list for a
    post-period check. Transport evidence and tachograph records are imported by cross-reference
    to point (b)(ii),(iii). The contract category includes an equivalent document. -/
inductive DocumentKind where
  | transportEvidence | tachograph | remuneration | employmentContract | timeSheet | proofOfPayment
  deriving DecidableEq, Repr

/-- Art. 3(2): a distinct item, e.g. a second payslip can be new even within the same category.
    The reference identifies the particular document for this driver and file. -/
structure Document where
  kind : DocumentKind
  reference : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1): start of the twelve-month lookback, calculated backwards from the request.
    A leap-day anniversary in a non-leap year falls on 28 February. -/
def lookbackStart (onDate : Date) : Date :=
  ⟨onDate.year - 1, onDate.month, min onDate.day (daysInMonth (onDate.year - 1) onDate.month)⟩

/-- Art. 3(5): manual closure notifies the operator of a checked outcome, represented by
    the authority's outcome identifier. Automatic closure supplies no merits finding. -/
inductive Closure where
  | assessed (onDate : Date) (outcome : Nat)
  | automatic (onDate : Date)
  deriving DecidableEq, Repr

/-- Arts. 2(2)(b),(c), 3: state of one enforcement request. Transitions below preserve
    the original request date, its issuing authority and the owner of the file. -/
structure Request where
  file : PostingFile
  issuer : Authority
  opened : Date
  clockStart : Date
  latestEvent : Date
  requested : List Document
  operatorUploads : List (Date × Document) := []
  assistance : Option Date := none
  homeDocuments : List Document := []
  assessed : Option (Date × Nat) := none
  deriving Repr

/-- Art. 3(1) and Directive Art. 1(11)(c): a host checks a past period within the lookback.
    The host supplies the posting/control nexus and the fact the period under investigation has
    ended (including earlier on the same day). It can check a declared period even where the
    operator says the driver did not go there (portal FAQ). No filed declaration is a precondition. -/
def openRequest (file : PostingFile) (issuer : Authority) (first last issued : Date)
    (periodHasEnded : Bool) (items : List Document) : Option Request :=
  if receivesDeclaration issuer file && file.host != file.establishment &&
      first.Valid && last.Valid && issued.Valid && postingRulesStart ≤ first &&
      lookbackStart issued ≤ first && first ≤ last && last ≤ issued &&
      periodHasEnded && !items.isEmpty then
    some { file, issuer, opened := issued, clockStart := issued, latestEvent := issued,
           requested := items }
  else none

/-- Art. 3(5): closure on the 24-month anniversary of the *initial* request, unless
    already closed by the issuing authority. Retention and automatic events use calendar
    anniversaries with no working-day extension. At day precision the anniversary is the
    first day on which automatic closure is effective. -/
def Request.closureOn (r : Request) (onDate : Date) : Option Closure :=
  match r.assessed with
  | some (d, result) => if d ≤ onDate then some (.assessed d result) else none
  | none => if r.opened.addMonths 24 ≤ onDate then some (.automatic (r.opened.addMonths 24)) else none

/-- Art. 3: event-time gate for an open file, including the first day and successive events
    on the same day. All updates are processed in chronological order. -/
def Request.openForUpdate (r : Request) (onDate : Date) : Bool :=
  onDate.Valid && r.latestEvent ≤ onDate && (r.closureOn onDate).isNone

/-- Art. 3(2): only a request including a genuinely new item restarts the eight-week clock.
    The deadline displayed for the request as a whole changes (portal FAQ on additional
    documents). A reminder about documents already requested has no such effect. -/
def Request.addDocuments (r : Request) (issuer : Authority) (onDate : Date)
    (items : List Document) : Option Request :=
  if issuer == r.issuer && r.openForUpdate onDate && items.any (fun d => !r.requested.contains d)
  then some { r with clockStart := onDate, latestEvent := onDate, requested := r.requested ++ items }
  else none

/-- Art. 3(1),(2), Directive Art. 1(11)(c): last day for the operator; holidays are those
    applicable to the action under Regulation 1182/71, Arts. 2–3. -/
def Request.operatorDeadline (r : Request) (holidays : List Date) : Date :=
  periodEndDate holidays r.clockStart (.weeks 8)

/-- Art. 3(1): an authorised operator may provide one or several requested items in stages.
    An open request can receive a late response. Only complete document items are credited. -/
def Request.respond (r : Request) (user : OperatorSession) (onDate : Date)
    (items : List Document) : Option Request :=
  if user.operatorId == r.file.operatorId && r.openForUpdate onDate && !items.isEmpty &&
      items.all r.requested.contains
  then some { r with latestEvent := onDate, operatorUploads := r.operatorUploads ++ items.map (onDate, ·) }
  else none

/-- Art. 3(3),(4) and Directive Art. 1(11)(c): the host may seek assistance only after
    failure to provide the requested documents within the allowed time. Recording the request
    makes it visible to the operator. This models assistance for still-outstanding documents. -/
def Request.seekAssistance (r : Request) (authority : Authority) (onDate : Date)
    (holidays : List Date) : Option Request :=
  if authority.state == r.file.host && r.openForUpdate onDate && r.assistance.isNone &&
      r.operatorDeadline holidays < onDate && r.requested.any (fun d => !r.operatorUploads.any (fun entry => entry.2 == d))
  then some { r with latestEvent := onDate, assistance := some onDate }
  else none

/-- Art. 3(3) and Directive Art. 1(11)(c): the establishment authority's distinct deadline
    of 25 working days, counting from the day after the assistance request. -/
def Request.assistanceDeadline (r : Request) (holidays : List Date) : Option Date :=
  r.assistance.map fun d => Date.ofDays (AccessToDocuments.addWorkingDays holidays d.toDays 25)

/-- Art. 3(4): once assistance has been sought, the establishment authority can upload
    documents. Every such upload is visible to the operator, including accompanying documents
    beyond the items originally requested. -/
def Request.uploadFromHome (r : Request) (authority : Authority) (onDate : Date)
    (docs : List Document) : Option Request :=
  if authority.state == r.file.establishment && r.openForUpdate onDate &&
      r.assistance.isSome && !docs.isEmpty
  then some { r with latestEvent := onDate, homeDocuments := r.homeDocuments ++ docs }
  else none

/-- Art. 2(1)(6), Art. 3(4): the documents provided by the establishment authority in this
    request are visible in the account of the operator concerned. Input is a retained file. -/
def Request.visibleHomeDocuments (r : Request) (user : OperatorSession) : List Document :=
  if user.operatorId == r.file.operatorId then r.homeDocuments else []

/-- Art. 2(1)(8),(2)(c), Art. 3(5): the requesting competent authority records the final
    outcome of its check and closes the file; the notification carries that outcome.
    Whether the evidence has been checked and what it proves are authority findings. -/
def Request.closeAssessed (r : Request) (authority : Authority) (onDate : Date)
    (checked : Bool) (outcome : Nat) : Option Request :=
  if authority == r.issuer && r.openForUpdate onDate && checked
  then some { r with latestEvent := onDate, assessed := some (onDate, outcome) }
  else none

/-- Arts. 2(1)(8), 3(3),(5): information available to the authenticated operator on a
    retained file. A closed file may carry an assessment, or only an automatic closure. -/
def Request.operatorNotices (r : Request) (user : OperatorSession) (onDate : Date) :
    Option (Option Date × Option Closure) :=
  if user.operatorId == r.file.operatorId && onDate.Valid && r.opened ≤ onDate then
    some (r.assistance.filter (· ≤ onDate), r.closureOn onDate)
  else none

/-- Art. 4(1): reminders concern driver personal data. Deletion covers the operator account
    itself and any type of stored data. -/
inductive StoredItem where
  | driverPersonalData | operatorAccount | otherData
  deriving DecidableEq, Repr

/-- Art. 4(1): deletion is enabled once the purpose has ceased. The reminder prompts review
    of driver personal data even when the review may conclude that it is still needed.
    The act prescribes no reminder interval. -/
def retentionControls (item : StoredItem) (stillNeeded : Bool) :
    Bool × Bool := (!stillNeeded, item == .driverPersonalData)

/-- Art. 4(2), Directive Art. 1(13): automatic deletion of submitted declarations after
    the 24-month retention period. The enacted text gives no explicit starting event:
    supply the reference date used for the declaration. Portal FAQ 47 refers to the end of
    the posting when explaining retention of *driver* data. A withdrawn submission was still
    submitted; draft cleanup is a separate portal policy (FAQ 44). -/
def declarationAutoDeletionDue (wasSubmitted : Bool) (referenceDate asOf : Date) : Bool :=
  wasSubmitted && referenceDate.Valid && asOf.Valid && referenceDate.addMonths 24 ≤ asOf

/-- Art. 4(3): continued availability of an already-uploaded operator document.
    The purpose test applies even while the request is open; the outer cap runs from
    whichever closure actually occurred. At date precision availability ends on the
    12-month anniversary. Art. 4(3) expressly applies to operator-supplied documents. -/
def Request.operatorDocumentAvailable (r : Request) (doc : Document) (asOf : Date)
    (stillNeeded : Bool) : Bool :=
  asOf.Valid && r.operatorUploads.any (fun (d, item) => item == doc && d ≤ asOf) && stillNeeded &&
    match r.closureOn asOf with
    | none => true
    | some (.assessed closed _) | some (.automatic closed) => asOf < closed.addMonths 12

/-- Art. 3(2): a repeat of any already-requested items cannot move the deadline. -/
theorem repeat_cannot_restart (r : Request) (a : Authority) (d : Date) (items : List Document)
    (h : items.any (fun x => !r.requested.contains x) = false) :
    r.addDocuments a d items = none := by
  unfold Request.addDocuments
  rw [h]
  simp

/-- Art. 3(2),(5): a successful additional request restarts the document clock but cannot
    postpone automatic closure, which stays tied to the original request. -/
theorem additional_preserves_closure (r next : Request) (a : Authority) (d : Date)
    (items : List Document) (h : r.addDocuments a d items = some next) :
    next.clockStart = d ∧ ∀ atDate, next.closureOn atDate = r.closureOn atDate := by
  unfold Request.addDocuments at h
  split at h
  · cases h; exact ⟨rfl, fun _ => rfl⟩
  · contradiction

/-- Art. 3(1),(2) and Directive Art. 1(11)(c): a host cannot obtain assistance through
    this procedure on or before the last day allowed to the operator. -/
theorem no_assistance_before_expiry (r : Request) (a : Authority) (d : Date) (hol : List Date)
    (h : d ≤ r.operatorDeadline hol) : r.seekAssistance a d hol = none := by
  have early : ¬ r.operatorDeadline hol < d := Nat.not_lt_of_ge h
  simp [Request.seekAssistance, early]

/-- Art. 3(4): another operator has no visibility of this establishment authority's uploads. -/
theorem other_account_sees_no_uploads (r : Request) (u : OperatorSession)
    (h : u.operatorId ≠ r.file.operatorId) : r.visibleHomeDocuments u = [] := by
  simp [Request.visibleHomeDocuments, h]

/-- Art. 4(3): the continuing need for an operator document is necessary even before
    the outside retention limit expires. -/
theorem purpose_ended_document_unavailable (r : Request) (d : Document) (atDate : Date) :
    r.operatorDocumentAvailable d atDate false = false := by simp [Request.operatorDocumentAvailable]

end EuLaw.Transport.DriverDeclarations
