import EuLawLean.IP.PlantVariety

/-!
# Community plant variety rights: proceedings before the Office

Council Regulation (EC) No 2100/94 (OJ L 227, 1.9.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/2100/oj>), consolidated version of 31 January 2008 (CELLAR
01994R2100-20080131), read on CELLAR on 25 December 2026: Part Four (Arts. 49 to 91). Priority
(Art. 52), the denomination impediments (Art. 63(3), (4)), the decisions subject to appeal
(Art. 67) and the time limits for appeal (Art. 69) are in `PlantVariety.lean` and reused here.

## Assumptions

* Periods in weeks, months and years are computed under Regulation (EEC, Euratom) No 1182/71, the
  list `closed` being the days on which the Office is closed, as in `PlantVariety.lean`.
* Findings of the examination, legitimate interest, due care and good faith are Boolean inputs.
* Art. 59(4)(b) and Art. 60: the event is the publication, the withdrawal, or the day on which
  the refusal becomes final.
* Art. 80(2): "within two months after the cause of non-compliance when the time limit has ceased
  to operate" is read as two months from the removal of the cause.
* Art. 84(3): "begins to run again immediately" is read as a new period of four years from the
  request, within the ceiling of six years after the end of the calendar year.
* References to the Court of Justice are kept as in the text; the implementing rules
  (Commission Regulation (EC) No 874/2009) and the fees regulation are outside the module.
-/

namespace EuLaw.IP.PlantVariety.Procedure

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## The application (Arts. 49 to 52) -/

/-- Art. 49(1): where the application is filed. -/
inductive FilingPlace where
  /-- (a) At the Office directly. -/
  | office
  /-- (b) At a sub-office or entrusted national agency (Art. 30(4)). `informedOffice` is the date
      on which the applicant's information was forwarded to the Office, `reachedOffice` the date
      on which the application itself reached it. -/
  | subOfficeOrAgency (informedOffice reachedOffice : Option Date)
  deriving DecidableEq, Repr

/-- `d` is known and not after the last day `e`. -/
def byDay (d : Option Date) (e : Nat) : Bool :=
  match d with
  | some x => decide (x.toDays ≤ e)
  | none => false

/-- Art. 49(1): the filing is effective: directly at the Office; otherwise the applicant informs
    the Office within two weeks, an omission being harmless if the application reaches the Office
    within one month after filing. -/
def filingEffective (closed : List Date) (filed : Date) : FilingPlace → Bool
  | .office => true
  | .subOfficeOrAgency informed reached =>
    byDay informed (periodEnd closed filed (.weeks 2)) ||
    byDay reached (periodEnd closed filed (.months 1))

/-- Art. 49(2): last day for the national agency to forward the application. -/
def forwardingEnd (closed : List Date) (filed : Date) : Nat := periodEnd closed filed (.weeks 2)

/-- Art. 49(2): a fee of the national agency is lawful up to its administrative costs. -/
def agencyFeeOk (feeCents costCents : Nat) : Bool := decide (feeCents ≤ costCents)

/-- Art. 49(1): silence of both applicant and agency makes the filing ineffective. -/
theorem no_information_ineffective (c : List Date) (f : Date) :
    filingEffective c f (.subOfficeOrAgency none none) = false := rfl

/-- Art. 50(1): the minimum elements of an application, points (a) to (j). -/
inductive ApplicationElement where
  | requestForGrant            -- (a)
  | botanicalTaxon             -- (b)
  | applicantIdentity          -- (c)
  | breederAndAssurance        -- (d)
  | provisionalDesignation     -- (e)
  | technicalDescription       -- (f)
  | geographicOrigin           -- (g)
  | representativeCredentials  -- (h)
  | previousCommercialisation  -- (i)
  | otherApplications          -- (j)
  deriving DecidableEq, Repr

/-- Art. 50(1)(a) to (j): all the elements. -/
def ApplicationElement.all : List ApplicationElement :=
  [.requestForGrant, .botanicalTaxon, .applicantIdentity, .breederAndAssurance,
   .provisionalDesignation, .technicalDescription, .geographicOrigin, .representativeCredentials,
   .previousCommercialisation, .otherApplications]

/-- Arts. 50 and 51: an application as received. -/
structure Application where
  /-- Art. 49(1): filing date and place. -/
  filed : Date
  place : FilingPlace := .office
  /-- Art. 50(1): elements present (credentials count as present when there is no
      representative). -/
  elements : List ApplicationElement
  /-- Art. 50(1)(d): the applicant is the only breeder, or gives evidence of the title. -/
  titleShown : Bool := true
  /-- Art. 50(2): the further conditions of the implementing rules are met. -/
  implementingRulesMet : Bool := true
  /-- Art. 50(3): a variety denomination is proposed (it may come later). -/
  denominationProposed : Bool := true
  /-- Arts. 51, 53(1)(d): the fees are paid within the time limit specified by the Office. -/
  feesPaid : Bool := true
  deriving DecidableEq, Repr

/-- Art. 50(1): the application has the minimum content. -/
def Application.minimumContent (a : Application) : Bool :=
  ApplicationElement.all.all a.elements.contains && a.titleShown

/-- Art. 51: the date of application: the date of receipt of a valid application complying with
    Art. 50(1), the fees being paid in time. -/
