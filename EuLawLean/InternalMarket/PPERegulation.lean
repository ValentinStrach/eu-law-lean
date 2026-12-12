import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.Social.PPEUse

/-!
# Regulation (EU) 2016/425: personal protective equipment

Regulation (EU) 2016/425 of the European Parliament and of the Council of 9 March 2016 on
personal protective equipment and repealing Council Directive 89/686/EEC, OJ L 81, 31.3.2016,
p. 51, ELI <http://data.europa.eu/eli/reg/2016/425/oj>, CELEX 32016R0425 (the PPE Regulation).

Version used: the consolidated text 02016R0425-20260529, retrieved from CELLAR on 11 December
2026. It includes the only amending act recorded by CELLAR, Regulation (EU) 2024/2748 of
9 October 2024 (M1, OJ L, 2024/2748, 8.11.2024), which added the definitions of Art. 3(19) and
(20) and the emergency procedures of Chapter VIa (Arts. 41a to 41e) linked to the Internal
Market Emergency and Resilience Act, Regulation (EU) 2024/2747, and its corrigendum (C1, OJ L
90332, 22.4.2025). CELLAR records no amending act after M1. The application date of the
amendments made by Regulation 2024/2748 was not read in this run and is not modelled.

Pending proposals were not checked against their text; none is modelled.

CELLAR links no judgment of the Court of Justice to the Regulation; none is cited.

## Modelled

* Subject matter and scope (Arts. 1 and 2), with the definition of PPE (Art. 3(1)): equipment
  worn or held, essential interchangeable components and connexion systems; the five exclusions
  of Art. 2(2), including the sporting exception to the self-defence exclusion.
* Making available and free movement (Arts. 4 and 7), trade fairs (Art. 7(2)).
* Economic operators (Arts. 8 to 13), reusing the roles of Regulation (EC) No 765/2008 from
  `EuLaw.InternalMarket.Accreditation` and the operator rules of the Low Voltage Directive from
  `EuLaw.InternalMarket.LowVoltage`, whose wording is the same: 10-year retention of the
  technical documentation and EU declaration of conformity, the authorised representative's
  mandate, the checks of importers and distributors, requalification as manufacturer,
  identification of suppliers and customers.
* Presumption of conformity (Art. 14), EU declaration of conformity (Art. 15(3)), CE marking
  (Arts. 16 and 17), reusing `CEAffixing.lawful` (Art. 30 of Regulation 765/2008) and adding the
  notified body number for category III.
* Risk categories (Art. 18, Annex I) with the temperature thresholds of 50 °C, 100 °C and
  -50 °C, and the conformity assessment procedures for each category (Art. 19): Module A
  (Annex IV), Module B (Annex V) plus C (Annex VI), Module B plus C2 (Annex VII) or D
  (Annex VIII), and the single-unit derogation for category III.
* The EU type-examination certificate (Annex V): validity of at most five years, review
  application window of 12 to 6 months before expiry, full or simplified review, retention by
  the notified body; the first product check under Module C2 within one year (Annex VII).
* Notification of bodies: objection periods of two weeks or two months (Art. 28(5)).
* National procedure for PPE presenting a risk: deemed justification after three months
  (Art. 38(7)); formal non-compliance (Art. 41).
* Emergency procedures (Arts. 41a, 41c, 41d): conditions of application, territorial validity
  and end date of national authorisations, no CE marking, the end of the emergency presumption
  of conformity.
* Delegated acts (Art. 43): five-year periods from 21 April 2018, report nine months
  before the end, two-month objection period extendable by two months.
* Penalties notification date (Art. 45(1)), repeal of Directive 89/686/EEC (Art. 46),
  transitional provisions (Art. 47), entry into force and application (Art. 48).
* Link to Directive 89/656/EEC (`EuLaw.Social.PPEUse`): an in-scope item that does not
  conform to this Regulation fails Art. 4(1) of that Directive; sports PPE is within this
  Regulation but outside the workplace definition.

Not modelled: the essential health and safety requirements of Annex II, the content of the
technical documentation (Annex III) and of the declaration (Annex IX) beyond Boolean inputs,
the requirements for notifying authorities and notified bodies (Arts. 20 to 27, 29 to 36),
Union market surveillance and the Union safeguard procedure (Arts. 37, 39, 40), the details of
Module D (Annex VIII) other than the annual audit, the priority rules of Arts. 41b and 41e,
the implementing powers of Art. 41a(4), the reclassification power (Art. 42), the committee
(Art. 44) and the correlation table (Annex X).

## Checked figures and rules

* Art. 2(2): not covered are PPE (a) specifically designed for the armed forces or the
  maintenance of law and order, (b) designed for self-defence, except PPE intended for sporting
  activities, (c) designed for private use against non-extreme atmospheric conditions or damp
  and water during dishwashing, (d) for exclusive use on seagoing vessels or aircraft subject to
  the relevant international treaties, (e) head, face or eye protection covered by UNECE
  Regulation No 22 (motorcycle helmets and visors).
* Art. 3(1): PPE is (a) equipment worn or held for protection against risks to health or
  safety, (b) interchangeable components essential for its protective function, (c) connexion
  systems not held or worn, designed to connect to an external device or anchorage, not
  designed to be permanently fixed and not requiring fastening works before use.
* Art. 7(2): non-compliant PPE may be shown at trade fairs with a visible sign.
* Arts. 8(3), 9(2)(a), 10(8): 10 years after placing on the market; Art. 13: 10 years after
  being supplied and after supplying.
* Art. 12: an importer or distributor marketing under its own name or modifying PPE so that
  compliance may be affected is a manufacturer.
* Art. 17(3): for category III the CE marking is followed by the number of the notified body
  involved in the procedure of Annex VII or VIII.
* Annex I: category I exclusively (a) superficial mechanical injury, (b) cleaning materials of
  weak action or prolonged contact with water, (c) hot surfaces not exceeding 50 °C, (d) damage
  to the eyes from sunlight other than during observation of the sun, (e) non-extreme
  atmospheric conditions; category III exclusively (a) to (m), including high-temperature
  environments comparable to an air temperature of at least 100 °C and low-temperature
  environments comparable to -50 °C or less; category II everything else.
* Art. 19: category I Module A; category II Modules B and C; category III Module B and either
  C2 or D; category III PPE produced as a single unit to fit an individual user may follow B
  and C.
