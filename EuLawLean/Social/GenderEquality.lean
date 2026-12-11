import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.EqualTreatment

/-!
# Equal treatment of men and women in employment: Directive 2006/54/EC (recast)

## Legal status at 11 December 2026

* Directive 2006/54/EC of the European Parliament and of the Council of 5 July 2006 on the
  implementation of the principle of equal opportunities and equal treatment of men and women
  in matters of employment and occupation (recast), OJ L 204, 26.7.2006, p. 23,
  ELI <http://data.europa.eu/eli/dir/2006/54/oj>.
* Text used: the consolidated version 02006L0054-20260619 retrieved from CELLAR. Its only
  amendment is Directive (EU) 2024/1500 on standards for equality bodies: by its Art. 23,
  Art. 20 of Directive 2006/54/EC (bodies for the promotion of equal treatment) is deleted and
  references to those bodies are construed as references to the equality bodies of Art. 2(1) of
  Directive 2024/1500; by its Art. 25, Art. 23 applies from 19 June 2026. The former Art. 20 is
  not modelled; `equalityBodyRegime` records which instrument governs on a date.
* Directive (EU) 2023/970 (pay transparency) does not amend Directive 2006/54/EC, but its
  Art. 26 makes its Chapter III (remedies and enforcement, Arts. 14 to 26) apply to proceedings
  concerning any right or obligation relating to the principle of equal pay of Art. 4 of
  Directive 2006/54/EC. Its transposition deadline is 7 June 2026 (Art. 34(1) of 2023/970). The
  model applies, for equal pay claims only, its Art. 16(4) (no prior upper limit), Art. 18(2)
  (burden shifted where transparency obligations were breached, through
  `EqualTreatment.payBurdenOnEmployer`), Art. 21(1) (limitation periods of at least three years)
  and Art. 25(1) (protection of workers supporting another person) from that date.
* Case law read from CELLAR for this module: Barber, C-262/88, judgment of 17 May 1990
  (operative part 3: equal pay is tested on each element of remuneration, not on a
  comprehensive assessment; operative part 5: temporal limitation, now Art. 12); Danfoss,
  Case 109/88, judgment of 17 October 1989 (operative part 1: a pay system totally lacking in
  transparency shifts the burden of proof to the employer where a female worker shows, for a
  relatively large number of employees, that the average pay for women is lower; operative
  part 2: criteria such as mobility and training may be justified by their importance for the
  specific tasks).

## As modelled

* Art. 1: purpose and the three fields; Art. 2(1)(a) to (d): direct and indirect
  discrimination, harassment, sexual harassment; Art. 2(1)(e): pay; Art. 2(1)(f): occupational
  social security schemes; Art. 2(2)(a) to (c): rejection of or submission to harassment,
  instruction to discriminate, less favourable treatment related to pregnancy or maternity leave.
* Art. 3: positive action; Art. 28(1): provisions protecting women as regards pregnancy and
  maternity.
* Art. 4: equal pay for the same work or work of equal value, element by element (Barber), and
  job classification systems.
* Arts. 5 to 13: occupational social security schemes: prohibition (Art. 5), personal scope
  (Art. 6), material scope (Art. 7), exclusions and the pension supplement (Art. 8), the list of
  discriminatory provisions with the actuarial and funding exceptions of points (h) and (j)
  (Art. 9(1)) and discretionary benefits (Art. 9(2)), self-employed schemes (Arts. 10 and 11),
  the temporal limitation after Barber (Art. 12), flexible pensionable age (Art. 13).
* Art. 14: the four fields and the genuine and determining occupational requirement of
  Art. 14(2); Arts. 15 and 16: return from maternity, paternity and adoption leave.
* Arts. 17 to 19: standing, compensation without a prior upper limit save the Art. 18
  exception, burden of proof with the carve-outs of Art. 19(3), (4)(b) and (5).
* Art. 23 (compliance), Art. 24 (victimisation), Art. 25 (penalties), Art. 27 (more favourable
  provisions, non-regression).
* Dates: Art. 10 (1 January 1993), Art. 11(c) (1 January 1999), Art. 12 (8 April 1976,
  17 May 1990, 1 January 1994), Arts. 25, 31(1) and (3), 32, 33, 34 and 35.

Not modelled: Arts. 21, 22, 26, 29 and 30 (social dialogue, dialogue with NGOs, prevention,
gender mainstreaming, dissemination), which contain duties to encourage or promote with no
content that can be checked case by case; Art. 31(2) (four-yearly reports on positive action)
and Art. 36 (addressees). The minimum paternity leave of Directive (EU) 2019/1158 is outside
this module (see `Social/WorkLifeBalance`).

## Assumptions

* Facts that need evaluation (comparability, equal value of work, particular disadvantage,
  legitimacy of an aim, appropriateness, necessity, proportionality, dignity) are inputs.
* Art. 4 and Art. 2(1)(a): direct discrimination on grounds of sex admits no justification. A
  pay difference produced by an apparently neutral criterion is indirect discrimination only if
  it puts one sex at a particular disadvantage and is not objectively justified (Art. 2(1)(b));
  a difference explained by factors unrelated to sex is therefore not "on grounds of sex". The
  "objective justification" of a pay difference is the Art. 2(1)(b) test (`EqualTreatment.Test`).
* Art. 4 is tested on each element of remuneration (Barber, operative part 3). Pay elements are
  given in the same order for the claimant and the comparator, in euro cents; an element missing
  at the end of the claimant's list is an element not received (0).
* Art. 3 (positive action) and Art. 28(1) (protection of women as regards pregnancy and
  maternity) can only take a difference of treatment (direct or indirect) out of the
  prohibition; they never excuse harassment, sexual harassment, treatment based on rejection of
  or submission to it, an instruction to discriminate, or less favourable treatment of a woman
  related to pregnancy or maternity leave.
* Art. 12(1): "periods of employment subsequent to 17 May 1990" with retroactive application
  "to that date" is read as covering service on or after 17 May 1990, consistently with Barber
  (operative part 5: no claim "with effect from a date prior to that of this judgment"). The
  same reading is used for "after" 8 April 1976. Proceedings or an equivalent claim must have
  been initiated strictly before the cutoff date, by the worker or those claiming under them.
* Art. 12(1), third sentence: for Member States that acceded between 8 April 1976 and
  17 May 1990, 8 April 1976 is replaced by the date Art. 141 EC became applicable there (an
  input). Art. 12(3) replaces 17 May 1990 by 1 January 1994 in the first sentence only, and
  Art. 12(4) replaces it in paragraphs 1 and 2; neither replaces 8 April 1976, so the model
  keeps 8 April 1976 as the floor of the proceedings exception for those States (literal
  reading; the alternative reading, that the floor is their own accession date, would only
  narrow the exception). Accession dates other than 1 January 1994 are inputs.
* Art. 12 concerns benefits of workers under occupational schemes; self-employed schemes are
  governed by Arts. 10 and 11.
