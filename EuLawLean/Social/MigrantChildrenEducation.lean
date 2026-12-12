import EuLawLean.Social.FreeMovementWorkers
import EuLawLean.Time.Reg1182_71

/-!
# Education of the children of migrant workers

Council Directive 77/486/EEC of 25 July 1977, OJ L 199, 6 August 1977, pp. 32-33.
ELI <http://data.europa.eu/eli/dir/1977/486/oj>. Text in force checked on 12 December
2026 against EUR-Lex and CELLAR (31977L0486, original text, no amending act or separate
consolidation). Dates and original addressees come from the document information at
<https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:31977L0486>.

The unit of assessment in Arts. 1 to 3 is a host Member State with a list of children and
a list of teachers. Each list must cover the population being assessed. Residence, dependency,
compulsory attendance under host law and the classification of work as employment are inputs.
A person who has only worked on a self-employed basis has no qualifying employment.
The child need not have the worker's nationality. The model uses the Union membership of
`Institutions.MemberState` for current cases and leaves EEA extensions and accession terms
outside the Directive.

Appropriateness in the national circumstances and legal system, adaptation to the child and
the content of national measures are factual assessments. A reception offer may be declined.
Art. 3 concerns promoting teaching, with no test of take-up, price or intention to return.
The language type is open because neither national official languages nor mother tongues
are limited to the working languages of the EU institutions.
-/

namespace EuLaw.Social.MigrantChildrenEducation

open EuLaw.Institutions (MemberState)
open EuLaw.Social.FreeMovementWorkers (Worker Course mustBeAdmitted)
open EuLaw.Time

/-! ## Art. 1. Scope -/

/-- Art. 1. One possible supporting worker and one State of employment. Both employment
    flags refer to the State recorded in `worker.host`. -/
structure WorkerLink where
  worker : Worker
  childIsDependant : Bool
  employedNow : Bool
  employedPreviously : Bool
  deriving Repr

/-- Art. 1. The same worker must support the child, be a national of another Member
    State and have current or former employment in the State under assessment. -/
def WorkerLink.qualifies (w : WorkerLink) (host : MemberState) : Bool :=
  decide (w.worker.host = host) && w.childIsDependant && w.worker.isOtherMemberStateNational &&
    (w.employedNow || w.employedPreviously)

/-- Art. 1. Residence and compulsory attendance refer to the host State under assessment. -/
structure Child where
  residentInHost : Bool
  attendanceCompulsory : Bool
  links : List WorkerLink
  deriving Repr

/-- Art. 1. One qualifying worker suffices. -/
def Child.inScope (c : Child) (host : MemberState) : Bool :=
  c.residentInHost && c.attendanceCompulsory && c.links.any (·.qualifies host)

/-- Art. 1. Dependency on one person and employment of another cannot be pooled. -/
theorem inScope_iff (c : Child) (host : MemberState) :
    c.inScope host = true ↔
      c.residentInHost = true ∧ c.attendanceCompulsory = true ∧
      ∃ w ∈ c.links, w.worker.host = host ∧ w.childIsDependant = true ∧
        w.worker.isOtherMemberStateNational = true ∧
        (w.employedNow = true ∨ w.employedPreviously = true) := by
  simp [Child.inScope, WorkerLink.qualifies, and_assoc]

/-- Art. 1. Moving all current jobs into the employment history preserves coverage
    provided that the child's residence, dependency and schooling facts stay the same. -/
theorem scope_after_employment_ends (c : Child) (host : MemberState) :
    ({ c with links := c.links.map fun w =>
        { w with employedNow := false, employedPreviously := w.employedNow || w.employedPreviously }
      } : Child).inScope host = c.inScope host := by
  simp [Child.inScope, List.any_map, Function.comp_def, WorkerLink.qualifies]

/-- Art. 1 compared with Art. 10, first paragraph, of Regulation 492/2011. For a child
    with one parent under consideration, the shared admission test must be supplemented
    with dependency and compulsory attendance. No parentage test is imposed on other links. -/
theorem single_parent_scope (p : Worker) (now past resident dependent compulsory : Bool)
    (course : Course) :
    (Child.mk resident compulsory [⟨p, dependent, now, past⟩]).inScope p.host =
      (mustBeAdmitted p (now || past) resident course && dependent && compulsory) := by
  simp [Child.inScope, WorkerLink.qualifies, mustBeAdmitted, Bool.and_assoc,
    Bool.and_comm, Bool.and_left_comm]

/-! ## Art. 2. Initial reception and teacher training -/

variable {L : Type}

/-- Art. 2, first paragraph. Adaptation is assessed for this child's specific needs
    in the teaching of this particular language. -/
structure LanguageClass (L : Type) where
  language : L
  adapted : Bool

/-- Art. 2, first paragraph. One offer of initial reception tuition to this child.
    The charge is for the whole offer, including its language classes. -/
structure Offer (L : Type) where
  location : MemberState
  feeCents : Nat
  classes : List (LanguageClass L)

