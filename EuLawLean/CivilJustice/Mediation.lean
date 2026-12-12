import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2008/52/EC (Mediation Directive)

Directive 2008/52/EC of the European Parliament and of the Council of 21 May 2008 on certain
aspects of mediation in civil and commercial matters (OJ L 136, 24.5.2008, p. 3).

ELI: <https://eur-lex.europa.eu/eli/dir/2008/52/oj>. Version used: the original text (CELEX
32008L0052), retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and no
corrigendum, so the original text is the text in force.

## Checked figures and rules

* Art. 1(2): cross-border disputes in civil and commercial matters, except rights and
  obligations not at the parties' disposal under the applicable law; not revenue, customs or
  administrative matters, nor State liability for acta iure imperii.
* Art. 1(3): Denmark does not participate (recital 30). Ireland and the United Kingdom opted
  in (recital 29). For the United Kingdom after the transition, see Arts. 69(1)(b), 126 and
  127 of the Withdrawal Agreement (CELEX 02020W/TXT-20260203, checked on CELLAR):
  <https://eur-lex.europa.eu/eli/treaty/withd_2020/sign/eng>.
* Art. 2(1): at least one party domiciled or habitually resident in a Member State other than
  that of any other party, on the date of (a) the agreement to mediate after the dispute arose,
  (b) the court order, (c) the national obligation to mediate, or (d) for Art. 5, the
  invitation.
* Art. 2(2): for Arts. 7 and 8 only, also a dispute where judicial proceedings or arbitration
  following mediation are initiated in a Member State other than that of the parties' domicile
  or habitual residence at the date of (a), (b) or (c) (not (d)).
* Art. 2(3): domicile under Arts. 59 and 60 of Regulation 44/2001.
* Art. 3: mediation (structured, two or more parties, voluntary, with a mediator; includes a
  judge not responsible for the proceedings, excludes settlement attempts by the court seised);
  mediator (any third person, whatever the profession or appointment).
* Art. 4: encouraging codes of conduct, quality control and training.
* Art. 5(1): the court seised may invite the parties to mediate, and to an information session
  if such sessions are held and easily available; Art. 5(2): national compulsory mediation,
  incentives or sanctions are not affected if they do not prevent access to the judicial system.
* Art. 6: a written agreement resulting from mediation is made enforceable on request of all
  parties (or one with the explicit consent of the others), unless contrary to the law of the
  requested State or that law does not provide for enforceability; by judgment, decision or
  authentic instrument; Art. 6(3) notification; Art. 6(4) recognition rules unaffected.
* Art. 7: mediators and mediation administrators are not compelled to give evidence in civil
  and commercial proceedings or arbitration, unless the parties agree otherwise, except
  (a) overriding public policy and (b) disclosure needed to implement or enforce the agreement;
  Art. 7(2): stricter national rules allowed.
* Art. 8: limitation and prescription periods expiring during mediation must not bar later
  proceedings or arbitration; Art. 8(2): international agreements unaffected.
* Arts. 9 and 10: public information; Commission publication of the Art. 6(3) list.
* Art. 11: Commission report not later than 21 May 2016.
* Art. 12: transposition before 21 May 2011; Art. 10 by 21 November 2010 at the latest.
* Art. 13: entry into force on the 20th day following publication (24 May 2008), so on
  13 June 2008, computed with `OfficialJournal.entryIntoForce`.
* Art. 14: addressed to the Member States.

## Case law (read on CELLAR)

* C-75/16 Menini (14 June 2017). Operative part: Directive 2013/11 (consumer ADR) does not
  preclude national legislation making mediation a condition of admissibility of court
  proceedings, to the extent that it does not prevent the parties from exercising their right
  of access to the judicial system; it precludes requiring consumers to be assisted by a lawyer
  and allowing withdrawal only for a valid reason. In its reasoning (paras. 31 to 35, first
  question not answered) the Court held that Directive 2008/52 did not apply to the domestic
  dispute before it, and that a Member State's extension of its transposing law to domestic
  disputes (recital 8) cannot widen the Directive's scope under Art. 1(2). This is the
  `domestic_outside_scope` theorem below.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

* Art. 2(1), literal reading: a dispute is cross-border when some party has a bound Member
  State among its domiciles and habitual residences that is not among those of another party
  who has at least one bound Member State. "That of any other party" is read as a Member State:
  a party in a single Member State against parties only in third States or in Denmark is not
  cross-border.
* A party may have several States: a legal person has up to three domiciles (statutory seat,
  central administration, principal place of business), and a natural person's domicile and
  habitual residence may differ. Every such State counts.
* Art. 2(3): domicile is taken from `BrusselsIa.Person` (Arts. 62 and 63 of Regulation
  1215/2012), corresponding to Arts. 59 and 60 of Regulation 44/2001 under Art. 80 and
  Annex III of Regulation 1215/2012 (CELEX 32012R1215).
* The relevant date of Art. 2(1) is given by one `Trigger`; where several of the events in (a)
  to (d) occur, the caller chooses the one relevant for the provision applied. Supply any
  separate qualifying event in the same dispute for the Withdrawal Agreement saving. Dates
  for its cutoff are Brussels civil dates (midnight at the end of 31 December 2020, 23:00
  in London). The default assessment concerns continuing application after the transition.
  A historical assessment before its end can use the separate context flag. The scope test
  does not decide the date of national transposition.
* Art. 2(2): as in Art. 2(1), the parties must be in Member States: there must be parties, each
  domiciled or habitually resident in at least one bound Member State, and the State of the
  later proceedings must be a bound Member State in which no party
  was domiciled or habitually resident at the relevant date.
