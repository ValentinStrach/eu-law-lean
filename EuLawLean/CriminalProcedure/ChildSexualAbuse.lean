import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive 2011/93/EU: combating the sexual abuse and sexual exploitation of children

Source: Directive 2011/93/EU of the European Parliament and of the Council of 13 December 2011
on combating the sexual abuse and sexual exploitation of children and child pornography, and
replacing Council Framework Decision 2004/68/JHA, OJ L 335, 17.12.2011, p. 1, ELI
<http://data.europa.eu/eli/dir/2011/93/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011L0093>, consolidated version
`02011L0093-20111217`, and the original text for recitals 21, 51 and 52, which the consolidated
version does not reproduce).

## Legal status on 11 December 2026

CELLAR records no amending or repealing act: the act is flagged in force with no end of
validity. A search on CELLAR of the English titles of Directives and Regulations dated from
2024 containing "sexual" found no recast; the only related hits were Regulations 2024/1307 and
2026/1881 on a temporary derogation from Directive 2002/58/EC, which by their titles do not
amend this Directive (the third hit, Directive 2024/1499, concerns equality bodies). CELLAR lists four corrigenda:
R(01) of 21 January 2012 (all languages, the number of the Directive, already in the
consolidated text as C1) and R(02) (French, 2014), R(03) (Croatian, 2018) and R(04) (Slovenian,
2023), which do not concern the English text. Pending proposals were not checked against their
text; none is modelled.

Denmark is not bound (recital 52, Protocol No 22). The United Kingdom and Ireland took part
(recital 51, Protocol No 21), so Ireland is bound (`bound`). The `State` type of
`PresumptionOfInnocence` is reused, but not its `bound` (Ireland is not bound by Directive
2016/343).

## Checked figures and rules

* Art. 2(a): child is below 18. Art. 2(b): the age of sexual consent is set by national law.
  Art. 2(c): child pornography, points (i) to (iv). Art. 2(d) to (f) (child prostitution,
  pornographic performance, legal person) are not modelled as definitions.
* Art. 3: minimum maximum terms of imprisonment of 1 (3(2)), 2 (3(3)), 5 (3(4)), 8 or 3
  (3(5)(i) and (ii)), 10 or 5 (3(5)(iii) and 3(6)) years; 3(2) to 3(4) concern only a child
  below the age of sexual consent.
* Art. 4: 5 or 2 (4(2)), 8 or 5 (4(3)), 2 or 1 (4(4)), 8 or 5 (4(5)), 10 or 5 (4(6)), 5 or 2
  (4(7)) years, the first figure below the age of sexual consent.
* Art. 5: 1 (possession, 5(2); access by ICT, 5(3)), 2 (distribution, 5(4); offering, 5(5)),
  3 (production, 5(6)) years; discretions of 5(7) and 5(8).
* Art. 6(1): grooming by ICT followed by material acts, at least 1 year, child below the age of
  sexual consent; Art. 6(2): attempt to obtain child pornography from the child, no figure.
* Art. 7: incitement and aiding for all of Arts. 3 to 6; attempt for 3(4) to 3(6), 4(2), 4(3),
  4(5) to 4(7) and 5(4) to 5(6).
* Art. 8: the three discretions for consensual activities.
* Art. 9: aggravating circumstances (a) to (g), unless already a constituent element.
* Art. 11: seizure and confiscation for Arts. 3, 4 and 5.
* Arts. 12 and 13: liability of legal persons; fines mandatory only under Art. 12(1).
* Art. 14: non-prosecution of victims for 4(2), 4(3), 4(5), 4(6) and 5(6).
* Art. 15(2): prosecution after majority for all of Art. 3, 4(2), 4(3), 4(5) to 4(7), and serious
  5(6) offences where material under Art. 2(c)(i) or (ii) was used.
* Art. 17: mandatory grounds (territory, nationality), notified further grounds (17(2)), ICT
  accessed from the territory (17(3)), no double criminality (17(4)) and no victim report
  condition (17(5)) on the nationality ground.
* Art. 18(3): presumption of childhood.
* Art. 25: prompt removal of pages hosted in the territory, endeavour abroad (25(1)); optional
  blocking with the safeguards of 25(2).
* Arts. 26 to 29: replacement of Framework Decision 2004/68/JHA; transposition by
  18 December 2013; Commission reports by 18 December 2015; entry into force on the day of
  publication, 17 December 2011.

## Case law

