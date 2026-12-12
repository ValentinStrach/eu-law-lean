import EuLawLean.Competition.ForeignSubsidies

/-!
# Commission Implementing Regulation (EU) 2023/1441: foreign subsidy filings

Sources: [original act](https://eur-lex.europa.eu/eli/reg_impl/2023/1441/oj/eng),
[CELLAR consolidation of 27 October 2023](https://eur-lex.europa.eu/eli/reg_impl/2023/1441/2023-10-27/eng)
and [Implementing Regulation 2023/2414](https://eur-lex.europa.eu/eli/reg_impl/2023/2414/oj/eng),
Art. 1(2), which corrected the reporting bands in Annex II, Table 1, note (***).
See also [Regulation 2022/2560](https://eur-lex.europa.eu/eli/reg/2022/2560/2022-12-23/eng),
Arts. 29(4) and 30(4), on incomplete procurement notifications and reopening.
Corrigendum 32023R1441R(01) concerns the Polish text.

The underlying concentration and tender thresholds, exemptions, notification obligation and
applicable review lengths remain those of `ForeignSubsidies` (Regulation 2022/2560).
Here the Commission's receipt, completion of an initially deficient filing, subsequent reportable
information and rejection for lack of clarification determine whether and when review can start.
Dates are Gregorian day numbers. Supply the published Commission holidays for the case.
The rules presuppose a proceeding within the temporal scope of the underlying legislation.
The corrected ranges apply from 27 October 2023.

The module covers selected filing, transmission and time rules. Assessment of the substance,
Commission notices, form fields beyond the cited Table 1 ranges, language, waivers, commitments,
investigations, access to the file, confidentiality and physical delivery are outside its scope.
-/

namespace EuLaw.Competition.ForeignSubsidyFilings

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (isWorkingDay nextWorkingDay)
open EuLaw.Competition.MergerProcedure (addWorkingDays)
open EuLaw.Competition.ForeignSubsidies (ConcCase PPReview Submission regularisationDeadline)

/-- Art. 21(1)-(2) and Art. 22: a working-day period runs from the working day following
the triggering event. A deadline set by the Commission as a particular calendar date has
its own rule. All results denote the end of the returned day. -/
inductive TimeLimit where
  | workingDays (event : Date) (count : Nat)
  | fixedByCommission (date : Date)
  deriving Repr

/-- Art. 22(1)-(2): end of the last working day for a working-day period, or end of the
specified calendar date when fixed as such. Supply positive statutory working-day periods. -/
def TimeLimit.lastDay (hol : List Date) : TimeLimit → Nat
  | .workingDays event count => addWorkingDays hol event.toDays count
  | .fixedByCommission date => date.toDays

section Transmission

/-- Art. 25(4): what the acknowledgement establishes about receipt on the day of dispatch.
Opening hours are those published by DG Competition for that day. -/
inductive ReceiptTimestamp where
  | beforeOrDuringHours
  | afterHours
  | sameDayUnconfirmed
  deriving DecidableEq, Repr

/-- Art. 25(4)-(5): incoming electronic transmission in a concentration proceeding.
The timestamp and dispatch facts describe the same transmission. A defect means that all or
part of the file is unusable, poses an electronic threat, or has an unverifiable signature. -/
structure ElectronicDelivery where
  sent : Date
  sentAfterHours : Bool
  timestamp : ReceiptTimestamp
  defective : Bool := false
  deriving Repr

/-- Art. 25(4)-(5): established deemed day of receipt for the Annex I notification form or an
accompanying or subsequent document. On a working day the special closing time applies only
to the form. If the statutory facts do not establish a receipt day, the result is `none`. -/
def ElectronicDelivery.receipt (d : ElectronicDelivery) (hol : List Date) (annexIForm : Bool) :
    Option Nat :=
  if d.defective then none
  else if !isWorkingDay hol d.sent.toDays || (annexIForm && d.sentAfterHours) then
    some (nextWorkingDay hol (d.sent.toDays + 1))
  else if d.timestamp == .beforeOrDuringHours ||
      (!annexIForm && d.timestamp == .afterHours) then some d.sent.toDays
  else none

/-- Art. 25(5): an unusable electronic filing cannot acquire a deemed receipt day even if a
same-day acknowledgement exists. -/
theorem defective_not_received (d : ElectronicDelivery) (hol : List Date) (form : Bool) :
    ({ d with defective := true } : ElectronicDelivery).receipt hol form = none := by
  simp [ElectronicDelivery.receipt]

/-- Art. 25(2): at least one qualified electronic signature is required where a digitally
submitted concentration document requires a signature. -/
def concentrationSignatureSufficient (signatureRequired hasQES : Bool) : Bool :=
  !signatureRequired || hasQES

/-- Art. 26(2): the procurement notification or declaration must bear signatures from all
obliged notifying parties. An otherwise valid signature need not be qualified. Each ID in
`signedFor` is a party for whom a duly authorised signature was given. A main contractor can
sign once on behalf of several parties; counting physical signatures would give the wrong
result. See also the [Commission's filing guidance](https://single-market-economy.ec.europa.eu/single-market/public-procurement/foreign-subsidies-regulation/guidance-economic-operators_en). -/
def procurementFormDulySigned (obliged signedFor : List Nat) : Bool :=
  obliged.all signedFor.contains

end Transmission

/-- Art. 6(2),(4) and Art. 7(1),(4): an initial deficiency, including incorrect or misleading
information in a notification. For a declaration supply the finding about completeness under
Art. 7(1); Art. 7(4) specifically refers to a notification. -/
inductive InitialInformation where
  | complete
  | incomplete
  | incorrectOrMisleadingNotification
  deriving DecidableEq, Repr

/-- Art. 6(3) and Art. 7(3): facts about information received after a filing. In particular,
`notifiableIfKnown` asks whether the information would have had to be notified had the parties
known or ought to have known it at the relevant submission. -/
structure LaterInformation where
  received : Nat
  relevant : Bool
  notifiableIfKnown : Bool
  couldSignificantlyAffectAssessment : Bool
  commissionElectsNewDate : Bool
  deriving Repr

/-- Art. 6(3) and Art. 7(3): parties must communicate qualifying information without delay;
a significant effect on the assessment is not a condition of the communication duty. -/
def LaterInformation.mustCommunicate (i : LaterInformation) : Bool :=
  i.relevant && i.notifiableIfKnown

/-- Art. 6(3) and Art. 7(3): only a qualifying update which could significantly affect the
assessment and for which the Commission exercises its discretion moves the effective date. -/
def LaterInformation.adjustDate (i : LaterInformation) (original : Nat) : Nat :=
  if i.mustCommunicate && i.couldSignificantlyAffectAssessment && i.commissionElectsNewDate
  then max original i.received else original

/-- Art. 6(3) and Art. 7(3): receipt of reportable material cannot of itself restart the clock. -/
theorem no_election_keeps_date (i : LaterInformation) (d : Nat)
    (h : i.commissionElectsNewDate = false) : i.adjustDate d = d := by
  simp [LaterInformation.adjustDate, h]

/-- Art. 6(1)-(4) and Art. 7(1),(3),(4): record of one filing. Dates are the legally
established Commission receipt dates, not delivery to the contracting authority. The initial
receipt in a digitally transmitted concentration can be obtained from `ElectronicDelivery.receipt`.
`completeCorrection` is receipt of all necessary information; partial replies do not set it. -/
structure Filing where
  initialReceipt : Option Nat
  information : InitialInformation := .complete
  completeCorrection : Option Nat := none
  laterInformation : List LaterInformation := []
  deriving Repr

/-- Art. 6(1)-(4) and Art. 7(1),(3),(4): effect initially, on completion, or on an elected
material update. A purported correction predating the original filing cannot complete it. -/
def Filing.effectiveDate (f : Filing) : Option Nat := do
  let initial ← f.initialReceipt
  let complete ← if f.information == .complete then some initial else
    f.completeCorrection.filter (initial ≤ ·)
  return f.laterInformation.foldl (fun day i => i.adjustDate day) complete

/-- Art. 6(2),(4) and Art. 7(1),(4): no review clock starts on a deficient notification that
has never been completed, even when other information later reaches the Commission. -/
theorem uncorrected_deficiency (f : Filing) (h : f.information ≠ .complete) :
    ({ f with completeCorrection := none } : Filing).effectiveDate = none := by
  cases f with
  | mk receipt information correction later =>
    cases receipt <;> cases information <;> simp_all [Filing.effectiveDate]

/-- Art. 6 and Art. 21(2): feed the established date to the underlying Regulation 2022/2560
Art. 24(1)(a) preliminary review, assuming no suspension of its time limit. -/
def Filing.concentrationPreliminaryEnd (f : Filing) (hol : List Date) : Option Nat :=
  f.effectiveDate.map fun d => ({ receipt := Date.ofDays d } : ConcCase).preliminaryEnd hol

/-- Art. 7(2): the authority or entity requested clarification under the cited procurement
provisions and rejected the tender or request to participate because clarification was not duly
provided. Merely requesting clarification does not cancel the filing. -/
inductive Clarification where
  | noRejection
  | requested
  | rejectedForWantOfClarification
  deriving DecidableEq, Repr

/-- Art. 7(1), referring to Regulation 2022/2560 Art. 29(4). The Commission declares
the tender irregular and asks the purchaser to reject it. Neither decision follows
automatically from a missed deadline. The state records decisions actually taken. -/
inductive CompletionDecision where
  | noneYet | declaredIrregular | rejectedFollowingDecision
  deriving DecidableEq, Repr

/-- Art. 7(1) and Regulation 2022/2560 Art. 29(4). A request by the Commission to
complete the filing. This is separate from clarification requested by the purchaser. -/
structure CompletionRequest where
  communicated : Date
  decision : CompletionDecision := .noneYet
  deriving Repr

/-- Art. 7(1) and Regulation 2022/2560 Art. 29(4). The Commission receives the entire
reply at or before the end of the tenth working day following its request. -/
def CompletionRequest.timely (q : CompletionRequest) (hol : List Date) (f : Filing) : Bool :=
  f.completeCorrection.any fun d =>
    decide (q.communicated.toDays ≤ d) && decide (d ≤ regularisationDeadline hol q.communicated)

/-- Art. 7: one submission at the open tender, request-to-participate or final-tender stage.
Use `Tender.submission` for the ordinary threshold route, or `.notification` for an actual
call-in. The initial and updated multi-stage filings are separate records. -/
structure ProcurementFiling where
  submission : Submission
  filing : Filing
  /-- Art. 5(3): the form itself was transferred by the contracting authority or entity.
  Direct delivery of confidential supporting material is a separate matter. -/
  formForwardedByAuthority : Bool
  clarification : Clarification := .noRejection
  completionRequest : Option CompletionRequest := none
  deriving Repr

/-- Art. 7(1) and Regulation 2022/2560 Art. 29(4). For an incomplete notification,
a missed completion deadline calls for a Commission decision declaring the tender
irregular. The duty and the decisions actually taken are separate. The model tests whether the notification remained incomplete at expiry. -/
def ProcurementFiling.irregularityDecisionDue (p : ProcurementFiling) (hol : List Date)
    (asOf : Nat) : Bool :=
  p.submission == .notification && p.filing.information != .complete &&
    p.formForwardedByAuthority && p.clarification != .rejectedForWantOfClarification &&
    p.completionRequest.any fun q =>
      q.decision == .noneYet && p.filing.initialReceipt.any (· ≤ q.communicated.toDays) &&
        decide (regularisationDeadline hol q.communicated < asOf) && !q.timely hol p.filing

/-- Art. 7(1)-(3). A clarification rejection deems the filing never made. Under
Regulation 2022/2560 Art. 29(4), an outstanding completion request requires a timely
full reply to establish an effective date. A later reply by itself establishes
neither regularisation nor rejection. A tender already declared irregular cannot
start a review because of a later reply. -/
def ProcurementFiling.effectiveDate (p : ProcurementFiling) (hol : List Date) : Option Nat :=
  let completionOk := p.completionRequest.all fun q =>
    q.decision == .noneYet && p.filing.information != .complete &&
      p.filing.initialReceipt.any (· ≤ q.communicated.toDays) && q.timely hol p.filing
  if p.formForwardedByAuthority && p.clarification != .rejectedForWantOfClarification &&
      (p.submission == .notification || p.submission == .declaration) && completionOk
  then p.filing.effectiveDate else none

/-- Art. 7(1) and Regulation 2022/2560 Art. 29(4). Even a subsequent full reply
cannot give an effective review date to a tender already declared irregular. -/
theorem no_revival_after_irregularity (p : ProcurementFiling) (q : CompletionRequest)
    (hol : List Date) (decided : q.decision ≠ .noneYet) :
    ({ p with completionRequest := some q } : ProcurementFiling).effectiveDate hol = none := by
  simp [ProcurementFiling.effectiveDate, decided]

/-- Art. 7(2): rejection for lack of the requested clarification eliminates any original
or updated notification or declaration, whatever its prior completeness. -/
theorem rejected_procurement_has_no_date (p : ProcurementFiling) (hol : List Date) :
    ({ p with clarification := .rejectedForWantOfClarification } : ProcurementFiling).effectiveDate hol
      = none := by
  simp [ProcurementFiling.effectiveDate]

/-- Art. 7 and Regulation 2022/2560 Art. 30(4). A Chapter 4 reopening is a finding
that the Commission exercised its discretion in the circumstances of Art. 30(4).
The filing for a reopened review must be the new notification or new declaration.
Merely receiving a declaration or suspecting an omission does not establish reopening. -/
inductive ProcurementReviewRoute where
  | initial | reopenedUnderArticle30_4
  deriving BEq, Repr

/-- Art. 7(1), Art. 21(2) and Regulation 2022/2560 Art. 30(2),(4). In an open
procedure an ordinary declaration does not trigger the initial notification review.
For a Chapter 4 reopening, calculate from the Commission's receipt of the new filing
subject to Art. 7 effectiveness. Chapter 2 ex officio reviews are separate. -/
def ProcurementFiling.openProcedureDeadline (p : ProcurementFiling) (hol : List Date)
    (r : PPReview) (route : ProcurementReviewRoute := .initial) : Option Nat :=
  if p.submission == .notification || (route == .reopenedUnderArticle30_4 && p.submission == .declaration)
  then (p.effectiveDate hol).map fun d => r.deadline hol (Date.ofDays d)
  else none

/-- Art. 24: during a multi-stage preliminary review under Art. 30(6) of Regulation 2022/2560
the pause starts on the working day following the initial 20 working days. It lasts through
the day the complete updated notification is submitted to the Commission, rolled forward if
necessary. An update filed only with the contracting authority does not end this pause.
The caller supplies the initial notification and the date of complete updated submission. -/
def multiStageSuspendedOn (hol : List Date) (initial : ProcurementFiling)
    (completeUpdatedSubmission : Option Nat) (day : Nat) : Bool :=
  match initial.submission, initial.effectiveDate hol with
  | .notification, some received =>
    let initialEnd := ({} : PPReview).deadline hol (Date.ofDays received)
    let start := nextWorkingDay hol (initialEnd + 1)
    decide (start ≤ day) && completeUpdatedSubmission.all (fun d => decide (day ≤ nextWorkingDay hol d))
  | _, _ => false

/-- Art. 24: once the rolled-forward last day of the suspension has passed, the initial
filing cannot keep the preliminary review suspended under this article. -/
theorem suspension_ends_after_update (hol : List Date) (initial : ProcurementFiling)
    (update day : Nat) (h : nextWorkingDay hol update < day) :
    multiStageSuspendedOn hol initial (some update) day = false := by
  cases hs : initial.submission <;> cases he : initial.effectiveDate hol <;>
    simp [multiStageSuspendedOn, hs, he, Nat.not_le_of_lt h]

/-- Art. 5(1), Annex II, Table 1 note (***), as corrected by 2023/2414: the printed amount
range for one third country on one notifying party's table. -/
inductive ReportingBand where
  | fourToFifty | overFiftyToHundred | overHundredToFiveHundred
  | overFiveHundredToThousand | overThousand
  deriving DecidableEq, Repr

/-- Art. 5(1), Annex II, Table 1, instructions 3, 5 and note (***). Input in euro cents is the
estimated aggregate for this country in the preceding three years under the table's specific
inclusions and exclusions (including the separately reported Art. 5(1) categories where
required). The form calls for a separate table for each notifying party. This band classifies
the table amount after the obligation to notify has been assessed under Regulation 2022/2560. -/
def reportingBand (countryTotalCents : Nat) : Option ReportingBand :=
  if countryTotalCents < 400_000_000 then none
  else if countryTotalCents ≤ 5_000_000_000 then some .fourToFifty
  else if countryTotalCents ≤ 10_000_000_000 then some .overFiftyToHundred
  else if countryTotalCents ≤ 50_000_000_000 then some .overHundredToFiveHundred
  else if countryTotalCents ≤ 100_000_000_000 then some .overFiveHundredToThousand
  else some .overThousand

/-- Art. 5(1), Annex II, Table 1, instruction 3: a country enters the reporting bands exactly
at EUR 4 million of eligible contributions. -/
theorem no_band_iff (cents : Nat) : reportingBand cents = none ↔ cents < 400_000_000 := by
  unfold reportingBand
  split <;> rename_i h
  · simp [h]
  · simp [h]; repeat' split <;> simp_all

/-- Art. 27: the day after publication (OJ L 177 of 12 July 2023). Regulation 2022/2560
Art. 54(4) separately fixes the October start of the prior notification obligations. -/
def inForceOn (d : Date) : Bool := decide (Date.mk 2023 7 13 ≤ d)

end EuLaw.Competition.ForeignSubsidyFilings