* "Not at the parties' disposal", the public-policy ground of Art. 7(1)(a), the appropriateness
  of an invitation under Art. 5(1), and whether a national rule prevents access to the judicial
  system (Art. 5(2)) are findings, given as inputs.
* Art. 5(1), second sentence: the invitation to an information session is also subject to the
  court's assessment that it is appropriate.
* Art. 8 is a result to achieve, not a harmonised rule (recital 24). It is checked on day
  numbers: a period expiring on a day within the mediation (both ends included) must still be
  open on the day after the mediation ends. The Directive fixes no minimum length for that.
  Model national techniques: suspension (the days left from the start of the mediation run
  again after its end), interruption with a new period (never shorter than the old one), and a
  grace period after the end.
-/

namespace EuLaw.CivilJustice.Mediation

open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country Person)

/-! ## Dates (Arts. 11 to 13) -/

/-- Art. 13: the Directive was published in OJ L 136 of 24 May 2008, p. 3. -/
def published : Date := ⟨2008, 5, 24⟩

/-- Art. 13: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 13: the Directive entered into force on 13 June 2008. -/
theorem inForce_eq : inForce = ⟨2008, 6, 13⟩ := by decide

/-- Art. 12(1): transposition "before 21 May 2011". -/
def transpositionLimit : Date := ⟨2011, 5, 21⟩

/-- Art. 12(1): a transposing measure is in time when in force strictly before 21 May 2011. -/
def transposedInTime (d : Date) : Bool := decide (d.toDays < transpositionLimit.toDays)

/-- Art. 12(1): compliance with Art. 10 "by 21 November 2010 at the latest". -/
def art10Deadline : Date := ⟨2010, 11, 21⟩

/-- Art. 12(1): compliance with Art. 10 on or before 21 November 2010. -/
def art10InTime (d : Date) : Bool := decide (d.toDays ≤ art10Deadline.toDays)

/-- Art. 11: Commission report "not later than 21 May 2016". -/
def reviewDeadline : Date := ⟨2016, 5, 21⟩

/-- Art. 12(1): the deadline for Art. 10 comes before the general transposition deadline. -/
theorem art10_before_transposition : art10Deadline.toDays < transpositionLimit.toDays := by
  decide

/-! ## Member States (Art. 1(3), Art. 14) -/

/-- Art. 1(3): a Member State bound by the Directive; Denmark is excluded (recital 30). Other
    Member States, Ireland included (recital 29), are bound. -/
def bound : Country → Bool
  | .DK => false
  | c => c.isMS

/-- Art. 1(3): Denmark is not a Member State for the Directive. -/
theorem not_bound_DK : bound .DK = false := rfl

/-- Art. 14: the Directive is addressed to the (bound) Member States. -/
def addressee (c : Country) : Bool := bound c

/-- Art. 1(3), recital 29 and Withdrawal Agreement Arts. 69 and 127: the States counted
    in the domicile and forum tests, including the UK when it participates in this case. -/
def boundForDispute (includeUK : Bool) (c : Country) : Bool :=
  bound c || (includeUK && c == .UK)

/-! ## Material scope (Art. 1(2)) -/

/-- Art. 1(2): the subject matter of the dispute. -/
inductive Subject where
  /-- Art. 1(2): civil and commercial matters. -/
  | civilCommercial
  /-- Art. 1(2): revenue matters. -/
  | revenue
  /-- Art. 1(2): customs matters. -/
  | customs
  /-- Art. 1(2): administrative matters. -/
  | administrative
  /-- Art. 1(2): liability of the State for acts and omissions in the exercise of State
      authority (acta iure imperii). -/
  | actaIureImperii
  deriving DecidableEq, Repr

/-- Art. 1(2): the claim in dispute. -/
structure Claim where
  /-- Art. 1(2): the subject matter. -/
  subject : Subject
  /-- Art. 1(2) and recital 10: whether the rights and obligations are at the parties'
      disposal under the relevant applicable law (often not, in family and employment law). -/
  atPartiesDisposal : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): material scope: civil and commercial matters, rights at the parties'
    disposal. -/
def Claim.materialScope (c : Claim) : Bool :=
  c.subject == .civilCommercial && c.atPartiesDisposal

/-- Art. 1(2): the four named exclusions are outside the material scope. -/
theorem excluded_subject (c : Claim) (h : c.subject ≠ .civilCommercial) :
    c.materialScope = false := by
  cases c with
  | mk s a => cases s <;> simp_all [Claim.materialScope]

/-! ## Cross-border disputes (Art. 2) -/

/-- Art. 2(1) and (3): a party's domicile (`BrusselsIa.Person`, Arts. 62 and 63 of Regulation
    1215/2012 for Arts. 59 and 60 of Regulation 44/2001) and habitual residence on a date. -/
structure Situation where
  /-- Art. 2(3): the party, with its domicile or domiciles. -/
  person : Person
  /-- Art. 2(1): the States of habitual residence. -/
  habitualResidence : List Country

/-- Art. 2(1): the bound Member States where the party is domiciled or habitually resident. -/
def Situation.states (s : Situation) (includeUK : Bool := false) : List Country :=
  (s.person.domiciles ++ s.habitualResidence).filter (boundForDispute includeUK)

/-- Art. 2(1): a party, whose domicile and habitual residence may change over time. -/
structure Party where
  /-- Art. 2(1): the situation of the party on each date. -/
  situation : Date → Situation