C-348/09 *P.I.* (22 May 2012), read on CELLAR, rules on Art. 28(3)(a) of Directive 2004/38/EC
(expulsion on imperative grounds of public security), not on this Directive. In paras 26 and 27
it relies on recital 1 and on the figures of Art. 3(4), 3(5)(i) and 3(5)(iii) and Art. 9(b)
and (g) to show the gravity of these offences; the figures match `minMaxYears`.

## Assumptions

* Art. 9 sets no penalty figure: it requires only that the circumstances "may" be regarded as
  aggravating, and recital 21 says judges are not obliged to apply them. The theorem that each
  aggravated variant carries a maximum at least as high as the basic one is therefore about the
  variants built into Arts. 3 and 4. The pairs are a reading: same conduct plus an added element,
  compared in the same age band: 3(2) to 3(3), 3(4) to 3(5)(i), (ii) and (iii), 4(2) to 4(3),
  4(5) to 4(6) (`aggravatedPairs`).
* "Over that age" (Arts. 3(5), 3(6), 4) is read as "has reached the age of sexual consent", so a
  child exactly at that age falls in the second band.
* Art. 5 figures do not depend on the age band; they are given for both bands.
* Art. 15(2) refers to the age of majority, which the Directive does not define (Art. 2(a)
  defines only "child"): it is a parameter, 18 in the examples. "Sufficient" and "commensurate
  with the gravity" are inputs; the computable part is that the period must still run after
  majority.
* Art. 17(4) covers the offences it lists as principal offences; inciting, aiding or attempting
  them (Art. 7) is not listed there, so double criminality may then be required. Art. 17(3)
  covers Art. 7 forms "in so far as relevant", an input.
* Art. 8(1) requires consensual activities; in Art. 8(2) consent is read into both limbs (a
  consensual relationship where the child has reached the age of consent, or consensual
  activity between peers), since the paragraph concerns a performance "in the context of a
  consensual relationship".
* Art. 9(b) is split into its three limbs; 3(5)(i) contains the abuse-of-trust limb and 3(5)(ii)
  point (a) as constituent elements. Coercion (3(5)(iii), 3(6), 4(3), 4(6)) is not read as
  "serious violence" under 9(g).
* Qualitative duties (prompt removal, adequate safeguards, proportionality) are Boolean inputs.

Not modelled: Art. 1, Art. 2(d) to (f) as definitions, Art. 10 (disqualification), Art. 15(1), (3), (4), Art. 16 (reporting),
Arts. 18(1), (2) and 19 to 24 (assistance, protection in proceedings, prevention, intervention
programmes).
-/

namespace EuLaw.CriminalProcedure.ChildSexualAbuse

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 26 to 30) -/

/-- Art. 29 with the title: the Directive was adopted on 13 December 2011. -/
def adoption : Date := ⟨2011, 12, 13⟩

/-- Art. 29: publication in OJ L 335 of 17 December 2011, the date of entry into force. -/
def publication : Date := ⟨2011, 12, 17⟩

/-- Art. 29: entry into force on the day of publication. -/
def entryIntoForce : Date := publication

/-- Art. 27(1): transposition by 18 December 2013. -/
def transpositionDeadline : Date := ⟨2013, 12, 18⟩

/-- Art. 28(1) and (2): both Commission reports by 18 December 2015. -/
def reportsDue : Date := ⟨2015, 12, 18⟩

/-- Arts. 27 to 29: adoption, entry into force, transposition and reports are in order. -/
theorem dates_in_order :
    adoption ≤ entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
    transpositionDeadline < reportsDue := by
  decide

/-- Recitals 51 and 52 and Art. 30: Denmark is not bound; Ireland took part and is bound. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Art. 26: Framework Decision 2004/68/JHA is replaced for the Member States taking part. -/
def frameworkDecisionReplaced (s : State) : Bool := bound s

/-! ## Art. 2: definitions -/

/-- Art. 2(a): a child is any person below the age of 18 years. -/
def isChild (age : Nat) : Bool := age < 18

/-- Art. 2(b) with Arts. 3 to 6: the age band of the child relative to the national age of
    sexual consent. -/
inductive Band where
  /-- The child has not reached the age of sexual consent. -/
  | below
  /-- The child has reached the age of sexual consent ("over that age"). -/
  | reached
  deriving DecidableEq, Repr

/-- Art. 2(b): the band of a child of `age` where national law sets `consentAge`. -/
def Band.ofAge (age consentAge : Nat) : Band :=
  if age < consentAge then .below else .reached

/-- Art. 2(a) and (b): the band of a victim, `none` for a person of 18 or over, who is not a
    child. -/
def bandOf (age consentAge : Nat) : Option Band :=
  if isChild age then some (Band.ofAge age consentAge) else none