* Annex V point 6.1: validity of a new or renewed certificate at most five years; point 7.4:
  review application at the earliest 12 and at the latest 6 months before expiry; point 7.6:
  simplified review absent modification and change in the state of the art; point 8: the
  notified body keeps the file five years after expiry; point 9: manufacturer 10 years.
* Annex VII point 4.2: product checks at least once a year, the first no more than one year
  after the issue of the certificate. Annex VIII point 4.3: audits at least once a year.
* Art. 28(5): no objection within two weeks (accreditation certificate) or two months (no
  accreditation).
* Art. 38(7): no objection within three months of receipt: the measure is deemed justified.
* Art. 41(1)(a) to (g), (2): formal non-compliance findings.
* Arts. 41a(1) to (3), 41c(4), (6)(c), (7), 41d(5): emergency rules apply only with an
  implementing act, for designated crisis-relevant PPE, during the emergency mode; an
  authorisation ends at the latest on the last day of the mode; authorised PPE does not bear the
  CE marking; the emergency presumption ends on the day following the end of the mode.
* Art. 43(2), (5): five years from 21 April 2018, report nine months before the end, tacit
  extension; objection within two months, extended by two months.
* Art. 45(1): notification of penalties by 21 March 2018.
* Art. 46: Directive 89/686/EEC repealed from 21 April 2018.
* Art. 47(1): products conforming to Directive 89/686/EEC placed on the market before
  21 April 2019 may still be made available; Art. 47(2): EC type-examination certificates and
  approval decisions under the Directive valid until 21 April 2023 unless they expire earlier.
* Art. 48: entry into force on the twentieth day following publication (31 March 2016, so
  20 April 2016); application from 21 April 2018, Arts. 20 to 36 and 44 from 21 October 2016,
  Art. 45(1) from 21 March 2018.

The figures given with the task (Modules A, B + C, B + C2 or D, five-year certificates, 10-year
retention, 21 April 2018 and 21 April 2023) agree with the text read. The text adds the
single-unit derogation of Art. 19 and the 21 April 2019 cut-off of Art. 47(1).

## Assumptions

* Art. 18 and Annex I: PPE intended to protect against several risks is classified in the
  highest category of those risks (Annex I classifies risks, not products).
* Annex I: hot surfaces above 50 °C, sunlight during observation of the sun, extreme
  atmospheric conditions, and heat or cold environments short of the 100 °C and -50 °C marks
  are category II, since they are not listed in category I or III.
* Annex I, category III: the constructors for points (a) to (m) presuppose that the risk "may
  cause very serious consequences such as death or irreversible damage to health"; a minor
  risk of the same kind is to be entered as `other` (category II).
* Art. 19: the procedures listed are the only ones for each category; a manufacturer cannot
  choose Module A for category II, or B + C for category III outside the single-unit
  derogation.
* Art. 17(3): the notified body number is required only where Module C2 or D is used; for a
  single-unit category III item assessed under B + C no body is involved in Annex VII or VIII.
* Annex V point 7.4: "at the earliest 12 months and at the latest 6 months prior to the expiry
  date" is read as: the application date plus 12 months is on or after expiry, and the
  application date plus 6 months is on or before expiry (calendar months, end-of-month
  clamping of `Date.addMonths`).
* Art. 47(1): the 89/686/EEC certificate, where needed, must be valid when the product is
  placed on the market; Art. 47(2): "until 21 April 2023" includes that day.
* Art. 47(2): since products relying on the Directive had to be placed before 21 April 2019,
  the 2023 date is given effect by reading Art. 47(2) as letting a still valid EC
  type-examination certificate or approval decision stand in for the EU type-examination
  certificate of Annex V when PPE is placed on the market under this Regulation
  (`typeExaminationBasisOk`).
* Arts. 28(5) and 38(7): the periods are computed under Regulation (EEC, Euratom) No 1182/71.
* Annex VII point 4.2 and Annex VIII point 4.3: "at least once a year" is read as at least one
  check or audit in each 12-month period.
-/

namespace EuLaw.InternalMarket.PPERegulation

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 45 to 48) -/

/-- Art. 48(1): publication in OJ L 81 of 31 March 2016. -/
def published : Date := ⟨2016, 3, 31⟩

/-- Art. 48(1): entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 48(1): the Regulation entered into force on 20 April 2016. -/
theorem inForce_eq : inForce = ⟨2016, 4, 20⟩ := by decide

/-- Art. 48(2)(a): Arts. 20 to 36 and 44 apply from 21 October 2016. -/
def notifiedBodiesApplication : Date := ⟨2016, 10, 21⟩

/-- Art. 45(1) and Art. 48(2)(b): penalties notified by, and Art. 45(1) applicable from,
    21 March 2018. -/
def penaltiesDate : Date := ⟨2018, 3, 21⟩

/-- Art. 48(2): general application from 21 April 2018. -/
def application : Date := ⟨2018, 4, 21⟩

/-- Art. 46: Directive 89/686/EEC is repealed with effect from 21 April 2018. -/
def repealOf89_686 : Date := ⟨2018, 4, 21⟩

/-- Art. 47(1): products under Directive 89/686/EEC must have been placed on the market before
    21 April 2019. -/
def legacyPlacingCutoff : Date := ⟨2019, 4, 21⟩

/-- Art. 47(2): EC type-examination certificates and approval decisions under Directive
    89/686/EEC remain valid until 21 April 2023. -/
def legacyCertificatesEnd : Date := ⟨2023, 4, 21⟩

/-- Art. 48(2): the date from which an article applies. Article 45 stands for Art. 45(1);
    Arts. 41a to 41e, inserted by Regulation 2024/2748, are outside this function. -/
def appliesFrom (art : Nat) : Date :=
  if (20 ≤ art ∧ art ≤ 36) ∨ art = 44 then notifiedBodiesApplication
  else if art = 45 then penaltiesDate
  else application

/-- Arts. 45 to 48: the dates are in chronological order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < notifiedBodiesApplication ∧
      notifiedBodiesApplication < penaltiesDate ∧ penaltiesDate < application ∧
      application = repealOf89_686 ∧ application < legacyPlacingCutoff ∧
      legacyPlacingCutoff < legacyCertificatesEnd := by decide

