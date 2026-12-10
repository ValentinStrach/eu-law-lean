import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2016/679 (GDPR): data protection impact assessment and prior consultation,
  Arts. 35 and 36

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, unamended as of
10 December 2026 (EUR-Lex lists only corrigenda).

Pending proposal, not modelled: the Digital Omnibus proposal COM(2025) 837 of 19 November 2025
would replace the national lists of Art. 35(4) and (5) by single EU-wide lists adopted by the
EDPB (and a common DPIA template and methodology). The EDPB and EDPS supported this in Joint
Opinion 2/2026 of 10 February 2026. Not adopted on 10 December 2026. If adopted, `Lists` would be
a single Union-wide value instead of one per authority.

* Art. 35(1): where a type of processing, in particular using new technologies, is likely to
  result in a high risk to the rights and freedoms of natural persons, the controller carries out
  a DPIA prior to the processing.
* Art. 35(3): a DPIA is in particular required for (a) a systematic and extensive evaluation of
  personal aspects based on automated processing, including profiling, on which decisions with
  legal or similarly significant effects are based; (b) large-scale processing of special
  categories (Art. 9(1)) or of criminal data (Art. 10); (c) systematic monitoring of a publicly
  accessible area on a large scale.
* Art. 35(4): each supervisory authority publishes a list of processing operations requiring a
  DPIA; Art. 35(5): it may publish a list of operations for which no DPIA is required.
* Art. 35(10): where processing under Art. 6(1)(c) or (e) has a legal basis in Union or Member
  State law that regulates the operation, and a DPIA was already carried out as part of a general
  impact assessment when that legal basis was adopted, paragraphs 1 to 7 do not apply unless the
  Member State deems a DPIA necessary.
* Art. 36(1): the controller consults the supervisory authority prior to processing where the
  DPIA indicates that the processing would result in a high risk in the absence of measures taken
  by the controller to mitigate the risk.
* Art. 36(2): where the authority considers the processing would infringe the Regulation, it
  gives written advice within a period of up to eight weeks of receipt of the request; the period
  may be extended by six weeks for complexity, and the authority informs the controller of the
  extension within one month of receipt; the periods may be suspended until the authority has
  obtained information it requested.

## WP248 criteria