/-- Art. 2(1)(a) to (d): the event fixing the date of the cross-border test. -/
inductive Trigger where
  /-- Art. 2(1)(a): the parties agree to use mediation after the dispute has arisen. -/
  | agreement (d : Date)
  /-- Art. 2(1)(b): mediation is ordered by a court. -/
  | courtOrder (d : Date)
  /-- Art. 2(1)(c): an obligation to use mediation arises under national law. -/
  | nationalObligation (d : Date)
  /-- Art. 2(1)(d) and Art. 5(1), first sentence: the court invites the parties to mediate. -/
  | invitation (d : Date)
  /-- Art. 2(1)(d) and Art. 5(1), second sentence: the court invites the parties only to an
      information session. -/
  | informationSession (d : Date)
  deriving DecidableEq, Repr

/-- Art. 2(1): the date on which the test is applied. -/
def Trigger.date : Trigger → Date
  | .agreement d | .courtOrder d | .nationalObligation d | .invitation d | .informationSession d => d

/-- Art. 2(2): only the dates of Art. 2(1)(a), (b) and (c) count for the extension. -/
def Trigger.extensionDate : Trigger → Bool
  | .invitation _ | .informationSession _ => false
  | _ => true

/-- Withdrawal Agreement Art. 126: the transition ended on 31 December 2020. -/
def transitionEnd : Date := ⟨2020, 12, 31⟩

/-- Withdrawal Agreement Art. 69(1)(b)(i) to (iii): the parties agreed to mediate after the
    dispute arose, the court ordered mediation, or the court invited the parties to mediate,
    before the end of the transition. A national obligation or information session alone
    does not preserve the Directive. -/
def Trigger.preservesUK : Trigger → Bool
  | .agreement d | .courtOrder d | .invitation d => decide (d.toDays ≤ transitionEnd.toDays)
  | .nationalObligation _ | .informationSession _ => false

/-- Withdrawal Agreement Arts. 69(1)(b), 126 and 127: circumstances relevant to application
    in the UK and in Member States in situations involving the UK. -/
structure UKContext where
  /-- Art. 127 and recital 29 of the Directive: historical assessment before the end of the
      transition, while the UK was still treated as participating. -/
  beforeEnd : Bool := false
  /-- Art. 69(1)(b): other events in the same dispute known at the time of assessment, apart
      from the event fixing the date of the Directive's Art. 2 domicile test. -/
  otherEvents : List Trigger := []
  deriving DecidableEq, Repr

/-- Withdrawal Agreement Arts. 69(1)(b) and 127: before the cutoff all ordinary Art. 2
    triggers count. After it, one of the three saving events must have occurred in time. -/
def UKContext.includesUK (ctx : UKContext) (t : Trigger) : Bool :=
  if ctx.beforeEnd then decide (t.date.toDays ≤ transitionEnd.toDays)
  else t.preservesUK || ctx.otherEvents.any Trigger.preservesUK

/-- Withdrawal Agreement Art. 69(1)(b): a qualifying event in the same dispute preserves
    participation after the transition even if a different event fixes domicile. -/
theorem other_event_preserves_UK (t e : Trigger) (events : List Trigger) (h : e ∈ events)
    (he : e.preservesUK = true) : (UKContext.mk false events).includesUK t = true := by
  simp [UKContext.includesUK, List.any_eq_true.mpr ⟨e, h, he⟩]

/-- Art. 2(1) and (2): the provision for which the test is applied. -/
inductive Purpose where
  /-- Art. 2(1): the Directive in general. -/
  | general
  /-- Art. 2(2): Arts. 7 (confidentiality) and 8 (limitation periods). -/
  | arts7and8
  deriving DecidableEq, Repr

/-- Art. 2(2): whether the extended definition is available. -/
def Purpose.extended : Purpose → Bool
  | .general => false
  | .arts7and8 => true

/-- Helper for Art. 2(1): the ordered pairs of distinct positions of a list. -/
def offDiag {α : Type} : List α → List (α × α)
  | [] => []
  | x :: xs => xs.map (fun y => (x, y)) ++ xs.map (fun y => (y, x)) ++ offDiag xs

/-- Helper for Art. 2(1): both members of a pair come from the list. -/
theorem mem_offDiag {α : Type} {l : List α} {a b : α} (h : (a, b) ∈ offDiag l) :
    a ∈ l ∧ b ∈ l := by
  induction l with
  | nil => simp [offDiag] at h
  | cons x xs ih =>
    simp only [offDiag, List.mem_append, List.mem_map, Prod.mk.injEq] at h
    rcases h with (⟨y, hy, h1, h2⟩ | ⟨y, hy, h1, h2⟩) | h
    · subst h1 h2; exact ⟨by simp, by simp [hy]⟩
    · subst h1 h2; exact ⟨by simp [hy], by simp⟩
    · have := ih h; exact ⟨by simp [this.1], by simp [this.2]⟩

/-- Art. 2(1): a party with States `a` is in a Member State other than that of a party with
    States `b`, who is itself in at least one Member State. -/
def differs (a b : List Country) : Bool :=
  a.any (fun s => decide (s ∉ b)) && !b.isEmpty

/-- Art. 2(1): the test on the parties' bound States at the relevant date. -/
def crossBorderStates (l : List (List Country)) : Bool :=
  (offDiag l).any (fun p => differs p.1 p.2)

/-- Art. 2(1): if every party is connected with one and the same State only, the dispute is
    not cross-border. -/
