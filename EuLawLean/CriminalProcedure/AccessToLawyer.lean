import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.RightToInformation
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive 2013/48/EU: access to a lawyer, third-party information and consular communication

Source: Directive 2013/48/EU of the European Parliament and of the Council of 22 October 2013 on
the right of access to a lawyer in criminal proceedings and in European arrest warrant
proceedings, and on the right to have a third party informed upon deprivation of liberty and to
communicate with third persons and with consular authorities while deprived of liberty,
OJ L 294, 6.11.2013, p. 1, ELI <http://data.europa.eu/eli/dir/2013/48/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013L0048>).

## Legal status on 11 December 2026

In force. CELLAR records no amending act and no corrigendum: the text used is the original
(CELLAR version `32013L0048`, 18 articles). The United Kingdom and Ireland (Protocol No 21,
recital 58) and Denmark (Protocol No 22, recital 59) did not take part in its adoption and are not
bound by it; the United Kingdom has left the Union, so only Ireland and Denmark remain relevant.
The State type of `PresumptionOfInnocence` is reused, and the phase type of
`RightToInformation` is reused for the scope.

## Checked figures and rules

* Art. 2: from awareness of the suspicion until final determination (2(1)); EAW proceedings from
  arrest (2(2)); persons who become suspects during questioning (2(3)); minor offences: only before
  a criminal court where a non-criminal authority sanctions or deprivation of liberty cannot be
  imposed, but full application whenever the person is deprived of liberty (2(4)).
* Art. 3(2): access without undue delay and in any event from the earliest of (a) questioning,
  (b) an investigative act of 3(3)(c), (c) deprivation of liberty, (d) appearance in court.
* Art. 3(3): meeting in private, presence and participation at questioning, attendance at identity
  parades, confrontations and reconstructions where national law provides them and the person
  is required or permitted to attend.
* Art. 3(4): arrangements for persons deprived of liberty, unless waived under Art. 9.
* Art. 3(5): pre-trial, exceptional, geographical remoteness: derogation from 3(2)(c) only.
* Art. 3(6): pre-trial, exceptional, compelling reason (a) or (b): derogation from 3(3) only.
* Art. 4: confidentiality of meetings, correspondence, telephone and other communication.
* Art. 5: a nominated person informed (5(1)); for a child (below 18) the holder of parental
  responsibility, or another appropriate adult if contrary to the best interests (5(2));
  derogation (5(3)); child welfare authority informed if 5(2) is derogated from (5(4)).
* Art. 6: communication with a third person, limitation or deferral for imperative or
  proportionate operational requirements.
* Art. 7: consular information and communication for non-nationals; choice among several
  nationalities.
* Art. 8: proportionate, strictly limited in time, not based exclusively on the type or
  seriousness of the offence, no prejudice to overall fairness (8(1)); for 3(5) and 3(6): duly
  reasoned case-by-case decision of a judicial authority or a reviewable other authority, recorded
  (8(2)); for 5(3): case by case, same authority rule (8(3)).
* Art. 9: waiver of Art. 3 and 10 rights: clear and sufficient information, voluntary and
  unequivocal (9(1)); recorded (9(2)); revocable at any point, effective from revocation (9(3)).
* Art. 10: EAW proceedings in the executing State (10(1), (2)); Arts. 4 to 7 and 9 apply mutatis
  mutandis, Art. 8 only for 5(3) derogations (10(3)); information on a lawyer in the issuing
  State (10(4), (5)).
* Art. 12: effective remedy (12(1)); fairness in assessing evidence obtained in breach or under a
  3(6) derogation (12(2)).
* Art. 13: particular needs of vulnerable persons.
* Arts. 15 to 17: transposition 27 November 2016, Commission report 28 November 2019, entry into
  force on the twentieth day after publication (26 November 2013).

## Assumptions

* Time points are abstract naturals (for example hours), later means larger. Each Art. 3(2)
  trigger is given as the latest point at which access is due under that point: questioning time
  for (a), the act for (b), deprivation of liberty plus the "undue delay" allowed for (c), the
  "due time" before the hearing for (d). Only triggers that occur are given.
* "Proportionate", "strictly limited in time", "exceptional circumstances", "best interests of the
  child" and similar open concepts are Booleans assessed by the national authority or court.
* Art. 5(3) derogation is modelled as one flag covering both 5(1) and 5(2).
* Art. 9(2) recording is a duty of the State, not a condition of validity of the waiver: a waiver
  is valid under 9(1) alone; `Waiver.compliant` adds 9(2) and 9(3).
* A person holding the nationality of the State of the proceedings is not a "non-national"
  under Art. 7(1), even with other nationalities.
* Art. 3(5) and 3(6) derogations are not available in EAW proceedings: Art. 10(3) extends Art. 8
  only to Art. 5(3) derogations.

