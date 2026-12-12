import EuLawLean.IP.TradeMark

/-!
# Opposition to an EU trade mark application

Commission Delegated Regulation (EU) 2018/625, [OJ of 24 April 2018](https://eur-lex.europa.eu/eli/reg_del/2018/625/oj/eng).
As at 12 December 2026 CELLAR lists the original English text, with corrigenda in Italian and
German. See also [Regulation 2017/1001](https://eur-lex.europa.eu/eli/reg/2017/1001/2025-12-01/eng),
Arts. 8, 46, 47, 95, 101 and 146, and [the Office's opposition guidance](https://www.euipo.europa.eu/en/help-centre/tm/faq-opposition).

This module addresses direct EU applications. Dates are valid civil dates, assessments are
at close of the indicated day and amounts are euro cents. Supply Office closures, including
the applicable mail or electronic service interruptions under Art. 69. Receipts, effective
payment (including the bank-transfer rules), representation and substantive assessments are
findings. For a notice in several parts only translated material available for examination
is entered as satisfying a particular requirement under Art. 5(4). The historical routing
functions identify which procedural rules govern a step; the former rules are not evaluated.
The continued protection requirement follows [C-337/22 P, EUIPO v Nowhere, paras. 111-112](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62022CJ0337)
and [T-551/24, para. 66](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62024TJ0551).
-/

namespace EuLaw.IP.TradeMarkOpposition

open EuLaw.Time
open EuLaw.IP.TradeMark (officeEnd oppositionEnd oppositionAdmissible graceOver oppositionUseShown
  FixedFee Use Conflict precedenceDate)

/-- Art. 82(1). The twentieth day after OJ publication. -/
def entry : Date := (⟨2018, 4, 24⟩ : Date).addDays 20

/-- Arts. 81 and 82(1). Delegated Regulation 2017/1430 was repealed upon entry. -/
def predecessorRepealed (asOf : Date) : Bool := decide (entry ≤ asOf)

/-- Art. 82(2)(a)-(d),(n). Each stage has its own trigger, including in an ongoing case. -/
inductive Step where
  | notice | substantiationAndExamination | suspension | proofRequest | timeLimit
  deriving BEq, Repr

/-- Art. 80 and Art. 82. The dates concern respectively the notice, the commencement
    of the adversarial phase, the suspension, the use request and the setting of a time limit. -/
structure History where
  notice : Date
  adversarial : Date
  suspended : Date
  requestedProof : Date
  limitSet : Date
  deriving Repr

/-- Arts. 80 to 82. Pre-entry assessments are outside this act. In an ongoing case
    the older implementing rules continue for the particular step saved by Art. 82(2). -/
inductive Regime where
  | beforeEntry | formerRules | current | futureStep
  deriving BEq, Repr

/-- Arts. 80, 81 and 82. Repeal of Delegated Regulation 2017/1430 at entry does not
    remove the express transitional protection for the former rules 2868/95 and 216/96. -/
def regimeAt (day event : Date) : Regime :=
  if day < entry then .beforeEntry
  else if day < event then .futureStep
  else if event < (⟨2017, 10, 1⟩ : Date) then .formerRules else .current

/-- Art. 82(2)(a)-(d),(n). Select the trigger for this particular procedural step. -/
def History.regime (h : History) (day : Date) (step : Step) : Regime :=
  regimeAt day (match step with
    | .notice => h.notice | .substantiationAndExamination => h.adversarial
    | .suspension => h.suspended | .proofRequest => h.requestedProof | .timeLimit => h.limitSet)

/-- Art. 2(2)(i). With no restriction the notice challenges all applied-for goods or services. -/
def challengedGoods (application : List Nat) (specified : Option (List Nat)) : List Nat :=
  application.filter (fun g => specified.all (·.contains g))

/-- Art. 5(3)-(5). For one earlier right, the dates when its required identification and
    grounds (Art. 2(2)(b),(c)) and its other applicable particulars (d)-(h) were supplied.
    An identifier represents one earlier right consistently throughout the proceeding. -/
structure NoticeRight where
  id : Nat
  identifiedAndGrounds : Option Date
  otherParticulars : Option Date
  deriving Repr

/-- Art. 5(4), EUTMR Art. 146(7). Where compulsory, an admissibility translation
    is due one month after the end of the opposition period. Partial translations are
    accepted for their translated content only. -/
inductive Translation where
  | notRequired | required (received : Option Date) | incompleteVersion (received : Date)
  deriving Repr

/-- Arts. 2 and 5. The common requirements cover identification of the contested
    application and notice in a language of the Office. Entitlement to rely on each
    right and the content of particulars are classified from the actual notice. -/
structure Notice where
  published : Date
  filed : Date
  feePaid : Option Date
  commonRequirements : Option Date
  rights : List NoticeRight
  translation : Translation := .notRequired
  invitationForOtherDefects : Option Date := none
  deriving Repr

/-- Art. 5(1)-(6). Distinguished from an opposition that fails on substantive grounds.
    The amount returned on non-entry is the opposition fee only if actually paid late. -/
inductive Admission where
  | outsideCurrentRules | awaiting | notEntered (refund : Nat) | inadmissible | inviteCorrection
  | admitted (rights : List Nat)
  deriving BEq, Repr

/-- Arts. 5(2) and 67(1), EUTMR Art. 46(1). The Office holds a premature notice
    and deems it filed on the first day following publication (EUIPO FAQ on opposition). -/
def Notice.filingDay (n : Notice) : Date :=
  if n.published < n.filed then n.filed else n.published.addDays 1

/-- Art. 5. Consider individual rights. A surviving right permits the case to continue;
    other rights still awaiting a cure are reconsidered when the record is updated.
    A late payment means non-entry even if the notice itself was timely. An initial
    translation's date is checked separately from the timely content it translates. -/
def Notice.admission (n : Notice) (closed : List Date) (asOf : Date) : Admission := Id.run do
  let regime := regimeAt asOf n.filingDay
  if regime == .beforeEntry || regime == .formerRules then return .outsideCurrentRules
  let cutoff := oppositionEnd closed n.published
  if asOf.toDays < cutoff || asOf < n.filed then return .awaiting
  let some fee := n.feePaid | return .notEntered 0
  if cutoff < fee.toDays then
    return .notEntered (if fee ≤ asOf then FixedFee.opposition.amount else 0)
  if !oppositionAdmissible closed n.published n.filingDay fee then return .inadmissible
  let translationEnd := officeEnd closed (Date.ofDays cutoff) 1
  let translated := match n.translation with
    | .notRequired => true
    | .required received => received.any (fun d => d ≤ asOf && d.toDays ≤ translationEnd)
    | .incompleteVersion received => received ≤ asOf && received.toDays ≤ translationEnd
  if !translated then return if asOf.toDays < translationEnd then .awaiting else .inadmissible
  let rights := n.rights.filter (fun r => r.identifiedAndGrounds.any (fun d => d.toDays ≤ cutoff))
  if !n.commonRequirements.any (fun d => d.toDays ≤ cutoff) || rights.isEmpty then
    if let .incompleteVersion _ := n.translation then
      if asOf.toDays < translationEnd then return .awaiting
    return .inadmissible
  let cureEnd := n.invitationForOtherDefects.map (fun d => officeEnd closed d 2)
  let eligible := rights.filter (fun r => r.otherParticulars.any
    (fun d => d ≤ asOf && cureEnd.all (d.toDays ≤ ·)))
  if !eligible.isEmpty then return .admitted (eligible.map NoticeRight.id)
  match cureEnd with
  | none => return .inviteCorrection
  | some stop => return if asOf.toDays < stop then .awaiting else .inadmissible

/-- Art. 5(6). For a complete inadmissibility rejection before the Art. 6(1) communication,
    the Office informs the applicant and takes no costs decision. Non-entry is notified too. -/
def notifyApplicant : Admission → Bool
  | .notEntered _ | .inadmissible => true
  | _ => false

/-- Art. 5(6). No costs decision follows a total inadmissibility rejection before
    the communication commencing the cooling-off phase. -/
def noAdmissionCosts (result : Admission) (beforeCommunication : Bool) : Bool :=
  result == .inadmissible && beforeCommunication

/-- Art. 6(1). Receipt of the Office's admissibility communication and the parties'
    separate or joint extension requests. An extension requires the Office's grant. -/
structure Cooling where
  receipt : Date
  opponentRequest : Option Date := none
  applicantRequest : Option Date := none
  extensionGranted : Bool := false
  deriving Repr

/-- Art. 6(1). The Office sets the cooling-off period itself in calendar months. It
    is not a filing deadline (EUIPO Guidelines, Part A, Section 8, restitutio). The
    standard extension runs to 24 months from the same receipt; it adds 22 months.
    These are the dates for the ordinary schedule without a subsequent opt-out. -/
def Cooling.lastDay (c : Cooling) : Nat :=
  let original := (c.receipt.addMonths 2).toDays
  let timely := fun (request : Option Date) => request.any fun d =>
    decide (c.receipt ≤ d ∧ d.toDays ≤ original)
  if c.extensionGranted && timely c.opponentRequest && timely c.applicantRequest
  then (c.receipt.addMonths 24).toDays else original

/-- Art. 6(1). The adversarial phase begins the day after the last cooling-off day.
    Parties may act through the end of that last day. -/
def Cooling.adversarialStart (c : Cooling) : Date :=
  Date.ofDays (c.lastDay + 1)

/-- Art. 7(1). The first day for substantiation follows expiry of cooling-off.
    Two months is the minimum, not a compulsory maximum. See EUIPO Guidelines for
    Examination, Part C, Section 1, 4.2 (two months from the end of cooling-off). -/
def Cooling.earliestSubstantiationEnd (c : Cooling) (closed : List Date) : Nat :=
  officeEnd closed (Date.ofDays c.lastDay) 2

/-- Art. 6(2)-(5). A settlement merely communicated, withdrawal of the contested
    application, and withdrawal of the opposition in response to a partial limitation
    have different consequences for the fee. -/
inductive CoolingEvent where
  | applicationWithdrawn | allContestedGoodsDeleted | settlementCommunicated | parallelRefusal
  | oppositionWithdrawnWithoutRestriction
  | someContestedGoodsDeleted (opponentWithdraws : Bool)
  deriving Repr

/-- Art. 6(2)-(5). Only the specified early closures require no decision on costs.
    For a partial deletion the Office must ask whether and for which goods the opposition
    remains. Outside cooling-off Art. 8(8) governs the continuation or closure. -/
inductive EarlyResult where
  | outsideCooling | inviteOpponent | assessAdmissionAndInviteOpponent | closedNoCosts (refund : Nat)
  deriving BEq, Repr

/-- Art. 6(2)-(5), EUIPO Guidelines, Part C, Section 1, 6.2 and 6.4. A settlement
    producing a withdrawal or restriction is entered under that operative event. -/
def CoolingEvent.result : CoolingEvent → EarlyResult
  | .applicationWithdrawn | .allContestedGoodsDeleted | .someContestedGoodsDeleted true =>
    .closedNoCosts FixedFee.opposition.amount
  | .settlementCommunicated | .parallelRefusal | .oppositionWithdrawnWithoutRestriction =>
    .closedNoCosts 0
  | .someContestedGoodsDeleted false => .inviteOpponent

/-- Art. 6(2)-(5). The narrower case in which the admissibility communication has already
    been received. After cooling-off, Art. 8(8) applies with different costs consequences. -/
def Cooling.event (c : Cooling) (day : Date) (reason : CoolingEvent) : EarlyResult :=
  if day < c.receipt || c.lastDay < day.toDays then .outsideCooling else reason.result

/-- Art. 6(2)-(5), EUIPO Guidelines, Part C, Section 1, 6.2.1.1 and 6.4.2.1.
    In a pending, timely filed and paid opposition, a withdrawal of the contested
    application (or deletion of all contested goods) takes priority over admission:
    refund even if the communication has never been sent. A partial limitation before
    that communication still calls for the admissibility check and a reply, unless
    the opposition is withdrawn because of the limitation. See
    <https://guidelines.euipo.europa.eu/binary/2214311/2000170000#page=75>. -/
def Notice.earlyEvent (n : Notice) (closed : List Date) (cooling : Option Cooling)
    (day : Date) (reason : CoolingEvent) : EarlyResult := Id.run do
  let some fee := n.feePaid | return .outsideCooling
  if day < fee || day < n.filingDay || regimeAt day n.filingDay != .current ||
      !oppositionAdmissible closed n.published n.filingDay fee then return .outsideCooling
  if let some c := cooling then
    if c.receipt ≤ day then return c.event day reason
  match reason with
  | .someContestedGoodsDeleted false => return .assessAdmissionAndInviteOpponent
  | _ => return reason.result

/-- Art. 6(2),(4),(5). A timely paid opposition closes on a complete application
    withdrawal before the admissibility communication, irrespective of its remaining
    formal deficiencies. -/
theorem withdrawal_before_notice (n : Notice) (closed : List Date) (day fee : Date)
    (paid : n.feePaid = some fee) (paidBy : fee ≤ day) (filedBy : n.filingDay ≤ day)
    (current : regimeAt day n.filingDay = .current)
    (timely : oppositionAdmissible closed n.published n.filingDay fee = true) :
    n.earlyEvent closed none day .applicationWithdrawn = .closedNoCosts FixedFee.opposition.amount := by
  have noFutureFee : ¬day < fee := Nat.not_lt.mpr paidBy
  have noFutureNotice : ¬day < n.filingDay := Nat.not_lt.mpr filedBy
  simp [Notice.earlyEvent, CoolingEvent.result, paid, current, timely, noFutureFee, noFutureNotice]
  rfl

/-- Art. 6(1). A one-sided request can never obtain the twenty-four-month extension. -/
theorem one_request_keeps_two_months (c : Cooling)
    (missing : c.applicantRequest = none) : c.lastDay = (c.receipt.addMonths 2).toDays := by
  simp [Cooling.lastDay, missing]

/-- Art. 7(2)-(5). Registration/renewal certificates or applicable national law can
    be provided via a permitted reference to an Office-recognised online source.
    Required translations of those documents have the same deadline as their originals. -/
structure Document where
  supplied : Option Date
  onlineReference : Bool
  recognisedSource : Bool
  inProceedingsLanguage : Bool
  translation : Option Date := none
  deriving Repr

/-- Art. 7(3),(4). For documents to which both provisions apply. Other forms of
    evidence follow the separate translation-on-request rule of 2018/626 Art. 24. -/
def Document.usable (d : Document) (deadline : Date) : Bool :=
  d.supplied.any (· ≤ deadline) && (!d.onlineReference || d.recognisedSource) &&
    (d.inProceedingsLanguage || d.translation.any (· ≤ deadline))

/-- Art. 7(2)(a)(ii). For a registered non-EU earlier mark the official registration
    and, when needed, latest renewal documentation (or equivalent) must show protection
    extending beyond the end of the substantiation period, including an extension. -/
def Document.provesRegistration (d : Document) (protectedThrough deadline : Date) : Bool :=
  d.usable deadline && decide (deadline < protectedThrough)

/-- Art. 8(1),(5),(7) and Art. 10(2),(7). Relevant material may still be insufficient:
    it can support a supplement. Absent or manifestly irrelevant/insufficient evidence
    cannot be the foundation for a new case after the deadline. -/
inductive Weight where
  | missingOrManifestlyDefective | relevantButInsufficient | sufficient
  deriving BEq, Repr

/-- Art. 8(5) and Art. 10(7). The Office's actual exercise of discretion, taking into
    account the stage, prima facie relevance and reasons for lateness. A late submission
    must address the same requirement. See C-621/11 P, New Yorker, paras. 28-33. -/
structure Supplement where
  filed : Date
  sameRequirement : Bool
  admittedByOffice : Bool
  sufficientWithOriginal : Bool
  deriving Repr

/-- Art. 7, Art. 8 and Art. 10. A procedural record for a statutory requirement.
    The timely file aggregates material supplied up to the specified due date, even if
    provided before the Office's invitation. Qualify its weight after translation rules. -/
structure Evidence where
  filed : Option Date := none
  weight : Weight := .missingOrManifestlyDefective
  supplement : Option Supplement := none
  deriving Repr

/-- Art. 8(1) and Art. 10(2). Initial threshold at expiry of the specified period. -/
def Evidence.relevantInTime (e : Evidence) (deadline : Date) : Bool :=
  e.filed.any (· ≤ deadline) && e.weight != .missingOrManifestlyDefective

/-- Art. 8(5) and Art. 10(7). A positive exercise of discretion operates only on a
    supplement to relevant, timely material concerning the same requirement. -/
def Evidence.supplementAdmitted (e : Evidence) (deadline asOf : Date) : Bool :=
  e.relevantInTime deadline && e.supplement.any (fun s =>
    decide (deadline < s.filed ∧ s.filed ≤ asOf) && s.sameRequirement && s.admittedByOffice)

/-- Art. 8(7) and Art. 10(2),(7). Final sufficiency after the evidentiary phase.
    The record here includes only material filed by the date of decision. -/
def Evidence.sufficient (e : Evidence) (deadline asOf : Date) : Bool :=
  e.relevantInTime deadline && (e.weight == .sufficient ||
    (e.supplementAdmitted deadline asOf && e.supplement.any Supplement.sufficientWithOriginal))

/-- Art. 8(1),(5) and Art. 10(2),(7). A late exhibit alone cannot cure the complete
    absence of relevant timely material. -/
theorem no_late_substitute (e : Evidence) (deadline asOf : Date)
    (absent : e.relevantInTime deadline = false) : e.sufficient deadline asOf = false := by
  simp [Evidence.sufficient, absent]

/-- Art. 10(1),(5), EUTMR Art. 47(2),(3). Requests may accompany observations but
    must be unconditional and in a separate document. The Office accepts early requests
    during cooling-off (Guidelines, Part C, Section 1, 5.2). -/
structure ProofRequest where
  filed : Date
  unconditional : Bool
  separateDocument : Bool
  deriving Repr

/-- Art. 10(1). The end date is the one set for the applicant's Art. 8(2) observations. -/
def ProofRequest.inTime (r : ProofRequest) (noticeDate observationsEnd : Date) : Bool :=
  r.unconditional && r.separateDocument && decide (noticeDate ≤ r.filed ∧ r.filed ≤ observationsEnd)

/-- Art. 10(3). Findings on the admissible evidence considered as a whole; each of
    the four dimensions is necessary for genuine use (T-92/09, STRATEGI, para. 43). -/
structure Indications where
  place : Bool
  time : Bool
  extent : Bool
  nature : Bool
  deriving Repr

/-- Art. 10(3). Individual exhibits need not each establish all four dimensions. -/
def Indications.complete (i : Indications) : Bool := i.place && i.time && i.extent && i.nature

/-- Art. 10(2),(3),(6),(7). For one registered earlier good, the qualified original
    and supplementary files and their findings. A sufficient use file establishes place,
    time, extent and nature jointly, or proper reasons for non-use. The Office may require
    a translation of exhibits. Weight reflects compliance with any such requirement. -/
structure GoodsProof where
  earlierGood : Nat
  file : Evidence
  indications : Option Indications := none
  acts : List Use := []
  reasons : Bool := false
  additionalActs : List Use := []
  additionalReasons : Bool := false
  deriving Repr

/-- Art. 10(2),(3),(7), EUTMR Art. 47(2),(3). Only admitted supplementary exhibits
    can show use or justify non-use. Check the five-year window and relevant territory
    with the existing EUTMR model. -/
def GoodsProof.shown (g : GoodsProof) (proofEnd asOf start reference : Date) : Bool :=
  let extra := g.file.supplementAdmitted proofEnd asOf
  let acts := if g.indications.any Indications.complete then
      g.acts ++ (if extra then g.additionalActs else []) else []
  g.file.sufficient proofEnd asOf && oppositionUseShown start reference acts g.earlierGood
    (g.reasons || (extra && g.additionalReasons))

/-- Art. 10(1),(2). A separate use request is assessed for this registered mark. The
    Office must explicitly invite proof and set its deadline. Other rights have no
    registration start and cannot be defeated by an Art. 47(2),(3) use request. -/
structure EarlierCase where
  id : Nat
  substantiation : Evidence
  registrationStart : Option Date := none
  useRequest : Option ProofRequest := none
  proofDeadline : Option Date := none
  proofs : List GoodsProof := []
  /-- First day on which the relied-on right definitively ceased to be protected in the
      relevant territory. A registered expiry under appeal is not necessarily a final loss. -/
  ceasedOn : Option Date := none
  deriving Repr

/-- Art. 10(1) and EUTMR Art. 47(2),(3). Only a mark at least five years old at the
    contested filing/priority date requires proof. For pre-23-March-2016 oppositions the
    historical EUTMR reference was publication; this module takes the applicable date. -/
def EarlierCase.requiresProof (c : EarlierCase) (reference noticeDate observationsEnd : Date) : Bool :=
  c.registrationStart.any (fun s => graceOver s reference) &&
    c.useRequest.any (fun r => r.inTime noticeDate observationsEnd)

/-- Art. 10(2),(3), EUTMR Art. 47(2),(3). A failure affects only the earlier mark and
    goods in question. For genuine use in part of a registered category the identifiers
    represent the legally assessed independent subcategories. -/
def EarlierCase.usableFor (c : EarlierCase) (good : Nat) (reference noticeDate observationsEnd asOf : Date) : Bool :=
  if !c.requiresProof reference noticeDate observationsEnd then true
  else match c.registrationStart, c.proofDeadline with
    | some s, some stop =>
      c.proofs.any fun p => p.earlierGood == good && p.shown stop asOf s reference
    | _, _ => false

/-- Art. 8(7) and EUTMR Art. 47(5). Link an earlier good and contested good. For the
    usual Arts. 8(1),(5) EUTMR comparisons use TradeMark.Conflict.conflicts. Other
    earlier-right grounds can be supplied as an adjudicated finding. -/
inductive RelativeGround where
  | marks (comparison : Conflict)
  | other (established : Bool)
  deriving Repr

/-- Art. 8 and EUTMR Art. 8. Success requires a positive finding on the ground invoked. -/
def RelativeGround.established : RelativeGround → Bool
  | .marks c => c.conflicts
  | .other yes => yes

/-- Art. 8(7), EUTMR Art. 47(5). One argued earlier-right/goods comparison. -/
structure Comparison where
  right : Nat
  earlierGood : Nat
  contestedGood : Nat
  ground : RelativeGround
  deriving Repr

/-- Arts. 5, 8 and 10. The assessment follows the Art. 8(2)-(6) opportunity to be
    heard. An absent reply does not concede the opposition. The reference date is
    the one applicable to the contested application. -/
structure Record where
  notice : Notice
  applicationGoods : List Nat
  specifiedGoods : Option (List Nat) := none
  cases : List EarlierCase
  comparisons : List Comparison
  contestedFiling : Date
  validPriority : Option Date := none
  /-- Actual notified commencement date (also usable after an opt-out or suspension). -/
  adversarialStart : Date
  substantiationEnd : Date
  observationsEnd : Date
  /-- For a pre-cutoff notice only: the admission actually found under the former rules. -/
  formerAdmission : Option Admission := none
  /-- A legally effective event in the pending case, together with the communication if
      issued. After commencement an applicant's withdrawal or restriction must have been
      made in a separate document (Art. 8(8)). After a maintained partial restriction,
      update the contested goods and remove the event. -/
  closureEvent : Option (Date × CoolingEvent) := none
  cooling : Option Cooling := none
  /-- Art. 8 and EUTMR Art. 47(5). The Office chooses to decide on a sufficient
      independent right rather than completing examination of every asserted right. -/
  decideOnSufficientRights : Bool := false
  deriving Repr

/-- Art. 10 and EUTMR Art. 47(2),(3). For oppositions filed since 23 March 2016
    the five-year period precedes the valid priority or filing date. Earlier oppositions
    used the contested publication (EUIPO Guidelines, Part C, Proof of use). -/
def Record.reference (r : Record) : Date :=
  if r.notice.filingDay < (⟨2016, 3, 23⟩ : Date) then r.notice.published
  else Date.ofDays (precedenceDate r.contestedFiling r.validPriority)

/-- Art. 8 and EUTMR Art. 47(5). Refuse only challenged goods for which an admissible,
    substantiated and usable right establishes one of the asserted relative grounds. -/
def Record.refusedGoods (r : Record) (supported : List EarlierCase) (asOf : Date) : List Nat :=
  (challengedGoods r.applicationGoods r.specifiedGoods).filter fun good =>
    r.comparisons.any fun link => link.contestedGood == good && link.ground.established &&
      supported.any (fun c => c.id == link.right &&
        c.usableFor link.earlierGood r.reference r.notice.filingDay r.observationsEnd asOf)

/-- Art. 2(2)(i), Art. 8 and EUTMR Art. 47(5). Even successful proof and a qualifying
    conflict cannot lead to refusal of an unchallenged good or a good outside the application. -/
theorem refusal_within_challenge (r : Record) (supported : List EarlierCase) (day : Date)
    {g : Nat} (h : g ∈ r.refusedGoods supported day) :
    g ∈ r.applicationGoods ∧ r.specifiedGoods.all (·.contains g) = true := by
  exact List.mem_filter.mp (List.mem_filter.mp h).1

/-- Arts. 5, 8 and 10. Separate admissibility, substantive rejection and partial
    refusal of the application. Missing an invitation cannot count as failure of use. -/
inductive Ruling where
  | admission (finding : Admission) | formerProcedure | invalidSchedule | awaitEvidence
  | early (outcome : EarlyResult) | closedAfterCooling | inviteAfterRestriction | closedNoSurvivingRight | rejectAsUnfounded | refuseGoods (goods : List Nat)
  deriving BEq, Repr

/-- Art. 8(1)-(3),(5),(7) and Art. 10. Decide only on admissible and substantiated
    rights, for contested goods linked to an established ground. An all-manifestly-defective
    initial file fails at the end of substantiation without waiting for applicant observations.
    A live right awaiting its proof invitation/period prevents a premature adverse ruling. -/
def Record.decide (r : Record) (closed : List Date) (asOf : Date) : Ruling := Id.run do
  if asOf < entry then return .formerProcedure
  if let some (day, reason) := r.closureEvent then
    if day ≤ asOf && day < r.adversarialStart then
      let outcome := r.notice.earlyEvent closed r.cooling day reason
      if outcome != .outsideCooling then return .early outcome
  let finding := if regimeAt asOf r.notice.filingDay == .formerRules then
      r.formerAdmission.getD .outsideCurrentRules else r.notice.admission closed asOf
  let .admitted ids := finding | return .admission finding
  let phase := regimeAt asOf r.adversarialStart
  if phase == .formerRules then return .formerProcedure
  if let some (day, reason) := r.closureEvent then
    if r.adversarialStart ≤ day && day ≤ asOf then
      -- Art. 8(8) carries forward Art. 6(2),(3), without the early fee refund.
      match reason with
      | .someContestedGoodsDeleted false => return .inviteAfterRestriction
      | _ => return .closedAfterCooling
  let minimumEnd := officeEnd closed (Date.ofDays (r.adversarialStart.toDays - 1)) 2
  if r.substantiationEnd.toDays < minimumEnd || r.observationsEnd < r.substantiationEnd then
    return .invalidSchedule
  -- C-337/22 P, paras. 111-112, and T-551/24, para. 66: loss pending proceedings differs
  -- from failure to substantiate. Every initially admitted right must have ceased for closure.
  let surviving := ids.filter fun id => !(r.cases.any fun c => c.id == id && c.ceasedOn.any (· ≤ asOf))
  if surviving.isEmpty then return .closedNoSurvivingRight
  if asOf < r.substantiationEnd then return .awaitEvidence
  let relevant := r.cases.filter fun c => surviving.contains c.id && c.substantiation.relevantInTime r.substantiationEnd
  if relevant.isEmpty then return .rejectAsUnfounded
  if asOf < r.observationsEnd then return .awaitEvidence
  let supported := relevant.filter fun c => c.substantiation.sufficient r.substantiationEnd asOf
  if supported.any (fun c => c.useRequest.any (fun q => regimeAt asOf q.filed == .formerRules)) then
    return .formerProcedure
  if supported.any (fun c => c.useRequest.any fun q =>
      c.proofDeadline.any (fun d => d < q.filed)) then return .invalidSchedule
  let pending := fun (c : EarlierCase) => c.requiresProof r.reference r.notice.filingDay r.observationsEnd &&
    c.proofDeadline.all (fun d => asOf < d)
  let refused := r.refusedGoods (supported.filter (fun c => !pending c)) asOf
  -- EUIPO Guidelines, Part C, Section 1, 1: a further right need not be examined
  -- if the rights already decided suffice to refuse every contested good. See also
  -- Guidelines Part C, Introduction, 4.2 (procedural economy).
  let contested := challengedGoods r.applicationGoods r.specifiedGoods
  if supported.any pending &&
      (!r.decideOnSufficientRights || contested.isEmpty || contested.any (fun good => !refused.contains good)) then
    return .awaitEvidence
  return if refused.isEmpty then .rejectAsUnfounded else .refuseGoods refused

/-- Art. 9(2)-(4). A distinct opposition suspended in favour of another proceeding
    disposing of the entire contested application is deemed disposed of upon final refusal.
    Only suspension before the adversarial phase gives the suspended opponent half its fee. -/
def parallelRefund (suspended adversarial finalRefusal decisionDay : Date) : Option Nat :=
  if regimeAt decisionDay suspended != .current || decisionDay < finalRefusal || finalRefusal < suspended then none
  else some (if suspended < adversarial then FixedFee.opposition.amount / 2 else 0)

end EuLaw.IP.TradeMarkOpposition