Article 29 Working Party, Guidelines on DPIA and determining whether processing is "likely to
result in a high risk", WP248 rev.01 of 4 October 2017, endorsed by the EDPB on 25 May 2018
(<https://ec.europa.eu/newsroom/article29/items/611236>), Section III.B.a: nine criteria, and "In
most cases, a data controller can consider that a processing meeting two criteria would require
a DPIA to be carried out"; some processing meeting only one criterion may also require one. The
rule of thumb is `twoOrMoreCriteria`; a high risk found by the controller on other grounds is
`Processing.otherHighRisk`.

Assumptions:
* The facts of Art. 35(3)(a) to (c) and the WP248 criteria are inputs (large scale, systematic,
  extensive are not computed).
* National lists are a parameter (`Lists`, one per competent supervisory authority). An
  Art. 35(5) exemption list does not remove a DPIA required by Art. 35(3) or by the authority's
  own Art. 35(4) list; it only displaces the WP248 rule of thumb and the controller's own finding.
  (The lists go through the consistency mechanism, Art. 35(6), and the EDPB has checked that
  exemption lists do not cover Art. 35(3) cases.)
* Art. 35(10) displaces the whole of paragraphs 1 to 7, including 35(3), unless the Member State
  requires a DPIA (`art35_10MemberStateRequires`).
* Art. 36(1) is read with recital 84 and WP248 as "residual high risk": the high risk that remains
  after the measures envisaged in the DPIA.
* Art. 36(2) periods are counted under Regulation (EEC, Euratom) No 1182/71 (in weeks, from the
  receipt of the request, extended to the next working day). The extension is read as a single
  period of 14 weeks from receipt (not 6 weeks from the end of the first period after its own
  extension to a working day), and only if notified within one month. A suspension of `n` days
  moves the start of the period by `n` days.

Not modelled: Art. 35(2) (advice of the DPO), 35(7) (content), 35(8) (codes of conduct),
35(9) (views of data subjects), 35(11) (review); Art. 36(3) (content of the request), 36(4)
(legislative consultation), 36(5) (national prior authorisation); the authority's powers under
Art. 58.
-/

namespace EuLaw.GDPR.DPIA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Facts -/

/-- WP248 rev.01, Section III.B.a: the nine criteria. -/
inductive Criterion where
  /-- 1. Evaluation or scoring, including profiling and predicting. -/
  | evaluationScoring
  /-- 2. Automated decision-making with legal or similar significant effect. -/
  | automatedDecision
  /-- 3. Systematic monitoring. -/
  | systematicMonitoring
  /-- 4. Sensitive data or data of a highly personal nature. -/
  | sensitiveData
  /-- 5. Data processed on a large scale. -/
  | largeScale
  /-- 6. Matching or combining datasets. -/
  | matchingCombining
  /-- 7. Data concerning vulnerable data subjects. -/
  | vulnerableSubjects
  /-- 8. Innovative use or applying new technological or organisational solutions. -/
  | innovativeTechnology
  /-- 9. Processing that prevents data subjects from exercising a right or using a service or
      contract. -/
  | preventsRights
  deriving DecidableEq, Repr

def Criterion.all : List Criterion :=
  [.evaluationScoring, .automatedDecision, .systematicMonitoring, .sensitiveData, .largeScale,
    .matchingCombining, .vulnerableSubjects, .innovativeTechnology, .preventsRights]

theorem Criterion.mem_all (c : Criterion) : c ∈ Criterion.all := by cases c <;> decide

/-- Art. 35(3): the cases in which a DPIA is in particular required. -/
inductive Art35_3 where
  /-- (a) systematic and extensive automated evaluation, including profiling, with decisions
      producing legal or similarly significant effects. -/
  | a_profilingDecisions
  /-- (b) large-scale special categories (Art. 9(1)) or criminal data (Art. 10). -/
  | b_largeScaleSpecial
  /-- (c) systematic monitoring of a publicly accessible area on a large scale. -/
  | c_publicMonitoring
  deriving DecidableEq, Repr

/-- An envisaged processing operation (or a set of similar operations, Art. 35(1)). -/
structure Processing where
  /-- Art. 35(3) cases present. -/
  art35_3 : List Art35_3 := []
  /-- WP248 criteria met. -/
  criteria : List Criterion := []
  /-- The controller finds a likely high risk on other grounds (Art. 35(1)). -/
  otherHighRisk : Bool := false
  /-- Art. 35(10): legal basis under Art. 6(1)(c) or (e) regulating the operation, with a DPIA
      made when that basis was adopted. -/
  art35_10 : Bool := false
  /-- Art. 35(10): the Member State nevertheless requires a DPIA. -/
  art35_10MemberStateRequires : Bool := false
  deriving Repr

/-- Art. 35(4) and (5): the lists of the competent supervisory authority. -/
structure Lists where
  /-- Art. 35(4): the operation is on the list requiring a DPIA. -/
  required : Processing → Bool := fun _ => false
  /-- Art. 35(5): the operation is on the list for which no DPIA is required. -/
  notRequired : Processing → Bool := fun _ => false

/-! ## Art. 35: when a DPIA is required -/

/-- Number of distinct WP248 criteria met. -/
def criteriaCount (p : Processing) : Nat := (Criterion.all.filter (p.criteria.contains ·)).length

/-- WP248 rule of thumb: two or more criteria. -/
def twoOrMoreCriteria (p : Processing) : Bool := criteriaCount p ≥ 2

/-- Art. 35(3) applies. -/
def mandatoryCase (p : Processing) : Bool := !p.art35_3.isEmpty

/-- Art. 35(10) displaces paragraphs 1 to 7. -/
def exempt35_10 (p : Processing) : Bool := p.art35_10 && !p.art35_10MemberStateRequires

/-- Art. 35(1): likely high risk. -/
def likelyHighRisk (l : Lists) (p : Processing) : Bool :=
  mandatoryCase p || l.required p || (!l.notRequired p && (twoOrMoreCriteria p || p.otherHighRisk))

/-- Art. 35: a DPIA is required before the processing. -/
def dpiaRequired (l : Lists) (p : Processing) : Bool := !exempt35_10 p && likelyHighRisk l p

/-! ## Art. 36: prior consultation -/

/-- The outcome of a DPIA. -/
structure Assessment where
  /-- High risk remaining after the measures envisaged (Art. 36(1), recital 84). -/
  residualHighRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 36(1): prior consultation is required (no DPIA, no consultation under this article). -/
def priorConsultationRequired : Option Assessment → Bool
  | some a => a.residualHighRisk
  | none => false

/-- A request for prior consultation. -/
structure Consultation where
  /-- Day the supervisory authority received the request. -/
  received : Date
  /-- Day the authority informed the controller of an extension, with reasons, if it did. -/
  extensionNotifiedOn : Option Date := none
  /-- Days during which the period was suspended pending information requested. -/
  suspensionDays : Nat := 0
  deriving Repr

/-- Art. 36(2): the extension must be notified within one month of receipt. -/
def extensionNoticeDeadline (hol : List Date) (c : Consultation) : Nat :=
  periodEnd hol c.received (.months 1)

/-- Art. 36(2): the extension is validly made. -/
def extended (hol : List Date) (c : Consultation) : Bool :=
  match c.extensionNotifiedOn with
  | some d => decide (d.toDays ≤ extensionNoticeDeadline hol c)
  | none => false

/-- Art. 36(2): eight weeks, or fourteen with the extension. -/
def adviceWeeks (hol : List Date) (c : Consultation) : Nat := if extended hol c then 14 else 8

/-- The start of the period, moved by any suspension. -/
def Consultation.start (c : Consultation) : Date := c.received.addDays c.suspensionDays

/-- Art. 36(2) with Regulation 1182/71: the day at whose end the written advice is due. -/
def adviceDeadline (hol : List Date) (c : Consultation) : Nat :=
  periodEnd hol c.start (.weeks (adviceWeeks hol c))

def adviceDeadlineDate (hol : List Date) (c : Consultation) : Date :=
  Date.ofDays (adviceDeadline hol c)

/-! ## Theorems -/

/-- Each Art. 35(3) case requires a DPIA (unless Art. 35(10) applies). -/
theorem art35_3_requires_dpia (l : Lists) (p : Processing) (c : Art35_3) (hc : c ∈ p.art35_3)
    (h10 : exempt35_10 p = false) : dpiaRequired l p = true := by
  have : mandatoryCase p = true := by
    cases h : p.art35_3 with
    | nil => rw [h] at hc; cases hc
    | cons _ _ => simp [mandatoryCase, h]
  simp [dpiaRequired, likelyHighRisk, h10, this]

theorem art35_3a_requires_dpia (l : Lists) (p : Processing) (hc : .a_profilingDecisions ∈ p.art35_3)
    (h10 : p.art35_10 = false) : dpiaRequired l p = true :=
  art35_3_requires_dpia l p _ hc (by simp [exempt35_10, h10])

theorem art35_3b_requires_dpia (l : Lists) (p : Processing) (hc : .b_largeScaleSpecial ∈ p.art35_3)
    (h10 : p.art35_10 = false) : dpiaRequired l p = true :=
  art35_3_requires_dpia l p _ hc (by simp [exempt35_10, h10])

theorem art35_3c_requires_dpia (l : Lists) (p : Processing) (hc : .c_publicMonitoring ∈ p.art35_3)
    (h10 : p.art35_10 = false) : dpiaRequired l p = true :=
  art35_3_requires_dpia l p _ hc (by simp [exempt35_10, h10])

/-- Art. 35(4): an operation on the authority's list always requires a DPIA (unless 35(10)). -/
theorem art35_4_requires_dpia (l : Lists) (p : Processing) (hl : l.required p = true)
    (h10 : exempt35_10 p = false) : dpiaRequired l p = true := by
  simp [dpiaRequired, likelyHighRisk, h10, hl]

/-- Prior consultation only after a DPIA that found a residual high risk. -/
theorem priorConsultation_only_after_dpia (a : Option Assessment)
    (h : priorConsultationRequired a = true) : ∃ x, a = some x ∧ x.residualHighRisk = true := by
  cases a with
  | none => simp [priorConsultationRequired] at h
  | some x => exact ⟨x, rfl, h⟩

theorem adviceWeeks_le (hol : List Date) (c : Consultation) : adviceWeeks hol c ≤ 14 := by
  unfold adviceWeeks; split <;> decide

/-- Without a valid extension notice, eight weeks. -/
theorem adviceWeeks_no_notice (hol : List Date) (c : Consultation)
    (h : c.extensionNotifiedOn = none) : adviceWeeks hol c = 8 := by
  simp [adviceWeeks, extended, h]

/-- With no holidays, the next working day is at most two days later (a weekend). -/
theorem nextWorkingDay_nil_le (n : Nat) : nextWorkingDay [] n ≤ n + 2 := by
  obtain ⟨j, hj, hw⟩ := exists_weekday n
  have hwork : isWorkingDay [] (n + j) = true := by simp [isWorkingDay, isHoliday, hw]
  apply Nat.le_of_not_lt
  intro hlt
  have := nextWorkingDay_min [] (Nat.le_add_right n j) (by omega)
  rw [hwork] at this
  contradiction

/-- A period of `w ≥ 1` weeks never ends later than with a longer period. -/
theorem periodEnd_weeks_mono (hol : List Date) (e : Date) {v w : Nat} (hv : 1 ≤ v) (h : v ≤ w) :
    periodEnd hol e (.weeks v) ≤ periodEnd hol e (.weeks w) := by
  have hv' : (Period.weeks v).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have hw' : (Period.weeks w).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [hv', hw', ↓reduceIte]
  simp only [Period.lastDay]
  have h1 := nextWorkingDay_mono hol (show e.toDays + 7 * v ≤ e.toDays + 7 * w by omega)
  omega

/-- With no public holidays, a period of `w ≥ 1` weeks ends at most two days after its last
    day. -/
theorem periodEnd_weeks_nil_le (e : Date) {w : Nat} (hw : 1 ≤ w) :
    periodEnd [] e (.weeks w) ≤ e.toDays + 7 * w + 2 := by
  have hw' : (Period.weeks w).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [hw', ↓reduceIte]
  unfold secondWorkingDay
  simp only [Period.lastDay]
  have h1 := nextWorkingDay_nil_le (e.toDays + 7 * w)
  have h2 := nextWorkingDay_nil_le (e.toDays + 1)
  have h3 := nextWorkingDay_nil_le (nextWorkingDay [] (e.toDays + 1) + 1)
  omega

