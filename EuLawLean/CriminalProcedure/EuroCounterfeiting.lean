import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Economy.Euro
import EuLawLean.CriminalProcedure.Terrorism

/-!
# Directive 2014/62/EU on the protection of the euro and other currencies against counterfeiting

Source: Directive 2014/62/EU of the European Parliament and of the Council of 15 May 2014 on the
protection of the euro and other currencies against counterfeiting by criminal law, and replacing
Council Framework Decision 2000/383/JHA, OJ L 151, 21.5.2014, p. 1,
ELI <http://data.europa.eu/eli/dir/2014/62/oj>, CELEX `32014L0062`, read on EUR-Lex.

## Version used

Consolidated version `02014L0062-20241104` (ELI <http://data.europa.eu/eli/dir/2014/62/2024-11-04>),
the latest, which EUR-Lex marks as in force. Its only amending act is Directive (EU) 2024/2808 of
23 October 2024 (OJ L, 2024/2808, 4.11.2024), which deleted Art. 11 (statistics: data on offences,
prosecutions and convictions at least every two years). Art. 11 is therefore not modelled.

Denmark is not bound (recital, Protocol No 22, Arts. 1 and 2). Ireland notified its wish to take
part and is bound (Protocol No 21, Art. 3). The United Kingdom did not take part (Protocol No 21);
it is no longer a Member State and is not modelled. The Member States are modelled as the
participating Member States of Regulation (EC) No 974/98 (`Economy.Euro.Country`, with their
euro adoption dates), Denmark, and the other non-participating Member States. From `Terrorism`
the types `Entity` (same definition of legal person, Art. 2(b) here) and `LeadingBasis`
(Art. 6(1)(a) to (c) here) are reused.

## Checked figures and rules

* Art. 1: minimum rules on offences and sanctions.
* Art. 2: (a) currency: notes and coins whose circulation is legally authorised, euro notes and
  coins under Regulation 974/98 included; (b) legal person, States, public bodies exercising State
  authority and public international organisations excluded.
* Art. 3(1), committed intentionally: (a) fraudulent making or altering of currency, whatever
  means are employed; (b) fraudulent uttering of counterfeit currency; (c) import, export,
  transport, receiving or obtaining of counterfeit currency with a view to uttering it and with
  knowledge that it is counterfeit; (d) fraudulent making, receiving, obtaining or possession of
  (i) instruments, articles, computer programs and data and other means peculiarly adapted for
  counterfeiting or altering currency, or (ii) security features such as holograms and watermarks.
* Art. 3(2): (a) to (c) also for notes or coins made with legal facilities or materials in
  violation of the rights or conditions of issue. Art. 3(3): paragraphs 1 and 2 also for notes and
  coins not yet issued but designated for circulation as legal tender.
* Art. 4: incitement and aiding and abetting for all Art. 3 offences (4(1)); attempt for
  Art. 3(1)(a) to (c), Art. 3(2), and Art. 3(3) in relation to (a) to (c) (4(2)); not for (d).
* Art. 5: effective, proportionate and dissuasive sanctions for Arts. 3 and 4 (5(1)); a maximum
  sanction providing for imprisonment for Art. 3(1)(d), Art. 3(2), and Art. 3(3) relating to (d)
  (5(2)); a maximum term of at least eight years for Art. 3(1)(a) and Art. 3(3) relating to (a)
  (5(3)); at least five years for Art. 3(1)(b), (c) and Art. 3(3) relating to them (5(4));
  other sanctions, fines and imprisonment included, may be provided for uttering under
  Art. 3(1)(b) where the counterfeit was received without knowledge but passed on with knowledge
  (5(5)). The enacting terms have no de minimis or low-value threshold.
* Art. 6: liability of legal persons for offences committed for their benefit by a person with a
  leading position (representation, decisions, control) (6(1)) or made possible by lack of
  supervision or control (6(2)); natural persons remain prosecutable (6(3)).
* Art. 7: sanctions include criminal or non-criminal fines and may include five others, (a) to (e).
* Art. 8(1): territory (in whole or in part) and nationality. Art. 8(2): a Member State whose
  currency is the euro establishes jurisdiction over offences committed outside its territory, at
  least where they relate to the euro and the offender is on its territory and not extradited, or
  related counterfeit euro notes or coins are detected on its territory. Second subparagraph: no
  double-criminality condition for Art. 3(1)(a), Art. 3(2) and (3) relating to (a), and
  incitement, aiding and abetting and attempt of those offences.
* Art. 9: effective investigative tools, such as those used in organised crime or other serious
  crime cases.
* Art. 10: during criminal proceedings, examination of suspected counterfeit euro notes and coins
  by the National Analysis Centre and the Coin National Analysis Centre is permitted without delay;
  samples are transmitted without any delay, at the latest once a final decision is reached.
* Art. 12: Commission report by 23 May 2019. Art. 13: Framework Decision 2000/383/JHA replaced
  for the Member States bound. Art. 14(1): transposition by 23 May 2016. Art. 15: entry into force
  on the day following publication (21 May 2014), that is 22 May 2014.

## Assumptions

* Imprisonment terms are in months; a national maximum of 0 months means no imprisonment.
* The floors of Art. 5(2) to (4) bind the offences of Art. 3 as perpetrated; incitement, aiding
  and abetting and attempt (Art. 4) are governed by Art. 5(1) only, since Art. 5(2) to (4) refer
  to the offences of Art. 3, not to Art. 4.
* An offence under Art. 3(2) (legal facilities) falls under Art. 5(2) only (imprisonment as a
  maximum sanction, no eight or five-year floor), also where the notes are not yet issued: Art. 5(2)
  names "the offences referred to in Article 3(2)" without exception, and Art. 5(3) and (4) name
  Art. 3(1) and Art. 3(3) only.
* Art. 5(5) is read literally: it relieves only the offence of Art. 3(1)(b), not Art. 3(3) relating
  to (b), from the five-year floor. Recital 15 wishes imprisonment to remain the maximum sanction;
  the recital is not binding and is not modelled.
* Art. 8(2), second subparagraph, says "each Member State": the waiver of double criminality is
  read as applying to every extraterritorial head of jurisdiction under Art. 8 (nationality
  included), not only to the euro heads.
* Art. 8(2) applies when the currency of the Member State is the euro on the date considered
  (`Economy.Euro.isEuroArea`).
* Art. 9: the tools used in organised crime cases are a benchmark ("such as"): offering them is
  sufficient, effectiveness otherwise being an input.
* Art. 10: "without delay" is a Boolean input; a final decision recorded on a date means it has
  been reached, so samples not yet transmitted by then are late. The recital option of giving
  access instead of physical transmission (few notes, fingerprints) is not in the enacting terms
  and is not modelled.
* "Fraudulent", "intentionally", "with a view to uttering", "with knowledge" and "peculiarly
  adapted" are Boolean inputs.

The last part of the module covers minimum harmonisation (Art. 1), tools for every service
(Art. 9), the content of the report (Art. 12), national measures (Art. 14) and addressees
(Art. 16). Art. 11 is deleted.
-/

namespace EuLaw.CriminalProcedure.EuroCounterfeiting

open EuLaw.Time
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates (Arts. 12, 14 and 15) -/

/-- Art. 15: publication in OJ L 151 of 21 May 2014. -/
def publication : Date := ⟨2014, 5, 21⟩

/-- Art. 15: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 14(1): transposition deadline, 23 May 2016. -/
def transpositionDeadline : Date := ⟨2016, 5, 23⟩

/-- Art. 12: Commission report on the application of the Directive by 23 May 2019. -/
def commissionReportDue : Date := ⟨2019, 5, 23⟩

/-- Art. 11 (deleted): the date of the consolidated version recording its deletion by Directive
    (EU) 2024/2808. -/
def art11DeletionConsolidated : Date := ⟨2024, 11, 4⟩

/-- Art. 15: the Directive entered into force on 22 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 22⟩ := by decide

/-- Arts. 12, 14(1) and 15: the dates are in chronological order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline < commissionReportDue := by
  decide

/-- Arts. 12 and 14(1): the report falls exactly three years after the transposition deadline. -/
theorem report_three_years_after_transposition :
    transpositionDeadline.addMonths 36 = commissionReportDue := by
  decide

/-! ## Member States bound and replacement (Art. 13, recitals on Protocols No 21 and 22) -/

/-- A Member State, as relevant to this Directive. -/
inductive State where
  /-- A participating Member State listed in the Annex to Regulation 974/98 (Ireland included,
      which opted in under Art. 3 of Protocol No 21). -/
  | participating (k : EuLaw.Economy.Euro.Country)
  /-- Denmark (Protocol No 22). -/
  | denmark
  /-- Another Member State with a derogation (Czechia, Hungary, Poland, Romania, Sweden). -/
  | otherNonParticipating
  deriving DecidableEq, Repr

/-- Recitals on Protocols No 21 and 22: every Member State except Denmark is bound; Ireland is
    bound. -/
def State.bound : State → Bool
  | .denmark => false
  | _ => true

/-- Art. 8(2): the currency of the Member State is the euro on date `t`. -/
def State.currencyIsEuro (s : State) (t : Date) : Bool :=
  match s with
  | .participating k => EuLaw.Economy.Euro.isEuroArea k t
  | _ => false

/-- Recital on Protocol No 21: Ireland is bound, Denmark is not. -/
theorem ireland_bound_denmark_not :
    (State.participating .ireland).bound = true ∧ State.denmark.bound = false := by
  decide

/-- Art. 13: the instrument governing a Member State. -/
inductive Instrument where
  /-- Framework Decision 2000/383/JHA. -/
  | frameworkDecision2000_383
  /-- Directive 2014/62/EU. -/
  | directive2014_62
  deriving DecidableEq, Repr

/-- Art. 13, first paragraph: the Framework Decision is replaced for the Member States bound; it
    keeps binding Denmark. -/
def applicableInstrument (s : State) : Instrument :=
  if s.bound then .directive2014_62 else .frameworkDecision2000_383

/-- Art. 13, second paragraph: for a Member State bound, a reference to Framework Decision
    2000/383/JHA is construed as a reference to the Directive. -/
def referenceToFrameworkDecisionMeans (s : State) : Instrument := applicableInstrument s

/-- Art. 13: Denmark stays under the Framework Decision, a non-euro Member State does not. -/
theorem denmark_keeps_framework_decision :
    applicableInstrument .denmark = .frameworkDecision2000_383 ∧
      applicableInstrument .otherNonParticipating = .directive2014_62 := by
  decide

/-- Art. 1: minimum rules. A national law complies if it punishes every case the Directive
    requires to be punishable; it may punish more. -/
def nationalLawCompliant (required nationalPunishes : Bool) : Bool :=
  !required || nationalPunishes

/-- Art. 1: punishing more than required is always compliant. -/
theorem stricter_ok (r : Bool) : nationalLawCompliant r true = true := by
  cases r <;> rfl

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): the physical form of an object. -/
inductive Form where
  /-- A banknote. -/
  | note
  /-- A coin. -/
  | coin
  /-- Anything else (a payment card, a token, a medal). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a) and Art. 3(3): facts on the notes or coins imitated or altered. -/