theorem crossBorderStates_single (c : Country) (l : List (List Country))
    (h : ∀ a ∈ l, ∀ s ∈ a, s = c) : crossBorderStates l = false := by
  unfold crossBorderStates
  rw [List.any_eq_false]
  intro ⟨a, b⟩ hp hd
  obtain ⟨ha, hb⟩ := mem_offDiag hp
  unfold differs at hd
  rw [Bool.and_eq_true, List.any_eq_true] at hd
  obtain ⟨⟨s, hs, hns⟩, hne⟩ := hd
  have hns' : s ∉ b := of_decide_eq_true hns
  have hsc := h a ha s hs
  cases b with
  | nil => simp at hne
  | cons t ts =>
    have htc := h _ hb t (by simp)
    apply hns'
    rw [hsc, ← htc]
    simp

/-- Art. 2(1): if no party has any bound Member State (all in third States or Denmark), the
    dispute is not cross-border. -/
theorem crossBorderStates_none (l : List (List Country)) (h : ∀ a ∈ l, a = []) :
    crossBorderStates l = false := by
  unfold crossBorderStates
  rw [List.any_eq_false]
  intro ⟨a, b⟩ hp hd
  obtain ⟨ha, _⟩ := mem_offDiag hp
  rw [h a ha] at hd
  simp [differs] at hd

/-- Art. 1(2) and Art. 2: a mediation and the dispute it concerns. -/
structure Dispute where
  /-- Art. 2(1): the parties. -/
  parties : List Party
  /-- Art. 1(2): the claim. -/
  claim : Claim
  /-- Art. 2(1)(a) to (d): the event fixing the relevant date. -/
  trigger : Trigger
  /-- Art. 2(2): the State where judicial proceedings or arbitration following the mediation
      are initiated, if any. -/
  laterProceedings : Option Country := none
  /-- Withdrawal Agreement Arts. 69(1)(b) and 127: present or historical UK participation. -/
  ukContext : UKContext := {}

/-- Art. 2(1): the parties' situations at the relevant date. -/
def Dispute.snapshot (d : Dispute) : List Situation :=
  d.parties.map fun p => p.situation d.trigger.date

/-- Art. 2(1): the parties' bound States at the relevant date. -/
def Dispute.statesAt (d : Dispute) : List (List Country) :=
  d.snapshot.map fun s => s.states (d.ukContext.includesUK d.trigger)

/-- Art. 2(2): proceedings or arbitration following mediation in a bound Member State in which
    no party was domiciled or habitually resident at the date of Art. 2(1)(a), (b) or (c); every
    party must have been in at least one bound Member State. -/
def Dispute.extension (d : Dispute) : Bool :=
  d.trigger.extensionDate &&
    match d.laterProceedings with
    | none => false
    | some f => boundForDispute (d.ukContext.includesUK d.trigger) f &&
        !d.statesAt.isEmpty &&
        d.statesAt.all (fun l => !l.isEmpty && decide (f ∉ l))

/-- Art. 2(1) and (2): the cross-border test for the given purpose. -/
def Dispute.crossBorder (d : Dispute) (u : Purpose) : Bool :=
  crossBorderStates d.statesAt || (u.extended && d.extension)

/-- Art. 1(2) with Art. 2: the Directive applies. -/
def Dispute.inScope (d : Dispute) (u : Purpose) : Bool :=
  d.claim.materialScope && d.crossBorder u

/-- Art. 2(1): the test depends only on the parties' situations at the relevant date (and on
    the trigger, later proceedings and UK participation context). -/