def Application.dateOfApplication (closed : List Date) (a : Application) : Option Date :=
  if filingEffective closed a.filed a.place && a.minimumContent && a.feesPaid
  then some a.filed else none

/-- Art. 51: without the fees there is no date of application. -/
theorem no_fee_no_date (c : List Date) (a : Application) (h : a.feesPaid = false) :
    a.dateOfApplication c = none := by
  simp [Application.dateOfApplication, h]

/-- Art. 52(1): the ranking of two applications: by date, then by order of receipt on the same
    day when it can be established; otherwise the same priority (`.eq`). -/
def ranking (d1 d2 : Date) (receiptOrder : Option Ordering) : Ordering :=
  if d1 < d2 then .lt else if d2 < d1 then .gt else receiptOrder.getD .eq

/-- Art. 52(1): same day and unknown order give the same priority. -/
theorem same_day_unknown_order (d : Date) : ranking d d none = .eq := by
  have h : ¬ d < d := fun h => Nat.lt_irrefl d.toDays h
  simp [ranking, h]

/-- Art. 52(1): the order of receipt never displaces an earlier date. -/
theorem earlier_date_first (d1 d2 : Date) (o : Option Ordering) (h : d1 < d2) :
    ranking d1 d2 o = .lt := by simp [ranking, h]

/-- Art. 52(2), (4): the State of the earlier application: a Member State or UPOV member, or any
    other State, since Regulation 15/2008. -/
inductive EarlierState where
  | memberState | upovMember | otherState
  deriving DecidableEq, Repr

/-- Art. 52(4): the priority rules cover every State. -/
def EarlierState.givesPriority (_s : EarlierState) : Bool := true

/-- Art. 52(5): the Office may require a translation of the earlier application if it was not made
    in an official language. -/
def translationMayBeRequired (inOfficialLanguage : Bool) : Bool := !inOfficialLanguage

/-- Art. 52(5): the priority claim after the translation request: it stands if it is valid and
    any translation required has been supplied. -/
def priorityStands (closed : List Date) (app : Date) (c : PriorityClaim)
    (inOfficialLanguage translationRequested translationSupplied : Bool) : Bool :=
  c.valid closed app &&
  (!(translationRequested && translationMayBeRequired inOfficialLanguage) || translationSupplied)

/-! ## Examination (Arts. 53 to 58) -/

/-- Art. 53: the outcome of the formal examination. -/
inductive FormalOutcome where
  | inOrder
  /-- Art. 53(2): the applicant may correct the deficiencies. -/
  | opportunityToCorrect
  /-- Art. 53(3): no date of application; the applicant is informed. -/
  | applicantInformed
  /-- Art. 53(3): where informing the applicant is not possible, publication (Art. 89). -/
  | informationPublished
  deriving DecidableEq, Repr

/-- Art. 53(1) to (3): the formal examination. `priorityOk` is point (c): the claim, if any,
    complies with Art. 52(2), (4) and (5). -/
def formalExamination (closed : List Date) (a : Application) (priorityOk canInform : Bool) :
    FormalOutcome :=
  match a.dateOfApplication closed with
  | none => if canInform then .applicantInformed else .informationPublished
  | some _ =>
    if a.implementingRulesMet && a.denominationProposed && priorityOk then .inOrder
    else .opportunityToCorrect

/-- Art. 53(3): an application without a date of application is never merely corrected under
    Art. 53(2). -/
theorem no_date_no_correction (c : List Date) (a : Application) (p i : Bool)
    (h : a.dateOfApplication c = none) : formalExamination c a p i ≠ .opportunityToCorrect := by
  cases i <;> simp [formalExamination, h]

/-- Art. 54(1): the findings of the substantive examination. -/
structure SubstantiveFindings where
  /-- Art. 5: the object may be a variety. -/
  isVariety : Bool
  /-- Art. 10: new. -/
  new : Bool
  /-- Art. 12: the applicant is entitled to file. -/
  applicantMayFile : Bool
  /-- Art. 82: a procedural representative where required. -/
  representativeOk : Bool
  /-- Art. 54(2): entitlement vested in the applicant (or applicants after a change). -/
  entitlement : Bool
  deriving DecidableEq, Repr

/-- Art. 54(1), (2): no impediment is found. -/
def SubstantiveFindings.ok (f : SubstantiveFindings) : Bool :=
  f.isVariety && f.new && f.applicantMayFile && f.representativeOk && f.entitlement

/-- Art. 54(2): the first applicant is deemed entitled, unless before the decision the Office is
    aware, or a final judgment on Art. 98(4) shows, that entitlement is not solely his. -/
def firstApplicantDeemedEntitled (officeAware finalJudgmentAgainst : Bool) : Bool :=
  !officeAware && !finalJudgmentAgainst

/-- Art. 55(1), (2): who carries out the technical examination. -/
inductive Examiner where
  /-- Art. 55(1): a competent office of a Member State entrusted by the Administrative
      Council. -/
  | examinationOffice
  /-- Art. 55(2): another agency or a sub-office, with the consent of the Administrative
      Council. -/
  | otherAgencyOrSubOffice
  | none
  deriving DecidableEq, Repr

