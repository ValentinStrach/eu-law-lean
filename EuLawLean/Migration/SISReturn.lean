import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.Return

/-!
# Regulation (EU) 2018/1860: the Schengen Information System for return

Regulation (EU) 2018/1860 of the European Parliament and of the Council of 28 November 2018 on
the use of the Schengen Information System for the return of illegally staying third-country
nationals, OJ L 312, 7.12.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/1860/oj>,
CELEX 32018R1860.

## Version used

Consolidated version 02018R1860-20210803 (CELLAR), which includes one amendment:

* M1, Regulation (EU) 2021/1152 (OJ L 249, 14.7.2021, p. 15): Art. 19 as it now reads (the list
  of articles of Regulation (EU) 2018/1861 that apply, including the inserted Arts. 36a to 36c).

CELLAR also records Regulation (EU) 2021/1134 (reform of the Visa Information System, OJ L 248,
13.7.2021, p. 11), read on CELLAR in this run. Its Art. 6 also replaces Art. 19, with a list
naming Art. 36a but not Arts. 36b and 36c of Regulation 2018/1861; under its Art. 12 that
Article applies only from the date set by the Commission under its Art. 11 (start of VIS
operations), which was not checked in this run. The consolidated version used shows the text
of M1, and so does this module; how the two replacements interact is left open.

The Regulation applies from the date set by the Commission under Art. 66(2) of Regulation (EU)
2018/1861 (Art. 20). Commission Implementing Decision (EU) 2023/201 of 30 January 2023
(OJ L 27, 31.1.2023, p. 29), read on CELLAR in this run, Art. 1: SIS operations under
Regulations 2018/1861 and 2018/1862 "shall start on 7 March 2023"; its recital (7) states that
by virtue of Art. 20 of this Regulation the return alert applies from that start date.

Art. 19 makes most of Regulation (EU) 2018/1861 apply to return alerts. Its Art. 39 (review
period) and Art. 34 (national competent authorities, referred to in Art. 17(1) here) were read
in this run in the Official Journal text 32018R1861; later amendments of Regulation 2018/1861
were not checked.

Directive 2008/115/EC, to which Arts. 2, 3(4), 10 and 11 refer, is modelled in
`EuLaw.Migration.Return`; its repeal by Regulation (EU) 2026/2280 from 17 October 2027 for the
Member States bound by that Regulation is recorded there (`Return.governing`). How references
to the Directive are to be read after that date was not checked in this run and is not modelled.

Case law: CELLAR links Case C-244/24 to this Regulation; that judgment only quotes Art. 3(1) in
its legal context and its ruling concerns Directive 2001/55/EC, so it is not relied on.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter (alerts on third-country nationals subject to return decisions, and
  supplementary information).
* Art. 2: definitions by reference to Directive 2008/115/EC and Regulations 2018/1861,
  2016/679 and 2016/399; "return decision" in point (3).
* Art. 3(1): alert entered without delay after the return decision; Art. 3(2): optional
  non-entry while detained pending removal, but entry without delay on release without
  removal; Art. 3(3): optional non-entry for a decision issued at the external border and
  executed immediately; Art. 3(4): period for voluntary departure recorded immediately,
  extensions without delay; Art. 3(5): suspension or postponement recorded immediately.
* Art. 4(1): 26 data categories, points (a) to (z), with six warnings in point (i);
  Art. 4(2): minimum set (a), (f), (j), (l), (m), (x) and (z); Art. 4(3): one to ten flat and
  one to ten rolled fingerprints, up to two palm prints where fingerprints cannot be taken or
  for criminal-law returns and offenders.
* Art. 5: supplementary information through the SIRENE Bureau.
* Art. 6(1): confirmation of return with points (a) to (d) (point (d) only for removal), via
  national procedures where the exit is through the issuing Member State's border;
  Art. 6(2): deletion without delay, then the refusal-of-entry alert where applicable;
  Art. 6(3): quarterly statistics without personal data.
* Art. 7(1): automatic CS-SIS notification on expiry of the voluntary departure period,
  extensions included; Art. 7(2): immediate contact with the issuing Member State on a hit.
* Art. 8: hit on entry: with an entry ban, immediate deletion and a refusal-of-entry alert
  (point (a)); without one, deletion without delay (point (b)); entry decided under
  Regulation (EU) 2016/399.
* Art. 9(1): prior consultation before a residence permit or long-stay visa where the alert is
  accompanied by an entry ban: reply within 10 calendar days, silence is no objection, final
  decision with the granting Member State, deletion on notified intention or decision to grant;
  Art. 9(2): without an entry ban, information and deletion without delay.
* Art. 10: prior consultation before entering an alert on a holder of another Member State's
  permit or visa: decision within 14 calendar days of receipt, or a reasoned request for at most
  12 more; if the permit is maintained the alert is not entered.
* Art. 11: a posteriori consultation: withdrawal of the return decision and immediate deletion,
  or the same 14 + 12 day procedure; immediate deletion if the permit is maintained.
* Art. 12: hit on a holder of another Member State's permit: inform, Art. 11 procedure,
  outcome notified.
* Art. 13: annual statistics on exchanges under Arts. 8 to 12 and on missed deadlines.
* Art. 14(1): deletion when the decision is withdrawn or annulled, or when the person
  demonstrates compliant departure; Art. 14(2): deletion as soon as the issuing Member State
  becomes aware that the person acquired the citizenship of a Member State or of a free
  movement State.
* Art. 15: transfer to third countries of points (a) to (h) and (q) to (w) only, with the
  agreement of the issuing Member State, in accordance with Union law, for identification and
  travel documents only, after informing the person; never where enforcement was suspended on
  non-refoulement grounds (Art. 15(5)).