/-- Art. 2, first paragraph. A single free offer in the territory must include
    adapted teaching of at least one official language of the host State. -/
def Offer.suitable [DecidableEq L] (o : Offer L) (host : MemberState) (official : List L) : Bool :=
  decide (o.location = host) && o.feeCents == 0 &&
    o.classes.any fun k => k.adapted && decide (k.language ∈ official)

/-- Art. 2, second paragraph. Measures taken for a teacher who is to provide reception
    tuition. The French text specifies initial and continuing training. -/
structure Teacher where
  assignedToReception : Bool
  initialTrainingMeasures : Bool
  furtherTrainingMeasures : Bool

/-- Art. 2, second paragraph. Both kinds of measures are necessary for each teacher
    assigned to this tuition, including teachers who have yet to start. -/
def Teacher.trainingOK (t : Teacher) : Bool :=
  if t.assignedToReception then t.initialTrainingMeasures && t.furtherTrainingMeasures else true

/-! ## Art. 3. Cooperation with States of origin -/

/-- Art. 3. Promotion measures for one child. Cooperation and culture are assessed
    relative to the relevant States and country of origin, respectively. -/
structure Promotion (L : Type) where
  appropriateInNationalContext : Bool
  cooperationWithStatesOfOrigin : Bool
  coordinatedWithNormalEducation : Bool
  languagesPromoted : List L
  cultureOfOriginPromoted : Bool

/-- Art. 3. The mother tongue and the culture of the country of origin are cumulative.
    Neither an actual offer of teaching nor a particular fee is prescribed here. -/
def Promotion.meetsDuty [DecidableEq L] (m : Promotion L) (motherTongue : L) : Bool :=
  m.appropriateInNationalContext && m.cooperationWithStatesOfOrigin &&
    m.coordinatedWithNormalEducation && decide (motherTongue ∈ m.languagesPromoted) &&
    m.cultureOfOriginPromoted

/-- Arts. 1 to 3. The child's circumstances and the measures for that child. -/
structure Pupil (L : Type) where
  child : Child
  motherTongue : L
  receptionMeasuresAppropriate : Bool
  offers : List (Offer L)
  promotion : Promotion L

/-- Art. 2, first paragraph. The national measures must ensure an appropriate offer. -/
def Pupil.receptionOK [DecidableEq L] (p : Pupil L) (host : MemberState) (official : List L) :
    Bool :=
  p.receptionMeasuresAppropriate && p.offers.any (·.suitable host official)

/-- Art. 2, first paragraph. The price, location and adapted official-language class
    must all be witnessed by the same offer. An unsuitable extra offer does no harm. -/
theorem reception_iff [DecidableEq L] (p : Pupil L) (host : MemberState) (official : List L) :
    p.receptionOK host official = true ↔ p.receptionMeasuresAppropriate = true ∧
      ∃ o ∈ p.offers, o.location = host ∧ o.feeCents = 0 ∧
        ∃ k ∈ o.classes, k.adapted = true ∧ k.language ∈ official := by
  simp [Pupil.receptionOK, Offer.suitable, and_assoc]

/-- Arts. 1 to 3 and Art. 6. The addressee is the host Member State. Its official
    languages are supplied under national law. The two lists have separate scopes. -/
structure Programme (L : Type) where
  host : MemberState
  official : List L
  pupils : List (Pupil L)
  teachers : List Teacher

/-- Arts. 1 to 3. The two child-specific duties have the same beneficiaries.
    The training duty is assessed separately for all teachers assigned to reception. -/
def Programme.meetsDuties [DecidableEq L] (s : Programme L) : Bool :=
  s.teachers.all Teacher.trainingOK &&
    s.pupils.all fun p => if p.child.inScope s.host then
      p.receptionOK s.host s.official && p.promotion.meetsDuty p.motherTongue
    else true

/-- Arts. 1 to 3. Successful measures for one group cannot compensate for a gap
    affecting another teacher or another child. This also characterises the empty lists. -/
theorem programme_iff [DecidableEq L] (s : Programme L) :
    s.meetsDuties = true ↔
      (∀ t ∈ s.teachers, t.assignedToReception = true →
        t.initialTrainingMeasures = true ∧ t.furtherTrainingMeasures = true) ∧
      (∀ p ∈ s.pupils, p.child.inScope s.host = true →
        p.receptionOK s.host s.official = true ∧ p.promotion.meetsDuty p.motherTongue = true) := by
  have active (b : Bool) (q : Prop) : (b = false ∨ q) ↔ (b = true → q) := by
    cases b <;> simp
  simp [Programme.meetsDuties, Teacher.trainingOK, active]

/-- Arts. 2 and 3. If the child's mother tongue is the sole official language,
    the same language must occur both in an adapted class within a free reception
    offer and in promotion measures, which must also extend to culture. -/