structure CurrencyFacts where
  /-- Art. 2(a): notes, coins or something else. -/
  form : Form
  /-- Art. 2(a): their circulation is legally authorised. -/
  circulationAuthorised : Bool
  /-- Art. 3(3): not yet issued but designated for circulation as legal tender. -/
  designatedNotYetIssued : Bool
  /-- Art. 2(a), Art. 8(2) and Art. 10: euro notes or coins (Regulation 974/98). -/
  euro : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): currency means notes and coins whose circulation is legally authorised. -/
def CurrencyFacts.isCurrency (c : CurrencyFacts) : Bool :=
  c.form != .other && c.circulationAuthorised

/-- Art. 3(3): notes and coins not yet issued but designated as legal tender are protected. -/
def CurrencyFacts.notYetIssued (c : CurrencyFacts) : Bool :=
  c.form != .other && !c.circulationAuthorised && c.designatedNotYetIssued

/-- Arts. 2(a) and 3(3): the notes or coins are protected by the Directive. -/
def CurrencyFacts.protected (c : CurrencyFacts) : Bool := c.isCurrency || c.notYetIssued

/-- Art. 2(a): an object that is neither a note nor a coin is never protected currency. -/
theorem other_form_not_protected (c : CurrencyFacts) (h : c.form = .other) :
    c.protected = false := by
  simp [CurrencyFacts.protected, CurrencyFacts.isCurrency, CurrencyFacts.notYetIssued, h]