/-- Art. 55(1), (2): the examiner, once Arts. 53 and 54 show no impediment. -/
def examiner (noImpediment officeAvailable councilConsent : Bool) : Examiner :=
  if !noImpediment then .none
  else if officeAvailable then .examinationOffice
  else if councilConsent then .otherAgencyOrSubOffice else .none

/-- Art. 55(3), (4): what the Office sends and determines. -/
def officeDirections : List String :=
  ["copies of the application", "when, where, quantity and quality of the material",
   "reference samples"]

/-- Art. 55(5): last day for the material and documents where priority is claimed: two years from
    the date of application, unless the earlier application was withdrawn or refused before and
    the Office specified a time limit. -/
def materialEnd (closed : List Date) (app : Date) (officeLimitAfterLoss : Option Date) : Nat :=
  match officeLimitAfterLoss with
  | some l => l.toDays
  | none => periodEnd closed app (.years 2)

/-- Art. 56(1) to (3): the technical examination is properly conducted: growing the variety or
    other investigations (unless arranged otherwise), under the test guidelines and the
    instructions of the Office; other qualified bodies only with the approval of the Office. -/
def examinationProper (grownOrInvestigated otherArrangement guidelinesFollowed
    otherBodies officeApproval : Bool) : Bool :=
  (grownOrInvestigated || otherArrangement) && guidelinesFollowed && (!otherBodies || officeApproval)

/-- Art. 56(4) to (6): the examination begins in time: no later than for a national application
    filed when the Office's request was received (or, in the case of Art. 55(5), when the
    material and documents were there), unless the Office, or the Administrative Council for
    vines and trees, provided otherwise. -/
def examinationBeginsInTime (begun nationalStart : Date) (otherwiseProvided : Option Date) : Bool :=
  decide (begun ≤ otherwiseProvided.getD nationalStart)

/-- Art. 57: the stages after the growing trials. -/
structure ReportStage where
  /-- Art. 57(1): requested by the Office, or results considered adequate. -/
  requestedOrAdequate : Bool
  /-- Art. 57(1): Arts. 7 to 9 are found to be complied with. -/
  dusFound : Bool
  /-- Art. 57(2): communicated to the applicant, who could comment. -/
  applicantHeard : Bool
  /-- Art. 57(3): a sufficient basis for a decision. -/
  sufficient : Bool
  deriving DecidableEq, Repr

/-- Art. 57(1): what the Examination Office sends. -/
def ReportStage.documents (r : ReportStage) : List String :=
  if !r.requestedOrAdequate then []
  else if r.dusFound then ["examination report", "description of the variety"]
  else ["examination report"]

/-- Art. 57(2), (3): the next step of the Office. -/
inductive NextStep where
  | hearApplicant | complementaryExamination | decide
  deriving DecidableEq, Repr

/-- Art. 57(2), (3): hear the applicant, then order a complementary examination if the report is
    insufficient, or decide. -/
def ReportStage.next (r : ReportStage) : NextStep :=
  if !r.applicantHeard then .hearApplicant
  else if !r.sufficient then .complementaryExamination else .decide

/-- Art. 57(4): use of the results by an Examination Office needs the approval of the Office,
    which has the exclusive right of disposal. -/
def mayUseResults (officeApproval : Bool) : Bool := officeApproval

/-- Art. 58: who pays the Examination Office's fee: the Office. The applicant pays the Office the
    fees of Art. 83. -/
def examinationFeePayer : String := "Office"

/-! ## Objections, refusal, grant (Arts. 59 to 62) -/

/-- Art. 59(3): the only grounds of objection. -/
inductive ObjectionGround where
  /-- (a) Arts. 7 to 11 are not complied with. -/
  | conditionsNotMet
  /-- (b) Impediment to the denomination (Art. 63(3), (4)). -/
  | denomination
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 59(1), (3), (4): the written objection, by any person, is admissible: (a) at any time
    after the application and before the decision; (b) within three months of the publication of
    the proposed denomination. -/
def objectionAdmissible (closed : List Date) (g : ObjectionGround) (written : Bool)
    (lodged application : Date) (decision : Option Date) (denominationPublished : Date) : Bool :=
  written && match g with
  | .conditionsNotMet => decide (application ≤ lodged) &&
      (match decision with | some x => decide (lodged < x) | none => true)
  | .denomination => decide (lodged.toDays ≤ periodEnd closed denominationPublished (.months 3))
  | .other => false

/-- Art. 59(3): no other contention is admissible, however early. -/
theorem other_grounds_inadmissible (c : List Date) (w : Bool) (l a p : Date) (x : Option Date) :
    objectionAdmissible c .other w l a x p = false := by
  simp [objectionAdmissible]

/-- Art. 59(2): the objectors are parties and have access to the documents, results and
    description included. -/
def partiesToGrant (applicants objectors : List Nat) : List Nat := applicants ++ objectors

/-- Art. 59(5): the decision on an objection may be taken with the decision of Art. 61, 62
    or 63. -/
def mayDecideTogether (b : DecisionBasis) : Bool :=
  b == .refusal || b == .grant || b == .denomination

/-- Art. 60: the date of application of an objector who files his own application within one month
    after his Art. 11 objection led to the withdrawal or final refusal of the first one. -/
