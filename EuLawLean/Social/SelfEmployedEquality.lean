import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.EqualTreatment

/-!
# Equal treatment of self-employed men and women: Directive 2010/41/EU

## Legal status at 11 December 2026

* Directive 2010/41/EU of the European Parliament and of the Council of 7 July 2010 on the
  application of the principle of equal treatment between men and women engaged in an activity
  in a self-employed capacity and repealing Council Directive 86/613/EEC, OJ L 180, 15.7.2010,
  p. 1, ELI <http://data.europa.eu/eli/dir/2010/41/oj>.
* Text used: the consolidated version 02010L0041-20260619 retrieved from CELLAR, which
  incorporates its only amendment, Directive (EU) 2024/1500 on standards for equality bodies
  (OJ L, 2024/1500, 29.5.2024). Art. 23 of Directive 2024/1500 deletes Art. 11 of Directive
  2010/41/EU (bodies for the promotion of equal treatment) and provides that references to those
  bodies are construed as references to the equality bodies of Art. 2(1) of Directive 2024/1500;
  by its Art. 25, Art. 23 applies from 19 June 2026, the transposition date of Directive
  2024/1500 (its Art. 24(1)). The former Art. 11 is therefore not modelled; `equalityBodyRegime`
  only records which instrument governs the equality bodies on a given date.

## As modelled

* Art. 1: subject matter (aspects not covered by Directives 2006/54/EC and 79/7/EEC; goods and
  services stay under Directive 2004/113/EC).
* Art. 2: personal scope: (a) self-employed workers; (b) spouses, and life partners when and in
  so far as recognised by national law, who are neither employees nor business partners and who
  habitually participate in the activities of the self-employed worker, performing the same or
  ancillary tasks.
* Arts. 3 and 4: direct and indirect discrimination (with the objective justification test of
  Art. 3(b), reusing `EqualTreatment.Test`), harassment and sexual harassment (Art. 4(2)),
  decisions based on rejection of or submission to harassment (Art. 4(2), second sentence),
  instruction to discriminate (Art. 4(3)).
* Art. 5: positive action within the meaning of Art. 157(4) TFEU.
* Art. 6: conditions for establishing a company between spouses or recognised life partners.
* Art. 7: social protection of the spouses and life partners of Art. 2(b), mandatory or voluntary.
* Art. 8: maternity allowance enabling interruptions of at least 14 weeks, mandatory or
  voluntary (Art. 8(2)), deemed sufficient under Art. 8(3)(a), (b) or (c), with access to
  replacement or social services that may be an alternative to or part of the allowance
  (Art. 8(4)).