/-- Art. 48(2): no article applies later than 21 April 2018. -/
theorem appliesFrom_le (art : Nat) : appliesFrom art ≤ application := by
  unfold appliesFrom
  split
  · decide
  · split <;> decide

/-- Art. 48(2)(a): the rules on notified bodies applied before the Regulation as a whole. -/
theorem notifiedBodies_early : appliesFrom 24 < appliesFrom 8 := by decide

/-! ## Scope and definition (Arts. 1 to 3) -/

/-- Art. 3(1): the three kinds of PPE. -/
inductive Kind where
  /-- Art. 3(1)(a): equipment designed and manufactured to be worn or held by a person. -/
  | wornOrHeld
  /-- Art. 3(1)(b): an interchangeable component for such equipment; `essential` when it is
      essential for the protective function. -/
  | interchangeableComponent (essential : Bool)
  /-- Art. 3(1)(c): a connexion system for such equipment, with its four conditions: not held
      or worn, designed to connect to an external device or a reliable anchorage point, not
      designed to be permanently fixed, no fastening works before use. -/
  | connexionSystem (notWornOrHeld connectsToAnchorage notPermanentlyFixed noFasteningWorks : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2): the exclusions from the scope. -/
inductive Exclusion where
  /-- Art. 2(2)(a): specifically designed for the armed forces or the maintenance of law and
      order. -/
  | armedForcesOrLawAndOrder
  /-- Art. 2(2)(b): designed for self-defence; `forSport` when intended for sporting
      activities, which are excepted. -/
  | selfDefence (forSport : Bool)
  /-- Art. 2(2)(c)(i): private use against atmospheric conditions that are not extreme. -/
  | privateNonExtremeWeather
  /-- Art. 2(2)(c)(ii): private use against damp and water during dishwashing. -/
  | privateDishwashing
  /-- Art. 2(2)(d): exclusive use on seagoing vessels or aircraft; `treatiesApply` when they
      are subject to the relevant international treaties applicable in Member States. -/
  | seagoingVesselOrAircraft (treatiesApply : Bool)
  /-- Art. 2(2)(e): head, face or eye protection covered by UNECE Regulation No 22 (helmets and
      visors for motorcycle and moped riders). -/
  | uneceReg22
  deriving DecidableEq, Repr

/-- Art. 2(2): whether the exclusion takes the product out of the scope. -/
def Exclusion.applies : Exclusion → Bool
  | .selfDefence forSport => !forSport
  | .seagoingVesselOrAircraft treaties => treaties
  | _ => true

/-- Arts. 2 and 3(1): the facts about a product. -/
structure Product where
  /-- Art. 3(1): the kind of equipment. -/
  kind : Kind := .wornOrHeld
  /-- Art. 3(1)(a): designed for protection against one or more risks to the person's health or
      safety. -/
  protective : Bool := true
  /-- Art. 2(2): an exclusion, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 3(1): whether the product is PPE. -/
def Product.isPPE (p : Product) : Bool :=
  p.protective &&
    match p.kind with
    | .wornOrHeld => true
    | .interchangeableComponent essential => essential
    | .connexionSystem a b c d => a && b && c && d

/-- Art. 2(2): whether an exclusion applies. -/
def Product.excluded (p : Product) : Bool :=
  match p.exclusion with
  | some e => e.applies
  | none => false

/-- Arts. 1 and 2(1): the Regulation applies to PPE not excluded by Art. 2(2). -/
def Product.inScope (p : Product) : Bool := p.isPPE && !p.excluded

/-- Art. 2(2): an applicable exclusion takes the product out of scope. -/
theorem excluded_out (p : Product) (h : p.excluded = true) : p.inScope = false := by
  simp [Product.inScope, h]

/-- Art. 2(2)(b) counterexample: self-defence PPE intended for sport stays in scope. -/
theorem sporting_selfDefence_in :
    ({ exclusion := some (.selfDefence true) } : Product).inScope = true := by decide

/-- Art. 3(1)(c) counterexample: an anchorage system permanently fixed to a building is not PPE. -/
theorem fixed_anchorage_not_ppe :
    ({ kind := .connexionSystem true true false true } : Product).isPPE = false := by decide

/-- Non-vacuity witness for Arts. 2 and 3: a safety helmet is in scope. -/
theorem helmet_in_scope : ({} : Product).inScope = true := by decide

/-! ## Risk categories (Art. 18, Annex I) -/

/-- Annex I: the three risk categories. -/
inductive Category where
  /-- Annex I, category I: minimal risks. -/
  | I
  /-- Annex I, category II: risks other than those of categories I and III. -/
  | II
  /-- Annex I, category III: risks that may cause very serious consequences. -/
  | III
  deriving DecidableEq, Repr

/-- Annex I: the order of the categories, for Art. 18. -/
def Category.rank : Category → Nat
  | .I => 1
  | .II => 2
  | .III => 3

/-- Art. 18 (see Assumptions): the higher of two categories. -/
def Category.join (a b : Category) : Category := if a.rank ≤ b.rank then b else a

/-- Helper for Art. 18: the join is at least the left category. -/
theorem rank_join_left (a b : Category) : a.rank ≤ (a.join b).rank := by
  unfold Category.join
  split <;> omega

/-- Helper for Art. 18: the join is at least the right category. -/
theorem rank_join_right (a b : Category) : b.rank ≤ (a.join b).rank := by
  unfold Category.join
  split <;> omega