def objectorDate (closed : List Date) (firstApplication ended own : Date)
    (art11Objection requested : Bool) : Date :=
  if art11Objection && requested && decide (own.toDays ≤ periodEnd closed ended (.months 1))
  then firstApplication else own

/-- Art. 60: the objector must ask for the earlier date. -/
theorem objectorDate_on_request (c : List Date) (f e o : Date) (b : Bool) :
    objectorDate c f e o b false = o := by simp [objectorDate]

/-- Arts. 53 to 57, 61: the state of the file when the Office decides. -/
structure FileState where
  /-- Art. 61(1)(a): deficiencies left uncorrected within the time limit. -/
  deficienciesUncorrected : Bool := false
  /-- Art. 61(1)(b): material or documents (Art. 55(4), (5)) not submitted in time. -/
  materialNotSubmitted : Bool := false
  /-- Art. 61(1)(b): the Office consented to non-submission. -/
  nonSubmissionAccepted : Bool := false
  /-- Art. 61(1)(c): the findings on the denomination proposed, if one was. -/
  denomination : Option DenominationFindings := some {}
  /-- Art. 61(2)(a): the substantive findings of Art. 54. -/
  substantive : SubstantiveFindings
  /-- Art. 61(2)(b): distinct, uniform and stable according to the reports. -/
  dus : Bool
  /-- Art. 62: an objection is well founded. -/
  objectionFounded : Bool := false
  /-- Art. 62: the findings are sufficient to decide. -/
  sufficientFindings : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 61(1)(c), 63(1), (2): a suitable denomination has been proposed; the Office then
    approves it on the grant. -/
def FileState.denominationOk (s : FileState) : Bool :=
  match s.denomination with
  | some f => f.suitable
  | none => false

/-- Art. 61(1), (2): the application must be refused. -/
def FileState.mustRefuse (s : FileState) : Bool :=
  s.deficienciesUncorrected || (s.materialNotSubmitted && !s.nonSubmissionAccepted) ||
  !s.denominationOk || !s.substantive.ok || !s.dus

/-- Art. 62: the right must be granted, with an official description of the variety. -/
def FileState.mustGrant (s : FileState) : Bool :=
  s.sufficientFindings && !s.mustRefuse && !s.objectionFounded

/-- Arts. 61 and 62: refusal and grant exclude each other. -/
theorem refuse_xor_grant (s : FileState) (h : s.mustRefuse = true) : s.mustGrant = false := by
  simp [FileState.mustGrant, h]

/-- Arts. 61(1)(c) and 63: no grant without a suitable denomination. -/
theorem no_grant_without_denomination (s : FileState) (h : s.denomination = none) :
    s.mustGrant = false := by
  simp [FileState.mustGrant, FileState.mustRefuse, FileState.denominationOk, h]

/-- Art. 63(5): two species are "closely related" for Art. 63(3)(c) when the Office has published
    them as such; `classes` are the published classes. -/
def closelyRelated (classes : List (List Nat)) (a b : Nat) : Bool :=
  a == b || classes.any fun c => c.contains a && c.contains b

/-! ## Maintenance and amendment (Arts. 64 to 66) -/

/-- Art. 64: the duties of the holder during the technical verification, carried out under
    Arts. 55 and 56. -/
structure VerificationDuties where
  /-- Information necessary to assess the continuing existence unaltered. -/
  informationGiven : Bool
  /-- Material submitted as instructed. -/
  materialSubmitted : Bool
  /-- Checks on the measures of maintenance permitted. -/
  checksPermitted : Bool
  deriving DecidableEq, Repr

/-- Art. 64(3): the holder has cooperated. -/
def VerificationDuties.fulfilled (v : VerificationDuties) : Bool :=
  v.informationGiven && v.materialSubmitted && v.checksPermitted

/-- Art. 65(1): a report is due at the request of the Office, or if the variety is found not to be
    uniform or stable. -/
def verificationReportDue (requested uniform stable : Bool) : Bool :=
  requested || !uniform || !stable

/-- Art. 65(2): the holder is informed and heard if there are deficiencies. -/
def holderHeard (uniform stable : Bool) : Bool := !uniform || !stable

/-- Art. 65: whenever the holder must be heard, a report was due. -/
theorem heard_imp_report (r u s : Bool) (h : holderHeard u s = true) :
    verificationReportDue r u s = true := by
  cases r <;> cases u <;> cases s <;> simp_all [holderHeard, verificationReportDue]

/-- Art. 66(1): the denomination must be amended: it no longer satisfies Art. 63 and, where the
    impediment is a prior right of a third party, the holder agrees or a final judgment prohibits
    the use of the denomination. -/
def mustAmendDenomination (f : DenominationFindings) (holderAgrees useProhibited : Bool) : Bool :=
  !f.suitable && (!f.priorRight || holderAgrees || useProhibited ||
    !({ f with priorRight := false } : DenominationFindings).suitable)

/-- Art. 66(1): a prior right alone, with neither agreement nor judgment, is not enough. -/
theorem prior_right_alone : mustAmendDenomination { priorRight := true } false false = false := by
  decide

/-- Art. 66(2), (3): the amended denomination: proposed by the holder, suitable, and open to
    objections on the ground of Art. 59(3)(b) only. -/
def amendedDenominationOk (proposed : DenominationFindings) : Bool := proposed.suitable

