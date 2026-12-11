import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.RightToInformation
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.AccessToLawyer

/-!
# Directive (EU) 2016/800: procedural safeguards for children who are suspects or accused persons

Source: Directive (EU) 2016/800 of the European Parliament and of the Council of 11 May 2016 on
procedural safeguards for children who are suspects or accused persons in criminal proceedings,
OJ L 132, 21.5.2016, p. 1, ELI <http://data.europa.eu/eli/dir/2016/800/oj>, retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32016L0800>). Version used: the original
text `32016L0800`; CELLAR records no amending act and no corrigendum. Pending proposals were not
checked against their text; none is modelled.

Denmark (Protocol No 22, recital 70) and Ireland (Protocol No 21, recital 69) are not bound; the
`State` type of `PresumptionOfInnocence` is reused. The scope test of Art. 2(1), (4) and (6) has
the same structure as Art. 2(1), (3) and (4) of Directive 2013/48/EU and reuses
`AccessToLawyer.applies`; the earliest-trigger rule of Art. 6(3) is that of Art. 3(2) of
Directive 2013/48/EU and reuses `AccessToLawyer.Triggers` and `AccessToLawyer.timely`; the
compelling reasons and the deciding authority of Art. 6(8) reuse the types of `AccessToLawyer`;
the new trial of Art. 16(2) reuses `PresumptionOfInnocence.Trial`.

## Case law (operative parts read on CELLAR in this run)

* C-603/22, criminal proceedings against M.S., J.W. and M.P., judgment of 5 September
  2024: (1) Art. 6(1) to (3), read with
  Art. 18, precludes national law that does not provide for assistance by a lawyer (court
  appointed if necessary) before the first questioning and allows questioning of a child suspect
  without a lawyer (`questioning_requires_lawyer`, `mustPostpone`); (2) Art. 2(1) and (3)
  preclude a rule ending the right to a court-appointed lawyer automatically at 18 without a
  determination of appropriateness (`formerChild_may_keep_lawyer`); (3) Art. 4(1) with Art. 5(1)
  requires information to the child and the holder of parental responsibility at the latest
  before the first questioning (`InfoGiven.beforeFirstQuestioning`); (4) Art. 19 does not
  require an exclusionary rule, provided that the court can verify respect of the right and draw
  all the inferences from a breach (`art19Compliant`).

## Checked figures and rules

* Art. 2(1), (4): children who are suspects or accused persons, from awareness (including those
  who become suspects during questioning) until final determination, sentencing and appeal
  included. Art. 2(2) and Art. 17: requested children in EAW proceedings, from arrest in the
  executing State, with Arts. 4, 5, 6, 8, 10 to 15 and 18 (and Art. 19 by its own wording).
* Art. 2(3): a person who was a child when the proceedings started and has reached 18 keeps the
  Directive, or certain provisions, where appropriate in the light of all the circumstances,
  including maturity and vulnerability; except Art. 5, Art. 8(3)(b) and Art. 15 insofar as they
  refer to the holder of parental responsibility; Member States may stop at 21.
* Art. 2(6): minor offences sanctioned by a non-court authority with appeal to a criminal court,
  or not punishable by deprivation of liberty: only the proceedings before the criminal court;
  full application whenever the child is deprived of liberty.
* Art. 3: child means below 18; where it is uncertain whether the person has reached 18, the
  person is presumed to be a child.
* Art. 4(1): rights under Directive 2012/13/EU and general aspects of the proceedings promptly;
  Directive rights in three groups: promptly (Arts. 5, 6, 14, 15(4), 18), at the earliest
  appropriate stage (Arts. 7, 8, 10, 11, 15(1), 16, 19), upon deprivation of liberty (Art. 12).
  Art. 4(2): written, oral or both, simple and accessible language, noted. Art. 4(3): Letter of
  Rights refers to this Directive.
* Art. 5: information to the holder of parental responsibility as soon as possible; another
  appropriate adult nominated by the child and accepted, otherwise a designated person, on the
  grounds (a) to (c); back to the holder when the grounds cease (5(3)).
* Art. 6: lawyer without undue delay, at the latest from the earliest of (a) to (d) (6(3));
  content (6(4)), with the listed acts (identity parades, confrontations, reconstructions);
  confidentiality (6(5)); proportionality derogation from 6(3) subject to a fair trial and the
  child's best interests (6(6)), but always before the court deciding on detention and during
  detention, and no custodial sentence without a lawyer at the trial hearings; postponement
  (6(7)); temporary derogation, exceptional, pre-trial only, on (a) life, liberty or physical
  integrity or (b) substantial jeopardy to proceedings concerning a serious offence, case by
  case, by a judicial authority or a reviewable authority (6(8)).
* Art. 7: individual assessment at the earliest appropriate stage and before indictment (7(5));
  indictment without it if in the child's best interests and available at the start of the
  trial hearings (7(6)); update (7(8)); derogation (7(9)).
* Art. 8: medical examination of children deprived of liberty, on the authorities' initiative or
  at the request of the child, the holder of parental responsibility or another appropriate
  adult, or the lawyer (8(3)); new examination where required (8(5)).
* Art. 9: audiovisual recording where proportionate; otherwise another appropriate manner such
  as verified written minutes (9(2)); identification questions (9(3)).
* Arts. 10 and 11: deprivation of liberty for the shortest appropriate period, last resort,
  reasoned decision, judicial review, periodic review at reasonable intervals by a court ex
  officio or at the request of the child, the lawyer or a non-court judicial authority;
  alternatives where possible.
* Art. 12: separation from adults in detention unless in the child's best interests (12(1)); in
  police custody also, unless best interests or exceptional impossibility compatible with best
  interests (12(2)); continued separation after 18 (12(3)); young adults (12(4)); the five
  measures of 12(5), with points (a) and (e) for every deprivation of liberty.
* Art. 14(2), (3): hearings usually without the public, or at the court's discretion; records of
  Art. 9 not publicly disseminated. Art. 15: accompaniment at court hearings (15(1) to (3)) and
  at other stages (15(4)). Art. 16: presence at trial, new trial under Directive 2016/343.
* Art. 18: legal aid guaranteeing the effective exercise of Art. 6. Art. 19: effective remedy.
  Art. 22: costs of Arts. 7, 8 and 9 borne irrespective of the outcome, except Art. 8 costs
  covered by medical insurance.
* Dates: publication 21 May 2016; entry into force on the twentieth day following publication,
  10 June 2016 (Art. 26); transposition 11 June 2019 (Art. 24(1)); data by 11 June 2021 and every
  three years (Art. 21); Commission report by 11 June 2022 (Art. 25).