Not modelled: Art. 1 (subject matter), Art. 11 (legal aid, left to national law), Art. 14
(non-regression), the national procedures, and the case law of the Court of Justice (no judgment
was read for this module, so none is cited).
-/

namespace EuLaw.CriminalProcedure.AccessToLawyer

open EuLaw.Time
open EuLaw.CriminalProcedure

/-! ## Art. 2: scope -/

/-- Art. 2(4): the minor-offence situations in which the Directive applies only before a criminal
    court. -/
inductive MinorOffence where
  /-- Art. 2(1): not a minor offence covered by Art. 2(4). -/
  | notMinor
  /-- Art. 2(4)(a): a sanction imposed by an authority other than a criminal court, appealable
      to such a court. -/
  | nonCriminalAuthority
  /-- Art. 2(4)(b): deprivation of liberty cannot be imposed as a sanction. -/
  | noCustodialSanction
  deriving DecidableEq, Repr

/-- Art. 2(4): the forum before which the step takes place. -/
inductive Forum where
  /-- Art. 2(4): police, investigating or sanctioning authority. -/
  | otherAuthority
  /-- Art. 2(4): a court having jurisdiction in criminal matters. -/
  | criminalCourt
  deriving DecidableEq, Repr

/-- Art. 2(1), (3) and (4): the Directive applies in the ongoing phase (from awareness, including
    persons who become suspects during questioning, until final determination); for minor
    offences only before a criminal court, but fully whenever the person is deprived of
    liberty. -/
def applies (p : RightToInformation.Phase) (m : MinorOffence) (f : Forum) (deprived : Bool) :
    Bool :=
  p == .ongoing && (m == .notMinor || f == .criminalCourt || deprived)

/-- Art. 2(2): in EAW proceedings the Directive applies from the arrest in the executing State. -/
def appliesEAW (arrested : Bool) : Bool := arrested

/-- Art. 2(4), last subparagraph: deprivation of liberty brings back full application. -/
theorem applies_of_deprived (m : MinorOffence) (f : Forum) :
    applies .ongoing m f true = true := by
  cases m <;> cases f <;> decide

/-- Art. 2(1): nothing applies before the person is made aware of the suspicion. -/
theorem not_applies_before_awareness (m : MinorOffence) (f : Forum) (d : Bool) :
    applies .beforeAwareness m f d = false := by
  simp [applies]

/-! ## Art. 3(2): the start of the right of access -/

/-- Helper for Art. 3(2): the earlier of two optional time points (absent points are ignored). -/
def minOpt : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- The Art. 3(2)(a) to (d) time points that have occurred in the case. -/
structure Triggers where
  /-- Art. 3(2)(a): before questioning by the police or a law enforcement or judicial
      authority. -/
  questioning : Option Nat
  /-- Art. 3(2)(b): an investigative or evidence-gathering act of Art. 3(3)(c). -/
  investigativeAct : Option Nat
  /-- Art. 3(2)(c): deprivation of liberty, plus the undue delay allowed. -/
  deprivation : Option Nat
  /-- Art. 3(2)(d): in due time before appearing before a criminal court. -/
  courtAppearance : Option Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): access is due "in any event" from the earliest of the time points (a) to (d);
    `none` if none of them has occurred. -/
def accessStart (t : Triggers) : Option Nat :=
  minOpt (minOpt t.questioning t.investigativeAct) (minOpt t.deprivation t.courtAppearance)

/-- Art. 3(2): access given at time `access` (`none` if never) is timely if it comes no later
    than the start. -/
def timely (t : Triggers) (access : Option Nat) : Bool :=
  match accessStart t, access with
  | none, _ => true
  | some s, some a => decide (a ≤ s)
  | some _, none => false

/-- Helper for Art. 3(2): the minimum is below both arguments. -/
theorem minOpt_le {a b : Option Nat} {s x : Nat} (h : minOpt a b = some s)
    (hx : a = some x ∨ b = some x) : s ≤ x := by
  cases a <;> cases b <;> simp [minOpt] at h hx <;> omega

/-- Helper for Art. 3(2): the minimum exists as soon as one argument does. -/
theorem minOpt_some {a b : Option Nat} {x : Nat} (hx : a = some x ∨ b = some x) :
    ∃ m, minOpt a b = some m ∧ m ≤ x := by
  cases a <;> cases b <;> simp [minOpt] at hx ⊢ <;> omega

/-- Helper for Art. 3(2): the minimum is one of the arguments. -/
theorem minOpt_mem {a b : Option Nat} {s : Nat} (h : minOpt a b = some s) :
    a = some s ∨ b = some s := by
  cases a <;> cases b <;> simp [minOpt] at h ⊢ <;> omega