* Art. 14(2) is a Member State option, limited to access to employment including the training
  leading to it; it can excuse only a direct difference of treatment, never harassment, an
  instruction to discriminate or less favourable treatment related to pregnancy or maternity
  leave.
* Directive 2023/970 is taken to apply to equal pay proceedings from its transposition deadline
  (7 June 2026), whatever the date of national transposition (late transposition does not
  postpone the Member State's obligation); whether national law applies it to pending
  proceedings is not modelled.
* The Danfoss presumption (case law, since 1989) is treated as a way of establishing facts from
  which discrimination may be presumed under Art. 19(1).
* Amounts are in euro cents.
-/

namespace EuLaw.Social.GenderEquality

open EuLaw.Time

/-! ## Art. 1: fields -/

/-- Art. 1, second paragraph: the fields in which the Directive implements equal treatment. -/
inductive Field where
  /-- Art. 1(a): access to employment, including promotion, and to vocational training. -/
  | access
  /-- Art. 1(b): working conditions, including pay. -/
  | workingConditions
  /-- Art. 1(c): occupational social security schemes. -/
  | occupationalSchemes
  deriving DecidableEq, Repr

/-- Art. 1 with Title II: the chapter of Title II that governs each field (Chapter 1, equal
    pay, is part of the working conditions field together with Chapter 3). -/
def Field.chapters : Field → List Nat
  | .access => [3]
  | .workingConditions => [1, 3]
  | .occupationalSchemes => [2]

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(a) to (d) and Art. 2(2): the conduct complained of. -/
inductive Conduct where
  /-- Art. 2(1)(a): less favourable treatment on grounds of sex than another is, has been or
      would be treated in a comparable situation. -/
  | direct (comparable lessFavourable : Bool)
  /-- Art. 2(1)(b): an apparently neutral provision, criterion or practice puts persons of one
      sex at a particular disadvantage; `justification` is the objective justification test. -/
  | indirect (particularDisadvantage : Bool) (justification : EqualTreatment.Test)
  /-- Art. 2(1)(c): unwanted conduct related to sex, violating dignity and creating an
      intimidating, hostile, degrading, humiliating or offensive environment. -/
  | harassment (unwanted violatesDignity hostileEnvironment : Bool)
  /-- Art. 2(1)(d): unwanted conduct of a sexual nature violating dignity; the hostile
      environment is "in particular", not a condition. -/
  | sexualHarassment (unwanted violatesDignity : Bool)
  /-- Art. 2(2)(a): less favourable treatment based on rejection of or submission to
      harassment or sexual harassment. -/
  | rejectionOrSubmission (lessFavourable : Bool)
  /-- Art. 2(2)(b): instruction to discriminate on grounds of sex. -/
  | instruction
  /-- Art. 2(2)(c): less favourable treatment of a woman related to pregnancy or maternity
      leave within the meaning of Directive 92/85/EEC. No comparator is needed. -/
  | pregnancyOrMaternity (lessFavourable : Bool)
  deriving DecidableEq, Repr

/-- Arts. 2(1) and 2(2): the conduct is discrimination within the Directive. -/
def Conduct.discriminatory : Conduct → Bool
  | .direct comparable lessFavourable => comparable && lessFavourable
  | .indirect disadvantage justification => disadvantage && !justification.holds
  | .harassment unwanted dignity environment => unwanted && dignity && environment
  | .sexualHarassment unwanted dignity => unwanted && dignity
  | .rejectionOrSubmission lessFavourable => lessFavourable
  | .instruction => true
  | .pregnancyOrMaternity lessFavourable => lessFavourable

/-- Art. 2(1)(e): a consideration received by a worker. -/
structure Consideration where
  /-- In cash or in kind (the ordinary basic or minimum wage or any other consideration). -/
  inCashOrKind : Bool := true
  /-- Received directly or indirectly from the employer. -/
  fromEmployer : Bool
  /-- Received in respect of the worker's employment. -/
  inRespectOfEmployment : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(e): the consideration is pay. -/
def Consideration.isPay (c : Consideration) : Bool :=
  c.inCashOrKind && c.fromEmployer && c.inRespectOfEmployment

/-- Art. 2(1)(f) and Art. 7: what an occupational scheme covers. -/
inductive Risk where
  /-- Art. 7(1)(a)(i). -/
  | sickness
  /-- Art. 7(1)(a)(ii). -/
  | invalidity
  /-- Art. 7(1)(a)(iii): old age, including early retirement. -/
  | oldAge
  /-- Art. 7(1)(a)(iv): industrial accidents and occupational diseases. -/
  | industrialAccident
  /-- Art. 7(1)(a)(v). -/
  | unemployment
  deriving DecidableEq, Repr

/-- Art. 7: the coverage of a scheme. -/
inductive Coverage where
  /-- Art. 7(1)(a): protection against one of the listed risks. -/
  | risk (r : Risk)
  /-- Art. 7(1)(b): other social benefits (survivors' benefits, family allowances), covered if
      they are a consideration paid by the employer by reason of the employment. -/
  | otherBenefit (considerationByEmployer : Bool)
  /-- Art. 7(2): pension schemes for a particular category of workers such as public servants,
      covered if the benefits are paid by reason of the employment relationship with the
      public employer, even where the scheme forms part of a general statutory scheme. -/
  | publicServicePension (byReasonOfEmployment : Bool)
  deriving DecidableEq, Repr

/-- Art. 8(1): exclusions from the material scope. -/
inductive Exclusion where
  /-- Art. 8(1)(a): individual contracts for self-employed persons. -/
  | individualContractSelfEmployed
  /-- Art. 8(1)(b): single-member schemes for self-employed persons. -/
  | singleMemberSelfEmployed
  /-- Art. 8(1)(c): insurance contracts to which the employer is not a party, for workers. -/
  | insuranceEmployerNotParty
  /-- Art. 8(1)(d): optional provisions offered to participants individually for additional
      benefits or a choice of date or of benefits. -/
  | optionalIndividualProvision
  /-- Art. 8(1)(e): benefits financed by contributions paid by workers on a voluntary basis. -/
  | voluntaryWorkerContributions
  deriving DecidableEq, Repr

/-- Art. 2(1)(f), Arts. 7 and 8: a scheme or the provision of it at issue. -/
structure Scheme where
  /-- Art. 2(1)(f): governed by Directive 79/7/EEC (statutory social security). -/
  governedBy79_7 : Bool := false
  /-- Art. 2(1)(f): its purpose is to supplement or replace statutory benefits, for workers of
      an undertaking, group, sector or branch, compulsory or optional membership. -/
  supplementsOrReplacesStatutory : Bool := true
  coverage : Coverage
  /-- Art. 8(1): the exclusion that applies, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 2(1)(f): the scheme is an occupational social security scheme. -/
def Scheme.occupational (s : Scheme) : Bool :=
  !s.governedBy79_7 && s.supplementsOrReplacesStatutory

/-- Art. 7: the coverage falls within the material scope of Chapter 2. -/
def Coverage.inScope : Coverage → Bool
  | .risk _ => true
  | .otherBenefit c => c
  | .publicServicePension b => b

/-- Arts. 2(1)(f), 7 and 8(1): Chapter 2 applies to the scheme. -/
def Scheme.chapter2Applies (s : Scheme) : Bool :=
  s.occupational && s.coverage.inScope && s.exclusion.isNone

/-- Art. 6: persons to whom Chapter 2 applies. -/
inductive SchemePerson where
  /-- Art. 6: members of the working population, including the self-employed. -/
  | worker
  /-- Art. 6: self-employed persons. -/
  | selfEmployed
  /-- Art. 6: persons whose activity is interrupted by illness, maternity, accident or
      involuntary unemployment. -/
  | interrupted
  /-- Art. 6: persons seeking employment. -/
  | jobSeeker
  /-- Art. 6: retired and disabled workers. -/
  | retiredOrDisabled
  /-- Art. 6: those claiming under them. -/
  | claimingUnder
  /-- Anyone else, for example a person never in the working population. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6: personal scope of Chapter 2. -/
def SchemePerson.inScope : SchemePerson → Bool
  | .other => false
  | _ => true

/-! ## Art. 4: equal pay -/

/-- Art. 4 with Art. 2(1)(a) and (b): the cause of a pay difference. -/
inductive PayCause where
  /-- The difference rests on sex (direct discrimination, Art. 2(1)(a)). -/
  | sex
  /-- The difference results from an apparently neutral criterion (Art. 2(1)(b)), for example
      mobility or training (Danfoss, C-109/88, operative part 2). -/
  | neutralCriterion (particularDisadvantage : Bool) (justification : EqualTreatment.Test)
  deriving DecidableEq, Repr

/-- Art. 4: a claim comparing the pay of a worker with that of a comparator. -/
structure PayClaim where
  /-- Art. 4: the same work or work to which equal value is attributed. -/
  equalWork : Bool
  /-- The comparator is of the other sex. -/
  comparatorOtherSex : Bool := true
  /-- Elements of remuneration of the claimant, in cents, in a fixed order. -/
  claimant : List Nat
  /-- The same elements for the comparator. -/
  comparator : List Nat
  cause : PayCause
  deriving DecidableEq, Repr

/-- Helper for Art. 4 (Barber, C-262/88, operative part 3): some element of the claimant's
    remuneration is lower than the corresponding element of the comparator's. An element the
    claimant does not receive at all counts as 0. -/
def someElementLower : List Nat → List Nat → Bool
  | a :: as, b :: bs => decide (a < b) || someElementLower as bs
  | [], b :: bs => decide (0 < b) || someElementLower [] bs
  | _, [] => false

/-- Art. 4 with Art. 2(1)(b): the cause of the difference is discrimination on grounds of sex. -/
def PayCause.discriminatory : PayCause → Bool
  | .sex => true
  | .neutralCriterion d j => d && !j.holds

/-- Art. 4, first paragraph: direct or indirect discrimination on grounds of sex as regards an
    aspect or condition of remuneration, for the same work or work of equal value. -/
def PayClaim.breach (c : PayClaim) : Bool :=
  c.equalWork && c.comparatorOtherSex && someElementLower c.claimant c.comparator &&
    c.cause.discriminatory

/-- Art. 4: the difference is objectively justified (Art. 2(1)(b)): a neutral criterion whose
    aim is legitimate and whose means are appropriate and necessary. -/
def PayCause.objectivelyJustified : PayCause → Bool
  | .sex => false
  | .neutralCriterion _ j => j.holds

/-- Art. 4: pay that differs by sex for the same work or work of equal value, without an
    objective justification, breaches Art. 4. -/
theorem art4_breach_unjustified (c : PayClaim) (he : c.equalWork = true)
    (ho : c.comparatorOtherSex = true)
    (hl : someElementLower c.claimant c.comparator = true)
    (hd : c.cause = .sex ∨ ∃ j, c.cause = .neutralCriterion true j ∧ j.holds = false) :
    c.breach = true := by
  rcases hd with h | ⟨j, h, hj⟩
  · simp [PayClaim.breach, he, ho, hl, h, PayCause.discriminatory]
  · simp [PayClaim.breach, he, ho, hl, h, PayCause.discriminatory, hj]

/-- Art. 4 with Art. 2(1)(a): a difference resting on sex is never objectively justified, so
    it breaches Art. 4 whatever the aim put forward. -/
theorem art4_direct_never_justified (c : PayClaim) (he : c.equalWork = true)
    (ho : c.comparatorOtherSex = true)
    (hl : someElementLower c.claimant c.comparator = true) (h : c.cause = .sex) :
    c.breach = true ∧ c.cause.objectivelyJustified = false :=
  ⟨art4_breach_unjustified c he ho hl (Or.inl h), by simp [h, PayCause.objectivelyJustified]⟩

/-- Art. 4 with Art. 2(1)(b): an objectively justified criterion never breaches Art. 4. -/
theorem art4_justified_no_breach (c : PayClaim) (d : Bool) (j : EqualTreatment.Test)
    (h : c.cause = .neutralCriterion d j) (hj : j.holds = true) : c.breach = false := by
  simp [PayClaim.breach, h, PayCause.discriminatory, hj]

/-- Art. 4: without the same work or work of equal value there is no breach of Art. 4. -/
theorem art4_needs_equal_work (c : PayClaim) (h : c.equalWork = false) : c.breach = false := by
  simp [PayClaim.breach, h]

/-- Counterexample to "equal or higher total pay rules out a breach" (Barber, C-262/88,
    operative part 3: each element of remuneration is compared): the claimant earns more in
    total but less in one element, and Art. 4 is breached. -/
theorem art4_higher_total_still_breach :
    let c : PayClaim :=
      { equalWork := true, claimant := [300000, 50000], comparator := [280000, 60000],
        cause := .sex }
    c.breach = true ∧ c.comparator.foldl (· + ·) 0 < c.claimant.foldl (· + ·) 0 := by decide

/-- Art. 4, second paragraph: a job classification system used for determining pay. -/
structure JobClassification where
  /-- Based on the same criteria for both men and women. -/
  sameCriteria : Bool
  /-- Drawn up so as to exclude any discrimination on grounds of sex. -/
  excludesDiscrimination : Bool
  deriving DecidableEq, Repr

/-- Art. 4, second paragraph: the job classification system complies. -/
def JobClassification.compliant (j : JobClassification) : Bool :=
  j.sameCriteria && j.excludesDiscrimination

/-! ## Arts. 5 to 13: occupational social security schemes -/

/-- Art. 9(1): the points of the list of provisions contrary to equal treatment. -/
inductive Art9Point where
  /-- Art. 9(1)(a): persons who may participate. -/
  | a
  /-- Art. 9(1)(b): compulsory or optional participation. -/
  | b
  /-- Art. 9(1)(c): age of entry or minimum period of employment or membership. -/
  | c
  /-- Art. 9(1)(d): reimbursement of contributions on leaving without a deferred right. -/
  | d
  /-- Art. 9(1)(e): conditions for granting benefits, or restricting them to one sex. -/
  | e
  /-- Art. 9(1)(f): different retirement ages. -/
  | f
  /-- Art. 9(1)(g): suspending rights during paid maternity or family leave. -/
  | g
  /-- Art. 9(1)(h): different levels of benefit. -/
  | h
  /-- Art. 9(1)(i): different levels of workers' contributions. -/
  | i
  /-- Art. 9(1)(j): different levels of employers' contributions. -/
  | j
  /-- Art. 9(1)(k): guarantee or retention of deferred benefits on leaving. -/
  | k
  deriving DecidableEq, Repr

/-- Art. 9(1)(h) and (j): the type of scheme. -/
inductive SchemeType where
  /-- A defined-contribution scheme. -/
  | definedContribution
  /-- A funded defined-benefit scheme. -/
  | fundedDefinedBenefit
  /-- Any other scheme (for example unfunded defined-benefit). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(1): a provision of a scheme. -/
structure SchemeRule where
  point : Art9Point
  /-- The provision is based on sex, directly or indirectly. -/
  sexBased : Bool
  schemeType : SchemeType := .other
  /-- Art. 9(1)(h): the difference results from actuarial calculation factors differing by sex
      (for funded defined-benefit schemes, used when the funding is implemented). -/
  actuarialFactors : Bool := false
  /-- Art. 9(1)(j)(i): the aim is to equalise the final benefits or make them more nearly
      equal. -/
  aimEqualiseBenefits : Bool := false
  /-- Art. 9(1)(j)(ii): employers' contributions ensure the adequacy of the funds. -/
  adequacyOfFunds : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1)(h): the actuarial exception (defined-contribution, or funded defined-benefit). -/
def SchemeRule.exceptionH (r : SchemeRule) : Bool :=
  r.actuarialFactors && (r.schemeType == .definedContribution ||
    r.schemeType == .fundedDefinedBenefit)

/-- Art. 9(1)(j)(i) and (ii): the employers' contribution exceptions. -/
def SchemeRule.exceptionJ (r : SchemeRule) : Bool :=
  (r.schemeType == .definedContribution && r.aimEqualiseBenefits) ||
    (r.schemeType == .fundedDefinedBenefit && r.adequacyOfFunds)

/-- Art. 9(1): the exceptions available for the point; points (d) and (k) refer to points (h)
    and (j). -/
def SchemeRule.excepted (r : SchemeRule) : Bool :=
  match r.point with
  | .h => r.exceptionH
  | .j => r.exceptionJ
  | .d | .k => r.exceptionH || r.exceptionJ
  | _ => false

/-- Art. 9(1) with Art. 5: the provision is contrary to the principle of equal treatment. -/
def SchemeRule.contrary (r : SchemeRule) : Bool := r.sexBased && !r.excepted

/-- Art. 9(1)(i): different workers' contributions by sex are always contrary to equal
    treatment; no actuarial exception applies. -/
theorem workers_contributions_always_contrary (r : SchemeRule) (hp : r.point = .i)
    (hs : r.sexBased = true) : r.contrary = true := by
  simp [SchemeRule.contrary, SchemeRule.excepted, hp, hs]

/-- Counterexample to "actuarial factors justify any difference": in a defined-contribution
    scheme they excuse different benefit levels (Art. 9(1)(h)) but not different workers'
    contributions (Art. 9(1)(i)). -/
theorem actuarial_benefits_not_contributions :
    ({ point := .h, sexBased := true, schemeType := .definedContribution,
       actuarialFactors := true } : SchemeRule).contrary = false ∧
    ({ point := .i, sexBased := true, schemeType := .definedContribution,
       actuarialFactors := true } : SchemeRule).contrary = true := by decide

/-- Counterexample to "employers' contributions must be equal": Art. 9(1)(j)(i) lets them
    differ in a defined-contribution scheme to equalise the final benefits, but not in an
    unfunded scheme. -/
theorem employer_contributions_may_differ :
    ({ point := .j, sexBased := true, schemeType := .definedContribution,
       aimEqualiseBenefits := true } : SchemeRule).contrary = false ∧
    ({ point := .j, sexBased := true, schemeType := .other,
       aimEqualiseBenefits := true } : SchemeRule).contrary = true := by decide

/-- Art. 9(1)(f): different retirement ages are always contrary to equal treatment. -/
theorem retirement_ages_contrary (r : SchemeRule) (hp : r.point = .f) (hs : r.sexBased = true) :
    r.contrary = true := by
  simp [SchemeRule.contrary, SchemeRule.excepted, hp, hs]

/-- Art. 5 with Arts. 6 to 9: a provision of a scheme breaches Chapter 2 for a person. -/
def chapter2Breach (s : Scheme) (p : SchemePerson) (r : SchemeRule) : Bool :=
  s.chapter2Applies && p.inScope && r.contrary

/-- Art. 8(1)(e): benefits financed by voluntary worker contributions are outside Chapter 2,
    even for a provision that Art. 9 would list. -/
theorem voluntary_contributions_excluded (s : Scheme) (p : SchemePerson) (r : SchemeRule)
    (h : s.exclusion = some .voluntaryWorkerContributions) : chapter2Breach s p r = false := by
  simp [chapter2Breach, Scheme.chapter2Applies, h]

/-- Art. 9(2): where benefits are left to the discretion of the scheme's management bodies,
    they must comply with equal treatment: a sex-based discretionary refusal is a breach. -/
def discretionaryBreach (sexBasedDecision : Bool) : Bool := sexBasedDecision

/-- Art. 8(2): a pension supplement granted by an employer. -/
structure PensionSupplement where
  /-- The beneficiary has reached the scheme's retirement age. -/
  reachedSchemeAge : Bool
  /-- The beneficiary has not yet reached the statutory retirement age. -/
  belowStatutoryAge : Bool
  /-- The aim is to make the overall benefit equal or more nearly equal to that of persons of
      the other sex who have reached the statutory age. -/
  aimEqualise : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): Chapter 2 does not preclude the supplement, until the beneficiary reaches the
    statutory retirement age. -/
