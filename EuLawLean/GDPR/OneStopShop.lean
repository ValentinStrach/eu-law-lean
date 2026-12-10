import EuLawLean.GDPR.LawfulBasis
import EuLawLean.GDPR.DPIA

/-!
# Regulation (EU) 2016/679 (GDPR): the one-stop-shop and cross-border enforcement,
  Arts. 4(16), 4(23), 56, 60, 65 and 66, with Regulation (EU) 2025/2518

Sources:
* GDPR, OJ L 119, 4.5.2016, p. 1,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, unamended as of
  10 December 2026.
* Regulation (EU) 2025/2518 of the European Parliament and of the Council of 26 November 2025
  laying down additional procedural rules relating to the enforcement of Regulation (EU)
  2016/679, OJ L, 2025/2518, 12.12.2025,
  <https://eur-lex.europa.eu/eli/reg/2025/2518/oj>. In force on 1 January 2026 (Art. 37(1)),
  applies from 2 April 2027 (Art. 37(2)). It does not amend the GDPR; it adds procedural rules.
  Art. 36 (transitional): Chapters III and IV apply to ex officio investigations opened, and to
  complaints lodged, after 2 April 2027; Chapters V and VI apply to cases referred to dispute
  resolution under Art. 65 and to urgency procedures under Art. 66(2) and (3) after
  2 April 2027.

## GDPR

* Art. 4(16): main establishment. (a) Controller with establishments in more than one Member
  State: the place of its central administration in the Union, unless the decisions on the
  purposes and means of processing are taken in another establishment in the Union which has the
  power to have them implemented; then that establishment. (b) Processor: the place of its central
  administration in the Union or, if it has none there, the establishment where its main
  processing activities take place.
* Art. 4(23): cross-border processing: (a) in the context of the activities of establishments in
  more than one Member State, or (b) in the context of a single establishment, but substantially
  affecting or likely to substantially affect data subjects in more than one Member State.
* Art. 56(1): the authority of the main or single establishment is the lead supervisory authority
  for cross-border processing. Art. 56(2): by derogation, each authority handles a complaint or
  infringement relating only to an establishment in its Member State or substantially affecting
  data subjects only there. Art. 56(3): it informs the lead authority, which decides within three
  weeks whether to handle the case under Art. 60. Art. 56(5): otherwise the local authority
  handles it.
* Art. 60(3)-(6): the lead authority submits a draft decision; the authorities concerned may raise
  a relevant and reasoned objection within four weeks; if the lead follows it, a revised draft
  follows, with a two-week period; if it does not follow it (or rejects it as not relevant and
  reasoned), it refers the matter to the consistency mechanism; without objections, all are
  bound.
* Art. 65(2): the EDPB adopts a binding decision within one month of the referral (two-thirds
  majority), extendable by a further month for complexity; Art. 65(3): failing that, within two
  weeks following the expiry of the second month (simple majority); Art. 65(6): the national
  final decision follows at the latest one month after the Board notified its decision.
* Art. 66(1): provisional measures in urgency, valid for at most three months; Art. 66(4): urgent
  opinion or urgent binding decision of the Board within two weeks.

## Regulation (EU) 2025/2518 (cases after 2 April 2027)

* Art. 4(6): within six weeks of receipt of a complaint, the authority presumed to be lead
  confirms its competence or refers the question to the Board under Art. 65(1)(b) GDPR.
* Art. 12(1), (3): draft decision within 15 months of the confirmation of competence; extendable
  once by at most 12 months for complexity. Art. 12(6): 12 months under the simple cooperation
  procedure, extendable once by at most two months where national law requires domestic
  proceedings.
* Art. 27(1): within three months after the Art. 60(4) period, the lead authority submits a
  revised draft or refers to the Board. Art. 27(5), (6): the Board makes a preliminary
  determination within four weeks of receiving the file; the Art. 65(2) period does not run
  meanwhile. Art. 28(2), (3): the Art. 65(2) period is suspended while the parties are heard (a
  time limit of at most two weeks).
* Arts. 31(1) and 32(1): a request for an urgent opinion or urgent binding decision is made at the
  latest four weeks before the provisional measures expire.

