import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2016/679 (GDPR): personal data breaches, Arts. 33 and 34

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>. As of
10 December 2026 EUR-Lex lists no consolidated version other than the original act (only
corrigenda), so Arts. 33 and 34 are in their 2016 wording.

Pending proposal, not modelled: the Digital Omnibus proposal COM(2025) 837 of 19 November 2025
(<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52025PC0837>, Art. 3(8)) would
replace Art. 33(1): notification to the supervisory authority only for breaches "likely to result
in a high risk", within 96 hours instead of 72, through the single-entry point of Art. 23a of
Directive (EU) 2022/2555. It was not adopted at the date above (the Council had a negotiating
position, the Parliament had not). If adopted, the change is a new threshold in
`obligations.notifyAuthority` and a new constant in `deadline`.

* Art. 33(1): the controller notifies the breach to the supervisory authority without undue delay
  and, where feasible, not later than 72 hours after having become aware of it, unless the breach
  is unlikely to result in a risk to the rights and freedoms of natural persons. A notification
  made after 72 hours is accompanied by reasons for the delay.
* Art. 33(2): the processor notifies the controller without undue delay after becoming aware of
  the breach. There is no risk threshold (EDPB Guidelines 9/2022, para. 44: the processor does not
  assess the risk first).
* Art. 33(4): information may be provided in phases without undue further delay.
* Art. 33(5): every breach is documented, whatever the risk.
* Art. 34(1): where the breach is likely to result in a high risk, the controller communicates it
  to the data subject without undue delay.
* Art. 34(3): no communication is required if (a) the data were protected, for example encrypted,
  (b) subsequent measures ensure the high risk is no longer likely to materialise, or (c) it would
  involve disproportionate effort; in case (c) there is a public communication instead.
* Art. 34(4): the supervisory authority may require the communication, or decide that a condition
  of Art. 34(3) is met.

## The 72 hours

Time is counted in minutes on one clock (`minuteOf` builds a time from a `Date`). The EDPB, in
footnote 27 of its Guidelines 9/2022 on personal data breach notification, version 2.0 of
28 March 2023
(<https://www.edpb.europa.eu/system/files/2023-04/edpb_guidelines_202209_personal_data_breach_notification_v2.0_en.pdf>),
refers to Regulation (EEC, Euratom) No 1182/71 for the 72 hours. Under that Regulation:

* Art. 3(1): for a period in hours calculated from an event, the hour during which the event
  occurs does not count;
* Art. 3(2)(a): the period starts at the beginning of the first hour and ends with the expiry of
  its last hour;
* Art. 3(3): Saturdays, Sundays and public holidays count;
* Art. 3(4) (extension to the next working day) applies only to periods "expressed otherwise than
  in hours", so not here.

So a controller who becomes aware at 14:30 on a Friday has until the end of 14:59 on the Monday:
the period runs from 15:00 on Friday for 72 whole hours, across the weekend, and in clock time is
between 72 and 73 hours long. The day rules of `EuLaw.Time.Reg1182_71` are not used. The EDPB
guidelines say nothing more specific about weekends; the result follows from Art. 3(3).

Assumptions:
* Regulation 1182/71 (an act of the Council) applies to an act of the Parliament and the Council,
  as the EDPB reference implies.
* The risk level is an input: it is the controller's assessment (EDPB Guidelines 9/2022,
  Section IV), not computed here.
* An Art. 34(4) decision that a condition of Art. 34(3) is met has the same effect as the
  controller meeting that condition; a requirement to communicate overrides every exemption,
  including disproportionate effort, and applies even if the controller assessed the risk as
  below high.
* "Where feasible" and "without undue delay" are not decidable from the facts: `onTime` checks
  only the 72-hour limit, and a late notification is formally complete if it carries reasons
  (whether the reasons are acceptable is for the supervisory authority).

Not modelled: the definition of a personal data breach (Art. 4(12)) and when a controller
becomes "aware" (EDPB: a reasonable degree of certainty); the content of the notification
(Art. 33(3)) and of the communication (Art. 34(2)); the competent authority (Arts. 55, 56);
joint controllers (Art. 26); sectoral regimes such as Directive 2002/58/EC and Regulation (EU)
No 611/2013; notification under NIS2 (Directive (EU) 2022/2555).
-/