theorem crossBorder_congr (d d' : Dispute) (hs : d.snapshot = d'.snapshot)
    (ht : d.trigger = d'.trigger) (hl : d.laterProceedings = d'.laterProceedings)
    (u : Purpose) (hc : d.ukContext = d'.ukContext) : d.crossBorder u = d'.crossBorder u := by
  have hst : d.statesAt = d'.statesAt := by simp only [Dispute.statesAt, hs, hc, ht]
  simp only [Dispute.crossBorder, Dispute.extension, hst, ht, hl, hc]

/-- Art. 2(1): a change of domicile or habitual residence after the relevant date does not
    change the answer. -/
theorem crossBorder_after_move (d : Dispute) (f : Party → Party)
    (hf : ∀ p ∈ d.parties, (f p).situation d.trigger.date = p.situation d.trigger.date)
    (u : Purpose) : ({ d with parties := d.parties.map f } : Dispute).crossBorder u =
      d.crossBorder u := by
  apply crossBorder_congr
  · simp only [Dispute.snapshot, List.map_map, Function.comp_def]
    exact List.map_inj_left.2 hf
  · rfl
  · rfl
  · rfl

/-- Art. 2(1): a purely domestic dispute (every party connected, at the relevant date, only
    with one and the same State) is not cross-border. -/
theorem domestic_not_crossBorder (d : Dispute) (c : Country)
    (h : ∀ p ∈ d.parties, ∀ s ∈ (p.situation d.trigger.date).states (d.ukContext.includesUK d.trigger), s = c) :
    crossBorderStates d.statesAt = false := by
  apply crossBorderStates_single c
  intro a ha s hs
  simp only [Dispute.statesAt, Dispute.snapshot, List.map_map, List.mem_map,
    Function.comp_def] at ha
  obtain ⟨p, hp, rfl⟩ := ha
  exact h p hp s hs

/-- Art. 1(2) and Art. 2(1) (C-75/16 Menini, paras. 31 to 34): a purely domestic dispute is
    outside the scope of the Directive, whatever the national law extending it. -/
theorem domestic_outside_scope (d : Dispute) (c : Country)
    (h : ∀ p ∈ d.parties, ∀ s ∈ (p.situation d.trigger.date).states (d.ukContext.includesUK d.trigger), s = c) :
    d.inScope .general = false := by
  simp [Dispute.inScope, Dispute.crossBorder, domestic_not_crossBorder d c h, Purpose.extended]

/-- Art. 2(2): for Arts. 7 and 8 a domestic dispute stays outside the scope if no proceedings
    or arbitration follow in another Member State. -/
theorem domestic_outside_arts7and8 (d : Dispute) (c : Country)
    (h : ∀ p ∈ d.parties, ∀ s ∈ (p.situation d.trigger.date).states (d.ukContext.includesUK d.trigger), s = c)
    (hl : d.laterProceedings = none) : d.inScope .arts7and8 = false := by
  simp [Dispute.inScope, Dispute.crossBorder, domestic_not_crossBorder d c h, Dispute.extension,
    hl]

/-- Art. 2(2): the extension never applies to the date of an invitation under Art. 2(1)(d). -/
theorem invitation_no_extension (d : Dispute) (t : Date) (h : d.trigger = .invitation t) :
    d.extension = false := by
  simp [Dispute.extension, h, Trigger.extensionDate]

/-- Art. 2(1) and (2): the extended test for Arts. 7 and 8 is never narrower than the general
    one. -/
theorem crossBorder_general_le (d : Dispute) (h : d.crossBorder .general = true) :
    d.crossBorder .arts7and8 = true := by
  simp only [Dispute.crossBorder, Purpose.extended, Bool.false_and, Bool.or_false] at h
  simp [Dispute.crossBorder, h]

/-! ### Fixtures for the counterexamples -/

/-- Art. 2(1): a natural person domiciled and habitually resident in one State throughout. -/
def resident (c : Country) : Party := ⟨fun _ => ⟨.natural c, [c]⟩⟩

/-- Art. 2(1) and Withdrawal Agreement Arts. 69 and 127: for a disposable civil claim
    between a French and a UK resident, general scope turns on UK participation. -/
theorem france_UK_scope (t : Trigger) (ctx : UKContext) :
    ({ parties := [resident .FR, resident .UK], claim := ⟨.civilCommercial, true⟩,
       trigger := t, ukContext := ctx } : Dispute).inScope .general = ctx.includesUK t := by
  cases h : ctx.includesUK t <;>
    simp [Dispute.inScope, Dispute.crossBorder, Claim.materialScope, Purpose.extended,
      Dispute.statesAt, Dispute.snapshot, Situation.states, resident, crossBorderStates,
      offDiag, differs, Person.domiciles, boundForDispute, bound, Country.isMS, h]

/-- Art. 2(2) counterexample: two parties in France agree to mediate on 2 March 2026, and
    proceedings are later brought in Germany. -/
def frenchMediationGermanCourt : Dispute :=
  { parties := [resident .FR, resident .FR]
    claim := ⟨.civilCommercial, true⟩
    trigger := .agreement ⟨2026, 3, 2⟩
    laterProceedings := some .DE }

/-- Art. 2(2): the domestic theorem fails for Arts. 7 and 8 when proceedings follow in another
    Member State. -/
theorem art2_2_counterexample :
    frenchMediationGermanCourt.inScope .general = false ∧
      frenchMediationGermanCourt.inScope .arts7and8 = true := by
  decide

/-- Art. 2(1) non-vacuity: a dispute between parties in France and Germany is in scope. -/
theorem crossBorder_witness :
    ({ parties := [resident .FR, resident .DE], claim := ⟨.civilCommercial, true⟩,
       trigger := .courtOrder ⟨2026, 3, 2⟩ } : Dispute).inScope .general = true := by
  decide

/-- Art. 1(3) and Art. 2(1): a dispute between parties in France and Denmark is not
    cross-border, as Denmark is not a Member State for the Directive. -/
theorem denmark_counterexample :
    ({ parties := [resident .FR, resident .DK], claim := ⟨.civilCommercial, true⟩,
       trigger := .courtOrder ⟨2026, 3, 2⟩ } : Dispute).crossBorder .arts7and8 = false := by
  decide

/-! ## Mediation and mediator (Art. 3) -/

/-- Art. 3(a): how the process was initiated. -/
inductive Initiation where
  /-- Art. 3(a): by the parties. -/
  | parties
  /-- Art. 3(a): suggested by a court. -/
  | suggestedByCourt
  /-- Art. 3(a): ordered by a court. -/
  | orderedByCourt
  /-- Art. 3(a): prescribed by the law of a Member State. -/
  | prescribedByLaw
  deriving DecidableEq, Repr

/-- Art. 3: who assists the parties. -/
inductive Assistant where
  /-- Art. 3(b): a third person asked to conduct the mediation effectively, impartially and
      competently, whatever the profession or appointment. This encodes the task entrusted to
      the person, not a subsequent assessment of their performance. -/
  | thirdPerson
  /-- Art. 3(a) and (b), recitals 11 and 12: a third person acting in another capacity, for
      example an expert determining the dispute or issuing a formal recommendation. -/
  | otherThirdPerson
  /-- Art. 3(a), second subparagraph: a judge not responsible for any judicial proceedings
      concerning the dispute. -/
  | judgeNotResponsible
  /-- Art. 3(a), second subparagraph: the court or judge seised, in the course of the
      proceedings (excluded). -/
  | judgeSeised
  /-- Art. 3(a): nobody (direct negotiation). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 3(a): a dispute settlement process. -/
structure Process where
  /-- Art. 3(a): a structured process, however named. -/
  structured : Bool
  /-- Art. 3(a): the number of parties to the dispute. -/
  numberOfParties : Nat
  /-- Art. 3(a) and recital 13: the parties attempt by themselves, on a voluntary basis, to
      reach an agreement (they are in charge and may end it at any time). -/
  voluntary : Bool
  /-- Art. 3: who assists the parties. -/
  assistant : Assistant
  /-- Art. 3(a): how the process was initiated. -/
  initiation : Initiation
  deriving DecidableEq, Repr

/-- Art. 3(a): the person assisting is a mediator within Art. 3(b) or a judge not responsible
    for the proceedings. -/
def Assistant.qualifies : Assistant → Bool
  | .thirdPerson | .judgeNotResponsible => true
  | .otherThirdPerson | .judgeSeised | .none => false

/-- Art. 3(a): the process is a mediation. -/
def Process.isMediation (p : Process) : Bool :=
  p.structured && decide (2 ≤ p.numberOfParties) && p.voluntary && p.assistant.qualifies

/-- Art. 3(a): the way the process was initiated does not matter. -/
theorem isMediation_initiation (p : Process) (i : Initiation) :
    ({ p with initiation := i } : Process).isMediation = p.isMediation := rfl

/-- Art. 3(a), second subparagraph: settlement attempts by the judge seised are not
    mediation. -/
theorem judgeSeised_not_mediation (p : Process) (h : p.assistant = .judgeSeised) :
    p.isMediation = false := by
  simp [Process.isMediation, h, Assistant.qualifies]

/-! ## Quality and information (Arts. 4, 9 and 10) -/

/-- Arts. 4, 9 and 10: the encouragement and information measures, as findings. -/
structure Promotion where
  /-- Art. 4(1): voluntary codes of conduct by mediators and mediation organisations. -/
  codesOfConduct : Bool
  /-- Art. 4(1): other effective quality control mechanisms. -/
  qualityControl : Bool
  /-- Art. 4(2): initial and further training of mediators. -/
  training : Bool
  /-- Art. 9: public information on contacting mediators and mediation organisations, in
      particular on the Internet. -/
  publicInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the Member State encourages codes of conduct, quality control and training. -/
def Promotion.art4 (p : Promotion) : Bool :=
  p.codesOfConduct && p.qualityControl && p.training

/-- Art. 9: the Member State encourages public information. -/
def Promotion.art9 (p : Promotion) : Bool := p.publicInformation

/-- Art. 10 with Art. 6(3): the Commission publishes the competent courts and authorities that
    were communicated; it may only publish what was communicated. -/
def commissionPublishes (communicated : List Country) (c : Country) : Bool :=
  bound c && communicated.contains c

/-! ## Recourse to mediation (Art. 5) -/

/-- Art. 5(1), first sentence: the court seised may invite the parties to use mediation when
    appropriate, having regard to all the circumstances. -/
def mayInvite (appropriate : Bool) : Bool := appropriate

/-- Art. 5(1), second sentence: invitation to an information session, if such sessions are
    held and easily available. -/
def mayInviteToInformation (appropriate held easilyAvailable : Bool) : Bool :=
  appropriate && held && easilyAvailable

/-- Art. 5(2): the kind of national measure. -/
inductive NationalMeasure where
  /-- Art. 5(2): compulsory mediation before judicial proceedings start. -/
  | compulsoryBefore
  /-- Art. 5(2): compulsory mediation after judicial proceedings have started. -/
  | compulsoryAfter
  /-- Art. 5(2): incentives to use mediation. -/
  | incentives
  /-- Art. 5(2): sanctions for not using mediation. -/
  | sanctions
  deriving DecidableEq, Repr

/-- Art. 5(2): a national rule on recourse to mediation. -/
structure NationalRule where
  /-- Art. 5(2): the measure. -/
  measure : NationalMeasure
  /-- Art. 5(2): whether it prevents the parties from exercising their right of access to the
      judicial system (a finding; see C-75/16 Menini for Directive 2013/11). -/
  preventsAccess : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the Directive leaves the national rule unaffected only if it does not prevent
    access to the judicial system. -/
def NationalRule.unaffected (r : NationalRule) : Bool := !r.preventsAccess

/-- Art. 5(2): the kind of measure is irrelevant; only access to justice matters. -/
theorem unaffected_iff (r : NationalRule) : r.unaffected = true ↔ r.preventsAccess = false := by
  cases r with
  | mk m p => cases p <;> simp [NationalRule.unaffected]

/-! ## Enforceability (Art. 6) -/

/-- Art. 6(1): who requests enforceability. -/
inductive Requester where
  /-- Art. 6(1): all the parties. -/
  | allParties
  /-- Art. 6(1): one party with the explicit consent of the others. -/
  | oneWithConsent
  /-- Art. 6(1): one party without the explicit consent of the others. -/
  | oneWithoutConsent
  deriving DecidableEq, Repr

/-- Art. 6(1): a request that the content of an agreement be made enforceable. -/
structure EnforceabilityRequest where
  /-- Art. 6(1): the agreement is written. -/
  written : Bool
  /-- Art. 6(1): the agreement results from mediation. -/
  fromMediation : Bool
  /-- Art. 6(1): who requests. -/
  requester : Requester
  /-- Art. 6(1): the content is contrary to the law of the Member State of the request. -/
  contraryToLaw : Bool
  /-- Art. 6(1): the law of that Member State provides for its enforceability. -/
  lawProvides : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the request is admissible (written agreement from mediation, requested by all or
    with explicit consent). -/
def EnforceabilityRequest.admissible (r : EnforceabilityRequest) : Bool :=
  r.written && r.fromMediation && r.requester != .oneWithoutConsent

/-- Art. 6(1): the content shall be made enforceable unless it is contrary to the law of the
    Member State of the request or that law does not provide for its enforceability. -/
def EnforceabilityRequest.mustBeMadeEnforceable (r : EnforceabilityRequest) : Bool :=
  r.admissible && !r.contraryToLaw && r.lawProvides

/-- Art. 6(1): no enforceability at the request of one party without the explicit consent of
    the others. -/
theorem no_consent_no_enforceability (r : EnforceabilityRequest)
    (h : r.requester = .oneWithoutConsent) : r.mustBeMadeEnforceable = false := by
  simp [EnforceabilityRequest.mustBeMadeEnforceable, EnforceabilityRequest.admissible, h]

/-- Art. 6(1): content contrary to the law of the requested State is never made enforceable
    under the Directive. -/
theorem contrary_no_enforceability (r : EnforceabilityRequest) (h : r.contraryToLaw = true) :
    r.mustBeMadeEnforceable = false := by
  simp [EnforceabilityRequest.mustBeMadeEnforceable, h]

/-- Art. 6(2): the form in which the content is made enforceable. -/
inductive EnforceableForm where
  /-- Art. 6(2): a judgment of a court. -/
  | judgment
  /-- Art. 6(2): a decision of a court or other competent authority. -/
  | decision
  /-- Art. 6(2): an authentic instrument. -/
  | authenticInstrument
  deriving DecidableEq, Repr

/-- Art. 6(4): recognition and enforcement in another Member State follow the rules applicable
    to the form used (e.g. Regulation 1215/2012), not this Directive. -/
def recognitionGovernedByDirective (_ : EnforceableForm) : Bool := false

/-! ## Confidentiality (Art. 7) -/

/-- Art. 7(1): the person asked to give evidence. -/
inductive Witness where
  /-- Art. 7(1): the mediator. -/
  | mediator
  /-- Art. 7(1): a person involved in the administration of the mediation process. -/
  | administrator
  /-- Art. 7(1): a party (not covered by Art. 7). -/
  | party
  /-- Art. 7(1): anyone else (not covered by Art. 7). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1): the proceedings in which evidence is sought. -/