/-- Art. 2(c): the four kinds of child pornography. -/
inductive Material where
  /-- Art. 2(c)(i): a child engaged in real or simulated sexually explicit conduct. -/
  | explicitConduct
  /-- Art. 2(c)(ii): the sexual organs of a child for primarily sexual purposes. -/
  | sexualOrgans
  /-- Art. 2(c)(iii): a person appearing to be a child. -/
  | appearingChild
  /-- Art. 2(c)(iv): realistic images of a child. -/
  | realisticImages
  deriving DecidableEq, Repr

/-! ## Arts. 3 to 6: offences and penalties -/

/-- Arts. 3 to 6: the offences, one per paragraph (and per point of Art. 3(5)). -/
inductive Offence where
  /-- Art. 3(2): causing a child to witness sexual activities. -/
  | a3p2
  /-- Art. 3(3): causing a child to witness sexual abuse. -/
  | a3p3
  /-- Art. 3(4): engaging in sexual activities with a child below the age of consent. -/
  | a3p4
  /-- Art. 3(5)(i): sexual activities abusing a position of trust, authority or influence. -/
  | a3p5i
  /-- Art. 3(5)(ii): sexual activities abusing a particularly vulnerable situation. -/
  | a3p5ii
  /-- Art. 3(5)(iii): sexual activities using coercion, force or threats. -/
  | a3p5iii
  /-- Art. 3(6): coercing a child into sexual activities with a third party. -/
  | a3p6
  /-- Art. 4(2): causing, recruiting or exploiting a child in pornographic performances. -/
  | a4p2
  /-- Art. 4(3): coercing or forcing a child into pornographic performances. -/
  | a4p3
  /-- Art. 4(4): knowingly attending pornographic performances involving a child. -/
  | a4p4
  /-- Art. 4(5): causing, recruiting or exploiting a child in child prostitution. -/
  | a4p5
  /-- Art. 4(6): coercing or forcing a child into child prostitution. -/
  | a4p6
  /-- Art. 4(7): sexual activities with a child where recourse is made to child prostitution. -/
  | a4p7
  /-- Art. 5(2): acquisition or possession of child pornography. -/
  | a5p2
  /-- Art. 5(3): knowingly obtaining access by ICT to child pornography. -/
  | a5p3
  /-- Art. 5(4): distribution, dissemination or transmission. -/
  | a5p4
  /-- Art. 5(5): offering, supplying or making available. -/
  | a5p5
  /-- Art. 5(6): production of child pornography. -/
  | a5p6
  /-- Art. 6(1): solicitation by ICT followed by material acts leading to a meeting. -/
  | a6p1
  /-- Art. 6(2): attempt by ICT to obtain child pornography depicting the child. -/
  | a6p2
  deriving DecidableEq, Repr

/-- Arts. 3 to 6: every offence. -/
def allOffences : List Offence :=
  [.a3p2, .a3p3, .a3p4, .a3p5i, .a3p5ii, .a3p5iii, .a3p6, .a4p2, .a4p3, .a4p4, .a4p5, .a4p6,
   .a4p7, .a5p2, .a5p3, .a5p4, .a5p5, .a5p6, .a6p1, .a6p2]

/-- Helper for Arts. 3 to 6: `allOffences` lists every offence. -/
theorem mem_allOffences (o : Offence) : o ∈ allOffences := by
  cases o <;> decide

/-- Arts. 3 to 6: the article that defines the offence. -/
def Offence.article : Offence → Nat
  | .a3p2 | .a3p3 | .a3p4 | .a3p5i | .a3p5ii | .a3p5iii | .a3p6 => 3
  | .a4p2 | .a4p3 | .a4p4 | .a4p5 | .a4p6 | .a4p7 => 4
  | .a5p2 | .a5p3 | .a5p4 | .a5p5 | .a5p6 => 5
  | .a6p1 | .a6p2 => 6

/-- Arts. 3 to 6: the minimum that the national maximum term of imprisonment must reach, in
    years, by age band; `none` where the offence does not cover that band or has no figure
    (Art. 6(2)). -/
