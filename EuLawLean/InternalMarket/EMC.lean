import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.Digital.RadioEquipment

/-!
# Directive 2014/30/EU: electromagnetic compatibility

Directive 2014/30/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to electromagnetic compatibility
(recast), OJ L 96, 29.3.2014, p. 79, ELI <http://data.europa.eu/eli/dir/2014/30/oj>, CELEX
32014L0030 (the EMC Directive).

Version used: the consolidated text 02014L0030-20260530, retrieved from CELLAR on 11 December
2026. It includes the two amending acts recorded by CELLAR: Regulation (EU) 2018/1139 (M1, OJ L
212, 22.8.2018), which replaced Art. 2(2)(b) (aviation equipment), and Directive (EU) 2024/2749
(M2, OJ L, 2024/2749, 8.11.2024), which added the definitions of Art. 3(1)(26) and (27), the
emergency procedures of Chapter 5a (Arts. 40a to 40c) linked to the Internal Market Emergency
and Resilience Act, Regulation (EU) 2024/2747, and Art. 41(2a). The transposition and application
dates of Directive 2024/2749 itself were not read in this run and are not modelled.

Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the Directive; none is cited.

## Reuse

The Directive belongs to the 2014 alignment package of the New Legislative Framework, like the
Low Voltage Directive 2014/35/EU. Where the text read here has the same structure, the rules of
`EuLaw.InternalMarket.LowVoltage` are reused: retention periods, mandate of the authorised
representative, checks of importers and distributors, corrective action, requalification as
manufacturer, technical documentation, EU declaration of conformity, CE marking, the national
procedure and its three-month objection period, formal non-compliance and the emergency
procedures. Roles and the CE marking principles come from `EuLaw.InternalMarket.Accreditation`
(Regulation (EC) No 765/2008). The date of repeal of Directive 1999/5/EC comes from
`EuLaw.Digital.RadioEquipment`.

## Modelled

* Definitions of apparatus, fixed installation and equipment (Art. 3(1)(1) to (3)), with
  components, sub-assemblies and mobile installations treated as apparatus (Art. 3(2)).
* Scope (Art. 2): the five exclusions of Art. 2(2), including the aviation exclusion as amended
  by Regulation 2018/1139 (manned and certified unmanned aircraft), the radio amateur exclusion
  with the kits and modified equipment of the second subparagraph, inherently benign equipment
  (both conditions) and custom built evaluation kits; the displacement by more specific Union
  legislation per essential requirement and from its date of implementation (Art. 2(3)).
* Essential requirements (Art. 6, Annex I) and their presumption from harmonised standards
  (Art. 13): emission, immunity and, for fixed installations, good
  engineering practices.
* Free movement (Art. 5): special measures and trade fairs.
* Economic operators (Arts. 7 to 12): 10-year retention, mandate, importer and distributor checks,
  corrective action, requalification, identification of suppliers and customers.
* Conformity assessment (Art. 14, Annexes II and III): Module A, or Module B followed by
  Module C, with Module B restricted to some aspects and Module A applied to the others; the
  electromagnetic compatibility assessment of Annex II point 2; the technical documentation; the
  EU-type examination (single notified body, certificate or reasoned refusal, additional approval
  of modifications, retention of the certificate).
* EU declaration of conformity (Art. 15, Annex IV, point 7 on the notified body), CE marking
  (Arts. 16 and 17), information on use and the residential restriction (Art. 18).
* Fixed installations (Art. 19): the provisions not compulsory for apparatus dedicated to a
  particular fixed installation, the accompanying documentation, the documentation of good
  engineering practices held while the installation is in operation, the response of the
  authorities to indications of non-compliance.
* Notified bodies, in part: requirements as Boolean inputs (Art. 24), presumption (Art. 25),
  subcontracting (Art. 26), the objection period of two weeks or two months (Art. 28(5)), the
  certificate decisions of Art. 32(3) to (5).
* Safeguard procedure (Arts. 38 and 39), formal non-compliance (Art. 40), emergency procedures
  (Arts. 40a to 40c), committee procedures (Art. 41).
* Dates: entry into force and application (Art. 46), transposition (Art. 44), repeal of Directive
  2004/108/EC (Art. 45), transitional provision (Art. 43).

Not modelled: Art. 1 (subject matter), Art. 4 beyond the Boolean "complies", the notifying
authorities (Arts. 20 to 23), Arts. 27, 29 to 31 and 33 to 36 beyond what is said above, market
surveillance under Regulation 765/2008 (Art. 37), penalties (Art. 42), Annexes V and VI.

## Checked figures and rules

* Art. 2(2)(a): equipment covered by Directive 1999/5/EC. Art. 2(2)(b) (as amended by Regulation
  2018/1139): aviation equipment within that Regulation and intended exclusively for airborne
  use: (i) aircraft other than unmanned aircraft, with engines, propellers, parts and
  non-installed equipment; (ii) unmanned aircraft whose design is certified under Art. 56(1) of
  that Regulation and which operate only on frequencies allocated for protected aeronautical use.
  Art. 2(2)(c): radio amateur equipment unless made available on the market; kits of components
  and equipment modified by and for radio amateurs are not regarded as made available.
  Art. 2(2)(d): both (i) and (ii). Art. 2(2)(e): custom built, for professionals, solely at
  research and development facilities.
* Art. 3(1)(2), (3), Art. 3(2): definitions as stated above.
* Art. 7(3), Art. 8(2)(a), Art. 9(7), Annex II point 5.2, Annex III Part A point 9, Part B
  point 3.2: 10 years after placing on the market. Art. 12: 10 years after being supplied and
  after supplying. Annex III Part A point 8: the notified body keeps the certificate until the
  expiry of its validity. Art. 19(1) fourth subparagraph: documentation of good engineering
  practices held for as long as the fixed installation is in operation.
* Art. 14: Annex II (Module A) or Annex III (Module B followed by Module C); Module B may be
  restricted to some aspects if Module A is applied to the others. Annex III Part A point 2:
  Module B examines the technical documentation without a specimen (design type).
* Art. 19(1) second subparagraph: Arts. 6 to 12 and 14 to 18 are not compulsory for apparatus
  intended for a particular fixed installation and otherwise not made available.
* Art. 28(5): two weeks with an accreditation certificate, two months without.
* Art. 38(7): three months. Art. 38(5)(b), Art. 39(3): shortcomings only in harmonised standards
  (Art. 13). Art. 39(1): the implementing act names no committee procedure; Art. 31(4) uses the
  advisory procedure of Art. 41(2); Arts. 40a(4) and 40b(3) the examination procedure of
  Art. 41(2a).