Assumptions:
* Establishments are in the Union; a controller with no establishment in the Union (Art. 3(2),
  Art. 27 representative) has no lead authority (EDPB Guidelines 8/2022, version 2.0), and is not
  modelled further.
* Several establishments in one Member State count as one: the "single establishment" of
  Art. 56(1) is read as establishments in a single Member State.
* A controller with establishments in several Member States but neither a central administration
  nor a decision-making establishment in the Union has no main establishment, hence no lead
  authority (EDPB Guidelines 8/2022).
* Art. 4(23)(b) is read as covering any processing substantially affecting data subjects in more
  than one Member State (EDPB Guidelines 8/2022 and WP244); "substantially affects" is an input.
* Art. 56(3): if the lead authority does not decide within the three weeks, the local authority
  handles the case (the GDPR is silent).
* All periods are counted under Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`). A period
  followed by an extension is counted as one longer period from the same event. The Art. 65(3)
  two weeks run from the end of the second month (after its Art. 3(4) extension).
* Regulation 2025/2518, Art. 27(5): the Art. 65(2) period starts when the referral is registered,
  and at the latest four weeks after the file is provided. Art. 28: the suspension counts at most
  14 days. Art. 27(1) is applied when the Art. 60(4) period ends after 2 April 2027.

Not modelled: Art. 55(2) (public authorities, Art. 6(1)(c) and (e)), Arts. 61 and 62 (mutual
assistance, joint operations), Art. 64 (opinions), Art. 65(1)(c); the rights of the parties and
complainants under Regulation 2025/2518 (Chapters III and IV other than the deadlines above),
early resolution (its Art. 5), and access to the file.
-/

namespace EuLaw.GDPR.OneStopShop

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.LawfulBasis (MemberState)

/-! ## Establishments (Art. 4(16)) -/

/-- An establishment in the Union. -/
structure Establishment where
  state : MemberState
  /-- Place of central administration in the Union. -/
  centralAdministration : Bool := false
  /-- Decisions on the purposes and means of processing are taken here, with power to have them
      implemented (Art. 4(16)(a)). -/
  decidesPurposesAndMeans : Bool := false
  /-- Main processing activities of a processor without central administration in the Union
      (Art. 4(16)(b)). -/
  mainProcessingActivities : Bool := false
  deriving DecidableEq, Repr

inductive Role where
  | controller
  | processor
  deriving DecidableEq, Repr

/-- A controller or processor and its establishments in the Union. -/
structure Organisation where
  role : Role := .controller
  establishments : List Establishment
  deriving Repr

/-- Art. 4(16): the Member State of the main establishment. -/
def mainEstablishment (o : Organisation) : Option MemberState :=
  match o.role with
  | .controller =>
    match o.establishments.find? (·.decidesPurposesAndMeans) with
    | some e => some e.state
    | none => (o.establishments.find? (·.centralAdministration)).map (·.state)
  | .processor =>
    match o.establishments.find? (·.centralAdministration) with
    | some e => some e.state
    | none => (o.establishments.find? (·.mainProcessingActivities)).map (·.state)

/-- All establishments are in a single Member State. -/
def singleState (o : Organisation) : Option MemberState :=
  match o.establishments with
  | [] => none
  | e :: rest => if rest.all (·.state == e.state) then some e.state else none

/-- Art. 56(1): the Member State of the main or single establishment. -/
def leadState (o : Organisation) : Option MemberState :=
  match singleState o with
  | some s => some s
  | none => mainEstablishment o

/-! ## Cross-border processing (Art. 4(23)) and lead authority (Art. 56) -/

/-- A processing activity. -/
structure Processing where
  /-- Member States of the establishments in the context of whose activities it takes place. -/
  inContextOf : List MemberState
  /-- Member States where it substantially affects (or is likely to) data subjects. -/
  substantiallyAffects : List MemberState := []
  deriving Repr

/-- Two different Member States appear in the list. -/
def twoOrMore (l : List MemberState) : Bool := l.any fun s => l.any (· != s)

/-- Art. 4(23). -/
def crossBorder (p : Processing) : Bool := twoOrMore p.inContextOf || twoOrMore p.substantiallyAffects

/-- Art. 56(1): the lead supervisory authority, by Member State. -/
def leadAuthority (o : Organisation) (p : Processing) : Option MemberState :=
  if crossBorder p then leadState o else none

/-- A complaint lodged with an authority, or an infringement it learned of. -/
structure Case where
  /-- The authority with which the complaint was lodged. -/
  lodgedWith : MemberState
  /-- Art. 56(2): relates only to an establishment in its Member State or substantially affects
      data subjects only there. -/
  localOnly : Bool := false
  /-- Art. 56(3): the lead authority's decision to handle the case itself, if taken in time. -/
  leadHandles : Option Bool := none
  deriving Repr

/-- Arts. 55 and 56: the authority that handles the case. -/
def handlingAuthority (o : Organisation) (p : Processing) (c : Case) : MemberState :=
  match leadAuthority o p with
  | none => c.lodgedWith
  | some l => if c.localOnly && c.leadHandles != some true then c.lodgedWith else l

/-- Art. 56(3): the lead authority decides within three weeks of being informed. -/
def localCaseDecisionDeadline (hol : List Date) (informed : Date) : Nat :=
  periodEnd hol informed (.weeks 3)

/-! ## Art. 60: draft decisions and objections -/

/-- Art. 60(4) and (5): four weeks for a draft decision, two weeks for a revised draft. -/
def objectionWeeks (revised : Bool) : Nat := if revised then 2 else 4

/-- The day at whose end the period for relevant and reasoned objections ends. -/
def objectionDeadline (hol : List Date) (submitted : Date) (revised : Bool) : Nat :=
  periodEnd hol submitted (.weeks (objectionWeeks revised))

/-- A round of consultation on a draft (or revised draft) decision. -/
structure DraftRound where
  submitted : Date
  revised : Bool := false
  /-- Days on which relevant and reasoned objections were expressed. -/
  objections : List Date := []
  /-- The lead authority intends to follow the objections. -/
  leadFollows : Bool := false
  deriving Repr

inductive RoundOutcome where
  /-- Art. 60(6): no objection in time, all authorities bound by the draft. -/
  | agreed
  /-- Art. 60(5): a revised draft decision follows. -/
  | revisedDraft
  /-- Art. 60(4), Art. 65(1)(a): referral to the Board. -/
  | referral
  deriving DecidableEq, Repr

/-- Objections expressed within the period. -/
def timelyObjections (hol : List Date) (r : DraftRound) : List Date :=
  r.objections.filter fun d => decide (d.toDays ≤ objectionDeadline hol r.submitted r.revised)

def roundOutcome (hol : List Date) (r : DraftRound) : RoundOutcome :=
  if (timelyObjections hol r).isEmpty then .agreed
  else if r.leadFollows then .revisedDraft
  else .referral

/-! ## Regulation 2025/2518: when it applies -/

/-- Regulation 2025/2518, Art. 36: "after 2 April 2027". -/
def reg2025_2518Applies (d : Date) : Bool := decide (Date.toDays ⟨2027, 4, 2⟩ < d.toDays)

/-- Art. 4(6) of Regulation 2025/2518: confirmation of competence within six weeks of receipt
    of the complaint (`none` if the Regulation does not apply to the complaint). -/
def competenceDeadline (hol : List Date) (lodged received : Date) : Option Nat :=
  if reg2025_2518Applies lodged then some (periodEnd hol received (.weeks 6)) else none

/-- An investigation by the lead authority. -/
structure Investigation where
  /-- Complaint lodged, or ex officio investigation opened. -/
  opened : Date
  /-- Lead authority confirmed its competence (Art. 4(6)). -/
  competenceConfirmed : Date
  /-- Simple cooperation procedure (Art. 6 of Regulation 2025/2518). -/
  simpleCooperation : Bool := false
  /-- Extension in months (Art. 12(3) or 12(6)); capped at 12 or 2. -/
  extensionMonths : Nat := 0
  deriving Repr

/-- Art. 12 of Regulation 2025/2518: months for the draft decision. -/
def draftDecisionMonths (i : Investigation) : Nat :=
  if i.simpleCooperation then 12 + min i.extensionMonths 2 else 15 + min i.extensionMonths 12

/-- Art. 12: deadline for the draft decision; `none` under the GDPR alone ("without delay"). -/
def draftDecisionDeadline (hol : List Date) (i : Investigation) : Option Nat :=
  if reg2025_2518Applies i.opened then
    some (periodEnd hol i.competenceConfirmed (.months (draftDecisionMonths i)))
  else none

/-- Art. 27(1) of Regulation 2025/2518: revised draft or referral within three months after the
    end of the Art. 60(4) period. -/
def revisedOrReferralDeadline (hol : List Date) (r : DraftRound) : Option Nat :=
  let e := objectionDeadline hol r.submitted r.revised
  if reg2025_2518Applies (Date.ofDays e) then some (periodEnd hol (Date.ofDays e) (.months 3))
  else none

/-! ## Art. 65: dispute resolution by the Board -/

/-- A referral to the Board under Art. 65(1)(a). -/
structure Referral where
  /-- The subject matter is referred and the file provided to the Board. -/
  referred : Date
  /-- Art. 65(2): extended by a further month for complexity. -/
  extended : Bool := false
  /-- Regulation 2025/2518, Art. 27(5): registration after the preliminary determination. -/
  registered : Option Date := none
  /-- Regulation 2025/2518, Art. 28(3): days of suspension while parties are heard. -/
  hearingDays : Nat := 0
  deriving Repr

/-- The day from which the Art. 65(2) period runs. -/
def Referral.start (r : Referral) : Date :=
  if reg2025_2518Applies r.referred then
    let reg := match r.registered with
      | some d => min d.toDays (r.referred.toDays + 28)
      | none => r.referred.toDays + 28
    Date.ofDays (reg + min r.hearingDays 14)
  else r.referred

/-- Art. 65(2): the Board's binding decision (two-thirds majority). -/
def boardDeadline (hol : List Date) (r : Referral) : Nat :=
  periodEnd hol r.start (.months (if r.extended then 2 else 1))

/-- End of the second month (Art. 65(3) runs from there). -/
def secondMonthEnd (hol : List Date) (r : Referral) : Nat := periodEnd hol r.start (.months 2)

/-- Art. 65(3): two weeks after the second month (simple majority). -/
def simpleMajorityDeadline (hol : List Date) (r : Referral) : Nat :=
  periodEnd hol (Date.ofDays (secondMonthEnd hol r)) (.weeks 2)

/-- Art. 65(6): the national final decision, one month after the Board notified its decision. -/
def finalDecisionDeadline (hol : List Date) (boardNotified : Date) : Nat :=
  periodEnd hol boardNotified (.months 1)

/-! ## Art. 66: urgency -/

/-- Art. 66(1): provisional measures valid for at most three months. -/
def provisionalValidityOk (adopted expires : Date) : Bool :=
  decide (expires.toDays ≤ (adopted.addMonths 3).toDays)

/-- Art. 66(4): urgent opinion or urgent binding decision within two weeks. -/
def urgentDeadline (hol : List Date) (requested : Date) : Nat := periodEnd hol requested (.weeks 2)

/-- Regulation 2025/2518, Arts. 31(1), 32(1): request at the latest four weeks before the
    provisional measures expire (only for requests after 2 April 2027). -/
def urgentRequestInTime (requested measuresExpire : Date) : Bool :=
  !reg2025_2518Applies requested || decide (requested.toDays + 28 ≤ measuresExpire.toDays)

/-! ## Theorems: lead authority -/

theorem singleState_singleton (e : Establishment) :
    singleState { role := r, establishments := [e] } = some e.state := by
  simp [singleState]

/-- A controller (or processor) with a single establishment in the Union has the authority of
    that Member State as lead authority for its cross-border processing. -/
theorem single_establishment_lead (o : Organisation) (e : Establishment)
    (h : o.establishments = [e]) (p : Processing) (hc : crossBorder p = true) :
    leadAuthority o p = some e.state := by
  simp [leadAuthority, hc, leadState, singleState, h]

/-- No lead authority without cross-border processing. -/
theorem lead_needs_crossBorder (o : Organisation) (p : Processing) (s : MemberState)
    (h : leadAuthority o p = some s) : crossBorder p = true := by
  unfold leadAuthority at h
  cases hc : crossBorder p
  · simp [hc] at h
  · rfl

/-- Without cross-border processing the authority seized handles the case. -/
theorem local_without_crossBorder (o : Organisation) (p : Processing) (c : Case)
    (h : crossBorder p = false) : handlingAuthority o p c = c.lodgedWith := by
  simp [handlingAuthority, leadAuthority, h]

/-- Art. 56(2): a local case stays local unless the lead authority decides to handle it. -/
theorem local_case_stays_local (o : Organisation) (p : Processing) (c : Case)
    (hl : c.localOnly = true) (hd : c.leadHandles ≠ some true) :
    handlingAuthority o p c = c.lodgedWith := by
  unfold handlingAuthority
  cases leadAuthority o p with
  | none => rfl
  | some l => simp [hl, hd]

/-! ## Theorems: timeline bounds -/

/-- Adding more months never gives an earlier date (for valid dates). -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  obtain ⟨_, _, _, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_eq_of_le h with hlt | rfl
  · generalize hia : d.year * 12 + (d.month - 1) + n = ia
    generalize hib : d.year * 12 + (d.month - 1) + m = ib
    have hi : ia < ib := by omega
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega
  · exact Nat.le_refl _

/-- A longer period in months never ends earlier. -/
theorem periodEnd_months_mono (hol : List Date) {e : Date} (he : e.Valid) {v w : Nat}
    (hv : 1 ≤ v) (h : v ≤ w) : periodEnd hol e (.months v) ≤ periodEnd hol e (.months w) := by
  have hv' : (Period.months v).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have hw' : (Period.months w).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [hv', hw', ↓reduceIte]
  simp only [Period.lastDay]
  have := nextWorkingDay_mono hol (addMonths_le_addMonths he h)
  omega

theorem Referral.start_valid (r : Referral) (hr : r.referred.Valid) : r.start.Valid := by
  unfold Referral.start; split
  · exact Date.ofDays_valid _
  · exact hr

/-- Art. 65(2): even when extended, the Board's ordinary period ends with the second month. -/
theorem boardDeadline_le_secondMonth (hol : List Date) (r : Referral) (hr : r.referred.Valid) :
    boardDeadline hol r ≤ secondMonthEnd hol r := by
  unfold boardDeadline secondMonthEnd
  split
  · exact Nat.le_refl _
  · exact periodEnd_months_mono hol (r.start_valid hr) (by decide) (by decide)

/-- Art. 65(3): the simple-majority decision comes at least two weeks after the second month,
    hence after the ordinary period. -/
theorem simpleMajority_after_board (hol : List Date) (r : Referral) (hr : r.referred.Valid) :
    boardDeadline hol r + 14 ≤ simpleMajorityDeadline hol r := by
  have h1 := boardDeadline_le_secondMonth hol r hr
  have h2 := lastDay_le_periodEnd hol (Date.ofDays (secondMonthEnd hol r)) (.weeks 2)
  simp only [Period.lastDay, (Date.ofDays_spec _).2] at h2
  unfold simpleMajorityDeadline
  omega

/-- With no public holidays, the Art. 65(3) fallback ends at most 16 days after the second
    month. -/
theorem simpleMajority_nil_le (r : Referral) :
    simpleMajorityDeadline [] r ≤ secondMonthEnd [] r + 16 := by
  have := EuLaw.GDPR.DPIA.periodEnd_weeks_nil_le (Date.ofDays (secondMonthEnd [] r))
    (w := 2) (by decide)
  rw [(Date.ofDays_spec _).2] at this
  unfold simpleMajorityDeadline
  omega

/-- Regulation 2025/2518: the Art. 65(2) period starts at most six weeks after the referral
    (four weeks of preliminary determination and two weeks of hearing). -/
theorem start_le_six_weeks (r : Referral) : r.start.toDays ≤ r.referred.toDays + 42 := by
  unfold Referral.start
  split
  · rw [(Date.ofDays_spec _).2]
    split <;> omega
  · omega

/-- Under the GDPR alone, the period runs from the referral. -/
theorem start_gdpr_only (r : Referral) (h : reg2025_2518Applies r.referred = false) :
    r.start = r.referred := by
  simp [Referral.start, h]

/-- Art. 60: the period for objections is never shorter than four weeks (two for a revised
    draft). -/
theorem objectionDeadline_ge (hol : List Date) (d : Date) (revised : Bool) :
    d.toDays + 7 * objectionWeeks revised ≤ objectionDeadline hol d revised :=
  lastDay_le_periodEnd hol d (.weeks _)

/-- Art. 60(5): the period on a revised draft never ends later than on a first draft. -/
theorem revised_period_shorter (hol : List Date) (d : Date) :
    objectionDeadline hol d true ≤ objectionDeadline hol d false :=
  EuLaw.GDPR.DPIA.periodEnd_weeks_mono hol d (by decide) (by decide)

/-- With no public holidays, the objection period ends at most four weeks and two days after the
    draft. -/
theorem objectionDeadline_nil_le (d : Date) (revised : Bool) :
    objectionDeadline [] d revised ≤ d.toDays + 7 * objectionWeeks revised + 2 :=
  EuLaw.GDPR.DPIA.periodEnd_weeks_nil_le d (by unfold objectionWeeks; split <;> decide)

/-- Art. 66(4): with no public holidays, an urgent decision is due within 16 days. -/
theorem urgentDeadline_nil_le (d : Date) : urgentDeadline [] d ≤ d.toDays + 16 :=
  EuLaw.GDPR.DPIA.periodEnd_weeks_nil_le d (w := 2) (by decide)

/-- Regulation 2025/2518, Art. 12: never more than 27 months for a draft decision. -/
theorem draftDecisionMonths_le (i : Investigation) : draftDecisionMonths i ≤ 27 := by
  unfold draftDecisionMonths; split <;> omega

/-- No Art. 12 deadline for investigations opened up to 2 April 2027. -/
theorem no_draft_deadline_before (hol : List Date) (i : Investigation)
    (h : i.opened.toDays ≤ Date.toDays ⟨2027, 4, 2⟩) : draftDecisionDeadline hol i = none := by
  simp [draftDecisionDeadline, reg2025_2518Applies]; omega

/-! ## Tests -/

-- Referral on Monday 1 March 2027 (GDPR alone): one month to Thursday 1 April; extended, two
-- months to Monday 3 May (1 May is a Saturday); simple majority by Monday 17 May 2027.
#guard Date.ofDays (boardDeadline [] { referred := ⟨2027, 3, 1⟩ }) == ⟨2027, 4, 1⟩
#guard Date.ofDays (boardDeadline [] { referred := ⟨2027, 3, 1⟩, extended := true })
  == ⟨2027, 5, 3⟩
#guard Date.ofDays (simpleMajorityDeadline [] { referred := ⟨2027, 3, 1⟩ }) == ⟨2027, 5, 17⟩
-- Referral on Monday 3 May 2027 (Regulation 2025/2518 applies), registered on 24 May, hearing of
-- 10 days: the month runs from 3 June to Monday 5 July 2027 (3 July is a Saturday).
#guard reg2025_2518Applies ⟨2027, 5, 3⟩
#guard !reg2025_2518Applies ⟨2027, 4, 2⟩
#guard Date.ofDays (boardDeadline []
  { referred := ⟨2027, 5, 3⟩, registered := some ⟨2027, 5, 24⟩, hearingDays := 10 })
  == ⟨2027, 7, 5⟩
-- Art. 66: measures adopted 10 January 2027 may last until 10 April 2027, not 11 April.
#guard provisionalValidityOk ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩
#guard !provisionalValidityOk ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩

end EuLaw.GDPR.OneStopShop