def PensionSupplement.permitted (p : PensionSupplement) : Bool :=
  p.reachedSchemeAge && p.belowStatutoryAge && p.aimEqualise

/-- Art. 13: a flexible pensionable age claimable by men and women under the same conditions
    is not incompatible with Chapter 2. -/
def flexibleAgeCompatible (sameConditions : Bool) : Bool := sameConditions

/-- Art. 10(1): self-employed schemes revised with effect from 1 January 1993 at the latest
    (or the date Directive 86/378/EEC became applicable for later acceding States). -/
def selfEmployedRevision : Date := ⟨1993, 1, 1⟩

/-- Art. 11: topics for which application to self-employed schemes may be deferred. -/
inductive Deferral where
  /-- Art. 11(a): pensionable age, until equality in statutory schemes or a directive. -/
  | pensionableAge
  /-- Art. 11(b): survivors' pensions, until Union law establishes equal treatment in statutory
      schemes. -/
  | survivors
  /-- Art. 11(c): use of actuarial factors under Art. 9(1)(i), until 1 January 1999. -/
  | actuarial
  deriving DecidableEq, Repr

/-- Art. 11(c): end of the deferral for actuarial factors (for Member States that acceded
    later, the date Directive 86/378/EEC became applicable there, an input). -/
def actuarialDeferralEnd : Date := ⟨1999, 1, 1⟩