* Art. 43: equipment under Directive 2004/108/EC placed on the market before 20 April 2016.
  Art. 44(1): transposition by 19 April 2016, application from 20 April 2016. Art. 45: repeal of
  Directive 2004/108/EC from 20 April 2016. Art. 46: entry into force on the twentieth day after
  publication (18 April 2014).

## Assumptions

* Art. 2(2)(a) still names Directive 1999/5/EC, repealed by Directive 2014/53/EU from 13 June
  2016. The input `radioEquipment` reads the exclusion as covering radio equipment within the
  Radio Equipment Directive; the correlation clause of that Directive was not read in this run.
* Art. 3(1): an item that is both "several types of apparatus permanently at a predefined
  location" and flagged as a mobile installation or single functional unit is classified as a
  fixed installation; the facts are mutually exclusive in practice.
* Art. 2(3): displacement is modelled per essential requirement of Annex I (emission, immunity,
  installation practice); partial overlap within one requirement is not modelled.
* Art. 14: the "aspects of the essential requirements" are taken at the level of Annex I
  point 1(a) (emission) and 1(b) (immunity).
* Arts. 14, 15 and 17 speak only of apparatus: fixed installations have no conformity
  assessment procedure, EU declaration or CE marking under the Directive.
* Art. 38(1) third subparagraph: the "relevant notified body" exists only where Module B was used.
* Qualitative duties (due care, adequacy, good engineering practices) are Boolean inputs.
-/

namespace EuLaw.InternalMarket.EMC

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Dates (Arts. 43 to 46) -/

/-- Art. 46: publication in OJ L 96 of 29 March 2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 46 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 46: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 44(1) first subparagraph: transposition by 19 April 2016. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 44(1) second subparagraph, Art. 46 second paragraph: application from 20 April 2016. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 45: Directive 2004/108/EC is repealed with effect from 20 April 2016. -/
def repealOf2004_108 : Date := ⟨2016, 4, 20⟩

/-- Arts. 44 to 46: publication, entry into force, transposition and application are in order,
    and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      repealOf2004_108 = application := by decide

/-- Arts. 44 and 46: the EMC and Low Voltage Directives of the same package share their dates. -/
theorem same_dates_as_lvd :
    inForce = LowVoltage.inForce ∧ application = LowVoltage.application := by decide

/-- Art. 43: equipment may be made available or put into service if it complies with this
    Directive, or if it complies with Directive 2004/108/EC and was placed on the market before
    20 April 2016. No end date is set for the latter. -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies2004 : Bool) : Bool :=
  complies2014 || (complies2004 && decide (placed < application))

/-- Art. 43: the same cut-off as Art. 25 of the Low Voltage Directive. -/
theorem art43_same_as_lvd (p : Date) (a b : Bool) :
    mayBeMadeAvailable p a b = LowVoltage.mayBeMadeAvailable p a b := rfl

/-- Art. 43: equipment placed on 20 April 2016 complying only with Directive 2004/108/EC is not
    protected; equipment placed the day before is. -/
theorem art43_cutoff :
    mayBeMadeAvailable application false true = false ∧
      mayBeMadeAvailable ⟨2016, 4, 19⟩ false true = true := by decide

/-- Art. 2(2)(a), Art. 46: when this Directive became applicable, Directive 1999/5/EC, named in
    Art. 2(2)(a), was still applicable; the Radio Equipment Directive applied only from 13 June
    2016. -/
theorem radio_exclusion_predates_red : application < Digital.RadioEquipment.applicationDate := by decide

/-! ## Definitions (Art. 3) -/

/-- Art. 3(1)(2), (3), Art. 3(2): the facts used to classify a product or a set-up. -/
structure Item where
  /-- Art. 3(1)(2): a finished appliance or a combination thereof. -/
  finished : Bool := true
  /-- Art. 3(1)(2): made available as a single functional unit. -/
  singleFunctionalUnit : Bool := true
  /-- Art. 3(1)(2), (9): made available on the market. -/
  madeAvailable : Bool := true
  /-- Art. 3(1)(2): intended for the end-user. -/
  forEndUser : Bool := true
  /-- Art. 3(1)(2), (5): liable to generate electromagnetic disturbance, or its performance is
      liable to be affected by such disturbance. -/
  emRelevant : Bool := true
  /-- Art. 3(2)(1): a component or sub-assembly intended for incorporation into an apparatus by
      the end-user. -/
  componentForEndUser : Bool := false
  /-- Art. 3(2)(2): a mobile installation, a combination of apparatus intended to be moved and
      operated in a range of locations. -/
  mobileInstallation : Bool := false
  /-- Art. 3(1)(3): a combination of several types of apparatus (and other devices). -/
  severalApparatusTypes : Bool := false
  /-- Art. 3(1)(3): assembled, installed and intended to be used permanently at a predefined
      location. -/
  permanentAtLocation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1)(1): equipment is any apparatus or fixed installation. -/
inductive Kind where
  /-- Art. 3(1)(2) and Art. 3(2). -/
  | apparatus
  /-- Art. 3(1)(3). -/
  | fixedInstallation
  /-- Neither: not equipment. -/
  | notEquipment
  deriving DecidableEq, Repr

/-- Art. 3(1)(3): the item is a fixed installation. -/
def Item.isFixedInstallation (i : Item) : Bool := i.severalApparatusTypes && i.permanentAtLocation

/-- Art. 3(1)(2): the item meets the definition of apparatus itself. -/
def Item.isApparatusProper (i : Item) : Bool :=
  i.finished && i.singleFunctionalUnit && i.madeAvailable && i.forEndUser && i.emRelevant

/-- Art. 3(1) and (2): classification of an item (fixed installation first, see Assumptions). -/
def classify (i : Item) : Kind :=
  if i.isFixedInstallation then .fixedInstallation
  else if i.isApparatusProper || (i.componentForEndUser && i.emRelevant) || i.mobileInstallation
  then .apparatus
  else .notEquipment

/-- Art. 3(1)(1): the item is equipment. -/
def Kind.isEquipment : Kind → Bool
  | .notEquipment => false
  | _ => true

/-- Art. 3(2)(1): an electromagnetically relevant component for incorporation by the end-user is
    apparatus, although it is not a finished appliance. -/
theorem component_is_apparatus (i : Item) (h1 : i.componentForEndUser = true)
    (h2 : i.emRelevant = true) (hf : i.isFixedInstallation = false) :
    classify i = .apparatus := by
  simp [classify, hf, h1, h2]

/-- Art. 3(2)(2): a mobile installation is apparatus. -/
theorem mobile_is_apparatus (i : Item) (h : i.mobileInstallation = true)
    (hf : i.isFixedInstallation = false) : classify i = .apparatus := by
  simp [classify, hf, h]