/-- Annex I: the risks against which PPE protects. Temperatures in degrees Celsius. -/
inductive Risk where
  /-- Annex I, category I(a): superficial mechanical injury. -/
  | superficialMechanical
  /-- Annex I, category I(b): cleaning materials of weak action or prolonged contact with
      water. -/
  | weakCleaningOrWater
  /-- Annex I, category I(c): contact with hot surfaces at the given temperature. -/
  | hotSurface (tempC : Int)
  /-- Annex I, category I(d): damage to the eyes from sunlight; `observingSun` during
      observation of the sun. -/
  | sunlightEyes (observingSun : Bool)
  /-- Annex I, category I(e): atmospheric conditions; `extreme` when of an extreme nature. -/
  | atmospheric (extreme : Bool)
  /-- Annex I, category III(a): substances and mixtures hazardous to health. -/
  | hazardousSubstances
  /-- Annex I, category III(b): atmospheres with oxygen deficiency. -/
  | oxygenDeficiency
  /-- Annex I, category III(c): harmful biological agents. -/
  | biologicalAgents
  /-- Annex I, category III(d): ionising radiation. -/
  | ionisingRadiation
  /-- Annex I, category III(e): a high-temperature environment, with the comparable air
      temperature. -/
  | heatEnvironment (airTempC : Int)
  /-- Annex I, category III(f): a low-temperature environment, with the comparable air
      temperature. -/
  | coldEnvironment (airTempC : Int)
  /-- Annex I, category III(g): falling from a height. -/
  | fallFromHeight
  /-- Annex I, category III(h): electric shock and live working. -/
  | electricShock
  /-- Annex I, category III(i): drowning. -/
  | drowning
  /-- Annex I, category III(j): cuts by hand-held chainsaws. -/
  | chainsawCuts
  /-- Annex I, category III(k): high-pressure jets. -/
  | highPressureJets
  /-- Annex I, category III(l): bullet wounds or knife stabs. -/
  | bulletOrKnife
  /-- Annex I, category III(m): harmful noise. -/
  | harmfulNoise
  /-- Annex I, category II: any other risk (for example impacts against a helmet). -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: the category of a risk (see Assumptions for the borderline cases). -/
def Risk.category : Risk → Category
  | .superficialMechanical | .weakCleaningOrWater => .I
  | .hotSurface t => if t ≤ 50 then .I else .II
  | .sunlightEyes observing => if observing then .II else .I
  | .atmospheric extreme => if extreme then .II else .I
  | .heatEnvironment t => if t ≥ 100 then .III else .II
  | .coldEnvironment t => if t ≤ -50 then .III else .II
  | .other => .II
  | _ => .III

/-- Art. 18 (see Assumptions): PPE is classified in the highest category of the risks against
    which it is intended to protect. -/
def classify : List Risk → Category
  | [] => .I
  | r :: rs => r.category.join (classify rs)

/-- Art. 18: the category of the PPE is at least that of each risk it covers. -/
theorem category_le_classify (rs : List Risk) :
    ∀ r ∈ rs, r.category.rank ≤ (classify rs).rank := by
  induction rs with
  | nil => intro r h; cases h
  | cons x xs ih =>
    intro r h
    show r.category.rank ≤ (x.category.join (classify xs)).rank
    rcases List.mem_cons.mp h with h1 | h1
    · subst h1; exact rank_join_left _ _
    · exact Nat.le_trans (ih r h1) (rank_join_right _ _)

/-- Art. 18: protecting against an extra risk never lowers the category. -/
theorem classify_mono (r : Risk) (rs : List Risk) :
    (classify rs).rank ≤ (classify (r :: rs)).rank := rank_join_right _ _

/-- Annex I, category III(e): the 100 °C threshold; 99 °C is category II. -/
theorem heat_threshold :
    (Risk.heatEnvironment 100).category = .III ∧ (Risk.heatEnvironment 99).category = .II := by
  decide

/-- Annex I, category III(f): the -50 °C threshold; -49 °C is category II. -/
theorem cold_threshold :
    (Risk.coldEnvironment (-50)).category = .III ∧
      (Risk.coldEnvironment (-49)).category = .II := by decide

/-- Annex I, category I(c): hot surfaces up to 50 °C are minimal risks; 51 °C is not. -/
theorem hotSurface_threshold :
    (Risk.hotSurface 50).category = .I ∧ (Risk.hotSurface 51).category = .II := by decide

/-- Annex I, category III(e): the category rises with the temperature of the environment. -/
theorem heat_mono {t₁ t₂ : Int} (h : t₁ ≤ t₂) :
    (Risk.heatEnvironment t₁).category.rank ≤ (Risk.heatEnvironment t₂).category.rank := by
  simp only [Risk.category]
  split <;> split <;> simp [Category.rank] <;> omega

/-- Annex I, category I(d) counterexample: sunglasses are category I, but eclipse glasses are
    not. -/
theorem eclipse_not_minimal :
    (Risk.sunlightEyes false).category = .I ∧ (Risk.sunlightEyes true).category = .II := by
  decide

/-! ## Conformity assessment procedures (Art. 19, Annexes IV to VIII) -/

/-- Art. 19: the conformity assessment modules. -/
inductive AssessmentModule where
  /-- Annex IV: internal production control (Module A). -/
  | A
  /-- Annex V: EU type-examination (Module B). -/
  | B
  /-- Annex VI: conformity to type based on internal production control (Module C). -/
  | C
  /-- Annex VII: conformity to type plus supervised product checks at random intervals
      (Module C2). -/
  | C2
  /-- Annex VIII: conformity to type based on quality assurance of the production process
      (Module D). -/
  | D
  deriving DecidableEq, Repr

/-- Art. 19(a) to (c) and its last subparagraph: the procedures open for a category;
    `singleUnit` for PPE produced as a single unit to fit an individual user. -/
def procedures (c : Category) (singleUnit : Bool) : List (List AssessmentModule) :=
  match c with
  | .I => [[.A]]
  | .II => [[.B, .C]]
  | .III => [[.B, .C2], [.B, .D]] ++ (if singleUnit then [[.B, .C]] else [])

/-- Art. 19: the procedure followed is one of those open for the category. -/
def follows (c : Category) (singleUnit : Bool) (proc : List AssessmentModule) : Bool :=
  (procedures c singleUnit).contains proc

/-- Annexes V, VII, VIII: Modules B, C2 and D involve a notified body; A and C do not. -/
def AssessmentModule.notifiedBody : AssessmentModule → Bool
  | .B | .C2 | .D => true
  | _ => false

/-- Art. 19: a procedure involves a notified body when one of its modules does. -/
def involvesNotifiedBody (proc : List AssessmentModule) : Bool := proc.any (·.notifiedBody)

/-- Art. 19: every procedure for categories II and III involves a notified body, and the only
    procedure for category I does not. -/
theorem notifiedBody_iff (c : Category) (s : Bool) :
    ∀ p ∈ procedures c s, involvesNotifiedBody p = (c != .I) := by
  cases c <;> cases s <;> decide

/-- Art. 19(b), (c): every procedure for categories II and III starts with EU type-examination. -/
theorem typeExamination_first (c : Category) (s : Bool) (h : c ≠ .I) :
    ∀ p ∈ procedures c s, p.head? = some .B := by
  cases c <;> cases s <;> first | exact absurd rfl h | decide