* Art. 9: defence of rights (standing after the relationship has ended, associations acting with
  the complainant's approval, national time limits); Art. 10: compensation without a prior upper
  limit.
* Art. 14: more favourable provisions and non-regression.
* Arts. 15 to 18: reporting dates, transposition by 5 August 2012 with the two-year extension to
  5 August 2014 of Art. 16(2), repeal of Directive 86/613/EEC from 5 August 2012, entry into
  force on the twentieth day after publication (4 August 2010).

Not modelled: Art. 12 (gender mainstreaming), Art. 13 (dissemination of information) and
Art. 19 (addressees), which have no content that can be checked case by case.

## Assumptions

* Facts that need evaluation (comparability, particular disadvantage, legitimacy of an aim,
  appropriateness and necessity, dignity, habitual participation) are inputs.
* Art. 2(a): who is self-employed is defined "under the conditions laid down by national law";
  the status is an input.
* Art. 2(b): "not being employees or business partners" excludes a spouse or partner who is
  either. A life partner is covered only if national law recognises life partners; a Member State
  that does not is not in breach of Arts. 6, 7 or 8 for not covering them.
* Art. 5: a measure that qualifies as positive action under Art. 157(4) TFEU is not
  discrimination. Whether it qualifies is an input.
* Art. 6: the restrictiveness of the conditions for establishing a company is measured on one
  ordinal scale (a natural number, higher is more restrictive); conditions for access to certain
  activities that apply equally to both sexes are left out of the comparison.
* Art. 8(3): the "and/or" between points (a), (b) and (c) is read as a disjunction: the
  allowance is deemed sufficient as soon as it reaches one of the three benchmarks the national
  scheme uses (a benchmark not used by the scheme is `none`). The ceilings of points (b) and (c)
  are national inputs. Art. 8(3) is a deeming rule: an allowance below every benchmark is not
  shown sufficient by it, and the model treats it as insufficient.
* Art. 8(4): where the Member State provides that access to services is part of the allowance,
  the value of the services is added to the cash allowance before the Art. 8(3) test; where it
  is an alternative, services alone of at least the benchmark value satisfy Art. 8(1).
* Art. 8(1) requires that an allowance "may be granted" enabling interruptions "for at least 14
  weeks". It does not create a right to leave or oblige the woman to interrupt her activity:
  the model checks the scheme, in weeks of allowance.
* Art. 16(2): the extension needs "particular difficulties"; whether the Member State relied on
  it is an input. It covers Art. 7, and Art. 8 only as regards the spouses and life partners of
  Art. 2(b), never the self-employed women themselves or Arts. 4 to 6.
* Amounts are in euro cents per week.
-/

namespace EuLaw.Social.SelfEmployedEquality

open EuLaw.Time

/-! ## Art. 1: subject matter -/

/-- The instrument that governs an equal treatment question between men and women. -/
inductive Instrument where
  /-- Directive 2006/54/EC: employment and occupation. -/
  | dir2006_54
  /-- Directive 79/7/EEC: statutory social security schemes. -/
  | dir79_7
  /-- Directive 2004/113/EC: access to and supply of goods and services. -/
  | dir2004_113
  /-- Directive 2010/41/EU. -/
  | dir2010_41
  deriving DecidableEq, Repr

/-- The matter in issue. -/
inductive Matter where
  /-- An aspect of a self-employed activity not covered by 2006/54 or 79/7. -/
  | selfEmployedActivity
  /-- An aspect covered by Directive 2006/54/EC. -/
  | coveredBy2006_54
  /-- A statutory social security scheme within Directive 79/7/EEC. -/
  | statutorySocialSecurity
  /-- Access to and supply of goods and services. -/
  | goodsAndServices
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): which instrument applies. -/
def instrumentFor : Matter → Instrument
  | .selfEmployedActivity => .dir2010_41
  | .coveredBy2006_54 => .dir2006_54
  | .statutorySocialSecurity => .dir79_7
  | .goodsAndServices => .dir2004_113

/-! ## Art. 2: personal scope -/

/-- The relationship of a person to a self-employed activity. -/
inductive Role where
  /-- Art. 2(a): pursuing a gainful activity for one's own account. -/
  | selfEmployed
  /-- Art. 2(b): spouse of a self-employed worker. -/
  | spouse
  /-- Art. 2(b): life partner of a self-employed worker. -/
  | lifePartner
  /-- Anyone else (for example an employee of the business). -/
  | other
  deriving DecidableEq, Repr

/-- National law relevant to the scope. -/
structure NationalLaw where
  /-- Art. 2(b): life partners are recognised by national law. -/
  lifePartnersRecognised : Bool
  /-- Art. 7(1): a system of social protection for self-employed workers exists. -/
  selfEmployedSocialProtection : Bool
  deriving DecidableEq, Repr

/-- A person whose situation is assessed. -/
structure Person where
  role : Role
  /-- Art. 2(a): self-employed under the conditions laid down by national law. -/
  selfEmployedUnderNationalLaw : Bool := true
  /-- Art. 2(b): the spouse or partner is an employee of, or a business partner in, the
      business. -/
  employeeOrBusinessPartner : Bool := false
  /-- Art. 2(b): habitual participation in the activities of the self-employed worker under the
      conditions laid down by national law. -/
  habituallyParticipates : Bool := false
  /-- Art. 2(b): performing the same tasks or ancillary tasks. -/
  sameOrAncillaryTasks : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(b): the conditions common to spouses and life partners. -/