Not modelled: Art. 1 (subject matter), Art. 2(5) (age of criminal responsibility left to
national law), Art. 13 (urgency and dignity, open standards), Art. 20 (training), Art. 23
(non-regression) and Art. 24(2) as rules without computable content.

## Assumptions

* Age is known as an interval of whole years (`AgeEstimate`); the person is a child, actual or
  presumed under Art. 3, exactly when the lowest plausible age is below 18. The same estimate is
  used for the age when the proceedings started (Art. 2(3)).
* Art. 2(3): "appropriate" is assessed per provision ("or certain provisions thereof") and is an
  input (the list `appropriate`). The 21-year option ends application only once 21 is
  established (`AgeEstimate.reached21` uses the lower bound).
* Art. 2(3): Arts. 5 and 15 are excluded in full for persons over 18, and so is the requester of
  Art. 8(3)(b), because the other appropriate adult of those provisions stands in only for an
  unavailable holder of parental responsibility. A narrower reading is possible: excluding only
  the words "holder of parental responsibility" would leave former children the other
  appropriate adult of Arts. 5(2), 8(3)(b), 15(2) and 15(4).
* Art. 6: a lawful Art. 6(8) derogation lifts the duty of assistance at questioning and at the
  listed acts, also for a detained child; the court deciding on detention (6(6)(a)) always
  requires a lawyer; at the trial hearings a lawyer is required where a custodial sentence is
  sought (6(6), third subparagraph) or where no Art. 6(6) derogation applies.
* Art. 9(3): identification questions may be recorded by other means; no questioning is left
  unrecorded.
* Art. 10(2): the "reasonable interval" is a parameter in the same time unit as the review
  points; the decision itself is the start of the detention.
* Art. 12(1), (2) and (4) concern detention and police custody only; "young adults" is a
  national notion (recitals) and an input.
* Open standards (best interests, proportionality, appropriateness, simple language, promptness)
  are Boolean inputs assessed by the national authority or court.
-/

namespace EuLaw.CriminalProcedure.ChildSuspects

open EuLaw.Time

/-! ## Dates and addressees (Arts. 21, 24 to 27) -/

/-- Art. 26: the Directive was published in OJ L 132 of 21 May 2016. -/
def publication : Date := ⟨2016, 5, 21⟩

/-- Art. 26: entry into force on the twentieth day following publication (10 June 2016). -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 24(1): transposition deadline, 11 June 2019. -/
def transpositionDeadline : Date := ⟨2019, 6, 11⟩

/-- Art. 21: data due by 11 June 2021 and every three years thereafter; `n` counts the rounds
    after the first. -/
def dataDue (n : Nat) : Date := ⟨2021 + 3 * n, 6, 11⟩

/-- Art. 25: Commission report due by 11 June 2022. -/
def commissionReportDue : Date := ⟨2022, 6, 11⟩

/-- Art. 27 with recitals 69 and 70: the Directive binds the Member States other than Denmark
    and Ireland. -/
def bound (s : PresumptionOfInnocence.State) : Bool := s.bound

/-- Arts. 24(1) and 26: entry into force precedes the transposition deadline. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionDeadline := by
  decide

/-- Art. 21: data rounds are three years apart. -/
theorem dataDue_step (n : Nat) : (dataDue (n + 1)).year = (dataDue n).year + 3 := by
  simp only [dataDue]
  omega

/-! ## Art. 3: child and presumption of childhood -/

/-- Art. 3, last subparagraph: what is known of a person's age, in completed years: at least
    `lo` and at most `hi`. A known age has `lo = hi`. -/
structure AgeEstimate where
  /-- Lowest plausible age. -/
  lo : Nat
  /-- Highest plausible age. -/
  hi : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1): an age that is established. -/
def AgeEstimate.known (n : Nat) : AgeEstimate := ⟨n, n⟩

/-- Art. 3(1): the person is established to be below 18. -/
def AgeEstimate.certainlyChild (a : AgeEstimate) : Bool := decide (a.hi < 18)

/-- Art. 3, last subparagraph: it is uncertain whether the person has reached 18. -/
def AgeEstimate.uncertain (a : AgeEstimate) : Bool := decide (a.lo < 18) && decide (18 ≤ a.hi)

/-- Art. 3: the person is a child, established or presumed. -/
def AgeEstimate.isChild (a : AgeEstimate) : Bool := decide (a.lo < 18)

/-- Art. 2(3), last sentence: the person is established to have reached 21. -/
def AgeEstimate.reached21 (a : AgeEstimate) : Bool := decide (21 ≤ a.lo)

/-- Art. 3: a person is treated as a child exactly when established to be below 18 or when it is
    uncertain whether 18 is reached. -/