inductive Proceedings where
  /-- Art. 7(1): civil and commercial judicial proceedings. -/
  | civilCommercial
  /-- Art. 7(1): arbitration. -/
  | arbitration
  /-- Art. 7(1): other proceedings, e.g. criminal (not covered by Art. 7). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1): a request that a person give evidence. -/
structure EvidenceRequest where
  /-- Art. 7(1): who is asked. -/
  witness : Witness
  /-- Art. 7(1): in which proceedings. -/
  proceedings : Proceedings
  /-- Art. 7(1): about information arising out of or in connection with a mediation process. -/
  aboutMediation : Bool
  /-- Art. 7(1): the parties agree otherwise. -/
  partiesAgree : Bool
  /-- Art. 7(1)(a): compelling this evidence is necessary for overriding public-policy
      considerations of the Member State, in particular the best interests of children or
      preventing harm to a person's physical or psychological integrity. -/
  publicPolicy : Bool
  /-- Art. 7(1)(b): disclosure of the content of the agreement is necessary to implement or
      enforce it. -/
  toEnforceAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): the minimum protection: the witness may not be compelled to give evidence. It
    presupposes that the dispute is within `Dispute.inScope .arts7and8`. -/
def EvidenceRequest.isProtected (r : EvidenceRequest) : Bool :=
  (r.witness == .mediator || r.witness == .administrator) &&
    (r.proceedings == .civilCommercial || r.proceedings == .arbitration) &&
    r.aboutMediation && !r.partiesAgree && !r.publicPolicy && !r.toEnforceAgreement

