import EuLawLean.IP.Designs

/-!
# Deferment of publication of a registered design under Directive (EU) 2024/2823

Art. 30 governs national and Benelux registration procedures. The source is the English OJ
text of 18 November 2024, <https://eur-lex.europa.eu/eli/dir/2024/2823/oj/eng>, checked on
CELLAR on 12 December 2026. The consolidation 02024L2823-20241118 is available in Czech and
Spanish following the language-specific corrigenda 32024L2823R(01) and 32024L2823R(02).
For the substantive recast provisions already modelled, see `EuLawLean.IP.Designs`.

Under Art. 36(1), the Member States must bring the measures implementing Art. 30 into force
by 9 December 2027. The caller supplies the date those measures actually apply to new filings
in the jurisdiction. The default describes implementation on the deadline. The treatment of
applications pending on implementation, direct effect, the separate Union registration system,
and national filing and publication formalities are outside scope.

Dates are valid civil dates. The end may fall on any date within the 30 calendar months,
including a shorter period requested at filing. For the maximum duration we use the matching
calendar date, or the last day in a shorter month. We assess the office's duties by the end
of the specified date. Scheduling an office's actual work on a non-working day is outside
scope. Priority and registration dates, requests and national third-party safeguards are
case facts. A request outside Art. 30(1) establishes no entitlement to the date sought;
possible rectification is a matter for the office.
-/

namespace EuLaw.IP.Designs.Publication

open EuLaw.Time

/-- Art. 30(1): last date that may be sought, running from a claimed priority date in
    preference to filing. Registration does not restart the clock. -/
def latestEnd (filing : Date) (priority : Option Date) : Date :=
  (referenceDate filing priority).addMonths 30

/-- Art. 30(1): an application to a national or Benelux office. A date in
    `endRequestedAtFiling` represents a request made with the application itself. -/
structure Filing where
  filed : Date
  priority : Option Date := none
  endRequestedAtFiling : Option Date := none
  registered : Option Date := none
  deriving Repr

/-- Art. 30(1): the end date sought at filing fits the period available from filing or
    priority. A deferred publication may also be sought for part of a calendar month. -/
def Filing.deferredUntil (f : Filing) : Option Date := do
  let finish ← f.endRequestedAtFiling
  if f.filed ≤ finish ∧ finish ≤ latestEnd f.filed f.priority then some finish else none

/-- Art. 30(1): an accepted end can never exceed thirty months from the applicable date. -/
theorem deferredUntil_le (f : Filing) (finish : Date) (h : f.deferredUntil = some finish) :
    finish ≤ latestEnd f.filed f.priority := by
  cases hr : f.endRequestedAtFiling with
  | none => simp [Filing.deferredUntil, hr] at h
  | some d =>
    by_cases hd : f.filed ≤ d ∧ d ≤ latestEnd f.filed f.priority
    · simp [Filing.deferredUntil, hr, hd] at h
      exact h ▸ hd.2
    · simp [Filing.deferredUntil, hr, hd] at h

/-- Art. 30(4) to (6): national publication procedure and the facts particular to that
    procedure, as of assessment. In the ordinary procedure, surrender means a request
    submitted before publication. In the optional procedure, fee-as-request means that
    national law provides for a publication fee and treats receipt as a holder request. -/
inductive Procedure where
  | ordinary (surrenderRequested : Bool := false)
  | onRequest (feeCountsAsRequest : Bool) (feeReceived : Bool)
  deriving Repr

/-- Art. 30(4) to (6): what the office must do about the design itself. -/
inductive PublicationAction where
  | deferred
  | publish
  | preventedBySurrender
  | awaitingHolderRequest
  deriving DecidableEq, Repr

/-- Art. 30(2), (4) and (6): access to the representation and application file. A national
    safeguard is assessed for this person and the particular material requested. When the
    paragraph 6 option displaces paragraph 4, publication of the design alone does not
    settle public access to the entire application file. -/
inductive Inspection where
  | restricted
  | underNationalSafeguard
  | allEntriesAndFilePublic
  | nationalProcedure
  deriving DecidableEq, Repr

/-- Art. 30(1) to (6): a deferred registration carries a separate duty to publish a mention
    of deferment (paragraph 3) in each procedure, even while the design itself is withheld. -/
inductive Assessment where
  | outsideImplementation
  | notYetFiled
  | noDefermentEstablished
  | notYetRegistered
  | mentionRequired (action : PublicationAction) (inspection : Inspection)
  deriving DecidableEq, Repr

/-- Art. 30(1) to (6) and Art. 36(1): duties on a new filing as of the given date.
    `holderPublicationDate` is the release date specified in an effective request by the
    holder already made by then. In the paragraph 6 procedure, fee receipt, if deemed a
    request, means an effective request for publication now. Competing, withdrawn or
    disputed instructions and a surrender already registered are resolved before assessment.
    A paragraph 5 surrender only determines publication, not access after the deferment ends. -/
def assess (f : Filing) (asOf : Date) (procedure : Procedure)
    (holderPublicationDate : Option Date := none) (nationalSafeguardAllowsAccess : Bool := false)
    (implementationFrom : Date := transposition2823) : Assessment := Id.run do
  if f.filed < implementationFrom then return .outsideImplementation
  if asOf < f.filed then return .notYetFiled
  let some finish := f.deferredUntil | return .noDefermentEstablished
  unless f.registered.any (· ≤ asOf) do return .notYetRegistered
  let holderWantsRelease := holderPublicationDate.any (· ≤ asOf)
  let expired := decide (finish ≤ asOf)
  let currentAccess : Inspection :=
    if nationalSafeguardAllowsAccess then .underNationalSafeguard else .restricted
  match procedure with
  | .ordinary true =>
    return .mentionRequired .preventedBySurrender (if expired then .nationalProcedure else currentAccess)
  | .ordinary false =>
    if expired || holderWantsRelease then return .mentionRequired .publish .allEntriesAndFilePublic
    return .mentionRequired .deferred currentAccess
  | .onRequest counts received =>
    if holderWantsRelease || (counts && received) then return .mentionRequired .publish .nationalProcedure
    if expired then return .mentionRequired .awaitingHolderRequest .nationalProcedure
    return .mentionRequired .deferred currentAccess

/-- Art. 30(6): without a holder request or a qualifying fee receipt, the request-only
    procedure cannot trigger publication, even after expiry of the deferment. -/
theorem no_request_no_publication (f : Filing) (asOf : Date) (feeCounts : Bool)
    (access : Inspection) :
    assess f asOf (.onRequest feeCounts false) ≠ .mentionRequired .publish access := by
  simp [assess]
  repeat' first | split | simp_all

end EuLaw.IP.Designs.Publication