/-- Art. 3(2): the start is no later than any trigger that has occurred. -/
theorem accessStart_le {t : Triggers} {s x : Nat} (h : accessStart t = some s)
    (hx : t.questioning = some x ∨ t.investigativeAct = some x ∨ t.deprivation = some x ∨
      t.courtAppearance = some x) : s ≤ x := by
  unfold accessStart at h
  rcases hx with hx | hx | hx | hx
  · obtain ⟨m, hm, hmx⟩ := minOpt_some (b := t.investigativeAct) (Or.inl hx)
    have := minOpt_le h (Or.inl hm); omega
  · obtain ⟨m, hm, hmx⟩ := minOpt_some (a := t.questioning) (Or.inr hx)
    have := minOpt_le h (Or.inl hm); omega
  · obtain ⟨m, hm, hmx⟩ := minOpt_some (b := t.courtAppearance) (Or.inl hx)
    have := minOpt_le h (Or.inr hm); omega
  · obtain ⟨m, hm, hmx⟩ := minOpt_some (a := t.deprivation) (Or.inr hx)
    have := minOpt_le h (Or.inr hm); omega

/-- Art. 3(2): the start is itself one of the triggers, so the earliest trigger defines it. -/
theorem accessStart_mem {t : Triggers} {s : Nat} (h : accessStart t = some s) :
    t.questioning = some s ∨ t.investigativeAct = some s ∨ t.deprivation = some s ∨
      t.courtAppearance = some s := by
  unfold accessStart at h
  rcases minOpt_mem h with h1 | h1
  · rcases minOpt_mem h1 with h2 | h2
    · exact Or.inl h2
    · exact Or.inr (Or.inl h2)
  · rcases minOpt_mem h1 with h2 | h2
    · exact Or.inr (Or.inr (Or.inl h2))
    · exact Or.inr (Or.inr (Or.inr h2))

/-- Art. 3(2): timely access means access no later than every trigger that has occurred. -/
theorem timely_le_trigger {t : Triggers} {a x : Nat} (h : timely t (some a) = true)
    (hx : t.questioning = some x ∨ t.investigativeAct = some x ∨ t.deprivation = some x ∨
      t.courtAppearance = some x) : a ≤ x := by
  unfold timely at h
  cases hs : accessStart t with
  | none =>
    obtain ⟨m, hm, _⟩ : ∃ m, accessStart t = some m ∧ m ≤ x := by
      rcases hx with hx | hx | hx | hx
      · obtain ⟨m1, h1, h1x⟩ := minOpt_some (b := t.investigativeAct) (Or.inl hx)
        obtain ⟨m, hm, hmx⟩ := minOpt_some (b := minOpt t.deprivation t.courtAppearance)
          (Or.inl h1)
        exact ⟨m, hm, by omega⟩
      · obtain ⟨m1, h1, h1x⟩ := minOpt_some (a := t.questioning) (Or.inr hx)
        obtain ⟨m, hm, hmx⟩ := minOpt_some (b := minOpt t.deprivation t.courtAppearance)
          (Or.inl h1)
        exact ⟨m, hm, by omega⟩
      · obtain ⟨m1, h1, h1x⟩ := minOpt_some (b := t.courtAppearance) (Or.inl hx)
        obtain ⟨m, hm, hmx⟩ := minOpt_some (a := minOpt t.questioning t.investigativeAct)
          (Or.inr h1)
        exact ⟨m, hm, by omega⟩
      · obtain ⟨m1, h1, h1x⟩ := minOpt_some (a := t.deprivation) (Or.inr hx)
        obtain ⟨m, hm, hmx⟩ := minOpt_some (a := minOpt t.questioning t.investigativeAct)
          (Or.inr h1)
        exact ⟨m, hm, by omega⟩
    rw [hs] at hm; cases hm
  | some s =>
    rw [hs] at h
    have hsx := accessStart_le hs hx
    simp at h
    omega

/-- Art. 3(5): a lawful geographical-remoteness derogation suspends point (c) only. -/
def Triggers.withoutDeprivation (t : Triggers) : Triggers := { t with deprivation := none }

/-! ## Art. 3(3) and (4): content of the right -/

/-- Art. 3(3)(c): investigative or evidence-gathering acts. -/
inductive InvestigativeAct where
  /-- Art. 3(3)(c)(i): identity parades. -/
  | identityParade
  /-- Art. 3(3)(c)(ii): confrontations. -/
  | confrontation
  /-- Art. 3(3)(c)(iii): reconstructions of the scene of a crime. -/
  | reconstruction
  /-- Any other act (not in the minimum list). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3)(c): as a minimum, the lawyer may attend a listed act if national law provides for
    it and the person is required or permitted to attend. -/
