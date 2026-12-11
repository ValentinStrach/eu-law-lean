import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Equal treatment of men and women in statutory social security: Directive 79/7/EEC

## Legal status at 11 December 2026

* Council Directive 79/7/EEC of 19 December 1978 on the progressive implementation of the
  principle of equal treatment for men and women in matters of social security, OJ L 6,
  10.1.1979, p. 24, ELI <http://data.europa.eu/eli/dir/1979/7/oj>.
* Text used: the original text 31979L0007 retrieved from CELLAR. CELLAR records no consolidated
  version and no amending act; the only act linked to it is a 1987 Commission proposal to amend
  it (COM(87) 494, CELEX 51987PC0494); CELLAR records no adopted amending act, and the
  proposal is not modelled. CELLAR gives the date of notification as 22 December 1978 and the Directive as in force.
* Case law read from CELLAR for this module: C-9/91 Equal Opportunities Commission (scope of
  Art. 7(1)(a)), C-102/88 Ruzius-Wilbrink (indirect discrimination against part-time workers,
  Art. 4(1), and the remedy), Case 71/85 Netherlands v FNV (Art. 4(1) relied on from
  23 December 1984; same rules as the favoured group as the only valid point of reference).

## As modelled

* Art. 1: purpose, the progressive implementation of the principle of equal treatment (context).
* Art. 2: personal scope, the working population (employed and self-employed persons, persons
  whose activity is interrupted by illness, accident or involuntary unemployment, persons seeking
  employment) and retired or invalided workers and self-employed persons.
* Art. 3: material scope, statutory schemes against sickness, invalidity, old age, accidents at
  work and occupational diseases, and unemployment (Art. 3(1)(a)), social assistance in so far as
  it supplements or replaces them (Art. 3(1)(b)); survivors' benefits and family benefits are
  excluded, except family benefits granted as increases of benefits for the Art. 3(1)(a) risks
  (Art. 3(2)); occupational schemes are left to later acts (Art. 3(3)).
* Art. 4(1): no discrimination whatsoever on ground of sex, directly or indirectly (in particular
  by reference to marital or family status), as concerns scope and access, contributions, and
  the calculation, duration and retention of benefits; Art. 4(2): protection of women on the
  grounds of maternity is unaffected.
* Art. 5: abolition of contrary national provisions; Art. 6: judicial process, possibly after
  recourse to other competent authorities.
* Art. 7(1): the matters a Member State may exclude, points (a) to (e); Art. 7(2): periodic
  examination of the exclusions kept.
* Art. 8(1): transposition within six years of notification; Art. 8(2): communication of texts
  and of the reasons for maintaining Art. 7(1) exclusions. Art. 9: information for the
  Commission's report within seven years of notification.

Art. 1 (purpose) and Art. 10 (addressees) are recorded at the end of the module.

## Assumptions

* Facts that need evaluation are inputs: the person's status (Art. 2), the type of scheme
  (Art. 3), whether a measure protects women on the grounds of maternity (Art. 4(2)), whether a
  difference is "necessarily linked" to a different pensionable age (C-9/91), and whether a
  justification rests on objective factors unrelated to any discrimination on grounds of sex
  (C-102/88, paragraph 17).
* Direct discrimination (Art. 4(1), "no discrimination whatsoever") admits no justification. The
  only ways a sex-based difference within Arts. 2 and 3 is lawful are Art. 4(2) and an Art. 7(1)
  exclusion kept by the Member State.
* Indirect discrimination (Art. 4(1)): C-102/88 asks whether the measure "affects a much larger
  number of women than of men". The statistical disparity is either an input (a finding of the
  national court) or computed from four figures: persons of each sex disadvantaged by the measure
  and persons of each sex covered by the scheme. Two readings are offered and chosen by a
  parameter: `counts` (the number of disadvantaged persons of one sex is at least `factorBp`
  basis points of the number of the other sex, the wording of C-102/88) and `proportions` (the
  share of one sex that is disadvantaged is at least `factorBp` basis points of the share of the
  other sex). "Much larger" has no figure in the text or the case law read: `factorBp` is a
  parameter, above 10000. `counts_proportions_diverge` shows the readings differ when the scheme
  covers many more persons of one sex. The Directive protects both sexes (C-9/91 was brought on
  behalf of men), so the disparity test runs for either sex.