/-- Art. 66(3): the ground of objection available. -/
def amendmentObjection (g : ObjectionGround) : Bool := g == .denomination

/-! ## Appeals (Arts. 67 to 74) -/

/-- Art. 67(4): a decision which does not end the proceedings for a party may be appealed only with
    the final decision, unless it provides for separate appeal. -/
def separatelyAppealable (b : DecisionBasis) (directAction endsProceedings separateAppeal : Bool) :
    Bool :=
  b.appealable directAction && (endsProceedings || separateAppeal)

/-- Art. 68: a person may appeal against a decision addressed to it, or of direct and individual
    concern to it, if represented as Art. 82 requires. -/
def mayAppeal (addressee directIndividualConcern representativeOk : Bool) : Bool :=
  representativeOk && (addressee || directIndividualConcern)

/-- Art. 68: the Office is always a party to the appeal; the other parties to proceedings may
    be. -/
def partyToAppeal (isOffice partyBelow wishes : Bool) : Bool := isOffice || (partyBelow && wishes)

/-- Art. 70(1): interlocutory revision: the body which took the decision considers the appeal
    admissible and well founded, and no other party opposes the appellant. -/
def mustRectify (admissible wellFounded opposedByOtherParty : Bool) : Bool :=
  admissible && wellFounded && !opposedByOtherParty

/-- Art. 70(2): last day for the rectification, one month after receipt of the statement of
    grounds; afterwards the appeal is remitted to the Board. -/
def rectificationEnd (closed : List Date) (groundsReceived : Date) : Nat :=
  periodEnd closed groundsReceived (.months 1)

/-- Art. 70(2): the appeal goes to the Board of Appeal. -/
def remittedToBoard (closed : List Date) (groundsReceived today : Date) (rectified : Bool) : Bool :=
  !rectified && decide (rectificationEnd closed groundsReceived < today.toDays)

/-- Arts. 71(1), 72: what the Board does. -/
inductive BoardDecision where
  | rejectInadmissible
  | dismiss
  /-- Art. 72: the Board exercises the powers of the Office. -/
  | decideItself
  /-- Art. 72: the case goes back to the competent body. -/
  | remit
  deriving DecidableEq, Repr

/-- Arts. 71(1) and 72: the decision on the appeal. -/
def boardDecision (admissible wellFounded chooseRemittal : Bool) : BoardDecision :=
  if !admissible then .rejectInadmissible
  else if !wellFounded then .dismiss
  else if chooseRemittal then .remit else .decideItself

/-- Art. 71(2): the parties may always make oral representations, and are invited to file
    observations as often as necessary. -/
def oralRepresentationsAllowed (partyToTheAppeal : Bool) : Bool := partyToTheAppeal

/-- Art. 72: after a remittal, the body is bound by the ratio decidendi as far as the facts are the
    same. -/
def boundByRatio (d : BoardDecision) (sameFacts : Bool) : Bool := d == .remit && sameFacts

/-- Art. 73(2): the grounds of an action before the Court of Justice. -/
inductive ActionGround where
  | lackOfCompetence
  | essentialProceduralRequirement
  | infringementOfLaw
  | misuseOfPower
  deriving DecidableEq, Repr

/-- Art. 73(1), (2), (4), (5): the action is admissible: at least one ground, brought by a party to
    the appeal which was unsuccessful in whole or in part, within two months of service. -/
def actionAdmissible (closed : List Date) (grounds : List ActionGround)
    (partyToTheAppeal unsuccessfulInPart : Bool) (service brought : Date) : Bool :=
  !grounds.isEmpty && partyToTheAppeal && unsuccessfulInPart &&
  decide (brought.toDays ≤ periodEnd closed service (.months 2))

/-- Art. 73(4): a wholly successful party has no action. -/
theorem winner_has_no_action (c : List Date) (g : List ActionGround) (p : Bool) (s b : Date) :
    actionAdmissible c g p false s b = false := by simp [actionAdmissible]

/-- Art. 73(3): the powers of the Court; Art. 73(6): the Office complies with the judgment. -/
inductive CourtPower where
  | annul | alter
  deriving DecidableEq, Repr

/-- Art. 74(1): direct actions lie only against decisions under Arts. 29 and 100(2); Art. 73
    applies by analogy (Art. 74(2)). -/
def directActionPossible (b : DecisionBasis) : Bool := b == .compulsoryLicence || b == .art100_2

/-- Arts. 67(3) and 74: for each such decision, direct action and appeal are alternatives. -/
theorem direct_action_or_appeal (b : DecisionBasis) (h : directActionPossible b = true) :
    b.appealable true = false ∧ b.appealable false = true := by
  cases b <;> simp_all [directActionPossible, DecisionBasis.appealable]

/-! ## Conduct of proceedings (Arts. 75 to 82) -/

/-- Art. 75: a decision is regular: it states its grounds and rests only on grounds and evidence on
    which the parties could comment; each Boolean is one ground or item of evidence. -/
def decisionRegular (statesGrounds : Bool) (commentedOn : List Bool) : Bool :=
  statesGrounds && commentedOn.all id

/-- Art. 76: the Office investigates of its own motion what comes under Arts. 54 and 55, and
    disregards what is submitted out of time. -/
def considersFact (ownInvestigation submitted inTime : Bool) : Bool :=
  ownInvestigation || (submitted && inTime)