/-- Art. 11: the deferral is still available on date `d`; `conditionMet` is the event that ends
    the deferral under Art. 11(a) or (b); `endDate` is the Art. 11(c) date for the State. -/
def deferralAvailable (k : Deferral) (d endDate : Date) (conditionMet : Bool) : Bool :=
  match k with
  | .pensionableAge | .survivors => !conditionMet
  | .actuarial => decide (d < endDate)

/-- Art. 11(c): the actuarial deferral has lapsed by 2026 for a State bound from
    1 January 1999. -/
theorem actuarial_deferral_lapsed :
    deferralAvailable .actuarial ⟨2026, 12, 11⟩ actuarialDeferralEnd false = false := by decide

/-! ## Art. 12: temporal limitation after Barber -/

/-- Art. 12(1): the date of the Barber judgment, C-262/88, 17 May 1990. -/
def barberDate : Date := ⟨1990, 5, 17⟩

/-- Art. 12(1), second sentence: 8 April 1976 (the date of the Defrenne judgment). -/
def defrenneDate : Date := ⟨1976, 4, 8⟩

/-- Art. 12(3): date replacing 17 May 1990 for the EEA States that acceded after it. -/
def eeaDate : Date := ⟨1994, 1, 1⟩

/-- Art. 12(1) to (4): the situation of the Member State. -/
inductive Accession where
  /-- Member before 8 April 1976. -/
  | early
  /-- Art. 12(1), third sentence: acceded after 8 April 1976 and before 17 May 1990;
      `art141` is the date Art. 141 EC became applicable there. -/
  | between1976and1990 (art141 : Date)
  /-- Art. 12(3): acceded after 17 May 1990 and an EEA Contracting Party on 1 January 1994. -/
  | eea1994
  /-- Art. 12(4): other States acceding after 17 May 1990; `art141` is the date Art. 141 EC
      became applicable there. -/
  | later (art141 : Date)
  deriving DecidableEq, Repr

