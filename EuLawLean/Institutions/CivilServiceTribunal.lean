import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.StaffRegulations

/-!
# Transfer of staff cases to the General Court: Regulation (EU, Euratom) 2016/1192

Source: Regulation (EU, Euratom) 2016/1192 of the European Parliament and of the Council of
6 July 2016 on the transfer to the General Court of jurisdiction at first instance in disputes
between the European Union and its servants (OJ L 200, 26.7.2016, p. 137, ELI
<http://data.europa.eu/eli/reg/2016/1192/oj>, CELEX 32016R1192). Version used: the act as
published; CELLAR records no amending act and no corrigendum (checked on 11 December 2026).
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: Council Decision 2004/752/EC, Euratom (establishing the Civil Service Tribunal) and
  Regulation (EU, Euratom) No 979/2012 (temporary Judges of that Tribunal) are repealed.
* Art. 2(1): Art. 50a is inserted in Protocol No 3 on the Statute of the Court of Justice:
  (1) the General Court exercises at first instance jurisdiction in disputes between the Union
  and its servants under Art. 270 TFEU, including disputes between all institutions, bodies,
  offices or agencies and their servants in respect of which jurisdiction is conferred on the
  Court of Justice of the European Union; (2) at all stages of the procedure, including the time
  when the application is filed, the General Court may examine the possibilities of an amicable
  settlement and may try to facilitate it.
* Art. 2(2): Art. 62c of the Statute is replaced: the provisions on the jurisdiction,
  composition, organisation and procedure of any specialised court established under Art. 257
  TFEU are to be contained in an Annex to the Statute.
* Art. 2(3): Annex I to the Statute (the Civil Service Tribunal) is deleted.
* Art. 3: cases pending before the Civil Service Tribunal on 31 August 2016 are transferred to
  the General Court, which continues dealing with them as it finds them at that date and in
  accordance with its Rules of Procedure; if a case is transferred after the oral part of the
  procedure has been closed, that part is reopened.
* Art. 4: notwithstanding Art. 2(3), Arts. 9 to 12 of Annex I continue to apply to appeals
  against decisions of the Civil Service Tribunal of which the General Court is seised as at
  31 August 2016 or which are brought after that date; if the General Court sets aside a
  decision of the Tribunal but the state of the proceedings does not permit a decision, it
  refers the case to a chamber other than the one that ruled on the appeal.
* Art. 5: entry into force on the first day of the month following publication (published
  26 July 2016, so 1 August 2016); application from 1 September 2016.

Recital 1 (47 Judges from 1 September 2016 under Regulation 2015/2422) is context only and is not
modelled. Of the judgments of the Court of Justice linked to this act by CELLAR, six were read
(C-54/20, C-558/17, C-139/18, C-243/18, C-460/18, C-517/19): they mention it only to record that
a case was transferred to the General Court under Art. 3 (C-54/20: Case F-132/12 transferred on
2 September 2016 and registered as T-502/16), and none interprets it, so none is cited as
authority. The other linked judgments (C-612/19, C-70/19, C-116/19, C-728/17) were not read.
The fixtures of the tests use those facts only as illustrations.

## Assumptions

* Domain: filing dates before 1 September 2016 are read as actions brought while the Civil
  Service Tribunal held first-instance jurisdiction. When the Tribunal took up its functions
  under Decision 2004/752 was not checked against that Decision's text; earlier staff cases are
  outside the model.
* A case (or an appeal) is pending on a day if it was brought on or before that day and the
  decision closing it was not delivered on or before that day. A case closed on 31 August 2016
  is therefore not pending on that date and is not transferred.
* Art. 1 and Art. 2 take effect from the date of application (1 September 2016, Art. 5 second
  paragraph), not from entry into force (1 August 2016).
* Art. 3, "as it finds them": every procedural step already taken is kept; the only change to
  the procedural state is the reopening of a closed oral part. Art. 3 itself does not say in so
  many words that earlier steps remain valid.
* Art. 4, second sentence: the text only governs the case where the state of the proceedings
  does not permit a decision. Where it does permit one, the General Court is taken to give
  judgment itself; this is an a contrario reading, and Arts. 9 to 12 and 13 of Annex I were not
  read. Arts. 9 to 12 of Annex I are modelled as an opaque regime tag: no appeal period or
  ground of appeal is modelled.
* Chambers of the General Court are identified by a number.
* `OfficialJournal.EntryIntoForceRule` has no constructor for "the first day of the month
  following that of its publication"; the constructor `firstDayOfMonthAfterAdoption` computes the
  first day of the `n`th month following any date, and is used here with the publication date.
-/

namespace EuLaw.Institutions.CivilServiceTribunal

open EuLaw.Time

/-! ## Art. 5: dates -/

/-- Art. 5 and the heading: the Regulation was adopted on 6 July 2016. -/
def adopted : Date := ⟨2016, 7, 6⟩

/-- Art. 5: publication in the Official Journal, OJ L 200, 26.7.2016, p. 137. -/
def published : Date := ⟨2016, 7, 26⟩

/-- Art. 5, first paragraph: entry into force on the first day of the month following
    publication. -/
def inForce : Date := ⟨2016, 8, 1⟩

/-- Art. 5, second paragraph: the Regulation applies from 1 September 2016 (the date of
    transfer). -/
def applies : Date := ⟨2016, 9, 1⟩

/-- Arts. 3 and 4: 31 August 2016, the last day on which cases were pending before the Civil
    Service Tribunal. -/
def lastTribunalDay : Date := ⟨2016, 8, 31⟩

/-- Art. 5, first paragraph, computed with `OfficialJournal.entryIntoForce`: the first day of
    the first month following the publication date (see the Assumptions on the constructor). -/
theorem art5_inForce :
    OfficialJournal.entryIntoForce published
      (some (.firstDayOfMonthAfterAdoption published 1)) = inForce := by
  decide

/-- Art. 5: adoption, publication, entry into force and application are in order. -/
theorem art5_timeline :
    adopted < published ∧ published < inForce ∧ inForce < applies := by
  decide

/-- Arts. 3 and 5: 31 August 2016 is the day before the date of application. -/
theorem lastTribunalDay_succ : lastTribunalDay.toDays + 1 = applies.toDays := by
  decide

/-! ## Courts and Art. 50a of the Statute (Art. 2(1)) -/

/-- Arts. 2 to 4: the courts concerned. -/
inductive Court where
  /-- The European Union Civil Service Tribunal (Decision 2004/752, Annex I to the Statute). -/
  | civilServiceTribunal
  /-- The General Court. -/
  | generalCourt
  /-- The Court of Justice. -/
  | courtOfJustice
  deriving DecidableEq, Repr

/-- Art. 50a(1) of the Statute, as inserted by Art. 2(1): the employing side of a staff dispute. -/
inductive Employer where
  /-- An institution of the Union. -/
  | institution
  /-- A body, office or agency of the Union. -/
  | bodyOfficeOrAgency
  deriving DecidableEq, Repr

/-- Art. 50a(1) of the Statute, as inserted by Art. 2(1): a dispute between a Union employer and
    one of its servants. -/
structure StaffDispute where
  /-- The employer. -/
  employer : Employer
  /-- The dispute is one between the Union and its servants under Art. 270 TFEU. -/
  underArt270 : Bool
  /-- Jurisdiction over the dispute is conferred on the Court of Justice of the European Union
      (for example by the founding act of a body, office or agency). -/
  conferredOnCJEU : Bool
  deriving DecidableEq, Repr

/-- Art. 50a(1) of the Statute, as inserted by Art. 2(1): the dispute falls within the
    first-instance jurisdiction of the General Court in staff matters. -/
def withinArt50a (d : StaffDispute) : Bool :=
  d.underArt270 || d.conferredOnCJEU

/-- Art. 50a(1) of the Statute: disputes of bodies, offices and agencies are included as soon as
    jurisdiction is conferred on the Court of Justice of the European Union. -/
theorem agency_dispute_within (d : StaffDispute) (h : d.conferredOnCJEU = true) :
    withinArt50a d = true := by
  simp [withinArt50a, h]

/-- Art. 50a(1) of the Statute (Art. 2(1)) with Art. 5, second paragraph: the court of first
    instance for a staff action, as a function of the date it is brought. Before 1 September 2016
    it is the Civil Service Tribunal (see the Assumptions on the domain); from that date the
    General Court. -/
def forumWhenBrought (filed : Date) : Court :=
  if applies.toDays ≤ filed.toDays then .generalCourt else .civilServiceTribunal

/-- Art. 50a(1) of the Statute and Art. 5: every staff action brought from 1 September 2016 is
    brought before the General Court. -/
theorem forumWhenBrought_from_transfer (filed : Date) (h : applies.toDays ≤ filed.toDays) :
    forumWhenBrought filed = .generalCourt := by
  simp [forumWhenBrought, h]

/-- Art. 5: an action brought on or before 31 August 2016 was brought before the Civil Service
    Tribunal. -/
theorem forumWhenBrought_before (filed : Date) (h : filed.toDays ≤ lastTribunalDay.toDays) :
    forumWhenBrought filed = .civilServiceTribunal := by
  have hk := lastTribunalDay_succ
  have h2 : ¬ applies.toDays ≤ filed.toDays := by omega
  simp [forumWhenBrought, h2]

/-- Art. 50a(1) and Art. 5: the forum never goes back to the Civil Service Tribunal (it is
    monotone in the filing date). -/
theorem forumWhenBrought_mono {a b : Date} (hab : a.toDays ≤ b.toDays)
    (h : forumWhenBrought a = .generalCourt) : forumWhenBrought b = .generalCourt := by
  unfold forumWhenBrought at *
  by_cases ha : applies.toDays ≤ a.toDays
  · exact forumWhenBrought_from_transfer b (by omega)
  · simp [ha] at h

/-- Art. 50a(1) of the Statute: the Court of Justice is never the court of first instance in a
    staff action. -/
theorem forumWhenBrought_ne_cj (filed : Date) : forumWhenBrought filed ≠ .courtOfJustice := by
  unfold forumWhenBrought; split <;> decide

/-- Art. 50a(2) of the Statute, as inserted by Art. 2(1): stages of the procedure. -/
inductive Stage where
  /-- The time when the application is filed. -/
  | applicationFiled
  /-- The written part of the procedure. -/
  | writtenPart
  /-- The oral part of the procedure. -/
  | oralPart
  /-- After the close of the oral part, before judgment. -/
  | beforeJudgment
  deriving DecidableEq, Repr

/-- Art. 50a(2) of the Statute, as inserted by Art. 2(1): the General Court may examine the
    possibilities of an amicable settlement, and try to facilitate it, at a given stage. The
    power is discretionary ("may"); only its availability is modelled. -/
def maySeekSettlement : Stage → Bool
  | .applicationFiled => true
  | .writtenPart => true
  | .oralPart => true
  | .beforeJudgment => true

/-- Art. 50a(2) of the Statute: the power exists at all stages of the procedure. -/
theorem settlement_all_stages (s : Stage) : maySeekSettlement s = true := by
  cases s <;> rfl

/-! ## Art. 1 and Art. 2(2), (3): repeals and the Statute -/

/-- Art. 1: the acts repealed. -/
inductive RepealedAct where
  /-- Council Decision 2004/752/EC, Euratom establishing the Civil Service Tribunal. -/
  | decision2004_752
  /-- Regulation (EU, Euratom) No 979/2012 relating to temporary Judges of the Tribunal. -/
  | reg979_2012
  deriving DecidableEq, Repr

/-- Art. 1 with Art. 5, second paragraph: the repealed acts cease to apply from 1 September 2016
    (see the Assumptions). -/
def repealedOn (_a : RepealedAct) (d : Date) : Bool :=
  applies.toDays ≤ d.toDays

/-- Art. 2(3) with Art. 5: Annex I to the Statute (the Civil Service Tribunal) is part of the
    Statute up to 31 August 2016 and deleted from 1 September 2016. -/
def annexIInStatute (d : Date) : Bool :=
  d.toDays < applies.toDays

/-- Art. 2(1) with Art. 5: Art. 50a is part of the Statute from 1 September 2016. -/
def art50aInStatute (d : Date) : Bool :=
  applies.toDays ≤ d.toDays

/-- Arts. 1 and 2(1), (3): on every day exactly one of Annex I (the Tribunal's rules) and
    Art. 50a (the General Court's staff jurisdiction) is in the Statute. -/
theorem annexI_xor_art50a (d : Date) : annexIInStatute d = !art50aInStatute d := by
  unfold annexIInStatute art50aInStatute
  by_cases h : applies.toDays ≤ d.toDays
  · have h2 : ¬ d.toDays < applies.toDays := by omega
    simp [h, h2]
  · have h2 : d.toDays < applies.toDays := by omega
    simp [h, h2]

/-- Arts. 1 and 2(3): the Decision establishing the Tribunal is repealed exactly when Annex I is
    deleted. -/
theorem repeal_with_annexI (a : RepealedAct) (d : Date) :
    repealedOn a d = !annexIInStatute d := by
  have := annexI_xor_art50a d
  simp only [repealedOn, art50aInStatute] at *
  rw [this]; simp

/-- Art. 2(2): Art. 62c of the Statute as replaced requires the provisions on the jurisdiction,
    composition, organisation and procedure of a specialised court established under Art. 257
    TFEU to be contained in an Annex to the Statute. -/
def art62cSatisfied (rulesInAnnexToStatute : Bool) : Bool :=
  rulesInAnnexToStatute

/-- Art. 2(3) with Art. 5 and recital 2: the specialised courts with an Annex to the Statute on a
    given day. The Civil Service Tribunal was the only one, and its Annex is deleted from
    1 September 2016. -/
def specialisedCourts (d : Date) : List Court :=
  if annexIInStatute d then [.civilServiceTribunal] else []

/-- Art. 2(3) and recital 2: from 1 September 2016 no specialised court exists. -/
theorem no_specialised_court (d : Date) (h : applies.toDays ≤ d.toDays) :
    specialisedCourts d = [] := by
  have h2 : ¬ d.toDays < applies.toDays := by omega
  simp [specialisedCourts, annexIInStatute, h2]

/-! ## Art. 3: cases pending on 31 August 2016 -/

/-- Art. 3: a first-instance staff case. -/
structure StaffCase where
  /-- The date the action was brought. -/
  filed : Date
  /-- The date of the decision closing the case at first instance, if any. -/
  closed : Option Date
  deriving DecidableEq, Repr

/-- Art. 3: the case is pending on day `d` (see the Assumptions: brought on or before `d`, and
    not closed on or before `d`). -/
def pendingOn (c : StaffCase) (d : Date) : Bool :=
  c.filed.toDays ≤ d.toDays &&
    (match c.closed with
     | none => true
     | some e => d.toDays < e.toDays)

/-- Art. 3, first sentence: the case is transferred from the Civil Service Tribunal to the
    General Court, because it was brought before the Tribunal and is pending on
    31 August 2016. -/
def transferred (c : StaffCase) : Bool :=
  forumWhenBrought c.filed == .civilServiceTribunal && pendingOn c lastTribunalDay

/-- Art. 50a(1) of the Statute (Art. 2(1)) and Art. 3: the court dealing with a pending case on a
    given day; `none` if the case is not pending that day. From the transfer, the General Court
    deals with a transferred case under its own Rules of Procedure (Art. 3, second sentence). -/
def courtDealing (c : StaffCase) (asOf : Date) : Option Court :=
  if pendingOn c asOf = false then none
  else if forumWhenBrought c.filed = .generalCourt then some .generalCourt
  else if asOf.toDays ≤ lastTribunalDay.toDays then some .civilServiceTribunal
  else if transferred c then some .generalCourt
  else none

/-- Helper for Art. 3: a case brought before 1 September 2016 and still pending on a later day
    was pending on 31 August 2016. -/
theorem pending_lastDay (c : StaffCase) (asOf : Date) (hf : c.filed.toDays < applies.toDays)
    (ha : applies.toDays ≤ asOf.toDays) (hp : pendingOn c asOf = true) :
    pendingOn c lastTribunalDay = true := by
  have hk := lastTribunalDay_succ
  unfold pendingOn at *
  cases hc : c.closed with
  | none => simp only [hc] at hp ⊢; simp; omega
  | some e =>
    simp only [hc, Bool.and_eq_true, decide_eq_true_eq] at hp ⊢
    omega

/-- Art. 3: a case brought before 1 September 2016 and pending on a later day was transferred. -/
theorem transferred_of_pending_after (c : StaffCase) (asOf : Date)
    (hf : c.filed.toDays < applies.toDays) (ha : applies.toDays ≤ asOf.toDays)
    (hp : pendingOn c asOf = true) : transferred c = true := by
  have hl := pending_lastDay c asOf hf ha hp
  have h2 : ¬ applies.toDays ≤ c.filed.toDays := by omega
  simp [transferred, forumWhenBrought, h2, hl]

/-- Arts. 2(1), 3 and 5: from 1 September 2016 every pending staff case, whenever it was
    brought, is before the General Court. -/
theorem general_court_from_transfer (c : StaffCase) (asOf : Date)
    (ha : applies.toDays ≤ asOf.toDays) (hp : pendingOn c asOf = true) :
    courtDealing c asOf = some .generalCourt := by
  have hk := lastTribunalDay_succ
  unfold courtDealing
  by_cases hfw : applies.toDays ≤ c.filed.toDays
  · simp [hp, forumWhenBrought, hfw]
  · have ht := transferred_of_pending_after c asOf (by omega) ha hp
    have hnot : ¬ asOf.toDays ≤ lastTribunalDay.toDays := by omega
    simp [hp, forumWhenBrought, hfw, hnot, ht]

/-- Arts. 2(3), 3 and 5: the Civil Service Tribunal deals with no case from 1 September 2016. -/
theorem tribunal_never_after (c : StaffCase) (asOf : Date)
    (ha : applies.toDays ≤ asOf.toDays) : courtDealing c asOf ≠ some .civilServiceTribunal := by
  cases hp : pendingOn c asOf
  · simp [courtDealing, hp]
  · rw [general_court_from_transfer c asOf ha hp]; decide

/-- Art. 3 and Art. 5: up to 31 August 2016 every pending case is before the Civil Service
    Tribunal. -/
theorem tribunal_before_transfer (c : StaffCase) (asOf : Date)
    (ha : asOf.toDays ≤ lastTribunalDay.toDays) (hp : pendingOn c asOf = true) :
    courtDealing c asOf = some .civilServiceTribunal := by
  have hk := lastTribunalDay_succ
  have hf : c.filed.toDays ≤ asOf.toDays := by
    simp only [pendingOn, Bool.and_eq_true, decide_eq_true_eq] at hp; exact hp.1
  have h2 : ¬ applies.toDays ≤ c.filed.toDays := by omega
  simp [courtDealing, hp, forumWhenBrought, h2, ha]

/-- Art. 3: the court dealing with a pending case is never the Court of Justice. -/
theorem courtDealing_ne_cj (c : StaffCase) (asOf : Date) :
    courtDealing c asOf ≠ some .courtOfJustice := by
  unfold courtDealing
  repeat (first | split | decide | simp)

/-- Art. 3 (counterexample): the filing date alone does not determine the deciding court. A case
    brought on 10 May 2016 was brought before the Tribunal, but is dealt with by the General
    Court on 2 September 2016 if still pending. -/
theorem filing_date_not_enough :
    forumWhenBrought ⟨2016, 5, 10⟩ = .civilServiceTribunal ∧
      courtDealing ⟨⟨2016, 5, 10⟩, none⟩ ⟨2016, 9, 2⟩ = some .generalCourt := by
  decide

/-- Art. 3 (non-vacuity): a transferred case exists, and a case closed on 31 August 2016 is not
    transferred. -/
theorem transfer_witnesses :
    transferred ⟨⟨2016, 5, 10⟩, none⟩ = true ∧
      transferred ⟨⟨2016, 5, 10⟩, some ⟨2016, 8, 31⟩⟩ = false := by
  decide

/-! ## Art. 3: the state of a transferred case -/

/-- Art. 3: the phase of the procedure. -/
inductive Phase where
  /-- The written part of the procedure. -/
  | written
  /-- The oral part of the procedure, open. -/
  | oralOpen
  /-- The oral part of the procedure, closed. -/
  | oralClosed
  deriving DecidableEq, Repr

/-- Art. 3: the state of a case as the General Court finds it on 31 August 2016. -/
structure ProcState where
  /-- The phase reached. -/
  phase : Phase
  /-- The procedural steps already taken (pleadings lodged, measures adopted, and so on). -/
  steps : List String
  /-- The oral part has been reopened. -/
  reopened : Bool
  deriving DecidableEq, Repr

/-- Art. 3, second and third sentences: the General Court continues the case as it finds it,
    except that an oral part already closed is reopened. -/
def transfer (s : ProcState) : ProcState :=
  match s.phase with
  | .oralClosed => { s with phase := .oralOpen, reopened := true }
  | _ => s

/-- Art. 3, second sentence: the steps already taken are kept. -/
theorem transfer_steps (s : ProcState) : (transfer s).steps = s.steps := by
  unfold transfer; split <;> rfl

/-- Art. 3, third sentence: no transferred case is in a closed oral part. -/
theorem transfer_not_closed (s : ProcState) : (transfer s).phase ≠ .oralClosed := by
  unfold transfer; split
  · simp
  · rename_i h; exact h

/-- Art. 3, second sentence: a case whose oral part was not closed is taken over unchanged. -/
theorem transfer_of_not_closed (s : ProcState) (h : s.phase ≠ .oralClosed) : transfer s = s := by
  unfold transfer; split
  · rename_i h2; exact absurd h2 h
  · rfl

/-- Art. 3: transfer happens once; applying it again changes nothing. -/
theorem transfer_idem (s : ProcState) : transfer (transfer s) = transfer s :=
  transfer_of_not_closed _ (transfer_not_closed s)

/-- Art. 3, third sentence: a closed oral part is reopened. -/
theorem transfer_reopens (s : ProcState) (h : s.phase = .oralClosed) :
    (transfer s).phase = .oralOpen ∧ (transfer s).reopened = true := by
  simp [transfer, h]

/-- Art. 3 (counterexample): transfer does not always preserve the phase. -/
theorem transfer_changes_phase :
    (transfer ⟨.oralClosed, ["hearing"], false⟩).phase ≠ Phase.oralClosed := by
  decide

/-! ## Art. 4: appeals against decisions of the Civil Service Tribunal -/

/-- Art. 4: an appeal to the General Court against a decision of the Civil Service Tribunal. -/
structure TribunalAppeal where
  /-- The date of the Tribunal's decision under appeal. -/
  decisionDate : Date
  /-- The date the appeal was brought before the General Court. -/
  brought : Date
  /-- The date of the General Court's ruling on the appeal, if any. -/
  ruled : Option Date
  deriving DecidableEq, Repr

/-- Art. 4 with Art. 2(3): an appeal is well formed if the decision under appeal was given by
    31 August 2016 (the Tribunal sits no longer) and the appeal is brought after it. -/
def TribunalAppeal.wellFormed (a : TribunalAppeal) : Bool :=
  a.decisionDate.toDays ≤ lastTribunalDay.toDays && a.decisionDate.toDays ≤ a.brought.toDays

/-- Art. 4: the General Court is seised of the appeal on day `d` (brought on or before `d`, no
    ruling on or before `d`). -/
def appealPendingOn (a : TribunalAppeal) (d : Date) : Bool :=
  a.brought.toDays ≤ d.toDays &&
    (match a.ruled with
     | none => true
     | some r => d.toDays < r.toDays)

/-- Art. 4, first sentence: the appeal is one of which the General Court is seised as at
    31 August 2016, or which is brought after that date. -/
def art4Applies (a : TribunalAppeal) : Bool :=
  appealPendingOn a lastTribunalDay || lastTribunalDay.toDays < a.brought.toDays

/-- Art. 4, first sentence, with Art. 2(3): Arts. 9 to 12 of Annex I govern the appeal on day
    `d`, either because Annex I is still in the Statute or because Art. 4 keeps them in force. -/
def annexIGoverns (a : TribunalAppeal) (d : Date) : Bool :=
  annexIInStatute d || art4Applies a

/-- Art. 4: every appeal against a Tribunal decision that is pending on some day is governed by
    Arts. 9 to 12 of Annex I on that day, before or after the deletion of the Annex. -/
theorem annexI_governs_pending (a : TribunalAppeal) (d : Date)
    (hp : appealPendingOn a d = true) : annexIGoverns a d = true := by
  have hk := lastTribunalDay_succ
  unfold annexIGoverns annexIInStatute art4Applies
  by_cases hd : d.toDays < applies.toDays
  · simp [hd]
  · by_cases hb : lastTribunalDay.toDays < a.brought.toDays
    · simp [hb]
    · unfold appealPendingOn at *
      cases hr : a.ruled with
      | none => simp only [hr] at hp ⊢; simp; omega
      | some r =>
        simp only [hr, Bool.and_eq_true, decide_eq_true_eq] at hp
        simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
        omega

/-- Art. 4: every appeal still undecided on 31 August 2016 falls under Art. 4. -/
theorem art4_covers_undecided (a : TribunalAppeal)
    (h : ∀ r, a.ruled = some r → lastTribunalDay.toDays < r.toDays) : art4Applies a = true := by
  unfold art4Applies appealPendingOn
  by_cases hb : lastTribunalDay.toDays < a.brought.toDays
  · simp [hb]
  · cases hr : a.ruled with
    | none => simp; omega
    | some r =>
      have := h r hr
      simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
      omega

/-- Art. 4 (counterexample): Annex I is no longer in the Statute on 1 September 2016, yet it
    governs an appeal brought on that day. -/
theorem annexI_deleted_but_governs :
    annexIInStatute applies = false ∧
      annexIGoverns ⟨⟨2016, 7, 15⟩, applies, none⟩ applies = true := by
  decide

/-- Art. 4, second sentence: the outcome of an appeal. -/
inductive AppealOutcome where
  /-- The appeal is dismissed. -/
  | dismissed
  /-- The decision is set aside and the General Court gives judgment itself. -/
  | setAsideJudgment
  /-- The decision is set aside and the case is referred to the chamber with this number. -/
  | setAsideReferred (chamber : Nat)
  deriving DecidableEq, Repr

/-- Art. 4, second sentence: the disposal after the Tribunal's decision has been set aside. If
    the state of the proceedings does not permit a decision, the case goes to `otherChamber`;
    otherwise the General Court gives judgment (see the Assumptions). That `otherChamber` differs
    from the chamber that ruled on the appeal is checked by `referralValid`. -/
def afterSettingAside (statePermitsDecision : Bool) (otherChamber : Nat) : AppealOutcome :=
  if statePermitsDecision then .setAsideJudgment else .setAsideReferred otherChamber

/-- Art. 4, second sentence: where the decision is set aside and the state of the proceedings
    does not permit a decision, the General Court "shall refer" the case, to a chamber other than
    the one that ruled on the appeal; giving judgment itself is then not allowed. A referral is
    lawful only in that situation. -/
def referralValid (appealChamber : Nat) (statePermitsDecision : Bool) : AppealOutcome → Bool
  | .setAsideReferred ch => !statePermitsDecision && ch != appealChamber
  | .setAsideJudgment => statePermitsDecision
  | .dismissed => true

/-- Art. 4, second sentence: referring the case back to the appeal chamber is never valid. -/
theorem no_referral_to_same_chamber (ch : Nat) (p : Bool) :
    referralValid ch p (.setAsideReferred ch) = false := by
  simp [referralValid]

/-- Art. 4, second sentence: the disposal is valid whenever another chamber is chosen. -/
theorem afterSettingAside_valid (appealChamber other : Nat) (p : Bool)
    (h : other ≠ appealChamber) :
    referralValid appealChamber p (afterSettingAside p other) = true := by
  cases p <;> simp [afterSettingAside, referralValid, h]

/-- Art. 4, second sentence, with Art. 2(3): the court to which a case is referred after setting
    aside. The Tribunal no longer exists, so a referred case stays with the General Court. -/
def referralCourt : AppealOutcome → Option Court
  | .setAsideReferred _ => some .generalCourt
  | _ => none

/-- Art. 4, second sentence: a referred case never goes back to the Civil Service Tribunal. -/
theorem referral_not_tribunal (o : AppealOutcome) :
    referralCourt o ≠ some .civilServiceTribunal := by
  cases o <;> simp [referralCourt]

/-! ## Link with Arts. 90 and 91 of the Staff Regulations -/

/-- Art. 50a(1) of the Statute (Art. 2(1)) with Art. 91 of the Staff Regulations
    (`StaffRegulations.appealAdmissible`): the court before which an admissible staff action is
    brought, keyed on the filing date; `none` if the action is inadmissible. -/
def staffActionForum (hol : List Date) (t : StaffRegulations.ComplaintTrigger)
    (complaintLodged : Date) (o : StaffRegulations.ComplaintOutcome) (filed : Date)
    (interim : Bool) : Option Court :=
  if StaffRegulations.appealAdmissible hol t complaintLodged o filed interim then
    some (forumWhenBrought filed)
  else none

/-- Art. 50a(1) of the Statute and Art. 5: an admissible Art. 91 action filed from
    1 September 2016 is before the General Court. -/
theorem staffActionForum_from_transfer (hol : List Date) (t : StaffRegulations.ComplaintTrigger)
    (c : Date) (o : StaffRegulations.ComplaintOutcome) (filed : Date) (i : Bool)
    (hadm : StaffRegulations.appealAdmissible hol t c o filed i = true)
    (h : applies.toDays ≤ filed.toDays) :
    staffActionForum hol t c o filed i = some .generalCourt := by
  simp [staffActionForum, hadm, forumWhenBrought_from_transfer filed h]

/-- Art. 91(4) of the Staff Regulations with Art. 50a(1): an admissible action with interim
    measures against a complaint lodged from 1 September 2016 is before the General Court (the
    action cannot be filed before the complaint). -/
theorem interim_action_from_transfer (hol : List Date) (t : StaffRegulations.ComplaintTrigger)
    (c : Date) (o : StaffRegulations.ComplaintOutcome) (filed : Date)
    (hadm : StaffRegulations.appealAdmissible hol t c o filed true = true)
    (hc : applies.toDays ≤ c.toDays) :
    staffActionForum hol t c o filed true = some .generalCourt := by
  have hf : c.toDays ≤ filed.toDays := by
    simp only [StaffRegulations.appealAdmissible, Bool.and_eq_true, decide_eq_true_eq,
      ↓reduceIte] at hadm
    exact hadm.1.2
  exact staffActionForum_from_transfer hol t c o filed true hadm (by omega)

end EuLaw.Institutions.CivilServiceTribunal