def lawyerMayAttend (a : InvestigativeAct) (providedByNationalLaw personAttends : Bool) : Bool :=
  a != .other && providedByNationalLaw && personAttends

/-- Art. 3(3)(a) and (b): the content of the right during questioning. -/
structure QuestioningSafeguards where
  /-- Art. 3(3)(a): meeting in private and communicating with the lawyer, also before
      questioning. -/
  privateMeeting : Bool
  /-- Art. 3(3)(b): the lawyer is present and participates effectively. -/
  lawyerParticipates : Bool
  /-- Art. 3(3)(b): participation noted using the national recording procedure. -/
  participationRecorded : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3)(a) and (b), with Art. 3(6): compliant unless a lawful Art. 3(6) derogation
    (`derogated`) applies. -/
def art33Compliant (q : QuestioningSafeguards) (derogated : Bool) : Bool :=
  derogated || (q.privateMeeting && q.lawyerParticipates &&
    (!q.lawyerParticipates || q.participationRecorded))

/-- Art. 3(4), second subparagraph: arrangements to exercise the right are needed for persons
    deprived of liberty, unless they waived it under Art. 9. -/
def arrangementsRequired (deprived waived : Bool) : Bool := deprived && !waived

/-! ## Art. 4: confidentiality -/

/-- Art. 4: forms of communication protected by confidentiality. -/
inductive Communication where
  /-- Art. 4: meetings. -/
  | meeting
  /-- Art. 4: correspondence. -/
  | correspondence
  /-- Art. 4: telephone conversations. -/
  | telephone
  /-- Art. 4: other forms permitted under national law. -/
  | otherPermitted
  deriving DecidableEq, Repr

/-- Art. 4: every listed form of lawyer-client communication is confidential; the Directive
    provides no derogation. -/
def confidential (_c : Communication) : Bool := true

/-- Art. 4: monitoring of any lawyer-client communication breaches the Directive. -/
def art4Compliant (_c : Communication) (monitored : Bool) : Bool := !monitored

/-! ## Arts. 8, 3(5), 3(6) and 5(3): temporary derogations -/

/-- Arts. 3(5), 3(6) and 5(3): the three temporary derogations of the Directive. -/
inductive DerogationKind where
  /-- Art. 3(5): geographical remoteness, from Art. 3(2)(c). -/
  | remoteness
  /-- Art. 3(6): compelling reasons, from the Art. 3(3) rights. -/
  | investigative
  /-- Art. 5(3): from informing a third person (Art. 5(1) and (2)). -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 3(6)(a), (b) and Art. 5(3)(a), (b): the compelling reasons. -/
inductive CompellingReason where
  /-- Art. 3(6)(a), 5(3)(a): urgent need to avert serious adverse consequences for life,
      liberty or physical integrity. -/
  | lifeLibertyIntegrity
  /-- Art. 3(6)(b), 5(3)(b): need to prevent substantial jeopardy to criminal proceedings. -/
  | jeopardyToProceedings
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): who decides on a derogation. -/
inductive Decider where
  /-- Art. 8(2), (3): a judicial authority. -/
  | judicial
  /-- Art. 8(2), (3): another authority whose decision can be submitted to judicial review. -/
  | otherReviewable
  /-- Another authority without judicial review: not allowed. -/
  | otherNotReviewable
  deriving DecidableEq, Repr

/-- A temporary derogation as decided, with the facts relevant under Arts. 3, 5 and 8. -/
structure Derogation where
  /-- Which derogation. -/
  kind : DerogationKind
  /-- Art. 3(5), (6): applied only at the pre-trial stage. -/
  preTrial : Bool
  /-- Art. 3(5), (6): exceptional circumstances. -/
  exceptional : Bool
  /-- Art. 3(5): geographical remoteness makes timely access impossible. -/
  geographicallyRemote : Bool
  /-- Art. 3(6), 5(3): the compelling reason invoked, if any. -/
  reason : Option CompellingReason
  /-- Art. 8(1)(a): proportionate and not beyond what is necessary. -/
  proportionate : Bool
  /-- Art. 8(1)(b): strictly limited in time. -/
  strictlyTimeLimited : Bool
  /-- Art. 8(1)(c): based exclusively on the type or seriousness of the offence. -/
  basedExclusivelyOnOffence : Bool
  /-- Art. 8(1)(d): prejudices the overall fairness of the proceedings. -/
  prejudicesFairness : Bool
  /-- Art. 8(2), (3): decided case by case. -/
  caseByCase : Bool
  /-- Art. 8(2), (3): who decided. -/
  decider : Decider
  /-- Art. 8(2): duly reasoned decision. -/
  reasoned : Bool
  /-- Art. 8(2): decision recorded under national law. -/
  recorded : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(5), 3(6) and 5(3): the specific ground of the derogation is met. -/