/-- Art. 12(1), (3) and (4): the cutoff date for periods of employment, which is also the date
    before which proceedings must have been initiated. -/
def Accession.cutoff : Accession → Date
  | .eea1994 => eeaDate
  | .later d => d
  | _ => barberDate

/-- Art. 12(1), second and third sentences: the earliest date of employment covered for a worker
    who initiated proceedings in time. -/
def Accession.floor : Accession → Date
  | .between1976and1990 d => d
  | _ => defrenneDate

/-- Art. 12(1): equal treatment under Chapter 2 covers benefits derived from employment on day
    `service`; `proceedings` is the date on which the worker, or a person claiming under them,
    initiated legal proceedings or raised an equivalent claim under national law. -/
def coversService (a : Accession) (service : Date) (proceedings : Option Date) : Bool :=
  if a.cutoff ≤ service then true
  else
    match proceedings with
    | some p => decide (p < a.cutoff) && decide (a.floor ≤ service)
    | none => false

/-- Art. 12(1): benefits for service from 17 May 1990 are always covered. -/
theorem covers_after_barber (service : Date) (p : Option Date) (h : barberDate ≤ service) :
    coversService .early service p = true := by
  simp [coversService, Accession.cutoff, h]

/-- Art. 12(1), (3) and (4): for every Member State, service before its cutoff date is outside
    equal treatment unless proceedings were initiated before that date. -/
theorem before_cutoff_not_covered (a : Accession) (service : Date) (p : Option Date)
    (hs : service < a.cutoff) (hp : ∀ d, p = some d → a.cutoff ≤ d) :
    coversService a service p = false := by
  have h1 : ¬ a.cutoff ≤ service := Nat.not_le.mpr hs
  cases p with
  | none => simp [coversService, h1]
  | some d =>
    have h2 : ¬ d < a.cutoff := Nat.not_lt.mpr (hp d rfl)
    simp [coversService, h1, h2]

/-- Art. 12(1) (Barber, C-262/88, operative part 5): benefits for periods of service before
    17 May 1990 fall outside equal treatment unless the worker, or a person claiming under
    them, initiated legal proceedings or an equivalent claim before that date. -/
theorem before_barber_not_covered (service : Date) (p : Option Date)
    (hs : service < barberDate) (hp : ∀ d, p = some d → barberDate ≤ d) :
    coversService .early service p = false := by
  have h1 : ¬ barberDate ≤ service := Nat.not_le.mpr hs
  cases p with
  | none => simp [coversService, Accession.cutoff, h1]
  | some d =>
    have h2 : ¬ d < barberDate := Nat.not_lt.mpr (hp d rfl)
    simp [coversService, Accession.cutoff, h1, h2]

/-- Art. 12(1), second sentence: a worker who initiated proceedings before 17 May 1990 is
    covered for service from 8 April 1976. -/
theorem early_proceedings_covered (service d : Date) (hd : d < barberDate)
    (hs : defrenneDate ≤ service) : coversService .early service (some d) = true := by
  by_cases h : barberDate ≤ service
  · simp [coversService, Accession.cutoff, h]
  · simp [coversService, Accession.cutoff, Accession.floor, h, hd, hs]

/-- Helper for Art. 12(1): covering is monotone in the date of service. -/
theorem coversService_mono (a : Accession) {s s' : Date} (h : s ≤ s') (p : Option Date)
    (hc : coversService a s p = true) : coversService a s' p = true := by
  have h' : s.toDays ≤ s'.toDays := h
  unfold coversService at hc ⊢
  by_cases hc1 : a.cutoff ≤ s
  · have : a.cutoff ≤ s' := Nat.le_trans hc1 h'
    simp [this]
  · by_cases hc2 : a.cutoff ≤ s'
    · simp [hc2]
    · simp only [hc1, hc2, ite_false] at hc ⊢
      cases p with
      | none => simp at hc
      | some d =>
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
        exact ⟨hc.1, Nat.le_trans hc.2 h'⟩

/-- Counterexample to "early proceedings cover all past service": proceedings brought in 1989
    still do not cover service in 1975, before 8 April 1976 (Art. 12(1), second sentence). -/
theorem proceedings_floor :
    coversService .early ⟨1975, 6, 1⟩ (some ⟨1989, 3, 1⟩) = false := by decide

/-- Counterexample to "service after 17 May 1990 is always covered": in a Member State under
    Art. 12(3) the cutoff is 1 January 1994, so service in 1992 is outside. -/
theorem eea_1992_not_covered : coversService .eea1994 ⟨1992, 6, 1⟩ none = false := by decide

/-- Counterexample to "any claim helps" (Art. 12(1)): proceedings initiated on 1 June 1990,
    after the Barber judgment, do not cover service in 1985. -/