/-- Art. 2(a) and Art. 3(3), counterexample: withdrawn notes neither in circulation nor designated
    for it are not protected. -/
theorem withdrawn_not_protected :
    (CurrencyFacts.mk .note false false false).protected = false := by decide

/-! ## Offences (Art. 3) -/

/-- Art. 3(1): the point of the offence. -/
inductive Point where
  /-- Art. 3(1)(a): making or altering currency. -/
  | a
  /-- Art. 3(1)(b): uttering counterfeit currency. -/
  | b
  /-- Art. 3(1)(c): import, export, transport, receiving or obtaining. -/
  | c
  /-- Art. 3(1)(d): instruments and security features. -/
  | d
  deriving DecidableEq, Repr

/-- Art. 3: an offence: its point of Art. 3(1), whether it concerns notes or coins made with legal
    facilities (Art. 3(2)), and whether they are not yet issued (Art. 3(3)). -/
structure Offence where
  /-- Art. 3(1)(a) to (d). -/
  point : Point
  /-- Art. 3(2): notes or coins made with legal facilities or materials in violation of the
      rights or conditions of issue. -/
  legalFacilities : Bool
  /-- Art. 3(3): notes or coins not yet issued. -/
  notYetIssued : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): applies to points (a) to (c) only. -/
def Offence.wellFormed (o : Offence) : Bool := !(o.legalFacilities && o.point == .d)

/-- Art. 3(1)(c): the trafficking acts listed. -/
inductive TraffickingAct where
  /-- Import. -/
  | import
  /-- Export. -/
  | export
  /-- Transport. -/
  | transport
  /-- Receiving. -/
  | receiving
  /-- Obtaining. -/
  | obtaining
  deriving DecidableEq, Repr

/-- Art. 3(1)(d): the acts listed. -/
inductive MeansAct where
  /-- Making. -/
  | making
  /-- Receiving. -/
  | receiving
  /-- Obtaining. -/
  | obtaining
  /-- Possession. -/
  | possession
  /-- An act not listed (for example offering for sale without possession). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(d): the objects concerned. -/
inductive Means where
  /-- Art. 3(1)(d)(i): instruments, articles, computer programs and data and other means
      peculiarly adapted for counterfeiting or altering currency. -/
  | instruments
  /-- Art. 3(1)(d)(ii): security features (holograms, watermarks, other protective components). -/
  | securityFeatures
  /-- General-purpose equipment not peculiarly adapted (an ordinary office printer). -/
  | generalPurpose
  deriving DecidableEq, Repr

