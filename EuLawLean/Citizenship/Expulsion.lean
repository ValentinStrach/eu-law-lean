import EuLawLean.Citizenship.PermanentResidence
import EuLawLean.Citizenship.Residence

/-!
# Directive 2004/38/EC: protection against expulsion, Arts. 27 to 32

Source: consolidated version 02004L0038-20110616 (see `FamilyMembers.lean` for the legal
status; Chapter VI is unchanged since 2004).

* Art. 27(1): Member States may restrict free movement and residence on grounds of public
  policy, public security or public health; not to serve economic ends.
* Art. 27(2): measures on grounds of public policy or public security comply with
  proportionality and are based exclusively on the personal conduct of the individual, which
  must represent a genuine, present and sufficiently serious threat affecting one of the
  fundamental interests of society; previous criminal convictions do not in themselves
  constitute grounds; no general prevention.
* Art. 28(1): before an expulsion decision, account is taken of the length of residence, age,
  health, family and economic situation, integration and links with the country of origin.
* Art. 28(2): a person with the right of permanent residence (Union citizen or family member,
  irrespective of nationality) can only be expelled on serious grounds of public policy or
  public security.
* Art. 28(3): a Union citizen can only be expelled on imperative grounds of public security, as
  defined by Member States, if he (a) has resided in the host State for the previous 10 years;
  or (b) is a minor, except if the expulsion is necessary for the best interests of the child
  (UN Convention on the Rights of the Child). Third-country family members are not covered.
* Art. 29(2): diseases occurring after three months from arrival do not constitute grounds for
  expulsion.
* Art. 30(3): save in duly substantiated cases of urgency, the time allowed to leave the
  territory is not less than one month from notification.
* Art. 32(1): an excluded person may apply for the lifting of the exclusion order after a
  reasonable period, and in any event after three years from enforcement of the final order;
  the decision is reached within six months of the application.

## Case law

* Tsakouridis, C-145/09 (Grand Chamber, 23 November 2010): absences during the 10 years do not
  necessarily break the protection of Art. 28(3)(a); the authority makes an overall assessment
  (duration and frequency of the absences, whether the centre of the person's interests moved,
  the reasons). The 10 years are counted back from the date of the expulsion decision.
* B and Vomero, C-316/16 and C-424/16 (Grand Chamber, 17 April 2018): (1) the enhanced
  protection of Art. 28(3)(a) requires that the citizen first has the right of permanent
  residence under Art. 16; (2) the 10 years are calculated by counting back from the date of
  the expulsion decision; (3) they must in principle be continuous; a period of imprisonment
  does not automatically break the integrative links, which is decided by an overall
  assessment at the date of the decision.
* P.I., C-348/09 (Grand Chamber, 22 May 2012): particularly serious offences (sexual abuse of a
  child) may be imperative grounds of public security; that qualification is an input here.
* Bouchereau, 30/77; Orfanopoulos and Oliveri, C-482/01 and C-493/01: the threat must be
  present at the date of the decision.

## Model

Three protection levels, `general` (Art. 27), `serious` (Art. 28(2)) and `imperative`
(Art. 28(3)). The level required depends on the citizen's history: permanent residence on the
date of the decision (`PermanentResidence.History.hasPR`), the 10 years of Art. 28(3)(a), and
minority. The 10 years hold if the person has permanent residence, arrived at least 10 years
before the decision, and either there was no absence or interruption in the 10 years before
the decision, or the overall assessment (an input, `linksMaintained`) finds that the
integrative links were not broken. The ground relied on by the host State is also a level
(public policy or security, serious grounds, imperative grounds of public security); the
measure is allowed if it meets the required level and the conditions of Art. 27.

The proportionality assessment of Art. 28(1) is not decidable and is an input
(`proportionate`).
-/

namespace EuLaw.Citizenship.Expulsion

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Citizenship.Continuity
open EuLaw.Citizenship.PermanentResidence EuLaw.Citizenship.Residence