theorem isChild_iff (a : AgeEstimate) (h : a.lo ≤ a.hi) :
    a.isChild = true ↔ a.certainlyChild = true ∨ a.uncertain = true := by
  simp only [AgeEstimate.isChild, AgeEstimate.certainlyChild, AgeEstimate.uncertain,
    Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · intro h1
    by_cases h2 : a.hi < 18
    · exact Or.inl h2
    · exact Or.inr ⟨h1, by omega⟩
  · intro h1
    rcases h1 with h1 | ⟨h1, _⟩ <;> omega

/-- Art. 3, last subparagraph: where the age is uncertain, the person is presumed a child. -/
theorem uncertain_isChild (a : AgeEstimate) (h : a.uncertain = true) : a.isChild = true := by
  simp only [AgeEstimate.uncertain, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [AgeEstimate.isChild, decide_eq_true_eq]
  exact h.1

/-- Art. 3(1): with an established age, child means below 18. -/
theorem known_isChild (n : Nat) : (AgeEstimate.known n).isChild = decide (n < 18) := rfl

/-- Art. 3(1): age in completed years on date `d` of a person born on `birth`. -/
def ageOn (birth d : Date) : Nat :=
  if d.month * 100 + d.day < birth.month * 100 + birth.day then d.year - birth.year - 1
  else d.year - birth.year

/-! ## Art. 2: scope and persons who reach 18 -/

/-- Art. 2(1) and (3): the position of the person as to age. -/
inductive Status where
  /-- Arts. 2(1) and 3: a child, established or presumed. -/
  | child
  /-- Art. 2(3): a child when the proceedings started, 18 or over now, not cut off at 21. -/
  | formerChild
  /-- Outside the Directive by age. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(3) and Art. 3: the status from the age when the person became subject to the
    proceedings, the current age and the national option to stop at 21 (`stopAt21`). -/
def status (ageAtStart ageNow : AgeEstimate) (stopAt21 : Bool) : Status :=
  if ageNow.isChild then .child
  else if ageAtStart.isChild && !(stopAt21 && ageNow.reached21) then .formerChild
  else .outside

/-- Arts. 4 to 19: the child-specific rights of the Directive. -/
inductive Right where
  /-- Art. 4: right to information. -/
  | information
  /-- Art. 5: holder of parental responsibility informed. -/
  | parentInformed
  /-- Art. 6: assistance by a lawyer. -/
  | lawyer
  /-- Art. 7: individual assessment. -/
  | individualAssessment
  /-- Art. 8: medical examination. -/
  | medicalExamination
  /-- Art. 9: audiovisual recording of questioning. -/
  | audiovisualRecording
  /-- Art. 10: limitation of deprivation of liberty. -/
  | limitationOfDeprivation
  /-- Art. 11: alternative measures. -/
  | alternativeMeasures
  /-- Art. 12: specific treatment in deprivation of liberty. -/
  | specificTreatment
  /-- Art. 13: timely and diligent treatment. -/
  | timelyTreatment
  /-- Art. 14: protection of privacy. -/
  | privacy
  /-- Art. 15(1) to (3): accompanied by the holder of parental responsibility at court
      hearings. -/
  | accompaniedCourt
  /-- Art. 15(4): accompanied at other stages of the proceedings. -/
  | accompaniedOtherStages
  /-- Art. 16: to appear in person at and participate in the trial. -/
  | appearInPerson
  /-- Art. 18: legal aid. -/
  | legalAid
  /-- Art. 19: effective remedy. -/
  | remedy
  deriving DecidableEq, Repr

/-- Arts. 4 to 19: the article of each right. -/
def Right.article : Right → Nat
  | .information => 4
  | .parentInformed => 5
  | .lawyer => 6
  | .individualAssessment => 7
  | .medicalExamination => 8
  | .audiovisualRecording => 9
  | .limitationOfDeprivation => 10
  | .alternativeMeasures => 11
  | .specificTreatment => 12
  | .timelyTreatment => 13
  | .privacy => 14
  | .accompaniedCourt => 15
  | .accompaniedOtherStages => 15
  | .appearInPerson => 16
  | .legalAid => 18
  | .remedy => 19

/-- Arts. 4 to 19: every child-specific right in criminal proceedings. -/
def allRights : List Right :=
  [.information, .parentInformed, .lawyer, .individualAssessment, .medicalExamination,
    .audiovisualRecording, .limitationOfDeprivation, .alternativeMeasures, .specificTreatment,
    .timelyTreatment, .privacy, .accompaniedCourt, .accompaniedOtherStages, .appearInPerson,
    .legalAid, .remedy]

/-- Arts. 4 to 19: the list is complete. -/
theorem mem_allRights (r : Right) : r ∈ allRights := by
  cases r <;> decide

/-- Art. 17 (Arts. 4, 5, 6, 8, 10 to 15 and 18) and Art. 19: rights of requested children in
    EAW proceedings. -/
def eawRights : List Right :=
  [.information, .parentInformed, .lawyer, .medicalExamination, .limitationOfDeprivation,
    .alternativeMeasures, .specificTreatment, .timelyTreatment, .privacy, .accompaniedCourt,
    .accompaniedOtherStages, .legalAid, .remedy]

/-- Art. 2(3): the provisions excepted for persons over 18 because they refer to a holder of
    parental responsibility (Arts. 5 and 15; Art. 8(3)(b) is handled in `Requester.allowed`). -/
def Right.refersToParent : Right → Bool
  | .parentInformed => true
  | .accompaniedCourt => true
  | .accompaniedOtherStages => true
  | _ => false

/-- Art. 2(1) and (2), Art. 17: the rights available in each kind of proceedings. -/
def baseRights : AccessToLawyer.Proceedings → List Right
  | .criminal => allRights
  | .eaw => eawRights

/-- Art. 2(3): the rights for a status, given the provisions found appropriate for a person who
    has reached 18. -/
def rightsFor (st : Status) (p : AccessToLawyer.Proceedings) (appropriate : List Right) :
    List Right :=
  match st with
  | .child => baseRights p
  | .formerChild => (baseRights p).filter (fun r => !r.refersToParent && appropriate.contains r)
  | .outside => []

/-- Arts. 2 and 3: the facts of a case relevant to the scope of the Directive. -/
structure Case where
  /-- Art. 2(1) or (2): criminal or EAW proceedings. -/
  proceedings : AccessToLawyer.Proceedings
  /-- Art. 2(1), (4): phase of the criminal proceedings. -/
  phase : RightToInformation.Phase
  /-- Art. 2(6)(a), (b): minor-offence situation. -/
  minorOffence : AccessToLawyer.MinorOffence
  /-- Art. 2(6): the forum of the step. -/
  forum : AccessToLawyer.Forum
  /-- Art. 2(6), last subparagraph: the child is deprived of liberty. -/
  deprived : Bool
  /-- Art. 2(2): arrested in the executing State (EAW). -/
  eawArrested : Bool
  /-- Art. 2(3): age when the person became subject to the proceedings. -/
  ageAtStart : AgeEstimate
  /-- Art. 3: current age. -/
  ageNow : AgeEstimate
  /-- Art. 2(3): provisions whose application is appropriate for a person over 18. -/
  appropriate : List Right
  deriving DecidableEq, Repr

/-- Art. 2(1), (2), (4) and (6): the proceedings are within the Directive. -/
def Case.inScope (c : Case) : Bool :=
  match c.proceedings with
  | .criminal => AccessToLawyer.applies c.phase c.minorOffence c.forum c.deprived
  | .eaw => c.eawArrested

/-- Arts. 2, 3 and 17: the child-specific rights the person has in the case; `stopAt21` is the
    national option of Art. 2(3), last sentence. -/
def rightsOf (c : Case) (stopAt21 : Bool) : List Right :=
  if c.inScope then rightsFor (status c.ageAtStart c.ageNow stopAt21) c.proceedings c.appropriate
  else []

/-- Arts. 2 and 3: a child, established or presumed, has every right of the proceedings. -/
theorem rightsOf_child (c : Case) (s : Bool) (hc : c.ageNow.isChild = true)
    (hs : c.inScope = true) : rightsOf c s = baseRights c.proceedings := by
  unfold rightsOf status
  simp only [hs, hc, ↓reduceIte]
  rfl

/-- Art. 3, last subparagraph, with Arts. 2 and 17: a person presumed to be a child because the
    age is uncertain gets every child-specific right of the proceedings. -/
theorem presumed_child_all_rights (c : Case) (s : Bool) (hu : c.ageNow.uncertain = true)
    (hs : c.inScope = true) (r : Right) (hr : r ∈ baseRights c.proceedings) :
    r ∈ rightsOf c s := by
  rw [rightsOf_child c s (uncertain_isChild _ hu) hs]
  exact hr

/-- Art. 3, last subparagraph: in criminal proceedings within scope, a person presumed a child
    gets each of Arts. 4 to 19, including Arts. 5 and 15 that a person over 18 never gets. -/
theorem presumed_child_every_right (c : Case) (s : Bool) (hu : c.ageNow.uncertain = true)
    (hs : c.inScope = true) (hp : c.proceedings = .criminal) (r : Right) :
    r ∈ rightsOf c s := by
  apply presumed_child_all_rights c s hu hs
  rw [hp]
  exact mem_allRights r

/-- Art. 3, last subparagraph: non-vacuity of `presumed_child_every_right`, a case of uncertain
    age within the scope of criminal proceedings exists. -/
theorem presumed_child_witness :
    ∃ c : Case, c.ageNow.uncertain = true ∧ c.inScope = true ∧ c.proceedings = .criminal :=
  ⟨{ proceedings := .criminal, phase := .ongoing, minorOffence := .notMinor,
     forum := .otherAuthority, deprived := false, eawArrested := false,
     ageAtStart := ⟨16, 19⟩, ageNow := ⟨16, 19⟩, appropriate := [] }, by decide⟩

/-- Art. 3: a presumed child has the same rights as a child of established age (here 17). -/
theorem presumed_same_as_known (c : Case) (s : Bool) (hu : c.ageNow.uncertain = true)
    (hs : c.inScope = true) :
    rightsOf c s = rightsOf { c with ageNow := AgeEstimate.known 17 } s := by
  rw [rightsOf_child c s (uncertain_isChild _ hu) hs,
    rightsOf_child { c with ageNow := AgeEstimate.known 17 } s rfl hs]

/-- Helper for Art. 2(3): a person who is not a child has the status of former child or none. -/
theorem status_ne_child (a n : AgeEstimate) (s : Bool) (hn : n.isChild = false) :
    status a n s ≠ .child := by
  unfold status
  simp only [hn, Bool.false_eq_true, ↓reduceIte]
  split <;> decide

/-- Helper for Art. 2(3): no right referring to the holder of parental responsibility outside
    the status of child. -/
theorem rightsFor_no_parent (st : Status) (p : AccessToLawyer.Proceedings) (ap : List Right)
    (hst : st ≠ .child) (r : Right) (h : r ∈ rightsFor st p ap) : r.refersToParent = false := by
  cases st with
  | child => exact absurd rfl hst
  | formerChild =>
    rw [rightsFor, List.mem_filter] at h
    have h2 := h.2
    cases hr : r.refersToParent <;> simp_all
  | outside => simp [rightsFor] at h

/-- Art. 2(3): a person who has reached 18 never has Art. 5 or Art. 15. -/
theorem adult_no_parent_rights (c : Case) (s : Bool) (hn : c.ageNow.isChild = false) (r : Right)
    (h : r ∈ rightsOf c s) : r.refersToParent = false := by
  unfold rightsOf at h
  by_cases hs : c.inScope = true
  · simp only [hs, ↓reduceIte] at h
    exact rightsFor_no_parent _ _ _ (status_ne_child _ _ _ hn) r h
  · simp only [hs, Bool.false_eq_true, ↓reduceIte] at h
    simp at h

/-- Art. 2(3): the rights of a former child are among those of a child. -/
theorem rightsFor_formerChild_sub (p : AccessToLawyer.Proceedings) (ap : List Right) (r : Right)
    (h : r ∈ rightsFor .formerChild p ap) : r ∈ rightsFor .child p ap := by
  rw [rightsFor, List.mem_filter] at h
  exact h.1

/-- Art. 2(3), last sentence: using the option to stop at 21 never adds a right. -/
theorem stopAt21_restricts (c : Case) (r : Right) (h : r ∈ rightsOf c true) :
    r ∈ rightsOf c false := by
  unfold rightsOf status at *
  cases hs : c.inScope <;> cases h1 : c.ageNow.isChild <;> cases h2 : c.ageAtStart.isChild <;>
    cases h3 : c.ageNow.reached21 <;> simp_all [rightsFor]

/-- Art. 2(1): nothing applies in criminal proceedings before the person is made aware. -/
theorem not_before_awareness (c : Case) (s : Bool) (hp : c.proceedings = .criminal)
    (ha : c.phase = .beforeAwareness) : rightsOf c s = [] := by
  unfold rightsOf Case.inScope
  rw [hp, ha]
  simp [AccessToLawyer.applies]

/-- Art. 2(3) as read in C-603/22 (point 2 of the ruling): the rights do not end automatically
    at 18; a former child for whom assistance by a lawyer is appropriate keeps Art. 6. -/
theorem formerChild_may_keep_lawyer :
    ∃ c : Case, c.ageNow.isChild = false ∧ Right.lawyer ∈ rightsOf c false :=
  ⟨{ proceedings := .criminal, phase := .ongoing, minorOffence := .notMinor,
     forum := .otherAuthority, deprived := false, eawArrested := false,
     ageAtStart := .known 17, ageNow := .known 18, appropriate := [.lawyer] }, by decide⟩

/-! ## Art. 4: right to information -/

/-- Art. 4(1), second subparagraph: when information on a right is due. -/
inductive InfoTime where
  /-- Art. 4(1)(a): promptly when made aware of being a suspect or accused person. -/
  | promptly
  /-- Art. 4(1)(b): at the earliest appropriate stage. -/
  | earliestStage
  /-- Art. 4(1)(c): upon deprivation of liberty. -/
  | uponDeprivation
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c): the time at which information on each right is due (`none` for rights
    not listed). -/
def Right.infoTime : Right → Option InfoTime
  | .parentInformed => some .promptly
  | .lawyer => some .promptly
  | .privacy => some .promptly
  | .accompaniedOtherStages => some .promptly
  | .legalAid => some .promptly
  | .individualAssessment => some .earliestStage
  | .medicalExamination => some .earliestStage
  | .limitationOfDeprivation => some .earliestStage
  | .alternativeMeasures => some .earliestStage
  | .accompaniedCourt => some .earliestStage
  | .appearInPerson => some .earliestStage
  | .remedy => some .earliestStage
  | .specificTreatment => some .uponDeprivation
  | _ => none

/-- Art. 4(1): the rights, among those the person has, on which information is due at `t`. -/
def infoDue (entitled : List Right) (t : InfoTime) : List Right :=
  entitled.filter (fun r => r.infoTime == some t)

/-- Art. 4: what the child was told. -/
structure InfoGiven where
  /-- Art. 4(1), first subparagraph: rights under Directive 2012/13/EU given promptly. -/
  dir2012Rights : List RightToInformation.ProceduralRight
  /-- Art. 4(1), first subparagraph: general aspects of the conduct of the proceedings. -/
  generalAspects : Bool
  /-- Art. 4(1)(a): rights explained promptly. -/
  prompt : List Right
  /-- Art. 4(1)(b): rights explained by the earliest appropriate stage. -/
  earliestStage : List Right
  /-- Art. 4(1)(c): rights explained upon deprivation of liberty. -/
  onDeprivation : List Right
  /-- Art. 4(2): simple and accessible language, written, oral or both. -/
  simpleLanguage : Bool
  /-- Art. 4(2): the information was noted. -/
  noted : Bool
  /-- C-603/22, point 3: given to the child and to the holder of parental responsibility at the
      latest before the first questioning. -/
  beforeFirstQuestioning : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2), read with Art. 5(1) as in C-603/22 (point 3): compliant information of a
    person entitled to `entitled`, deprived of liberty or not. -/