/-- Art. 3(1)(2) counterexample: a component sold to manufacturers for incorporation (not to
    the end-user) and not a finished appliance is not apparatus. -/
theorem professional_component_not_apparatus :
    classify { finished := false, componentForEndUser := false } = .notEquipment := by decide

/-- Art. 3(1)(3): a factory line of several types of apparatus installed permanently is a fixed
    installation. -/
theorem factory_fixed :
    classify { severalApparatusTypes := true, permanentAtLocation := true } =
      .fixedInstallation := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(2)(b)(i), (ii): the kinds of aviation equipment. -/
inductive AircraftKind where
  /-- Point (i): aircraft other than unmanned aircraft, with engines, propellers, parts and
      non-installed equipment. -/
  | manned
  /-- Point (ii): unmanned aircraft, with the same items; `certified` means the design is
      certified under Art. 56(1) of Regulation 2018/1139, `protectedFrequencies` that it operates
      only on frequencies allocated by the ITU Radio Regulations for protected aeronautical use. -/
  | unmanned (certified protectedFrequencies : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2)(b), as amended by Regulation 2018/1139: the aviation facts. -/
structure AviationFacts where
  /-- Art. 2(2)(b): within the scope of Regulation 2018/1139. -/
  within2018_1139 : Bool := true
  /-- Art. 2(2)(b): intended exclusively for airborne use. -/
  exclusivelyAirborne : Bool := true
  /-- Art. 2(2)(b)(i) or (ii). -/
  kind : AircraftKind := .manned
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): the aviation exclusion applies. -/
def AviationFacts.excluded (a : AviationFacts) : Bool :=
  a.within2018_1139 && a.exclusivelyAirborne &&
    match a.kind with
    | .manned => true
    | .unmanned c p => c && p

/-- Art. 2(2)(c) second subparagraph: how radio amateur equipment is supplied. -/
inductive AmateurSupply where
  /-- Built by the amateur, never made available on the market. -/
  | notMadeAvailable
  /-- A kit of components to be assembled by radio amateurs. -/
  | kitOfComponents
  /-- Equipment made available on the market and modified by and for radio amateurs. -/
  | modifiedForAmateurs
  /-- Equipment made available on the market as such. -/
  | marketed
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): the radio amateur facts. -/
structure AmateurFacts where
  /-- Art. 2(2)(c): radio equipment used by radio amateurs within the ITU Radio Regulations. -/
  usedByAmateurs : Bool := true
  /-- Art. 2(2)(c) second subparagraph. -/
  supply : AmateurSupply := .notMadeAvailable
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): excluded unless made available on the market; kits and modified equipment are
    not regarded as made available. -/
def AmateurFacts.excluded (a : AmateurFacts) : Bool :=
  a.usedByAmateurs && a.supply != .marketed

/-- Art. 2(2)(d): the physical characteristics of the equipment. -/
structure BenignFacts where
  /-- Point (i): incapable of generating or contributing to emissions above the level allowing
      other equipment to operate as intended. -/
  noHarmfulEmission : Bool := false
  /-- Point (ii): operates without unacceptable degradation in the disturbance normally
      consequent upon its intended use. -/
  inherentlyImmune : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(d): both conditions are needed. -/
def BenignFacts.excluded (b : BenignFacts) : Bool := b.noHarmfulEmission && b.inherentlyImmune

/-- Art. 2(2)(e): an evaluation kit. -/
structure KitFacts where
  /-- Custom built. -/
  customBuilt : Bool := true
  /-- Destined for professionals. -/
  forProfessionals : Bool := true
  /-- To be used solely at research and development facilities for such purposes. -/
  solelyAtRAndD : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(2)(e): all three conditions. -/
def KitFacts.excluded (k : KitFacts) : Bool := k.customBuilt && k.forProfessionals && k.solelyAtRAndD

/-- Art. 2(2)(a) to (e): the exclusions. -/
inductive Exclusion where
  /-- Point (a): radio equipment (Directive 1999/5/EC, see Assumptions). -/
  | radioEquipment
  /-- Point (b): aviation equipment. -/
  | aviation
  /-- Point (c): radio amateur equipment. -/
  | radioAmateur
  /-- Point (d): inherently benign equipment. -/
  | inherentlyBenign
  /-- Point (e): custom built evaluation kits. -/
  | evaluationKit
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: the facts relevant to scope. -/
structure Facts where
  /-- Art. 3: the item. -/
  item : Item := {}
  /-- Art. 2(2)(a). -/
  radioEquipment : Bool := false
  /-- Art. 2(2)(b), if aviation equipment. -/
  aviation : Option AviationFacts := none
  /-- Art. 2(2)(c), if radio amateur equipment. -/
  amateur : Option AmateurFacts := none
  /-- Art. 2(2)(d). -/
  benign : BenignFacts := {}
  /-- Art. 2(2)(e), if an evaluation kit. -/
  kit : Option KitFacts := none
  deriving DecidableEq, Repr

/-- Art. 2(2): the exclusions that apply. -/
def exclusions (f : Facts) : List Exclusion :=
  (if f.radioEquipment then [.radioEquipment] else []) ++
  (if f.aviation.any AviationFacts.excluded then [.aviation] else []) ++
  (if f.amateur.any AmateurFacts.excluded then [.radioAmateur] else []) ++
  (if f.benign.excluded then [.inherentlyBenign] else []) ++
  (if f.kit.any KitFacts.excluded then [.evaluationKit] else [])

/-- Art. 2: outcome of the scope test. -/
inductive Scope where
  /-- Art. 2(1), Art. 3(1)(1): not equipment. -/
  | notEquipment
  /-- Art. 2(2): equipment, but excluded (first exclusion found). -/
  | excluded (e : Exclusion)
  /-- Art. 2(1): the Directive applies. -/
  | covered
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the scope test. -/
def scope (f : Facts) : Scope :=
  if classify f.item == .notEquipment then .notEquipment
  else match exclusions f with
    | [] => .covered
    | e :: _ => .excluded e

/-- Art. 2(2): covered equipment is subject to no exclusion. -/
theorem covered_no_exclusion (f : Facts) (h : scope f = .covered) : exclusions f = [] := by
  unfold scope at h
  split at h
  · cases h
  · cases he : exclusions f with
    | nil => rfl
    | cons e t => simp [he] at h

/-- Art. 2(1): covered items are equipment. -/
theorem covered_is_equipment (f : Facts) (h : scope f = .covered) :
    classify f.item ≠ .notEquipment := by
  intro hk
  simp [scope, hk] at h

/-- Art. 2(1): non-vacuity witness, a vacuum cleaner on the market is covered. -/
theorem vacuum_cleaner_covered : scope {} = .covered := by decide