/-- Levels of protection, and of the grounds the State relies on. -/
inductive Level where
  /-- Art. 27: public policy or public security. -/
  | general
  /-- Art. 28(2): serious grounds of public policy or public security. -/
  | serious
  /-- Art. 28(3): imperative grounds of public security. -/
  | imperative
  deriving DecidableEq, Repr

/-- Rank of a level. -/
def Level.rank : Level → Nat
  | .general => 0
  | .serious => 1
  | .imperative => 2

/-- The person concerned. -/
structure Person where
  /-- A Union citizen (Art. 28(3) only protects Union citizens). -/
  unionCitizen : Bool
  history : History
  /-- Art. 28(3)(b): expulsion necessary for the best interests of the child. -/
  bestInterestsOfChild : Bool := false
  /-- Tsakouridis, B and Vomero: the overall assessment finds that absences or imprisonment in
      the 10 years did not break the integrative links. -/
  linksMaintained : Bool := false
  deriving DecidableEq, Repr

/-- Protection level from the three facts. -/
def levelOf (citizen pr ten minorProtected : Bool) : Level :=
  if citizen && (ten || minorProtected) then .imperative
  else if pr then .serious
  else .general

/-- An absence or interruption touching the 10 years before the decision `d`. -/
def disrupted (h : History) (d : Date) : Bool :=
  h.absences.any (fun a => decide (d ≤ a.lastDay.addMonths 120) && decide (a.firstDay < d)) ||
    h.interruptions.any (fun i => decide (d ≤ i.lastDay.addMonths 120) && decide (i.firstDay < d))

/-- Art. 28(3)(a) with B and Vomero and Tsakouridis. -/
def tenYears (p : Person) (d : Date) : Bool :=
  p.history.hasPR d && decide (p.history.arrival.addMonths 120 ≤ d) &&
    (!disrupted p.history d || p.linksMaintained)

/-- Art. 28: the level of grounds required for an expulsion decision on date `d`, the person
    being `age` years old on that date. -/
def required (p : Person) (d : Date) (age : Nat) : Level :=
  levelOf p.unionCitizen (p.history.hasPR d) (tenYears p d) (decide (age < 18) && !p.bestInterestsOfChild)

/-- A proposed expulsion measure. -/
structure Measure where
  /-- The level of the ground relied on. -/
  ground : Level
  /-- Art. 27(2): personal conduct representing a genuine, present and sufficiently serious
      threat to a fundamental interest of society (not only previous convictions). -/
  genuinePresentThreat : Bool
  /-- Art. 27(1): invoked to serve economic ends. -/
  economicEnds : Bool := false
  /-- Arts. 27(2) and 28(1): proportionate, given residence, age, health, family, integration. -/
  proportionate : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 27 and 28: the expulsion is allowed. -/
def allowed (p : Person) (d : Date) (age : Nat) (m : Measure) : Bool :=
  m.genuinePresentThreat && !m.economicEnds && m.proportionate &&
    decide ((required p d age).rank ≤ m.ground.rank)

/-- Art. 29(2): a disease can ground an expulsion only if it occurred in the first three
    months. -/
def diseaseGround (arrival onset : Date) : Bool := decide (onset < initialEnd arrival)

/-- Art. 30(3): the time to leave is lawful. -/
def timeToLeaveLawful (notification leaveBy : Date) (urgency : Bool) : Bool :=
  urgency || decide (notification.addMonths 1 ≤ leaveBy)

/-- Art. 32(1): the date from which the lifting of an exclusion order may in any event be
    requested. -/
def liftingApplicationFrom (enforcement : Date) : Date := enforcement.addMonths 36

/-- Art. 32(1): the last day for deciding on an application for lifting. -/
def liftingDecisionDeadline (hol : List Date) (application : Date) : Date :=
  periodEndDate hol application (.months 6)

/-! ## Theorems -/

/-- Art. 28: the protection level is monotone in each fact (permanent residence, the 10 years,
    minority). -/