def art4Compliant (entitled : List Right) (deprived : Bool) (g : InfoGiven) : Bool :=
  RightToInformation.art3Rights.all (fun r => g.dir2012Rights.contains r) && g.generalAspects &&
    (infoDue entitled .promptly).all (fun r => g.prompt.contains r) &&
    (infoDue entitled .earliestStage).all (fun r => g.earliestStage.contains r) &&
    (!deprived || (infoDue entitled .uponDeprivation).all (fun r => g.onDeprivation.contains r)) &&
    g.simpleLanguage && g.noted && g.beforeFirstQuestioning

/-- Art. 4(1)(a)(ii): compliant information covers the lawyer promptly when the child has
    Art. 6. -/
theorem art4_lawyer_prompt (entitled : List Right) (d : Bool) (g : InfoGiven)
    (h : art4Compliant entitled d g = true) (hl : Right.lawyer ∈ entitled) :
    Right.lawyer ∈ g.prompt := by
  simp only [art4Compliant, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.1.1.1.1.2 Right.lawyer (by simp [infoDue, List.mem_filter, hl, Right.infoTime])
  simpa using this

/-- Art. 4(3): a Letter of Rights under Directive 2012/13/EU must refer to this Directive. -/
def letterOfRightsOk (letterGiven refersToDirective : Bool) : Bool :=
  !letterGiven || refersToDirective

/-! ## Arts. 5 and 15: holder of parental responsibility and other adults -/

/-- Arts. 5(2)(a) to (c) and 15(2)(a) to (c): grounds for informing or being accompanied by
    another adult. Art. 5(2)(c) says "could" and Art. 15(2)(c) "would" substantially jeopardise;
    the assessment is an input. -/
inductive SubstitutionGround where
  /-- Arts. 5(2)(a), 15(2)(a): contrary to the child's best interests. -/
  | contraryToBestInterests
  /-- Arts. 5(2)(b), 15(2)(b): no holder can be reached after reasonable efforts, or identity
      unknown. -/
  | unreachable
  /-- Arts. 5(2)(c), 15(2)(c): substantial jeopardy to the criminal proceedings. -/
  | jeopardy
  deriving DecidableEq, Repr

/-- Arts. 5 and 15: who receives the information or accompanies the child. -/
inductive Adult where
  /-- Arts. 5(1), 15(1): the holder of parental responsibility. -/
  | holderOfParentalResponsibility
  /-- Arts. 5(2), 15(2): another appropriate adult nominated by the child and accepted. -/
  | nominatedAdult
  /-- Arts. 5(2), 15(2), second subparagraphs: a person designated by the authority. -/
  | designatedPerson
  deriving DecidableEq, Repr

/-- Arts. 5(1) to (3) and 15(1) to (3): the holder unless a ground applies; then the nominated
    adult if accepted, otherwise a designated person. -/
def adultFor (grounds : List SubstitutionGround) (nominated accepted : Bool) : Adult :=
  if grounds.isEmpty then .holderOfParentalResponsibility
  else if nominated && accepted then .nominatedAdult
  else .designatedPerson

/-- Arts. 5(3) and 15(3): when the grounds cease, the holder is again the one. -/
theorem adultFor_no_ground (n a : Bool) : adultFor [] n a = .holderOfParentalResponsibility :=
  rfl

/-- Arts. 5(2) and 15(2): with a ground, the holder is never the one. -/
theorem adultFor_ground (g : SubstitutionGround) (gs : List SubstitutionGround) (n a : Bool) :
    adultFor (g :: gs) n a ≠ .holderOfParentalResponsibility := by
  unfold adultFor
  simp only [List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte]
  split <;> decide

/-- Art. 15(4): accompaniment at stages other than court hearings where the authority finds it in
    the child's best interests and not prejudicial to the proceedings. -/
def accompaniedOtherStage (bestInterests notPrejudicial : Bool) : Bool :=
  bestInterests && notPrejudicial

/-! ## Art. 6: assistance by a lawyer -/

/-- Art. 6(3): assistance is timely if given no later than the earliest of points (a) to (d)
    (the same rule as Art. 3(2) of Directive 2013/48/EU). -/
def assistanceTimely (t : AccessToLawyer.Triggers) (assistedFrom : Option Nat) : Bool :=
  AccessToLawyer.timely t assistedFrom

/-- Art. 6(3): timely assistance precedes each of the points (a) to (d) that has occurred. -/
theorem assistanceTimely_le (t : AccessToLawyer.Triggers) {a x : Nat}
    (h : assistanceTimely t (some a) = true)
    (hx : t.questioning = some x ∨ t.investigativeAct = some x ∨ t.deprivation = some x ∨
      t.courtAppearance = some x) : a ≤ x :=
  AccessToLawyer.timely_le_trigger h hx

/-- Art. 6(4)(c): the lawyer assists at least at identity parades, confrontations and
    reconstructions provided for by national law which the child must or may attend. -/
def lawyerAtAct (a : AccessToLawyer.InvestigativeAct) (providedByNationalLaw childAttends : Bool) :
    Bool :=
  AccessToLawyer.lawyerMayAttend a providedByNationalLaw childAttends

/-- Art. 6(6), first subparagraph: the proportionality derogation from Art. 6(3). -/
structure ProportionalityDerogation where
  /-- Art. 6(6): compatible with the right to a fair trial. -/
  fairTrial : Bool
  /-- Art. 6(6): assistance not proportionate given seriousness, complexity and measures. -/
  notProportionate : Bool
  /-- Art. 6(6): the child's best interests a primary consideration. -/
  bestInterestsPrimary : Bool
  deriving DecidableEq, Repr

/-- Art. 6(6), first subparagraph: the derogation is lawful. -/
def ProportionalityDerogation.lawful (d : ProportionalityDerogation) : Bool :=
  d.fairTrial && d.notProportionate && d.bestInterestsPrimary

/-- Art. 6(8): a temporary derogation from Art. 6(3). -/
structure TemporaryDerogation where
  /-- Art. 6(8): exceptional circumstances. -/
  exceptional : Bool
  /-- Art. 6(8): only at the pre-trial stage. -/
  preTrial : Bool
  /-- Art. 6(8)(a), (b): the compelling reason. -/
  reason : Option AccessToLawyer.CompellingReason
  /-- Art. 6(8)(b): the proceedings concern a serious criminal offence. -/
  seriousOffence : Bool
  /-- Art. 6(8): temporary and to the extent justified. -/
  justifiedAndTemporary : Bool
  /-- Art. 6(8), second subparagraph: the child's best interests taken into account. -/
  bestInterestsConsidered : Bool
  /-- Art. 6(8), third subparagraph: decided case by case. -/
  caseByCase : Bool
  /-- Art. 6(8), third subparagraph: by a judicial authority or a reviewable authority. -/
  decider : AccessToLawyer.Decider
  deriving DecidableEq, Repr

/-- Art. 6(8)(a), (b): the ground is met; point (b) requires a serious criminal offence. -/
def TemporaryDerogation.groundOk (d : TemporaryDerogation) : Bool :=
  match d.reason with
  | some .lifeLibertyIntegrity => true
  | some .jeopardyToProceedings => d.seriousOffence
  | none => false

/-- Art. 6(8): the temporary derogation is lawful. -/
def TemporaryDerogation.lawful (d : TemporaryDerogation) : Bool :=
  d.exceptional && d.preTrial && d.groundOk && d.justifiedAndTemporary &&
    d.bestInterestsConsidered && d.caseByCase && d.decider.ok

/-- Art. 6(8): never at the trial stage. -/
theorem TemporaryDerogation.lawful_preTrial (d : TemporaryDerogation) (h : d.lawful = true) :
    d.preTrial = true := by
  cases hp : d.preTrial
  · simp [TemporaryDerogation.lawful, hp] at h
  · rfl

/-- Art. 6(8)(b): jeopardy to the proceedings justifies a derogation only for a serious
    offence. -/
theorem TemporaryDerogation.jeopardy_serious (d : TemporaryDerogation)
    (hr : d.reason = some .jeopardyToProceedings) (h : d.lawful = true) :
    d.seriousOffence = true := by
  cases hs : d.seriousOffence
  · simp [TemporaryDerogation.lawful, TemporaryDerogation.groundOk, hr, hs] at h
  · rfl

/-- Art. 6(3), (4) and (6): the step at which assistance is considered. -/
inductive LawyerStep where
  /-- Art. 6(3)(a), 6(4)(b): questioning. -/
  | questioning
  /-- Art. 6(3)(b), 6(4)(c): a listed investigative or evidence-gathering act. -/
  | investigativeAct
  /-- Art. 6(6)(a): before the court or judge deciding on detention. -/
  | detentionHearing
  /-- Art. 6(6), third subparagraph: the trial hearings. -/
  | trialHearing
  deriving DecidableEq, Repr

/-- Art. 6(6) and (8): the facts determining whether assistance is required. -/
structure LawyerFacts where
  /-- Art. 6(6)(b): the child is detained. -/
  detained : Bool
  /-- Art. 6(6), third subparagraph: deprivation of liberty is sought as a sentence. -/
  custodialSentenceSought : Bool
  /-- Art. 6(6), first subparagraph: a lawful proportionality derogation applies. -/
  proportionalityDerogation : Bool
  /-- Art. 6(8): a lawful temporary derogation applies. -/
  temporaryDerogation : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3), (6) and (8): assistance by a lawyer is required at the step. -/