def Person.assisting (p : Person) : Bool :=
  !p.employeeOrBusinessPartner && p.habituallyParticipates && p.sameOrAncillaryTasks

/-- Art. 2(b): an assisting spouse, or an assisting life partner where national law recognises
    life partners. -/
def Person.isArt2b (law : NationalLaw) (p : Person) : Bool :=
  match p.role with
  | .spouse => p.assisting
  | .lifePartner => law.lifePartnersRecognised && p.assisting
  | _ => false

/-- Art. 2: the person is covered by the Directive. -/
def Person.inScope (law : NationalLaw) (p : Person) : Bool :=
  match p.role with
  | .selfEmployed => p.selfEmployedUnderNationalLaw
  | _ => p.isArt2b law

/-! ## Arts. 3 to 5: discrimination -/

/-- The conduct complained of. -/
inductive Conduct where
  /-- Art. 3(a): less favourable treatment on grounds of sex than another in a comparable
      situation. -/
  | direct (comparable lessFavourable : Bool)
  /-- Art. 3(b): an apparently neutral provision, criterion or practice puts persons of one sex
      at a particular disadvantage; `justification` is the objective justification test. -/
  | indirect (particularDisadvantage : Bool) (justification : EqualTreatment.Test)
  /-- Art. 3(c): unwanted conduct related to sex, with the purpose or effect of violating dignity
      and of creating an intimidating, hostile, degrading, humiliating or offensive
      environment. -/
  | harassment (unwanted violatesDignity hostileEnvironment : Bool)
  /-- Art. 3(d): unwanted verbal, non-verbal or physical conduct of a sexual nature with the
      purpose or effect of violating dignity; the hostile environment is "in particular", not a
      condition. -/
  | sexualHarassment (unwanted violatesDignity : Bool)
  /-- Art. 4(2), second sentence: a decision based on the person's rejection of, or submission
      to, harassment or sexual harassment. -/
  | decisionOnRejectionOrSubmission
  /-- Art. 4(3): an instruction to discriminate on grounds of sex. -/
  | instruction
  deriving DecidableEq, Repr

/-- A complaint under Directive 2010/41/EU. -/
structure Complaint where
  /-- Art. 1(1): the matter is an aspect of self-employed activity within the Directive. -/
  matter : Matter := .selfEmployedActivity
  /-- Art. 2: the person concerned is in scope. -/
  personInScope : Bool := true
  conduct : Conduct
  /-- Art. 5: the contested measure is positive action within Art. 157(4) TFEU. -/
  positiveAction : Bool := false
  deriving Repr

/-- Arts. 3 and 4: the conduct is discrimination on grounds of sex, Art. 5 aside. -/
def Conduct.discriminatory : Conduct → Bool
  | .direct comparable lessFavourable => comparable && lessFavourable
  | .indirect disadvantage justification => disadvantage && !justification.holds
  | .harassment unwanted dignity environment => unwanted && dignity && environment
  | .sexualHarassment unwanted dignity => unwanted && dignity
  | .decisionOnRejectionOrSubmission => true
  | .instruction => true

/-- Art. 4(1): prohibited discrimination under the Directive, in the public or private sector,
    unless the measure is positive action under Art. 5. -/
def Complaint.prohibited (c : Complaint) : Bool :=
  instrumentFor c.matter == .dir2010_41 && c.personInScope && c.conduct.discriminatory &&
    !c.positiveAction

/-- Art. 3(a): direct discrimination admits no objective justification (unlike Art. 3(b)); only
    Art. 5 positive action takes a measure out of Art. 4(1). -/
theorem direct_not_justifiable (c : Complaint) (h : c.conduct = .direct true true)
    (hm : c.matter = .selfEmployedActivity) (hs : c.personInScope = true)
    (hp : c.positiveAction = false) : c.prohibited = true := by
  simp [Complaint.prohibited, h, hm, hs, hp, Conduct.discriminatory, instrumentFor]