namespace EuLaw.GDPR.Breach

open EuLaw.Time

/-! ## Facts -/

/-- The risk to the rights and freedoms of natural persons (Arts. 33(1) and 34(1)). -/
inductive RiskLevel where
  /-- Unlikely to result in a risk: no notification (Art. 33(1), "unless"). -/
  | unlikely
  /-- A risk, but not a high one. -/
  | risk
  /-- Likely to result in a high risk (Art. 34(1)). -/
  | highRisk
  deriving DecidableEq, Repr

/-- Severity rank: 0, 1, 2. -/
def RiskLevel.rank : RiskLevel → Nat
  | .unlikely => 0
  | .risk => 1
  | .highRisk => 2

instance : LE RiskLevel := ⟨fun a b => a.rank ≤ b.rank⟩

instance (a b : RiskLevel) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))

/-- Art. 34(3): conditions under which the communication to the data subject is not required. -/
inductive Exemption where
  /-- (a) protection measures applied to the data, rendering them unintelligible (encryption). -/
  | a_unintelligible
  /-- (b) subsequent measures ensure the high risk is no longer likely to materialise. -/
  | b_riskNoLongerLikely
  /-- (c) disproportionate effort: a public communication is made instead. -/
  | c_disproportionateEffort
  deriving DecidableEq, Repr

/-- Art. 34(4): decision of the supervisory authority. -/
inductive AuthorityDecision where
  /-- The authority requires the controller to communicate the breach to the data subjects. -/
  | requireCommunication
  /-- The authority decides that a condition of Art. 34(3) is met. -/
  | conditionMet (e : Exemption)
  deriving DecidableEq, Repr

/-- A personal data breach, as the controller knows it. -/
structure Breach where
  /-- The controller's risk assessment. -/
  risk : RiskLevel
  /-- Minute at which the controller became aware of the breach. -/
  awareAt : Nat
  /-- Art. 34(3) conditions met on the facts. -/
  exemptions : List Exemption := []
  /-- Art. 34(4) decision, if any. -/
  authority : Option AuthorityDecision := none
  /-- Art. 33(2): minute at which a processor became aware, if the breach occurred at a
      processor. -/
  processorAwareAt : Option Nat := none
  deriving Repr

/-! ## Obligations -/

/-- What the controller (and processor) must do. -/
structure Obligations where
  /-- Art. 33(5): document the breach. -/
  document : Bool
  /-- Art. 33(1): notify the supervisory authority. -/
  notifyAuthority : Bool
  /-- Art. 34(1): communicate the breach to the data subjects directly. -/
  communicateSubjects : Bool
  /-- Art. 34(3)(c): public communication or similar measure instead. -/
  publicCommunication : Bool
  /-- Art. 33(2): the processor notifies the controller. -/
  processorNotifiesController : Bool
  deriving DecidableEq, Repr

/-- Pointwise comparison: every obligation of `o` is also an obligation of `p`. -/
def Obligations.le (o p : Obligations) : Prop :=
  (o.document = true → p.document = true) ∧
  (o.notifyAuthority = true → p.notifyAuthority = true) ∧
  (o.communicateSubjects = true → p.communicateSubjects = true) ∧
  (o.publicCommunication = true → p.publicCommunication = true) ∧
  (o.processorNotifiesController = true → p.processorNotifiesController = true)

/-- Art. 34(4): the authority has required the communication. -/
def Breach.required (b : Breach) : Bool := b.authority == some .requireCommunication

/-- Art. 34(3), with Art. 34(4): the condition is met, either on the facts or by decision of the
    authority, and the authority has not required the communication. -/
def Breach.exempt (b : Breach) (e : Exemption) : Bool :=
  !b.required && (b.exemptions.contains e || b.authority == some (.conditionMet e))

/-- Arts. 34(1), 34(3)(a), (b) and 34(4): the data subjects must be informed, directly or
    publicly. -/