def Derogation.groundOk (d : Derogation) : Bool :=
  match d.kind with
  | .remoteness => d.preTrial && d.exceptional && d.geographicallyRemote
  | .investigative => d.preTrial && d.exceptional && d.reason.isSome
  | .thirdParty => d.reason.isSome

/-- Art. 8(1)(a) to (d): the general conditions for every temporary derogation. -/
def Derogation.art81 (d : Derogation) : Bool :=
  d.proportionate && d.strictlyTimeLimited && !d.basedExclusivelyOnOffence &&
    !d.prejudicesFairness

/-- Art. 8(2), (3): a judicial authority or a reviewable other authority. -/
def Decider.ok : Decider → Bool
  | .judicial => true
  | .otherReviewable => true
  | .otherNotReviewable => false

/-- Art. 8(2) (for Art. 3(5), (6)) and Art. 8(3) (for Art. 5(3)): the decision procedure. -/
def Derogation.procedureOk (d : Derogation) : Bool :=
  match d.kind with
  | .thirdParty => d.caseByCase && d.decider.ok
  | _ => d.caseByCase && d.decider.ok && d.reasoned && d.recorded

/-- Arts. 3(5), 3(6), 5(3) and 8: the derogation is lawful. -/
def Derogation.lawful (d : Derogation) : Bool := d.groundOk && d.art81 && d.procedureOk

/-- Art. 8: a derogation is lawful exactly when its ground, the Art. 8(1) conditions and the
    Art. 8(2) or (3) procedure hold. -/
theorem lawful_iff (d : Derogation) :
    d.lawful = true ↔ d.groundOk = true ∧ d.art81 = true ∧ d.procedureOk = true := by
  simp [Derogation.lawful, Bool.and_eq_true, and_assoc]

/-- Art. 8: a lawful derogation satisfies each Art. 8(1) condition and was decided by a judicial
    or reviewable authority, case by case. -/
theorem lawful_requires_art8 (d : Derogation) (h : d.lawful = true) :
    d.proportionate = true ∧ d.strictlyTimeLimited = true ∧
      d.basedExclusivelyOnOffence = false ∧ d.prejudicesFairness = false ∧
      d.caseByCase = true ∧ d.decider ≠ .otherNotReviewable := by
  rcases d with ⟨k, pt, ex, gr, r, p, st, be, pf, cb, dc, rs, rc⟩
  cases k <;> cases dc <;>
    simp_all [Derogation.lawful, Derogation.art81, Derogation.procedureOk, Decider.ok]

/-- Art. 8(2): a lawful Art. 3(5) or 3(6) derogation rests on a duly reasoned decision that was
    recorded. -/
theorem lawful_art3_reasoned_recorded (d : Derogation) (hk : d.kind ≠ .thirdParty)
    (h : d.lawful = true) : d.reasoned = true ∧ d.recorded = true := by
  rcases d with ⟨k, pt, ex, gr, r, p, st, be, pf, cb, dc, rs, rc⟩
  cases k <;> simp_all [Derogation.lawful, Derogation.procedureOk]

/-- Arts. 3(5), 3(6) and 8(2): a derogation from the right of access itself is never lawful at
    the trial stage. -/
theorem art3_derogation_pretrial_only (d : Derogation) (hk : d.kind ≠ .thirdParty)
    (h : d.lawful = true) : d.preTrial = true := by
  rcases d with ⟨k, pt, ex, gr, r, p, st, be, pf, cb, dc, rs, rc⟩
  cases k <;> simp_all [Derogation.lawful, Derogation.groundOk]

/-- Art. 2(1) and (2): proceedings in which a derogation is considered. -/
inductive Proceedings where
  /-- Art. 2(1): criminal proceedings. -/
  | criminal
  /-- Art. 2(2), Art. 10: EAW proceedings in the executing State. -/
  | eaw
  deriving DecidableEq, Repr

/-- Art. 10(3): in EAW proceedings only the Art. 5(3) derogation is available (Art. 8 is
    extended to it alone); all three are available in criminal proceedings. -/
def derogationAvailable : Proceedings → DerogationKind → Bool
  | .criminal, _ => true
  | .eaw, k => k == .thirdParty

/-! ## Art. 5: third person informed -/

/-- Art. 5: who is informed of the deprivation of liberty. -/
inductive Recipient where
  /-- Art. 5(1): a person nominated by the suspect, such as a relative or an employer. -/
  | nominatedPerson
  /-- Art. 5(2): the holder of parental responsibility of a child. -/
  | parentalResponsibilityHolder
  /-- Art. 5(2): another appropriate adult. -/
  | otherAppropriateAdult
  /-- Art. 5(4): the authority responsible for the protection or welfare of children. -/
  | childWelfareAuthority
  deriving DecidableEq, Repr