/-- Art. 77(1): oral proceedings are held. -/
def oralProceedingsHeld (officeInitiative partyRequest : Bool) : Bool :=
  officeInitiative || partyRequest

/-- Art. 77(2), (3): oral proceedings are public only before the Board of Appeal, unless it decides
    otherwise because of serious and unwarranted disadvantages. -/
def oralProceedingsPublic (beforeBoard boardExcludesPublic seriousDisadvantage : Bool) : Bool :=
  beforeBoard && !(boardExcludesPublic && seriousDisadvantage)

/-- Art. 77(2): before the Office itself they are never public. -/
theorem office_hearings_closed (e s : Bool) : oralProceedingsPublic false e s = false := rfl

/-- Art. 78(1): the means of evidence listed, points (a) to (g); the list is not exhaustive. -/
inductive Evidence where
  | hearingParties | requestsForInformation | documents | witnesses | experts | inspection
  | swornAffidavits
  deriving DecidableEq, Repr

/-- Art. 78(2): a collective body may have the evidence examined by one of its own members. -/
def mayCommission (body : List Nat) (member : Nat) : Bool := body.contains member

/-- Art. 78(3) to (5): how oral evidence is taken. -/
inductive OralEvidenceRoute where
  /-- Art. 78(3)(a): summons before the Office. -/
  | summons
  /-- Art. 78(3)(b), (4), (5): the competent authority of the country of domicile, on request
      under Art. 91(2). -/
  | authorityOfDomicile
  deriving DecidableEq, Repr

/-- Art. 78(4), (5): after a summons the Office may turn to the authority of the country of
    domicile: on the person's request, on silence, or to have the evidence given on oath. -/
def mayRequestAuthority (personRequests noReaction bindingFormAdvisable : Bool) : Bool :=
  personRequests || noReaction || bindingFormAdvisable

/-- Art. 78(6): a member of the Office may be permitted to attend and to put questions. -/
def officeMayAttend (requested permitted : Bool) : Bool := requested && permitted

/-- Art. 79: service is due of the Office's own motion for every document from which a time limit
    is reckoned, or whose service is required by the Regulation, by rules adopted under it or by
    order of the President. -/
def serviceDue (startsTimeLimit requiredByRules orderedByPresident : Bool) : Bool :=
  startsTimeLimit || requiredByRules || orderedByPresident

/-- Art. 80(1) to (4): an application for restitutio in integrum. -/
structure Restitutio where
  /-- Art. 80(1): all due care was taken. -/
  allDueCare : Bool
  /-- Art. 80(1): direct loss of a right or means of redress by virtue of the Regulation. -/
  directLoss : Bool
  /-- End of the time limit not observed. -/
  missedLimit : Date
  /-- Art. 80(2): the day on which the cause of non-compliance ceased. -/
  causeRemoved : Date
  /-- Art. 80(2): written application filed. -/
  filed : Date
  /-- Art. 80(2): the act omitted was completed. -/
  actCompleted : Date
  /-- Art. 80(3): statement of grounds and facts. -/
  reasoned : Bool
  /-- Art. 80(4): the limit missed is one of Art. 80(2) or of Art. 52(2), (4) or (5). -/
  excludedLimit : Bool := false
  deriving DecidableEq, Repr

/-- Art. 80(1) to (4): the rights are restored. -/
def Restitutio.granted (closed : List Date) (r : Restitutio) : Bool :=
  r.allDueCare && r.directLoss && r.reasoned && !r.excludedLimit &&
  decide (r.filed.toDays ≤ periodEnd closed r.causeRemoved (.months 2)) &&
  decide (r.actCompleted.toDays ≤ periodEnd closed r.causeRemoved (.months 2)) &&
  decide (r.filed.toDays ≤ periodEnd closed r.missedLimit (.years 1))

/-- Art. 80(4): the twelve months of priority and the three months for the certified copies cannot
    be restored. -/
theorem priority_not_restored (c : List Date) (r : Restitutio) (h : r.excludedLimit = true) :
    r.granted c = false := by simp [Restitutio.granted, h]

/-- Art. 80(5): a person who, in good faith, used the variety or made effective and genuine
    arrangements between the loss and the restoration of the rights may continue without
    payment, for the business. -/
def mayContinueFree (lost restored use : Date) (goodFaith useOrArrangements : Bool) : Bool :=
  goodFaith && useOrArrangements && decide (lost ≤ use) && decide (use < restored)

/-- Art. 81(1): the source of a procedural rule: the Regulation and its implementing rules, and
    failing that the principles generally recognised in the Member States. -/
def proceduralSource (ruleProvided : Bool) : String :=
  if ruleProvided then "Regulation and implementing rules"
  else "principles of procedural law generally recognised in the Member States"

/-- Art. 81(2): staff to whom Art. 48 (exclusion and objection) applies by analogy. -/
inductive ConcernedStaff where
  /-- Staff of the Office involved in decisions of the kind of Art. 67. -/
  | office (involvedInArt67Decision : Bool)
  /-- Staff of an Examination Office taking part in the preparation of such decisions. -/
  | examinationOffice (preparesDecision : Bool)
  deriving DecidableEq, Repr