theorem late_proceedings_no_help :
    coversService .early ⟨1985, 1, 1⟩ (some ⟨1990, 6, 1⟩) = false := by decide

/-- Art. 12(2): national time limits may be relied on against workers who initiated proceedings
    before 17 May 1990, if they are not less favourable than for similar domestic actions and do
    not make the exercise of Union rights impossible in practice. -/
def timeLimitMayBeRelied (equivalence effectiveness : Bool) : Bool :=
  equivalence && effectiveness

/-! ## Art. 14: access, training, conditions, membership -/

/-- Art. 14(1)(a) to (d): the field of the complaint. -/
inductive Field14 where
  /-- Art. 14(1)(a): access to employment, self-employment or occupation, including selection,
      recruitment and promotion. -/
  | access
  /-- Art. 14(1)(b): vocational guidance and training; `leadsToEmployment` marks training leading
      to the employment concerned (Art. 14(2)). -/
  | vocationalTraining (leadsToEmployment : Bool)
  /-- Art. 14(1)(c): employment and working conditions, including dismissals and pay. -/
  | conditions
  /-- Art. 14(1)(d): membership of and involvement in workers', employers' or professional
      organisations. -/
  | membership
  deriving DecidableEq, Repr

/-- Art. 14(2): a genuine and determining occupational requirement. -/
structure OccupationalRequirement where
  /-- The Member State has used the option of Art. 14(2). -/
  providedByMemberState : Bool := true
  /-- The difference is based on a characteristic related to sex. -/
  characteristicRelatedToSex : Bool := true
  /-- By the nature or context of the activity, the characteristic is genuine and
      determining. -/
  genuineAndDetermining : Bool
  legitimateObjective : Bool
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2): fields in which the requirement may be relied on: access to employment
    including the training leading thereto. -/
def Field14.gorAvailable : Field14 → Bool
  | .access => true
  | .vocationalTraining leads => leads
  | _ => false

/-- Art. 14(2): the requirement excuses the difference in the field. -/
def OccupationalRequirement.excuses (f : Field14) (r : OccupationalRequirement) : Bool :=
  f.gorAvailable && r.providedByMemberState && r.characteristicRelatedToSex &&
    r.genuineAndDetermining && r.legitimateObjective && r.proportionate

/-- Art. 14: a complaint about access, training, conditions or membership. -/
structure Complaint where
  field : Field14
  conduct : Conduct
  /-- Art. 3: the measure is positive action within Art. 141(4) EC (Art. 157(4) TFEU). -/
  positiveAction : Bool := false
  /-- Art. 14(2): an occupational requirement relied on, if any. -/
  requirement : Option OccupationalRequirement := none
  /-- Art. 28(1): the measure is a provision protecting women as regards pregnancy and
      maternity. -/
  maternityProtection : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(2): the requirement excuses the conduct; only a direct difference of treatment can
    be excused. -/
def Complaint.requirementExcuses (c : Complaint) : Bool :=
  match c.conduct, c.requirement with
  | .direct _ _, some r => r.excuses c.field
  | _, _ => false

/-- Arts. 3 and 28(1): the conduct is a difference of treatment (direct or indirect) that
    positive action or a provision protecting women can take out of the prohibition. -/
def Conduct.differenceOfTreatment : Conduct → Bool
  | .direct _ _ | .indirect _ _ => true
  | _ => false

/-- Art. 14(1) with Arts. 2, 3, 14(2) and 28(1): the complaint shows prohibited
    discrimination. -/
def Complaint.prohibited (c : Complaint) : Bool :=
  c.conduct.discriminatory && !c.requirementExcuses &&
    !(c.conduct.differenceOfTreatment && (c.positiveAction || c.maternityProtection))

/-- Arts. 2(1)(c), 3, 14(2) and 28(1): harassment within Art. 2(1)(c) is always prohibited,
    whatever positive action, occupational requirement or maternity protection is invoked. -/
theorem harassment_never_excused (c : Complaint) (h : c.conduct = .harassment true true true) :
    c.prohibited = true := by
  simp [Complaint.prohibited, Complaint.requirementExcuses, Conduct.differenceOfTreatment,
    Conduct.discriminatory, h]

/-- Art. 14(2): an occupational requirement never excuses discrimination in working
    conditions, including pay and dismissals. -/
theorem gor_not_for_conditions (c : Complaint) (hf : c.field = .conditions) :
    c.requirementExcuses = false := by
  unfold Complaint.requirementExcuses
  split <;> simp_all [OccupationalRequirement.excuses, Field14.gorAvailable]

/-- Art. 14(2): an occupational requirement never excuses harassment. -/
theorem gor_not_for_harassment (c : Complaint) (u d e : Bool)
    (h : c.conduct = .harassment u d e) : c.requirementExcuses = false := by
  simp [Complaint.requirementExcuses, h]

/-- Art. 2(2)(c): less favourable treatment related to pregnancy is discrimination without any
    comparator, while direct discrimination under Art. 2(1)(a) needs a comparable situation. -/
theorem pregnancy_no_comparator :
    (Conduct.pregnancyOrMaternity true).discriminatory = true ∧
      (Conduct.direct false true).discriminatory = false := by decide

/-- Art. 2(1)(c) and (d): sexual harassment does not need a hostile environment, harassment
    does. -/
theorem sexualHarassment_without_environment :
    (Conduct.sexualHarassment true true).discriminatory = true ∧
      (Conduct.harassment true true false).discriminatory = false := by decide

/-- Counterexample to "a GOR justifies refusing training": Art. 14(2) covers training only when
    it leads to the employment concerned. -/
theorem gor_general_training :
    (OccupationalRequirement.excuses (.vocationalTraining false)
      { genuineAndDetermining := true, legitimateObjective := true, proportionate := true })
      = false ∧
    (OccupationalRequirement.excuses (.vocationalTraining true)
      { genuineAndDetermining := true, legitimateObjective := true, proportionate := true })
      = true := by decide

/-! ## Arts. 15 and 16: return from leave -/

/-- Art. 15 and Art. 16: the terms on return from leave. -/
structure ReturnTerms where
  /-- Return to the same job or an equivalent post. -/
  sameOrEquivalentPost : Bool
  /-- On terms and conditions no less favourable. -/
  noLessFavourable : Bool
  /-- With any improvement in working conditions she or he would have had. -/
  improvementsApplied : Bool
  deriving DecidableEq, Repr

/-- Art. 15: the return from maternity leave complies. -/
def ReturnTerms.compliant (r : ReturnTerms) : Bool :=
  r.sameOrEquivalentPost && r.noLessFavourable && r.improvementsApplied

/-- Art. 16: national paternity or adoption leave. -/
structure ParentalLeaveRight where
  /-- The Member State recognises a distinct right to paternity or adoption leave. -/
  recognised : Bool
  /-- Protection against dismissal for exercising it. -/
  dismissalProtection : Bool
  returnTerms : ReturnTerms
  deriving DecidableEq, Repr

/-- Art. 16: where the right is recognised, workers are protected against dismissal and may
    return on the Art. 15 terms. -/