/-- Art. 2(2)(d) counterexample: inherently low emissions alone do not exclude the equipment. -/
theorem benign_needs_both :
    scope { benign := { noHarmfulEmission := true } } = .covered ∧
      scope { benign := { noHarmfulEmission := true, inherentlyImmune := true } } =
        .excluded .inherentlyBenign := by decide

/-- Art. 2(2)(c): a kit assembled by an amateur is excluded, a transceiver marketed to amateurs
    is not. -/
theorem amateur_kit_vs_marketed :
    scope { amateur := some { supply := .kitOfComponents } } = .excluded .radioAmateur ∧
      scope { amateur := some { supply := .marketed } } = .covered := by decide

/-- Art. 2(2)(b)(ii): an uncertified drone is covered; a certified drone on protected
    aeronautical frequencies is excluded. -/
theorem drones :
    scope { aviation := some { kind := .unmanned false true } } = .covered ∧
      scope { aviation := some { kind := .unmanned true true } } = .excluded .aviation := by
  decide

/-- Art. 2(2)(b): aviation equipment also used on the ground is covered. -/
theorem not_exclusively_airborne :
    scope { aviation := some { exclusivelyAirborne := false } } = .covered := by decide

/-! ## Essential requirements (Art. 6, Annex I) and other Union legislation (Art. 2(3)) -/

/-- Annex I: the essential requirements. -/
inductive Requirement where
  /-- Point 1(a): disturbance generated does not exceed the level above which other equipment
      cannot operate as intended. -/
  | emission
  /-- Point 1(b): immunity to the disturbance to be expected in the intended use. -/
  | immunity
  /-- Point 2: fixed installations installed applying good engineering practices and respecting
      the information on the intended use of components. -/
  | installationPractice
  deriving DecidableEq, Repr

/-- Art. 6, Annex I: the requirements for each kind of equipment. -/
def requirementsFor : Kind → List Requirement
  | .apparatus => [.emission, .immunity]
  | .fixedInstallation => [.emission, .immunity, .installationPractice]
  | .notEquipment => []

/-- Art. 2(3): more specific Union legislation laying down an essential requirement. -/
structure SpecificLaw where
  /-- The requirement laid down more specifically. -/
  requirement : Requirement
  /-- Its date of implementation. -/
  implemented : Date
  deriving DecidableEq, Repr

/-- Art. 2(3): the requirement is displaced on `today`. -/
def displaced (laws : List SpecificLaw) (today : Date) (r : Requirement) : Bool :=
  laws.any (fun l => l.requirement == r && decide (l.implemented ≤ today))

/-- Art. 2(3): the essential requirements of this Directive that still apply. -/
def applicableRequirements (k : Kind) (laws : List SpecificLaw) (today : Date) :
    List Requirement :=
  (requirementsFor k).filter (fun r => !displaced laws today r)

/-- Art. 2(3), "shall cease to apply": once displaced, a requirement stays displaced. -/
theorem displaced_mono (laws : List SpecificLaw) (r : Requirement) {t₁ t₂ : Date}
    (h : t₁ ≤ t₂) (hd : displaced laws t₁ r = true) : displaced laws t₂ r = true := by
  unfold displaced at *
  rw [List.any_eq_true] at hd ⊢
  obtain ⟨l, hl, hc⟩ := hd
  refine ⟨l, hl, ?_⟩
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
  refine ⟨hc.1, ?_⟩
  have h1 : l.implemented.toDays ≤ t₁.toDays := hc.2
  have h2 : t₁.toDays ≤ t₂.toDays := h
  show l.implemented.toDays ≤ t₂.toDays
  omega

/-- Art. 2(3): the requirements applicable later are among those applicable earlier. -/
theorem applicable_antitone (k : Kind) (laws : List SpecificLaw) {t₁ t₂ : Date} (h : t₁ ≤ t₂)
    (r : Requirement) (hr : r ∈ applicableRequirements k laws t₂) :
    r ∈ applicableRequirements k laws t₁ := by
  simp only [applicableRequirements, List.mem_filter] at hr ⊢
  refine ⟨hr.1, ?_⟩
  cases hd : displaced laws t₁ r
  · rfl
  · have := displaced_mono laws r h hd
    simp [this] at hr

/-- Art. 13: equipment conforming to harmonised standards (or parts) whose references are
    published in the Official Journal is presumed to meet the essential requirements those
    standards cover; `coveredByStandards` lists them. -/
def presumedRequirements (k : Kind) (coveredByStandards : List Requirement) : List Requirement :=
  (requirementsFor k).filter (· ∈ coveredByStandards)

/-- Art. 13: a requirement not covered by the standards applied is not presumed. -/
theorem not_covered_not_presumed (k : Kind) (c : List Requirement) (r : Requirement)
    (h : r ∉ c) : r ∉ presumedRequirements k c := by
  simp [presumedRequirements, h]

/-- Art. 13: a standard covering only emissions leaves immunity to be demonstrated. -/
theorem emission_standard_only :
    presumedRequirements .apparatus [.emission] = [.emission] := by decide

/-- Art. 2(3): before its date of implementation, the specific legislation displaces nothing. -/
theorem before_implementation :
    applicableRequirements .apparatus [⟨.immunity, ⟨2027, 1, 1⟩⟩] ⟨2026, 12, 31⟩ =
        [.emission, .immunity] ∧
      applicableRequirements .apparatus [⟨.immunity, ⟨2027, 1, 1⟩⟩] ⟨2027, 1, 1⟩ =
        [.emission] := by decide

/-! ## Free movement (Art. 5) -/

/-- Art. 5(2)(a), (b): the grounds for special measures. -/
inductive SpecialGround where
  /-- Point (a): an existing or predicted electromagnetic compatibility problem at a specific
      site. -/
  | siteProblem
  /-- Point (b): protection of public telecommunications networks or receiving or transmitting
      stations used for safety purposes (Art. 3(1)(7)) in well-defined spectrum situations. -/
  | safetyProtection
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): a national measure affecting equipment. -/
structure NationalMeasure where
  /-- Art. 5(1): the equipment complies with the Directive. -/
  equipmentComplies : Bool := true
  /-- Art. 5(1): the measure is taken for reasons relating to electromagnetic compatibility. -/
  emcReason : Bool := true
  /-- Art. 5(2): the measure concerns only the putting into service or use of equipment. -/
  serviceOrUseOnly : Bool := false
  /-- Art. 5(2)(a) or (b): the ground relied on, if any. -/
  ground : Option SpecialGround := none
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the measure is precluded. -/
def NationalMeasure.precluded (m : NationalMeasure) : Bool :=
  m.equipmentComplies && m.emcReason && !(m.serviceOrUseOnly && m.ground.isSome)