* Art. 7(1)(a), as read in C-9/91: the exclusion covers the determination of pensionable age for
  old-age and retirement pensions and the forms of discrimination necessarily linked to a
  difference in pensionable age (such as longer contribution periods for men). A linked
  difference is covered only where the Member State actually keeps different pensionable ages.
* Art. 7(1)(c) and (d) name the "wife": the same rule in favour of a husband is not covered.
  Art. 7(1)(c) covers old-age and invalidity entitlements; Art. 7(1)(d) covers long-term
  invalidity, old-age, accidents at work and occupational disease benefits, not sickness or
  unemployment benefits. Art. 7(1)(e) covers only options exercised before the adoption of the
  Directive (19 December 1978).
* Art. 7(2): the text sets no interval and does not say that an exclusion lapses if it is not
  examined; C-9/91 (paragraph 14) notes the absence of any precise time limit for maintaining
  the derogations. The examination and the Art. 8(2) communication are modelled as separate
  duties; failing them does not remove the exclusion.
* Art. 8(1) and Art. 9: the deadlines are anchored on the sources read: 23 December 1984 for
  Art. 8(1) (Case 71/85, paragraphs 1 and 15, "the date on which the Directive should have been
  transposed", and CELLAR's transposition date) and 23 December 1985 for Art. 9 (CELLAR's
  deadline field only). Alternative reading: counting six and seven years from the notification
  date CELLAR gives (22 December 1978) under Art. 3(2)(c) of Regulation 1182/71 gives 22 December
  1984 and 22 December 1985, one day earlier (`computed_one_day_early`). The sources do not explain
  the difference. 23 December 1984 was a Sunday; the extension of Art. 3(4) of Regulation 1182/71
  is not applied, since the Court uses 23 December 1984.
-/

namespace EuLaw.Social.EqualTreatmentSocialSecurity

open EuLaw.Time

/-- Art. 4(1): the sexes compared by the principle of equal treatment. -/
inductive Sex where
  | female | male
  deriving DecidableEq, Repr

/-- Art. 4(1): the other sex, the comparator. -/
def Sex.other : Sex → Sex
  | .female => .male
  | .male => .female

/-! ## Art. 2: personal scope -/

/-- Art. 2: causes of an interruption of activity. -/
inductive Interruption where
  | illness | accident | involuntaryUnemployment
  /-- Any other cause (for example giving up work by choice); not listed in Art. 2. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: the situation of the person affected by a rule. -/
inductive Status where
  /-- Art. 2: an employed member of the working population. -/
  | employed
  /-- Art. 2: a self-employed person. -/
  | selfEmployed
  /-- Art. 2: a worker or self-employed person whose activity is interrupted. -/
  | interrupted (cause : Interruption)
  /-- Art. 2: a person seeking employment. -/
  | seekingEmployment
  /-- Art. 2: a retired worker or self-employed person. -/
  | retired
  /-- Art. 2: an invalided worker or self-employed person. -/
  | invalided
  /-- Outside Art. 2: never in, or left, the working population for another reason. -/
  | outsideWorkingPopulation
  deriving DecidableEq, Repr

/-- Art. 2: the person is within the personal scope. -/
def Status.inScope : Status → Bool
  | .interrupted c => c != .other
  | .outsideWorkingPopulation => false
  | _ => true

/-- Art. 2: an interruption for a cause the article does not list takes the person out of the
    working population. -/
theorem interrupted_other_out : (Status.interrupted .other).inScope = false := by decide

/-! ## Art. 3: material scope -/