def lawyerRequired (s : LawyerStep) (f : LawyerFacts) : Bool :=
  match s with
  | .detentionHearing => true
  | .trialHearing => f.custodialSentenceSought || !f.proportionalityDerogation
  | .questioning => !f.temporaryDerogation && (f.detained || !f.proportionalityDerogation)
  | .investigativeAct => !f.temporaryDerogation && (f.detained || !f.proportionalityDerogation)

/-- Art. 6(7): questioning or the act is postponed where a required lawyer is absent. -/
def mustPostpone (s : LawyerStep) (f : LawyerFacts) (lawyerPresent : Bool) : Bool :=
  lawyerRequired s f && !lawyerPresent

/-- Art. 6(6)(a): a lawyer is always required before the court deciding on detention. -/
theorem detentionHearing_requires_lawyer (f : LawyerFacts) :
    lawyerRequired .detentionHearing f = true := rfl

/-- Art. 6(6)(b): a detained child is assisted at questioning unless a lawful Art. 6(8)
    derogation applies, whatever the proportionality assessment. -/
theorem detained_questioning_requires_lawyer (f : LawyerFacts) (hd : f.detained = true)
    (h8 : f.temporaryDerogation = false) : lawyerRequired .questioning f = true := by
  simp [lawyerRequired, hd, h8]