/-- Art. 3(b): a justified provision is never indirect discrimination. -/
theorem indirect_justified_not_prohibited (c : Complaint) (d : Bool)
    (t : EqualTreatment.Test) (h : c.conduct = .indirect d t) (ht : t.holds = true) :
    c.prohibited = false := by
  simp [Complaint.prohibited, h, Conduct.discriminatory, ht]

/-- Art. 3(c) and (d): sexual harassment does not need a hostile environment, harassment
    does. -/
theorem sexualHarassment_without_environment :
    (Conduct.sexualHarassment true true).discriminatory = true ∧
      (Conduct.harassment true true false).discriminatory = false := by decide

/-! ## Art. 6: establishment of a company -/

/-- Conditions for establishing a company, on an ordinal scale of restrictiveness (higher is
    more restrictive), excluding conditions for access to certain activities that apply equally
    to both sexes. -/
structure CompanyConditions where
  betweenSpouses : Nat
  /-- `none` where national law does not recognise life partners. -/
  betweenLifePartners : Option Nat
  betweenOtherPersons : Nat
  deriving DecidableEq, Repr

/-- Art. 6: the conditions between spouses, or between recognised life partners, are not more
    restrictive than between other persons. -/
def CompanyConditions.compliant (law : NationalLaw) (c : CompanyConditions) : Bool :=
  decide (c.betweenSpouses ≤ c.betweenOtherPersons) &&
    (!law.lifePartnersRecognised ||
      match c.betweenLifePartners with
      | some n => decide (n ≤ c.betweenOtherPersons)
      | none => true)

/-- Art. 6: identical conditions for everyone always comply. -/
theorem company_equal_conditions (law : NationalLaw) (n : Nat) :
    CompanyConditions.compliant law ⟨n, some n, n⟩ = true := by
  simp [CompanyConditions.compliant]

/-- Art. 6: a stricter rule for spouses than for other persons never complies. -/
theorem company_stricter_for_spouses (law : NationalLaw) (c : CompanyConditions)
    (h : c.betweenOtherPersons < c.betweenSpouses) : c.compliant law = false := by
  have : ¬ c.betweenSpouses ≤ c.betweenOtherPersons := by omega
  simp [CompanyConditions.compliant, this]

/-! ## Art. 7: social protection of spouses and life partners -/

/-- Basis on which a benefit is granted (Art. 7(2), Art. 8(2)). -/
inductive Basis where
  | mandatory | voluntary
  deriving DecidableEq, Repr

/-- National social protection for the spouses and life partners of Art. 2(b). -/
structure SpouseProtection where
  /-- `none`: no protection is available to them. -/
  basis : Option Basis
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): where a system of social protection for self-employed workers exists,
    the Art. 2(b) spouses and life partners can benefit from social protection, on a mandatory or
    voluntary basis as the Member State decides. -/
def SpouseProtection.compliant (law : NationalLaw) (s : SpouseProtection) : Bool :=
  !law.selfEmployedSocialProtection || s.basis.isSome

/-- Art. 7(2): a voluntary scheme complies as well as a mandatory one. -/
theorem art7_voluntary_enough (law : NationalLaw) :
    SpouseProtection.compliant law ⟨some .voluntary⟩ =
      SpouseProtection.compliant law ⟨some .mandatory⟩ := rfl

/-- Art. 7(1): without a system for self-employed workers there is no duty. -/
theorem art7_no_system (law : NationalLaw) (h : law.selfEmployedSocialProtection = false)
    (s : SpouseProtection) : s.compliant law = true := by
  simp [SpouseProtection.compliant, h]

/-! ## Art. 8: maternity benefits -/

/-- Art. 8(3): the benchmarks of a national scheme, in cents per week, before any ceiling
    (`none` where the scheme does not use the benchmark). -/