/-- Art. 3(1)(a): the risks covered by statutory schemes. -/
inductive Risk where
  | sickness | invalidity | oldAge
  /-- Accidents at work and occupational diseases. -/
  | accidentsAtWork
  | unemployment
  deriving DecidableEq, Repr

/-- Art. 3: the kind of scheme or provision concerned. -/
inductive Scheme where
  /-- Art. 3(1)(a): a statutory scheme protecting against a risk. -/
  | statutory (risk : Risk)
  /-- Art. 3(1)(b): social assistance; `supplementsOrReplaces` an Art. 3(1)(a) scheme. -/
  | socialAssistance (supplementsOrReplaces : Bool)
  /-- Art. 3(2): provisions concerning survivors' benefits. -/
  | survivors
  /-- Art. 3(2): family benefits; `increaseOf` is the Art. 3(1)(a) risk whose benefit the family
      benefit increases, if it is granted by way of such an increase. -/
  | family (increaseOf : Option Risk)
  /-- Art. 3(3): occupational schemes, left to later Council provisions. -/
  | occupational
  deriving DecidableEq, Repr

/-- Art. 3: the scheme is within the material scope. -/
def Scheme.inScope : Scheme → Bool
  | .statutory _ => true
  | .socialAssistance b => b
  | .survivors => false
  | .family increaseOf => increaseOf.isSome
  | .occupational => false

/-- Art. 3(2): family benefits are out, but not when granted as increases of an Art. 3(1)(a)
    benefit. -/
theorem family_increase_in (r : Risk) :
    (Scheme.family none).inScope = false ∧ (Scheme.family (some r)).inScope = true :=
  ⟨rfl, rfl⟩

/-- Art. 3(1)(b): social assistance standing on its own is out of scope. -/
theorem standalone_assistance_out : (Scheme.socialAssistance false).inScope = false := rfl

/-! ## Art. 4(1): discrimination -/

/-- Art. 4(1): the matters the principle "in particular" concerns (the list is not
    exhaustive; the aspect is recorded but does not change the result). -/
inductive Aspect where
  /-- Art. 4(1), first indent: scope of the schemes and conditions of access. -/
  | scopeAndAccess
  /-- Art. 4(1), second indent: obligation to contribute and calculation of contributions. -/
  | contributions
  /-- Art. 4(1), third indent: calculation of benefits, including increases for a spouse and
      dependants. -/
  | benefitCalculation
  /-- Art. 4(1), third indent: duration and retention of entitlement. -/
  | durationAndRetention
  /-- Any other matter within the schemes. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1), indirect discrimination (C-102/88): the reading of "a much larger number of women
    than of men". -/
inductive Reading where
  /-- Absolute numbers of disadvantaged persons of each sex (the wording of C-102/88). -/
  | counts
  /-- Shares of each sex, within the scheme, that are disadvantaged. -/
  | proportions
  deriving DecidableEq, Repr

/-- Art. 4(1) and C-102/88: parameters of the computed disparity test. `factorBp` is how much
    larger, in basis points, the figure for the disadvantaged sex must be (above 10000). -/
structure Params where
  reading : Reading
  factorBp : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1) and C-102/88: figures for a provision. -/
structure Figures where
  /-- Women disadvantaged by the provision. -/
  affectedWomen : Nat
  /-- Women covered by the scheme. -/
  totalWomen : Nat
  /-- Men disadvantaged by the provision. -/
  affectedMen : Nat
  /-- Men covered by the scheme. -/
  totalMen : Nat
  deriving DecidableEq, Repr

/-- Helper (Art. 4(1)): persons of a sex disadvantaged. -/
def Figures.affected (f : Figures) : Sex → Nat
  | .female => f.affectedWomen
  | .male => f.affectedMen

/-- Helper (Art. 4(1)): persons of a sex covered by the scheme. -/
def Figures.total (f : Figures) : Sex → Nat
  | .female => f.totalWomen
  | .male => f.totalMen