/-- Art. 3(1): the conduct. -/
inductive Conduct where
  /-- Art. 3(1)(a): making or altering currency, whatever means are employed. -/
  | makingOrAltering
  /-- Art. 3(1)(b): uttering counterfeit currency. -/
  | uttering
  /-- Art. 3(1)(c): one of the listed trafficking acts. -/
  | trafficking (act : TraffickingAct)
  /-- Art. 3(1)(d): an act concerning means of counterfeiting. -/
  | means (act : MeansAct) (m : Means)
  deriving DecidableEq, Repr

/-- Art. 3: the facts of a case. -/
structure ConductFacts where
  /-- Art. 3(1): the conduct. -/
  conduct : Conduct
  /-- Arts. 2(a) and 3(3): the notes or coins concerned. -/
  currency : CurrencyFacts
  /-- Art. 3(2): made with legal facilities or materials in violation of the rights or conditions
      of issue. -/
  legalFacilities : Bool
  /-- Art. 3(1), chapeau: committed intentionally. -/
  intentional : Bool
  /-- Art. 3(1)(a), (b) and (d): fraudulent. -/
  fraudulent : Bool
  /-- Art. 3(1)(c): with a view to uttering. -/
  withViewToUttering : Bool
  /-- Art. 3(1)(c): with knowledge that the currency is counterfeit. -/
  knowledge : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the point of the conduct. -/
def Conduct.point : Conduct → Point
  | .makingOrAltering => .a
  | .uttering => .b
  | .trafficking _ => .c
  | .means _ _ => .d

/-- Art. 3(1)(a) to (d): the specific mental and material elements of each point. -/
def ConductFacts.elementsMet (f : ConductFacts) : Bool :=
  match f.conduct with
  | .makingOrAltering | .uttering => f.fraudulent
  | .trafficking _ => f.withViewToUttering && f.knowledge
  | .means act m => f.fraudulent && act != .other && m != .generalPurpose

/-- Art. 3: the offence the facts constitute, if any. -/
def ConductFacts.offence (f : ConductFacts) : Option Offence :=
  let p := f.conduct.point
  let lf := f.legalFacilities && p != .d
  if f.intentional && f.elementsMet && (f.currency.protected || lf) then
    some ⟨p, lf, f.currency.notYetIssued⟩
  else none

/-- Art. 3(1), chapeau: nothing is an offence unless committed intentionally. -/
theorem negligence_no_offence (f : ConductFacts) (h : f.intentional = false) :
    f.offence = none := by
  simp [ConductFacts.offence, h]

/-- Art. 3(1)(c): carrying counterfeits without knowledge is not an offence. -/
theorem trafficking_needs_knowledge (f : ConductFacts) (a : TraffickingAct)
    (hc : f.conduct = .trafficking a) (hk : f.knowledge = false) : f.offence = none := by
  simp [ConductFacts.offence, ConductFacts.elementsMet, hc, hk]

/-- Art. 3(1)(d): only means peculiarly adapted or security features are covered. -/
theorem general_purpose_not_covered (f : ConductFacts) (a : MeansAct)
    (hc : f.conduct = .means a .generalPurpose) : f.offence = none := by
  simp [ConductFacts.offence, ConductFacts.elementsMet, hc]

/-- Art. 3(2): an offence derived from the facts concerns legal facilities only for (a) to (c). -/
theorem offence_wellFormed (f : ConductFacts) (o : Offence) (h : f.offence = some o) :
    o.wellFormed = true := by
  simp only [ConductFacts.offence] at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    generalize f.conduct.point = p
    cases p <;> simp [Offence.wellFormed]
  · cases h

/-- Art. 3: the article and paragraph references of an offence. -/
def Offence.cite (o : Offence) : String :=
  let pt := match o.point with | .a => "a" | .b => "b" | .c => "c" | .d => "d"
  let base := if o.legalFacilities then "Art. 3(2) and 3(1)(" ++ pt ++ ")"
    else "Art. 3(1)(" ++ pt ++ ")"
  if o.notYetIssued then base ++ " with Art. 3(3)" else base

/-! ## Incitement, aiding and abetting and attempt (Art. 4) -/