def ParentalLeaveRight.compliant (p : ParentalLeaveRight) : Bool :=
  !p.recognised || (p.dismissalProtection && p.returnTerms.compliant)

/-- Art. 16: the Directive itself imposes no duty where the Member State recognises no
    paternity or adoption leave (contrast Directive 2019/1158). -/
theorem art16_no_recognition (p : ParentalLeaveRight) (h : p.recognised = false) :
    p.compliant = true := by
  simp [ParentalLeaveRight.compliant, h]

/-- Counterexample to "an equivalent post suffices": Art. 15 also requires the improvements in
    working conditions made during the absence. -/
theorem return_without_improvement : ReturnTerms.compliant ⟨true, true, false⟩ = false := rfl

/-! ## Arts. 17 to 19: remedies, compensation, burden of proof -/

/-- Art. 34(1) of Directive 2023/970: from this date its Chapter III applies to equal pay
    proceedings under Art. 4 of this Directive (Art. 26 of 2023/970). -/
def payTransparencyDate : Date := ⟨2026, 6, 7⟩

/-- Art. 26 of Directive 2023/970: its Chapter III applies to Art. 4 proceedings on date `d`. -/
def chapterIIIApplies (d : Date) : Bool := decide (payTransparencyDate ≤ d)

/-- Art. 17(1) and (2): who brings or joins proceedings. -/
inductive Claimant where
  /-- Art. 17(1): a person who considers themselves wronged. -/
  | victim
  /-- Art. 17(2): an association, organisation or legal entity with a legitimate interest,
      acting on behalf or in support of the complainant with their approval. -/
  | association (legitimateInterest complainantApproves : Bool)
  deriving DecidableEq, Repr

/-- Art. 17(1) to (3): standing, available even after the relationship has ended, subject to
    national time limits. -/
def hasStanding (c : Claimant) (_relationshipEnded : Bool) (withinTimeLimit : Bool) : Bool :=
  withinTimeLimit &&
    match c with
    | .victim => true
    | .association i a => i && a

/-- Art. 17(1): the end of the relationship does not remove standing. -/
theorem standing_after_relationship (c : Claimant) (t : Bool) :
    hasStanding c true t = hasStanding c false t := rfl

/-- Art. 18: the kind of claim, relevant to the cap exception. -/
inductive ClaimKind where
  /-- A job application. -/
  | application
  /-- An equal pay claim under Art. 4. -/
  | pay
  /-- Any other claim. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18: national compensation rules. -/
structure CompensationRule where
  realAndEffective : Bool := true
  dissuasive : Bool := true
  proportionate : Bool := true
  /-- A prior upper limit in cents, if any. -/
  priorCap : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 18: a prior upper limit is allowed only where the employer proves that the only damage
    is the refusal to take the job application into consideration. -/
def capAllowed (k : ClaimKind) (onlyRefusalToConsiderProved : Bool) : Bool :=
  k == .application && onlyRefusalToConsiderProved

/-- Art. 18 (and Art. 16(4) of Directive 2023/970 for pay claims): the compensation rule
    complies for the claim. -/
def CompensationRule.compliant (r : CompensationRule) (k : ClaimKind) (proved : Bool) : Bool :=
  r.realAndEffective && r.dissuasive && r.proportionate &&
    (r.priorCap.isNone || capAllowed k proved)

/-- Art. 18: an equal pay claim may never be capped in advance. -/
theorem pay_never_capped (r : CompensationRule) (n : Nat) (h : r.priorCap = some n)
    (b : Bool) : r.compliant .pay b = false := by
  simp [CompensationRule.compliant, h, capAllowed]

/-- Art. 18: the exception for applicants needs the employer's proof. -/
theorem application_cap_needs_proof :
    CompensationRule.compliant { priorCap := some 300000 } .application true = true ∧
      CompensationRule.compliant { priorCap := some 300000 } .application false = false := by
  decide

/-- Art. 17(3) and Art. 21(1) of Directive 2023/970: limitation periods for a claim brought on
    date `d`. Before 7 June 2026 national time limits apply (subject to effectiveness); from
    then, equal pay claims need at least three years. -/
def limitationCompliant (d : Date) (k : ClaimKind) (years : Nat) : Bool :=
  if k == .pay && chapterIIIApplies d then decide (3 ≤ years) else true

/-- Counterexample to "the limitation rules have not changed": a one-year period for pay claims
    passes Art. 17(3) alone but fails from 7 June 2026. -/
theorem one_year_limit_changed :
    limitationCompliant ⟨2026, 1, 1⟩ .pay 1 = true ∧
      limitationCompliant ⟨2026, 12, 1⟩ .pay 1 = false := by decide

/-- Art. 19: the kind of proceedings. -/
inductive Proceedings where
  /-- Art. 19(4)(b): civil procedure. -/
  | civil
  /-- Art. 19(4)(b): administrative procedure. -/
  | administrative
  /-- Art. 19(3): proceedings where the court or body investigates the facts. -/
  | inquisitorial
  /-- Art. 19(4)(b): out-of-court procedures of a voluntary nature or provided for in national
      law. -/
  | outOfCourt
  /-- Art. 19(5): criminal procedures. -/
  | criminal
  deriving DecidableEq, Repr

/-- Art. 19(1), (3), (4)(b) and (5): the burden of proof shifts once the claimant establishes
    facts from which discrimination may be presumed. `msShift` is the Member State's choice for
    inquisitorial and criminal proceedings (Art. 19(3) and (5)). -/
def burdenShifts (p : Proceedings) (msShift primaFacie : Bool) : Bool :=
  primaFacie &&
    match p with
    | .civil | .administrative => true
    | .inquisitorial | .criminal => msShift
    | .outOfCourt => false

/-- Danfoss (C-109/88, operative part 1): where a pay system is totally lacking in
    transparency and a female worker shows, for a relatively large number of employees, that the
    average pay for women is lower, the employer must prove the practice is not
    discriminatory. -/
def danfossPresumption (totallyLackingTransparency largeNumber womenAverageLower : Bool) :
    Bool :=
  totallyLackingTransparency && largeNumber && womenAverageLower

/-- Art. 19 with Art. 18(2) and (5) of Directive 2023/970: the employer bears the burden in an
    equal pay case on date `d` (criminal proceedings only where national law so provides,
    Art. 18(5) of 2023/970). `transparencyBreach` is a failure to comply with Arts. 5, 6, 7, 9
    or 10 of 2023/970, `minor` that it was manifestly unintentional and minor. -/
def payBurdenOnEmployer (d : Date) (p : Proceedings) (msShift primaFacie danfoss
    transparencyBreach minor : Bool) : Bool :=
  burdenShifts p msShift (primaFacie || danfoss) ||
    (chapterIIIApplies d && (p != .criminal || msShift) && p != .outOfCourt &&
      EqualTreatment.payBurdenOnEmployer false transparencyBreach minor)