* Art. 16: daily, monthly and annual eu-LISA statistics without personal data.
* Art. 17: access by the authorities of Art. 34(1), (2) and (3) of Regulation 2018/1861, by
  Europol (migrant smuggling and facilitation) and by European Border and Coast Guard teams
  (border checks, border surveillance, return operations, through the Agency's interface).
* Art. 18: evaluation within two years of the start of application.
* Art. 19 (as replaced by M1): Arts. 6 to 19, 20(3) and (4), 21, 23, 32, 33, 34(5), 36a, 36b,
  36c and 38 to 60 of Regulation 2018/1861 apply. Through it, Art. 39 of that Regulation:
  review within three years, or five where the national decision is valid for longer; shorter
  national periods; recorded extensions; automatic deletion after the review period with a
  notice four months in advance; reply within 15 calendar days to a SIRENE Bureau notice.
* Art. 20: entry into force on the twentieth day after publication (27 December 2018);
  application from the date set under Art. 66(2) of Regulation 2018/1861 (7 March 2023).

## Assumptions

* Urgency words ("immediately", "without delay", "as soon as ... aware") are kept as labels;
  no number of days is attached to them. Where the text gives no qualifier (Art. 9(1)(f),
  Art. 14(1)) the label is `unqualified`.
* Art. 4(2): point (x) belongs to the minimum set only where a period for voluntary departure
  was granted ("if granted").
* Art. 4(3): the options of points (a) to (c) may be combined; fingerprints are either absent
  or at least one flat and one rolled print.
* Art. 6(2) "where applicable": a refusal-of-entry alert follows only where the return decision
  is accompanied by an entry ban.
* Art. 7(1): the period runs from the notification of the return decision, as in
  `Return.lastDepartureDay`, and CS-SIS notifies on the day after its last day.
* Art. 7(2) applies to every hit, alongside Arts. 6(1), 8 and 12.
* Arts. 9(1)(b), 10(e), 11(e) and Art. 39(7) of Regulation 2018/1861: "calendar days" are
  counted from receipt of the request (Art. 3(1) of Regulation 1182/71, the day of receipt not
  counting). The module gives both the nominal last day and the day after the Art. 3(4)
  rollover of Regulation 1182/71 (`consultationEnd`); which one governs is not settled by the
  text.
* Art. 9(1)(c): a reply after the deadline counts as no reply, so as no objection.
* Arts. 10 and 11 give no consequence to silence; the outcome is then left undetermined.
* Art. 10: if the granting Member State withdraws the permit or visa, the alert may be entered.
* Art. 13: a deadline is missed when no reply came or the reply came after the last day. Its
  statistics are read as free of personal data, like those of Arts. 6(3) and 16.
* Art. 15(2) (compliance with Union data protection law, readmission agreements and national
  law) is a single Boolean input; Art. 15(4) (rights of applicants for international
  protection) and Art. 15(6) (supervision) are not modelled.
* Art. 17(1): the judicial authorities of Art. 34(3) of Regulation 2018/1861 are given access
  for their judicial tasks; the other conditions of Arts. 34 to 36 are not modelled.
* Art. 39(4) of Regulation 2018/1861: an extension starts a new review period from the date of
  the extension decision.
-/

namespace EuLaw.Migration.SISReturn

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Arts. 18 and 20: dates -/

/-- Art. 20: publication in OJ L 312 of 7 December 2018. -/
def published : Date := ⟨2018, 12, 7⟩

/-- Art. 20, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 20, first paragraph: the Regulation entered into force on 27 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 27⟩ := by decide

/-- Art. 20, second paragraph, Art. 66(2) of Regulation (EU) 2018/1861 and Art. 1 of Commission
    Implementing Decision (EU) 2023/201: application from 7 March 2023. -/
def applicationDate : Date := ⟨2023, 3, 7⟩

/-- Art. 20, second paragraph: the Regulation applies on a date. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 18: the Commission evaluates within two years of the start of application. -/
def evaluationDue : Date := applicationDate.addMonths 24

/-- Art. 18: the evaluation was due by 7 March 2025. -/
theorem evaluationDue_eq : evaluationDue = ⟨2025, 3, 7⟩ := by decide

/-- Arts. 18 and 20: publication, entry into force, application and evaluation are in order. -/
theorem dates_ordered :
    published < entryIntoForce ∧ entryIntoForce < applicationDate ∧
      applicationDate < evaluationDue := by decide

/-! ## Time qualifiers -/

/-- The time qualifiers of the Regulation (Arts. 3, 6, 8, 9, 11 and 14). -/
inductive Urgency where
  /-- "immediately" (Arts. 3(4), 3(5), 7(2), 8(a), 11, 11(f)). -/
  | immediately
  /-- "without delay" (Arts. 3(1), 3(2), 3(4), 6(2), 8(b), 9(2)). -/
  | withoutDelay
  /-- "as soon as the issuing Member State becomes aware" (Art. 14(2)). -/
  | asSoonAsAware
  /-- No qualifier in the text (Arts. 9(1)(f) and 14(1)). -/
  | unqualified
  /-- Automatic deletion by CS-SIS (Art. 19 with Art. 39(5) of Regulation 2018/1861). -/
  | automatic
  deriving DecidableEq, Repr

/-! ## Art. 3: entry of alerts on return -/

/-- Art. 3: the facts about a return decision that bear on the duty to enter an alert. -/
structure ReturnCase where
  /-- Art. 3(2): the person is detained pending removal. -/
  detainedPendingRemoval : Bool := false
  /-- Art. 3(2), second sentence: the person was released without being removed. -/
  releasedWithoutRemoval : Bool := false
  /-- Art. 3(3): the decision was issued at the external border and executed immediately. -/
  borderImmediate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3: what the issuing Member State must do. -/
inductive EntryDuty where
  /-- Art. 3(1): enter the alert without delay. -/
  | mustEnter
  /-- Art. 3(2) or (3): the Member State may refrain from entering it. -/
  | mayRefrain
  deriving DecidableEq, Repr

/-- Art. 3(1) to (3): the duty to enter an alert on return. -/
def entryDuty (c : ReturnCase) : EntryDuty :=
  if c.releasedWithoutRemoval then .mustEnter
  else if c.borderImmediate || c.detainedPendingRemoval then .mayRefrain
  else .mustEnter

/-- Art. 3(1): without an exception, the alert must be entered (non-vacuity witness). -/
theorem entryDuty_default : entryDuty {} = .mustEnter := by decide

/-- Art. 3(2), second sentence: release from detention without removal revives the duty. -/
theorem released_mustEnter (c : ReturnCase) (h : c.releasedWithoutRemoval = true) :
    entryDuty c = .mustEnter := by
  simp [entryDuty, h]

/-- Art. 3(2) and (3): the option to refrain needs detention or an immediate border return. -/
theorem mayRefrain_grounds (c : ReturnCase) (h : entryDuty c = .mayRefrain) :
    (c.borderImmediate || c.detainedPendingRemoval) = true := by
  obtain ⟨a, b, d⟩ := c
  cases a <;> cases b <;> cases d <;> simp_all [entryDuty]

/-- Art. 3(1), (2), (4) and (5): the entries and updates made in an alert. -/
inductive Recording where
  /-- Art. 3(1) and (2): entry of the alert. -/
  | alertEntry
  /-- Art. 3(4): the period for voluntary departure. -/
  | departurePeriod
  /-- Art. 3(4): an extension of that period. -/
  | periodExtension
  /-- Art. 3(5): a suspension or postponement of enforcement, including by an appeal. -/
  | suspension
  deriving DecidableEq, Repr

/-- Art. 3(1), (2), (4) and (5): how fast each item is recorded. -/
def Recording.urgency : Recording → Urgency
  | .alertEntry => .withoutDelay
  | .departurePeriod => .immediately
  | .periodExtension => .withoutDelay
  | .suspension => .immediately

/-- Art. 3: every recording duty carries a time qualifier. -/
theorem recording_qualified (r : Recording) : r.urgency ≠ .unqualified := by
  cases r <;> decide

/-! ## Art. 4: categories of data -/

/-- Art. 4(1), points (a) to (z): the data an alert on return may contain. -/
inductive DataItem where
  /-- Art. 4(1)(a). -/
  | surnames
  /-- Art. 4(1)(b). -/
  | forenames
  /-- Art. 4(1)(c). -/
  | namesAtBirth
  /-- Art. 4(1)(d): previously used names and aliases. -/
  | previousNames
  /-- Art. 4(1)(e). -/
  | placeOfBirth
  /-- Art. 4(1)(f). -/
  | dateOfBirth
  /-- Art. 4(1)(g). -/
  | gender
  /-- Art. 4(1)(h): any nationalities held. -/
  | nationalities
  /-- Art. 4(1)(i): the warnings of points (i) to (vi) (`Marker`). -/
  | warnings
  /-- Art. 4(1)(j): the reason for the alert. -/
  | reason
  /-- Art. 4(1)(k): the authority which created the alert. -/
  | authority
  /-- Art. 4(1)(l): a reference to the decision giving rise to the alert. -/
  | decisionReference
  /-- Art. 4(1)(m): the action to be taken in the case of a hit. -/
  | actionOnHit
  /-- Art. 4(1)(n): links under Art. 48 of Regulation (EU) 2018/1861. -/
  | links
  /-- Art. 4(1)(o): threat to public policy, public security or national security. -/
  | publicPolicyThreat
  /-- Art. 4(1)(p): the type of offence. -/
  | offenceType
  /-- Art. 4(1)(q): category of identification documents. -/
  | documentCategory
  /-- Art. 4(1)(r): country of issue of identification documents. -/
  | documentCountry
  /-- Art. 4(1)(s): number(s) of identification documents. -/
  | documentNumbers
  /-- Art. 4(1)(t): date of issue of identification documents. -/
  | documentIssueDate
  /-- Art. 4(1)(u): photographs and facial images. -/
  | facialImages
  /-- Art. 4(1)(v): dactyloscopic data (`Dactyloscopic`). -/
  | dactyloscopic
  /-- Art. 4(1)(w): a copy of the identification documents. -/
  | documentCopy
  /-- Art. 4(1)(x): last date of the period for voluntary departure, if granted. -/
  | departureEnd
  /-- Art. 4(1)(y): suspension or postponement of enforcement. -/
  | suspension
  /-- Art. 4(1)(z): an entry ban that is the basis for a refusal-of-entry alert. -/
  | entryBan
  deriving DecidableEq, Repr

/-- Art. 4(1): the 26 categories, in the order of the text. -/
def allItems : List DataItem :=
  [.surnames, .forenames, .namesAtBirth, .previousNames, .placeOfBirth, .dateOfBirth, .gender,
   .nationalities, .warnings, .reason, .authority, .decisionReference, .actionOnHit, .links,
   .publicPolicyThreat, .offenceType, .documentCategory, .documentCountry, .documentNumbers,
   .documentIssueDate, .facialImages, .dactyloscopic, .documentCopy, .departureEnd,
   .suspension, .entryBan]

/-- Art. 4(1): points (a) to (z) are 26 categories. -/
theorem allItems_length : allItems.length = 26 := rfl

/-- Art. 4(1): the list is complete. -/
theorem mem_allItems (i : DataItem) : i ∈ allItems := by
  cases i <;> decide

/-- Art. 4(1)(i): the warnings an alert may carry. -/
inductive Marker where
  /-- Art. 4(1)(i)(i). -/
  | armed
  /-- Art. 4(1)(i)(ii). -/
  | violent
  /-- Art. 4(1)(i)(iii): absconded or escaped. -/
  | absconded
  /-- Art. 4(1)(i)(iv): risk of suicide. -/
  | suicideRisk
  /-- Art. 4(1)(i)(v): threat to public health. -/
  | publicHealthThreat
  /-- Art. 4(1)(i)(vi): activity under Arts. 3 to 14 of Directive (EU) 2017/541. -/
  | terrorism
  deriving DecidableEq, Repr

/-- Art. 4(2): the minimum set of data, points (a), (f), (j), (l), (m), (x) and (z); point (x)
    only where a period for voluntary departure was granted. -/
def minimumSet (periodGranted : Bool) : List DataItem :=
  [.surnames, .dateOfBirth, .reason, .decisionReference, .actionOnHit] ++
    (if periodGranted then [.departureEnd] else []) ++ [.entryBan]

/-- Art. 4(2): seven items where a period was granted, six otherwise. -/
theorem minimumSet_length : (minimumSet true).length = 7 ∧ (minimumSet false).length = 6 := by
  decide

/-- Art. 4: an alert as entered. -/
structure Alert where
  /-- Art. 4(1): the data present. -/
  items : List DataItem
  /-- Art. 4(1)(i): the warnings. -/
  markers : List Marker := []
  /-- Art. 3(4): a period for voluntary departure was granted. -/
  periodGranted : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the alert contains the minimum set needed to enter it. -/
def Alert.enterable (a : Alert) : Bool :=
  (minimumSet a.periodGranted).all (fun i => a.items.contains i)

/-- Art. 4(3): dactyloscopic data. -/
structure Dactyloscopic where
  /-- Art. 4(3)(a): flat fingerprints. -/
  flat : Nat
  /-- Art. 4(3)(a): rolled fingerprints. -/
  rolled : Nat
  /-- Art. 4(3)(b) and (c): palm prints. -/
  palms : Nat
  deriving DecidableEq, Repr

/-- Art. 4(3)(b) and (c): the situations allowing palm prints. -/
structure DactyContext where
  /-- Art. 4(3)(b): the collection of fingerprints is impossible. -/
  fingerprintsImpossible : Bool
  /-- Art. 4(3)(c): return as a criminal-law sanction, or a criminal offence committed in the
      issuing Member State. -/
  criminal : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the dactyloscopic data may be entered. -/
def Dactyloscopic.allowed (c : DactyContext) (d : Dactyloscopic) : Bool :=
  ((d.flat == 0 && d.rolled == 0) || (1 ≤ d.flat && 1 ≤ d.rolled)) &&
    d.flat ≤ 10 && d.rolled ≤ 10 && d.palms ≤ 2 &&
    (d.palms == 0 || c.fingerprintsImpossible || c.criminal)

/-- Art. 4(3)(b) and (c): never more than two palm prints. -/
theorem palms_le_two (c : DactyContext) (d : Dactyloscopic) (h : d.allowed c = true) :
    d.palms ≤ 2 := by
  simp only [Dactyloscopic.allowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 4(3)(a): never more than ten flat prints. -/
theorem flat_le_ten (c : DactyContext) (d : Dactyloscopic) (h : d.allowed c = true) :
    d.flat ≤ 10 := by
  simp only [Dactyloscopic.allowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 4(3)(b) and (c): palm prints of an ordinary returnee whose fingerprints can be taken
    are not allowed (counterexample). -/
theorem palms_need_ground :
    Dactyloscopic.allowed ⟨false, false⟩ ⟨10, 10, 2⟩ = false ∧
      Dactyloscopic.allowed ⟨false, true⟩ ⟨10, 10, 2⟩ = true := by decide

/-! ## Arts. 5 and 6: supplementary information and confirmation of return -/

/-- Arts. 5 and 6(1): the channel for an information. -/
inductive Channel where
  /-- Art. 5: supplementary information through the SIRENE Bureaux. -/
  | sirene
  /-- Art. 6(1), second subparagraph: national procedures of the issuing Member State. -/
  | nationalProcedure
  deriving DecidableEq, Repr

/-- Art. 6(1), points (a) to (d): the content of a confirmation of return. -/
inductive ConfirmationItem where
  /-- Art. 6(1)(a): the person has been identified. -/
  | identified
  /-- Art. 6(1)(b): location and time of the check. -/
  | locationAndTime
  /-- Art. 6(1)(c): the person has left the territory of the Member States. -/
  | leftTerritory
  /-- Art. 6(1)(d): the person was removed. -/
  | removed
  deriving DecidableEq, Repr

/-- Art. 6(1): the items communicated; point (d) only "if this is the case". -/
def confirmationItems (removed : Bool) : List ConfirmationItem :=
  [.identified, .locationAndTime, .leftTerritory] ++ (if removed then [.removed] else [])

/-- Art. 6(1): the channel of the confirmation, depending on whether the person exits through
    the external border of the issuing Member State. -/
def confirmationChannel (exitViaIssuing : Bool) : Channel :=
  if exitViaIssuing then .nationalProcedure else .sirene

/-! ## Art. 7: non-compliance -/

/-- Art. 7(1), with Art. 3(4): the day number on which CS-SIS notifies the issuing Member State
    of the expiry of the period for voluntary departure, extensions included; none if no period
    was granted. -/
def expiryNotificationDay (notified : Date) (g : Return.DepartureGrant) : Option Nat :=
  g.period.map (fun _ => Return.lastDepartureDay notified g.totalDays + 1)

/-- Art. 7(1): the notification falls the day after the last day of the extended period. -/
theorem expiryNotificationDay_some (notified : Date) (d e : Nat) :
    expiryNotificationDay notified ⟨some d, e⟩ = some (notified.toDays + d + e + 1) := by
  simp [expiryNotificationDay, Return.lastDepartureDay, Period.lastDay,
    Return.DepartureGrant.totalDays] <;> omega

/-- Art. 7(1): without a period there is no expiry notification. -/
theorem expiryNotificationDay_none (notified : Date) (e : Nat) :
    expiryNotificationDay notified ⟨none, e⟩ = none := rfl

/-- Art. 7(1) with Art. 3(4): an extension postpones the notification. -/
theorem notification_mono (notified : Date) (d : Nat) {e₁ e₂ : Nat} (h : e₁ ≤ e₂) :
    (expiryNotificationDay notified ⟨some d, e₁⟩).getD 0 ≤
      (expiryNotificationDay notified ⟨some d, e₂⟩).getD 0 := by
  rw [expiryNotificationDay_some, expiryNotificationDay_some]
  simp only [Option.getD_some]
  omega

/-! ## Arts. 6 to 8 and 12: hits -/

/-- Arts. 6, 7(2), 8 and 12: where a hit occurs. -/
inductive HitPlace where
  /-- Art. 6: exit through an external border. -/
  | exitBorder
  /-- Art. 8: entry through an external border. -/
  | entryBorder
  /-- Arts. 7(2) and 12: on the territory of the Member States. -/
  | inland
  deriving DecidableEq, Repr

/-- Arts. 6 to 8 and 12: the facts of a hit. -/
structure Hit where
  /-- Where the hit occurs. -/
  place : HitPlace
  /-- Art. 8: the return decision is accompanied by an entry ban. -/
  entryBan : Bool
  /-- Art. 12: the person holds a valid residence permit or long-stay visa of another Member
      State. -/
  permitOfOther : Bool
  deriving DecidableEq, Repr

/-- Arts. 6 to 8 and 12: the steps following a hit. -/
inductive Step where
  /-- Art. 6(1): send the confirmation of return. -/
  | confirmReturn
  /-- Art. 7(2): contact the issuing Member State immediately to determine the measures. -/
  | contactIssuing
  /-- Art. 8(a): issuing Member State deletes immediately and enters a refusal-of-entry alert. -/
  | deleteAndRefuse
  /-- Art. 8(b): issuing Member State deletes without delay. -/
  | delete
  /-- Art. 8, last subparagraph: entry decided under Regulation (EU) 2016/399. -/
  | entryDecision
  /-- Art. 12: consultation following the procedure of Art. 11. -/
  | consultArt12
  deriving DecidableEq, Repr

/-- Arts. 6(1), 7(2), 8 and 12: the steps following a hit. -/
def hitSteps (h : Hit) : List Step :=
  .contactIssuing ::
    (match h.place with
     | .exitBorder => [.confirmReturn]
     | .entryBorder => [if h.entryBan then .deleteAndRefuse else .delete, .entryDecision]
     | .inland => []) ++
    (if h.permitOfOther then [.consultArt12] else [])

/-- Art. 7(2): every hit leads to contact with the issuing Member State. -/
theorem contact_always (h : Hit) : Step.contactIssuing ∈ hitSteps h := by
  simp [hitSteps]

/-- Art. 8: on entry, the Member State of entry always decides on entry under the Schengen
    Borders Code. -/
theorem entry_decision (b p : Bool) :
    Step.entryDecision ∈ hitSteps ⟨.entryBorder, b, p⟩ := by
  cases b <;> cases p <;> decide

/-! ## Deletion (Arts. 6, 8 to 12 and 14, and Art. 19) -/

/-- Arts. 6(2), 8, 9, 11, 14 and 19: the grounds for deleting an alert on return. -/
inductive DeletionGround where
  /-- Art. 6(2): confirmation of return received. -/
  | returnConfirmed
  /-- Art. 8(a): hit on entry, entry ban. -/
  | entryHitWithBan
  /-- Art. 8(b): hit on entry, no entry ban. -/
  | entryHitWithoutBan
  /-- Art. 9(1)(f): intention or decision to grant a permit notified, entry ban. -/
  | permitWithBan
  /-- Art. 9(2): permit intended or granted, no entry ban. -/
  | permitWithoutBan
  /-- Art. 11, second sentence: return decision withdrawn after an Art. 11 finding. -/
  | withdrawnArt11
  /-- Art. 11(f): the granting Member State maintains the permit. -/
  | permitMaintainedArt11
  /-- Art. 14(1), first sentence: decision withdrawn or annulled. -/
  | decisionWithdrawnOrAnnulled
  /-- Art. 14(1), second sentence: compliant departure demonstrated. -/
  | departureDemonstrated
  /-- Art. 14(2): citizenship of a Member State or of a free movement State acquired. -/
  | citizenship
  /-- Art. 19 with Art. 39(5) of Regulation 2018/1861: review period expired, no extension. -/
  | reviewExpired
  deriving DecidableEq, Repr

/-- Arts. 6(2), 8, 9, 11, 14 and 19: how fast the alert is deleted on each ground. -/
def DeletionGround.urgency : DeletionGround → Urgency
  | .returnConfirmed => .withoutDelay
  | .entryHitWithBan => .immediately
  | .entryHitWithoutBan => .withoutDelay
  | .permitWithBan => .unqualified
  | .permitWithoutBan => .withoutDelay
  | .withdrawnArt11 => .immediately
  | .permitMaintainedArt11 => .immediately
  | .decisionWithdrawnOrAnnulled => .unqualified
  | .departureDemonstrated => .unqualified
  | .citizenship => .asSoonAsAware
  | .reviewExpired => .automatic

/-- Arts. 6, 8, 9, 11, 14 and 19: the facts bearing on deletion. -/
structure DeletionFacts where
  /-- Art. 6(2): confirmation of return received. -/
  confirmationReceived : Bool := false
  /-- Art. 8: hit on entry through an external border. -/
  entryHit : Bool := false
  /-- Arts. 6(2), 8 and 9: the return decision is accompanied by an entry ban. -/
  entryBan : Bool := false
  /-- Art. 9(1)(f) and 9(2): another Member State notified that it intends to grant or has
      granted a residence permit or long-stay visa. -/
  permitNotified : Bool := false
  /-- Art. 11: the issuing Member State withdrew the return decision. -/
  withdrawnArt11 : Bool := false
  /-- Art. 11(f): the granting Member State maintains the permit. -/
  permitMaintained : Bool := false
  /-- Art. 14(1): the decision was withdrawn or annulled. -/
  withdrawnOrAnnulled : Bool := false
  /-- Art. 14(1): the person demonstrated a compliant departure. -/
  departureDemonstrated : Bool := false
  /-- Art. 14(2): the person acquired the citizenship of a Member State or of a free movement
      State. -/
  citizenship : Bool := false
  /-- Art. 39(5) of Regulation 2018/1861: the review period expired without an extension. -/
  reviewExpired : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 6, 8, 9, 11, 14 and 19: the grounds that apply. -/
def deletionGrounds (f : DeletionFacts) : List DeletionGround :=
  (if f.confirmationReceived then [.returnConfirmed] else []) ++
  (if f.entryHit then [if f.entryBan then .entryHitWithBan else .entryHitWithoutBan] else []) ++
  (if f.permitNotified then [if f.entryBan then .permitWithBan else .permitWithoutBan]
   else []) ++
  (if f.withdrawnArt11 then [.withdrawnArt11] else []) ++
  (if f.permitMaintained then [.permitMaintainedArt11] else []) ++
  (if f.withdrawnOrAnnulled then [.decisionWithdrawnOrAnnulled] else []) ++
  (if f.departureDemonstrated then [.departureDemonstrated] else []) ++
  (if f.citizenship then [.citizenship] else []) ++
  (if f.reviewExpired then [.reviewExpired] else [])

/-- Arts. 6, 8, 9, 11, 14 and 19: the alert must be deleted. -/
def mustDelete (f : DeletionFacts) : Bool :=
  f.confirmationReceived || f.entryHit || f.permitNotified || f.withdrawnArt11 ||
    f.permitMaintained || f.withdrawnOrAnnulled || f.departureDemonstrated || f.citizenship ||
    f.reviewExpired

/-- Arts. 6(2) and 8(a): a refusal-of-entry alert under Art. 24(1)(b) of Regulation 2018/1861
    follows the deletion. -/
def refusalAlertFollows (f : DeletionFacts) : Bool :=
  f.entryBan && (f.confirmationReceived || f.entryHit)

/-- Arts. 6, 8 to 12 and 14: an alert with no deletion ground stays (non-vacuity witness). -/
theorem keep_default : mustDelete {} = false ∧ deletionGrounds {} = [] := by decide

/-- Art. 14(2): acquiring Union citizenship always ends the alert. -/
theorem delete_of_citizenship (f : DeletionFacts) (h : f.citizenship = true) :
    mustDelete f = true := by
  simp [mustDelete, h]

/-- Art. 14(1): a withdrawn or annulled decision always ends the alert. -/
theorem delete_of_withdrawn (f : DeletionFacts) (h : f.withdrawnOrAnnulled = true) :
    mustDelete f = true := by
  simp [mustDelete, h]

/-- Art. 6(2): a confirmation of return always ends the alert. -/
theorem delete_of_confirmation (f : DeletionFacts) (h : f.confirmationReceived = true) :
    mustDelete f = true := by
  simp [mustDelete, h]

/-- Arts. 6(2) and 8(a): a refusal-of-entry alert follows only where there is an entry ban. -/
theorem refusal_needs_ban (f : DeletionFacts) (h : refusalAlertFollows f = true) :
    f.entryBan = true := by
  simp only [refusalAlertFollows, Bool.and_eq_true] at h
  exact h.1

/-- Arts. 6(2) and 8: a refusal-of-entry alert only replaces an alert that is deleted. -/
theorem refusal_implies_delete (f : DeletionFacts) (h : refusalAlertFollows f = true) :
    mustDelete f = true := by
  obtain ⟨a, b, c, d, e, g, i, j, k, l⟩ := f
  cases a <;> cases b <;> simp_all [refusalAlertFollows, mustDelete]

/-- Art. 8: on entry the deletion is immediate with an entry ban and only without delay without
    one. -/
theorem entry_urgency :
    deletionGrounds { entryHit := true, entryBan := true } = [.entryHitWithBan] ∧
      deletionGrounds { entryHit := true } = [.entryHitWithoutBan] ∧
      DeletionGround.urgency .entryHitWithBan = .immediately ∧
      DeletionGround.urgency .entryHitWithoutBan = .withoutDelay := by decide

/-! ## Arts. 9 to 13: consultation between Member States -/

/-- Art. 9(1)(b): the issuing Member State replies within 10 calendar days. -/
def art9ReplyDays : Nat := 10

/-- Arts. 10(e) and 11(e): the granting Member State decides within 14 calendar days. -/
def responseDays : Nat := 14

/-- Arts. 10(e) and 11(e): an exceptional extension of at most 12 calendar days. -/
def maxExtensionDays : Nat := 12

/-- Arts. 9(1)(b), 10(e) and 11(e): the nominal last day (day number) of a period of `n`
    calendar days from receipt of the request (Art. 3(1) of Regulation 1182/71). -/
def nominalEnd (received : Date) (n : Nat) : Nat := (Period.days n).lastDay received

/-- Arts. 9(1)(b), 10(e) and 11(e): the same period, moved to the next working day under
    Art. 3(4) and (5) of Regulation 1182/71. -/
def consultationEnd (hol : List Date) (received : Date) (n : Nat) : Nat :=
  periodEnd hol received (.days n)

/-- Arts. 9 to 11: the rollover never shortens a period. -/
theorem nominal_le_consultationEnd (hol : List Date) (received : Date) (n : Nat) :
    nominalEnd received n ≤ consultationEnd hol received n :=
  lastDay_le_periodEnd hol received _

/-- Art. 9(1)(b): the nominal last day is ten days after receipt. -/
theorem art9_nominal (received : Date) :
    nominalEnd received art9ReplyDays = received.toDays + 10 := rfl

/-- Art. 9(1): the position of the issuing Member State. -/
inductive IssuingPosition where
  /-- Art. 9(1)(b): it objects in time. -/
  | objects
  /-- Art. 9(1)(c): it does not object, or is deemed not to object. -/
  | noObjection
  deriving DecidableEq, Repr

/-- Art. 9(1)(b) and (c): a reply on day `day` stating an objection or not; silence or a late
    reply means no objection. -/
def art9Position (lastDay : Nat) : Option (Nat × Bool) → IssuingPosition
  | some (day, objects) => if day ≤ lastDay && objects then .objects else .noObjection
  | none => .noObjection

/-- Art. 9(1)(c): silence means no objection. -/
theorem art9_silence (lastDay : Nat) : art9Position lastDay none = .noObjection := rfl

/-- Art. 9(1)(c): a late objection counts as no objection. -/
theorem art9_late (lastDay day : Nat) (h : lastDay < day) :
    art9Position lastDay (some (day, true)) = .noObjection := by
  have : ¬ day ≤ lastDay := by omega
  simp [art9Position, this]

/-- Art. 9(1)(f) and final subparagraph: the granting Member State decides; once it notifies the
    intention or decision to grant, the alert is deleted, whatever the issuing Member State's
    position. -/
def art9Deleted (grantNotified : Bool) (_position : IssuingPosition) : Bool := grantNotified

/-- Art. 9(1), final subparagraph: an objection does not prevent the grant and the deletion. -/
theorem art9_objection_not_binding :
    art9Deleted true .objects = true ∧ art9Deleted false .noObjection = false := by decide

/-- Arts. 10(e) and 11(e): a request to extend the time for the response. -/
structure ExtensionRequest where
  /-- Arts. 10(e) and 11(e): the request is reasoned and a decision was impossible in time. -/
  reasoned : Bool
  /-- The extension requested, in calendar days. -/
  days : Nat
  deriving DecidableEq, Repr

/-- Arts. 10(e) and 11(e): a lawful extension: reasoned, at most 12 calendar days. -/
def ExtensionRequest.lawful (e : ExtensionRequest) : Bool :=
  e.reasoned && 0 < e.days && e.days ≤ maxExtensionDays

/-- Arts. 10(e) and 11(e): the days the granting Member State has, an unlawful extension
    request leaving the 14 days unchanged. -/
def totalResponseDays : Option ExtensionRequest → Nat
  | some e => if e.lawful then responseDays + e.days else responseDays
  | none => responseDays

/-- Arts. 10(e) and 11(e): never more than 26 calendar days. -/
theorem totalResponseDays_le (ext : Option ExtensionRequest) : totalResponseDays ext ≤ 26 := by
  cases ext with
  | none => decide
  | some e =>
    cases hl : e.lawful with
    | false => simp [totalResponseDays, hl, responseDays]
    | true =>
      have h2 : e.days ≤ 12 := by
        simp only [ExtensionRequest.lawful, Bool.and_eq_true, decide_eq_true_eq] at hl
        have := hl.2
        unfold maxExtensionDays at this
        omega
      simp [totalResponseDays, hl, responseDays] <;> omega

/-- Arts. 10(e) and 11(e): never fewer than 14 calendar days. -/
theorem le_totalResponseDays (ext : Option ExtensionRequest) : 14 ≤ totalResponseDays ext := by
  cases ext with
  | none => decide
  | some e =>
    cases hl : e.lawful <;> simp [totalResponseDays, hl, responseDays]

/-- Arts. 10(e) and 11(e): the extension is "exceptional" and must be reasoned (counterexample:
    an unreasoned request does not extend the time). -/
theorem unreasoned_no_extension : totalResponseDays (some ⟨false, 12⟩) = 14 := by decide

/-- Arts. 10(f) and 11(f): the reply of the granting Member State. -/
inductive GrantingReply where
  /-- It maintains the residence permit or long-stay visa. -/
  | maintains
  /-- It withdraws the residence permit or long-stay visa. -/
  | withdraws
  deriving DecidableEq, Repr

/-- Art. 10: the outcome for the alert to be entered. -/
inductive Art10Outcome where
  /-- Art. 10(f): the alert is not entered. -/
  | alertBarred
  /-- The permit is withdrawn: the alert may be entered. -/
  | alertAllowed
  /-- No reply: the text gives no consequence. -/
  | undetermined
  deriving DecidableEq, Repr

/-- Art. 10(f): the outcome of the prior consultation. -/
def art10Outcome : Option GrantingReply → Art10Outcome
  | some .maintains => .alertBarred
  | some .withdraws => .alertAllowed
  | none => .undetermined

/-- Art. 10 against Art. 9(1)(c): silence is no objection under Art. 9 but has no stated effect
    under Art. 10 (counterexample to "silence always means consent"). -/
theorem art10_silence :
    art9Position 0 none = .noObjection ∧ art10Outcome none = .undetermined := by decide

/-- Art. 11: the issuing Member State's choice once it emerges that the person holds a permit of
    another Member State. -/
inductive Art11Choice where
  /-- Art. 11, second sentence: it withdraws the return decision. -/
  | withdraw
  /-- Art. 11, third sentence: it maintains a decision issued under Art. 6(2) of Directive
      2008/115/EC. -/
  | maintain
  deriving DecidableEq, Repr

/-- Art. 11: the deletion that follows, with its urgency, if any. -/
def art11Deletion : Art11Choice → Option GrantingReply → Option Urgency
  | .withdraw, _ => some .immediately
  | .maintain, some .maintains => some .immediately
  | _, _ => none

/-- Art. 11: every deletion under Art. 11 is immediate. -/
theorem art11_immediate (c : Art11Choice) (r : Option GrantingReply) (u : Urgency)
    (h : art11Deletion c r = some u) : u = .immediately := by
  cases c <;> cases r <;> (try rename_i x; cases x) <;> simp_all [art11Deletion]

/-- Art. 11: if the permit is withdrawn, the alert stays. -/
theorem art11_permit_withdrawn : art11Deletion .maintain (some .withdraws) = none := rfl

/-- Arts. 9 to 12: which consultation applies. -/
inductive Procedure where
  /-- Art. 9(1): prior consultation before a permit, alert with an entry ban. -/
  | art9Consult
  /-- Art. 9(2): information only, alert without an entry ban. -/
  | art9Inform
  /-- Art. 10: prior consultation before entering an alert. -/
  | art10
  /-- Art. 11: a posteriori consultation. -/
  | art11
  /-- Art. 12: consultation after a hit, through Art. 11. -/
  | art12
  deriving DecidableEq, Repr

/-- Arts. 9 to 12: the stage at which two Member States meet. -/
inductive Stage where
  /-- Art. 9: another Member State considers granting or extending a permit. -/
  | permitConsidered (entryBan : Bool)
  /-- Art. 10: the issuing Member State considers entering an alert on a permit holder. -/
  | alertConsidered
  /-- Art. 11: it emerges that an alert was entered on a permit holder. -/
  | alertFound
  /-- Art. 12: a third Member State has a hit on a permit holder. -/
  | hitOnHolder
  deriving DecidableEq, Repr

/-- Arts. 9 to 12: the procedure for each stage. -/
def procedure : Stage → Procedure
  | .permitConsidered true => .art9Consult
  | .permitConsidered false => .art9Inform
  | .alertConsidered => .art10
  | .alertFound => .art11
  | .hitOnHolder => .art12

/-- Art. 12, points (a) to (c): the steps of the consultation after a hit. -/
inductive Art12Step where
  /-- Art. 12(a): the executing Member State informs the issuing Member State. -/
  | inform
  /-- Art. 12(b): the issuing Member State starts the Art. 11 procedure. -/
  | runArt11
  /-- Art. 12(c): the issuing Member State notifies the outcome. -/
  | notifyOutcome
  deriving DecidableEq, Repr

/-- Art. 12: the steps, in order. -/
def art12Steps : List Art12Step := [.inform, .runArt11, .notifyOutcome]

/-- Art. 13: a deadline under Arts. 8 to 12 was not met (no reply, or a reply after the last
    day). -/
def deadlineMissed (lastDay : Nat) : Option Nat → Bool
  | some day => lastDay < day
  | none => true

/-- Art. 13: the number of missed deadlines reported to eu-LISA. -/
def missedCount (xs : List (Nat × Option Nat)) : Nat :=
  (xs.filter (fun x => deadlineMissed x.1 x.2)).length

/-- Art. 13: the count never exceeds the number of exchanges. -/
theorem missedCount_le (xs : List (Nat × Option Nat)) : missedCount xs ≤ xs.length :=
  List.length_filter_le _ _

/-! ## Arts. 6(3), 13 and 16: statistics -/

/-- Arts. 6(3), 13 and 16: how often statistics are produced. -/
inductive Periodicity where
  /-- Art. 16. -/
  | daily
  /-- Art. 16. -/
  | monthly
  /-- Art. 6(3). -/
  | quarterly
  /-- Arts. 13 and 16. -/
  | annual
  deriving DecidableEq, Repr

/-- Arts. 6(3), 13 and 16: the statistics duties. -/
inductive Statistics where
  /-- Art. 6(3): Member States on confirmed returns and removals. -/
  | confirmedReturns
  /-- Art. 13: Member States on exchanges and missed deadlines. -/
  | exchanges
  /-- Art. 16: eu-LISA on alerts entered, suspensions, Art. 7(1) notifications, deletions. -/
  | alerts
  deriving DecidableEq, Repr

/-- Arts. 6(3), 13 and 16: the periodicity of each statistic. -/
def Statistics.periodicity : Statistics → List Periodicity
  | .confirmedReturns => [.quarterly]
  | .exchanges => [.annual]
  | .alerts => [.daily, .monthly, .annual]

/-- Arts. 6(3) and 16: the statistics contain no personal data; Art. 13 says nothing on this,
    and its statistics are read as also free of personal data (assumption). -/
def Statistics.personalData (_ : Statistics) : Bool := false

/-! ## Art. 15: transfer to third countries -/

/-- Art. 15(1): the data that may be transferred, points (a) to (h) and (q) to (w). -/
def transferable : List DataItem :=
  [.surnames, .forenames, .namesAtBirth, .previousNames, .placeOfBirth, .dateOfBirth, .gender,
   .nationalities, .documentCategory, .documentCountry, .documentNumbers, .documentIssueDate,
   .facialImages, .dactyloscopic, .documentCopy]

/-- Art. 15(1): fifteen points. -/
theorem transferable_length : transferable.length = 15 := rfl

/-- Art. 15: the facts of a transfer. -/
structure Transfer where
  /-- Art. 15(1): the data transferred. -/
  items : List DataItem
  /-- Art. 15(1): the issuing Member State agrees. -/
  issuingAgrees : Bool
  /-- Art. 15(2): Union law (Chapter V of Regulation 2016/679), readmission agreements and
      national law are complied with. -/
  lawful : Bool
  /-- Art. 15(3)(a): solely to identify and document the person in view of return. -/
  identificationPurpose : Bool
  /-- Art. 15(3)(b): the person was informed. -/
  informed : Bool
  /-- Art. 15(5): enforcement suspended or postponed on non-refoulement grounds. -/
  nonRefoulementSuspension : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) to (3) and (5): the transfer is allowed. -/
def Transfer.allowed (t : Transfer) : Bool :=
  t.items.all (fun i => transferable.contains i) && t.issuingAgrees && t.lawful &&
    t.identificationPurpose && t.informed && !t.nonRefoulementSuspension

/-- Art. 15(5): no transfer where enforcement was suspended on non-refoulement grounds. -/
theorem no_transfer_nonRefoulement (t : Transfer) (h : t.nonRefoulementSuspension = true) :
    t.allowed = false := by
  simp [Transfer.allowed, h]

/-- Art. 15(1): data outside points (a) to (h) and (q) to (w) are never transferred. -/
theorem no_transfer_other (t : Transfer) (i : DataItem) (hi : transferable.contains i = false)
    (h : i ∈ t.items) : t.allowed = false := by
  have h1 : t.items.all (fun i => transferable.contains i) = false := by
    rw [Bool.eq_false_iff]
    intro hall
    rw [List.all_eq_true] at hall
    rw [hall i h] at hi
    exact Bool.noConfusion hi
  rw [Transfer.allowed, h1]
  simp

/-! ## Art. 17: access -/

/-- Art. 17 with Art. 34(1) to (3) of Regulation 2018/1861: the purposes of access. -/
inductive Purpose where
  /-- Art. 34(1)(a): border control. -/
  | borderControl
  /-- Art. 34(1)(b): police and customs checks. -/
  | policeChecks
  /-- Art. 34(1)(c): terrorist and other serious criminal offences. -/
  | seriousCrime
  /-- Art. 34(1)(d): entry, stay, residence permits, long-stay visas and return. -/
  | entryStayReturn
  /-- Art. 34(1)(e): security checks on applicants for international protection. -/
  | protectionChecks
  /-- Art. 34(1)(f): visa applications. -/
  | visas
  /-- Art. 34(2): naturalisation. -/
  | naturalisation
  /-- Art. 34(3): judicial tasks. -/
  | judicial
  /-- Art. 17(2): preventing and combating migrant smuggling and facilitation. -/
  | migrantSmuggling
  /-- Art. 17(3): border checks, border surveillance and return operations. -/
  | borderAndReturnOperations
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17: who asks for access. -/
inductive Accessor where
  /-- Art. 17(1), Art. 34(1): national authorities responsible for identifying third-country
      nationals. -/
  | identificationAuthority
  /-- Art. 17(1), Art. 34(2): naturalisation authorities. -/
  | naturalisationAuthority
  /-- Art. 17(1), Art. 34(3): judicial authorities. -/
  | judicialAuthority
  /-- Art. 17(2): Europol, within its mandate. -/
  | europol
  /-- Art. 17(3): European Border and Coast Guard teams; whether they use the Agency's technical
      interface. -/
  | ebcgTeam (viaInterface : Bool)
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17(1) to (3): access to and search of return alerts. -/
def mayAccess : Accessor → Purpose → Bool
  | .identificationAuthority, .borderControl => true
  | .identificationAuthority, .policeChecks => true
  | .identificationAuthority, .seriousCrime => true
  | .identificationAuthority, .entryStayReturn => true
  | .identificationAuthority, .protectionChecks => true
  | .identificationAuthority, .visas => true
  | .naturalisationAuthority, .naturalisation => true
  | .judicialAuthority, .judicial => true
  | .europol, .migrantSmuggling => true
  | .ebcgTeam v, .borderAndReturnOperations => v
  | _, _ => false

/-- Art. 17(1): access is reserved to the listed authorities. -/
theorem other_no_access (p : Purpose) : mayAccess .other p = false := by
  cases p <;> rfl

/-- Art. 17(2): Europol accesses return alerts only against migrant smuggling and facilitation. -/
theorem europol_purpose (p : Purpose) (h : mayAccess .europol p = true) :
    p = .migrantSmuggling := by
  cases p <;> simp_all [mayAccess]

/-- Art. 17(3): teams act only through the Agency's technical interface. -/
theorem ebcg_interface (p : Purpose) : mayAccess (.ebcgTeam false) p = false := by
  cases p <;> rfl

/-! ## Art. 19: Regulation 2018/1861, and the review period of its Art. 39 -/

/-- Art. 19: the whole articles of Regulation 2018/1861 that apply (6 to 19, 21, 23, 32, 33 and
    38 to 60). -/
def appliedArticles : List Nat :=
  (List.range 14).map (· + 6) ++ [21, 23, 32, 33] ++ (List.range 23).map (· + 38)

/-- Art. 19: the paragraphs of Regulation 2018/1861 that apply (20(3), 20(4) and 34(5)). -/
def appliedParagraphs : List (Nat × Nat) := [(20, 3), (20, 4), (34, 5)]

/-- Art. 19 (as replaced by Regulation 2021/1152): the inserted Arts. 36a to 36c apply. -/
def appliedInserted : List String := ["36a", "36b", "36c"]

/-- Art. 19: the review period (Art. 39) and deletion articles apply, but Art. 34 applies only
    in its paragraph 5 (access is governed by Art. 17 here). -/
theorem art19_scope :
    39 ∈ appliedArticles ∧ 60 ∈ appliedArticles ∧ 34 ∉ appliedArticles ∧
      24 ∉ appliedArticles ∧ appliedArticles.length = 41 := by decide

/-- Art. 19 with Art. 39(2) and (3) of Regulation 2018/1861: the review period in months: three
    years, five where the national decision is valid for longer than three years, or a shorter
    national period. -/
def reviewMonths (longerValidity : Bool) (nationalShorter : Option Nat) : Nat :=
  let base := if longerValidity then 60 else 36
  match nationalShorter with
  | some m => min m base
  | none => base

/-- Art. 39(2) of Regulation 2018/1861: never more than five years. -/
theorem reviewMonths_le (lv : Bool) (ns : Option Nat) : reviewMonths lv ns ≤ 60 := by
  cases lv <;> cases ns <;> simp [reviewMonths] <;> omega

/-- Art. 39(3) of Regulation 2018/1861: a national period can only shorten the review period. -/
theorem reviewMonths_national (lv : Bool) (m : Nat) :
    reviewMonths lv (some m) ≤ reviewMonths lv none := by
  cases lv <;> simp [reviewMonths] <;> omega

/-- Art. 39(2) and (4) of Regulation 2018/1861: the date by which the alert is reviewed, from its
    entry (or from an extension decision). -/
def reviewDue (start : Date) (longerValidity : Bool) (nationalShorter : Option Nat) : Date :=
  start.addMonths (reviewMonths longerValidity nationalShorter)

/-- Art. 39(2) of Regulation 2018/1861: the review date never precedes the entry. -/
theorem start_le_reviewDue {start : Date} (hd : start.Valid) (lv : Bool) (ns : Option Nat) :
    start ≤ reviewDue start lv ns :=
  Date.toDays_le_addMonths hd _

/-- Art. 39(5) of Regulation 2018/1861: automatic deletion after the review period unless an
    extension was communicated to CS-SIS. -/
def deletedAutomatically (due today : Date) (extended : Bool) : Bool :=
  !extended && decide (due < today)

/-- Art. 39(5) of Regulation 2018/1861: CS-SIS warns of the scheduled deletion four months in
    advance. -/
def noticeTimely (notice due : Date) : Bool := decide (notice.addMonths 4 ≤ due)

/-- Art. 39(7) of Regulation 2018/1861: the authority has 15 calendar days to answer a SIRENE
    Bureau's notice that the alert has achieved its purpose. -/
def sireneReplyDays : Nat := 15

/-- Art. 39(7) of Regulation 2018/1861: without a reply by the end of the 15 days, the SIRENE
    Bureau ensures deletion; a timely reply keeps the alert only if it states reasons for
    retention. -/
def sireneDeletion (lastDay : Nat) : Option (Nat × Bool) → Bool
  | some (day, reasonsForRetention) => !(day ≤ lastDay && reasonsForRetention)
  | none => true

/-- Art. 39(7) of Regulation 2018/1861: silence leads to deletion (contrast with Art. 9(1)(c)
    here, where silence favours the other Member State). -/
theorem sirene_silence (lastDay : Nat) : sireneDeletion lastDay none = true := rfl

/-! ## Completion: Arts. 1, 2, 5, 13 and 15 to 19 -/

/-- Art. 1: the Regulation covers entry and processing of return alerts and supplementary
information exchange. -/
inductive Scope where
  | entryAndProcessing
  | supplementaryInformation
  deriving DecidableEq, Repr

/-- Art. 2: source instrument of each defined term. -/
inductive Source where
  | returnDirective2008_115
  | sisRegulation2018_1861
  | gdpr2016_679
  | schengenBordersCode2016_399
  | schengenConvention
  | thisRegulation
  deriving DecidableEq, Repr

def definitionSource : String → Source
  | "return" => .returnDirective2008_115
  | "third-country national" => .returnDirective2008_115
  | "removal" => .returnDirective2008_115
  | "voluntary departure" => .returnDirective2008_115
  | "alert" => .sisRegulation2018_1861
  | "supplementary information" => .sisRegulation2018_1861
  | "issuing Member State" => .sisRegulation2018_1861
  | "granting Member State" => .sisRegulation2018_1861
  | "executing Member State" => .sisRegulation2018_1861
  | "CS-SIS" => .sisRegulation2018_1861
  | "hit" => .sisRegulation2018_1861
  | "personal data" => .gdpr2016_679
  | "residence permit" => .schengenBordersCode2016_399
  | "threat to public health" => .schengenBordersCode2016_399
  | "external borders" => .schengenBordersCode2016_399
  | "long-stay visa" => .schengenConvention
  | _ => .thisRegulation

/-- Art. 2(3): a return decision declares the stay illegal and imposes an obligation to return. -/
def isReturnDecision (declaresStayIllegal imposesReturn : Bool) : Bool :=
  declaresStayIllegal && imposesReturn

/-- Art. 5: the SIRENE Bureau of Art. 7 of Regulation 2018/1861 exchanges supplementary information. -/
def supplementaryInformationAuthority : String := "SIRENE Bureau"

/-- Art. 13: annual statistics to eu-LISA on Arts. 8 to 12 exchanges and missed deadlines. -/
def art13Periodicity : Periodicity := .annual

/-- Art. 15(4): transfers never prejudice non-refoulement or the Art. 30 Directive 2013/32
disclosure ban for protection applicants and beneficiaries. -/
def transferRespectsProtection (t : Transfer) (protectionApplicant breachesArt30 : Bool) : Bool :=
  t.allowed && !(protectionApplicant && breachesArt30)

theorem art30_blocks (t : Transfer) : transferRespectsProtection t true true = false := by
  simp [transferRespectsProtection]

/-- Art. 15(6): transfers, including under Art. 49(1)(d) GDPR, are monitored by the supervisory
authorities of Art. 51(1) GDPR. -/
def transferMonitor : String := "independent supervisory authorities (Art. 51(1) GDPR)"

/-- Art. 18: evaluation within two years of the start of application, with synergies with the
Entry/Exit System Regulation 2017/2226. -/
theorem evaluation_two_years : evaluationDue = ⟨2025, 3, 7⟩ := by decide

def evaluationCovers : List String := ["application of this Regulation", "synergies with Regulation 2017/2226"]

/-- Art. 19: what is not laid down here follows the listed provisions of Regulation 2018/1861. -/
def governedBy2018_1861 (laidDownHere : Bool) : Bool := !laidDownHere

end EuLaw.Migration.SISReturn