/-- Art. 7(1): the parties are not protected by Art. 7. -/
theorem party_not_protected (r : EvidenceRequest) (h : r.witness = .party) :
    r.isProtected = false := by
  simp [EvidenceRequest.isProtected, h]

/-- Art. 7(1)(b): disclosure needed to enforce the agreement is never protected. -/
theorem enforcement_exception (r : EvidenceRequest) (h : r.toEnforceAgreement = true) :
    r.isProtected = false := by
  simp [EvidenceRequest.isProtected, h]

/-- Art. 7(1) and (2): a national rule (true = the witness may not be compelled) complies on a
    list of requests if it protects at least what Art. 7(1) protects. -/
def art7CompliantOn (national : EvidenceRequest → Bool) (rs : List EvidenceRequest) : Bool :=
  rs.all fun r => !r.isProtected || national r

/-- Art. 7(2): stricter national measures are allowed: adding protection keeps compliance. -/
theorem stricter_compliant (extra : EvidenceRequest → Bool) (rs : List EvidenceRequest) :
    art7CompliantOn (fun r => r.isProtected || extra r) rs = true := by
  simp only [art7CompliantOn, List.all_eq_true]
  intro r _
  cases r.isProtected <;> simp

/-! ## Limitation and prescription periods (Art. 8) -/

/-- Art. 8(1): the mediation process, from its first to its last day. -/
structure MediationPeriod where
  /-- Art. 8(1): first day of the mediation process. -/
  start : Date
  /-- Art. 8(1): last day of the mediation process. -/
  finish : Date
  deriving DecidableEq, Repr

/-- Art. 8(1): a period whose last day is `e` expires during the mediation. -/
def expiresDuring (e : Date) (m : MediationPeriod) : Bool :=
  decide (m.start.toDays ≤ e.toDays) && decide (e.toDays ≤ m.finish.toDays)

