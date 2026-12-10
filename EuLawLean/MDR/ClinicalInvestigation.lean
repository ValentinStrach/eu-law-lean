import EuLawLean.MDR.Classification
import EuLawLean.MDR.PostMarket
import EuLawLean.MDR.Vigilance

/-!
# Regulation (EU) 2017/745 (MDR): clinical investigations, Arts. 62 to 82

Source: consolidated version 02017R0745-20261109 (9 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0745-20261109>). Arts. 70 to 80 are in
their 2017 wording (Art. 74(1) with corrigendum C1); Art. 78(14) was amended by Regulation (EU)
2024/1860.

* Art. 62(4)(a), (b): a clinical investigation for conformity assessment needs the authorisation
  of the Member State(s) concerned, "unless otherwise stated", and no negative ethics committee
  opinion valid for the entire Member State.
* Art. 70(1): within 10 days of receiving the application, the Member State notifies the sponsor
  whether the investigation is in scope and the dossier complete.
* Art. 70(3): if not, the sponsor has at most 10 days to comment or complete, extendable by the
  Member State by at most 20 days; otherwise the application lapses. The Member State then
  notifies the sponsor within 5 days of receiving the comments or information.
* Art. 70(4): the Member State may extend the periods of paragraphs 1 and 3 each by a further
  5 days.
* Art. 70(5): the validation date is the date of the notification under paragraph 1 or 3; if
  the sponsor is not notified, the last day of the periods of paragraphs 1, 3 and 4.
* Art. 70(6): a request for additional information suspends the period of paragraph 7(b) until
  the information is received.
* Art. 70(7)(a): for investigational class I devices and non-invasive class IIa and class IIb
  devices, unless national law states otherwise, the sponsor may start immediately after the
  validation date, absent a negative ethics committee opinion valid for the whole Member State.
  (The task description mentioned only non-invasive IIa: the text also covers non-invasive
  IIb.)
* Art. 70(7)(b): for other devices, as soon as the Member State has notified its
  authorisation; the Member State notifies within 45 days of the validation date, extendable by
  a further 20 days for consulting experts. There is no tacit authorisation.
* Art. 74(1): a PMCF investigation of a CE-marked device within its intended purpose, with
  additional invasive or burdensome procedures, is notified at least 30 days before it starts.
  Art. 74(2): outside the intended purpose, Arts. 62 to 81 apply in full.
* Art. 75(1), (3), (4): a substantial modification is notified (within one week) and may be
  implemented at the earliest 38 days after the notification, unless refused or subject to a
  negative ethics opinion; the Member State may extend this by a further 7 days for consulting
  experts.
* Art. 77(1): temporary halt or early termination: the Member State concerned is informed within
  15 days; on safety grounds, all Member States within 24 hours. Art. 77(3), (4): the end of the
  investigation is notified within 15 days. Art. 77(5): the clinical investigation report is
  submitted within one year of the end, or within three months of the early termination or
  temporary halt.
* Art. 80(2): serious adverse events with a causal relationship (or reasonably possible), device
  deficiencies that might have led to one, and new findings, are reported "without delay"; the
  period takes account of the severity of the event; an incomplete initial report is allowed.

## Counting the days, and guidance