/-- Art. 4(1) and C-102/88: the provision affects a much larger number (or share) of persons of
    sex `s` than of the other sex, under the chosen reading. -/
def Figures.muchLarger (p : Params) (f : Figures) (s : Sex) : Bool :=
  let a := f.affected s
  let b := f.affected s.other
  match p.reading with
  | .counts => decide (a > b) && decide (a * 10000 ≥ p.factorBp * b)
  | .proportions =>
    let x := a * f.total s.other
    let y := b * f.total s
    decide (x > y) && decide (x * 10000 ≥ p.factorBp * y)

/-- Art. 4(1): how the disparity is established. -/
inductive Disparity where
  /-- A finding of the national court, for the sex it names. -/
  | found (s : Sex)
  /-- No disparity found. -/
  | none
  /-- Computed from figures. -/
  | figures (f : Figures)
  deriving DecidableEq, Repr

/-- Art. 4(1): the provision puts persons of one sex (either) at a particular disadvantage. -/
def Disparity.holds (p : Params) : Disparity → Bool
  | .found _ => true
  | .none => false
  | .figures f => f.muchLarger p .female || f.muchLarger p .male

/-- C-102/88, paragraph 17: justification by objective factors unrelated to any discrimination
    on grounds of sex. -/
structure Justification where
  objectiveFactors : Bool
  unrelatedToSex : Bool
  deriving DecidableEq, Repr

/-- C-102/88: the justification holds. -/
def Justification.holds (j : Justification) : Bool := j.objectiveFactors && j.unrelatedToSex

/-- C-102/88: no justification put forward. -/
def Justification.none : Justification := ⟨false, false⟩

/-- Art. 4(1): how a provision treats men and women. -/
inductive Treatment where
  /-- The same rule for both sexes with no disparate effect alleged. -/
  | neutral
  /-- Art. 4(1): a difference on ground of sex (direct discrimination). -/
  | direct
  /-- Art. 4(1): an apparently neutral criterion (for example marital or family status, or
      part-time work) with a disparate effect, and the justification put forward. -/
  | indirect (d : Disparity) (j : Justification)
  deriving DecidableEq, Repr

/-- Art. 4(1): the treatment is discrimination on ground of sex, exceptions aside. Direct
    discrimination admits no justification. -/
def Treatment.discriminatory (p : Params) : Treatment → Bool
  | .neutral => false
  | .direct => true
  | .indirect d j => d.holds p && !j.holds

/-! ## Art. 7(1): exclusions -/

/-- Art. 7(1): the points under which a Member State may exclude matters. -/
inductive Exclusion where
  /-- Art. 7(1)(a): pensionable age and its consequences. -/
  | a
  /-- Art. 7(1)(b): advantages for persons who have brought up children. -/
  | b
  /-- Art. 7(1)(c): entitlements derived from those of a wife. -/
  | c
  /-- Art. 7(1)(d): increases for a dependent wife. -/
  | d
  /-- Art. 7(1)(e): consequences of a pre-Directive right of option. -/
  | e
  deriving DecidableEq, Repr

/-- Art. 7(1): what a sex-based difference concerns. -/
inductive Matter where
  /-- Art. 7(1)(a): the determination of pensionable age for old-age and retirement pensions. -/
  | pensionableAge
  /-- Art. 7(1)(a) and C-9/91: a consequence of pensionable age, for other benefits or for
      contribution periods; `necessarilyLinked` to the difference in pensionable age. -/
  | linkedToPensionableAge (necessarilyLinked : Bool)
  /-- Art. 7(1)(b): old-age advantages for persons who brought up children, or entitlements
      acquired after interruptions to bring up children. -/
  | childRearing
  /-- Art. 7(1)(c): old-age or invalidity entitlement derived from the entitlement of a spouse of
      sex `spouse`, for a benefit against `risk`. -/
  | derivedEntitlement (spouse : Sex) (risk : Risk)
  /-- Art. 7(1)(d): an increase of a benefit against `risk` for a dependent spouse of sex
      `spouse`; `longTerm` for invalidity. -/
  | dependantIncrease (spouse : Sex) (risk : Risk) (longTerm : Bool)
  /-- Art. 7(1)(e): consequences of a right of option not to acquire rights or incur
      obligations under a statutory scheme. -/
  | option (exercisedBeforeAdoption : Bool)
  /-- Any other matter. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 7(1) and 7(2): the national position on exclusions. -/