/-- Art. 6(1) to (3) as read in C-603/22 (point 1 of the ruling): without a lawful derogation, a
    child is assisted at questioning, and questioning without the lawyer is postponed. -/
theorem questioning_requires_lawyer (f : LawyerFacts) (h6 : f.proportionalityDerogation = false)
    (h8 : f.temporaryDerogation = false) :
    lawyerRequired .questioning f = true ∧ mustPostpone .questioning f false = true := by
  simp [mustPostpone, lawyerRequired, h6, h8]

/-- Art. 6(6), third subparagraph: deprivation of liberty may be imposed as a sentence only if
    the child was assisted effectively and in any event at the trial hearings. -/
def custodialSentencePermitted (assistedEffectively assistedAtTrial : Bool) : Bool :=
  assistedEffectively && assistedAtTrial

/-- Art. 6(5): every form of lawyer-child communication is confidential; monitoring breaches
    the Directive. -/
def confidentialityRespected (monitored : Bool) : Bool := !monitored

/-! ## Art. 7: individual assessment -/

/-- Art. 7(5), (6) and (9): the timing facts of the individual assessment. -/
structure AssessmentFacts where
  /-- Art. 7(5): when the assessment was carried out, if at all. -/
  doneAt : Option Nat
  /-- Art. 7(5): time of the indictment. -/
  indictment : Nat
  /-- Art. 7(6): beginning of the trial hearings. -/
  trialStart : Nat
  /-- Art. 7(6): indictment before the assessment is in the child's best interests. -/
  earlyIndictmentInBestInterests : Bool
  /-- Art. 7(9): derogation warranted and compatible with the child's best interests. -/
  derogation : Bool
  deriving DecidableEq, Repr