def minMaxYears : Offence → Band → Option Nat
  | .a3p2, .below => some 1
  | .a3p3, .below => some 2
  | .a3p4, .below => some 5
  | .a3p5i, .below => some 8
  | .a3p5i, .reached => some 3
  | .a3p5ii, .below => some 8
  | .a3p5ii, .reached => some 3
  | .a3p5iii, .below => some 10
  | .a3p5iii, .reached => some 5
  | .a3p6, .below => some 10
  | .a3p6, .reached => some 5
  | .a4p2, .below => some 5
  | .a4p2, .reached => some 2
  | .a4p3, .below => some 8
  | .a4p3, .reached => some 5
  | .a4p4, .below => some 2
  | .a4p4, .reached => some 1
  | .a4p5, .below => some 8
  | .a4p5, .reached => some 5
  | .a4p6, .below => some 10
  | .a4p6, .reached => some 5
  | .a4p7, .below => some 5
  | .a4p7, .reached => some 2
  | .a5p2, _ => some 1
  | .a5p3, _ => some 1
  | .a5p4, _ => some 2
  | .a5p5, _ => some 2
  | .a5p6, _ => some 3
  | .a6p1, .below => some 1
  | _, _ => none

/-- Arts. 3 to 6: whether the offence covers a child in the band. Art. 6(2) has no figure but
    covers a child below the age of sexual consent. -/
def inScope (o : Offence) (b : Band) : Bool :=
  (minMaxYears o b).isSome || (o == .a6p2 && b == .below)

/-- Arts. 3 to 6: a national maximum term (years) complies if it reaches the Directive's
    figure. -/
def nationalMaxCompliant (o : Offence) (b : Band) (nationalMaxYears : Nat) : Bool :=
  match minMaxYears o b with
  | some m => decide (m ≤ nationalMaxYears)
  | none => true

/-- Arts. 3 to 6: raising a compliant national maximum keeps it compliant. -/
theorem nationalMaxCompliant_mono (o : Offence) (b : Band) {n n' : Nat} (h : n ≤ n')
    (hc : nationalMaxCompliant o b n = true) : nationalMaxCompliant o b n' = true := by
  unfold nationalMaxCompliant at *
  cases hm : minMaxYears o b with
  | none => rfl
  | some m =>
    rw [hm] at hc
    simp only [decide_eq_true_eq] at hc ⊢
    omega

/-- Arts. 3 to 6: no figure exceeds 10 years. -/
theorem minMaxYears_le_ten :
    ∀ o ∈ allOffences, (minMaxYears o .below).getD 0 ≤ 10 ∧
      (minMaxYears o .reached).getD 0 ≤ 10 := by
  decide

/-- Arts. 3(5)(iii), 3(6), 4(6): the top figure of 10 years is reached. -/
theorem ten_years_reached : minMaxYears .a3p5iii .below = some 10 := rfl

/-! ### Aggravated variants -/

/-- Arts. 3 and 4: `o₂` carries a figure at least as high as `o₁` in band `b` wherever `o₁`
    has one. -/
def dominates (o₁ o₂ : Offence) (b : Band) : Bool :=
  match minMaxYears o₁ b, minMaxYears o₂ b with
  | some m, some m' => decide (m ≤ m')
  | some _, none => false
  | none, _ => true

/-- Arts. 3 and 4: (basic, aggravated) pairs: same conduct plus an added element (see
    Assumptions): 3(2) to 3(3), 3(4) to 3(5)(i), (ii), (iii), 4(2) to 4(3), 4(5) to 4(6). -/
def aggravatedPairs : List (Offence × Offence) :=
  [(.a3p2, .a3p3), (.a3p4, .a3p5i), (.a3p4, .a3p5ii), (.a3p4, .a3p5iii), (.a4p2, .a4p3),
   (.a4p5, .a4p6)]

/-- Arts. 3 and 4: each aggravated variant dominates its basic offence in both bands. -/
theorem aggravatedPairs_dominate :
    ∀ p ∈ aggravatedPairs, dominates p.1 p.2 .below = true ∧ dominates p.1 p.2 .reached = true := by
  decide

/-- Helper for Arts. 3 and 4: what `dominates` means for the figures. -/
theorem dominates_spec {o₁ o₂ : Offence} {b : Band} {m : Nat} (hd : dominates o₁ o₂ b = true)
    (hm : minMaxYears o₁ b = some m) : ∃ m', minMaxYears o₂ b = some m' ∧ m ≤ m' := by
  unfold dominates at hd
  rw [hm] at hd
  cases h2 : minMaxYears o₂ b with
  | none => rw [h2] at hd; exact absurd hd Bool.false_ne_true
  | some m' =>
    rw [h2] at hd
    exact ⟨m', rfl, by simpa using hd⟩

/-- Arts. 3 and 4: wherever the basic offence carries a figure, the aggravated variant carries
    one at least as high in the same band. -/
theorem aggravated_ge {p : Offence × Offence} (hp : p ∈ aggravatedPairs) (b : Band) {m : Nat}
    (hm : minMaxYears p.1 b = some m) : ∃ m', minMaxYears p.2 b = some m' ∧ m ≤ m' := by
  have h := aggravatedPairs_dominate p hp
  cases b with
  | below => exact dominates_spec h.1 hm
  | reached => exact dominates_spec h.2 hm