/-- Art. 36(2): the advice is due no later than at the end of fourteen weeks from the (suspended)
    start, as extended by Art. 3(4) of Regulation 1182/71. -/
theorem adviceDeadline_le_fourteen_weeks (hol : List Date) (c : Consultation) :
    adviceDeadline hol c ≤ periodEnd hol c.start (.weeks 14) := by
  unfold adviceDeadline adviceWeeks
  split
  · exact Nat.le_refl _
  · exact periodEnd_weeks_mono hol c.start (by decide) (by decide)

/-- With no public holidays: at most 14 weeks and 2 days from the (suspended) start. -/
theorem adviceDeadline_nil_le (c : Consultation) :
    adviceDeadline [] c ≤ c.start.toDays + 7 * 14 + 2 :=
  Nat.le_trans (adviceDeadline_le_fourteen_weeks [] c) (periodEnd_weeks_nil_le c.start (by decide))

/-- The authority always has at least eight weeks. -/
theorem eight_weeks_le_adviceDeadline (hol : List Date) (c : Consultation) :
    c.start.toDays + 7 * 8 ≤ adviceDeadline hol c := by
  have := periodEnd_weeks_mono hol c.start (v := 8) (w := adviceWeeks hol c) (by decide)
    (by unfold adviceWeeks; split <;> decide)
  exact Nat.le_trans (lastDay_le_periodEnd hol c.start (.weeks 8)) this

/-! ## Tests -/

-- Each criterion is counted once.
#guard criteriaCount { criteria := [.largeScale, .largeScale] } == 1
#guard Criterion.all.length == 9

-- Request received on Monday 5 January 2026: eight weeks end on Monday 2 March 2026.
#guard adviceDeadlineDate [] { received := ⟨2026, 1, 5⟩ } == ⟨2026, 3, 2⟩
-- Extension notified on 30 January (within the month): fourteen weeks, Monday 13 April 2026.
#guard adviceDeadlineDate [] { received := ⟨2026, 1, 5⟩, extensionNotifiedOn := some ⟨2026, 1, 30⟩ }
  == ⟨2026, 4, 13⟩
-- Notified on 6 February, too late (the month ended on Thursday 5 February): eight weeks.
#guard adviceDeadlineDate [] { received := ⟨2026, 1, 5⟩, extensionNotifiedOn := some ⟨2026, 2, 6⟩ }
  == ⟨2026, 3, 2⟩
-- Suspended for 10 days: Thursday 12 March 2026.
#guard adviceDeadlineDate [] { received := ⟨2026, 1, 5⟩, suspensionDays := 10 } == ⟨2026, 3, 12⟩

end EuLaw.GDPR.DPIA
