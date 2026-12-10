import EuLawLean.Citizenship.Residence

/-!
# Directive 2004/38/EC: equal treatment and social assistance, Art. 24

Source: consolidated version 02004L0038-20110616 (see `FamilyMembers.lean` for the legal
status; Art. 24 is unchanged since 2004).

* Art. 24(1): all Union citizens residing on the basis of the Directive enjoy equal treatment
  with nationals within the scope of the Treaty; extended to third-country family members with
  a right of residence or permanent residence.
* Art. 24(2): by derogation, the host State is not obliged to confer entitlement to social
  assistance during the first three months of residence or, where appropriate, the longer
  period of Art. 14(4)(b) (job-seekers), nor, before permanent residence, to grant maintenance
  aid for studies (student grants or loans) to persons other than workers, self-employed
  persons, persons who retain such status and members of their families.
* Art. 14(3): an expulsion measure is not the automatic consequence of recourse to social
  assistance.

## Case law

* Vatsouras, C-22/08 and C-23/08 (4 June 2009) and the Commission's 2023 guidance: the
  derogation does not apply to workers, self-employed persons, those who retain the status, and
  their family members; they are entitled from the first day.
* Brey, C-140/12 (19 September 2013): for an economically inactive citizen residing under
  Art. 7(1)(b), a claim for social assistance cannot automatically end the right of residence;
  an individual assessment of the burden on the system is required (`individualAssessment`).
* Dano, C-333/13 (Grand Chamber, 11 November 2014): an economically inactive citizen who does
  not have sufficient resources, and so has no right of residence under Art. 7(1)(b), cannot
  claim equal treatment for special non-contributory benefits; the host State may refuse.
* Alimanovic, C-67/14 (Grand Chamber, 15 September 2015): a job-seeker whose retained worker
  status under Art. 7(3)(c) has expired and who resides under Art. 14(4)(b) may be refused
  social assistance, without an individual assessment (the graduated system of the Directive
  already takes account of the circumstances).
* García-Nieto, C-299/14 (25 February 2016): refusal during the first three months is lawful
  without individual assessment.
* Förster, C-158/07 (18 November 2008): a five-year residence requirement for maintenance grants
  to students who are not workers is compatible with Art. 24(2).
* CG v Department for Communities, C-709/20 (Grand Chamber, 15 July 2021): a citizen with a
  right of residence under national law only may be refused, but the host State must check
  that the refusal does not breach the Charter (Arts. 1, 7, 24). Not modelled.

## Assumptions

The basis of residence and permanent residence are inputs (see `Residence.basis` and
`PermanentResidence.History.hasPR`). Family members of a worker are treated like the worker.
"Social assistance" is meant in the sense of Brey (and includes special non-contributory cash
benefits, Dano).
-/

namespace EuLaw.Citizenship.EqualTreatment

open EuLaw.Time EuLaw.Citizenship.Residence

/-- What the host State must do with a claim. Ordered from least to most favourable. -/
inductive Obligation where
  /-- The host State may refuse (Art. 24(2), Dano, Alimanovic, García-Nieto). -/
  | mayRefuse
  /-- Equal treatment, but the claim may trigger an individual assessment of the right of
      residence (Brey, Art. 14(3)). -/
  | individualAssessment
  /-- Equal treatment with nationals (Art. 24(1)). -/
  | grant
  deriving DecidableEq, Repr

/-- Rank of an obligation, for comparisons. -/
def Obligation.rank : Obligation → Nat
  | .mayRefuse => 0
  | .individualAssessment => 1
  | .grant => 2

/-- The claimant's position. -/
structure Claimant where
  arrival : Date
  basis : Basis
  /-- Holds the right of permanent residence. -/
  permanent : Bool := false
  /-- Family member of a worker, self-employed person or person retaining that status. -/
  familyOfWorker : Bool := false
  deriving DecidableEq, Repr

/-- Workers, self-employed persons, those retaining the status, and their families. -/
def Claimant.workerLike (c : Claimant) : Bool :=
  c.basis == .economicallyActive || c.familyOfWorker

/-- Art. 24(2) and the case law: a claim for social assistance on date `d`. -/
def socialAssistance (c : Claimant) (d : Date) : Obligation :=
  if c.permanent || c.workerLike then .grant
  else if d < initialEnd c.arrival then .mayRefuse
  else match c.basis with
    | .selfSufficient | .student | .familyMember => .individualAssessment
    | _ => .mayRefuse

/-- Art. 24(2): maintenance aid for studies (grants, loans). -/
def studentAid (c : Claimant) : Obligation :=
  if c.permanent || c.workerLike then .grant else .mayRefuse

/-! ## Theorems -/

/-- Vatsouras: a worker is entitled to social assistance from the first day. -/
theorem worker_granted (c : Claimant) (h : c.basis = .economicallyActive) (d : Date) :
    socialAssistance c d = .grant := by
  simp [socialAssistance, Claimant.workerLike, h]

/-- Art. 24(2): after permanent residence, no derogation applies. -/
theorem permanent_granted (c : Claimant) (h : c.permanent = true) (d : Date) :
    socialAssistance c d = .grant ∧ studentAid c = .grant := by
  simp [socialAssistance, studentAid, h]

/-- García-Nieto: in the first three months, an inactive citizen may always be refused. -/
theorem first_three_months (c : Claimant) (hp : c.permanent = false)
    (hw : c.workerLike = false) (d : Date) (hd : d < initialEnd c.arrival) :
    socialAssistance c d = .mayRefuse := by
  simp [socialAssistance, hp, hw, hd]

/-- Alimanovic and Dano: a job-seeker, or a person without a right of residence, may be refused
    after the first three months. -/
theorem jobseeker_or_dano_refused (c : Claimant) (hp : c.permanent = false)
    (hf : c.familyOfWorker = false) (hb : c.basis = .jobseeker ∨ c.basis = .none) (d : Date) :
    socialAssistance c d = .mayRefuse := by
  rcases hb with hb | hb <;> simp [socialAssistance, Claimant.workerLike, hp, hf, hb]

/-- A refusal is only possible before permanent residence and for persons who are not workers
    (or their families). -/
theorem mayRefuse_only (c : Claimant) (d : Date) (h : socialAssistance c d = .mayRefuse) :
    c.permanent = false ∧ c.workerLike = false := by
  unfold socialAssistance at h
  cases hp : c.permanent <;> cases hw : c.workerLike <;> simp_all

/-- Acquiring permanent residence never worsens the position of a claimant (monotonicity in
    the residence status). -/
theorem socialAssistance_mono_permanent (c : Claimant) (d : Date) :
    (socialAssistance c d).rank ≤ (socialAssistance { c with permanent := true } d).rank := by
  have : socialAssistance { c with permanent := true } d = .grant := by
    simp [socialAssistance]
  rw [this]
  cases socialAssistance c d <;> simp [Obligation.rank]

end EuLaw.Citizenship.EqualTreatment