/-- Art. 19, last subparagraph: the single-unit derogation only concerns category III. -/
theorem singleUnit_only_III (c : Category) (h : c ≠ .III) :
    procedures c true = procedures c false := by
  cases c <;> first | rfl | exact absurd rfl h

/-- Art. 19(c) counterexample: B + C is not open to category III produced in series. -/
theorem III_series_no_C : follows .III false [.B, .C] = false ∧ follows .III true [.B, .C] = true := by
  decide

/-! ## The EU type-examination certificate (Annex V) and product checks (Annexes VII, VIII) -/

/-- Annex V point 6.1: maximum validity of a new or renewed certificate, in months (five
    years). -/
def maxValidityMonths : Nat := 60

/-- Annex V point 6.1: the expiry date of a certificate issued or renewed on `issued` is
    lawful. -/
def expiryOk (issued expiry : Date) : Bool :=
  decide (issued < expiry) && decide (expiry ≤ issued.addMonths maxValidityMonths)

/-- Annex V point 6.1: the latest possible expiry date. -/
def latestExpiry (issued : Date) : Date := issued.addMonths maxValidityMonths

/-- Annex V point 6.1, example: for a certificate issued on 29 February 2024 the latest expiry
    (28 February 2029) is lawful. -/
theorem latestExpiry_ok : expiryOk ⟨2024, 2, 29⟩ (latestExpiry ⟨2024, 2, 29⟩) = true := by decide

/-- Annex V point 7.4, last subparagraph: the review application is lodged at the earliest
    12 months and at the latest 6 months before expiry (see Assumptions). -/
def reviewApplicationTimely (expiry applied : Date) : Bool :=
  decide (expiry ≤ applied.addMonths 12) && decide (applied.addMonths 6 ≤ expiry)