def Breach.mustInform (b : Breach) : Bool :=
  (b.required || b.risk == .highRisk) &&
    !b.exempt .a_unintelligible && !b.exempt .b_riskNoLongerLikely

/-- Arts. 33 and 34: the obligations arising from a breach. -/
def obligations (b : Breach) : Obligations where
  document := true
  notifyAuthority := b.risk != .unlikely
  communicateSubjects := b.mustInform && !b.exempt .c_disproportionateEffort
  publicCommunication := b.mustInform && b.exempt .c_disproportionateEffort
  processorNotifiesController := b.processorAwareAt.isSome

/-! ## Time limit (Art. 33(1), with Regulation 1182/71 Art. 3(1) to (3)) -/

/-- A moment on the clock: minute `m` of hour `h` of the day `d`. -/
def minuteOf (d : Date) (h m : Nat) : Nat := d.toDays * 1440 + h * 60 + m

/-- First minute after a period of `hours` hours calculated from an event at minute `t`: the hour
    of the event does not count (Art. 3(1)), the period starts at the beginning of the next hour
    and ends with the expiry of its last hour (Art. 3(2)(a)). -/
def hourPeriodEnd (hours t : Nat) : Nat := (t / 60 + 1 + hours) * 60

/-- Art. 33(1): first minute after the 72 hours. -/
def deadline (b : Breach) : Nat := hourPeriodEnd 72 b.awareAt

/-- Art. 33(1): the moment by which the supervisory authority must be notified (if it must). -/
def notificationDue (b : Breach) : Option Nat :=
  if (obligations b).notifyAuthority then some (deadline b) else none

/-- A notification sent at minute `t` is within the 72 hours. -/
def onTime (b : Breach) (t : Nat) : Bool := t < deadline b

/-- Art. 33(1) second subparagraph: reasons for the delay are needed. -/
def reasonsRequired (b : Breach) (t : Nat) : Bool := (obligations b).notifyAuthority && !onTime b t

/-- A notification to the supervisory authority. -/
structure Notification where
  /-- Minute at which the (first) notification is sent. -/
  sentAt : Nat
  /-- Art. 33(1): accompanied by reasons for the delay. -/
  reasonsForDelay : Bool := false
  /-- Art. 33(4): minutes at which further information is provided in phases. -/
  phases : List Nat := []
  deriving Repr

/-- Art. 33(1) and (4), formal check only: a notification is on time or gives reasons, and later
    phases come after the first notification. Whether there was undue delay is not decided. -/
def formallyCompliant (b : Breach) (n : Notification) : Bool :=
  (onTime b n.sentAt || n.reasonsForDelay) && n.phases.all (n.sentAt ≤ ·)

/-! ## Theorems -/

theorem rank_le_two (r : RiskLevel) : r.rank ≤ 2 := by cases r <;> decide

/-- A higher risk level never reduces the obligations (Arts. 33 and 34). -/
theorem higher_risk_more_obligations (b : Breach) {r₁ r₂ : RiskLevel} (h : r₁ ≤ r₂) :
    (obligations { b with risk := r₁ }).le (obligations { b with risk := r₂ }) := by
  have h' : r₁.rank ≤ r₂.rank := h
  cases r₁ <;> cases r₂ <;> simp [RiskLevel.rank] at h' <;>
    first
    | exact ⟨id, id, id, id, id⟩
    | simp (config := { contextual := true }) [obligations, Obligations.le, Breach.mustInform,
        Breach.exempt, Breach.required]

/-- Art. 33(1): a breach likely to result in a high risk must always be notified to the
    supervisory authority. -/
theorem highRisk_notifies (b : Breach) (h : b.risk = .highRisk) :
    (obligations b).notifyAuthority = true := by
  simp [obligations, h]

/-- The Art. 34(3) exemptions and the Art. 34(4) decisions remove (at most) the communication to
    the data subjects, never the Art. 33 notification to the authority. -/
theorem exemptions_keep_notification (b : Breach) (es : List Exemption)
    (d : Option AuthorityDecision) :
    (obligations { b with exemptions := es, authority := d }).notifyAuthority =
      (obligations b).notifyAuthority := rfl