/-- Art. 5(2): a person below 18 is a child. -/
def isChild (age : Nat) : Bool := decide (age < 18)

/-- Art. 5(1) to (4): those to be informed, given the age, deprivation of liberty, the wish of
    the person, whether informing the parent is contrary to the child's best interests and
    whether a lawful Art. 5(3) derogation applies. -/
def art5Recipients (age : Nat) (deprived wishes contraryToBestInterests derogated : Bool) :
    List Recipient :=
  if !deprived then [] else
    (if wishes && !derogated then [.nominatedPerson] else []) ++
    (if isChild age then
      (if derogated then [.childWelfareAuthority]
       else if contraryToBestInterests then [.otherAppropriateAdult]
       else [.parentalResponsibilityHolder])
     else [])

/-- Art. 5(2) and (4): someone is always informed when a child is deprived of liberty, even
    under a derogation and even if the child does not wish it. -/
theorem child_someone_informed (age : Nat) (hc : age < 18) (w c d : Bool) :
    art5Recipients age true w c d ≠ [] := by
  have : isChild age = true := by simp [isChild, hc]
  unfold art5Recipients
  rw [this]
  cases w <;> cases c <;> cases d <;> simp

/-! ## Art. 6: communication with third persons -/

/-- Art. 6(1), (2): a person deprived of liberty communicates without undue delay with a
    nominated third person, unless the exercise is limited or deferred for imperative or
    proportionate operational requirements (`justifiedLimitation`). -/
def art6Compliant (deprived communicatedWithoutUndueDelay justifiedLimitation : Bool) : Bool :=
  !deprived || communicatedWithoutUndueDelay || justifiedLimitation

/-! ## Art. 7: consular authorities -/

/-- Art. 7(1): the consular authorities to inform, given the State of the proceedings, the
    nationalities of the person, the person's choice (relevant with several nationalities),
    deprivation of liberty and the person's wish. -/
def consulatesToInform (forum : String) (nationalities choice : List String)
    (deprived wishes : Bool) : List String :=
  if deprived && wishes && !nationalities.contains forum then
    (if nationalities.length ≤ 1 then nationalities
     else choice.filter (fun s => nationalities.contains s))
  else []

/-- Art. 7(1): only the consular authorities of a State of nationality are informed. -/
theorem consulatesToInform_subset (forum : String) (ns cs : List String) (d w : Bool)
    (s : String) (h : s ∈ consulatesToInform forum ns cs d w) : s ∈ ns := by
  unfold consulatesToInform at h
  split at h
  · split at h
    · exact h
    · simp [List.mem_filter] at h
      exact h.2
  · simp at h

/-- Art. 7(2): the further consular rights (visits, conversation and correspondence, legal
    representation arranged by the consulate). -/
inductive ConsularRight where
  /-- Art. 7(2): to be visited. -/
  | visit
  /-- Art. 7(2): to converse and correspond. -/
  | converseAndCorrespond
  /-- Art. 7(2): legal representation arranged by the consulate. -/
  | legalRepresentation
  deriving DecidableEq, Repr

/-- Art. 7(2): each right depends on the agreement of the consulate and the wish of the person. -/
def consularRightAvailable (_r : ConsularRight) (consulateAgrees personWishes : Bool) : Bool :=
  consulateAgrees && personWishes

/-! ## Art. 9: waiver -/

/-- A waiver of an Art. 3 or Art. 10 right. -/
structure Waiver where
  /-- Art. 9(1)(a): clear and sufficient information, orally or in writing, in simple and
      understandable language, on the content of the right and the consequences of waiving. -/
  informed : Bool
  /-- Art. 9(1)(b): given voluntarily. -/
  voluntary : Bool
  /-- Art. 9(1)(b): given unequivocally. -/
  unequivocal : Bool
  /-- Art. 9(2): the waiver and its circumstances are recorded. -/
  recorded : Bool
  /-- Art. 9(3): the person is told the waiver can be revoked. -/
  toldOfRevocation : Bool
  /-- When the waiver was given. -/
  givenAt : Nat
  /-- Art. 9(3): when it was revoked, if it was. -/
  revokedAt : Option Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): the waiver is valid. -/
def Waiver.valid (w : Waiver) : Bool := w.informed && w.voluntary && w.unequivocal

/-- Art. 9(1) to (3): the State complied with all waiver duties. -/
def Waiver.compliant (w : Waiver) : Bool := w.valid && w.recorded && w.toldOfRevocation

/-- Art. 9(3): the waiver is in effect at time `t`: valid, given, and not yet revoked (a
    revocation has effect from the moment it is made). -/