structure Benchmarks where
  /-- Art. 8(3)(a): the allowance for a break on grounds of the person's state of health. -/
  healthAllowance : Option Nat := none
  /-- Art. 8(3)(b): the average loss of income or profit over a comparable preceding period. -/
  averageLoss : Option Nat := none
  /-- Art. 8(3)(b): national ceiling on the average loss. -/
  averageLossCeiling : Option Nat := none
  /-- Art. 8(3)(c): any other family related allowance established by national law. -/
  familyAllowance : Option Nat := none
  /-- Art. 8(3)(c): national ceiling on that allowance. -/
  familyAllowanceCeiling : Option Nat := none
  deriving DecidableEq, Repr

/-- Apply an optional ceiling. -/
def capped (x : Nat) : Option Nat → Nat
  | some c => min x c
  | none => x

/-- Whether `amount` reaches an optional benchmark. -/
def reaches (amount : Nat) : Option Nat → Bool
  | some b => decide (b ≤ amount)
  | none => false

/-- Art. 8(3): the allowance (in cents per week) is deemed sufficient if it guarantees an income
    at least equivalent to benchmark (a), (b) (subject to its ceiling) or (c) (subject to its
    ceiling). See the Assumptions for the reading of "and/or". -/
def Benchmarks.sufficient (b : Benchmarks) (amount : Nat) : Bool :=
  reaches amount b.healthAllowance ||
    reaches amount (b.averageLoss.map (capped · b.averageLossCeiling)) ||
    reaches amount (b.familyAllowance.map (capped · b.familyAllowanceCeiling))

/-- Art. 8(4): how access to replacement or social services relates to the allowance. -/
inductive ServicesRole where
  /-- Services are available besides the allowance. -/
  | additional
  /-- Access to services is part of the allowance (their value counts towards it). -/
  | partOfAllowance
  /-- Access to services is an alternative to the allowance. -/
  | alternative
  deriving DecidableEq, Repr

/-- A national maternity scheme for self-employed women and assisting spouses and partners. -/
structure MaternityScheme where
  /-- Art. 8(2): mandatory or voluntary. -/
  basis : Basis
  /-- Art. 8(1): weeks of interruption for which the allowance may be granted. -/
  weeks : Nat
  /-- Weekly cash allowance in cents. -/
  weeklyAllowance : Nat
  /-- Art. 8(4): weekly value of temporary replacement or social services in cents. -/
  weeklyServices : Nat := 0
  servicesRole : ServicesRole := .additional
  /-- Art. 8(4): access to any existing replacement or national social services. -/
  servicesAccess : Bool := true
  /-- Art. 8(1): the scheme is open to female self-employed workers. -/
  coversSelfEmployed : Bool := true
  /-- Art. 8(1): the scheme is open to the female spouses and life partners of Art. 2. -/
  coversSpousesAndPartners : Bool := true
  deriving DecidableEq, Repr

/-- Art. 8(3) and (4): the weekly amount tested for sufficiency. -/
def MaternityScheme.testedAmount (s : MaternityScheme) : Nat :=
  match s.servicesRole with
  | .additional => s.weeklyAllowance
  | .partOfAllowance | .alternative => s.weeklyAllowance + s.weeklyServices

/-- Art. 8(1) as regards the self-employed women themselves, under the benchmarks `b`. -/
def MaternityScheme.compliantSelfEmployed (s : MaternityScheme) (b : Benchmarks) : Bool :=
  s.coversSelfEmployed && decide (14 ≤ s.weeks) && b.sufficient s.testedAmount &&
    s.servicesAccess

/-- Art. 8(1) as regards the female spouses and life partners of Art. 2. -/
def MaternityScheme.compliantSpouses (s : MaternityScheme) (b : Benchmarks) : Bool :=
  s.coversSpousesAndPartners && decide (14 ≤ s.weeks) && b.sufficient s.testedAmount &&
    s.servicesAccess