/-- Art. 8(1) and recital 24: national techniques to meet the result (the Directive does not
    harmonise them). -/
inductive LimitationRule where
  /-- Art. 8(1): mediation has no effect on the period (non-compliant). -/
  | noEffect
  /-- Art. 8(1): suspension: the days left on the first day of mediation run again after its
      end. -/
  | suspension
  /-- Art. 8(1): interruption: a new period of `n` days runs from the end of the mediation,
      never shorter than the old one. -/
  | interruption (n : Nat)
  /-- Art. 8(1): a grace period of `k` days after the end of the mediation, for periods expiring
      during it. -/
  | gracePeriod (k : Nat)
  deriving DecidableEq, Repr

/-- Art. 8(1): the last day (day number) on which proceedings may be initiated under the
    national rule. -/
def effectiveExpiry (r : LimitationRule) (e : Date) (m : MediationPeriod) : Nat :=
  match r with
  | .noEffect => e.toDays
  | .suspension =>
    if m.start.toDays ≤ e.toDays then e.toDays + (m.finish.toDays - m.start.toDays + 1)
    else e.toDays
  | .interruption n =>
    if m.start.toDays ≤ e.toDays then max e.toDays (m.finish.toDays + n) else e.toDays
  | .gracePeriod k =>
    if expiresDuring e m = true then max e.toDays (m.finish.toDays + k) else e.toDays

/-- Art. 8(1): the last day as a date. -/
def effectiveExpiryDate (r : LimitationRule) (e : Date) (m : MediationPeriod) : Date :=
  Date.ofDays (effectiveExpiry r e m)

/-- Art. 8(1): the rule meets the result: a period expiring during the mediation is still open
    on the day after it ends. It presupposes that the dispute is within
    `Dispute.inScope .arts7and8`. -/
def Art8Compliant (r : LimitationRule) : Prop :=
  ∀ e m, m.start.toDays ≤ m.finish.toDays → expiresDuring e m = true →
    m.finish.toDays < effectiveExpiry r e m

/-- Art. 8(1): no national technique shortens the period. -/
theorem expiry_le_effective (r : LimitationRule) (e : Date) (m : MediationPeriod) :
    e.toDays ≤ effectiveExpiry r e m := by
  cases r <;> simp only [effectiveExpiry] <;> (try split) <;> omega

/-- Art. 8(1): suspension meets the result. -/
theorem suspension_compliant : Art8Compliant .suspension := by
  intro e m _ hd
  simp only [expiresDuring, Bool.and_eq_true, decide_eq_true_eq] at hd
  simp only [effectiveExpiry]
  split <;> omega

/-- Art. 8(1): interruption with a new period of at least one day meets the result. -/
theorem interruption_compliant (n : Nat) (hn : 1 ≤ n) : Art8Compliant (.interruption n) := by
  intro e m _ hd
  simp only [expiresDuring, Bool.and_eq_true, decide_eq_true_eq] at hd
  simp only [effectiveExpiry]
  split <;> omega

/-- Art. 8(1): a grace period of at least one day after the end meets the result. -/
theorem grace_compliant (k : Nat) (hk : 1 ≤ k) : Art8Compliant (.gracePeriod k) := by
  intro e m _ hd
  simp only [effectiveExpiry]
  simp only [hd, ite_true]
  omega

/-- Art. 8(1) counterexample: a rule giving mediation no effect does not meet the result. -/
theorem noEffect_not_compliant : ¬ Art8Compliant .noEffect := by
  intro h
  have := h ⟨2026, 1, 10⟩ ⟨⟨2026, 1, 1⟩, ⟨2026, 1, 31⟩⟩ (by decide) (by decide)
  simp only [effectiveExpiry] at this
  exact absurd this (by decide)

/-- Art. 8(1) counterexample: a grace period of zero days does not meet the result. -/
theorem grace_zero_not_compliant : ¬ Art8Compliant (.gracePeriod 0) := by
  intro h
  have := h ⟨2026, 1, 31⟩ ⟨⟨2026, 1, 1⟩, ⟨2026, 1, 31⟩⟩ (by decide) (by decide)
  revert this
  decide

/-- Art. 8(2): the Art. 8(1) result is owed unless limitation is governed by an international
    agreement to which the Member States are party (e.g. transport law, recital 24). -/
def art8Applies (internationalAgreement : Bool) : Bool := !internationalAgreement

/-- Art. 8(1) and (2): proceedings are barred on day `filed` under the national rule, where the
    international agreement, if any, keeps its own expiry. -/
def barred (r : LimitationRule) (internationalAgreement : Bool) (e : Date) (m : MediationPeriod)
    (filed : Date) : Bool :=
  if art8Applies internationalAgreement then decide (effectiveExpiry r e m < filed.toDays)
  else decide (e.toDays < filed.toDays)

/-- Art. 8(1): under suspension, filing on the day after the mediation ends is never barred
    when the period expired during it. -/
theorem suspension_day_after (e : Date) (m : MediationPeriod) (hm : m.start.toDays ≤ m.finish.toDays)
    (hd : expiresDuring e m = true) :
    barred .suspension false e m (m.finish.addDays 1) = false := by
  have h1 := suspension_compliant e m hm hd
  have h2 : (m.finish.addDays 1).toDays = m.finish.toDays + 1 := (Date.ofDays_spec _).2
  simp only [barred, art8Applies, Bool.not_false, ite_true, h2, decide_eq_false_iff_not]
  omega

end EuLaw.CivilJustice.Mediation