theorem levelOf_mono {c pr pr' ten ten' m m' : Bool} (hp : pr = true → pr' = true)
    (ht : ten = true → ten' = true) (hm : m = true → m' = true) :
    (levelOf c pr ten m).rank ≤ (levelOf c pr' ten' m').rank := by
  cases c <;> cases pr <;> cases pr' <;> cases ten <;> cases ten' <;> cases m <;> cases m' <;>
    simp_all [levelOf, Level.rank]

/-- B and Vomero: the 10-year protection presupposes permanent residence. -/
theorem tenYears_hasPR {p : Person} {d : Date} (h : tenYears p d = true) :
    p.history.hasPR d = true := by
  simp only [tenYears, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 28(3) protects Union citizens only: a third-country family member never requires
    imperative grounds. -/
theorem not_imperative_of_not_citizen (p : Person) (hc : p.unionCitizen = false) (d : Date)
    (age : Nat) : required p d age ≠ .imperative := by
  simp only [required, levelOf, hc, Bool.false_and, Bool.false_eq_true, ite_false]
  split <;> simp

/-- Art. 16(1) and Art. 28: before five years of residence, only the general level applies to
    an adult. -/
theorem general_before_five_years (p : Person) (ha : p.history.arrival.Valid) (d : Date)
    (hd : d < p.history.arrival.addMonths 60) (age : Nat) (hage : 18 ≤ age) :
    required p d age = .general := by
  have hpr : p.history.hasPR d = false := by
    cases h : p.history.hasPR d
    · rfl
    · have := hasPR_five_years ha h
      exact absurd hd (Nat.not_lt.mpr this)
  have hten : tenYears p d = false := by
    cases h : tenYears p d
    · rfl
    · rw [tenYears_hasPR h] at hpr; cases hpr
  have hm : decide (age < 18) = false := by simp; omega
  simp [required, levelOf, hpr, hten, hm]

/-- Protection grows with residence: for an adult without absences or interruptions, a later
    decision never requires lower grounds than an earlier one. -/
theorem required_mono_time (p : Person) (hn : p.history.absences = [])
    (hi : p.history.interruptions = []) {d d' : Date} (hd : d ≤ d') {age age' : Nat}
    (ha : 18 ≤ age) (ha' : 18 ≤ age') :
    (required p d age).rank ≤ (required p d' age').rank := by
  have hdis : ∀ x, disrupted p.history x = false := by
    intro x; simp [disrupted, hn, hi]
  have hpr : p.history.hasPR d = true → p.history.hasPR d' = true :=
    hasPR_mono_of_no_absences hn hd
  have hten : tenYears p d = true → tenYears p d' = true := by
    simp only [tenYears, hdis, Bool.not_false, Bool.true_or, Bool.and_true, Bool.and_eq_true,
      decide_eq_true_eq]
    exact fun ⟨h1, h2⟩ => ⟨hpr h1, Nat.le_trans h2 hd⟩
  have hm : decide (age < 18) = false := by simp; omega
  have hm' : decide (age' < 18) = false := by simp; omega
  unfold required
  rw [hm, hm']
  exact levelOf_mono hpr hten (fun h => h)

/-- Art. 28(3)(b): protection as a minor is lost at 18, so protection is not monotone in age:
    a Union citizen without permanent residence falls from imperative to general grounds. -/
theorem minor_protection_lost_at_18 :
    levelOf true false false true = .imperative ∧ levelOf true false false false = .general := by
  decide

/-- Grounds of a higher level justify more: if a measure is allowed on some ground, it is
    allowed on any higher ground with the same facts. -/
theorem allowed_mono_ground (p : Person) (d : Date) (age : Nat) (m : Measure) (g : Level)
    (hg : m.ground.rank ≤ g.rank) (h : allowed p d age m = true) :
    allowed p d age { m with ground := g } = true := by
  simp only [allowed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hg⟩

/-- Art. 27(2): without a genuine, present and sufficiently serious threat, even imperative
    grounds do not allow an expulsion. -/
theorem no_threat_not_allowed (p : Person) (d : Date) (age : Nat) (m : Measure)
    (h : m.genuinePresentThreat = false) : allowed p d age m = false := by
  simp [allowed, h]

end EuLaw.Citizenship.Expulsion