/-- Art. 81(2): Art. 48 applies. -/
def ConcernedStaff.art48Applies : ConcernedStaff → Bool
  | .office i => i
  | .examinationOffice p => p

/-- Art. 82: a person without domicile, seat or establishment in the Community needs a procedural
    representative who has one there. -/
def mayParticipate (basedInCommunity : Bool) (representativeBasedInCommunity : Option Bool) :
    Bool :=
  basedInCommunity || representativeBasedInCommunity.getD false

/-! ## Fees and costs (Arts. 83 to 86) -/

/-- Art. 83(2): last day for the acts necessary for payment after the new request, which must
    state the consequences of failure. -/
def finalPaymentEnd (closed : List Date) (newRequestServed : Date) : Nat :=
  periodEnd closed newRequestServed (.months 1)

/-- Art. 83(2): the application is deemed not filed, or the appeal not lodged. -/
def deemedNotFiled (closed : List Date) (newRequestServed : Option Date) (consequencesStated : Bool)
    (paymentActs : Option Date) : Bool :=
  match newRequestServed with
  | none => false
  | some s => consequencesStated && !byDay paymentActs (finalPaymentEnd closed s)

/-- Art. 83(2): without a new request the sanction never applies. -/
theorem no_sanction_without_request (c : List Date) (b : Bool) (p : Option Date) :
    deemedNotFiled c none b p = false := rfl

/-- Art. 83(3): the technical examination fee, in cents: it may rise to the expenditure actually
    incurred where information can only be verified by an examination beyond the usual framework,
    after hearing the person liable. -/
def examinationFeeCeiling (standard incurred : Nat) (beyondFramework heard : Bool) : Nat :=
  if beyondFramework && heard then max standard incurred else standard

/-- Art. 83(4): the refund of the appeal fee, in cents: in proportion `num / den` to the success;
    where the success rests on facts not available at the time of the decision, up to `refused`
    may be withheld. -/
def appealFeeRefund (fee num den : Nat) (newFacts : Bool) (refused : Nat) : Nat :=
  let r := fee * num / den
  if newFacts then r - refused else r

/-- Art. 83(4): a fully successful appeal on the facts of the file is refunded in full. -/
theorem full_refund (fee x : Nat) : appealFeeRefund fee 1 1 false x = fee := by
  simp [appealFeeRefund]

/-- Art. 84(1), (2): the claim to a fee, or to a refund, lapses four years after the end of the
    calendar year in which it fell due or arose. -/
def feeClaimEnd (dueYear : Nat) : Date := ⟨dueYear + 4, 12, 31⟩

/-- Art. 84(3): the end after an interruption on `interruption`: four new years, at the latest six
    years after the end of the calendar year; where judicial proceedings were instituted, not
    before one year after the judgment became final. -/
def feeClaimEndInterrupted (dueYear : Nat) (interruption : Date) (judgmentFinal : Option Date) :
    Date :=
  let fresh := interruption.addMonths 48
  let ceiling : Date := ⟨dueYear + 6, 12, 31⟩
  match judgmentFinal with
  | none => if fresh ≤ ceiling then fresh else ceiling
  | some j => let floor := j.addMonths 12; if fresh ≤ floor then floor else fresh

/-- Art. 84(3): without judicial proceedings the six-year ceiling always holds. -/
theorem interrupted_le_ceiling (y : Nat) (i : Date) :
    feeClaimEndInterrupted y i none ≤ (⟨y + 6, 12, 31⟩ : Date) := by
  simp only [feeClaimEndInterrupted]
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 85: who bears the costs. -/
inductive CostBearer where
  /-- Art. 85(1): the losing party, within the scales. -/
  | losingParty
  /-- Art. 85(2): a different apportionment. -/
  | apportioned
  /-- Art. 85(3): the party who withdraws or surrenders. -/
  | terminatingParty
  /-- Art. 85(4): as settled by the parties before the Office or the Board. -/
  | asSettled
  deriving DecidableEq, Repr

/-- Art. 85(1) to (4): the bearer of the costs in nullity, cancellation and appeal proceedings. -/
def costBearer (settled terminatedByParty mixedOutcomeOrEquity : Bool) : CostBearer :=
  if settled then .asSettled
  else if mixedOutcomeOrEquity then .apportioned
  else if terminatedByParty then .terminatingParty else .losingParty

/-- Art. 85(1): the costs recoverable in a category, in cents: those essential to the proceedings,
    within the scale of the implementing rules. -/
def recoverableCosts (essential scale : Nat) : Nat := min essential scale

/-- Art. 85(1), (5): the amount is fixed on request and never exceeds the scale. -/
theorem recoverable_le_scale (e s : Nat) : recoverableCosts e s ≤ s := Nat.min_le_right _ _

/-- Art. 86(1), (2): a costs decision may be enforced: final, and bearing the enforcement clause
    appended by the national authority after verifying authenticity only. -/
def costsEnforceable (final authentic clauseAppended : Bool) : Bool :=
  final && authentic && clauseAppended

/-- Art. 86(3), (4): who controls the enforcement: suspension lies with the Court of Justice, the
    regularity of the measures with the national courts. -/
def enforcementControl (suspension : Bool) : String :=
  if suspension then "Court of Justice" else "national courts"

/-! ## Registers and publications (Arts. 87 to 91) -/