theorem shared_language [DecidableEq L] (s : Programme L) (p : Pupil L)
    (ok : s.meetsDuties = true) (hp : p ∈ s.pupils) (hc : p.child.inScope s.host = true)
    (only : s.official = [p.motherTongue]) :
    (∃ o ∈ p.offers, o.location = s.host ∧ o.feeCents = 0 ∧
      ∃ k ∈ o.classes, k.adapted = true ∧ k.language = p.motherTongue) ∧
    p.motherTongue ∈ p.promotion.languagesPromoted ∧ p.promotion.cultureOfOriginPromoted = true := by
  obtain ⟨hr, hm⟩ := ((programme_iff s).mp ok).2 p hp hc
  have offer := ((reception_iff p s.host s.official).mp hr).2
  simp [Promotion.meetsDuty] at hm
  exact ⟨by simpa [only] using offer, hm.1.2, hm.2⟩

/-! ## Arts. 4 to 6. Implementation and information for the Commission -/

/-- Art. 6. The Member States to which the Directive was originally notified,
    as listed by EUR-Lex. This fixes the population for the original timetable only. -/
inductive OriginalAddressee where
  | belgium | denmark | germany | ireland | france | italy | luxembourg | netherlands | unitedKingdom
  deriving DecidableEq, Repr

/-- Arts. 4 and 5. The notification date, also the date of effect, precedes publication. -/
def notification : Date := ⟨1977, 8, 2⟩

/-- Art. 4, first paragraph. Four years from notification. We use the anniversary
    listed by EUR-Lex, before any working-day adjustment. -/
def transpositionDeadline : Date :=
  Date.ofDays ((Reg1182_71.Period.years 4).lastDay notification)

/-- Art. 5. The initial five years run from notification of the Directive,
    independently of the date of national implementation. -/
def informationDeadline : Date :=
  Date.ofDays ((Reg1182_71.Period.years 5).lastDay notification)

/-- Arts. 4 and 5. The first information deadline follows the transposition date. -/
theorem original_timetable :
    transpositionDeadline = ⟨1981, 8, 2⟩ ∧ informationDeadline = ⟨1982, 8, 2⟩ ∧
    transpositionDeadline < informationDeadline := by decide

/-- Arts. 4 and 5. Alternative calculation under Art. 3(4) of Regulation 1182/71
    with no public holidays. Only the four-year anniversary falls on a Sunday.
    This comparison leaves the EUR-Lex transposition date unchanged in the model. -/
theorem working_day_reading :
    transpositionDeadline.weekday = .sunday ∧
    Reg1182_71.periodEndDate [] notification (.years 4) = transpositionDeadline.addDays 1 ∧
    Reg1182_71.periodEndDate [] notification (.years 5) = informationDeadline := by decide

/-- Art. 5. One subsequent regular interval. The Commission's requests determine
    which intervals call for information. The Directive fixes no interval length. -/
structure FollowUp where
  requestedByCommission : Bool
  allRelevantInformationSent : Bool

/-- Arts. 4 to 6. Record for one original addressee. Dates indicate completion of
    all necessary measures or transmission of all relevant application information
    to the Commission for its report to the Council. Absence means still outstanding.
    Measures already in place may predate notification. Immediacy of notice is an input
    because Art. 4 gives no numerical grace period. The list must cover all subsequent
    regular intervals under review. Its schedule and the requests are supplied as facts. -/
structure Implementation where
  state : OriginalAddressee
  measuresCompleted : Option Date
  commissionInformedForthwith : Bool
  allProvisionsCommunicated : Bool
  firstInformationSent : Option Date
  subsequentIntervals : List FollowUp

/-- Art. 4, both paragraphs. Immediate notice of implementation and communication
    of all legislative, regulatory, administrative and other provisions adopted in
    the field are separate obligations. -/
def Implementation.transpositionOK (i : Implementation) : Bool :=
  i.measuresCompleted.any (fun d => decide (d.Valid ∧ d ≤ transpositionDeadline)) &&
    i.commissionInformedForthwith && i.allProvisionsCommunicated

/-- Art. 5. The first transmission is unconditional. Later transmissions are assessed
    for each regular interval for which the Commission requests them. -/
def Implementation.informationOK (i : Implementation) : Bool :=
  i.firstInformationSent.any (fun d => decide (d.Valid ∧ notification ≤ d ∧ d ≤ informationDeadline)) &&
    i.subsequentIntervals.all fun r => !r.requestedByCommission || r.allRelevantInformationSent

/-- Art. 5. A single unanswered request defeats compliance even if the initial
    information was timely and every other interval was covered. -/
theorem unanswered_request (i : Implementation) (r : FollowUp) (hr : r ∈ i.subsequentIntervals)
    (asked : r.requestedByCommission = true) (missing : r.allRelevantInformationSent = false) :
    i.informationOK = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  have sent := (List.all_eq_true.mp (Bool.and_eq_true _ _ |>.mp h).2) r hr
  simp [asked, missing] at sent

end EuLaw.Social.MigrantChildrenEducation