/-- Art. 4: the mode of participation. -/
inductive Mode where
  /-- Art. 3: commission as perpetrator. -/
  | perpetration
  /-- Art. 4(1): inciting. -/
  | incitement
  /-- Art. 4(1): aiding and abetting. -/
  | aidingAbetting
  /-- Art. 4(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 4: the Member States must make the mode punishable for the offence. Attempt is
    required for points (a) to (c), including under Art. 3(2) and (3), not for point (d). -/
def modeRequired (o : Offence) : Mode → Bool
  | .attempt => o.point != .d
  | _ => true

/-- Art. 4(2): attempt is not required exactly for point (d), also for notes not yet issued. -/
theorem attempt_not_required_iff (o : Offence) :
    modeRequired o .attempt = false ↔ o.point = .d := by
  rcases o with ⟨p, l, n⟩
  cases p <;> simp [modeRequired]

/-- Art. 4(1): incitement and aiding and abetting are required for every Art. 3 offence. -/
theorem accessories_always_required (o : Offence) :
    modeRequired o .incitement = true ∧ modeRequired o .aidingAbetting = true :=
  ⟨rfl, rfl⟩

/-! ## Sanctions for natural persons (Art. 5) -/

/-- Art. 5: what the Directive requires of the national maximum sanction. -/
inductive Requirement where
  /-- Art. 5(1) only: effective, proportionate and dissuasive criminal sanctions. -/
  | effectiveOnly
  /-- Art. 5(2): a maximum sanction which provides for imprisonment. -/
  | imprisonment
  /-- Art. 5(3) and (4): a maximum term of imprisonment of at least this many months. -/
  | minMaximumMonths (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(3): eight years, in months. -/
def eightYears : Nat := 8 * 12

/-- Art. 5(4): five years, in months. -/
def fiveYears : Nat := 5 * 12

/-- Art. 5: a case for the penalty rules. -/
structure PenaltyCase where
  /-- Art. 3: the offence. -/
  offence : Offence
  /-- Art. 4: the mode. -/
  mode : Mode
  /-- Art. 5(5): the counterfeit was received without knowledge but passed on with knowledge. -/
  receivedInGoodFaith : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) to (5): the requirement for a case (see Assumptions on Art. 3(2), Art. 4 and
    Art. 5(5)). -/
def requirement (c : PenaltyCase) : Requirement :=
  if c.mode != .perpetration then .effectiveOnly
  else if c.offence.legalFacilities || c.offence.point == .d then .imprisonment
  else match c.offence.point with
    | .a => .minMaximumMonths eightYears
    | .b =>
      if c.receivedInGoodFaith && !c.offence.notYetIssued then .effectiveOnly
      else .minMaximumMonths fiveYears
    | _ => .minMaximumMonths fiveYears

/-- Art. 5: whether a national statutory maximum term (months, 0 for none) meets the
    requirement. -/
def maximumCompliant (c : PenaltyCase) (statutoryMaxMonths : Nat) : Bool :=
  match requirement c with
  | .effectiveOnly => true
  | .imprisonment => decide (0 < statutoryMaxMonths)
  | .minMaximumMonths n => decide (n ≤ statutoryMaxMonths)

/-- Art. 5(1): effective, proportionate and dissuasive sanctions for every offence of Arts. 3
    and 4 (a qualitative duty, recorded as an input). -/
def art5_1Compliant (o : Offence) (m : Mode) (effectiveProportionateDissuasive : Bool) : Bool :=
  !modeRequired o m || effectiveProportionateDissuasive

/-- Art. 5: compliance is monotone in the statutory maximum. -/
theorem maximumCompliant_mono (c : PenaltyCase) {m m' : Nat} (hm : m ≤ m')
    (h : maximumCompliant c m = true) : maximumCompliant c m' = true := by
  unfold maximumCompliant at *
  cases hr : requirement c with
  | effectiveOnly => rfl
  | imprisonment =>
    rw [hr] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega
  | minMaximumMonths n =>
    rw [hr] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- Art. 5: the requirement never exceeds eight years. -/
theorem requirement_le_eight (c : PenaltyCase) (n : Nat)
    (h : requirement c = .minMaximumMonths n) : n ≤ eightYears := by
  rcases c with ⟨⟨p, l, y⟩, m, g⟩
  cases m <;> cases p <;> cases l <;> cases y <;> cases g <;>
    simp [requirement] at h <;> subst h <;> decide

/-- Art. 5(3): an eight-year statutory maximum always meets the Directive. -/
theorem eight_years_always_enough (c : PenaltyCase) :
    maximumCompliant c eightYears = true := by
  unfold maximumCompliant
  cases hr : requirement c with
  | effectiveOnly => rfl
  | imprisonment => decide
  | minMaximumMonths n => simpa using requirement_le_eight c n hr

/-- Art. 5(3), counterexample: a five-year maximum does not suffice for counterfeiting notes. -/
theorem five_years_not_enough_for_making :
    maximumCompliant ⟨⟨.a, false, false⟩, .perpetration, false⟩ fiveYears = false := by
  decide

/-- Art. 5(3) with Art. 3(3): the eight-year floor applies to notes not yet issued. -/
theorem not_yet_issued_eight_years :
    requirement ⟨⟨.a, false, true⟩, .perpetration, false⟩ =
      .minMaximumMonths eightYears := by
  decide

/-- Art. 5(2): misuse of legal facilities (Art. 3(2)) needs only imprisonment as a maximum, even
    for making notes (see Assumptions). -/
theorem legal_facilities_imprisonment_only :
    requirement ⟨⟨.a, true, false⟩, .perpetration, false⟩ = .imprisonment := by
  decide

/-- Art. 5(2), counterexample: a fine-only regime for possessing counterfeiting tools fails. -/
theorem fine_only_tools_fails :
    maximumCompliant ⟨⟨.d, false, false⟩, .perpetration, false⟩ 0 = false := by
  decide

/-- Art. 5(5): passing on a note received in good faith may be punished by a fine only. -/
theorem good_faith_uttering_relieved :
    maximumCompliant ⟨⟨.b, false, false⟩, .perpetration, true⟩ 0 = true := by
  decide

/-- Art. 5(5), read literally: the relief does not extend to Art. 3(3) (notes not yet issued). -/
theorem good_faith_relief_not_for_unissued :
    requirement ⟨⟨.b, false, true⟩, .perpetration, true⟩ = .minMaximumMonths fiveYears := by
  decide

/-- Art. 5(5): the relief concerns uttering only, not trafficking under Art. 3(1)(c). -/
theorem good_faith_irrelevant_for_trafficking :
    requirement ⟨⟨.c, false, false⟩, .perpetration, true⟩ =
      .minMaximumMonths fiveYears := by
  decide

/-! ## Legal persons (Arts. 6 and 7) -/

/-- Art. 6(1) and (2): the basis of the liability of a legal person. -/
inductive LiabilityBasis where
  /-- Art. 6(1): offence by a person having a leading position. -/
  | leadingPosition
  /-- Art. 6(2): lack of supervision or control made the offence possible. -/
  | lackOfSupervision
  deriving DecidableEq, Repr

/-- Art. 6: facts for the liability of a legal person. -/
structure LegalPersonFacts where
  /-- Art. 2(b): the entity. -/
  entity : Entity
  /-- Art. 3: the offence. -/
  offence : Offence
  /-- Art. 4: the mode. -/
  mode : Mode
  /-- Art. 6(1) and (2): committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 6(1)(a) to (c): the perpetrator's leading position, if any. -/
  leadingPosition : Option LeadingBasis
  /-- Art. 6(2): committed by a person under its authority, made possible by the lack of
      supervision or control by a person in a leading position. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the basis on which the legal person can be held liable, if any (the
    leading-position basis prevails where both are met). -/
def liabilityBasis (f : LegalPersonFacts) : Option LiabilityBasis :=
  if f.entity.isLegalPerson && modeRequired f.offence f.mode && f.forBenefit then
    if f.leadingPosition.isSome then some .leadingPosition
    else if f.lackOfSupervision then some .lackOfSupervision
    else none
  else none

/-- Art. 2(b) and Art. 6: a State or public body exercising State authority (a national central
    bank issuing above its quota, say) is never liable as a legal person. -/
theorem state_not_liable (f : LegalPersonFacts) (h : f.entity = .stateOrPublicAuthority) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h, Entity.isLegalPerson]