/-- Annex V point 7.4: a timely review application is lodged before expiry. -/
theorem timely_before_expiry {expiry applied : Date} (ha : applied.Valid)
    (h : reviewApplicationTimely expiry applied = true) : applied ≤ expiry := by
  simp only [reviewApplicationTimely, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans (Date.toDays_le_addMonths ha 6) h.2

/-- Annex V points 7.4 to 7.6: the review procedure. -/
inductive Review where
  /-- Annex V point 7.5: examination and tests where necessary. -/
  | full
  /-- Annex V point 7.6: simplified review without examinations and tests. -/
  | simplified
  deriving DecidableEq, Repr

/-- Annex V points 7.4 and 7.6: the simplified review applies unless the type was modified or
    the notified body finds a change in the state of the art. -/
def reviewKind (modified stateOfArtChanged : Bool) : Review :=
  if modified || stateOfArtChanged then .full else .simplified

/-- Annex V point 7.6, last subparagraph: a change in the state of the art always leads to the
    full review. -/
theorem stateOfArt_full (m : Bool) : reviewKind m true = .full := by
  cases m <;> rfl

/-- Annex V point 8, last subparagraph: the notified body keeps the file five years after the
    expiry of the certificate. -/
def notifiedBodyRetentionEnd (expiry : Date) : Date := expiry.addMonths 60

/-- Annex VII point 4.2: the first supervised product check takes place no more than one year
    after the issue of the certificate. -/
def firstCheckDeadline (issued : Date) : Date := issued.addMonths 12

/-- Annex VII point 4.2 and Annex VIII point 4.3: product checks and audits at least once a
    year; `next` is due within 12 months of `previous`. -/
def annualCheckOk (previous next : Date) : Bool := decide (next ≤ previous.addMonths 12)

/-- Annex VII point 4.2: the first check deadline is never before the issue of the
    certificate. -/
theorem issued_le_firstCheck {issued : Date} (h : issued.Valid) :
    issued ≤ firstCheckDeadline issued :=
  Date.toDays_le_addMonths h 12

/-! ## Economic operators (Arts. 8 to 13) -/

/-- Art. 12: an importer or distributor that places PPE on the market under its own name or
    trademark, or modifies PPE so that compliance may be affected, is a manufacturer; same rule
    as Art. 10 of Directive 2014/35/EU, reused. -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 12: a distributor that sells PPE under its own brand becomes a manufacturer. -/
theorem ownBrand_manufacturer : effectiveRole .distributor true false = .manufacturer := rfl

/-- Arts. 8(3), 9(2)(a), 10(8), Annex V point 9, Annex VII point 5.2: documents kept for the
    market surveillance authorities. -/
inductive Document where
  /-- Art. 8(2), Annex III. -/
  | technicalDocumentation
  /-- Art. 15, Annex IX. -/
  | declarationOfConformity
  /-- Annex V point 9: copy of the EU type-examination certificate, annexes and additions. -/
  | typeExaminationCertificate
  /-- Annex VII point 5.2: the notified body's test report. -/
  | testReport
  deriving DecidableEq, Repr

/-- Art. 8(3), Annex V point 9 and Annex VII point 5.2 (manufacturer), Art. 9(2)(a)
    (authorised representative), Art. 10(8) (importer: a copy of the declaration; it only
    ensures that the technical documentation can be made available). Distributors keep
    nothing. -/
def keeps (r : Role) (proc : List AssessmentModule) : List Document :=
  match r with
  | .manufacturer =>
    [.technicalDocumentation, .declarationOfConformity] ++
      (if proc.contains .B then [.typeExaminationCertificate] else []) ++
      (if proc.contains .C2 then [.testReport] else [])
  | .authorisedRepresentative => [.declarationOfConformity, .technicalDocumentation]
  | .importer => [.declarationOfConformity]
  | _ => []

/-- Arts. 8(3), 9(2)(a), 10(8), Annexes IV to VIII: 10 years after placing on the market,
    computed as in `LowVoltage.retentionEnd`. -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Art. 8(3): the 10-year period is 120 calendar months. -/
theorem retentionEnd_eq (placed : Date) : retentionEnd placed = placed.addMonths 120 := rfl

/-- Arts. 8(3), 9(2)(a), 10(8): `r` must still hold `doc` on `today`. -/
def mustKeep (r : Role) (proc : List AssessmentModule) (doc : Document) (placed today : Date) :
    Bool :=
  decide (doc ∈ keeps r proc) && decide (today ≤ retentionEnd placed)

/-- Annex V points 8 and 9, example: for a five-year certificate issued on 21 April 2018 and
    PPE placed on the market that day, the notified body's retention (five years after expiry)
    ends no later than the manufacturer's 10 years. -/
theorem nb_retention_le_manufacturer :
    notifiedBodyRetentionEnd (latestExpiry ⟨2018, 4, 21⟩) ≤ retentionEnd ⟨2018, 4, 21⟩ := by
  decide

/-- Art. 10(8): an importer keeps the declaration but not the technical documentation. -/
theorem importer_keeps (p : List AssessmentModule) :
    Document.declarationOfConformity ∈ keeps .importer p ∧
      Document.technicalDocumentation ∉ keeps .importer p := by simp [keeps]

/-- Art. 13: end of the period to identify a supplier or customer (10 years), reused from
    `LowVoltage.identificationEnd`. -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 9(1), (2): the authorised representative's mandate; the same rule as Art. 7 of
    Directive 2014/35/EU (Art. 8(1) and drawing up the technical documentation excluded; at
    least keeping documents, information and cooperation). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 9(1): a mandate to draw up the technical documentation is invalid. -/
theorem mandate_no_techdoc (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.drawUpTechnicalDocumentation :: ts) = false :=
  LowVoltage.mandate_no_techdoc w ts

/-- Art. 10(2) and (4): the importer may place PPE on the market. The checks of Art. 10(2) are
    those of `LowVoltage.ImporterChecks` (conformity assessment, technical documentation, CE
    marking, documents, Art. 8(5) and (6), no reason to believe in non-conformity);
    Art. 10(4) adds the instructions of Annex II point 1.4 in an easily understood language. -/
def importerMayPlace (c : LowVoltage.ImporterChecks) (instructionsInLanguage : Bool) : Bool :=
  c.mayPlace && instructionsInLanguage

/-- Art. 11(2): the distributor may make PPE available; the checks are those of
    `LowVoltage.DistributorChecks` (CE marking, documents, instructions in language, Art. 8(5)
    and (6), Art. 10(3), no reason to believe in non-conformity). -/
def distributorMayMakeAvailable (c : LowVoltage.DistributorChecks) : Bool := c.mayMakeAvailable

/-- Art. 10(2): an importer may not place PPE without the CE marking. -/
theorem importer_needs_ce (c : LowVoltage.ImporterChecks) (i : Bool) (h : c.ceMarking = false) :
    importerMayPlace c i = false := by
  simp [importerMayPlace, LowVoltage.ImporterChecks.mayPlace, h]

/-! ## Making available, free movement, presumption of conformity (Arts. 4, 7, 14, 15) -/

/-- Art. 4: PPE may be made available only if, properly maintained and used for its intended
    purpose, it complies with the Regulation and does not endanger persons, domestic animals or
    property. -/
def art4 (complies endangers : Bool) : Bool := complies && !endangers

/-- Art. 7(2): non-compliant PPE may be shown at a trade fair, exhibition or demonstration with a
    visible sign stating that it does not comply and is not available. -/
def mayShowAtFair (complies visibleSign : Bool) : Bool := complies || visibleSign

/-- Art. 7(2): showing non-compliant PPE without the sign may be prevented. -/
theorem fair_needs_sign : mayShowAtFair false false = false := rfl

/-- Art. 14: conformity with harmonised standards whose references are published in the OJ
    gives a presumption of conformity with the requirements of Annex II they cover. -/
def presumedConforming (conformsStandard referencePublished requirementCovered : Bool) : Bool :=
  conformsStandard && referencePublished && requirementCovered

/-- Art. 15(3): a single EU declaration of conformity is drawn up for all Union acts requiring
    one; the number of declarations for the PPE. -/
def declarationsRequired (actsRequiringDeclaration : Nat) : Nat :=
  if actsRequiringDeclaration = 0 then 0 else 1

/-! ## CE marking (Arts. 16 and 17) -/

/-- Art. 17(3) (see Assumptions): the notified body number follows the CE marking for
    category III PPE assessed under Module C2 or D. -/
def nbNumberRequired (c : Category) (proc : List AssessmentModule) : Bool :=
  c == .III && (proc.contains .C2 || proc.contains .D)

/-- Arts. 16 and 17: the facts of the marking of PPE. -/
structure Marking where
  /-- Art. 16: the general principles of Art. 30 of Regulation 765/2008 (reused). -/
  affixing : CEAffixing := {}
  /-- Art. 17(1): affixed visibly, legibly and indelibly to the PPE. -/
  onProduct : Bool := true
  /-- Art. 17(1): affixing to the PPE is not possible or not warranted. -/
  productUnsuitable : Bool := false
  /-- Art. 17(1): affixed to the packaging and the accompanying documents. -/
  onPackagingAndDocuments : Bool := false
  /-- Art. 17(2): affixed before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 17(3): the identification number following the marking, if any. -/
  nbNumber : Option Nat := none
  deriving DecidableEq, Repr

/-- Arts. 16, 17(1), (2): the CE marking itself is lawful (Art. 30 of Regulation 765/2008, on
    the PPE or, where unsuitable, on the packaging and documents, before placing). -/
def Marking.placementOk (m : Marking) : Bool :=
  m.affixing.lawful && (m.onProduct || (m.productUnsuitable && m.onPackagingAndDocuments)) &&
    m.beforePlacing

/-- Art. 17(3): the notified body number `nb` follows the marking where required. -/
def Marking.numberOk (m : Marking) (c : Category) (proc : List AssessmentModule) (nb : Nat) :
    Bool :=
  !nbNumberRequired c proc || m.nbNumber == some nb

/-- Arts. 16, 17(1) to (3): the marking of PPE of category `c` assessed under `proc` with the
    notified body `nb` (for Module C2 or D) is lawful. -/
def Marking.lawful (m : Marking) (c : Category) (proc : List AssessmentModule) (nb : Nat) :
    Bool :=
  m.placementOk && m.numberOk c proc nb

/-- Art. 17(3): a category III marking without the body's number is unlawful under Module D. -/
theorem III_needs_number : ({} : Marking).lawful .III [.B, .D] 123 = false := by decide

/-- Art. 17(2): a marking affixed after placing on the market is unlawful. -/
theorem after_placing_unlawful (m : Marking) (c : Category) (p : List AssessmentModule) (nb : Nat)
    (h : m.beforePlacing = false) : m.lawful c p nb = false := by
  simp [Marking.lawful, Marking.placementOk, h]

/-- Non-vacuity witness for Arts. 16 and 17: a category I marking on the product. -/
theorem marking_witness : ({} : Marking).lawful .I [.A] 0 = true := by decide

/-! ## Notification of bodies (Art. 28(5)) -/

/-- Art. 28(5): the objection period, two weeks with an accreditation certificate and two months
    without. -/
def objectionPeriod (accredited : Bool) : Period := if accredited then .weeks 2 else .months 2

/-- Art. 28(5): the body may act as a notified body on `today` if no objection was raised and
    the objection period, computed under Regulation 1182/71, has ended. -/
def mayActAsNotifiedBody (hol : List Date) (notified : Date) (accredited objection : Bool)
    (today : Date) : Bool :=
  !objection && decide (periodEnd hol notified (objectionPeriod accredited) < today.toDays)

/-- Art. 28(5): an objection prevents the body from acting. -/
theorem objection_blocks (hol : List Date) (n : Date) (a : Bool) (t : Date) :
    mayActAsNotifiedBody hol n a true t = false := rfl

/-! ## PPE presenting a risk and formal non-compliance (Arts. 38 and 41) -/

/-- Art. 38(7): the provisional measure is deemed justified once three months from receipt of
    the information have passed without objection. -/
def deemedJustified (hol : List Date) (received : Date) (objection : Option Date) (today : Date) :
    Bool :=
  let last := periodEnd hol received (.months 3)
  decide (last < today.toDays) &&
    match objection with
    | none => true
    | some o => decide (last < o.toDays)

/-- Art. 38(7): an objection raised on the day of receipt prevents the deemed justification. -/
theorem timely_objection (hol : List Date) {r : Date} (hr : r.Valid) (t : Date) :
    deemedJustified hol r (some r) t = false := by
  have h1 := lastDay_le_periodEnd hol r (.months 3)
  have h2 := Date.toDays_le_addMonths hr 3
  simp only [Period.lastDay] at h1
  have h3 : decide (periodEnd hol r (.months 3) < r.toDays) = false :=
    decide_eq_false (Nat.not_lt.mpr (Nat.le_trans h2 h1))
  simp [deemedJustified, h3]

/-- Art. 41(1): the findings of formal non-compliance. -/
inductive Finding where
  /-- Art. 41(1)(a): CE marking affixed in violation of Art. 30 of Regulation 765/2008 or
      Art. 17. -/
  | ceUnlawful
  /-- Art. 41(1)(b): CE marking not affixed. -/
  | ceMissing
  /-- Art. 41(1)(c): notified body number affixed in violation of Art. 17 or missing. -/
  | nbNumber
  /-- Art. 41(1)(d): declaration not drawn up or not correctly. -/
  | declaration
  /-- Art. 41(1)(e): technical documentation unavailable or incomplete. -/
  | technicalDocumentation
  /-- Art. 41(1)(f): information under Art. 8(6) or 10(3) absent, false or incomplete. -/
  | contactInformation
  /-- Art. 41(1)(g): another administrative requirement of Art. 8 or 10 not fulfilled. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 41(1): the Member State requires the operator to end the non-compliance when it makes
    any finding. -/
def mustRequireEnd (fs : List Finding) : Bool := !fs.isEmpty

/-- Art. 41(2): restrictive measures follow when the non-compliance persists. -/
def restrictiveMeasures (fs : List Finding) (persists : Bool) : Bool := mustRequireEnd fs && persists

/-- Arts. 17 and 41(1)(a) to (c): the findings that a marking gives rise to. -/
def markingFindings (m : Option Marking) (c : Category) (proc : List AssessmentModule)
    (nb : Nat) : List Finding :=
  match m with
  | none => [.ceMissing]
  | some m =>
    (if m.placementOk then [] else [.ceUnlawful]) ++
      (if m.numberOk c proc nb then [] else [.nbNumber])

/-- Arts. 17 and 41(1): a lawful marking gives rise to no finding. -/
theorem lawful_no_findings (m : Marking) (c : Category) (p : List AssessmentModule) (nb : Nat)
    (h : m.lawful c p nb = true) : markingFindings (some m) c p nb = [] := by
  simp only [Marking.lawful, Bool.and_eq_true] at h
  simp [markingFindings, h.1, h.2]

/-! ## Emergency procedures (Arts. 41a to 41d) -/

/-- Art. 41a(1) to (3): Arts. 41b to 41e apply only with a Commission implementing act under
    Art. 28 of Regulation 2024/2747, to PPE designated as crisis-relevant goods, during the
    internal market emergency mode; Art. 41c(7) also applies after the mode ends. -/
def emergencyRulesApply (implementingAct designated modeActive : Bool) : Bool :=
  implementingAct && designated && modeActive

/-- Art. 41a(1), (2) and (3), second subparagraph: Art. 41c(7) (no CE marking on authorised
    PPE) applies during the emergency mode and after its expiry or deactivation, so it only
    needs the mode to have been activated. -/
def art41c7Applies (implementingAct designated modeActivated : Bool) : Bool :=
  implementingAct && designated && modeActivated

/-- Art. 41a(3): after the mode ends, Art. 41c(7) still applies but the other emergency rules
    do not. -/
theorem after_mode_only_41c7 :
    emergencyRulesApply true true false = false ∧ art41c7Applies true true true = true := by
  decide

/-- Art. 41c: a national authorisation to place PPE on the market without the notified body
    procedure. -/
structure Authorisation where
  /-- Art. 41c(1): the Member State granting it (code). -/
  grantedBy : String
  /-- Art. 41c(4): Member States that recognised its validity. -/
  recognisedBy : List String := []
  /-- Art. 41c(2), (3): the Commission extended it to the whole Union. -/
  unionWide : Bool := false
  /-- Art. 41c(6)(c): the end date of validity. -/
  endDate : Date
  deriving DecidableEq, Repr

/-- Art. 41c(2) to (4): the territories where the authorisation is valid. -/
def Authorisation.validIn (a : Authorisation) (ms : String) : Bool :=
  a.unionWide || ms == a.grantedBy || a.recognisedBy.contains ms

/-- Art. 41c(6)(c): the end date cannot go beyond the last day of the emergency mode. -/
def Authorisation.endOk (a : Authorisation) (modeEnd : Date) : Bool := decide (a.endDate ≤ modeEnd)

/-- Art. 41c(7): PPE placed on the market under an authorisation shall not bear the CE
    marking. -/
def mayBearCE (emergencyAuthorised : Bool) : Bool := !emergencyAuthorised

/-- Art. 41c(1), (4): the granting Member State is always covered. -/
theorem validIn_granting (a : Authorisation) : a.validIn a.grantedBy = true := by
  simp [Authorisation.validIn]

/-- Art. 41d(5): manufacturers may rely on the emergency standards or common specifications
    until the end of the emergency mode, not from the following day. -/
def emergencyPresumption (modeEnd day : Date) : Bool := decide (day ≤ modeEnd)

/-! ## Delegated acts (Art. 43) -/

/-- Art. 43(2): the end of the `n`-th five-year period of the delegation (n = 0 for the first),
    running from 21 April 2018 with tacit extensions. -/
def delegationPeriodEnd (n : Nat) : Date := application.addMonths (60 * (n + 1))

/-- Art. 43(2): the Commission's report is due nine months before the end of a period. -/
def reportTimely (report periodEnd : Date) : Bool := decide (report.addMonths 9 ≤ periodEnd)

/-- Art. 43(5): the objection period of the Parliament and Council, two months, extended by two
    months on their initiative. -/
def delegatedObjectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 43(2): the first period ends on 21 April 2023. -/
theorem first_period_end : delegationPeriodEnd 0 = ⟨2023, 4, 21⟩ := by decide

/-! ## Transitional provisions (Art. 47) -/

/-- Art. 47(2): an EC type-examination certificate or approval decision under Directive
    89/686/EEC is valid on `day` if it has not expired and `day` is not after 21 April 2023. -/
def legacyCertificateValid (expiry day : Date) : Bool :=
  decide (day ≤ expiry) && decide (day ≤ legacyCertificatesEnd)

/-- Art. 47(1), (2): a product conforming to Directive 89/686/EEC may be made available if
    placed on the market before 21 April 2019, with a certificate valid at that time where one
    was needed (`cert` is its expiry date). -/
def legacyMayBeMadeAvailable (placed : Date) (conforms89 : Bool) (cert : Option Date) : Bool :=
  conforms89 && decide (placed < legacyPlacingCutoff) &&
    match cert with
    | none => true
    | some e => legacyCertificateValid e placed

/-- Arts. 4 and 47: PPE may be made available if it complies with the Regulation or falls under
    the transitional rule. -/
def mayBeMadeAvailable (complies2016 endangers : Bool) (placed : Date) (conforms89 : Bool)
    (cert : Option Date) : Bool :=
  art4 complies2016 endangers || legacyMayBeMadeAvailable placed conforms89 cert

/-- Art. 47(2): no legacy certificate is valid after 21 April 2023, whatever its expiry date. -/
theorem legacy_certificates_end (e d : Date) (h : legacyCertificatesEnd < d) :
    legacyCertificateValid e d = false := by
  have h3 : decide (d ≤ legacyCertificatesEnd) = false :=
    decide_eq_false (fun h2 => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h2))
  simp [legacyCertificateValid, h3]