/-- Art. 7(5), (6) and (9): the assessment is timely. -/
def art7Timely (a : AssessmentFacts) : Bool :=
  a.derogation ||
    match a.doneAt with
    | none => false
    | some t => decide (t ≤ a.indictment) ||
        (a.earlyIndictmentInBestInterests && decide (t ≤ a.trialStart))

/-- Art. 7(5) and (6): without a derogation, the assessment is available when the trial
    hearings begin. -/
theorem art7_available_at_trial (a : AssessmentFacts) (h : art7Timely a = true)
    (hd : a.derogation = false) (hit : a.indictment ≤ a.trialStart) :
    ∃ t, a.doneAt = some t ∧ t ≤ a.trialStart := by
  unfold art7Timely at h
  rw [hd] at h
  cases ht : a.doneAt with
  | none => simp [ht] at h
  | some t =>
    rw [ht] at h
    simp only [Bool.false_or, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    refine ⟨t, rfl, ?_⟩
    rcases h with h | ⟨_, h⟩ <;> omega

/-! ## Art. 8: medical examination -/

/-- Art. 8(3): who may request the medical examination. -/
inductive Requester where
  /-- Art. 8(3)(a): the child. -/
  | child
  /-- Art. 8(3)(b): the holder of parental responsibility. -/
  | holderOfParentalResponsibility
  /-- Art. 8(3)(b): another appropriate adult of Arts. 5 and 15. -/
  | appropriateAdult
  /-- Art. 8(3)(c): the child's lawyer. -/
  | lawyer
  deriving DecidableEq, Repr

/-- Arts. 8(3) and 2(3): point (b) is excepted for a person who has reached 18. -/
def Requester.allowed (formerChild : Bool) : Requester → Bool
  | .holderOfParentalResponsibility => !formerChild
  | .appropriateAdult => !formerChild
  | _ => true

/-- Art. 8(1) and (3): an examination is due for a child deprived of liberty, on the
    authorities' initiative or on a valid request. -/
def examinationDue (deprived authorityInitiative formerChild : Bool) (requests : List Requester) :
    Bool :=
  deprived && (authorityInitiative || requests.any (fun r => r.allowed formerChild))

/-- Art. 8(1): no examination under the Directive for a child not deprived of liberty. -/
theorem examinationDue_deprived (i f : Bool) (rs : List Requester) :
    examinationDue false i f rs = false := rfl

/-! ## Art. 9: audiovisual recording -/

/-- Art. 9(1) and (2): how questioning was recorded. -/
inductive RecordingMode where
  /-- Art. 9(1): audiovisual recording. -/
  | audiovisual
  /-- Art. 9(2): another appropriate manner, such as duly verified written minutes. -/
  | otherAppropriate
  /-- No record. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 9(1) to (3): the recording is compliant. Audiovisual recording is required where
    proportionate, except for identification questions. -/
def recordingOk (proportionate identificationOnly : Bool) : RecordingMode → Bool
  | .audiovisual => true
  | .otherAppropriate => !proportionate || identificationOnly
  | .none => false

/-- Art. 9(2): questioning is never left unrecorded. -/
theorem recording_never_none (p i : Bool) : recordingOk p i .none = false := rfl

/-! ## Arts. 10 and 11: deprivation of liberty -/

/-- Art. 10(2): periodic review at reasonable intervals: from `prev`, each review comes at most
    `interval` after the previous one, and the end of detention `stop` at most `interval` after
    the last. -/
def reviewsTimely (interval : Nat) : Nat → List Nat → Nat → Bool
  | prev, [], stop => decide (stop ≤ prev + interval)
  | prev, r :: rs, stop =>
    decide (prev ≤ r) && decide (r ≤ prev + interval) && reviewsTimely interval r rs stop

/-- Art. 10(2): a schedule timely for a shorter interval is timely for a longer one. -/
theorem reviewsTimely_mono {i j : Nat} (hij : i ≤ j) :
    ∀ (prev : Nat) (rs : List Nat) (stop : Nat),
      reviewsTimely i prev rs stop = true → reviewsTimely j prev rs stop = true
  | prev, [], stop, h => by
    simp only [reviewsTimely, decide_eq_true_eq] at h ⊢
    omega
  | prev, r :: rs, stop, h => by
    simp only [reviewsTimely, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨⟨h.1.1, by omega⟩, reviewsTimely_mono hij r rs stop h.2⟩

/-- Art. 10(2): who may trigger a periodic review besides the court acting ex officio. -/
inductive ReviewInitiator where
  /-- Art. 10(2): the court ex officio. -/
  | courtExOfficio
  /-- Art. 10(2): the child. -/
  | child
  /-- Art. 10(2): the child's lawyer. -/
  | lawyer
  /-- Art. 10(2): a judicial authority which is not a court. -/
  | nonCourtJudicialAuthority
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: the facts of a detention of a child. -/
structure Detention where
  /-- Art. 10(2): start of detention (the reasoned decision). -/
  start : Nat
  /-- Art. 10(1): end of detention. -/
  stop : Nat
  /-- Art. 10(2): times of the periodic reviews by a court. -/
  reviews : List Nat
  /-- Art. 10(2): imposed as a measure of last resort. -/
  lastResort : Bool
  /-- Art. 11: an alternative measure was possible. -/
  alternativePossible : Bool
  /-- Art. 10(2): reasoned decision subject to judicial review by a court. -/
  reasonedAndReviewable : Bool
  /-- Art. 10(1): the shortest appropriate period. -/
  shortestAppropriate : Bool
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: the detention complies, for the reasonable review interval `interval`. -/
def Detention.lawful (interval : Nat) (d : Detention) : Bool :=
  d.lastResort && !d.alternativePossible && d.reasonedAndReviewable && d.shortestAppropriate &&
    reviewsTimely interval d.start d.reviews d.stop

/-- Art. 11: detention is unlawful where an alternative measure was possible. -/
theorem Detention.no_alternative (i : Nat) (d : Detention) (h : d.lawful i = true) :
    d.alternativePossible = false := by
  cases ha : d.alternativePossible
  · rfl
  · simp [Detention.lawful, ha] at h

/-- Art. 10(2): a lawful detention remains lawful when the reasonable interval is longer. -/
theorem Detention.lawful_mono {i j : Nat} (hij : i ≤ j) (d : Detention) (h : d.lawful i = true) :
    d.lawful j = true := by
  simp only [Detention.lawful, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, reviewsTimely_mono hij _ _ _ h.2⟩

/-! ## Art. 12: specific treatment in deprivation of liberty -/

/-- Art. 12(1) and (2): the form of deprivation of liberty. -/
inductive Custody where
  /-- Art. 12(1): detention. -/
  | detention
  /-- Art. 12(2): police custody. -/
  | policeCustody
  deriving DecidableEq, Repr

/-- Art. 12(1), (2) and (4): with whom the child is held. -/
inductive Cellmates where
  /-- Other children only. -/
  | children
  /-- Art. 12(4): young adults (a national notion). -/
  | youngAdults
  /-- Art. 12(1), (2): adults. -/
  | adults
  deriving DecidableEq, Repr

/-- Art. 12(1), (2) and (4): the facts relevant to holding a child with adults. -/
structure PlacementFacts where
  /-- Arts. 12(1), 12(2)(a): considered in the child's best interests not to separate. -/
  togetherInBestInterests : Bool
  /-- Art. 12(2)(b): exceptional circumstances make separation impossible in practice. -/
  exceptionalImpossible : Bool
  /-- Art. 12(2)(b): held together in a manner compatible with the child's best interests. -/
  compatibleWithBestInterests : Bool
  /-- Art. 12(4): detention with young adults is contrary to the child's best interests. -/
  contraryToBestInterests : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1), (2) and (4): the placement is allowed. -/
def placementAllowed : Custody → Cellmates → PlacementFacts → Bool
  | _, .children, _ => true
  | .detention, .youngAdults, f => !f.contraryToBestInterests
  | .detention, .adults, f => f.togetherInBestInterests
  | .policeCustody, _, f =>
    f.togetherInBestInterests || (f.exceptionalImpossible && f.compatibleWithBestInterests)

/-- Art. 12(1) and (2): a placement with adults allowed in detention is allowed in police
    custody. -/
theorem detention_adults_stricter (f : PlacementFacts)
    (h : placementAllowed .detention .adults f = true) :
    placementAllowed .policeCustody .adults f = true := by
  simp only [placementAllowed] at h ⊢
  simp [h]

/-- Art. 12(1): in detention a child is never held with adults unless that is in the child's
    best interests, even where separation is impossible in practice. -/
theorem detention_adults_requires_best_interests (f : PlacementFacts)
    (h : f.togetherInBestInterests = false) : placementAllowed .detention .adults f = false := by
  simp [placementAllowed, h]

/-- Art. 12(3): continued separation of a detained person who reaches 18 may be provided for
    where warranted and compatible with the best interests of the detained children. -/
def continueSeparation (warranted compatibleWithOtherChildren : Bool) : Bool :=
  warranted && compatibleWithOtherChildren

/-- Art. 12(5)(a) to (e): measures for detained children. -/
inductive Measure where
  /-- Art. 12(5)(a): health and physical and mental development. -/
  | health
  /-- Art. 12(5)(b): education and training. -/
  | education
  /-- Art. 12(5)(c): family life. -/
  | familyLife
  /-- Art. 12(5)(d): development and reintegration programmes. -/
  | reintegration
  /-- Art. 12(5)(e): freedom of religion or belief. -/
  | religion
  deriving DecidableEq, Repr

/-- Art. 12(5): all five measures in detention; in other deprivation of liberty, points (a) and
    (e) always and (b) to (d) only where appropriate and proportionate. -/
def measuresDue (detained appropriateForOther : Bool) : List Measure :=
  if detained || appropriateForOther then
    [.health, .education, .familyLife, .reintegration, .religion]
  else [.health, .religion]

/-- Art. 12(5), second subparagraph: health and religion are due in every deprivation of
    liberty. -/
theorem measuresDue_health_religion (d a : Bool) :
    Measure.health ∈ measuresDue d a ∧ Measure.religion ∈ measuresDue d a := by
  unfold measuresDue
  split <;> simp

/-! ## Art. 14: privacy -/

/-- Art. 14(2): the two options for court hearings involving children. -/
inductive HearingPrivacy where
  /-- Art. 14(2): hearings usually held in the absence of the public. -/
  | usuallyInCamera
  /-- Art. 14(2): courts or judges may decide to exclude the public. -/
  | courtMayExclude
  deriving DecidableEq, Repr

/-- Art. 14(2) and (3): national law takes one of the options and Art. 9 records are not publicly
    disseminated. -/
def art14Compliant (option : Option HearingPrivacy) (recordsDisseminated : Bool) : Bool :=
  option.isSome && !recordsDisseminated

/-! ## Arts. 16, 18, 19 and 22 -/

/-- Art. 16(2): a child absent from the trial has the right to a new trial or another remedy
    under Directive 2016/343. -/
def newTrialDue (t : PresumptionOfInnocence.Trial) : Bool := t.entitledToNewTrial

/-- Art. 18: legal aid guarantees the effective exercise of Art. 6 (C-603/22, point 1: a
    court-appointed lawyer if necessary). -/
def legalAidOk (lawyerRequiredNow assistanceSecured : Bool) : Bool :=
  !lawyerRequiredNow || assistanceSecured

/-- Art. 19: the national procedural framework for a breach of the Directive. -/
structure RemedyRegime where
  /-- National law lets the court declare evidence obtained in breach inadmissible. -/
  exclusionaryRule : Bool
  /-- C-603/22, point 4: the court can verify that the right was respected. -/
  canVerifyRespect : Bool
  /-- C-603/22, point 4: the court can draw all the inferences from a breach. -/
  canDrawInferences : Bool
  deriving DecidableEq, Repr

/-- Art. 19 as read in C-603/22 (point 4 of the ruling): an effective remedy requires that the
    court can verify respect of the right and draw all the inferences; an exclusionary rule is
    not required. -/
def art19Compliant (r : RemedyRegime) : Bool := r.canVerifyRespect && r.canDrawInferences

/-- Art. 19 (C-603/22, point 4): compliance does not depend on an exclusionary rule. -/
theorem art19_no_exclusionary_rule_needed (r : RemedyRegime) :
    art19Compliant { r with exclusionaryRule := false } = art19Compliant r := rfl

/-- Art. 22: the Member State bears the cost of Arts. 7, 8 and 9 irrespective of the outcome,
    except Art. 8 costs covered by medical insurance; `false` means Art. 22 says nothing. -/
def stateBearsCost (r : Right) (coveredByInsurance : Bool) : Bool :=
  match r with
  | .individualAssessment => true
  | .audiovisualRecording => true
  | .medicalExamination => !coveredByInsurance
  | _ => false

end EuLaw.CriminalProcedure.ChildSuspects