/-- Art. 6: no liability for an offence not committed for the legal person's benefit. -/
theorem no_benefit_not_liable (f : LegalPersonFacts) (h : f.forBenefit = false) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h]

/-- Art. 6(3): liability of the legal person does not exclude proceedings against natural persons
    who are perpetrators, instigators or accessories. -/
def naturalPersonsProsecutable (_basis : Option LiabilityBasis) : Bool := true

/-- Art. 7: the sanctions against legal persons. -/
inductive Sanction where
  /-- Art. 7, chapeau: criminal or non-criminal fines (mandatory). -/
  | fine
  /-- Art. 7(a): exclusion from entitlement to public benefits or aid. -/
  | exclusionFromBenefits
  /-- Art. 7(b): temporary or permanent disqualification from commercial activities. -/
  | disqualification
  /-- Art. 7(c): placing under judicial supervision. -/
  | judicialSupervision
  /-- Art. 7(d): judicial winding-up. -/
  | windingUp
  /-- Art. 7(e): temporary or permanent closure of establishments used for the offence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 7: for liability under Art. 6(1) or (2) alike, the sanctions are effective,
    proportionate and dissuasive and include fines; the others are optional. -/
def art7Compliant (_b : LiabilityBasis) (available : List Sanction)
    (effectiveProportionateDissuasive : Bool) : Bool :=
  effectiveProportionateDissuasive && available.contains .fine

/-- Art. 7: a regime without fines fails, whatever else it offers. -/
theorem no_fine_fails (b : LiabilityBasis) (l : List Sanction) (e : Bool)
    (h : l.contains .fine = false) : art7Compliant b l e = false := by
  unfold art7Compliant
  rw [h]
  simp

/-! ## Jurisdiction (Art. 8) -/

/-- Art. 8: facts relevant to the jurisdiction of a Member State. -/
structure JurisdictionFacts where
  /-- Art. 8(1)(a): committed in whole or in part within its territory. -/
  territory : Bool
  /-- Art. 8(1)(b): the offender is one of its nationals. -/
  offenderNational : Bool
  /-- Art. 8(2): the offence relates to the euro. -/
  relatesToEuro : Bool
  /-- Art. 8(2)(a): the offender is in its territory and is not extradited. -/
  offenderPresentNotExtradited : Bool
  /-- Art. 8(2)(b): counterfeit euro notes or coins related to the offence were detected in its
      territory. -/
  counterfeitsDetected : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): the euro heads for offences committed outside the territory. -/