/-- Every breach is documented (Art. 33(5)). -/
theorem always_documented (b : Breach) : (obligations b).document = true := rfl

/-- A breach unlikely to result in a risk needs no notification to the authority. -/
theorem unlikely_no_notification (b : Breach) (h : b.risk = .unlikely) :
    notificationDue b = none := by
  simp [notificationDue, obligations, h]

/-- Without an authority decision, a breach below high risk needs no communication to the data
    subjects (Art. 34(1)). -/
theorem below_high_no_communication (b : Breach) (h : b.risk ≠ .highRisk)
    (hd : b.authority = none) :
    (obligations b).communicateSubjects = false ∧ (obligations b).publicCommunication = false := by
  simp [obligations, Breach.mustInform, Breach.required, hd, h]

/-- Art. 34(3)(c): with disproportionate effort, the data subjects are still informed, publicly,
    whenever they would otherwise have been informed directly. -/
theorem disproportionate_effort_public (b : Breach) (hm : b.mustInform = true)
    (hc : b.exempt .c_disproportionateEffort = true) :
    (obligations b).publicCommunication = true := by
  simp [obligations, hm, hc]

/-- Art. 34(4): a requirement of the authority overrides every exemption of Art. 34(3). -/
theorem authority_requirement_overrides (b : Breach)
    (h : b.authority = some .requireCommunication) :
    (obligations b).communicateSubjects = true := by
  simp [obligations, Breach.mustInform, Breach.exempt, Breach.required, h]

/-- Art. 33(2): the processor's obligation does not depend on the risk. -/
theorem processor_independent_of_risk (b : Breach) (r : RiskLevel) :
    (obligations { b with risk := r }).processorNotifiesController =
      (obligations b).processorNotifiesController := rfl

/-- The 72 hours always last at least 72 full hours of clock time after awareness... -/
theorem deadline_gt (t : Nat) : t + 72 * 60 < hourPeriodEnd 72 t := by
  unfold hourPeriodEnd; omega

/-- ...and at most 73 (Regulation 1182/71 Art. 3(1): the hour of awareness does not count). -/
theorem deadline_le (t : Nat) : hourPeriodEnd 72 t ≤ t + 73 * 60 := by
  unfold hourPeriodEnd; omega

/-- A notification sent within 72 hours of clock time after awareness is always on time. -/
theorem within_72_onTime (b : Breach) (t : Nat) (h : t ≤ b.awareAt + 72 * 60) :
    onTime b t = true := by
  have := deadline_gt b.awareAt
  unfold onTime deadline
  exact decide_eq_true (by omega)

/-- Counted in whole hours since awareness: notifying `k ≤ 72` hours later is on time. -/
theorem hours_le_72_onTime (b : Breach) (k : Nat) (hk : k ≤ 72) :
    onTime b (b.awareAt + k * 60) = true :=
  within_72_onTime b _ (by omega)

/-- More than 73 hours after awareness is always late. -/
theorem after_73_late (b : Breach) (t : Nat) (h : b.awareAt + 73 * 60 ≤ t) :
    onTime b t = false := by
  have := deadline_le b.awareAt
  unfold onTime deadline
  exact decide_eq_false (by omega)

/-- Notifying earlier never makes a timely notification late. -/
theorem onTime_earlier (b : Breach) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) (h₂ : onTime b t₂ = true) :
    onTime b t₁ = true := by
  simp only [onTime, decide_eq_true_eq] at h₂ ⊢
  omega

/-- A notification within 72 hours needs no reasons for delay. -/
theorem within_72_no_reasons (b : Breach) (t : Nat) (h : t ≤ b.awareAt + 72 * 60) :
    reasonsRequired b t = false := by
  simp [reasonsRequired, within_72_onTime b t h]

/-! ## Tests -/

/-- Friday 4 December 2026, 14:30: the controller becomes aware of a ransomware attack that
    exposes unencrypted customer data (risk, not high). -/