/-- Art. 5(2) second subparagraph: special measures are notified to the Commission and the other
    Member States. -/
def NationalMeasure.mustNotify (m : NationalMeasure) : Bool := m.serviceOrUseOnly && m.ground.isSome

/-- Art. 5(2) counterexample: a site-specific ground does not justify a ban on making compliant
    equipment available on the market. -/
theorem site_ground_no_market_ban :
    ({ ground := some .siteProblem } : NationalMeasure).precluded = true ∧
      ({ ground := some .siteProblem, serviceOrUseOnly := true } : NationalMeasure).precluded =
        false := by decide

/-- Art. 5(3): non-compliant equipment may be displayed at trade fairs with a visible sign. -/
def displayAllowed (complies visibleSign : Bool) : Bool := complies || visibleSign

/-- Art. 5(3) second sentence: demonstration of non-compliant equipment also requires adequate
    measures to avoid disturbances. -/
def demonstrationAllowed (complies visibleSign adequateMeasures : Bool) : Bool :=
  complies || (visibleSign && adequateMeasures)

/-- Art. 5(3): demonstration is more demanding than display. -/
theorem demonstration_implies_display (c v a : Bool) (h : demonstrationAllowed c v a = true) :
    displayAllowed c v = true := by
  cases c <;> cases v <;> cases a <;> simp_all [demonstrationAllowed, displayAllowed]

/-! ## Economic operators (Arts. 7 to 12) -/

/-- Art. 11: an importer or distributor that places apparatus on the market under its own name or
    trade mark, or modifies it so that compliance may be affected, is a manufacturer (the same
    rule as Art. 10 of Directive 2014/35/EU). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Arts. 7(3), 8(2)(a), 9(7), Annex III Part A point 9: the documents kept for the authorities. -/
inductive Document where
  /-- Art. 7(2), Annex II point 3. -/
  | technicalDocumentation
  /-- Art. 15, Annex IV. -/
  | declarationOfConformity
  /-- Annex III Part A point 6: the EU-type examination certificate, its annexes and additions. -/
  | typeCertificate
  deriving DecidableEq, Repr

/-- Art. 7(3) and Annex III Part A point 9 (manufacturer; the certificate only under Module B),
    Art. 8(2)(a) (authorised representative), Art. 9(7) (importer: a copy of the declaration; it
    only ensures that the technical documentation can be made available). Distributors keep
    neither. -/
def keeps (r : Role) (moduleB : Bool) : List Document :=
  match r with
  | .manufacturer =>
    [.technicalDocumentation, .declarationOfConformity] ++
      (if moduleB then [.typeCertificate] else [])
  | .authorisedRepresentative => [.declarationOfConformity, .technicalDocumentation]
  | .importer => [.declarationOfConformity]
  | _ => []

/-- Arts. 7(3), 8(2)(a), 9(7), Annex III Part A point 9: `r` must hold `doc` on `today`; the
    10-year period is that of `LowVoltage.retentionEnd`. -/
def mustKeep (r : Role) (moduleB : Bool) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps r moduleB) && decide (today ≤ LowVoltage.retentionEnd placed)

/-- Art. 9(7): an importer keeps a copy of the declaration but not the technical documentation. -/
theorem importer_keeps (b : Bool) :
    Document.declarationOfConformity ∈ keeps .importer b ∧
      Document.technicalDocumentation ∉ keeps .importer b := by
  cases b <;> decide

/-- Art. 12 second paragraph: end of the period to identify a supplier or customer (10 years). -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 8(1), (2): a mandate is valid if written, covers at least the tasks of Art. 8(2)(a) to
    (c) and contains neither Art. 7(1) nor drawing up the technical documentation. Arts. 7 and 8
    correspond paragraph by paragraph to Arts. 6 and 7 of Directive 2014/35/EU, so the task list
    of `LowVoltage.ManufacturerTask` is reused. -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 9(2): the importer may place the apparatus on the market (the checks of Art. 9(2) are
    those of `LowVoltage.ImporterChecks`). -/
def importerMayPlace (c : LowVoltage.ImporterChecks) : Bool := c.mayPlace

/-- Art. 10(2): the distributor may make the apparatus available (the checks of Art. 10(2) are
    those of `LowVoltage.DistributorChecks`, the instructions including the Art. 18
    information). -/
def distributorMayMakeAvailable (c : LowVoltage.DistributorChecks) : Bool := c.mayMakeAvailable

/-- Arts. 7(8), 9(6), 10(4): actions after placing or making available when the operator has
    reason to believe the apparatus does not conform. -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsAfter r presentsRisk