/-- Arts. 3 and 4: non-vacuity: every basic offence carries a figure below the age of consent. -/
theorem aggravated_nonvacuous :
    ∀ p ∈ aggravatedPairs, (minMaxYears p.1 .below).isSome = true := by
  decide

/-- Arts. 3 and 4: below the age of consent every aggravated variant is strictly higher. -/
theorem aggravated_strict_below :
    ∀ p ∈ aggravatedPairs,
      (minMaxYears p.1 .below).getD 0 < (minMaxYears p.2 .below).getD 0 := by
  decide

/-- Art. 4(5) and (6): counterexample: over the age of consent, coercion into prostitution is
    not strictly higher than exploitation (both 5 years). -/
theorem coercion_not_strict_reached :
    minMaxYears .a4p5 .reached = minMaxYears .a4p6 .reached := rfl

/-- Arts. 3 to 6: for every offence covering both bands, the figure below the age of consent
    is at least the figure over it. -/
theorem below_ge_reached :
    ∀ o ∈ allOffences, (minMaxYears o .reached).getD 0 ≤ (minMaxYears o .below).getD 0 := by
  decide

/-- Art. 3(4) and 3(5)(i): counterexample across bands: abuse of trust over the age of consent
    (3 years) is lower than the basic offence below it (5 years). -/
theorem aggravated_not_ge_across_bands :
    (minMaxYears .a3p5i .reached).getD 0 < (minMaxYears .a3p4 .below).getD 0 := by
  decide

/-! ## Art. 5(7) and (8): discretions on virtual and private material -/

/-- Art. 5(7): a Member State may exclude Art. 5 for material under Art. 2(c)(iii) where the
    person appearing to be a child was in fact 18 or older at the time of depiction. -/
def art5_7Discretion (m : Material) (actualAgeAtDepiction : Nat) : Bool :=
  m == .appearingChild && !isChild actualAgeAtDepiction

/-- Art. 5(8): a Member State may exclude Art. 5(2) and 5(6) for realistic images (2(c)(iv))
    produced and possessed by the producer solely for private use, where no material under
    2(c)(i) to (iii) was used and there is no risk of dissemination. -/
def art5_8Discretion (o : Offence) (m : Material) (privateUseByProducer noRealMaterialUsed
    noDisseminationRisk : Bool) : Bool :=
  (o == .a5p2 || o == .a5p6) && m == .realisticImages && privateUseByProducer &&
    noRealMaterialUsed && noDisseminationRisk

/-! ## Art. 7: incitement, aiding and abetting, attempt -/