def ransomware : Breach := { risk := .risk, awareAt := minuteOf ⟨2026, 12, 4⟩ 14 30 }

#guard weekdayOfDays (Date.toDays ⟨2026, 12, 4⟩) == .friday
-- The 72 hours run from 15:00 on Friday, across the weekend, to the end of 14:59 on Monday.
#guard notificationDue ransomware == some (minuteOf ⟨2026, 12, 7⟩ 15 0)
#guard onTime ransomware (minuteOf ⟨2026, 12, 7⟩ 14 59)
#guard !onTime ransomware (minuteOf ⟨2026, 12, 7⟩ 15 0)
-- Notified on Monday at 16:00: reasons for the delay are needed.
#guard reasonsRequired ransomware (minuteOf ⟨2026, 12, 7⟩ 16 0)
#guard !formallyCompliant ransomware { sentAt := minuteOf ⟨2026, 12, 7⟩ 16 0 }
#guard formallyCompliant ransomware
  { sentAt := minuteOf ⟨2026, 12, 7⟩ 16 0, reasonsForDelay := true }
-- Art. 33(4): a first notification on Saturday, details on Tuesday.
#guard formallyCompliant ransomware
  { sentAt := minuteOf ⟨2026, 12, 5⟩ 10 0, phases := [minuteOf ⟨2026, 12, 8⟩ 9 0] }
-- Not a high risk: no communication to the data subjects.
#guard obligations ransomware ==
  { document := true, notifyAuthority := true, communicateSubjects := false,
    publicCommunication := false, processorNotifiesController := false }

-- Aware at 14:00 sharp: the hour 14:00-14:59 still does not count.
#guard deadline { ransomware with awareAt := minuteOf ⟨2026, 12, 4⟩ 14 0 } ==
  minuteOf ⟨2026, 12, 7⟩ 15 0

/-- A lost laptop with full-disk encryption: high risk in itself, but Art. 34(3)(a) applies. -/
def encryptedLaptop : Breach :=
  { risk := .highRisk, awareAt := minuteOf ⟨2026, 12, 4⟩ 9 15, exemptions := [.a_unintelligible] }
#guard (obligations encryptedLaptop).notifyAuthority
#guard !(obligations encryptedLaptop).communicateSubjects
#guard !(obligations encryptedLaptop).publicCommunication

/-- Health records of 2 million patients leaked; contacting each would be disproportionate:
    Art. 34(3)(c), public communication instead. -/
def hospitalLeak : Breach :=
  { risk := .highRisk, awareAt := minuteOf ⟨2026, 12, 1⟩ 8 0,
    exemptions := [.c_disproportionateEffort] }
#guard (obligations hospitalLeak).notifyAuthority
#guard !(obligations hospitalLeak).communicateSubjects
#guard (obligations hospitalLeak).publicCommunication

-- Art. 34(4): the authority requires direct communication despite the claimed exemption.
#guard (obligations
  { hospitalLeak with authority := some .requireCommunication }).communicateSubjects

-- Art. 34(4): the authority decides that the high risk is no longer likely (Art. 34(3)(b)).
def mitigatedLeak : Breach :=
  { risk := .highRisk, awareAt := 0,
    authority := some (AuthorityDecision.conditionMet Exemption.b_riskNoLongerLikely) }
#guard !(obligations mitigatedLeak).communicateSubjects

/-- An e-mail sent to the wrong recipient, who deletes it at once: unlikely to result in a risk.
    Documented, not notified. -/
def misdirectedEmail : Breach :=
  { risk := .unlikely, awareAt := minuteOf ⟨2026, 12, 2⟩ 11 0,
    processorAwareAt := some (minuteOf ⟨2026, 12, 2⟩ 10 0) }
#guard notificationDue misdirectedEmail == none
#guard (obligations misdirectedEmail).document
#guard !reasonsRequired misdirectedEmail (minuteOf ⟨2026, 12, 20⟩ 0 0)
-- Art. 33(2): the processor at which it happened must still tell the controller.
#guard (obligations misdirectedEmail).processorNotifiesController

end EuLaw.GDPR.Breach