/-- Art. 19(5): no shift in criminal procedures unless the Member State provides otherwise. -/
theorem criminal_no_shift (pf : Bool) : burdenShifts .criminal false pf = false := by
  cases pf <;> rfl

/-- Art. 19(1): no shift without prima facie facts. -/
theorem no_shift_without_prima_facie (p : Proceedings) (s : Bool) :
    burdenShifts p s false = false := rfl

/-- Art. 18(2) of Directive 2023/970 through its Art. 26: from 7 June 2026 a breach of the
    transparency obligations shifts the burden in an Art. 4 case without prima facie facts; the
    day before, it did not. -/
theorem transparency_shift_from_2026 :
    payBurdenOnEmployer ⟨2026, 6, 6⟩ .civil false false false true false = false ∧
      payBurdenOnEmployer ⟨2026, 6, 7⟩ .civil false false false true false = true := by
  decide

/-- Danfoss (C-109/88) with Art. 19(1): a totally opaque pay system with lower average pay for women shifts
    the burden in civil proceedings, before and after 2023/970. -/
theorem danfoss_shift (d : Date) (t m : Bool) :
    payBurdenOnEmployer d .civil false false (danfossPresumption true true true) t m = true := by
  simp [payBurdenOnEmployer, danfossPresumption, burdenShifts]

/-! ## Arts. 23 to 25 and 27: compliance, victimisation, penalties, level of protection -/

/-- Art. 23: national arrangements on provisions contrary to equal treatment. -/
structure ComplianceMeasures where
  /-- Art. 23(a): contrary laws, regulations and administrative provisions are abolished. -/
  lawsAbolished : Bool
  /-- Art. 23(b): contrary provisions in contracts, agreements, internal rules and rules of
      professions and organisations are, or may be, declared null and void or amended. -/
  contractualProvisionsVoidable : Bool
  /-- Art. 23(c): schemes with such provisions may not be approved or extended by
      administrative measures. -/
  noApprovalOfContraryScheme : Bool
  deriving DecidableEq, Repr

/-- Art. 23: the Member State complies. -/
def ComplianceMeasures.compliant (m : ComplianceMeasures) : Bool :=
  m.lawsAbolished && m.contractualProvisionsVoidable && m.noApprovalOfContraryScheme

/-- Art. 24 and Art. 25 of Directive 2023/970: what the adverse treatment reacts to. -/
inductive Trigger where
  /-- Art. 24: a complaint within the undertaking. -/
  | complaintWithinUndertaking
  /-- Art. 24: legal proceedings aimed at enforcing equal treatment. -/
  | legalProceedings
  /-- Art. 25(1) of Directive 2023/970: supporting another person in the protection of their
      equal pay rights. -/
  | supportingAnother
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 24: dismissal or other adverse treatment by the employer of an employee (including
    employees' representatives) as a reaction to a complaint or proceedings is prohibited; from
    7 June 2026, for equal pay matters, also as a reaction to supporting another worker
    (Art. 25(1) of Directive 2023/970 through its Art. 26). -/
def victimisation (d : Date) (payMatter adverseTreatment : Bool) (t : Trigger) : Bool :=
  adverseTreatment &&
    match t with
    | .complaintWithinUndertaking | .legalProceedings => true
    | .supportingAnother => payMatter && chapterIIIApplies d
    | .other => false

/-- Art. 24: dismissal in reaction to a complaint within the undertaking is always
    victimisation, whatever the outcome of the complaint. -/
theorem dismissal_after_complaint (d : Date) (pm : Bool) :
    victimisation d pm true .complaintWithinUndertaking = true := by
  cases pm <;> rfl

/-- Counterexample to "Art. 24 protects supporters": it does not, outside equal pay matters
    under Directive 2023/970. -/
theorem supporter_only_pay_after_2026 :
    victimisation ⟨2026, 12, 1⟩ false true .supportingAnother = false ∧
      victimisation ⟨2026, 12, 1⟩ true true .supportingAnother = true ∧
      victimisation ⟨2025, 12, 1⟩ true true .supportingAnother = false := by decide

/-- Art. 25: penalties must be effective, proportionate and dissuasive (they may include
    compensation to the victim). -/
def penaltiesCompliant (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 25: the original date for notifying the penalty rules (5 October 2005, carried over
    from Directive 2002/73/EC). -/
def penaltiesNotification : Date := ⟨2005, 10, 5⟩

/-- Art. 27: more favourable provisions are allowed, and implementing the Directive may not
    reduce the level of protection. Levels are on one ordinal scale. -/
def nonRegression (levelBefore levelAfter : Nat) : Bool := decide (levelBefore ≤ levelAfter)

/-! ## Arts. 31 to 35: dates; Art. 20 and Directive 2024/1500 -/

/-- Art. 35 with the publication date (OJ L 204, 26.7.2006). -/
def publication : Date := ⟨2006, 7, 26⟩

/-- Art. 35: entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 33: transposition deadline. -/
def transpositionDeadline : Date := ⟨2008, 8, 15⟩

/-- Art. 33: up to one additional year where necessary to take account of particular
    difficulties. -/
def extendedDeadline : Date := ⟨2009, 8, 15⟩

/-- Art. 33: the deadline for a Member State, `extended` if it relied on the extra year. -/
def deadline (extended : Bool) : Date :=
  if extended then extendedDeadline else transpositionDeadline

/-- Art. 34(1): Directives 75/117/EEC, 76/207/EEC, 86/378/EEC and 97/80/EC are repealed with
    effect from 15 August 2009. -/
def repealDate : Date := ⟨2009, 8, 15⟩

/-- Arts. 31(1) and 32: Member States' information and the Commission review, by
    15 February 2011. -/
def reviewDate : Date := ⟨2011, 2, 15⟩

/-- Art. 31(3): maximum interval in years between notifications of the assessment of the
    occupational activities excluded under Art. 14(2). -/
def gorAssessmentIntervalYears : Nat := 8

/-- Art. 33: the extended deadline is never earlier than the ordinary one, and coincides with
    the repeal date of Art. 34(1). -/
theorem deadline_le_repeal (b : Bool) :
    transpositionDeadline ≤ deadline b ∧ deadline b ≤ repealDate := by
  cases b <;> decide

/-- Former Art. 20 and Art. 23 of Directive 2024/1500: which rules govern the bodies for the
    promotion of equal treatment. -/
inductive EqualityBodyRegime where
  /-- The former Art. 20 of Directive 2006/54/EC. -/
  | formerArt20
  /-- Directive (EU) 2024/1500 (its Art. 23 applies from 19 June 2026). -/
  | dir2024_1500
  deriving DecidableEq, Repr

/-- Art. 25 of Directive 2024/1500: date from which its Art. 23 deletes Art. 20. -/
def equalityBodiesSwitch : Date := ⟨2026, 6, 19⟩

/-- The regime of equality bodies on a date (Art. 23 of Directive 2024/1500). -/
def equalityBodyRegime (d : Date) : EqualityBodyRegime :=
  if equalityBodiesSwitch ≤ d then .dir2024_1500 else .formerArt20

end EuLaw.Social.GenderEquality