/-- Art. 47(1): no legacy product placed on or after 21 April 2019 may rely on the Directive. -/
theorem legacy_cutoff (p : Date) (c : Bool) (cert : Option Date) (h : legacyPlacingCutoff ≤ p) :
    legacyMayBeMadeAvailable p c cert = false := by
  have : decide (p < legacyPlacingCutoff) = false :=
    decide_eq_false (fun h2 => absurd (Nat.lt_of_lt_of_le h2 h) (Nat.lt_irrefl _))
  simp [legacyMayBeMadeAvailable, this]

/-- Annex V and Art. 47(2) (see Assumptions): the type-examination basis for placing PPE on
    the market on `placed` under Modules B to D is a new EU type-examination certificate, or an
    EC type-examination certificate or approval decision under Directive 89/686/EEC (expiry
    `legacyExpiry`) still valid on that day. -/
def typeExaminationBasisOk (placed : Date) (euCertificate : Bool) (legacyExpiry : Option Date) :
    Bool :=
  euCertificate ||
    match legacyExpiry with
    | none => false
    | some e => legacyCertificateValid e placed

/-- Art. 47(2): from 22 April 2023 only an EU type-examination certificate will do. -/
theorem basis_after_2023 (p e : Date) (h : legacyCertificatesEnd < p) :
    typeExaminationBasisOk p false (some e) = false := by
  simp only [typeExaminationBasisOk, Bool.false_or]
  exact legacy_certificates_end e p h