The day periods are counted with Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`), as the
vigilance periods (MDCG 2023-3, question 14, see `Vigilance.lean`); public holidays are a
parameter. Waiting periods before the sponsor may act (Art. 74(1) "at least 30 days prior",
Art. 75(3) "at the earliest 38 days after") are plain calendar days: Art. 3(4) of Regulation
1182/71 extends time limits for acting, and a period counted back from the start is not
extended (Art. 3(4) does not apply to retroactive periods).

Art. 80(2) has no figure. MDCG 2020-10/1 Rev.1, Safety reporting in clinical investigations of
medical devices under the MDR (October 2022), asks the sponsor to report immediately, and not
later than 2 calendar days after awareness, events indicating an imminent risk of death, serious
injury or serious illness requiring prompt remedial action (and new findings about them), and
not later than 7 calendar days any other reportable event. These guidance figures are modelled
(`saeGuidanceDays`), as plain calendar days.

## Eudamed (Regulation (EU) 2024/1860)

Arts. 70 to 77 and 79 to 82 are among the obligations of Art. 123(3)(d) relating to an Eudamed
system: they apply 6 months after the notice that the clinical investigation module is
functional. Decision (EU) 2025/2371 did not cover that module and no notice had been found on
10 December 2026, so national procedures for submissions continue (Art. 123(3)(d), last
subparagraph). The time limits modelled here are those of the MDR, which national authorities
apply in the meantime; the coordinated assessment of Art. 78 is voluntary for Member States
until the date of Art. 78(14) (as amended by Regulation 2024/1860) and is not modelled.

## Pending proposal, not modelled

COM(2025) 1023 (targeted revision, not adopted on 10 December 2026) would restrict Art. 62 to
investigational devices not yet placed on the market, limit Art. 74(1) to PMCF investigations
"in accordance with its PMCF plan" with a reduced dossier (Annex XV Chapter II Sections 1, 3
and 4), remove the one-week limit in Art. 75(1) and let modifications be implemented as soon as
authorised (else after 38 days), shorten the coordinated procedure (Art. 78(6): 20 days instead
of 50; a single request for information, answered within 12 days), delete Arts. 79 and 82 and
insert Art. 79a (combined studies under Regulation (EU) No 536/2014). Art. 70(7) would not
change for devices.

## Assumptions

* "Immediately after the validation date" (Art. 70(7)(a)) is read as: from the day after the
  validation date (conservative: the sponsor may have been notified late on that day).
* The validation date, when the Member State notifies, is the notification date (an input);
  the extensions of Art. 70(4) are inputs.
* The suspension of Art. 70(6) is the number of days between request and answer, added to the
  45 (or 65) days.
* The class is computed by `EuLaw.MDR.classify`; "non-invasive" is `Invasiveness.nonInvasive`.
-/

namespace EuLaw.MDR.ClinicalInvestigation

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.MDR

/-! ## Periods -/

/-- Art. 70(1). -/
def validationDays : Nat := 10
/-- Art. 70(3), Member State after comments. -/
def recheckDays : Nat := 5
/-- Art. 70(4). -/
def extensionDays : Nat := 5
/-- Art. 70(3), sponsor; extendable by at most 20. -/
def sponsorDays : Nat := 10
def sponsorMaxExtension : Nat := 20
/-- Art. 70(7)(b). -/
def authorisationDays : Nat := 45
def expertDays : Nat := 20
/-- Art. 74(1). -/
def pmcfNoticeDays : Nat := 30
/-- Art. 75(3), (4). -/
def modificationDays : Nat := 38
def modificationExpertDays : Nat := 7
/-- Art. 77. -/
def haltNoticeDays : Nat := 15
def endNoticeDays : Nat := 15

/-! ## Validation (Art. 70(1) to (5)) -/

/-- The second round after an incomplete dossier (Art. 70(3)). -/
structure Completion where
  /-- The day the Member State told the sponsor the dossier was incomplete. -/
  informed : Date
  /-- Extension of the sponsor's 10 days (at most 20). -/
  sponsorExtension : Nat := 0
  /-- The day the comments or information were received (`none`: never). -/
  received : Option Date
  /-- Art. 70(4) extension of the 5 days. -/
  extended : Bool := false
  /-- The Member State's notification of validation. -/
  notified : Option Date := none
  deriving DecidableEq, Repr

structure Application where
  submitted : Date
  /-- Art. 70(4) extension of the 10 days. -/
  extended : Bool := false
  /-- The notification under Art. 70(1) that the dossier is complete. -/
  notified : Option Date := none
  /-- Art. 70(3): the dossier was found incomplete. -/
  completion : Option Completion := none
  deriving DecidableEq, Repr

/-- Art. 70(3): the last day for the sponsor's comments. -/
def Completion.responseDeadline (hol : List Date) (c : Completion) : Nat :=
  periodEnd hol c.informed (.days (sponsorDays + min c.sponsorExtension sponsorMaxExtension))

/-- Art. 70(3): the application lapses if nothing is received in time. -/
def Completion.lapsed (hol : List Date) (c : Completion) : Bool :=
  match c.received with
  | none => true
  | some r => decide (c.responseDeadline hol < r.toDays)

/-- Art. 70(5): the validation date (`none` if the application lapsed). -/
def validationDate (hol : List Date) (a : Application) : Option Date :=
  match a.completion with
  | none =>
    some (a.notified.getD (Date.ofDays (periodEnd hol a.submitted
      (.days (validationDays + if a.extended then extensionDays else 0)))))
  | some c =>
    if c.lapsed hol then none
    else match c.received with
      | none => none
      | some r => some (c.notified.getD (Date.ofDays (periodEnd hol r
          (.days (recheckDays + if c.extended then extensionDays else 0)))))

/-! ## Start (Art. 70(7)) -/

/-- Art. 70(7)(a): class I, or non-invasive class IIa or IIb. -/
def immediateStartDevice (d : Device) : Bool :=
  classify d == .I || (d.invasiveness == .nonInvasive && classify d != .III)

inductive Route where
  /-- Art. 70(7)(a): after validation. -/
  | afterValidation
  /-- Art. 70(7)(b): after authorisation. -/
  | afterAuthorisation
  deriving DecidableEq, Repr

structure Investigation where
  device : Device
  application : Application
  /-- Art. 70(7)(a): national law requires authorisation anyway. -/
  nationalAuthorisation : Bool := false
  /-- Art. 62(4)(b): negative opinion valid for the entire Member State. -/
  negativeEthicsOpinion : Bool := false
  /-- Art. 70(7)(b): notification of authorisation, if any. -/
  authorisation : Option Date := none
  /-- Art. 70(7)(b): extension for consulting experts. -/
  experts : Bool := false
  /-- Art. 70(6): days of suspension. -/
  suspendedDays : Nat := 0
  deriving Repr

def route (i : Investigation) : Route :=
  if immediateStartDevice i.device && !i.nationalAuthorisation then .afterValidation
  else .afterAuthorisation

/-- Art. 70(7)(b): the last day for the Member State's decision. -/
def decisionDeadline (hol : List Date) (validation : Date) (experts : Bool) (suspended : Nat) : Nat :=
  periodEnd hol validation
    (.days (authorisationDays + (if experts then expertDays else 0) + suspended))

/-- The earliest start under a route. -/
def startUnder (hol : List Date) (i : Investigation) : Route → Option Date
  | .afterValidation => (validationDate hol i.application).map (·.addDays 1)
  | .afterAuthorisation => i.authorisation

/-- The earliest day the sponsor may start (`none`: not, or not yet). -/
def earliestStart (hol : List Date) (i : Investigation) : Option Date :=
  if i.negativeEthicsOpinion then none else startUnder hol i (route i)

/-! ## PMCF investigations (Art. 74) and substantial modifications (Art. 75) -/

/-- Art. 74(1): notified at least 30 days before the start. -/
def pmcfNoticeOk (notification start : Date) : Bool :=
  decide (notification.toDays + pmcfNoticeDays ≤ start.toDays)

/-- Art. 75(3), (4): the earliest day a substantial modification may be implemented (`none` if
    refused or a negative ethics opinion). -/
def modificationEarliest (notification : Date) (experts refused : Bool) : Option Date :=
  if refused then none
  else some (notification.addDays (modificationDays + if experts then modificationExpertDays else 0))

/-! ## End of the investigation (Art. 77) -/

/-- A notification limit: a day, or 24 hours. -/
inductive Limit where
  | byEndOf (day : Date)
  | within24Hours
  deriving DecidableEq, Repr

/-- Art. 77(1). -/
def haltNotice (hol : List Date) (halt : Date) (safety : Bool) : Limit :=
  if safety then .within24Hours else .byEndOf (periodEndDate hol halt (.days haltNoticeDays))

/-- Art. 77(3), (4). -/
def endNotice (hol : List Date) (endDate : Date) : Date :=
  periodEndDate hol endDate (.days endNoticeDays)

/-- Art. 77(5): one year after the end, three months after an early termination or halt. -/
def reportDeadline (hol : List Date) (endDate : Date) (early : Bool) : Nat :=
  periodEnd hol endDate (if early then .months 3 else .years 1)

/-! ## Serious adverse events (Art. 80(2), with MDCG 2020-10/1) -/

structure AdverseEvent where
  serious : Bool
  causalOrPossible : Bool
  /-- Art. 80(2)(b). -/
  deviceDeficiency : Bool := false
  /-- MDCG 2020-10/1: indicates an imminent risk of death, serious injury or serious illness
      requiring prompt remedial action. -/
  imminentRisk : Bool := false
  deriving DecidableEq, Repr

def AdverseEvent.reportable (e : AdverseEvent) : Bool :=
  (e.serious && e.causalOrPossible) || e.deviceDeficiency

/-- MDCG 2020-10/1 Rev.1 (guidance, not the Regulation). -/
def saeGuidanceDays (e : AdverseEvent) : Nat := if e.imminentRisk then 2 else 7

/-! ## Theorems -/

/-- Art. 70(7)(a) covers every class I device. -/
theorem classI_immediate (d : Device) (h : classify d = .I) : immediateStartDevice d = true := by
  simp [immediateStartDevice, h]

/-- Class III devices always need an authorisation. -/
theorem classIII_authorisation (i : Investigation) (h : classify i.device = .III) :
    route i = .afterAuthorisation := by
  simp [route, immediateStartDevice, h]

/-- Invasive devices of class IIa or higher need an authorisation. -/
theorem invasive_authorisation (i : Investigation) (hc : classify i.device ≠ .I)
    (hi : i.device.invasiveness ≠ .nonInvasive) : route i = .afterAuthorisation := by
  simp [route, immediateStartDevice, hc, hi]

/-- The Member State's deadline is at least 45 days after validation. -/
theorem decisionDeadline_ge (hol : List Date) (v : Date) (experts : Bool) (s : Nat) :
    v.toDays + authorisationDays ≤ decisionDeadline hol v experts s := by
  have := days_le_periodEnd hol v (authorisationDays + (if experts then expertDays else 0) + s)
  unfold decisionDeadline; omega

/-- Consulting experts never shortens the deadline. -/
theorem experts_never_earlier (hol : List Date) (v : Date) (s : Nat) :
    decisionDeadline hol v false s ≤ decisionDeadline hol v true s :=
  Vigilance.periodEnd_days_le hol v (by simp [expertDays])

/-- Start date bound: under Art. 70(7)(b), with a timely authorisation, the sponsor can start
    by the decision deadline. -/
theorem start_le_deadline (hol : List Date) (i : Investigation) (v a : Date)
    (hr : route i = .afterAuthorisation) (he : i.negativeEthicsOpinion = false)
    (ha : i.authorisation = some a)
    (ht : a.toDays ≤ decisionDeadline hol v i.experts i.suspendedDays) :
    ∃ s, earliestStart hol i = some s ∧ s.toDays ≤ decisionDeadline hol v i.experts i.suspendedDays :=
  ⟨a, by simp [earliestStart, he, hr, startUnder, ha], ht⟩

/-- Class I and non-invasive IIa/IIb devices never start later: for the same application, the
    Art. 70(7)(a) start is no later than any authorisation notified after the validation date. -/
theorem immediate_never_later (hol : List Date) (i : Investigation) (v a : Date)
    (hv : validationDate hol i.application = some v) (ha : i.authorisation = some a)
    (hlt : v < a) :
    ∃ s₁ s₂, startUnder hol i .afterValidation = some s₁ ∧
      startUnder hol i .afterAuthorisation = some s₂ ∧ s₁ ≤ s₂ := by
  refine ⟨v.addDays 1, a, by simp [startUnder, hv], by simp [startUnder, ha], ?_⟩
  show (Date.ofDays (v.toDays + 1)).toDays ≤ a.toDays
  rw [Date.toDays_ofDays]
  exact hlt

/-- A negative ethics opinion blocks every start. -/
theorem ethics_blocks (hol : List Date) (i : Investigation) (h : i.negativeEthicsOpinion = true) :
    earliestStart hol i = none := by
  simp [earliestStart, h]

/-- Without the Member State's notification, validation comes at the latest 15 days after
    submission plus the Reg. 1182/71 extension (first round). -/
theorem validation_default (hol : List Date) (a : Application) (h : a.completion = none)
    (hn : a.notified = none) :
    validationDate hol a = some (Date.ofDays (periodEnd hol a.submitted
      (.days (validationDays + if a.extended then extensionDays else 0)))) := by
  simp [validationDate, h, hn]

/-- Art. 77(5): the report after an early termination is never due later than after a normal
    end on the same day. -/
theorem early_report_not_later (hol : List Date) (e : Date) (hv : e.Valid) :
    reportDeadline hol e true ≤ reportDeadline hol e false := by
  unfold reportDeadline periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, ite_true, Bool.false_eq_true, ite_false]
  have h1 : (e.addMonths 3).toDays ≤ (e.addMonths (12 * 1)).toDays :=
    PostMarket.addMonths_le_of_le hv (by omega)
  have := nextWorkingDay_mono hol h1
  simp only [show decide (3 ≥ 1) = true by decide, show decide (1 ≥ 1) = true by decide, ite_true]
  omega

/-- Art. 75: experts never make the waiting period shorter. -/
theorem modification_experts_later (n : Date) (s₁ s₂ : Date)
    (h₁ : modificationEarliest n false false = some s₁)
    (h₂ : modificationEarliest n true false = some s₂) : s₁ ≤ s₂ := by
  simp [modificationEarliest] at h₁ h₂
  subst h₁ h₂
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [Date.toDays_ofDays, Date.toDays_ofDays]
  simp [modificationDays, modificationExpertDays]

/-- A safety halt must be notified within 24 hours, never with the 15 days. -/
theorem safety_halt_24h (hol : List Date) (d : Date) : haltNotice hol d true = .within24Hours := rfl

end EuLaw.MDR.ClinicalInvestigation