/-- Art. 7: the form of participation. -/
inductive Form where
  /-- Arts. 3 to 6: the offence itself. -/
  | principal
  /-- Art. 7(1): inciting or aiding and abetting. -/
  | incitementOrAiding
  /-- Art. 7(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 7(2): offences whose attempt must be punishable. -/
def attemptList : List Offence :=
  [.a3p4, .a3p5i, .a3p5ii, .a3p5iii, .a3p6, .a4p2, .a4p3, .a4p5, .a4p6, .a4p7, .a5p4, .a5p5,
   .a5p6]

/-- Arts. 3 to 7: whether the conduct must be punishable for a child in band `b`. -/
def punishable (f : Form) (o : Offence) (b : Band) : Bool :=
  inScope o b && match f with
    | .principal => true
    | .incitementOrAiding => true
    | .attempt => attemptList.contains o

/-! ## Art. 8: consensual sexual activities -/

/-- Art. 8: facts relevant to the discretions for consensual activities. -/
structure ConsensualFacts where
  /-- Art. 8(1), (2): peers close in age and degree of development or maturity. -/
  peers : Bool
  /-- Art. 8(1), (2): the activities are consensual. -/
  consensual : Bool
  /-- Art. 8(2), (3): the child has reached the age of sexual consent. -/
  reachedConsent : Bool
  /-- Art. 8(2): a consensual relationship. -/
  consensualRelationship : Bool
  /-- Art. 8(3): the children consented to the production and possession. -/
  childrenConsented : Bool
  /-- Art. 8(3): only for the private use of the persons involved. -/
  privateUse : Bool
  /-- Art. 8(1) to (3): no abuse. -/
  noAbuse : Bool
  /-- Art. 8(2): no exploitation. -/
  noExploitation : Bool
  /-- Art. 8(2): no money or other remuneration for the performance. -/
  noRemuneration : Bool
  deriving DecidableEq, Repr

/-- Art. 8: whether a Member State may decide that the offence does not apply. -/
def art8Discretion (o : Offence) (c : ConsensualFacts) : Bool :=
  match o with
  | .a3p2 | .a3p4 => c.consensual && c.peers && c.noAbuse
  | .a4p4 => c.consensual && (c.consensualRelationship && c.reachedConsent || c.peers) &&
      c.noAbuse &&
      c.noExploitation && c.noRemuneration
  | .a5p2 | .a5p6 => c.reachedConsent && c.childrenConsented && c.privateUse && c.noAbuse
  | _ => false

/-- Art. 8: the discretions never cover coercion (3(5)(iii)). -/
theorem art8_not_coercion (c : ConsensualFacts) : art8Discretion .a3p5iii c = false := rfl

/-! ## Art. 9: aggravating circumstances -/

/-- Art. 9: the aggravating circumstances; point (b) is split into its three limbs. -/
inductive Circumstance where
  /-- Art. 9(a): a child in a particularly vulnerable situation. -/
  | vulnerableChild
  /-- Art. 9(b): a member of the child's family. -/
  | familyMember
  /-- Art. 9(b): a person cohabiting with the child. -/
  | cohabitant
  /-- Art. 9(b): a person who abused a recognised position of trust or authority. -/
  | abuseOfTrust
  /-- Art. 9(c): several persons acting together. -/
  | severalPersons
  /-- Art. 9(d): within a criminal organisation (Framework Decision 2008/841/JHA). -/
  | criminalOrganisation
  /-- Art. 9(e): previous conviction for offences of the same nature. -/
  | previousConviction
  /-- Art. 9(f): deliberately or recklessly endangering the life of the child. -/
  | endangeredLife
  /-- Art. 9(g): serious violence or serious harm. -/
  | seriousViolenceOrHarm
  deriving DecidableEq, Repr

/-- Art. 9: every circumstance. -/
def allCircumstances : List Circumstance :=
  [.vulnerableChild, .familyMember, .cohabitant, .abuseOfTrust, .severalPersons,
   .criminalOrganisation, .previousConviction, .endangeredLife, .seriousViolenceOrHarm]

/-- Art. 9, opening words: circumstances that already form part of the constituent elements of
    the offence (see Assumptions). -/
def constituent : Offence → List Circumstance
  | .a3p5i => [.abuseOfTrust]
  | .a3p5ii => [.vulnerableChild]
  | _ => []

/-- Art. 9 and recital 21: national law must make the circumstance available as aggravating
    for the offence unless it is constituent or, as evaluated at national level, irrelevant. -/
def art9Required (o : Offence) (relevant : Circumstance → Bool) (c : Circumstance) : Bool :=
  !(constituent o).contains c && relevant c

/-- Art. 9: national law complies if every required circumstance is available. -/
def art9Compliant (o : Offence) (relevant available : Circumstance → Bool) : Bool :=
  allCircumstances.all fun c => !art9Required o relevant c || available c

/-- Art. 9: a constituent element is never required as an aggravating circumstance. -/
theorem constituent_not_required (relevant : Circumstance → Bool) :
    art9Required .a3p5i relevant .abuseOfTrust = false := rfl

/-! ## Arts. 11 to 14: confiscation, legal persons, victims -/

/-- Art. 11: seizure and confiscation for the offences of Arts. 3, 4 and 5. -/
def confiscationAvailable (o : Offence) : Bool := o.article ≤ 5

/-- Art. 12: the basis of the liability of a legal person. -/
inductive LiabilityBasis where
  /-- Art. 12(1): offence by a person with a leading position, for the benefit of the entity. -/
  | leadingPosition
  /-- Art. 12(2): lack of supervision or control made the offence possible. -/
  | lackOfSupervision
  deriving DecidableEq, Repr

/-- Art. 12(1)(a) to (c): a leading position rests on a power of representation, an authority to
    take decisions or an authority to exercise control. -/
def leadingPosition (representation decisions control : Bool) : Bool :=
  representation || decisions || control

/-- Art. 13: fines (criminal or non-criminal) are mandatory only under Art. 12(1); under
    Art. 13(2) sanctions or measures must be effective, proportionate and dissuasive. -/
def finesMandatory : LiabilityBasis → Bool
  | .leadingPosition => true
  | .lackOfSupervision => false

/-- Art. 14: offences whose child victims may be spared prosecution for crimes they were
    compelled to commit. -/
def art14List : List Offence := [.a4p2, .a4p3, .a4p5, .a4p6, .a5p6]

/-- Art. 14: authorities are entitled not to prosecute the child victim. -/
def victimNonPunishment (o : Offence) (compelledAsDirectConsequence : Bool) : Bool :=
  art14List.contains o && compelledAsDirectConsequence

/-! ## Art. 15(2): prosecution after the victim reaches majority -/

/-- Art. 15(2): the offences for which prosecution must remain possible after majority; for
    5(6), only serious cases where material under Art. 2(c)(i) or (ii) was used. -/
def afterMajorityRequired (o : Offence) (serious : Bool) (m : Material) : Bool :=
  match o with
  | .a3p2 | .a3p3 | .a3p4 | .a3p5i | .a3p5ii | .a3p5iii | .a3p6 => true
  | .a4p2 | .a4p3 | .a4p5 | .a4p6 | .a4p7 => true
  | .a5p6 => serious && (m == .explicitConduct || m == .sexualOrgans)
  | _ => false

/-- Art. 15(2): the date on which the victim reaches the age of majority (a parameter, see
    Assumptions). -/
def majorityDate (birth : Date) (majorityAge : Nat) : Date :=
  birth.addMonths (12 * majorityAge)

/-- Art. 15(2): the start of the national limitation period. -/
inductive LimitationStart where
  /-- The period runs from the offence. -/
  | offence
  /-- The period runs from the victim's majority. -/
  | majority
  deriving DecidableEq, Repr

/-- Art. 15(2): a national limitation rule, start and length in years. -/
structure Limitation where
  /-- Start of the period. -/
  start : LimitationStart
  /-- Length in years. -/
  years : Nat
  deriving DecidableEq, Repr

/-- Art. 15(2): the expiry of the national limitation period. -/
def Limitation.expiry (l : Limitation) (birth offence : Date) (majorityAge : Nat) : Date :=
  match l.start with
  | .offence => offence.addMonths (12 * l.years)
  | .majority => (majorityDate birth majorityAge).addMonths (12 * l.years)

/-- Art. 15(2): the national rule complies if prosecution is still possible after majority and
    the period is sufficient and commensurate with the gravity (an input). -/
def art15_2Compliant (l : Limitation) (birth offence : Date) (majorityAge : Nat)
    (sufficient : Bool) : Bool :=
  decide (majorityDate birth majorityAge < l.expiry birth offence majorityAge) && sufficient

/-- Art. 15(2): a period that runs from majority never expires before majority. -/
theorem majorityStart_ge {birth : Date} (hb : birth.Valid) (offence : Date) (a years : Nat) :
    majorityDate birth a ≤ (Limitation.mk .majority years).expiry birth offence a := by
  show (majorityDate birth a).toDays ≤ ((majorityDate birth a).addMonths (12 * years)).toDays
  exact Date.toDays_le_addMonths (Date.addMonths_valid hb _) _

/-- Art. 15(2): for an offence committed before majority, a period of the same length running
    from majority ends no earlier than one running from the offence. -/
theorem majorityStart_dominates {birth offence : Date} (hb : birth.Valid) (ho : offence.Valid)
    (a years : Nat) (h : offence ≤ majorityDate birth a) :
    (Limitation.mk .offence years).expiry birth offence a ≤
      (Limitation.mk .majority years).expiry birth offence a :=
  Date.addMonths_mono ho (Date.addMonths_valid hb _) h _

/-! ## Art. 17: jurisdiction -/

/-- Art. 17: the facts relevant to jurisdiction of one Member State. -/
structure JurisdictionFacts where
  /-- The offence concerned. -/
  offence : Offence
  /-- The form of participation (Art. 7). -/
  form : Form
  /-- Art. 17(1)(a): committed in whole or in part within the territory. -/
  inTerritory : Bool
  /-- Art. 17(1)(b): the offender is a national. -/
  offenderNational : Bool
  /-- Art. 17(3): committed by ICT accessed from the territory. -/
  ictAccessedFromTerritory : Bool
  /-- Art. 17(3): for Arts. 3 and 7, ICT jurisdiction is relevant ("in so far as is relevant"). -/
  ictRelevant : Bool
  deriving DecidableEq, Repr

/-- Art. 17(3): offences for which jurisdiction must cover ICT accessed from the territory:
    Arts. 5 and 6, and Arts. 3 and 7 in so far as relevant; Art. 4 is not listed. -/
def ictCovered (f : Form) (o : Offence) (relevant : Bool) : Bool :=
  match f with
  | .principal =>
    match o.article with
    | 5 | 6 => true
    | 3 => relevant
    | _ => false
  | _ => relevant

/-- Art. 17(1) and (3): the Member State must establish jurisdiction. -/
def mandatoryJurisdiction (x : JurisdictionFacts) : Bool :=
  x.inTerritory || x.offenderNational ||
    (x.ictAccessedFromTerritory && ictCovered x.form x.offence x.ictRelevant)

/-- Art. 17(2): further grounds a Member State may establish over offences committed outside
    its territory, informing the Commission. -/
inductive FurtherGround where
  /-- Art. 17(2)(a): against a national or habitual resident. -/
  | victimNationalOrResident
  /-- Art. 17(2)(b): for the benefit of a legal person established in the territory. -/
  | legalPersonEstablished
  /-- Art. 17(2)(c): the offender is a habitual resident. -/
  | offenderHabitualResident
  deriving DecidableEq, Repr

/-- Art. 17(2): establishing a further ground over an offence outside the territory requires
    informing the Commission. -/
def mustInformCommission (_g : FurtherGround) (inTerritory : Bool) : Bool := !inTerritory

/-- Art. 17(4) and (5): conditions national law might attach to prosecution. -/
inductive Condition where
  /-- Art. 17(4): the act is an offence where it was performed. -/
  | doubleCriminality
  /-- Art. 17(5): a report by the victim or a denunciation from the State of the place. -/
  | victimReportOrDenunciation
  deriving DecidableEq, Repr

/-- Art. 17(4): offences for which double criminality may not be required. -/
def art17_4List : List Offence :=
  [.a3p4, .a3p5i, .a3p5ii, .a3p5iii, .a3p6, .a4p2, .a4p3, .a4p5, .a4p6, .a4p7, .a5p6]

/-- Art. 17(4) and (5): whether the Directive leaves the condition open to national law. They
    restrict only the nationality ground (17(1)(b)) for offences outside the territory. -/
def conditionAllowed (c : Condition) (x : JurisdictionFacts) : Bool :=
  if x.inTerritory || !x.offenderNational then true
  else match c with
    | .doubleCriminality => !(x.form == .principal && art17_4List.contains x.offence)
    | .victimReportOrDenunciation => false

/-- Art. 17(5): on the nationality ground, a victim report condition is never allowed. -/
theorem no_victim_report_condition (x : JurisdictionFacts) (h1 : x.inTerritory = false)
    (h2 : x.offenderNational = true) :
    conditionAllowed .victimReportOrDenunciation x = false := by
  simp [conditionAllowed, h1, h2]

/-! ## Art. 18(3): presumption of childhood -/

/-- Art. 18(3): a person whose age is uncertain is presumed a child where there are reasons to
    believe so; a known age decides under Art. 2(a). -/
def treatedAsChild (knownAge : Option Nat) (reasonsToBelieveChild : Bool) : Bool :=
  match knownAge with
  | some a => isChild a
  | none => reasonsToBelieveChild

/-! ## Art. 25: removal and blocking of web pages -/

/-- Art. 25(1): the duty concerning a web page containing or disseminating child pornography. -/
inductive RemovalDuty where
  /-- Art. 25(1): ensure prompt removal (hosted in the territory). -/
  | ensurePromptRemoval
  /-- Art. 25(1): endeavour to obtain removal (hosted outside the territory). -/
  | endeavourRemoval
  deriving DecidableEq, Repr

/-- Art. 25(1): the duty depends on where the page is hosted. -/
def removalDuty (hostedInTerritory : Bool) : RemovalDuty :=
  if hostedInTerritory then .ensurePromptRemoval else .endeavourRemoval

/-- Art. 25(2): a blocking measure, with its safeguards. -/
structure BlockingMeasure where
  /-- Art. 25(2): set by transparent procedures. -/
  transparentProcedure : Bool
  /-- Art. 25(2): limited to what is necessary and proportionate. -/
  necessaryAndProportionate : Bool
  /-- Art. 25(2): users are informed of the reason for the restriction. -/
  usersInformed : Bool
  /-- Art. 25(2): possibility of judicial redress. -/
  judicialRedress : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2): blocking is optional; where taken, it must meet every safeguard. -/
def blockingLawful (m : BlockingMeasure) : Bool :=
  m.transparentProcedure && m.necessaryAndProportionate && m.usersInformed && m.judicialRedress

/-- Art. 25(2): a blocking measure without judicial redress is unlawful. -/
theorem blocking_needs_redress (m : BlockingMeasure) (h : m.judicialRedress = false) :
    blockingLawful m = false := by
  simp [blockingLawful, h]

/-- Art. 25(2): Member States "may" block: compliance with Art. 25 never requires blocking, so
    the duty under Art. 25(1) is the only mandatory one. -/
def blockingRequired : Bool := false

end EuLaw.CriminalProcedure.ChildSexualAbuse