def Waiver.inEffect (w : Waiver) (t : Nat) : Bool :=
  w.valid && decide (w.givenAt ≤ t) &&
    (match w.revokedAt with
     | none => true
     | some r => decide (t < r))

/-- Art. 9(3): revoke the waiver at time `r` (possible at any point of the proceedings); an
    earlier revocation is kept. -/
def Waiver.revoke (w : Waiver) (r : Nat) : Waiver :=
  match w.revokedAt with
  | some r0 => { w with revokedAt := some (min r0 r) }
  | none => { w with revokedAt := some r }

/-- Art. 9(3): a waiver is revocable: after revocation it is no longer in effect. -/
theorem revoke_ends (w : Waiver) {r t : Nat} (h : r ≤ t) : (w.revoke r).inEffect t = false := by
  cases hw : w.revokedAt <;> simp [Waiver.inEffect, Waiver.revoke, hw] <;> intros <;> omega

/-- Art. 9(3): revocation has effect only from the moment it is made, not retroactively. -/
theorem revoke_not_retroactive (w : Waiver) (hw : w.revokedAt = none) {r t : Nat} (h : t < r) :
    (w.revoke r).inEffect t = w.inEffect t := by
  simp [Waiver.inEffect, Waiver.revoke, Waiver.valid, hw, h] <;> rfl

/-- Art. 3(4) with Art. 9: a valid waiver in effect removes the arrangement duty. -/
theorem waiver_removes_arrangements (w : Waiver) (t : Nat) (h : w.inEffect t = true) :
    arrangementsRequired true (w.inEffect t) = false := by
  simp [arrangementsRequired, h]

/-! ## Art. 10: European arrest warrant proceedings -/

/-- Art. 10(2) and (4): rights of a requested person in the executing State. -/
inductive EAWRight where
  /-- Art. 10(1), (2)(a): access to a lawyer, in any event without undue delay from
      deprivation of liberty. -/
  | accessWithoutUndueDelay
  /-- Art. 10(2)(b): to meet and communicate with the lawyer. -/
  | meetAndCommunicate
  /-- Art. 10(2)(c): lawyer present and participating at the hearing by the executing
      judicial authority. -/
  | lawyerAtHearing
  /-- Art. 10(4): told of the right to appoint a lawyer in the issuing State. -/
  | toldOfIssuingStateLawyer
  deriving DecidableEq, Repr

/-- Art. 10(2) and (4): the full list. -/
def eawRights : List EAWRight :=
  [.accessWithoutUndueDelay, .meetAndCommunicate, .lawyerAtHearing, .toldOfIssuingStateLawyer]

/-- Art. 10(1), (2) and (4): every right is granted, unless waived under Art. 9 (Art. 9 covers
    Art. 10 rights; the Art. 10(4) information is not a right of access and is not waived). -/
def art10Compliant (granted : List EAWRight) (waived : Bool) : Bool :=
  granted.contains .toldOfIssuingStateLawyer &&
    (waived || eawRights.all (fun r => granted.contains r))

/-- Art. 10(3): the articles applying mutatis mutandis in EAW proceedings: 4, 5, 6, 7 and 9, and
    8 only where an Art. 5(3) derogation is applied. -/
def appliesMutatisMutandis (article : Nat) (art53Applied : Bool) : Bool :=
  article ∈ [4, 5, 6, 7, 9] || (article == 8 && art53Applied)

/-- Art. 10(5): the executing authority must promptly inform the issuing authority when the
    person wishes to appoint a lawyer there and has none. -/
def issuingAuthorityToBeInformed (wishes hasLawyerThere : Bool) : Bool :=
  wishes && !hasLawyerThere

/-- Art. 10(3): Art. 3(5) and 3(6) derogations are not available in EAW proceedings. -/
theorem eaw_no_art3_derogation (k : DerogationKind) (hk : k ≠ .thirdParty) :
    derogationAvailable .eaw k = false := by
  cases k <;> simp_all [derogationAvailable]

/-! ## Arts. 12 and 13: remedies and vulnerable persons -/

/-- Art. 12(1): an effective remedy under national law is due for any breach. -/
def remedyDue (breach : Bool) : Bool := breach

/-- Art. 12(2): rights of the defence and fairness must be respected in assessing statements or
    evidence obtained in breach of the right to a lawyer or under an Art. 3(6) derogation. -/
def fairnessAssessmentRequired (obtainedInBreach underArt36Derogation : Bool) : Bool :=
  obtainedInBreach || underArt36Derogation

/-- Art. 13: the particular needs of vulnerable persons are taken into account. -/
def art13Compliant (vulnerable needsTakenIntoAccount : Bool) : Bool :=
  !vulnerable || needsTakenIntoAccount

/-! ## Arts. 15 to 18: dates and addressees -/