structure MemberState where
  /-- Art. 7(1): the points the Member State has kept. -/
  kept : List Exclusion
  /-- Art. 7(1)(a): different pensionable ages for men and women are kept. -/
  differentPensionableAges : Bool
  /-- Art. 7(2): the kept matters are periodically examined. -/
  periodicallyExamined : Bool := true
  /-- Art. 8(2): the reasons for maintaining them are communicated to the Commission. -/
  reasonsCommunicated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(1): the point that can cover a matter, if any. -/
def Matter.point (ms : MemberState) : Matter → Option Exclusion
  | .pensionableAge => some .a
  | .linkedToPensionableAge linked =>
    if linked && ms.differentPensionableAges then some .a else none
  | .childRearing => some .b
  | .derivedEntitlement .female .oldAge | .derivedEntitlement .female .invalidity => some .c
  | .derivedEntitlement _ _ => none
  | .dependantIncrease .female .oldAge _ | .dependantIncrease .female .accidentsAtWork _ =>
    some .d
  | .dependantIncrease .female .invalidity longTerm => if longTerm then some .d else none
  | .dependantIncrease _ _ _ => none
  | .option before => if before then some .e else none
  | .other => none

/-- Art. 7(1): the matter is excluded because the Member State keeps the point covering it. -/
def MemberState.excluded (ms : MemberState) (m : Matter) : Bool :=
  match m.point ms with
  | some x => ms.kept.contains x
  | none => false

/-- Art. 7(1)(a) as read in C-9/91: the exclusion covers only the determination of pensionable
    age and the discrimination necessarily linked to a difference in pensionable age that the
    Member State keeps. -/
theorem art7a_only (ms : MemberState) (m : Matter) :
    m.point ms = some .a ↔
      (m = .pensionableAge ∨
        (m = .linkedToPensionableAge true ∧ ms.differentPensionableAges = true)) := by
  cases m with
  | pensionableAge => simp [Matter.point]
  | linkedToPensionableAge l =>
    cases l <;> cases h : ms.differentPensionableAges <;> simp [Matter.point, h]
  | childRearing => simp [Matter.point]
  | derivedEntitlement s r => cases s <;> cases r <;> simp [Matter.point]
  | dependantIncrease s r t =>
    cases s <;> cases r <;> cases t <;> simp [Matter.point]
  | option b => cases b <;> simp [Matter.point]
  | other => simp [Matter.point]

/-- C-9/91: a consequence not necessarily linked to pensionable age is never excluded under
    Art. 7(1). -/
theorem unlinked_not_excluded (ms : MemberState) :
    ms.excluded (.linkedToPensionableAge false) = false := by
  simp [MemberState.excluded, Matter.point]

/-- C-9/91: with equal pensionable ages there is nothing for a linked difference to follow, so
    Art. 7(1)(a) does not cover it even if kept. -/
theorem linked_needs_different_ages (ms : MemberState) (h : ms.differentPensionableAges = false) :
    ms.excluded (.linkedToPensionableAge true) = false := by
  simp [MemberState.excluded, Matter.point, h]

/-- Art. 7(1)(c) and (d): the points name the wife; the same rule for a husband is not
    covered. -/
theorem husband_not_covered (ms : MemberState) (r : Risk) (t : Bool) :
    ms.excluded (.derivedEntitlement .male r) = false ∧
      ms.excluded (.dependantIncrease .male r t) = false := by
  cases r <;> cases t <;> simp [MemberState.excluded, Matter.point]