/-- Art. 8: the scheme complies for both groups. -/
def MaternityScheme.compliant (s : MaternityScheme) (b : Benchmarks) : Bool :=
  s.compliantSelfEmployed b && s.compliantSpouses b

/-- Art. 8(1): every compliant scheme allows interruptions for at least 14 weeks. -/
theorem compliant_weeks_ge_14 (s : MaternityScheme) (b : Benchmarks)
    (h : s.compliantSelfEmployed b = true) : 14 ≤ s.weeks := by
  simp only [MaternityScheme.compliantSelfEmployed, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 8(1) for spouses and partners: also at least 14 weeks. -/
theorem compliantSpouses_weeks_ge_14 (s : MaternityScheme) (b : Benchmarks)
    (h : s.compliantSpouses b = true) : 14 ≤ s.weeks := by
  simp only [MaternityScheme.compliantSpouses, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 8(1): any national maternity scheme compliant with Art. 8 grants the allowance for at
    least 14 weeks. -/
theorem art8_compliant_weeks_ge_14 (s : MaternityScheme) (b : Benchmarks)
    (h : s.compliant b = true) : 14 ≤ s.weeks := by
  simp only [MaternityScheme.compliant, Bool.and_eq_true] at h
  exact compliant_weeks_ge_14 s b h.1

/-- Art. 8(1): a scheme of 13 weeks never complies, whatever the amount. -/
theorem thirteen_weeks_never (s : MaternityScheme) (b : Benchmarks) (h : s.weeks ≤ 13) :
    s.compliantSelfEmployed b = false := by
  have : ¬ 14 ≤ s.weeks := by omega
  simp [MaternityScheme.compliantSelfEmployed, this]

theorem reaches_mono {a a' : Nat} (h : a ≤ a') (o : Option Nat) (hr : reaches a o = true) :
    reaches a' o = true := by
  cases o with
  | none => simp [reaches] at hr
  | some x => simp [reaches] at hr ⊢; omega

/-- Art. 8(3): a higher amount stays sufficient. -/
theorem sufficient_mono (b : Benchmarks) {a a' : Nat} (h : a ≤ a')
    (hs : b.sufficient a = true) : b.sufficient a' = true := by
  simp only [Benchmarks.sufficient, Bool.or_eq_true] at hs ⊢
  rcases hs with (h1 | h2) | h3
  · exact Or.inl (Or.inl (reaches_mono h _ h1))
  · exact Or.inl (Or.inr (reaches_mono h _ h2))
  · exact Or.inr (reaches_mono h _ h3)

/-- Art. 8 and Art. 14: more weeks and a higher allowance keep a scheme compliant. -/
theorem compliant_mono (s : MaternityScheme) (b : Benchmarks) (w a : Nat)
    (hw : s.weeks ≤ w) (ha : s.weeklyAllowance ≤ a) (h : s.compliantSelfEmployed b = true) :
    ({ s with weeks := w, weeklyAllowance := a } : MaternityScheme).compliantSelfEmployed b =
      true := by
  simp only [MaternityScheme.compliantSelfEmployed, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨hc, h14⟩, hs⟩, hacc⟩ := h
  refine ⟨⟨⟨hc, by omega⟩, ?_⟩, hacc⟩
  apply sufficient_mono b _ hs
  simp only [MaternityScheme.testedAmount]
  cases s.servicesRole <;> simp <;> omega

/-- Counterexample to "a sufficient allowance replaces the lost income": with a national ceiling
    of EUR 400 a week under Art. 8(3)(b), an allowance of EUR 400 is deemed sufficient for a
    woman whose average weekly profit was EUR 1 000. -/
theorem sufficient_below_lost_income :
    (({ averageLoss := some 100000, averageLossCeiling := some 40000 } : Benchmarks).sufficient
      40000 = true) ∧ 40000 < 100000 := by decide

/-- Counterexample to "Art. 8 requires a mandatory scheme": a voluntary scheme (Art. 8(2)) can
    comply, although a woman who did not join receives nothing. -/
theorem voluntary_scheme_complies :
    (MaternityScheme.compliant
      { basis := .voluntary, weeks := 14, weeklyAllowance := 30000 }
      { healthAllowance := some 30000 }) = true := by decide

/-- Art. 8(4): where services are an alternative to the allowance, services alone can satisfy
    Art. 8(1). -/
theorem services_alternative :
    (MaternityScheme.compliantSelfEmployed
      { basis := .mandatory, weeks := 16, weeklyAllowance := 0, weeklyServices := 35000,
        servicesRole := .alternative }
      { healthAllowance := some 30000 }) = true := by decide

/-! ## Arts. 9 and 10: defence of rights and compensation -/

/-- Who brings or joins proceedings. -/
inductive Claimant where
  /-- Art. 9(1): a person who considers they have sustained loss or damage from a failure to
      apply the principle of equal treatment to them. -/
  | victim
  /-- Art. 9(2): an association, organisation or other legal entity with a legitimate interest
      under national criteria, acting on behalf or in support of the complainant. -/
  | association (legitimateInterest complainantApproves : Bool)
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): standing in judicial or administrative proceedings. The end of the
    relationship in which the discrimination occurred is irrelevant (Art. 9(1)); national time
    limits apply (Art. 9(3)): `withinNationalTimeLimit`. -/
def hasStanding (c : Claimant) (_relationshipEnded : Bool) (withinNationalTimeLimit : Bool) :
    Bool :=
  withinNationalTimeLimit &&
    match c with
    | .victim => true
    | .association interest approves => interest && approves

/-- Art. 9(1): the end of the relationship does not remove standing. -/
theorem standing_after_relationship (c : Claimant) (t : Bool) :
    hasStanding c true t = hasStanding c false t := rfl

/-- Art. 9(2): an association cannot act without the complainant's approval. -/
theorem association_needs_approval (i t : Bool) :
    hasStanding (.association i false) false t = false := by
  cases i <;> cases t <;> rfl

/-- National compensation rules. -/
structure CompensationRule where
  realAndEffective : Bool
  dissuasive : Bool
  proportionate : Bool
  /-- A prior upper limit in cents, if any. -/
  priorCap : Option Nat
  deriving DecidableEq, Repr

/-- Art. 10: real and effective compensation or reparation, dissuasive and proportionate, not
    limited by a prior upper limit. -/
def CompensationRule.compliant (r : CompensationRule) : Bool :=
  r.realAndEffective && r.dissuasive && r.proportionate && r.priorCap.isNone

/-- Art. 10: any prior upper limit, however high, breaches the Directive. -/
theorem compensation_cap_never (r : CompensationRule) (n : Nat) (h : r.priorCap = some n) :
    r.compliant = false := by
  simp [CompensationRule.compliant, h]

/-! ## Art. 14: level of protection -/

/-- Art. 14: national provisions may be more favourable, and implementing the Directive may not
    reduce the existing level of protection. Levels are on one ordinal scale. -/
def nonRegression (levelBefore levelAfter : Nat) : Bool := decide (levelBefore ≤ levelAfter)

/-- Art. 14 with Art. 8(1): a national scheme above 14 weeks may not be cut to 14 weeks on the
    occasion of implementing the Directive, although 14 weeks would comply on its own. -/
theorem no_cut_to_minimum : nonRegression 16 14 = false := by decide

/-! ## Arts. 15 to 18: dates -/

/-- Art. 18 with the publication date (OJ L 180, 15.7.2010). -/
def publication : Date := ⟨2010, 7, 15⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 16(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2012, 8, 5⟩

/-- Art. 16(2): extended deadline. -/
def extendedDeadline : Date := ⟨2014, 8, 5⟩

/-- Art. 17: Directive 86/613/EEC is repealed with effect from 5 August 2012. -/
def repeal86_613 : Date := ⟨2012, 8, 5⟩

/-- Art. 15(1): Member States' information to the Commission. -/
def memberStateInformation : Date := ⟨2015, 8, 5⟩

/-- Art. 15(1): Commission summary report. -/
def commissionReport : Date := ⟨2016, 8, 5⟩

/-- Obligations distinguished by Art. 16(2). -/
inductive Obligation where
  /-- Arts. 4 to 6, 9, 10 and the rest of the Directive. -/
  | general
  /-- Art. 7: social protection of Art. 2(b) spouses and life partners. -/
  | art7
  /-- Art. 8 for female self-employed workers. -/
  | art8SelfEmployed
  /-- Art. 8 for the female spouses and life partners of Art. 2(b). -/
  | art8Spouses
  deriving DecidableEq, Repr

/-- Art. 16(2) covers this obligation. -/
def Obligation.extendable : Obligation → Bool
  | .art7 | .art8Spouses => true
  | _ => false

/-- Arts. 16(1) and 16(2): the deadline for an obligation, given whether the Member State
    relied on the extension for particular difficulties. -/
def deadline (o : Obligation) (extensionUsed : Bool) : Date :=
  if extensionUsed && o.extendable then extendedDeadline else transpositionDeadline

/-- Art. 18: the Directive entered into force on 4 August 2010. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 8, 4⟩ := by decide

/-- Arts. 15 to 18: the dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < extendedDeadline ∧
      extendedDeadline < memberStateInformation ∧ memberStateInformation < commissionReport :=
  by decide

/-- Art. 17 and Art. 16(1): the old Directive is repealed on the transposition date. -/
theorem repeal_on_deadline : repeal86_613 = transpositionDeadline := rfl

/-- Art. 16(2): the extension never reaches self-employed women's maternity allowance or the
    general prohibition. -/
theorem extension_scope (b : Bool) :
    deadline .art8SelfEmployed b = transpositionDeadline ∧
      deadline .general b = transpositionDeadline := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- Art. 16(2): the extended deadline is never earlier than the ordinary one. -/
theorem deadline_ge (o : Obligation) (b : Bool) : transpositionDeadline ≤ deadline o b := by
  unfold deadline
  split
  · show transpositionDeadline.toDays ≤ extendedDeadline.toDays
    decide
  · show transpositionDeadline.toDays ≤ transpositionDeadline.toDays
    exact Nat.le_refl _

/-- Which rules govern the bodies for the promotion of equal treatment. -/
inductive EqualityBodyRegime where
  /-- The former Art. 11 of Directive 2010/41/EU. -/
  | formerArt11
  /-- Directive (EU) 2024/1500 (its Art. 23 applies from 19 June 2026). -/
  | dir2024_1500
  deriving DecidableEq, Repr

/-- Date from which Art. 23 of Directive 2024/1500 applies (its Art. 25). -/
def equalityBodiesSwitch : Date := ⟨2026, 6, 19⟩

/-- The regime of equality bodies on a date. -/
def equalityBodyRegime (d : Date) : EqualityBodyRegime :=
  if equalityBodiesSwitch ≤ d then .dir2024_1500 else .formerArt11

/-! ## Arts. 12, 13 and 19 -/

/-- Arts. 12 and 13: the general duties of a Member State. -/
structure GeneralDuties where
  /-- Art. 12: equality between men and women is actively taken into account when formulating
      and implementing laws, regulations, administrative provisions, policies and activities in
      the areas of the Directive. -/
  genderMainstreaming : Bool
  /-- Art. 13: the provisions adopted under the Directive, with the relevant provisions already
      in force, are brought by all appropriate means to the attention of the persons concerned
      throughout the territory. -/
  informationDisseminated : Bool
  deriving Repr

/-- Arts. 12 and 13: both duties are met. -/
def GeneralDuties.met (g : GeneralDuties) : Bool := g.genderMainstreaming && g.informationDisseminated

/-- Art. 19: the Directive is addressed to the Member States; persons are bound only through the
    national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Social.SelfEmployedEquality