def euroHead (s : State) (t : Date) (f : JurisdictionFacts) : Bool :=
  s.currencyIsEuro t && !f.territory && f.relatesToEuro &&
    (f.offenderPresentNotExtradited || f.counterfeitsDetected)

/-- Art. 8(1) and (2): the Member State `s` must establish jurisdiction on date `t`. -/
def jurisdictionMandatory (s : State) (t : Date) (f : JurisdictionFacts) : Bool :=
  s.bound && (f.territory || f.offenderNational || euroHead s t f)

/-- Art. 8(2), second subparagraph: the Member State may not make its jurisdiction subject to
    double criminality: points (a) under Art. 3(1), (2) or (3), and Art. 4 modes thereof. -/
def doubleCriminalityExcluded (o : Offence) (_m : Mode) : Bool := o.point == .a

/-- Art. 8(2): a Member State outside the euro area has no euro head. -/
theorem non_euro_no_euro_head (t : Date) (f : JurisdictionFacts) :
    euroHead .otherNonParticipating t f = false := by
  simp [euroHead, State.currencyIsEuro]

/-- Art. 8(2): the euro heads apply only to offences relating to the euro. -/
theorem euro_head_needs_euro (s : State) (t : Date) (f : JurisdictionFacts)
    (h : f.relatesToEuro = false) : euroHead s t f = false := by
  simp [euroHead, h]

/-- Art. 8(1)(a): territorial jurisdiction is always mandatory for a Member State bound. -/
theorem territorial_mandatory (s : State) (t : Date) (f : JurisdictionFacts)
    (hs : s.bound = true) (h : f.territory = true) : jurisdictionMandatory s t f = true := by
  simp [jurisdictionMandatory, hs, h]

/-- Art. 8(2), second subparagraph, counterexample: for uttering, double criminality may still be
    required. -/
theorem uttering_double_criminality_allowed :
    doubleCriminalityExcluded ⟨.b, false, false⟩ .perpetration = false := by decide

/-! ## Investigative tools (Art. 9) -/

/-- Art. 9: investigative tools. -/
inductive Tool where
  /-- Interception of communications. -/
  | interception
  /-- Covert surveillance, electronic surveillance included. -/
  | covertSurveillance
  /-- Controlled deliveries. -/
  | controlledDelivery
  /-- Undercover investigations. -/
  | undercover
  /-- Monitoring of bank accounts and other financial investigations. -/
  | financialInvestigation
  deriving DecidableEq, Repr

/-- Art. 9: the tools used in organised crime or other serious crime cases are all available for
    the offences of Arts. 3 and 4 (the benchmark of "such as"). -/
def meetsSeriousCrimeBenchmark (seriousCrimeTools counterfeitingTools : List Tool) : Bool :=
  seriousCrimeTools.all counterfeitingTools.contains

/-- Art. 9: effective tools are available; meeting the benchmark suffices (see Assumptions). -/
def art9Compliant (seriousCrimeTools counterfeitingTools : List Tool) (effective : Bool) : Bool :=
  meetsSeriousCrimeBenchmark seriousCrimeTools counterfeitingTools || effective

/-- Art. 9: the same toolbox as for serious crime is always compliant. -/
theorem same_tools_compliant (l : List Tool) (e : Bool) : art9Compliant l l e = true := by
  simp [art9Compliant, meetsSeriousCrimeBenchmark]

/-! ## Analysis of seized euro counterfeits (Art. 10) -/

/-- Art. 10: the analysis centres (designated under Regulation (EC) No 1338/2001). -/
inductive Centre where
  /-- Art. 10: the National Analysis Centre, for notes. -/
  | nationalAnalysisCentre
  /-- Art. 10: the Coin National Analysis Centre, for coins. -/
  | coinNationalAnalysisCentre
  deriving DecidableEq, Repr

/-- Art. 10: the centre that examines suspected counterfeit euro notes or coins. -/
def centreFor : Form → Option Centre
  | .note => some .nationalAnalysisCentre
  | .coin => some .coinNationalAnalysisCentre
  | .other => none

/-- Art. 10: facts on suspected counterfeits seized in criminal proceedings. -/
structure SampleFacts where
  /-- Art. 10: notes or coins. -/
  form : Form
  /-- Art. 10: suspected counterfeit euro notes or coins (other currencies are not covered). -/
  euro : Bool
  /-- Art. 10, first sentence: examination by the centre during the proceedings is permitted
      without delay. -/
  examinationPermitted : Bool
  /-- Art. 10, second sentence: the samples were transmitted without any delay (an input). -/
  withoutDelay : Bool
  /-- Art. 10, second sentence: the date of transmission of the necessary samples, if any. -/
  transmitted : Option Date
  /-- Art. 10, second sentence: the date a final decision was reached, if any. -/
  finalDecision : Option Date
  deriving DecidableEq, Repr

/-- Art. 10, second sentence: the outer limit, transmission at the latest once a final decision
    concerning the criminal proceedings has been reached. -/
def SampleFacts.latestMet (f : SampleFacts) : Bool :=
  match f.finalDecision, f.transmitted with
  | none, _ => true
  | some _, none => false
  | some d, some x => decide (x ≤ d)