/-! ## Link with Directive 89/656/EEC (use of PPE at work) -/

/-- Art. 6 of this Regulation and Art. 4(1) of Directive 89/656/EEC: the workplace item, with
    the product rules of this Regulation applying when the product is in scope and its
    conformity taken from `conforms`. -/
def workplaceItem (i : Social.PPEUse.PPEItem) (p : Product) (conforms : Bool) :
    Social.PPEUse.PPEItem :=
  { i with productRulesApply := p.inScope, conformsProductRules := conforms }

/-- Art. 4(1) of Directive 89/656/EEC: an employer may not provide in-scope PPE that does not
    conform to this Regulation, whatever its protective qualities. -/
theorem nonconforming_not_suitable (i : Social.PPEUse.PPEItem) (p : Product)
    (h : p.inScope = true) (risks : List Social.PPEUse.Hazard) :
    Social.PPEUse.art4_1 risks (workplaceItem i p false) = false := by
  simp [Social.PPEUse.art4_1, Social.PPEUse.PPEItem.basicOk, workplaceItem, h]

/-- Art. 2(2)(b) of this Regulation and Art. 2(2)(e) of Directive 89/656/EEC: sports equipment
    is outside the workplace definition, while sporting self-defence PPE (for example a boxing
    head guard) is within this Regulation. -/
theorem sport_contrast :
    Social.PPEUse.Equipment.isPPE
        { wornOrHeld := true, designedToProtect := true, excluded := some .sports } = false ∧
      ({ exclusion := some (.selfDefence true) } : Product).inScope = true := by decide

end EuLaw.InternalMarket.PPERegulation
