import EuLawLean.CivilJustice.BrusselsIIb
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1259/2010 (Rome III): law applicable to divorce and legal separation

Council Regulation (EU) No 1259/2010 of 20 December 2010 implementing enhanced cooperation in the
area of the law applicable to divorce and legal separation (OJ L 343, 29.12.2010, p. 10).

ELI: <http://data.europa.eu/eli/reg/2010/1259/oj>. Version used: the original text (CELEX
32010R1259), retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and no
corrigendum. The Regulation is not amended by the participation decisions; their texts were read
on CELLAR in this run:

* Council Decision 2010/405/EU of 12 July 2010 authorising enhanced cooperation (OJ L 189,
  22.7.2010, p. 12), Art. 1: Belgium, Bulgaria, Germany, Spain, France, Italy, Latvia,
  Luxembourg, Hungary, Malta, Austria, Portugal, Romania and Slovenia (14 States; recital 6 of
  the Regulation records that Greece withdrew its request on 3 March 2010).
* Commission Decision 2012/714/EU of 21 November 2012 (OJ L 323, 22.11.2012, p. 18): Lithuania,
  Regulation applicable from 22 May 2014 (Arts. 3 and 4 of the Decision).
* Commission Decision 2014/39/EU of 27 January 2014 (OJ L 23, 28.1.2014, p. 41): Greece, from
  29 July 2015 (Arts. 3 and 4).
* Commission Decision (EU) 2016/1366 of 10 August 2016 (OJ L 216, 11.8.2016, p. 23): Estonia,
  from 11 February 2018 (Arts. 3 and 4).

Each Decision repeats the Art. 18 transitional rules with its own date. No search was made for
a later participation decision. Pending proposals were not checked against their text; none is
modelled.