/-- Art. 7(1)(d): increases of sickness or unemployment benefits, or of short-term invalidity
    benefits, for a dependent wife are not covered. -/
theorem art7d_limits (ms : MemberState) (t : Bool) :
    ms.excluded (.dependantIncrease .female .sickness t) = false ∧
      ms.excluded (.dependantIncrease .female .unemployment t) = false ∧
      ms.excluded (.dependantIncrease .female .invalidity false) = false := by
  cases t <;> simp [MemberState.excluded, Matter.point]

/-- Art. 7(1)(e): an option exercised after the adoption of the Directive is not covered. -/
theorem late_option_not_covered (ms : MemberState) : ms.excluded (.option false) = false := by
  simp [MemberState.excluded, Matter.point]

/-- Art. 7(1): an exclusion the Member State has not kept covers nothing. -/
theorem not_kept (ms : MemberState) (m : Matter) (x : Exclusion) (hp : m.point ms = some x)
    (hk : ms.kept.contains x = false) : ms.excluded m = false := by
  unfold MemberState.excluded
  rw [hp]
  exact hk

/-- Art. 7(2) and Art. 8(2), with C-9/91 paragraph 14: the review and communication duties are
    separate; an exclusion has no time limit and does not lapse when they are not met. -/
theorem exclusion_survives_missed_review (ms : MemberState) (m : Matter) :
    ms.excluded m =
      ({ ms with periodicallyExamined := false, reasonsCommunicated := false } : MemberState).excluded
        m := by
  cases m <;> rfl

/-- Art. 7(2) and Art. 8(2): the duties attached to the exclusions kept (vacuous when none). -/
def MemberState.reviewDutiesMet (ms : MemberState) : Bool :=
  ms.kept.isEmpty || (ms.periodicallyExamined && ms.reasonsCommunicated)

/-! ## Arts. 4 and 5: compliance of a national rule -/

/-- Arts. 2 to 4 and 7: a national rule as applied to a person. -/
structure Rule where
  /-- Art. 2: the person affected. -/
  person : Status
  /-- Art. 3: the scheme. -/
  scheme : Scheme
  /-- Art. 4(1): what the rule concerns. -/
  aspect : Aspect := .other
  /-- Art. 4(1): its treatment of men and women. -/
  treatment : Treatment
  /-- Art. 4(2): a provision protecting women on the grounds of maternity. -/
  maternityProtection : Bool := false
  /-- Art. 7(1): what a difference concerns. -/
  matter : Matter := .other
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: the Directive applies to the rule. -/
def Rule.inScope (r : Rule) : Bool := r.person.inScope && r.scheme.inScope

/-- Art. 4: the rule complies with the principle of equal treatment: out of scope, protection
    of maternity (Art. 4(2)), an Art. 7(1) exclusion kept, or not discriminatory. -/
def Rule.compliant (ms : MemberState) (p : Params) (r : Rule) : Bool :=
  !r.inScope || r.maternityProtection || ms.excluded r.matter ||
    !r.treatment.discriminatory p

/-- Art. 5: the Member State must abolish a non-compliant provision. -/
def Rule.mustAbolish (ms : MemberState) (p : Params) (r : Rule) : Bool := !r.compliant ms p

/-- Art. 4(1): a rule that differs by sex, within Arts. 2 and 3, that is not maternity
    protection (Art. 4(2)) and not covered by an Art. 7(1) exclusion kept, is never compliant,
    whatever the parameters (no justification is available). -/
theorem direct_outside_art7_never_compliant (ms : MemberState) (p : Params) (r : Rule)
    (hs : r.inScope = true) (ht : r.treatment = .direct) (hm : r.maternityProtection = false)
    (he : ms.excluded r.matter = false) : r.compliant ms p = false := by
  simp [Rule.compliant, hs, ht, hm, he, Treatment.discriminatory]

/-- Art. 4(1): the contrapositive form; a compliant rule that differs by sex is out of scope,
    maternity protection, or excluded under Art. 7(1). -/