/-- Art. 10: the Member State complies for these samples. -/
def SampleFacts.compliant (f : SampleFacts) : Bool :=
  !f.euro || (f.examinationPermitted && f.withoutDelay && f.latestMet)

/-- Art. 10: counterfeits of other currencies are outside the duty. -/
theorem other_currency_outside (f : SampleFacts) (h : f.euro = false) : f.compliant = true := by
  simp [SampleFacts.compliant, h]

/-- Art. 10: keeping euro samples until after the final decision is a breach. -/
theorem late_transmission_breach (f : SampleFacts) (d x : Date) (he : f.euro = true)
    (hd : f.finalDecision = some d) (hx : f.transmitted = some x) (hlate : d < x) :
    f.compliant = false := by
  have : ¬ x ≤ d := fun h => by
    change d.toDays < x.toDays at hlate
    change x.toDays ≤ d.toDays at h
    omega
  simp [SampleFacts.compliant, SampleFacts.latestMet, he, hd, hx, this]

/-! ## Subject matter, reporting and communication (Arts. 1, 9, 12, 14 and 16) -/

/-- Art. 1: minimum rules: a national law may be stricter than the Directive on any point, never
    more lenient. Severity is compared on the length of the maximum penalty, in months. -/
def minimumRuleMet (directiveFloor nationalMaximum : Nat) : Bool :=
  decide (directiveFloor ≤ nationalMaximum)

/-- Art. 1: raising a compliant national maximum keeps it compliant. -/
theorem stricter_law_complies (f m k : Nat) (h : minimumRuleMet f m = true) :
    minimumRuleMet f (m + k) = true := by
  simp [minimumRuleMet] at *
  omega

/-- Art. 1: the subjects of the Directive. -/
inductive Subject where
  | offencesAndSanctions
  | commonProvisions
  deriving DecidableEq, Repr

/-- Art. 1: the common provisions serve three aims: a stronger fight against the offences, better
    investigation and better cooperation. The minimum rules are on offences and sanctions. -/
def isMinimumRule : Subject → Bool
  | .offencesAndSanctions => true
  | .commonProvisions => false

/-- Art. 9: the investigative tools must be available to every person, unit or service that
    investigates or prosecutes the offences of Arts. 3 and 4. -/
def toolsAvailableToAll (services : List String) (equipped : String → Bool) : Bool :=
  services.all equipped

/-- Art. 9: one service without the tools is a failure of the duty. -/
theorem one_unequipped_service (services : List String) (equipped : String → Bool) (s : String)
    (hs : s ∈ services) (h : equipped s = false) :
    toolsAvailableToAll services equipped = false := by
  cases hd : toolsAvailableToAll services equipped with
  | false => rfl
  | true =>
    have := List.all_eq_true.mp hd s hs
    simp [h] at this

/-- Art. 12: the Commission's report. -/
structure ImplementationReport where
  sent : Date
  assessesNationalMeasures : Bool
  proposalNecessary : Bool
  proposalAttached : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the report is in time, assesses the measures of the Member States and carries a
    legislative proposal if one is necessary. -/
def ImplementationReport.ok (r : ImplementationReport) : Bool :=
  decide (r.sent.toDays ≤ commissionReportDue.toDays) && r.assessesNationalMeasures &&
    (!r.proposalNecessary || r.proposalAttached)

/-- Art. 12: a report on the last day, without need of a proposal, is regular. -/
theorem report_example :
    ImplementationReport.ok ⟨⟨2019, 5, 23⟩, true, false, false⟩ = true ∧
      ImplementationReport.ok ⟨⟨2019, 5, 24⟩, true, false, false⟩ = false := by decide

/-- Art. 14: a national transposition measure. -/
structure NationalMeasure where
  inForce : Date
  /-- Art. 14(1): the Commission was informed immediately. -/
  commissionInformed : Bool
  /-- Art. 14(1), second subparagraph: the measure contains a reference to the Directive. -/
  referenceInside : Bool
  /-- Art. 14(1), second subparagraph: or a reference accompanies its official publication. -/
  referenceOnPublication : Bool
  /-- Art. 14(2): a main measure of national law, with its text communicated. -/
  main : Bool
  textCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): the measure meets every duty of the article. -/
def NationalMeasure.ok (m : NationalMeasure) : Bool :=
  decide (m.inForce.toDays ≤ transpositionDeadline.toDays) && m.commissionInformed &&
    (m.referenceInside || m.referenceOnPublication) && (!m.main || m.textCommunicated)

/-- Art. 14(1): a measure without any reference to the Directive fails, however early. -/
theorem reference_needed (m : NationalMeasure) (h1 : m.referenceInside = false)
    (h2 : m.referenceOnPublication = false) : m.ok = false := by
  simp [NationalMeasure.ok, h1, h2]

/-- Art. 16: the Directive is addressed to the Member States in accordance with the Treaties,
    hence to those bound by it (Denmark is not, recital 34 and `State.bound`). -/
def addressees (all : List State) : List State := all.filter State.bound

end EuLaw.CriminalProcedure.EuroCounterfeiting