/-- Arts. 9(2), 10(2) second subparagraphs: actions before placing or making available. -/
def actionsBefore (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsBefore r presentsRisk

/-! ## Conformity assessment (Art. 14, Annexes II and III) -/

/-- Annex I point 1: the aspects of the essential requirements for apparatus. -/
def apparatusAspects : List Requirement := [.emission, .immunity]

/-- Art. 14: the procedure chosen by the manufacturer. -/
structure Assessment where
  /-- Art. 14(b), Annex III Part A point 2: aspects submitted to EU-type examination (Module B). -/
  typeExamined : List Requirement := []
  /-- Art. 14(a), Annex II: aspects covered by internal production control (Module A). -/
  internal : List Requirement := [.emission, .immunity]
  /-- Art. 14(b), Annex III Part B: Module C follows Module B. -/
  conformityToType : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14: every aspect is covered by Module A or Module B, and Module B is followed by
    Module C. -/
def Assessment.valid (a : Assessment) : Bool :=
  apparatusAspects.all (fun r => r ∈ a.internal || r ∈ a.typeExamined) &&
    (a.typeExamined.isEmpty || a.conformityToType)

/-- Art. 14(b), Annex III: a notified body is involved only if Module B is used. -/
def Assessment.needsNotifiedBody (a : Assessment) : Bool := !a.typeExamined.isEmpty

/-- Art. 14(a): Module A alone is valid and needs no notified body (non-vacuity witness). -/
theorem moduleA_alone : ({} : Assessment).valid = true ∧
    ({} : Assessment).needsNotifiedBody = false := by decide

/-- Art. 14(b): Module B without Module C is not a procedure of the Directive. -/
theorem moduleB_needs_C :
    ({ typeExamined := [.emission, .immunity], internal := [] } : Assessment).valid = false ∧
      ({ typeExamined := [.emission, .immunity], internal := [], conformityToType := true } :
        Assessment).valid = true := by decide

/-- Art. 14 second paragraph: Module B restricted to immunity is valid if Module A covers
    emission, not otherwise. -/
theorem restricted_moduleB :
    ({ typeExamined := [.immunity], internal := [.emission], conformityToType := true } :
        Assessment).valid = true ∧
      ({ typeExamined := [.immunity], internal := [], conformityToType := true } :
        Assessment).valid = false := by decide

/-- Annex II point 2: the electromagnetic compatibility assessment. -/
structure EmcAssessment where
  /-- On the basis of the relevant phenomena. -/
  relevantPhenomena : Bool := true
  /-- Taking into account all normal intended operating conditions. -/
  allOperatingConditions : Bool := true
  /-- Configurations identified by the manufacturer as representative of the intended use. -/
  representative : List Nat := [1]
  /-- Configurations assessed. -/
  assessed : List Nat := [1]
  deriving DecidableEq, Repr

/-- Annex II point 2: the assessment is adequate; every representative configuration assessed. -/
def EmcAssessment.ok (e : EmcAssessment) : Bool :=
  e.relevantPhenomena && e.allOperatingConditions && e.representative.all (· ∈ e.assessed)

/-- Annex II points 2 to 5, Art. 7(2) second subparagraph: under Module A, the manufacturer may
    draw up the declaration and affix the CE marking once the assessment is adequate, the
    technical documentation (Annex II point 3, same content as `LowVoltage.TechnicalDocumentation`)
    complete, manufacturing controlled and compliance demonstrated. -/
def moduleAMayDeclare (e : EmcAssessment) (t : LowVoltage.TechnicalDocumentation)
    (manufacturingControlled compliant : Bool) : Bool :=
  e.ok && LowVoltage.mayDeclareAndMark t manufacturingControlled compliant

/-- Annex II point 2 counterexample: leaving out a representative configuration prevents the
    declaration. -/
theorem missing_configuration :
    moduleAMayDeclare { representative := [1, 2], assessed := [1] } {} true true = false := by
  decide

/-- Annex III Part A point 3: the application for EU-type examination. -/
structure TypeApplication where
  /-- Point 3, first subparagraph: lodged with a single notified body; point 3(b): written
      declaration that it has not been lodged with another. -/
  singleBodyDeclaration : Bool := true
  /-- Point 3, second subparagraph: the aspects for which examination is requested. -/
  aspects : List Requirement := [.emission, .immunity]
  /-- Point 3(a): name and address of the manufacturer (and representative). -/
  names : Bool := true
  /-- Point 3(c): the technical documentation. -/
  documentation : LowVoltage.TechnicalDocumentation := {}
  deriving DecidableEq, Repr

/-- Annex III Part A point 3: the application is complete. -/
def TypeApplication.complete (a : TypeApplication) : Bool :=
  a.singleBodyDeclaration && !a.aspects.isEmpty && a.names && a.documentation.complete

/-- Annex III Part A point 6: the outcome of the examination. -/
inductive TypeOutcome where
  /-- Point 6 first subparagraph: certificate issued. -/
  | certificate
  /-- Point 6 third subparagraph: refusal with detailed reasons. -/
  | refusalWithReasons
  deriving DecidableEq, Repr

/-- Annex III Part A points 4 and 6, Art. 32(3): a certificate only if the application is
    complete and the type meets the requirements for the aspects examined. -/
def examine (a : TypeApplication) (typeMeets : Bool) : TypeOutcome :=
  if a.complete && typeMeets then .certificate else .refusalWithReasons

/-- Annex III Part A point 7 second subparagraph: a modification of the approved type requires
    additional approval if it may affect conformity or the conditions of validity. -/
def additionalApprovalNeeded (affectsConformity affectsValidity : Bool) : Bool :=
  affectsConformity || affectsValidity

/-- Annex III Part A point 8: the notified body keeps the certificate file until the expiry of
    the certificate's validity (`expiry`), whereas the manufacturer keeps it 10 years after
    placing on the market (point 9). -/
def notifiedBodyKeeps (expiry today : Date) : Bool := decide (today ≤ expiry)

/-- Annex IV point 7, Art. 15(2): the declaration names the notified body where one intervened;
    the rest is checked by `LowVoltage.Declaration.wellFormed` (Annex IV points 1 to 6, the same
    model). -/
def declarationOk (d : LowVoltage.Declaration) (acts required : List String) (a : Assessment)
    (notifiedBodyNamed : Bool) : Bool :=
  d.wellFormed acts required && (!a.needsNotifiedBody || notifiedBodyNamed)

/-- Arts. 16 and 17: the CE marking is correctly affixed (Art. 17(1) and (2) have the wording of
    Art. 17 of Directive 2014/35/EU, modelled by `LowVoltage.ceMarkingOk`). -/
def ceMarkingOk (c : LowVoltage.CEFacts) : Bool := LowVoltage.ceMarkingOk c

/-! ## Information on use (Art. 18) -/

/-- Art. 18: the information accompanying apparatus. -/
structure UseInformation where
  /-- Art. 18(1): specific precautions for assembly, installation, maintenance or use. -/
  precautions : Bool := true
  /-- Art. 18(2): compliance with Annex I point 1 is ensured in residential areas. -/
  residentialCompliant : Bool := true
  /-- Art. 18(2): a clear indication of the restriction of use. -/
  restrictionIndicated : Bool := false
  /-- Art. 18(3): information for use in accordance with the intended purpose, in the
      instructions. -/
  instructions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 18(1) to (3): the information is sufficient. -/
def UseInformation.ok (u : UseInformation) : Bool :=
  u.precautions && u.instructions && (u.residentialCompliant || u.restrictionIndicated)

/-- Art. 18(2): industrial (class A type) apparatus not compliant in residential areas needs the
    restriction indicated. -/
theorem residential_restriction :
    ({ residentialCompliant := false } : UseInformation).ok = false ∧
      ({ residentialCompliant := false, restrictionIndicated := true } : UseInformation).ok =
        true := by decide

/-! ## Fixed installations (Art. 19) -/

/-- Art. 19(1) second subparagraph: apparatus intended for incorporation into a particular fixed
    installation and otherwise not made available on the market. -/
def dedicated (forParticularInstallation otherwiseMadeAvailable : Bool) : Bool :=
  forParticularInstallation && !otherwiseMadeAvailable

/-- Art. 19(1): whether article `n` is compulsory for an apparatus; for dedicated apparatus,
    Arts. 6 to 12 and 14 to 18 are not. -/
def compulsory (isDedicated : Bool) (n : Nat) : Bool :=
  !(isDedicated && ((6 ≤ n && n ≤ 12) || (14 ≤ n && n ≤ 18)))

/-- Art. 19(1): the CE marking (Art. 17) and conformity assessment (Art. 14) are not compulsory
    for dedicated apparatus, but Art. 13 and Art. 19 itself still apply. -/
theorem dedicated_no_ce :
    compulsory true 17 = false ∧ compulsory true 14 = false ∧ compulsory true 13 = true ∧
      compulsory true 19 = true ∧ compulsory false 17 = true := by decide

/-- Art. 19(1) third subparagraph: the documentation accompanying dedicated apparatus. -/
structure DedicatedDocs where
  /-- Identifies the fixed installation. -/
  identifiesInstallation : Bool := true
  /-- Its electromagnetic compatibility characteristics. -/
  emcCharacteristics : Bool := true
  /-- The precautions for incorporation. -/
  precautions : Bool := true
  /-- The information of Art. 7(5) and (6) (identification, manufacturer's contact). -/
  manufacturerInformation : Bool := true
  /-- The information of Art. 9(3) (importer's contact, true when there is no importer). -/
  importerInformation : Bool := true
  deriving DecidableEq, Repr

/-- Art. 19(1) third subparagraph: the documentation is complete. -/
def DedicatedDocs.ok (d : DedicatedDocs) : Bool :=
  d.identifiesInstallation && d.emcCharacteristics && d.precautions &&
    d.manufacturerInformation && d.importerInformation

/-- Art. 19(1) fourth subparagraph: the documentation of good engineering practices must be held
    on `today`, for as long as the fixed installation is in operation. -/
def practiceDocsHeld (startOperation : Date) (endOperation : Option Date) (today : Date) : Bool :=
  decide (startOperation ≤ today) &&
    match endOperation with
    | none => true
    | some e => decide (today ≤ e)

/-- Art. 19(1) fourth subparagraph against Art. 7(3): a fixed installation running for fifteen
    years still needs its documentation, whereas the 10-year retention for apparatus placed on
    the same day has ended. -/
theorem fixed_installation_outlasts_apparatus :
    practiceDocsHeld ⟨2016, 5, 2⟩ none ⟨2031, 6, 1⟩ = true ∧
      mustKeep .manufacturer false .declarationOfConformity ⟨2016, 5, 2⟩ ⟨2031, 6, 1⟩ = false := by
  decide

/-- Art. 19(2): the response of the competent authorities. -/
inductive InstallationResponse where
  /-- No indication of non-compliance. -/
  | none
  /-- Art. 19(2) first subparagraph: may request evidence and, when appropriate, evaluate. -/
  | mayRequestEvidence
  /-- Art. 19(2) second subparagraph: shall impose appropriate measures. -/
  | imposeMeasures
  deriving DecidableEq, Repr

/-- Art. 19(2): complaints about disturbances are an indication of non-compliance. -/
def installationResponse (indications complaints established : Bool) : InstallationResponse :=
  if established then .imposeMeasures
  else if indications || complaints then .mayRequestEvidence
  else .none

/-- Art. 19(2): measures are imposed only once non-compliance is established. -/
theorem measures_need_establishment (i c e : Bool)
    (h : installationResponse i c e = .imposeMeasures) : e = true := by
  cases e <;> cases i <;> cases c <;> simp_all [installationResponse]

/-! ## Notified bodies (Arts. 24 to 32, in part) -/

/-- Art. 24(2) to (11): the requirements for a conformity assessment body (Boolean inputs). -/
structure Body where
  /-- Art. 24(2): established under national law of a Member State, with legal personality. -/
  establishedWithPersonality : Bool := true
  /-- Art. 24(3), (4): third party, independent, not designer, manufacturer or the like. -/
  independent : Bool := true
  /-- Art. 24(5) to (7): integrity, technical competence, personnel and means. -/
  competent : Bool := true
  /-- Art. 24(8) first subparagraph: impartiality guaranteed. -/
  impartial : Bool := true
  /-- Art. 24(8) second subparagraph: remuneration not depending on number or results of
      assessments. -/
  remunerationIndependent : Bool := true
  /-- Art. 24(9): liability insurance. -/
  insured : Bool := true
  /-- Art. 24(9): liability assumed by the State, or the Member State directly responsible. -/
  stateLiability : Bool := false
  /-- Art. 24(10): professional secrecy. -/
  secrecy : Bool := true
  /-- Art. 24(11): participation in standardisation and the coordination group. -/
  participates : Bool := true
  deriving DecidableEq, Repr

/-- Art. 24(1): the body meets paragraphs 2 to 11; Art. 28(1): only such a body may be
    notified. -/
def Body.meetsArt24 (b : Body) : Bool :=
  b.establishedWithPersonality && b.independent && b.competent && b.impartial &&
    b.remunerationIndependent && (b.insured || b.stateLiability) && b.secrecy && b.participates

/-- Art. 24(9): insurance is not needed where the State assumes liability. -/
theorem state_liability_suffices :
    ({ insured := false, stateLiability := true } : Body).meetsArt24 = true ∧
      ({ insured := false } : Body).meetsArt24 = false := by decide

/-- Art. 25: conformity with published harmonised standards gives a presumption, but only in so
    far as they cover the Art. 24 requirements. -/
def presumedArt24 (conformsHarmonised coverAllRequirements : Bool) : Bool :=
  conformsHarmonised && coverAllRequirements

/-- Art. 26(1), (3): subcontracting or recourse to a subsidiary is lawful if the client agrees,
    the subcontractor meets Art. 24 and the notifying authority is informed. -/
def subcontractingLawful (clientAgrees subcontractorMeets24 authorityInformed : Bool) : Bool :=
  clientAgrees && subcontractorMeets24 && authorityInformed

/-- Art. 28(5): two weeks with an accreditation certificate, two months without. -/
def objectionPeriod (accredited : Bool) : Period := if accredited then .weeks 2 else .months 2

/-- Art. 28(5): end (day number) of the objection period, counted under Regulation 1182/71. -/
def objectionEnd (hol : List Date) (notified : Date) (accredited : Bool) : Nat :=
  periodEnd hol notified (objectionPeriod accredited)

/-- Art. 28(5): the body may perform the activities of a notified body on `today`. -/
def mayActAsNotifiedBody (hol : List Date) (notified today : Date) (accredited objection : Bool) :
    Bool :=
  !objection && decide (objectionEnd hol notified accredited < today.toDays)

/-- Art. 28(5): once the body may act, it may act later too. -/
theorem mayAct_mono (hol : List Date) (n : Date) {t u : Date} (h : t ≤ u) (acc obj : Bool)
    (ht : mayActAsNotifiedBody hol n t acc obj = true) :
    mayActAsNotifiedBody hol n u acc obj = true := by
  have h' : t.toDays ≤ u.toDays := h
  simp only [mayActAsNotifiedBody, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  exact ⟨ht.1, by omega⟩

/-- Art. 28(5): an objection bars the body whatever the date. -/
theorem objection_bars (hol : List Date) (n t : Date) (acc : Bool) :
    mayActAsNotifiedBody hol n t acc true = false := rfl

/-- Art. 32(3) to (5): decisions of the notified body on certificates. -/
inductive CertificateDecision where
  /-- Art. 32(3): no certificate; the manufacturer must take corrective measures. -/
  | refuse
  /-- The certificate is issued or maintained. -/
  | keep
  /-- Art. 32(4), (5): restrict, suspend or withdraw. -/
  | restrictSuspendOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 32(3) to (5): before issue, a certificate only if the requirements are met; after issue,
    non-compliance leads to restriction, suspension or withdrawal unless effective corrective
    measures are taken. -/
def certificateDecision (issued complies correctedEffectively : Bool) : CertificateDecision :=
  if !issued then (if complies then .keep else .refuse)
  else if complies || correctedEffectively then .keep
  else .restrictSuspendOrWithdraw

/-- Art. 32(3): a body never issues a certificate to a non-compliant manufacturer. -/
theorem no_certificate_if_noncompliant (c : Bool) :
    certificateDecision false false c = .refuse := rfl

/-! ## Safeguard procedure (Arts. 38 to 40) -/

/-- Art. 38(1), (2), (4): the steps of the market surveillance authorities. The Directive has no
    procedure for compliant apparatus presenting a risk (unlike Art. 21 of Directive 2014/35/EU),
    so that branch of `LowVoltage.nationalSteps` is switched off. -/
def nationalSteps (e : LowVoltage.Evaluation) : List LowVoltage.Step :=
  LowVoltage.nationalSteps { e with compliantButRisk := false }

/-- Art. 38: no step for compliant apparatus presenting a risk exists in this Directive. -/
theorem no_compliant_risk_step (e : LowVoltage.Evaluation) :
    LowVoltage.Step.requireRiskMeasures ∉ nationalSteps e := by
  obtain ⟨a, b, c, d, f⟩ := e
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

/-- Art. 38(1) third subparagraph: the relevant notified body is informed of a finding of
    non-compliance (only where one intervened, see Assumptions). -/
def informNotifiedBody (e : LowVoltage.Evaluation) (a : Assessment) : Bool :=
  e.sufficientReason && e.nonCompliant && a.needsNotifiedBody

/-- Art. 38(7): the provisional measure is deemed justified once three months have run from
    receipt of the information without objection (the period of `LowVoltage.deemedJustified`). -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 39(1): the Union safeguard procedure starts on objections or where the Commission
    considers the national measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 39(2), (3): the outcome; Art. 38(5)(b) knows only shortcomings in harmonised standards
    (Art. 13), which trigger the procedure of Art. 11 of Regulation 1025/2012. -/
def art39Outcome (justified harmonisedShortcoming : Bool) : LowVoltage.Outcome :=
  LowVoltage.art20Outcome justified
    (if harmonisedShortcoming then .standardShortcoming .harmonised else .failsObjectives)

/-- Art. 39(2): an unjustified measure is withdrawn, whatever the cause. -/
theorem unjustified_withdrawn (s : Bool) : art39Outcome false s = .measureWithdrawn := by
  cases s <;> rfl

/-- Art. 39(3): a justified measure due to a harmonised standard leads to withdrawal and the
    formal objection. -/
theorem harmonised_objection :
    art39Outcome true true = .allWithdrawAndStandardObjection ∧
      art39Outcome true false = .allWithdraw := by decide

/-- Art. 40(1), (2): the response to formal non-compliance; points (a) to (g) have the wording
    of Art. 22 of Directive 2014/35/EU with Arts. 7(6) and 9(3) of this Directive. -/
def formalResponse (f : LowVoltage.FormalFacts) (persists : Bool) : LowVoltage.Art22Response :=
  LowVoltage.art22Response f persists

/-! ## Emergency procedures (Arts. 40a to 40c) and committee (Art. 41) -/

/-- Art. 40a(1) to (3): Arts. 40b and 40c apply only with an Art. 28 implementing act, to
    crisis-relevant goods, during the internal market emergency mode. -/
def emergencyApplies (c : LowVoltage.EmergencyConditions) : Bool := LowVoltage.emergencyApplies c

/-- Art. 40b(5): presumption from the listed standards or common specifications until the last
    day of the emergency mode (`modeEnd`). -/
def emergencyPresumption (conforms : Bool) (modeEnd today : Date) : Bool :=
  LowVoltage.emergencyPresumption conforms modeEnd today

/-- Art. 40b(6): apparatus placed on the market in conformity with them remains deemed to
    conform after the mode ends, unless there is sufficient reason to believe it presents a risk
    to health or safety. -/
def deemedConformingAfter (conforms : Bool) (placed modeEnd : Date) (riskSuspected : Bool) :
    Bool :=
  LowVoltage.deemedConformingAfter conforms placed modeEnd riskSuspected

/-- Art. 40c(1): market surveillance is prioritised for apparatus listed in the Art. 40a(1) act,
    under the conditions of Art. 40a. -/
def prioritised (c : LowVoltage.EmergencyConditions) : Bool := emergencyApplies c

/-- Art. 41: the committee procedures. -/
inductive CommitteeProcedure where
  /-- Art. 41(2): Art. 4 of Regulation 182/2011 (advisory procedure). -/
  | advisory
  /-- Art. 41(2a): Art. 5 of Regulation 182/2011 (examination procedure). -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 31(4), 39(1), 40a(4) and 40b(1): the implementing acts of the Directive. -/
inductive ImplementingAct where
  /-- Art. 31(4): request for corrective measures concerning a notified body. -/
  | art31
  /-- Art. 39(1): decision on a national measure. -/
  | art39
  /-- Art. 40a(4): emergency corrective actions, procedures, labelling and traceability. -/
  | art40a
  /-- Art. 40b(1), (3): standards or common specifications for crisis-relevant apparatus. -/
  | art40b
  deriving DecidableEq, Repr

/-- Arts. 31(4), 39(1), 40a(4), 40b(3): the committee procedure referred to, if any. Art. 39(1)
    refers to none. -/
def committeeProcedure : ImplementingAct → Option CommitteeProcedure
  | .art31 => some .advisory
  | .art39 => none
  | .art40a | .art40b => some .examination

/-- Art. 41(2a): both emergency acts use the examination procedure. -/
theorem emergency_examination :
    committeeProcedure .art40a = some .examination ∧
      committeeProcedure .art40b = some .examination := by decide

end EuLaw.InternalMarket.EMC