theorem compliant_direct_exception (ms : MemberState) (p : Params) (r : Rule)
    (ht : r.treatment = .direct) (hc : r.compliant ms p = true) :
    r.inScope = false ∨ r.maternityProtection = true ∨ ms.excluded r.matter = true := by
  unfold Rule.compliant at hc
  rw [ht] at hc
  cases h1 : r.inScope <;> cases h2 : r.maternityProtection <;>
    cases h3 : ms.excluded r.matter <;> simp_all [Treatment.discriminatory]

/-- Art. 4(1) and C-102/88: a justified indirect difference is never discrimination. -/
theorem justified_indirect_compliant (ms : MemberState) (p : Params) (r : Rule) (d : Disparity)
    (j : Justification) (ht : r.treatment = .indirect d j) (hj : j.holds = true) :
    r.compliant ms p = true := by
  simp [Rule.compliant, ht, Treatment.discriminatory, hj]

/-- Art. 4(2): protection of women on the grounds of maternity is always compliant. -/
theorem maternity_compliant (ms : MemberState) (p : Params) (r : Rule)
    (h : r.maternityProtection = true) : r.compliant ms p = true := by
  simp [Rule.compliant, h]

/-- Art. 3(2): a sex-based rule on survivors' benefits is outside the Directive, so the
    Directive does not condemn it (the natural property "every sex-based rule breaches the
    Directive" fails). -/
theorem survivors_outside (ms : MemberState) (p : Params) (st : Status) :
    ({ person := st, scheme := .survivors, treatment := .direct } : Rule).compliant ms p =
      true := by
  simp [Rule.compliant, Rule.inScope, Scheme.inScope]

/-- Art. 4(1): non-vacuity of `direct_outside_art7_never_compliant`: an unemployment benefit
    rule excluding married women (the facts of Case 71/85) is in scope and not excluded. -/
theorem married_women_rule_breaches :
    ({ person := .interrupted .involuntaryUnemployment, scheme := .statutory .unemployment,
       aspect := .scopeAndAccess, treatment := .direct } : Rule).compliant
      ⟨[.a, .b, .c, .d, .e], true, true, true⟩ ⟨.counts, 20000⟩ = false := by decide

/-- C-102/88, readings of Art. 4(1): the counts and proportions readings diverge. A scheme with
    9000 women and 1000 men in which 900 women and 100 men are disadvantaged: nine times more
    women than men (counts), but the same share of each sex (proportions). -/
theorem counts_proportions_diverge :
    Disparity.holds ⟨.counts, 20000⟩ (.figures ⟨900, 9000, 100, 1000⟩) = true ∧
      Disparity.holds ⟨.proportions, 20000⟩ (.figures ⟨900, 9000, 100, 1000⟩) = false := by
  decide

/-- Art. 4(1): the disparity test protects men as well as women. -/
theorem disparity_for_men :
    Disparity.holds ⟨.proportions, 20000⟩ (.figures ⟨10, 1000, 300, 1000⟩) = true := by decide

/-- C-102/88: a higher threshold is harder to meet (monotonicity in `factorBp`, counts
    reading). -/
theorem counts_mono (f : Figures) (s : Sex) (k₁ k₂ : Nat) (hk : k₁ ≤ k₂)
    (h : f.muchLarger ⟨.counts, k₂⟩ s = true) : f.muchLarger ⟨.counts, k₁⟩ s = true := by
  simp [Figures.muchLarger] at h ⊢
  refine ⟨h.1, Nat.le_trans (Nat.mul_le_mul_right _ hk) h.2⟩

/-! ## Arts. 5 and 6: remedies -/

/-- Art. 6: national arrangements for claims. -/
structure Remedies where
  /-- A judicial process is available. -/
  judicialProcess : Bool
  /-- Prior recourse to other competent authorities is required. -/
  priorRecourse : Bool
  deriving DecidableEq, Repr

/-- Art. 6: claims can be pursued by judicial process, possibly after recourse to other
    competent authorities. -/
def Remedies.compliant (r : Remedies) : Bool := r.judicialProcess

/-- Art. 6: a prior administrative step is allowed. -/
theorem prior_recourse_allowed (j : Bool) :
    Remedies.compliant ⟨j, true⟩ = Remedies.compliant ⟨j, false⟩ := rfl

/-- C-102/88 (paragraphs 20 and 21) and Case 71/85: until the Directive is implemented correctly,
    the disadvantaged group is entitled to the rules applied to the other recipients; amounts in
    cents. -/
def amountOwed (discriminatory : Bool) (ownRuleAmount othersRuleAmount : Nat) : Nat :=
  if discriminatory then othersRuleAmount else ownRuleAmount

/-- C-102/88: where the rule is discriminatory, the amount owed is that under the rules of the
    other recipients. -/
theorem amountOwed_discriminatory (a b : Nat) : amountOwed true a b = b := rfl

/-! ## Arts. 8 and 9: dates -/

/-- Art. 8(1): notification of the Directive (CELLAR metadata: 22 December 1978). -/
def notification : Date := ⟨1978, 12, 22⟩

/-- Art. 8(1) and Case 71/85 (paragraphs 1 and 15): the transposition deadline, 23 December
    1984, also CELLAR's transposition date. -/
def transpositionDeadline : Date := ⟨1984, 12, 23⟩

/-- Art. 9: deadline for the information for the Commission's report, 23 December 1985
    (CELLAR's deadline field). -/
def reportInformationDeadline : Date := ⟨1985, 12, 23⟩

/-- Art. 8(1), alternative reading: last day of six years from the notification under
    Art. 3(2)(c) of Regulation 1182/71. -/
def computedTranspositionLastDay : Date :=
  Date.ofDays ((Reg1182_71.Period.years 6).lastDay notification)

/-- Art. 9, alternative reading: last day of seven years from the notification under
    Art. 3(2)(c) of Regulation 1182/71. -/
def computedReportLastDay : Date :=
  Date.ofDays ((Reg1182_71.Period.years 7).lastDay notification)

/-- Arts. 8(1) and 9: the computed reading lands one day before the anchored deadlines. -/
theorem computed_one_day_early :
    computedTranspositionLastDay.addDays 1 = transpositionDeadline ∧
      computedReportLastDay.addDays 1 = reportInformationDeadline := by decide

/-- Art. 8(1) and Case 71/85: 23 December 1984 was a Sunday, and the Court still uses it. -/
theorem transpositionDeadline_sunday : transpositionDeadline.weekday = .sunday := by decide

/-- Arts. 8 and 9: the report information falls due after transposition. -/
theorem dates_in_order : notification < transpositionDeadline ∧
    transpositionDeadline < reportInformationDeadline := by decide

/-- Art. 8(1) with Case 71/85: Art. 4(1) can be relied on against a contrary national provision
    as from 23 December 1984. -/
def directlyApplicable (d : Date) : Bool := decide (transpositionDeadline ≤ d)

/-! ## Arts. 1 and 10: purpose and addressees -/

/-- Art. 1: the principle of equal treatment for men and women ("the principle of equal
    treatment") is implemented progressively in social security and the other elements of
    social protection of Art. 3: a scheme is a field of the principle exactly when Art. 3 brings
    it within scope. -/
def principleField (s : Scheme) : Bool := s.inScope

/-- Art. 1: the field of the principle is that of Art. 3, nothing wider. -/
theorem principleField_eq_scope (s : Scheme) : principleField s = s.inScope := rfl

/-- Art. 1, "progressive implementation": the Directive does not complete equal treatment in
    social protection; Art. 3(3) leaves occupational schemes to later acts, and Art. 7(1) lets
    Member States keep the exclusions listed. -/
def progressive : Bool := true

/-- Art. 10: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Social.EqualTreatmentSocialSecurity