/-- Art. 17: publication in the Official Journal (OJ L 294, 6.11.2013). -/
def publication : Date := ⟨2013, 11, 6⟩

/-- Art. 17: entry into force on the twentieth day following publication (26 November 2013). -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 15(1): transposition deadline, 27 November 2016. -/
def transpositionDeadline : Date := ⟨2016, 11, 27⟩

/-- Art. 16: Commission report, 28 November 2019. -/
def commissionReportDue : Date := ⟨2019, 11, 28⟩

/-- Art. 18 with recitals 58 and 59: the Directive binds all Member States except Ireland
    (Protocol No 21) and Denmark (Protocol No 22). -/
def bound : PresumptionOfInnocence.State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- Arts. 15 to 17: entry into force, transposition and report are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < commissionReportDue := by
  decide

/-! ## Witnesses -/

/-- Art. 3(6) and 8: a lawful derogation (non-vacuity): a kidnapping where questioning without
    a lawyer is needed to locate the victim, decided by an investigating judge. -/
def kidnappingDerogation : Derogation :=
  { kind := .investigative, preTrial := true, exceptional := true, geographicallyRemote := false,
    reason := some .lifeLibertyIntegrity, proportionate := true, strictlyTimeLimited := true,
    basedExclusivelyOnOffence := false, prejudicesFairness := false, caseByCase := true,
    decider := .judicial, reasoned := true, recorded := true }

/-- Art. 3(6) and 8: the witness is lawful. -/
theorem kidnapping_lawful : kidnappingDerogation.lawful = true := by decide

/-- Art. 8(1)(c), counterexample: the same derogation justified only by the seriousness of the
    offence is unlawful, although every other condition holds. -/
theorem offence_only_unlawful :
    ({ kidnappingDerogation with basedExclusivelyOnOffence := true } : Derogation).lawful =
      false := by
  decide

/-- Art. 3(5), counterexample to "a derogation never changes the start": suspending point (c)
    postpones access from the deprivation of liberty to the questioning. -/
theorem remoteness_postpones :
    accessStart ⟨some 10, none, some 2, none⟩ = some 2 ∧
      accessStart (Triggers.withoutDeprivation ⟨some 10, none, some 2, none⟩) = some 10 := by
  decide

/-! ## Completion: Arts. 1, 3, 4, 6, 11 to 14 and 18 (Art. 1 proceedings: `Proceedings` above) -/

/-- Art. 1: the four rights laid down. -/
inductive Right where
  | accessToLawyer
  | thirdPartyInformed
  | communicateWithThirdPersons
  | communicateWithConsularAuthorities
  deriving DecidableEq, Repr


/-- Art. 3(1): access in time and manner allowing a practical and effective defence. -/
def art3_1Compliant (accessBeforeDefenceStep practicalAndEffective : Bool) : Bool :=
  accessBeforeDefenceStep && practicalAndEffective

/-- Art. 3(4) first subparagraph: Member States endeavour to make general information available
(for instance a website or a leaflet at police stations) to help suspects find a lawyer. -/
def generalInformationAvailable (madeAvailable : Bool) : Bool := madeAvailable

/-- Art. 3(4): a waived right needs no arrangements. -/
theorem waived_no_arrangements (d : Bool) : arrangementsRequired d true = false := by
  cases d <;> rfl

/-- Art. 4: monitoring a lawyer communication breaches confidentiality. -/
theorem monitoring_breaches (c : Communication) : art4Compliant c true = false := rfl

/-- Art. 6: without communication and without a justified limitation, a person deprived of
liberty is not treated compliantly. -/
theorem unjustified_limit_breaches : art6Compliant true false false = false := rfl

/-- Art. 11: national legal aid law applies, in line with the Charter and the ECHR. -/
def legalAidGovernedBy : String := "national law, applied in accordance with the Charter and the ECHR"

/-- Art. 12(1): every breach gives a remedy; Art. 12(2): fairness also for derogation evidence. -/
theorem breach_gives_remedy : remedyDue true = true := rfl

theorem derogation_evidence_fairness : fairnessAssessmentRequired false true = true := rfl

/-- Art. 13: a vulnerable person whose needs are ignored is not treated compliantly. -/
theorem vulnerable_needs : art13Compliant true false = false := rfl

/-- Art. 14: the protection level never falls below the Charter, ECHR, international or
national law offering more (levels compared as numbers). -/
def nonRegression (higherSourceLevel directiveApplied : Nat) : Nat :=
  max higherSourceLevel directiveApplied

theorem non_regression_ge (h d : Nat) : h ≤ nonRegression h d := Nat.le_max_left h d

/-- Art. 18: addressed to the Member States in accordance with the Treaties. -/
def addressees : String := "Member States"

end EuLaw.CriminalProcedure.AccessToLawyer