The Member State type is `BrusselsIa.Country`. Art. 2 is linked to the Brussels IIb Regulation
2019/1111 (`BrusselsIIb.bound`), which replaced Regulation 2201/2003. The entry into force uses
`OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 1(1): divorce and legal separation in situations involving a conflict of laws;
  Art. 1(2)(a) to (h): eight excluded matters, even as preliminary questions.
* Art. 2: the Regulation does not affect Regulation 2201/2003.
* Art. 3(1): participating Member State by virtue of Decision 2010/405/EU or of a decision under
  Art. 331(1) TFEU, second or third subparagraph; Art. 3(2): "court" covers every authority with
  jurisdiction.
* Art. 4: universal application, also the law of a non-participating State.
* Art. 5(1): choice among (a) common habitual residence at conclusion, (b) last common habitual
  residence if one spouse still resides there at conclusion (no time limit), (c) nationality of
  either spouse at conclusion, (d) the law of the forum. Art. 5(2): concluded or modified at the
  latest when the court is seised. Art. 5(3): designation before the court during the proceeding
  if the law of the forum so provides, recorded in court.
* Art. 6: existence and material validity under the putatively chosen law; Art. 6(2): a spouse
  may rely on the law of his habitual residence to show lack of consent.
* Art. 7(1): writing (or durable electronic record), dated, signed by both spouses;
  Art. 7(2) to (4): additional formal requirements of the participating Member State(s) of
  habitual residence at conclusion; either law suffices if the spouses reside in different
  participating Member States.
* Art. 8: in the absence of choice, (a) common habitual residence when the court is seised;
  (b) last common habitual residence, if the residence did not end more than 1 year before the
  seising and one spouse still resides there; (c) common nationality when the court is seised;
  (d) the law of the forum.
* Art. 9(1): conversion of legal separation into divorce under the law applied to the
  separation, unless chosen otherwise under Art. 5; Art. 9(2): Art. 8 if that law does not
  provide for conversion.
* Art. 10: the law of the forum applies if the law applicable under Art. 5 or Art. 8 makes no
  provision for divorce or does not grant one spouse equal access on grounds of sex.
* Art. 11: no renvoi. Art. 12: a provision is refused only if manifestly incompatible with public
  policy. Art. 13: no obligation to pronounce a divorce for a forum without divorce or that does
  not deem the marriage valid.
* Arts. 14 and 15: territorial and inter-personal units; Art. 16: no obligation for internal
  conflicts.
* Art. 17(1): communications by 21 September 2011; Art. 21: Art. 17 applies from 21 June 2011.
* Art. 18(1): proceedings instituted and agreements concluded as from 21 June 2012; an earlier
  agreement is given effect if it complies with Arts. 6 and 7. Art. 18(2): without prejudice to
  agreements under national law where the court was seised before 21 June 2012.
* Art. 19(1): conventions existing at adoption are unaffected; Art. 19(2): the Regulation
  prevails over conventions concluded exclusively between participating Member States.
* Art. 20(1): Commission report by 31 December 2015 and every 5 years thereafter.
* Art. 21: entry into force on the day following publication (29 December 2010), so on
  30 December 2010; application from 21 June 2012; later participants from the date in the
  decision concerned.

## Case law (operative parts read in this run)

* C-372/16 Sahyouni (20 December 2017): Art. 1 must be interpreted as meaning that a divorce
  resulting from a unilateral declaration by one spouse before a religious court is outside the
  substantive scope; paragraph 45 limits the scope to divorces pronounced by a national court or
  by, or under the supervision of, a public authority. The judgment rules on Art. 1, not Art. 10.
* C-249/19 JE (16 July 2020): the words "makes no provision for divorce" in Art. 10 apply only
  where the applicable foreign law makes no provision for divorce in any form; a law that makes
  divorce conditional on a prior legal separation (Italian law in the main proceedings) does
  provide for divorce.
* C-61/24 (20 March 2025): under Art. 8(a) and (b), the status of diplomatic agent and the
  posting preclude, in principle, a habitual residence in the receiving State, unless an overall
  assessment shows the intention to establish the habitual centre of interests there and a
  sufficiently stable presence.

## Assumptions

* Common habitual residence, last common habitual residence and the common nationality of
  Art. 8(c) are explicit inputs, not derived from two `Country` values, because
  `Country.other` lumps several third States together. Recital 22 leaves multiple nationality to
  national law, so with several shared nationalities the input is the one retained under that
  law, or `none`.
* Art. 8(b): "did not end more than 1 year before" is read as "the court is seised on or before
  the day one year (12 calendar months, `Date.addMonths`) after the end of the residence".
  "Still resides" is read as the habitual residence of one spouse.
* Art. 5(1)(d): a designation of the law of a named State counts as a choice of the law of the
  forum when that State's court is seised; a designation of "the law of the forum" is resolved
  to the forum State.
* Art. 7(2) to (4): a State counts as participating if the Regulation applies to it on the date
  the court is seised, not on the date of conclusion.
* Art. 7 does not apply to a designation made before the court under Art. 5(3), which must be
  recorded in court under the law of the forum (Art. 7(1) names only Art. 5(1) and (2)).
* Art. 6 (the putative law and the habitual-residence fallback), the equal-access limb of
  Art. 10, Art. 12 and Arts. 14 to 16 and 19 are modelled over abstract laws, units and
  Boolean findings; whether a law grants equal access, or whether applying the putative law is
  unreasonable, is an input.
* Art. 10 is applied to the law chosen under Art. 5 or designated by Art. 8 (also in a conversion
  falling back on Art. 8 under Art. 9(2)), not to the law carried over under Art. 9(1), which
  Art. 10 does not name.
* Art. 18(1), second subparagraph: an agreement concluded before the date is given effect on the
  same conditions as a later one (Arts. 5 to 7); the date of conclusion then plays no further
  role. The date is the one of the forum State (Art. 21, third paragraph, and the decisions).
* Art. 10 is applied literally whatever the matter: a law that has legal separation but no
  divorce is replaced by the law of the forum also in legal separation proceedings.
* Art. 7(3): a participating State that lays down no additional requirement counts as a law with
  different requirements, so Art. 7(1) alone suffices if either spouse resides there.
* `Country.other` stands for one unnamed third State: a designation of `.state .other` matches
  any `.other` nationality or residence, so tests use it for a single hypothetical State.
* Art. 1 scope follows paragraph 45 of C-372/16: a divorce or separation pronounced by a court
  or by, or under the supervision of, a public authority.
-/

namespace EuLaw.CivilJustice.RomeIII

open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Scope (Art. 1) -/

/-- Art. 1: the matters that can arise in divorce or legal separation proceedings. -/
inductive Matter where
  /-- Art. 1(1): divorce. -/
  | divorce
  /-- Art. 1(1): legal separation. -/
  | legalSeparation
  /-- Art. 1(2)(a): legal capacity of natural persons. -/
  | legalCapacity
  /-- Art. 1(2)(b): existence, validity or recognition of a marriage. -/
  | marriageValidity
  /-- Art. 1(2)(c): annulment of a marriage. -/
  | annulment
  /-- Art. 1(2)(d): name of the spouses. -/
  | spousesName
  /-- Art. 1(2)(e): property consequences of the marriage. -/
  | propertyConsequences
  /-- Art. 1(2)(f): parental responsibility. -/
  | parentalResponsibility
  /-- Art. 1(2)(g): maintenance obligations. -/
  | maintenance
  /-- Art. 1(2)(h): trusts or successions. -/
  | trustsOrSuccessions
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): only divorce and legal separation are covered; the eight matters of
    Art. 1(2) are excluded even as preliminary questions. -/
def Matter.covered : Matter → Bool
  | .divorce | .legalSeparation => true
  | _ => false

/-- Art. 1(2): the excluded matters. -/
def excludedMatters : List Matter :=
  [.legalCapacity, .marriageValidity, .annulment, .spousesName, .propertyConsequences,
    .parentalResponsibility, .maintenance, .trustsOrSuccessions]

/-- Art. 1(2): eight excluded matters, none of them covered. -/
theorem excludedMatters_spec :
    excludedMatters.length = 8 ∧ ∀ m ∈ excludedMatters, m.covered = false := by
  decide

/-! ## Participating Member States and dates (Arts. 3, 17, 18, 20 and 21) -/

/-- Art. 21, second paragraph, and Art. 18(1): the date of application, 21 June 2012. -/
def startDate : Date := ⟨2012, 6, 21⟩

/-- Art. 3(1) and Art. 21, third paragraph: the date from which the Regulation applies to a
    participating Member State (Decision 2010/405/EU for the 14 original States, Commission
    Decisions 2012/714/EU, 2014/39/EU and (EU) 2016/1366 for Lithuania, Greece and Estonia);
    `none` for a State that does not participate. -/
def participationDate : Country → Option Date
  | .BE | .BG | .DE | .ES | .FR | .IT | .LV | .LU | .HU | .MT | .AT | .PT | .RO | .SI =>
    some startDate
  | .LT => some ⟨2014, 5, 22⟩
  | .EL => some ⟨2015, 7, 29⟩
  | .EE => some ⟨2018, 2, 11⟩
  | _ => none

/-- Art. 3(1): participating Member State. -/
def participating (c : Country) : Bool := (participationDate c).isSome

/-- Art. 3(1): the 17 participating Member States. -/
def participatingStates : List Country :=
  [BE, BG, DE, ES, FR, IT, LV, LU, HU, MT, AT, PT, RO, SI, .LT, EL, EE]

/-- Art. 3(1): `participatingStates` lists exactly the participating Member States. -/
theorem mem_participatingStates (c : Country) :
    participating c = true ↔ c ∈ participatingStates := by
  cases c <;> decide

/-- Art. 3(1): 14 States under Decision 2010/405/EU plus Lithuania, Greece and Estonia. -/
theorem participatingStates_length : participatingStates.length = 17 := rfl

/-- Art. 2: every participating Member State is bound by the Brussels IIb Regulation 2019/1111
    (which replaced Regulation 2201/2003), so the jurisdiction rules keep applying alongside. -/
theorem participating_bound (c : Country) (h : participating c = true) :
    BrusselsIIb.bound c = true := by
  cases c <;> simp_all [participating, participationDate] <;> decide

/-- Art. 4 (helper): third States and Denmark, Ireland and others do not participate. -/
theorem not_participating_examples :
    participating US = false ∧ participating IE = false ∧ participating NL = false ∧
      participating DK = false := by
  decide

/-- Art. 18(1) and Art. 21: the Regulation applies in the forum State to proceedings instituted
    on or after the date that applies to that State. -/
def appliesTo (forum : Country) (d : Date) : Bool :=
  match participationDate forum with
  | some s => decide (s ≤ d)
  | none => false

/-- Art. 18(1): applicability in time is monotone in the date of seising. -/
theorem appliesTo_mono {f : Country} {a b : Date} (h : appliesTo f a = true) (hab : a ≤ b) :
    appliesTo f b = true := by
  unfold appliesTo at *
  cases hp : participationDate f with
  | none => simp [hp] at h
  | some s =>
    simp only [hp, decide_eq_true_eq] at h ⊢
    exact Nat.le_trans h hab

/-- Art. 18(1): the Regulation never applies before 21 June 2012. -/
theorem appliesTo_startDate {f : Country} {d : Date} (h : appliesTo f d = true) :
    startDate ≤ d := by
  unfold appliesTo at h
  cases f <;> simp [participationDate] at h <;>
    exact Nat.le_trans (by decide) h

/-- Arts. 18 and 21 with the decisions: the four application dates are in order. -/
theorem dates_ordered :
    startDate < ⟨2014, 5, 22⟩ ∧ (⟨2014, 5, 22⟩ : Date) < ⟨2015, 7, 29⟩ ∧
      (⟨2015, 7, 29⟩ : Date) < ⟨2018, 2, 11⟩ := by
  decide

/-- Art. 21: publication in OJ L 343 of 29 December 2010. -/
def published : Date := ⟨2010, 12, 29⟩

/-- Art. 21, first paragraph: entry into force on the day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 21: the Regulation entered into force on 30 December 2010. -/
theorem inForce_eq : inForce = ⟨2010, 12, 30⟩ := by decide

/-- Art. 21, second paragraph: Art. 17 applies from 21 June 2011. -/
def art17AppliesFrom : Date := ⟨2011, 6, 21⟩

/-- Art. 17(1): communication of the national provisions by 21 September 2011. -/
def art17Deadline : Date := ⟨2011, 9, 21⟩

/-- Art. 20(1): the `n`th report on the application, by 31 December 2015 and every 5 years
    thereafter (`n = 0` is the first report). -/
def reviewDate (n : Nat) : Date := ⟨2015 + 5 * n, 12, 31⟩

/-- Arts. 17, 18, 20 and 21: Art. 17 applies before its deadline and before the general date,
    and the first review falls after it. -/
theorem art17_dates :
    inForce < art17AppliesFrom ∧ art17AppliesFrom < art17Deadline ∧ art17Deadline < startDate ∧
      startDate < reviewDate 0 := by
  decide

/-! ## Facts of the spouses (Arts. 5, 7 and 8) -/

/-- Arts. 5, 7 and 8: the connecting facts of the spouses at a given time (conclusion of the
    agreement, or seising of the court). -/
structure Snapshot where
  /-- Art. 7(2) to (4): State of habitual residence of the first spouse. -/
  residenceA : Country
  /-- Art. 7(2) to (4): State of habitual residence of the second spouse. -/
  residenceB : Country
  /-- Arts. 5(1)(a) and 8(a): the State where both spouses are habitually resident, if any. -/
  commonResidence : Option Country := none
  /-- Arts. 5(1)(b) and 8(b): the State where the spouses were last habitually resident. -/
  lastCommonResidence : Option Country := none
  /-- Arts. 5(1)(b) and 8(b): one of the spouses still resides there. -/
  oneStillResides : Bool := false
  /-- Art. 8(b): the day the last common habitual residence ended. -/
  lastCommonEnded : Option Date := none
  /-- Art. 5(1)(c): nationalities of the first spouse. -/
  nationalitiesA : List Country := []
  /-- Art. 5(1)(c): nationalities of the second spouse. -/
  nationalitiesB : List Country := []
  /-- Art. 8(c) and recital 22: the common nationality retained (national law decides between
      several), if any. -/
  commonNationality : Option Country := none
  deriving Repr

/-! ## Choice of law (Arts. 5 to 7) -/

/-- Art. 5(1): what the spouses designate. -/
inductive Designation where
  /-- Art. 5(1)(a) to (c), or (d) if it is the forum State: the law of a named State. -/
  | state (c : Country)
  /-- Art. 5(1)(d): the law of the forum, whatever court is seised. -/
  | lawOfForum
  deriving DecidableEq, Repr

/-- Art. 5(1)(d): the State whose law a designation points to, given the forum. -/
def Designation.resolve (forum : Country) : Designation → Country
  | .state c => c
  | .lawOfForum => forum

/-- Art. 5(1): the four laws the spouses may choose, assessed at the time the agreement is
    concluded (`s`), the law of the forum being that of the court seised. -/
def permitted (s : Snapshot) (forum : Country) : Designation → Bool
  | .lawOfForum => true
  | .state c =>
    s.commonResidence == some c ||
      (s.lastCommonResidence == some c && s.oneStillResides) ||
      s.nationalitiesA.contains c || s.nationalitiesB.contains c ||
      c == forum

/-- Art. 5: an agreement on the applicable law. -/
structure Agreement where
  /-- Art. 5(1): the law designated. -/
  designation : Designation
  /-- Art. 5(2): the date of conclusion (or of the last modification). -/
  concluded : Date
  /-- Art. 5(1): the facts at the time the agreement is concluded. -/
  atConclusion : Snapshot
  /-- Art. 7(1): in writing, or by electronic means providing a durable record. -/
  writing : Bool := true
  /-- Art. 7(1): dated. -/
  dated : Bool := true
  /-- Art. 7(1): signed by both spouses. -/
  signedByBoth : Bool := true
  /-- Art. 7(2) to (4): the State lays down additional formal requirements for this agreement. -/
  extraRequired : Country → Bool := fun _ => false
  /-- Art. 7(2) to (4): the agreement satisfies that State's additional requirements. -/
  extraMet : Country → Bool := fun _ => false
  /-- Art. 6: existence and material validity, including consent (Art. 6(2)), as an input. -/
  materiallyValid : Bool := true
  /-- Art. 5(3): designation made before the court during the proceeding. -/
  beforeCourt : Bool := false
  /-- Art. 5(3): the designation is recorded in court under the law of the forum. -/
  recorded : Bool := false

/-- Art. 7(2) to (4) (helper): the agreement meets the additional formal requirements of
    State `c`, if it lays any down. -/
def Agreement.meets (a : Agreement) (c : Country) : Bool := !a.extraRequired c || a.extraMet c

/-- Art. 7: formal validity of an agreement under Art. 5(1) and (2). A State counts as
    participating if the Regulation applies to it on `seised` (see Assumptions). If both spouses
    reside in the same participating State, its requirements apply (Art. 7(2)); in two different
    participating States, either suffices (Art. 7(3)); if only one resides in a participating
    State, its requirements apply (Art. 7(4)); otherwise Art. 7(1) alone. -/
def Agreement.formallyValid (a : Agreement) (seised : Date) : Bool :=
  let ra := a.atConclusion.residenceA
  let rb := a.atConclusion.residenceB
  let pa := appliesTo ra seised
  let pb := appliesTo rb seised
  a.writing && a.dated && a.signedByBoth &&
    (if pa && pb then a.meets ra || a.meets rb
     else if pa then a.meets ra
     else if pb then a.meets rb
     else true)

/-- Art. 7(1): writing, date and both signatures are always required. -/
theorem formallyValid_basic {a : Agreement} {d : Date} (h : a.formallyValid d = true) :
    a.writing = true ∧ a.dated = true ∧ a.signedByBoth = true := by
  simp only [Agreement.formallyValid, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2⟩

/-- Art. 7(1): where neither spouse resides in a participating State, Art. 7(1) suffices. -/
theorem formallyValid_nonParticipating {a : Agreement} {d : Date}
    (ha : appliesTo a.atConclusion.residenceA d = false)
    (hb : appliesTo a.atConclusion.residenceB d = false)
    (hw : a.writing = true) (hd : a.dated = true) (hs : a.signedByBoth = true) :
    a.formallyValid d = true := by
  simp [Agreement.formallyValid, ha, hb, hw, hd, hs]

/-- Art. 7(2): spouses resident in the same participating State must meet its additional
    requirements. -/
theorem formallyValid_sameState {a : Agreement} {d : Date}
    (hr : a.atConclusion.residenceA = a.atConclusion.residenceB)
    (hp : appliesTo a.atConclusion.residenceA d = true)
    (h : a.formallyValid d = true) : a.meets a.atConclusion.residenceA = true := by
  simp only [Agreement.formallyValid, ← hr, hp, Bool.and_self, ↓reduceIte, Bool.or_self,
    Bool.and_eq_true] at h
  exact h.2

/-- Art. 5(2) and (3): the timing and form of the designation. Before the court only if the law
    of the forum so provides and the designation is recorded (Art. 5(3)); otherwise concluded at
    the latest when the court is seised (Art. 5(2)) and formally valid (Art. 7). -/
def Agreement.timelyAndFormal (a : Agreement) (seised : Date) (forumAllowsInCourt : Bool) :
    Bool :=
  if a.beforeCourt then forumAllowsInCourt && a.recorded
  else decide (a.concluded ≤ seised) && a.formallyValid seised

/-! ## Applicable law (Arts. 8 to 11) -/

/-- Art. 8: the connecting factor that designated the law. -/
inductive Rung where
  /-- Art. 8(a): common habitual residence when the court is seised. -/
  | commonResidence
  /-- Art. 8(b): last common habitual residence, ended at most 1 year before. -/
  | lastCommonResidence
  /-- Art. 8(c): common nationality when the court is seised. -/
  | commonNationality
  /-- Art. 8(d): the State where the court is seised. -/
  | forum
  deriving DecidableEq, Repr

/-- Art. 8(b): the last common habitual residence still counts, if the residence did not end
    more than 1 year before the court was seised and one spouse still resides there. -/
def art8b (s : Snapshot) (seised : Date) : Option Country :=
  match s.lastCommonResidence, s.lastCommonEnded with
  | some x, some e => if s.oneStillResides && decide (seised ≤ e.addMonths 12) then some x else none
  | _, _ => none

/-- Art. 8(c) and (d): common nationality, failing that the forum. -/
def art8cd (s : Snapshot) (forum : Country) : Country × Rung :=
  match s.commonNationality with
  | some x => (x, .commonNationality)
  | none => (forum, .forum)

/-- Art. 8: the cascade (a) to (d), evaluated when the court is seised (`s`). Total: (d) always
    gives a law. -/
def art8 (s : Snapshot) (forum : Country) (seised : Date) : Country × Rung :=
  match s.commonResidence with
  | some x => (x, .commonResidence)
  | none =>
    match art8b s seised with
    | some x => (x, .lastCommonResidence)
    | none => art8cd s forum

/-- Art. 8(a): a common habitual residence decides. -/
theorem art8_a {s : Snapshot} {x : Country} (h : s.commonResidence = some x) (f : Country)
    (d : Date) : art8 s f d = (x, .commonResidence) := by
  simp [art8, h]

/-- Art. 8(d): the forum is reached only when (a) to (c) all fail. -/
theorem art8_forum_iff (s : Snapshot) (f : Country) (d : Date) :
    (art8 s f d).2 = .forum ↔
      s.commonResidence = none ∧ art8b s d = none ∧ s.commonNationality = none := by
  unfold art8 art8cd
  cases s.commonResidence <;> cases art8b s d <;> cases s.commonNationality <;> simp

/-- Art. 8(b): the last residence is never used if the seising is more than a year after it
    ended. -/
theorem art8b_late {s : Snapshot} {e d : Date} (he : s.lastCommonEnded = some e)
    (hl : e.addMonths 12 < d) : art8b s d = none := by
  unfold art8b
  cases hx : s.lastCommonResidence with
  | none => rfl
  | some x =>
    simp only [he]
    have : ¬ (d ≤ e.addMonths 12) := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hl h)
    simp [this]

/-- Art. 10: facts about the content of national laws (inputs, not modelled). -/
structure LawInfo where
  /-- Art. 10 and C-249/19: the law provides for divorce in some form. -/
  providesDivorce : Country → Bool
  /-- Art. 10: the law grants both spouses equal access to divorce or legal separation
      regardless of sex. -/
  equalAccess : Country → Bool := fun _ => true
  /-- Art. 9(2): the law provides for conversion of legal separation into divorce. -/
  providesConversion : Country → Bool := fun _ => true
  /-- C-249/19: the law makes divorce conditional on a prior legal separation (irrelevant to
      Art. 10). -/
  requiresPriorSeparation : Country → Bool := fun _ => false
  /-- Art. 11: what the private international law of the State would refer to (ignored). -/
  conflictRules : Country → Option Country := fun _ => none

/-- Art. 10: the law of the forum replaces a law that makes no provision for divorce in any form
    (C-249/19) or does not grant equal access on grounds of sex. -/
def art10 (L : LawInfo) (forum x : Country) : Country :=
  if L.providesDivorce x && L.equalAccess x then x else forum

/-- Art. 10: the result is either the designated law or the law of the forum. -/
theorem art10_cases (L : LawInfo) (f x : Country) : art10 L f x = x ∨ art10 L f x = f := by
  unfold art10; split <;> simp

/-- Art. 10: nothing changes when the designated law is the forum's own. -/
theorem art10_forum (L : LawInfo) (f : Country) : art10 L f f = f := by
  unfold art10; split <;> rfl

/-- Art. 10 and C-249/19: a law that provides for divorce, even only after a prior legal
    separation, and grants equal access, is applied. -/
theorem art10_keeps {L : LawInfo} {x : Country} (hd : L.providesDivorce x = true)
    (he : L.equalAccess x = true) (f : Country) : art10 L f x = x := by
  simp [art10, hd, he]

/-- Art. 10 and C-249/19: more restrictive conditions, such as a prior legal separation, never
    trigger the law of the forum. -/
theorem art10_ignores_conditions (L : LawInfo) (r : Country → Bool) (f x : Country) :
    art10 { L with requiresPriorSeparation := r } f x = art10 L f x := rfl

/-- Art. 10: a law without divorce gives way to the law of the forum. -/
theorem art10_noDivorce {L : LawInfo} {x : Country} (h : L.providesDivorce x = false)
    (f : Country) : art10 L f x = f := by
  simp [art10, h]

/-! ## The case and the pipeline -/

/-- Arts. 1, 5, 8, 9 and 18: a divorce or legal separation case before a court. -/
structure Case where
  /-- Art. 1: the matter. -/
  matter : Matter := .divorce
  /-- Art. 1(1): the situation involves a conflict of laws. -/
  conflictOfLaws : Bool := true
  /-- Art. 1(1) and C-372/16: pronounced by a court or by, or under the supervision of, a public
      authority (not a private unilateral declaration before a religious court). -/
  publicAuthority : Bool := true
  /-- Art. 3(2): the State of the court seised. -/
  forum : Country
  /-- Arts. 8 and 18: the date the court is seised. -/
  seised : Date
  /-- Art. 8: the facts when the court is seised. -/
  atSeisure : Snapshot
  /-- Art. 5: the agreement on the applicable law, if any. -/
  agreement : Option Agreement := none
  /-- Art. 5(3): the law of the forum allows designation before the court. -/
  forumAllowsInCourt : Bool := false
  /-- Art. 9: for a conversion of legal separation into divorce, the law applied to the
      separation. -/
  conversionOf : Option Country := none

/-- Art. 1(1) and C-372/16: the case is within the substantive scope. -/
def Case.inScope (c : Case) : Bool := c.conflictOfLaws && c.matter.covered && c.publicAuthority

/-- Art. 18(1) first subparagraph and Art. 21: the case is within the Regulation in scope and
    in time. -/
def Case.governed (c : Case) : Bool := c.inScope && appliesTo c.forum c.seised

/-- Arts. 5 to 7 and Art. 18(1), second subparagraph: the agreement is a valid choice. -/
def Case.validChoice (c : Case) (a : Agreement) : Bool :=
  permitted a.atConclusion c.forum a.designation && a.materiallyValid &&
    a.timelyAndFormal c.seised c.forumAllowsInCourt

/-- Art. 5: the State whose law the spouses validly chose, if any. -/
def Case.choice (c : Case) : Option Country :=
  match c.agreement with
  | some a => if c.validChoice a then some (a.designation.resolve c.forum) else none
  | none => none

/-- Arts. 8 and 10: the law applicable in the absence of a valid choice. -/
def Case.objective (c : Case) (L : LawInfo) : Country :=
  art10 L c.forum (art8 c.atSeisure c.forum c.seised).1

/-- Arts. 5, 8, 9 and 10: the law applicable to the divorce or legal separation, or `none` if
    the case is outside the Regulation (Arts. 1 and 18). Art. 11: the result is the State's law
    other than its private international law, so `LawInfo.conflictRules` is never read. -/
def Case.applicableLaw (c : Case) (L : LawInfo) : Option Country :=
  if c.governed then
    match c.choice with
    | some x => some (art10 L c.forum x)
    | none =>
      match c.conversionOf with
      | some sep => if L.providesConversion sep then some sep else some (c.objective L)
      | none => some (c.objective L)
  else none

/-- Arts. 1 and 18: a law is designated exactly when the case is governed by the Regulation. -/
theorem applicableLaw_isSome (c : Case) (L : LawInfo) :
    (c.applicableLaw L).isSome = c.governed := by
  unfold Case.applicableLaw
  cases hg : c.governed
  · simp
  · simp only [↓reduceIte]
    split
    · rfl
    · split
      · split <;> rfl
      · rfl

/-- Art. 1 and C-372/16: a private divorce before a religious court is outside the Regulation. -/
theorem privateDivorce_outside (c : Case) (L : LawInfo) (h : c.publicAuthority = false) :
    c.applicableLaw L = none := by
  simp [Case.applicableLaw, Case.governed, Case.inScope, h]

/-- Art. 1(2): an excluded matter gets no law under the Regulation. -/
theorem excluded_outside (c : Case) (L : LawInfo) (h : c.matter.covered = false) :
    c.applicableLaw L = none := by
  simp [Case.applicableLaw, Case.governed, Case.inScope, h]

/-- Art. 18(1): proceedings instituted before the forum's date are outside the Regulation. -/
theorem early_outside (c : Case) (L : LawInfo) (h : appliesTo c.forum c.seised = false) :
    c.applicableLaw L = none := by
  simp [Case.applicableLaw, Case.governed, h]

/-- Art. 5: a valid choice designates one of the four laws of Art. 5(1). -/
theorem choice_permitted {c : Case} {x : Country} (h : c.choice = some x) :
    ∃ a, c.agreement = some a ∧ permitted a.atConclusion c.forum a.designation = true ∧
      x = a.designation.resolve c.forum := by
  unfold Case.choice at h
  cases ha : c.agreement with
  | none => simp [ha] at h
  | some a =>
    simp only [ha] at h
    by_cases hv : c.validChoice a = true
    · simp only [hv, ↓reduceIte, Option.some.injEq] at h
      refine ⟨a, rfl, ?_, h.symm⟩
      simp only [Case.validChoice, Bool.and_eq_true] at hv
      exact hv.1.1
    · simp [hv] at h

/-- Arts. 5 and 8: a valid choice prevails over the Art. 8 cascade (subject to Art. 10). -/
theorem choice_prevails {c : Case} {x : Country} (L : LawInfo) (hg : c.governed = true)
    (h : c.choice = some x) : c.applicableLaw L = some (art10 L c.forum x) := by
  simp [Case.applicableLaw, hg, h]

/-- Art. 9(1): without a choice, a conversion keeps the law applied to the separation if that
    law provides for conversion. -/
theorem conversion_keeps {c : Case} {sep : Country} {L : LawInfo} (hg : c.governed = true)
    (hc : c.choice = none) (hs : c.conversionOf = some sep) (hp : L.providesConversion sep = true) :
    c.applicableLaw L = some sep := by
  simp [Case.applicableLaw, hg, hc, hs, hp]

/-- Art. 9(2): if the separation law does not provide for conversion, Art. 8 applies. -/
theorem conversion_falls_back {c : Case} {sep : Country} {L : LawInfo} (hg : c.governed = true)
    (hc : c.choice = none) (hs : c.conversionOf = some sep)
    (hp : L.providesConversion sep = false) : c.applicableLaw L = some (c.objective L) := by
  simp [Case.applicableLaw, hg, hc, hs, hp]

/-- Art. 11: the private international law of the designated State plays no role (no renvoi). -/
theorem no_renvoi (c : Case) (L : LawInfo) (r : Country → Option Country) :
    c.applicableLaw { L with conflictRules := r } = c.applicableLaw L := rfl

/-- Art. 18(1), second subparagraph: an agreement concluded before 21 June 2012 (or before the
    forum's date) is given effect on the same conditions as a later one: once the agreement is
    concluded no later than the seising (Art. 5(2)), its date of conclusion changes nothing. -/
theorem validChoice_date_irrelevant (c : Case) (a : Agreement) (d : Date)
    (h1 : a.concluded ≤ c.seised) (h2 : d ≤ c.seised) :
    c.validChoice { a with concluded := d } = c.validChoice a := by
  simp [Case.validChoice, Agreement.timelyAndFormal, Agreement.formallyValid, Agreement.meets,
    h1, h2]

/-- Art. 4 (helper for the witness): spouses habitually resident in the United States before a
    German court. -/
def usCouple : Case where
  forum := DE
  seised := ⟨2026, 5, 4⟩
  atSeisure := { residenceA := US, residenceB := US, commonResidence := some US }

/-- Art. 4 (non-vacuity witness): the couple gets United States law, the law of a
    non-participating State. -/
theorem universal_witness :
    usCouple.applicableLaw { providesDivorce := fun _ => true } = some US ∧
      participating US = false := by
  decide

/-- Arts. 5(1)(b) and 8(b) (helper for the counterexample): the last common residence in France
    ended on 1 January 2015; one spouse still lives there. -/
def oldSplit : Snapshot where
  residenceA := FR
  residenceB := IT
  lastCommonResidence := some FR
  oneStillResides := true
  lastCommonEnded := some ⟨2015, 1, 1⟩

/-- Arts. 5(1)(b) and 8(b) (counterexample): a last common residence that ended more than a year
    ago can still be chosen, but no longer designates the law under Art. 8(b). -/
theorem art5b_without_time_limit :
    permitted oldSplit IT (.state FR) = true ∧ art8b oldSplit ⟨2026, 1, 1⟩ = none := by
  decide

/-! ## Public policy and differences in national law (Arts. 12 and 13) -/

/-- Art. 12: degree of incompatibility of a provision with the public policy of the forum. -/
inductive Incompatibility where
  /-- Compatible. -/
  | none
  /-- Incompatible, but not manifestly. -/
  | mere
  /-- Manifestly incompatible. -/
  | manifest
  deriving DecidableEq, Repr

/-- Art. 12: a provision of the designated law may be refused only if its application is
    manifestly incompatible with the public policy of the forum. -/
def mayRefuse : Incompatibility → Bool
  | .manifest => true
  | _ => false

/-- Art. 12: refusal requires manifest incompatibility. -/
theorem mayRefuse_iff (i : Incompatibility) : mayRefuse i = true ↔ i = .manifest := by
  cases i <;> decide

/-- Art. 13: a court of a participating Member State whose law does not provide for divorce, or
    does not deem the marriage valid for divorce proceedings, is not obliged to pronounce a
    divorce. -/
def mayDeclineDivorce (forumProvidesDivorce forumDeemsMarriageValid : Bool) : Bool :=
  !forumProvidesDivorce || !forumDeemsMarriageValid

/-! ## Multi-unit States and internal conflicts (Arts. 14 to 16) -/

/-- Art. 14(c): the territorial unit referred to by nationality: designated by the law of the
    State, failing rules chosen by the parties, failing choice the closest connection. -/
def art14c {α : Type} (byStateLaw byParties : Option α) (closest : α) : α :=
  byStateLaw.getD (byParties.getD closest)

/-- Art. 15: the legal system of a State with inter-personal conflicts: the one designated by
    the rules in force there, failing which the closest connection. -/
def art15 {α : Type} (byStateRules : Option α) (closest : α) : α :=
  byStateRules.getD closest

/-- Art. 14(c): the State's own rules prevail over the parties' choice. -/
theorem art14c_state {α : Type} (u : α) (p : Option α) (cl : α) : art14c (some u) p cl = u := rfl

/-- Art. 16: a participating Member State with several systems need not apply the Regulation to
    conflicts arising solely between them. -/
def requiredForInternalConflict (solelyInternal : Bool) : Bool := !solelyInternal

/-! ## Conventions (Art. 19) and habitual residence (C-61/24) -/

/-- Art. 19: an international convention laying down conflict rules on divorce or separation
    keeps applying if a participating Member State was a party at adoption, except, as between
    participating Member States, one concluded exclusively between them (Art. 19(2)). -/
def conventionApplies (partyAtAdoption exclusivelyBetweenParticipating : Bool) : Bool :=
  partyAtAdoption && !exclusivelyBetweenParticipating

/-- Art. 8(a) and (b), C-61/24: the posting of a diplomatic agent precludes in principle a
    habitual residence in the receiving State, unless there is both the intention to establish
    the habitual centre of interests there and a sufficiently stable presence. For other spouses
    the general test applies (`true`: not precluded). -/
def residenceNotPrecluded (diplomaticPosting intentionCentre stablePresence : Bool) : Bool :=
  !diplomaticPosting || (intentionCentre && stablePresence)

/-- C-61/24: both conditions are needed to overcome the presumption. -/
theorem diplomat_needs_both (i s : Bool) (h : residenceNotPrecluded true i s = true) :
    i = true ∧ s = true := by
  cases i <;> cases s <;> simp_all [residenceNotPrecluded]

/-! ## Completion: Arts. 2, 6, 12 to 17, 19 and 20 -/

/-- Art. 6(1): consent and material validity are judged under the law that would govern the
agreement if it were valid (the putative law), given as a function of the agreement. -/
def putativeLaw {α β : Type} (governingIfValid : β → α) (agreement : β) : α :=
  governingIfValid agreement

/-- Art. 6(2): to show that he did not consent, a spouse may instead rely on the law of his
habitual residence when the court is seised, if applying the putative law to his conduct would
not be reasonable. -/
def consentLaw {α : Type} (putative residenceAtSeisin : α) (putativeUnreasonable : Bool) : α :=
  if putativeUnreasonable then residenceAtSeisin else putative

theorem consent_default {α : Type} (p r : α) : consentLaw p r false = p := rfl
theorem consent_fallback {α : Type} (p r : α) : consentLaw p r true = r := rfl

/-- Art. 12: a mere incompatibility never allows refusal. -/
theorem mere_not_enough : mayRefuse .mere = false := rfl

/-- Art. 13: a forum that provides for divorce and deems the marriage valid cannot decline. -/
theorem art13_no_decline : mayDeclineDivorce true true = false := rfl

/-- Art. 14(a): a reference to the law of a multi-unit State is to the law of the relevant unit;
Art. 14(b): habitual residence in that State is residence in a unit. -/
def art14a {σ υ L : Type} (lawOfUnit : υ → L) (relevantUnit : σ → υ) (s : σ) : L :=
  lawOfUnit (relevantUnit s)

def art14b {υ : Type} (residenceUnit : υ) : υ := residenceUnit

/-- Art. 14(c): failing State rules, the parties' choice; failing that, the closest connection. -/
theorem art14c_choice {α : Type} (p cl : α) : art14c none (some p) cl = p := rfl

theorem art14c_closest {α : Type} (cl : α) : art14c (none : Option α) none cl = cl := rfl

/-- Art. 15: without rules in force, the closest connection. -/
theorem art15_closest {α : Type} (cl : α) : art15 (none : Option α) cl = cl := rfl

/-- Art. 17(1): the two items communicated, and Art. 17(2): published through the European
Judicial Network in civil and commercial matters. -/
inductive Art17Item where
  /-- Art. 17(1)(a): formal requirements for choice-of-law agreements under Art. 7(2) to (4). -/
  | formalRequirements
  /-- Art. 17(1)(b): possibility of designating the law before the court under Art. 5(3). -/
  | designationBeforeCourt
  deriving DecidableEq, Repr

def art17Publication : String := "European Judicial Network in civil and commercial matters"

/-- Art. 17(1) second subparagraph: later changes are also communicated. -/
def mustCommunicateChange (provisionChanged : Bool) : Bool := provisionChanged

/-- Art. 19(1): the relevant moment for existing conventions is the adoption of the Regulation or
of a participation decision under Art. 331(1) TFEU. -/
def conventionCutoff (participationDecision : Option Date) : Date :=
  participationDecision.getD ⟨2010, 12, 20⟩

theorem cutoff_original : conventionCutoff none = ⟨2010, 12, 20⟩ := rfl

/-- Art. 19(2): a convention between participating States only gives way to the Regulation. -/
theorem exclusive_convention_yields (p : Bool) : conventionApplies p true = false := by
  cases p <;> rfl

/-- Art. 20(1): reports go to the Parliament, the Council and the EESC; Art. 20(2): participating
Member States communicate information on their courts' application. -/
def reportAddressees : List String :=
  ["European Parliament", "Council", "European Economic and Social Committee"]

theorem second_report : reviewDate 1 = ⟨2020, 12, 31⟩ := rfl

end EuLaw.CivilJustice.RomeIII