/-- Art. 87(1), (2): the particulars entered in the two Registers. -/
inductive Particular where
  /-- Art. 87(1)(a) to (e): Register of Applications. -/
  | a1 | b1 | c1 | d1 | e1
  /-- Art. 87(2)(a) to (h): Register of Community Plant Variety Rights. -/
  | a2 | b2 | c2 | d2 | e2 | f2 | g2 | h2
  deriving DecidableEq, Repr

/-- Art. 87(1), (2): what the particular is. -/
def Particular.content : Particular → String
  | .a1 => "application, taxon, provisional designation, date, applicant, breeder, representative"
  | .b1 => "termination of proceedings on an application"
  | .c1 => "proposal for a variety denomination"
  | .d1 => "change of applicant or representative"
  | .e1 => "levy of execution"
  | .a2 => "species and variety denomination"
  | .b2 => "official description, or a reference to it"
  | .c2 => "components used repeatedly"
  | .d2 => "holder, breeder, representative"
  | .e2 => "beginning and end of the right, with the reasons for termination"
  | .f2 => "exclusive or compulsory exploitation right"
  | .g2 => "levy of execution"
  | .h2 => "identification as initial and essentially derived"

/-- Art. 87(1)(e), (2)(f), (g), (h): entered only on request. -/
def Particular.onRequest : Particular → Bool
  | .e1 | .f2 | .g2 | .h2 => true
  | _ => false

/-- Art. 87(2)(h): the identification as initial and derived is entered at the request of both, or
    of one of them holding an acknowledgement (Art. 99), a final decision or a final judgment. -/
def mayEnterIdentification (holderRequests breederRequests acknowledgementOrFinalRuling : Bool) :
    Bool :=
  (holderRequests && breederRequests) ||
  ((holderRequests || breederRequests) && acknowledgementOrFinalRuling)

/-- Art. 87(4): the Office may adapt the description of its own motion, after consulting the
    holder, where necessary for comparability. -/
def mayAdaptDescription (holderConsulted necessaryForComparability : Bool) : Bool :=
  holderConsulted && necessaryForComparability

/-- Art. 88(1), (2): what may be inspected. -/
inductive Inspectable where
  /-- Art. 88(1). -/
  | registers
  /-- Art. 88(2)(a), (b): documents on applications and on rights granted. -/
  | documents
  /-- Art. 88(2)(c), (d): the growing of varieties for examination or verification. -/
  | growingTrials
  /-- Art. 88(3): data on components used repeatedly; `withheld` if the applicant asked in
      time. -/
  | components (withheld : Bool)
  deriving DecidableEq, Repr

/-- Art. 88(1) to (3): inspection is open. -/
def Inspectable.isOpen (legitimateInterest : Bool) : Inspectable → Bool
  | .registers => true
  | .documents | .growingTrials => legitimateInterest
  | .components w => legitimateInterest && !w

/-- Art. 88(3): the request for withholding is in time only before the decision on the
    application. -/
def withholdingInTime (request : Date) (decision : Option Date) : Bool :=
  match decision with
  | some x => decide (request < x)
  | none => true

/-- Art. 88(4): material may go to others only with consent, or where the cooperation for the
    examination or the law requires it. -/
def materialMayBeGiven (consent requiredForExamination requiredByLaw : Bool) : Bool :=
  consent || requiredForExamination || requiredByLaw

/-- Art. 89: the particulars published in the periodical: all of Art. 87(1) and, of Art. 87(2),
    (a), (d), (e), (f), (g) and (h). -/
def Particular.published : Particular → Bool
  | .b2 | .c2 => false
  | _ => true

/-- Art. 89: the publication appears at least every two months. -/
def publicationInTime (previous next : Date) : Bool := decide (next ≤ previous.addMonths 2)

/-- Art. 89: the minimum content of the annual report. -/
def annualReportMinimum : List String :=
  ["valid rights", "holders", "dates of grant and expiry", "approved variety denominations"]

/-- Art. 90(1), (2): publications and useful information are exchanged free of charge on request
    between the Office and national offices; component data only if necessary for the
    examinations of Arts. 55 and 64, or with consent. -/
def mayExchange (onRequest componentData necessaryForExamination consent : Bool) : Bool :=
  onRequest && (!componentData || necessaryForExamination || consent)

/-- Art. 91(1): assistance between the Office, Examination Offices, courts and authorities, unless
    the Regulation or national law provides otherwise. -/
def assistanceDue (onRequest otherwiseProvided : Bool) : Bool := onRequest && !otherwiseProvided

/-- Arts. 88 and 91(1): inspection by courts and public prosecutors escapes the restrictions of
    Art. 88. -/
def openTo (courtOrProsecutor legitimateInterest : Bool) (i : Inspectable) : Bool :=
  courtOrProsecutor || i.isOpen legitimateInterest

/-- Art. 91(1): even data withheld on components are open to a court. -/
theorem court_sees_components (l : Bool) : openTo true l (.components true) = true := rfl

/-- Art. 91(2): letters rogatory are executed by the national courts and authorities within the
    limits of their jurisdiction. -/
def mustExecuteLetters (lettersReceived withinJurisdiction : Bool) : Bool :=
  lettersReceived && withinJurisdiction

end EuLaw.IP.PlantVariety.Procedure
