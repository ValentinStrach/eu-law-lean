import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.PPERegulation

/-!
# Regulation (EU) 2016/426: appliances burning gaseous fuels

Regulation (EU) 2016/426 of the European Parliament and of the Council of 9 March 2016 on
appliances burning gaseous fuels and repealing Directive 2009/142/EC, OJ L 81, 31.3.2016,
pp. 99 to 147, ELI <http://data.europa.eu/eli/reg/2016/426/oj>, CELEX 32016R0426 (the Gas
Appliances Regulation, GAR).

## Version used

The consolidated text 02016R0426-20260529 (001.001), read on EUR-Lex on 24 December 2026. The
page header reads "In force: This act has been changed". The only amending act is Regulation
(EU) 2024/2748 of 9 October 2024 (M1, OJ L, 2024/2748, 8.11.2024), which added the definitions
of Art. 2(32) and (33) and the emergency procedures of Chapter Va (Arts. 40a to 40e) linked to
the Internal Market Emergency and Resilience Act, Regulation (EU) 2024/2747. The application
date of the amendments made by Regulation 2024/2748 was not read in this run and is not
modelled. Pending proposals were not checked; none is modelled.

The Regulation was adopted on the same day as the PPE Regulation (EU) 2016/425 and follows the
New Legislative Framework. The shared parts are reused: economic operator roles and Art. 30 of
Regulation (EC) No 765/2008 from `EuLaw.InternalMarket.Accreditation`, the operator rules,
the three-month deemed-justified rule and the emergency conditions of the Low Voltage Directive
from `EuLaw.InternalMarket.LowVoltage`, and, from `EuLaw.InternalMarket.PPERegulation` (same
wording, same dates), the objection periods for notified bodies, the emergency authorisation,
the delegation report and the objection period for delegated acts.

## Modelled

* Scope (Art. 1) and the definitions of appliances, fittings, burning and gaseous fuel
  (Art. 2(1) to (3), (6)); the three exclusions of Art. 1(3) for appliances specifically
  designed, the more specific Union act of Art. 1(4), and the meaning of "normally used"
  (Art. 1(2)); the ecodesign carve-out of point 3.5 of Annex I (Art. 1(5)).
* Gas supply conditions (Art. 4(1), Annex II): the first communication by 21 October 2017,
  changes within six months, the content and reference conditions of the communication.
* Making available, putting into service, national installation rules (Art. 3), free movement
  and trade fairs (Art. 6).
* Economic operators (Arts. 7 to 12), reusing `LowVoltage`: 10-year retention, mandate,
  importer and distributor checks, requalification and identification; the documents that go
  with an appliance (instructions) or a fitting (a copy of the EU declaration of conformity,
  one copy for a batch delivered to a single user, Art. 7(7)).
* Presumption of conformity (Art. 13), the conformity assessment procedures (Art. 14, Module B
  with C2, D, E or F, and Module G for single units or small quantities), the declaration of
  conformity (Art. 15), the CE marking with the notified body number and the last two digits of
  the year (Arts. 16, 17), the inscriptions of Annex IV (Art. 18), the warning notices of point
  1.6.3 and the order of the safety principles of point 1.3 of Annex I.
* The EU type-examination certificate (Annex III point 1): validity of at most ten years,
  additions for modifications, retention; Module C2 product checks at intervals of one year or
  less; Module D and E audits at least once every two years; Module F verification options.
* Notified bodies: liability insurance (Art. 23(9)), subcontracting (Art. 25(3)), objection
  periods of two weeks or two months (Art. 27(5)), the reaction to non-compliance (Art. 31(3)
  to (5)), the appeal procedure (Art. 32).
* Market surveillance: the evaluation trigger and the deemed justification after three months
  (Art. 37(1), (5), (7)), the Union safeguard procedure (Art. 38), compliant appliances
  presenting a risk (Art. 39), formal non-compliance (Art. 40).
* Emergency procedures (Arts. 40a to 40d): conditions, priority for notified bodies, national
  authorisations and their validity, no CE marking, the end of the emergency presumption.
* Delegated acts (Art. 41), penalties (Art. 43(1)), transitional provisions (Art. 44), repeal
  (Art. 45), entry into force and application (Art. 46).

Not modelled: the definitions of Art. 2(4), (5), (7) to (31) beyond their use here (Wobbe
index, gas family, appliance category are names only), the essential requirements of Annex I
other than points 1.3, 1.5, 1.6.3 and 1.7 (materials, design, combustion, temperatures are
Boolean inputs), the technical documentation and Annex V model beyond Boolean inputs, the
requirements on notifying authorities and notified bodies (Arts. 19 to 22, 23(1) to (8), (10),
(11), 24, 26, 28 to 30, 33 to 35), Union market surveillance under Regulation 765/2008
(Art. 36), Art. 40e and the implementing powers of Art. 40a(4), the committee (Art. 42) and the
correlation table (Annex VI).

## Checked figures and rules

* Art. 1(3): not covered are appliances specifically designed (a) for use in industrial
  processes carried out on industrial premises, (b) for use on aircrafts and railways, (c) for
  research purposes for temporary use in laboratories; "specifically designed" means the design
  only addresses a specific need for a specific process or use.
* Art. 2(1): cooking, refrigeration, air-conditioning, space heating, hot water production,
  lighting or washing, and forced draught burners and heating bodies to be equipped with them.
* Art. 2(6): gaseous at 15 °C under an absolute pressure of 1 bar.
* Art. 4(1): first communication by 21 October 2017; changes within six months after the
  announcement of the envisaged changes.
* Annex II point 2: reference temperatures 15 °C (combustion and volume) and reference
  pressure 1 013,25 mbar.
* Arts. 7(3), 8(2)(a), 9(8), Annex III points 1.9, 2.4.2, 5.4.2, 6.2.2: 10 years after the
  appliance or fitting is placed on the market; Art. 12: 10 years after being supplied and after
  supplying.
* Art. 14(2), (3): Module B combined, at the choice of the manufacturer, with C2, D, E or F;
  single units or small quantities may also use Module G.
* Art. 17(3): CE marking followed by the number of the notified body involved in the production
  control phase and by the last two digits of the year in which the marking was affixed.
* Annex IV point 1: (a) manufacturer's name or mark, (b) type, batch or serial number,
  (c) type of electrical supply where applicable, (d) appliance category marking, (e) nominal
  supply pressure, (f) installation information.
* Annex III point 1.6: maximum validity of the certificate ten years from issue; point 2.3:
  product checks at intervals of one year or less; points 3.4.3 and 4.4.3: audits at least once
  every two years.
* Art. 27(5): no objection within two weeks (accreditation certificate) or two months (no
  accreditation).
* Art. 37(7): no objection within three months of receipt: the measure is deemed justified.
* Art. 40(1)(a) to (i), (2): formal non-compliance findings.
* Arts. 40a(1) to (3), 40c(4), (6)(c), (7), 40d(5), (6): emergency rules.
* Art. 41(2), (5): five years from 21 April 2018, report nine months before the end, tacit
  extension; objection within two months, extended by two months.
* Art. 43(1): notification of penalties by 21 March 2018.
* Art. 44: appliances and fittings conforming to Directive 2009/142/EC placed on the market
  before 21 April 2018; no end date for their making available.
* Art. 45: Directive 2009/142/EC repealed from 21 April 2018.
* Art. 46: entry into force on the twentieth day following publication (31 March 2016, so
  20 April 2016); application from 21 April 2018; Arts. 4, 19 to 35, 42 and Annex II from
  21 October 2016; Art. 43(1) from 21 March 2018.

## Assumptions

* Art. 2(6): a fuel is entered by its boiling point at 1 bar absolute, in tenths of a degree
  Celsius; it is gaseous at 15 °C under 1 bar if and only if that boiling point is below 15 °C.
  A fuel boiling at exactly 15 °C is treated as not gaseous. Mixtures are entered by the
  boiling point of the mixture as a whole (for LPG mixtures the highest-boiling component is
  butane, which boils below 0 °C).
* Art. 1(3): the exclusions are read as applying to appliances only, as the text says; fittings
  remain in scope whatever appliance they are meant for. Art. 1(4) is entered as a single
  Boolean: all the aspects of the product are covered more specifically by another act.
* Art. 1(3)(a): both conditions are needed: an industrial process and industrial premises.
* Art. 14: the procedures listed are the only ones; every module of Annex III involves a
  notified body, so a notified body number always follows the CE marking (Art. 17(3)), the
  body of Module G counting as the body involved in the production control phase.
* Annex III point 1.6: an appliance or fitting is placed on the market under Modules C2 to F
  only while the EU type-examination certificate is valid (issue date to expiry date, both
  included).
* Annex III point 2.3, points 3.4.3 and 4.4.3: "at intervals of one year or less" and "at least
  once every two years" are read as the next check or audit falling no later than 12 or 24
  calendar months after the previous one (end-of-month clamping of `Date.addMonths`).
* Art. 4(1): "within six months after the announcement" is read as on or before the date six
  calendar months after the announcement.
* Arts. 27(5) and 37(7): the periods are computed under Regulation (EEC, Euratom) No 1182/71.
* Art. 44: the transitional rule covers making available (and putting into service, for
  appliances) without any end date, as the text sets none.
-/

namespace EuLaw.InternalMarket.GasAppliances

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 4, 41, 43 to 46) -/

/-- Art. 46(1): publication in OJ L 81 of 31 March 2016. -/
def published : Date := ⟨2016, 3, 31⟩

/-- Art. 46(1): entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 46(1): the Regulation entered into force on 20 April 2016. -/
theorem inForce_eq : inForce = ⟨2016, 4, 20⟩ := by decide

/-- Art. 46(2)(a): Arts. 4, 19 to 35, 42 and Annex II apply from 21 October 2016. -/
def earlyApplication : Date := ⟨2016, 10, 21⟩

/-- Art. 4(1): the Member States communicate their gas supply conditions by 21 October 2017. -/
def gasCommunicationDeadline : Date := ⟨2017, 10, 21⟩

/-- Art. 43(1) and Art. 46(2)(b): penalties notified by, and Art. 43(1) applicable from,
    21 March 2018. -/
def penaltiesDate : Date := ⟨2018, 3, 21⟩

/-- Art. 46(2): general application from 21 April 2018. -/
def application : Date := ⟨2018, 4, 21⟩

/-- Art. 45: Directive 2009/142/EC is repealed with effect from 21 April 2018. -/
def repealOf2009_142 : Date := ⟨2018, 4, 21⟩

/-- Art. 46(2): the date from which an article applies. Article 43 stands for Art. 43(1);
    Arts. 40a to 40e, inserted by Regulation 2024/2748, are outside this function. -/
def appliesFrom (art : Nat) : Date :=
  if art = 4 ∨ (19 ≤ art ∧ art ≤ 35) ∨ art = 42 then earlyApplication
  else if art = 43 then penaltiesDate
  else application

/-- Arts. 4, 43 to 46: the dates are in chronological order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < earlyApplication ∧
      earlyApplication < gasCommunicationDeadline ∧ gasCommunicationDeadline < penaltiesDate ∧
      penaltiesDate < application ∧ application = repealOf2009_142 := by decide

/-- Art. 46(2): no article applies later than 21 April 2018. -/
theorem appliesFrom_le (art : Nat) : appliesFrom art ≤ application := by
  unfold appliesFrom
  split
  · decide
  · split <;> decide

/-- Art. 46(2)(a): the rules on notified bodies and the gas communication applied before the
    obligations of economic operators. -/
theorem early_rules : appliesFrom 27 < appliesFrom 7 ∧ appliesFrom 4 < appliesFrom 7 := by
  decide

/-- Art. 4(1), Art. 46(2)(a): the deadline for the first communication falls one year after
    Art. 4 started to apply. -/
theorem communication_one_year : gasCommunicationDeadline = earlyApplication.addMonths 12 := by
  decide

/-- Art. 46 of this Regulation and Art. 48 of the PPE Regulation: both Regulations, adopted on
    the same day and published in the same OJ issue, share their dates. -/
theorem same_dates_as_ppe :
    inForce = PPERegulation.inForce ∧ application = PPERegulation.application ∧
      earlyApplication = PPERegulation.notifiedBodiesApplication ∧
      penaltiesDate = PPERegulation.penaltiesDate := by decide

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2(1): the purposes for which appliances burn gaseous fuels. -/
inductive Use where
  /-- Art. 2(1), (5): cooking (preparing or warming food with the use of heat). -/
  | cooking
  /-- Art. 2(1): refrigeration. -/
  | refrigeration
  /-- Art. 2(1): air-conditioning. -/
  | airConditioning
  /-- Art. 2(1): space heating. -/
  | spaceHeating
  /-- Art. 2(1): hot water production. -/
  | hotWater
  /-- Art. 2(1): lighting. -/
  | lighting
  /-- Art. 2(1), (4): washing, including drying and ironing. -/
  | washing
  /-- Any other purpose (for example electricity generation or metal cutting). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): whether the purpose is one listed. -/
def Use.listed : Use → Bool
  | .other => false
  | _ => true

/-- Art. 2(2): the kinds of fittings. -/
inductive FittingKind where
  /-- Art. 2(2): a safety device. -/
  | safetyDevice
  /-- Art. 2(2): a controlling device. -/
  | controllingDevice
  /-- Art. 2(2): a regulating device. -/
  | regulatingDevice
  /-- Art. 2(2): a sub-assembly of such devices. -/
  | subAssembly
  deriving DecidableEq, Repr

/-- Arts. 1(1) and 2(1), (2): appliances and fittings. -/
inductive Kind where
  /-- Art. 2(1): an appliance, with its purposes; `forcedDraughtBurner` for a forced draught
      burner, `heatingBody` for a heating body to be equipped with such a burner. -/
  | appliance (uses : List Use) (forcedDraughtBurner heatingBody : Bool)
  /-- Art. 2(2): a fitting; `forIncorporation` when designed to be incorporated into an
      appliance or assembled to constitute an appliance. -/
  | fitting (kind : FittingKind) (forIncorporation : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(3): the exclusions for appliances specifically designed. -/
inductive Exclusion where
  /-- Art. 1(3)(a): for use in industrial processes; `onIndustrialPremises` when carried out on
      industrial premises (Art. 2(7), (8)). -/
  | industrialProcess (onIndustrialPremises : Bool)
  /-- Art. 1(3)(b): for use on aircrafts and railways. -/
  | aircraftOrRailway
  /-- Art. 1(3)(c): for research purposes for temporary use in laboratories. -/
  | laboratoryResearch
  deriving DecidableEq, Repr

/-- Art. 1(3)(a): the industrial exclusion needs industrial premises. -/
def Exclusion.conditionsMet : Exclusion → Bool
  | .industrialProcess premises => premises
  | _ => true

/-- Arts. 1 and 2: the facts about a product. Temperatures in tenths of a degree Celsius. -/
structure Product where
  /-- Arts. 2(1), (2): appliance or fitting. -/
  kind : Kind := .appliance [.spaceHeating] false false
  /-- Art. 2(3): the gaseous fuel reacts with oxygen producing heat or light. -/
  burns : Bool := true
  /-- Art. 2(6) (see Assumptions): boiling point of the fuel at 1 bar absolute, in tenths of a
      degree Celsius; the default is methane (natural gas), -161.5 °C. -/
  fuelBoilingPointDeciC : Int := -1615
  /-- Art. 1(3): the exclusion invoked, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 1(3), last subparagraph: the design only addresses a specific need for a specific
      process or use. -/
  specificallyDesigned : Bool := false
  /-- Art. 1(4): the aspects covered by this Regulation are covered more specifically by other
      Union harmonisation legislation. -/
  moreSpecificUnionAct : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(6): a fuel is gaseous at 15 °C under 1 bar (boiling point below 150 tenths). -/
def gaseousFuel (boilingPointDeciC : Int) : Bool := decide (boilingPointDeciC < 150)

/-- Art. 2(1), (3), (6): the product is an appliance burning gaseous fuels. -/
def Product.isAppliance (p : Product) : Bool :=
  match p.kind with
  | .appliance uses burner body =>
    p.burns && gaseousFuel p.fuelBoilingPointDeciC && (uses.any Use.listed || burner || body)
  | .fitting _ _ => false

/-- Art. 2(2): the product is a fitting. -/
def Product.isFitting (p : Product) : Bool :=
  match p.kind with
  | .fitting _ forIncorporation => forIncorporation
  | .appliance _ _ _ => false

/-- Art. 1(3) (see Assumptions): an exclusion takes an appliance out of scope only if it was
    specifically designed and the conditions of the point are met; fittings are not
    excluded. -/
def Product.excluded (p : Product) : Bool :=
  p.isAppliance && p.specificallyDesigned &&
    match p.exclusion with
    | some e => e.conditionsMet
    | none => false

/-- Art. 1(1), (3), (4): the Regulation applies to the product. -/
def Product.inScope (p : Product) : Bool :=
  (p.isAppliance || p.isFitting) && !p.excluded && !p.moreSpecificUnionAct

/-- Non-vacuity witness for Arts. 1 and 2: a natural gas central heating boiler is in scope. -/
theorem boiler_in_scope : ({} : Product).inScope = true := by decide

/-- Art. 2(6) boundary: a fuel boiling at 14.9 °C is gaseous, one boiling at 15 °C is not. -/
theorem gaseous_boundary : gaseousFuel 149 = true ∧ gaseousFuel 150 = false := by decide

/-- Art. 1(3): an applicable exclusion takes the product out of scope. -/
theorem excluded_out (p : Product) (h : p.excluded = true) : p.inScope = false := by
  simp [Product.inScope, h]

/-- Art. 1(3), last subparagraph, counterexample: an ordinary cooker used in a laboratory is
    not excluded, since it was not specifically designed for that use. -/
theorem lab_cooker_in_scope :
    ({ kind := .appliance [.cooking] false false, exclusion := some .laboratoryResearch,
        specificallyDesigned := false } : Product).inScope = true := by decide

/-- Art. 1(3)(a) counterexample: an appliance designed for an industrial process but not for
    industrial premises is not excluded. -/
theorem industrial_needs_premises :
    ({ exclusion := some (.industrialProcess false), specificallyDesigned := true } :
        Product).inScope = true := by decide

/-- Art. 2(1): a gas engine generating electricity is not an appliance (no listed purpose). -/
theorem generator_not_appliance :
    ({ kind := .appliance [.other] false false } : Product).isAppliance = false := by decide

/-- Art. 1(3) (see Assumptions): a fitting stays in scope even if it is specifically designed
    for an excluded use. -/
theorem fitting_not_excluded (k : FittingKind) (e : Option Exclusion) (b : Int) :
    ({ kind := .fitting k true, exclusion := e, specificallyDesigned := true,
        fuelBoilingPointDeciC := b } : Product).inScope = true := by
  simp [Product.inScope, Product.isFitting, Product.excluded, Product.isAppliance]

/-- Art. 1(2): the conditions of normal use. -/
structure NormalUse where
  /-- Art. 1(2)(a): correctly installed and regularly serviced as the manufacturer instructs. -/
  installedAndServiced : Bool := true
  /-- Art. 1(2)(b): normal variation in gas quality and normal fluctuation in supply pressure,
      as communicated by the Member State under Art. 4(1). -/
  normalGasConditions : Bool := true
  /-- Art. 1(2)(c): used for its intended purpose or in a reasonably foreseeable way. -/
  intendedOrForeseeable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(2): the three conditions are cumulative. -/
def NormalUse.holds (u : NormalUse) : Bool :=
  u.installedAndServiced && u.normalGasConditions && u.intendedOrForeseeable

/-- Art. 1(5): the rational use of energy requirement (point 3.5 of Annex I) does not apply to
    appliances covered by an ecodesign measure under Art. 15 of Directive 2009/125/EC. -/
def point3_5Applies (ecodesignMeasure : Bool) : Bool := !ecodesignMeasure

/-! ## Gas supply conditions (Art. 4, Annex II) -/

/-- Art. 4(1): a change is communicated within six months after its announcement (see
    Assumptions). -/
def changeCommunicationTimely (announced communicated : Date) : Bool :=
  decide (communicated ≤ announced.addMonths 6)

/-- Annex II point 1, second subparagraph: the pressure information communicated. -/
inductive PressureInfo where
  /-- Point (a): supply pressure at the inlet of appliances (nominal, minimum, maximum). -/
  | atInlet
  /-- Point (b): supply pressure at the point of delivery; `withPressureLoss` when the
      admissible pressure loss in the end-user installation is also given. -/
  | atDelivery (withPressureLoss : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex II point 1: the content of a Member State's communication. -/
structure Communication where
  /-- Annex II point 1(a)(i): gross calorific value, minimum and maximum, in MJ/m3. -/
  grossCalorificValue : Bool := true
  /-- Annex II point 1(a)(ii): Wobbe index, minimum and maximum, in MJ/m3. -/
  wobbeIndex : Bool := true
  /-- Annex II point 1(b): gas composition by volume. -/
  composition : Bool := true
  /-- Annex II point 1(c): information on toxic components. -/
  toxicComponents : Bool := true
  /-- Annex II point 1, second subparagraph: the pressure information. -/
  pressure : Option PressureInfo := some .atInlet
  deriving DecidableEq, Repr

/-- Annex II point 1: the pressure information is complete. -/
def PressureInfo.complete : PressureInfo → Bool
  | .atInlet => true
  | .atDelivery loss => loss

/-- Art. 4(1), Annex II point 1: the communication is complete. -/
def Communication.complete (c : Communication) : Bool :=
  c.grossCalorificValue && c.wobbeIndex && c.composition && c.toxicComponents &&
    match c.pressure with
    | some p => p.complete
    | none => false

/-- Annex II point 1(b)(ii) counterexample: the delivery pressure without the admissible
    pressure loss is not enough. -/
theorem delivery_needs_loss :
    ({ pressure := some (.atDelivery false) } : Communication).complete = false := by decide

/-- Annex II point 2: the reference conditions for the Wobbe index and gross calorific value:
    combustion temperature and volume temperature in degrees Celsius, pressure in hundredths of
    a mbar (1 013,25 mbar). -/
def referenceConditions : Nat × Nat × Nat := (15, 15, 101325)

/-- Art. 2(6) and Annex II point 2: the temperature of the definition of gaseous fuel is the
    reference temperature of the communication. -/
theorem reference_temperature : referenceConditions.1 * 10 = 150 := rfl

/-! ## Making available and free movement (Arts. 3, 5 and 6) -/

/-- Art. 3(1): an appliance may be made available and put into service if, when normally used,
    it complies with the Regulation (essential requirements of Annex I under Art. 5). -/
def applianceMayBeMadeAvailable (compliesWhenNormallyUsed : Bool) : Bool :=
  compliesWhenNormallyUsed

/-- Art. 3(2): a fitting may be made available if it complies with the Regulation. -/
def fittingMayBeMadeAvailable (complies : Bool) : Bool := complies

/-- Art. 3(3): national requirements protecting persons, domestic animals and property during
    normal use are allowed provided they do not mean modifications to the appliances. -/
def nationalRequirementAllowed (requiresModification : Bool) : Bool := !requiresModification

/-- Art. 6(1), (2): a Member State may not restrict a complying product on grounds covered by
    the Regulation. -/
def restrictionPrecluded (complies groundsCovered : Bool) : Bool := complies && groundsCovered

/-- Art. 6(3): a non-complying product may be shown at a trade fair, exhibition or
    demonstration with a visible sign; `safetyMeasures` when demonstrated with adequate safety
    measures. -/
def mayShow (complies visibleSign demonstrated safetyMeasures : Bool) : Bool :=
  complies || (visibleSign && (!demonstrated || safetyMeasures))

/-- Art. 6(3): a gas barbecue demonstrated at a fair with the sign but without safety measures
    may be stopped. -/
theorem demo_needs_safety : mayShow false true true false = false := rfl

/-! ## Essential requirements (Art. 5, Annex I points 1.3, 1.5, 1.6.3) -/

/-- Annex I point 1.3: the principles for selecting solutions. -/
inductive Principle where
  /-- Point 1.3(a): eliminate or reduce risks (inherently safe design and construction). -/
  | eliminate
  /-- Point 1.3(b): protection measures for risks that cannot be eliminated. -/
  | protect
  /-- Point 1.3(c): inform users of residual risks. -/
  | inform
  deriving DecidableEq, Repr

/-- Annex I point 1.3: the principles apply in this order. -/
def Principle.rank : Principle → Nat
  | .eliminate => 1
  | .protect => 2
  | .inform => 3

/-- Annex I point 1.3: the manufacturer may rely on principle `p` only for risks for which the
    earlier principles were exhausted (`exhausted` lists those applied first). -/
def mayRelyOn (p : Principle) (exhausted : List Principle) : Bool :=
  [Principle.eliminate, .protect, .inform].all (fun q => q.rank ≥ p.rank || q ∈ exhausted)

/-- Annex I point 1.3(c): informing the user is not a substitute for safe design. -/
theorem inform_not_first : mayRelyOn .inform [] = false ∧
    mayRelyOn .inform [.eliminate, .protect] = true := by decide

/-- Annex I point 1.6.3: the warning notices on the appliance and its packaging. -/
structure WarningNotice where
  /-- Point 1.6.3: the type of gas to be used. -/
  gasType : Bool := true
  /-- Point 1.6.3: the gas supply pressure. -/
  supplyPressure : Bool := true
  /-- Point 1.6.3: the appliance category. -/
  category : Bool := true
  /-- Point 1.6.3: any restrictions on use, in particular installation only in sufficiently
      ventilated areas. -/
  restrictions : Bool := true
  /-- Point 1.5(c): the notices also appear on the packaging. -/
  onPackaging : Bool := true
  deriving DecidableEq, Repr

/-- Annex I points 1.5(c) and 1.6.3: the notices are complete. -/
def WarningNotice.ok (w : WarningNotice) : Bool :=
  w.gasType && w.supplyPressure && w.category && w.restrictions && w.onPackaging

/-! ## Economic operators (Arts. 7 to 12) -/

/-- Art. 11: an importer or distributor that places an appliance or fitting on the market under
    its own name or trademark, or modifies it so that compliance may be affected, is a
    manufacturer; same rule as Art. 10 of Directive 2014/35/EU, reused. -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 11: an importer selling Asian-made cookers under its own brand is a manufacturer. -/
theorem ownBrand_manufacturer : effectiveRole .importer true false = .manufacturer := rfl

/-- Arts. 7(7), 9(4), 10(2): the addressees of the accompanying documents. -/
inductive Addressee where
  /-- Art. 7(7) first subparagraph: consumers and other end-users (appliances). -/
  | endUsers
  /-- Art. 7(7) second subparagraph: appliance manufacturers (fittings). -/
  | applianceManufacturers
  deriving DecidableEq, Repr

/-- Arts. 7(7), 9(4), 10(2): what accompanies the product. -/
inductive Accompanying where
  /-- Annex I points 1.5(a), (b): instructions and safety information. -/
  | instructions
  /-- Art. 15(6), Annex I point 1.7: a copy of the EU declaration of conformity containing the
      instructions for incorporation, adjustment, operation and maintenance. -/
  | declarationCopy
  deriving DecidableEq, Repr

/-- Art. 7(7): appliances come with instructions for end-users, fittings with a copy of the
    declaration for appliance manufacturers. -/
def accompanying (isFitting : Bool) : Accompanying × Addressee :=
  if isFitting then (.declarationCopy, .applianceManufacturers) else (.instructions, .endUsers)

/-- Art. 7(7) third subparagraph: the number of copies of the EU declaration of conformity for
    `n` fittings; a batch or consignment delivered to a single user may come with one copy. -/
def declarationCopies (n : Nat) (singleUserBatch : Bool) : Nat :=
  if singleUserBatch then min n 1 else n

/-- Art. 7(7): never more copies than fittings, and at least one whenever fittings are
    delivered. -/
theorem declarationCopies_bounds (n : Nat) (b : Bool) (h : 0 < n) :
    1 ≤ declarationCopies n b ∧ declarationCopies n b ≤ n := by
  unfold declarationCopies
  cases b <;> simp <;> omega

/-- Arts. 7(3), 8(2)(a), 9(8), Annex III: documents kept for the market surveillance
    authorities. -/
inductive Document where
  /-- Art. 7(2), Annex III. -/
  | technicalDocumentation
  /-- Art. 15, Annex V. -/
  | declarationOfConformity
  /-- Annex III point 1.9: the EU type-examination certificate, annexes and additions. -/
  | typeExaminationCertificate
  /-- Annex III point 5.4.2: certificates of conformity under Module F. -/
  | certificatesOfConformity
  deriving DecidableEq, Repr

/-- Annex III and Art. 14: the conformity assessment modules. -/
inductive AssessmentModule where
  /-- Annex III point 1: EU type-examination, production type (Module B). -/
  | B
  /-- Annex III point 2: internal production control plus supervised product checks at random
      intervals (Module C2). -/
  | C2
  /-- Annex III point 3: quality assurance of the production process (Module D). -/
  | D
  /-- Annex III point 4: product quality assurance (Module E). -/
  | E
  /-- Annex III point 5: product verification (Module F). -/
  | F
  /-- Annex III point 6: unit verification (Module G). -/
  | G
  deriving DecidableEq, Repr

/-- Art. 7(3), Annex III points 1.9 and 5.4.2 (manufacturer), Art. 8(2)(a) (authorised
    representative), Art. 9(8) (importer: a copy of the declaration; it only ensures that the
    technical documentation can be made available). Distributors keep nothing. -/
def keeps (r : Role) (proc : List AssessmentModule) : List Document :=
  match r with
  | .manufacturer =>
    [.technicalDocumentation, .declarationOfConformity] ++
      (if proc.contains .B then [.typeExaminationCertificate] else []) ++
      (if proc.contains .F then [.certificatesOfConformity] else [])
  | .authorisedRepresentative => [.declarationOfConformity, .technicalDocumentation]
  | .importer => [.declarationOfConformity]
  | _ => []

/-- Arts. 7(3), 8(2)(a), 9(8): 10 years after placing on the market, as
    `LowVoltage.retentionEnd`. -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Arts. 7(3), 8(2)(a), 9(8): `r` must still hold `doc` on `today`. -/
def mustKeep (r : Role) (proc : List AssessmentModule) (doc : Document) (placed today : Date) :
    Bool :=
  decide (doc ∈ keeps r proc) && decide (today ≤ retentionEnd placed)

/-- Art. 9(8): an importer keeps the declaration but not the technical documentation. -/
theorem importer_keeps (p : List AssessmentModule) :
    Document.declarationOfConformity ∈ keeps .importer p ∧
      Document.technicalDocumentation ∉ keeps .importer p := by simp [keeps]

/-- Art. 12: end of the period to identify a supplier or customer (10 years), reused from
    `LowVoltage.identificationEnd`. -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 8: the authorised representative's mandate; the same rule as Art. 7 of Directive
    2014/35/EU (Art. 7(1) and drawing up the technical documentation excluded; at least keeping
    documents, information and cooperation). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 8(1): a mandate to design and manufacture to the essential requirements is invalid. -/
theorem mandate_no_design (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.designAndManufacture :: ts) = false := by
  simp [mandateValid, LowVoltage.mandateValid, LowVoltage.delegable]

/-- Art. 9(2): the importer may place the product on the market. The checks are those of
    `LowVoltage.ImporterChecks` (conformity assessment, technical documentation, CE marking,
    accompanying documents of Art. 7(7), Art. 7(5) and (6), no reason to believe in
    non-conformity with Annex I). -/
def importerMayPlace (c : LowVoltage.ImporterChecks) : Bool := c.mayPlace

/-- Art. 10(2): the distributor may make the product available; the checks are those of
    `LowVoltage.DistributorChecks` (CE marking, documents in the language of the Member State,
    Art. 7(5) and (6), Art. 9(3), no reason to believe in non-conformity). -/
def distributorMayMakeAvailable (c : LowVoltage.DistributorChecks) : Bool := c.mayMakeAvailable

/-- Art. 9(2): an importer may not place a fitting that comes without the copy of the EU
    declaration of conformity. -/
theorem importer_needs_documents (c : LowVoltage.ImporterChecks)
    (h : c.requiredDocuments = false) : importerMayPlace c = false := by
  simp [importerMayPlace, LowVoltage.ImporterChecks.mayPlace, h]

/-! ## Conformity assessment (Arts. 13 and 14, Annex III) -/

/-- Art. 13: conformity with harmonised standards whose references are published in the OJ
    gives a presumption of conformity with the requirements of Annex I they cover. -/
def presumedConforming (conformsStandard referencePublished requirementCovered : Bool) : Bool :=
  conformsStandard && referencePublished && requirementCovered

/-- Art. 14(2), (3): the procedures open to the manufacturer; `singleOrSmall` for an appliance
    or fitting produced as a single unit or in small quantities. -/
def procedures (singleOrSmall : Bool) : List (List AssessmentModule) :=
  [[.B, .C2], [.B, .D], [.B, .E], [.B, .F]] ++ (if singleOrSmall then [[.G]] else [])

/-- Art. 14: the procedure followed is one of those open. -/
def follows (singleOrSmall : Bool) (proc : List AssessmentModule) : Bool :=
  (procedures singleOrSmall).contains proc

/-- Annex III: every module of the Regulation involves a notified body (there is no Module A
    or C). -/
def AssessmentModule.notifiedBody : AssessmentModule → Bool
  | _ => true

/-- Annex III: the modules in which a notified body acts in the production control phase. -/
def AssessmentModule.productionControl : AssessmentModule → Bool
  | .B => false
  | _ => true

/-- Art. 14 (see Assumptions): every open procedure has a module in the production control
    phase, so a notified body is always involved there. -/
theorem production_body_always (s : Bool) :
    ∀ p ∈ procedures s, p.any AssessmentModule.productionControl = true := by
  cases s <;> decide

/-- Art. 14(2): series production always starts with EU type-examination. -/
theorem series_starts_with_B :
    ∀ p ∈ procedures false, p.head? = some .B := by decide

/-- Art. 14(3) counterexample: unit verification is not open to series production. -/
theorem G_only_small : follows false [.G] = false ∧ follows true [.G] = true := by decide

/-- Art. 14(2): Module B alone, without a production module, is not a procedure. -/
theorem B_alone_insufficient (s : Bool) : follows s [.B] = false := by
  cases s <;> decide

/-- Art. 14(2), (3): four procedures for series production, five for single units. -/
theorem procedure_counts :
    (procedures false).length = 4 ∧ (procedures true).length = 5 := by decide

/-- Annex III point 1.6: maximum validity of the EU type-examination certificate, in months
    (ten years). -/
def maxValidityMonths : Nat := 120

/-- Annex III point 1.6: the latest possible expiry date. -/
def latestExpiry (issued : Date) : Date := issued.addMonths maxValidityMonths

/-- Annex III point 1.6: the expiry date of a certificate issued on `issued` is lawful. -/
def expiryOk (issued expiry : Date) : Bool :=
  decide (issued < expiry) && decide (expiry ≤ latestExpiry issued)

/-- Annex III point 1.6 (see Assumptions): the certificate is valid on the day of placing on
    the market. -/
def certificateValidOn (issued expiry day : Date) : Bool :=
  decide (issued ≤ day) && decide (day ≤ expiry)

/-- Annex III point 1.6: a certificate issued on 21 April 2018 expires at the latest on
    21 April 2028. -/
theorem first_certificates_expiry : latestExpiry application = ⟨2028, 4, 21⟩ := by decide

/-- Annex III point 1.7: a modification affecting conformity needs an addition to the
    certificate; other modifications are only reported. -/
def additionRequired (modified affectsConformity : Bool) : Bool := modified && affectsConformity

/-- Annex III point 1.8, last subparagraph: the notified body keeps the file until the expiry
    of the certificate. -/
def notifiedBodyRetentionEnd (expiry : Date) : Date := expiry

/-- Annex III points 1.6, 1.8 and 1.9: when the product is placed on the market after the issue
    of a lawful certificate, the manufacturer's 10-year retention ends no earlier than the
    notified body's. -/
theorem nb_retention_le_manufacturer {issued expiry placed : Date} (hi : issued.Valid)
    (hp : placed.Valid) (he : expiryOk issued expiry = true) (h : issued ≤ placed) :
    notifiedBodyRetentionEnd expiry ≤ retentionEnd placed := by
  simp only [expiryOk, Bool.and_eq_true, decide_eq_true_eq] at he
  have hm := Date.addMonths_mono hi hp h 120
  exact Nat.le_trans he.2 hm

/-- Annex III point 2.3: under Module C2, product checks at intervals of one year or less. -/
def productCheckIntervalOk (previous next : Date) : Bool :=
  decide (next ≤ previous.addMonths 12)

/-- Annex III points 3.4.3 and 4.4.3: under Modules D and E, periodic audits at least once
    every two years. -/
def auditIntervalOk (previous next : Date) : Bool := decide (next ≤ previous.addMonths 24)

/-- Annex III point 5.3: the verification method under Module F, at the choice of the
    manufacturer. -/
inductive Verification where
  /-- Annex III point 5.4: examination and testing of every appliance or fitting. -/
  | everyItem
  /-- Annex III point 5.5: statistical verification of homogeneous lots. -/
  | statistical
  deriving DecidableEq, Repr

/-! ## Declaration of conformity, CE marking and inscriptions (Arts. 15 to 18, Annex IV) -/

/-- Art. 15(1), (3): the content of the declaration that matters here. -/
structure Declaration where
  /-- Art. 15(1): states that the essential requirements of Annex I were met. -/
  statesRequirementsMet : Bool := true
  /-- Art. 15(2): follows the model of Annex V. -/
  annexVModel : Bool := true
  /-- Art. 15(3), Annex V point 8: for a fitting, its characteristics and the instructions for
      incorporation or assembly. -/
  fittingCharacteristicsAndInstructions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(1) to (3): the declaration is complete for a fitting or an appliance. -/
def Declaration.complete (d : Declaration) (isFitting : Bool) : Bool :=
  d.statesRequirementsMet && d.annexVModel &&
    (!isFitting || d.fittingCharacteristicsAndInstructions)

/-- Art. 15(4): a single EU declaration of conformity for all Union acts requiring one. -/
def declarationsRequired (actsRequiringDeclaration : Nat) : Nat := min actsRequiringDeclaration 1

/-- Art. 17(3): the last two digits of the year in which the CE marking was affixed. -/
def yearDigits (affixed : Date) : Nat := affixed.year % 100

/-- Arts. 16 and 17: the facts of the CE marking. -/
structure Marking where
  /-- Art. 16: the general principles of Art. 30 of Regulation 765/2008 (reused). -/
  affixing : CEAffixing := {}
  /-- Art. 17(1): affixed visibly, legibly and indelibly to the product or its data plate. -/
  onProductOrDataPlate : Bool := true
  /-- Art. 17(1): affixing there is not possible or not warranted. -/
  productUnsuitable : Bool := false
  /-- Art. 17(1): affixed to the packaging and to the accompanying documents. -/
  onPackagingAndDocuments : Bool := false
  /-- Art. 17(2): affixed before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 17(3): the notified body number following the marking, if any. -/
  nbNumber : Option Nat := none
  /-- Art. 17(3): the two-digit year following the marking, if any. -/
  year : Option Nat := none
  deriving DecidableEq, Repr

/-- Arts. 16, 17(1), (2): the CE marking itself is lawful. -/
def Marking.placementOk (m : Marking) : Bool :=
  m.affixing.lawful &&
    (m.onProductOrDataPlate || (m.productUnsuitable && m.onPackagingAndDocuments)) &&
    m.beforePlacing

/-- Art. 17(3): the number of the notified body `nb` of the production control phase follows
    the marking. -/
def Marking.numberOk (m : Marking) (nb : Nat) : Bool := m.nbNumber == some nb

/-- Art. 17(3): the last two digits of the year of affixing follow the marking. -/
def Marking.yearOk (m : Marking) (affixed : Date) : Bool := m.year == some (yearDigits affixed)

/-- Arts. 16 and 17(1) to (3): the marking affixed on `affixed`, for a product whose production
    control phase involved notified body `nb`, is lawful. -/
def Marking.lawful (m : Marking) (nb : Nat) (affixed : Date) : Bool :=
  m.placementOk && m.numberOk nb && m.yearOk affixed

/-- Art. 17(3): a marking without the year digits is unlawful, unlike under the PPE
    Regulation. -/
theorem needs_year :
    ({ nbNumber := some 1015 } : Marking).lawful 1015 ⟨2026, 6, 1⟩ = false := by decide

/-- Art. 17(2): a marking affixed after placing on the market is unlawful. -/
theorem after_placing_unlawful (m : Marking) (nb : Nat) (d : Date) (h : m.beforePlacing = false) :
    m.lawful nb d = false := by
  simp [Marking.lawful, Marking.placementOk, h]

/-- Non-vacuity witness for Arts. 16 and 17: CE 0063 26 on a boiler marked in 2026. -/
theorem marking_witness :
    ({ nbNumber := some 63, year := some 26 } : Marking).lawful 63 ⟨2026, 6, 1⟩ = true := by
  decide

/-- Annex IV point 1: the inscriptions on the appliance or its data plate. -/
inductive Inscription where
  /-- Point 1(a): manufacturer's name, registered trade name or registered trade mark. -/
  | manufacturerName
  /-- Point 1(b): type, batch or serial number or other identification. -/
  | identification
  /-- Point 1(c): type of electrical supply, where applicable. -/
  | electricalSupply
  /-- Point 1(d): appliance category marking. -/
  | categoryMarking
  /-- Point 1(e): nominal supply pressure. -/
  | nominalPressure
  /-- Point 1(f): information for correct and safe installation. -/
  | installationInfo
  deriving DecidableEq, Repr

/-- Annex IV point 1: the inscriptions required on an appliance; (c) only where it uses an
    electrical supply. -/
def requiredInscriptions (electrical : Bool) : List Inscription :=
  [.manufacturerName, .identification] ++ (if electrical then [.electricalSupply] else []) ++
    [.categoryMarking, .nominalPressure, .installationInfo]

/-- Art. 18 and Annex IV: the inscriptions are complete, affixed visibly, legibly and indelibly
    (`durable`) and before placing on the market. For a fitting, `required` lists those
    relevant under Annex IV point 2. -/
def inscriptionsOk (required shown : List Inscription) (durable beforePlacing : Bool) : Bool :=
  required.all (· ∈ shown) && durable && beforePlacing

/-- Annex IV point 1: a gas fire without electrical parts needs five inscriptions, a
    fan-assisted boiler six. -/
theorem inscription_counts :
    (requiredInscriptions false).length = 5 ∧ (requiredInscriptions true).length = 6 := by
  decide

/-! ## Notified bodies (Arts. 23, 25, 27, 31, 32) -/

/-- Art. 23(9): liability insurance is required unless the State assumes liability under
    national law or the Member State is itself directly responsible for the assessment. -/
def insuranceRequired (stateAssumesLiability memberStateResponsible : Bool) : Bool :=
  !(stateAssumesLiability || memberStateResponsible)

/-- Art. 25(1), (3): subcontracting is allowed only with the agreement of the client and to a
    subcontractor meeting Art. 23. -/
def subcontractingAllowed (clientAgrees meetsArt23 : Bool) : Bool := clientAgrees && meetsArt23

/-- Art. 27(5): the body may act as a notified body on `today` if no objection was raised and
    the objection period (two weeks with an accreditation certificate, two months without) has
    ended; same text as Art. 28(5) of the PPE Regulation, reused. -/
def mayActAsNotifiedBody (hol : List Date) (notified : Date) (accredited objection : Bool)
    (today : Date) : Bool :=
  PPERegulation.mayActAsNotifiedBody hol notified accredited objection today

/-- Art. 27(5): an objection prevents the body from acting. -/
theorem objection_blocks_body (hol : List Date) (n : Date) (a : Bool) (t : Date) :
    mayActAsNotifiedBody hol n a true t = false := rfl

/-- Art. 31(3) to (5): what the notified body does about a manufacturer that does not meet the
    requirements. -/
inductive BodyAction where
  /-- Art. 31(3), (4): require appropriate corrective measures. -/
  | requireCorrective
  /-- Art. 31(3): not issue the certificate or approval decision. -/
  | refuse
  /-- Art. 31(4), (5): suspend, restrict or withdraw the certificate or approval decision. -/
  | suspendOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 31(3) to (5): before issue, require correction and refuse; after issue, require
    correction, and suspend or withdraw where the measures are not taken or have no effect
    (`correctionEffective`). -/
def bodyResponse (compliant issued correctionEffective : Bool) : List BodyAction :=
  if compliant then []
  else if !issued then [.requireCorrective, .refuse]
  else if correctionEffective then [.requireCorrective]
  else [.requireCorrective, .suspendOrWithdraw]

/-- Art. 31(3): a non-compliant type never gets a certificate. -/
theorem noncompliant_refused (e : Bool) : BodyAction.refuse ∈ bodyResponse false false e := by
  cases e <;> decide

/-- Art. 32: an appeal procedure against the decisions of notified bodies must be available. -/
def appealAvailable (procedureInPlace : Bool) : Bool := procedureInPlace

/-! ## Market surveillance and safeguard (Arts. 37 to 40) -/

/-- Art. 37(1): the protected interests. -/
inductive Interest where
  /-- Art. 37(1): health or safety of persons. -/
  | persons
  /-- Art. 37(1): domestic animals. -/
  | domesticAnimals
  /-- Art. 37(1): property. -/
  | property
  deriving DecidableEq, Repr

/-- Art. 37(1): sufficient reason to believe that the product presents a risk to any of the
    protected interests triggers an evaluation. -/
def evaluationRequired (sufficientReason : Bool) (atRisk : List Interest) : Bool :=
  sufficientReason && !atRisk.isEmpty

/-- Art. 37(7): the provisional measure is deemed justified once three months from receipt have
    run without objection, as Art. 19(7) of Directive 2014/35/EU (reused). -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 37(7): once deemed justified, the measure stays so. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u) (o : Bool)
    (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true :=
  LowVoltage.deemedJustified_mono hol r h o ht

/-- Art. 37(5): the cause of the non-compliance. -/
inductive Cause where
  /-- Art. 37(5)(a): failure to meet the requirements on persons, domestic animals or
      property. -/
  | requirements
  /-- Art. 37(5)(b): shortcomings in the harmonised standards of Art. 13. -/
  | standards
  deriving DecidableEq, Repr

/-- Art. 38(1): the Union safeguard procedure starts on objections or where the Commission
    considers the measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 38(2), (3): the consequences of the Commission's decision. -/
inductive Outcome where
  /-- Art. 38(2): all Member States withdraw the non-compliant product. -/
  | allWithdraw
  /-- Art. 38(2), (3): as `allWithdraw`, and Art. 11 of Regulation 1025/2012 applies. -/
  | allWithdrawAndStandardObjection
  /-- Art. 38(2): the Member State withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 38(2), (3): the outcome. -/
def art38Outcome (justified : Bool) (c : Cause) : Outcome :=
  if !justified then .measureWithdrawn
  else if c == .standards then .allWithdrawAndStandardObjection else .allWithdraw

/-- Art. 38(3): the standards procedure is only triggered by a justified measure. -/
theorem unjustified_no_objection (c : Cause) : art38Outcome false c = .measureWithdrawn := rfl

/-- Arts. 39(4) and 42: the committee procedure for the Commission's decision on a compliant
    product presenting a risk. -/
inductive CommitteeProcedure where
  /-- Art. 42(3): examination procedure (Art. 5 of Regulation 182/2011). -/
  | examination
  /-- Art. 42(4): immediately applicable acts (Art. 8 with Art. 5 of Regulation 182/2011). -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Art. 39(4): the examination procedure, or immediately applicable acts on duly justified
    imperative grounds of urgency relating to the health and safety of persons. -/
def art39Procedure (urgency : Bool) : CommitteeProcedure :=
  if urgency then .immediatelyApplicable else .examination

/-- Art. 39(1): a compliant product presenting a risk to a protected interest calls for
    measures. -/
def art39Measures (compliant : Bool) (atRisk : List Interest) : Bool :=
  compliant && !atRisk.isEmpty

/-- Art. 40(1)(a) to (i): the findings of formal non-compliance. -/
inductive Finding where
  /-- (a) CE marking affixed in violation of Art. 30 of Regulation 765/2008 or Art. 17. -/
  | ceUnlawful
  /-- (b) CE marking not affixed. -/
  | ceMissing
  /-- (c) inscriptions of Annex IV not affixed or affixed in violation of Art. 18. -/
  | inscriptions
  /-- (d) notified body number affixed in violation of Art. 17 or not affixed. -/
  | nbNumber
  /-- (e) declaration not drawn up or not drawn up correctly. -/
  | declaration
  /-- (f) a copy of the declaration does not accompany the fitting. -/
  | fittingDeclarationCopy
  /-- (g) technical documentation not available or not complete. -/
  | technicalDocumentation
  /-- (h) information of Art. 7(6) or 9(3) absent, false or incomplete. -/
  | contactInformation
  /-- (i) another administrative requirement of Art. 7 or 9 not fulfilled. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 40: the facts (true: the requirement is met). -/
structure FormalFacts where
  /-- Art. 40(1)(b): the CE marking is affixed; `ceMarking` is the marking if so. -/
  ceMarking : Option Marking := some { nbNumber := some 63, year := some 26 }
  /-- Art. 40(1)(a), (d): the notified body of the production control phase. -/
  notifiedBody : Nat := 63
  /-- Art. 40(1)(a), (d): the date the marking was affixed. -/
  affixed : Date := ⟨2026, 6, 1⟩
  /-- Art. 40(1)(c): the inscriptions are in order. -/
  inscriptions : Bool := true
  /-- Art. 40(1)(e): the declaration is drawn up correctly. -/
  declaration : Bool := true
  /-- Art. 40(1)(f): the product is a fitting. -/
  isFitting : Bool := false
  /-- Art. 40(1)(f): a copy of the declaration accompanies the fitting. -/
  declarationCopy : Bool := true
  /-- Art. 40(1)(g): the technical documentation is available and complete. -/
  technicalDocumentation : Bool := true
  /-- Art. 40(1)(h): the contact information is present, true and complete. -/
  contactInformation : Bool := true
  /-- Art. 40(1)(i): the other administrative requirements are fulfilled. -/
  otherAdministrative : Bool := true
  deriving DecidableEq, Repr

/-- Art. 40(1): the findings made. A missing marking is not also an unlawful one, and the year
    digits are part of the marking rules of Art. 17 (point (a)). -/
def findings (f : FormalFacts) : List Finding :=
  (match f.ceMarking with
    | none => [.ceMissing, .nbNumber]
    | some m =>
      (if m.placementOk && m.yearOk f.affixed then [] else [.ceUnlawful]) ++
        (if m.numberOk f.notifiedBody then [] else [.nbNumber])) ++
  (if f.inscriptions then [] else [.inscriptions]) ++
  (if f.declaration then [] else [.declaration]) ++
  (if f.isFitting && !f.declarationCopy then [.fittingDeclarationCopy] else []) ++
  (if f.technicalDocumentation then [] else [.technicalDocumentation]) ++
  (if f.contactInformation then [] else [.contactInformation]) ++
  (if f.otherAdministrative then [] else [.otherAdministrative])

/-- Art. 40: the response of the Member State. -/
inductive Art40Response where
  /-- No formal non-compliance. -/
  | nothing
  /-- Art. 40(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 40(2): restrict, prohibit, recall or withdraw where it persists. -/
  | restrict
  deriving DecidableEq, Repr

/-- Art. 40(1), (2): the response, given whether the non-compliance persists. -/
def art40Response (f : FormalFacts) (persists : Bool) : Art40Response :=
  if (findings f).isEmpty then .nothing else if persists then .restrict else .requireEnd

/-- Art. 40: a fully documented and marked boiler gives no finding (non-vacuity). -/
theorem compliant_no_findings : findings {} = [] := by decide

/-- Art. 40(2): restriction requires a finding. -/
theorem restrict_needs_finding (f : FormalFacts) (p : Bool) (h : art40Response f p = .restrict) :
    findings f ≠ [] := by
  intro h0
  simp [art40Response, h0] at h

/-- Art. 40(1)(f): the missing copy of the declaration is a finding only for fittings. -/
theorem copy_only_fittings :
    findings { declarationCopy := false } = [] ∧
      findings { isFitting := true, declarationCopy := false } = [.fittingDeclarationCopy] := by
  decide

/-! ## Emergency procedures (Arts. 40a to 40d) -/

/-- Art. 40a(1) to (3): the cumulative conditions, as Art. 22a of Directive 2014/35/EU. -/
def emergencyApplies (c : LowVoltage.EmergencyConditions) : Bool := LowVoltage.emergencyApplies c

/-- Art. 40a(3), second subparagraph: Art. 40c(7) also applies after expiry or deactivation of
    the emergency mode, provided it was activated. -/
def art40c7Applies (c : LowVoltage.EmergencyConditions) (modeWasActivated : Bool) : Bool :=
  c.art28Act && c.crisisRelevant && modeWasActivated

/-- Art. 40b(1), (2): priority processing by notified bodies for listed appliances and fittings
    subject to a procedure requiring a notified body. -/
def art40bApplies (c : LowVoltage.EmergencyConditions) (listed procedureNeedsBody : Bool) :
    Bool :=
  emergencyApplies c && listed && procedureNeedsBody

/-- Art. 14 and Art. 40b(1): since every procedure of Art. 14 needs a notified body, every listed
    appliance or fitting is prioritised during the emergency. -/
theorem listed_prioritised (c : LowVoltage.EmergencyConditions) (h : emergencyApplies c = true)
    (s : Bool) (p : List AssessmentModule) (hp : p ∈ procedures s) :
    art40bApplies c true (p.any AssessmentModule.notifiedBody) = true := by
  have : p.any AssessmentModule.notifiedBody = true := by
    cases s <;> simp [procedures] at hp <;>
      rcases hp with rfl | rfl | rfl | rfl | rfl <;> rfl
  simp [art40bApplies, h, this]

/-- Art. 40c: a national authorisation to place an appliance or fitting on the market without
    the notified body procedure; the same structure as Art. 41c of the PPE Regulation, reused
    (granting Member State, recognitions, Union-wide extension, end date). -/
abbrev Authorisation := PPERegulation.Authorisation

/-- Art. 40c(2) to (4): where the authorisation is valid. -/
def validIn (a : Authorisation) (ms : String) : Bool := a.validIn ms

/-- Art. 40c(6)(c): the end date cannot go beyond the last day of the emergency mode. -/
def endOk (a : Authorisation) (modeEnd : Date) : Bool := a.endOk modeEnd

/-- Art. 40c(7): an authorised appliance or fitting does not bear the CE marking. -/
def mayBearCE (emergencyAuthorised : Bool) : Bool := PPERegulation.mayBearCE emergencyAuthorised

/-- Art. 40c(4): without an implementing act or recognition, an authorisation is valid at home
    only. -/
theorem authorisation_home_only (d : Date) :
    validIn { grantedBy := "IT", endDate := d } "IT" = true ∧
      validIn { grantedBy := "IT", endDate := d } "FR" = false := by
  simp [validIn, PPERegulation.Authorisation.validIn]

/-- Art. 40d(5): presumption from the listed standards or specifications until the last day of
    the emergency mode. -/
def emergencyPresumption (conforms : Bool) (modeEnd today : Date) : Bool :=
  LowVoltage.emergencyPresumption conforms modeEnd today

/-- Art. 40d(5): no presumption from the day following expiry or deactivation. -/
theorem presumption_ends (c : Bool) (m : Date) :
    emergencyPresumption c m (m.addDays 1) = false :=
  LowVoltage.presumption_ends c m

/-- Art. 40d(6): products placed on the market by the end of the mode remain deemed conforming,
    unless there is sufficient reason to believe they present a risk to persons. -/
def deemedConformingAfter (conforms : Bool) (placed modeEnd : Date) (riskSuspected : Bool) :
    Bool :=
  LowVoltage.deemedConformingAfter conforms placed modeEnd riskSuspected

/-! ## Delegated acts (Art. 41) -/

/-- Art. 41(2): the end of the `n`-th five-year period of the delegation (n = 0 for the first),
    running from 21 April 2018 with tacit extensions. -/
def delegationPeriodEnd (n : Nat) : Date := application.addMonths (60 * (n + 1))

/-- Art. 41(2): the Commission's report is due nine months before the end of a period. -/
def reportTimely (report periodEnd : Date) : Bool := PPERegulation.reportTimely report periodEnd

/-- Art. 41(5): the objection period, two months, extended by two months. -/
def delegatedObjectionMonths (extended : Bool) : Nat :=
  PPERegulation.delegatedObjectionMonths extended

/-- Art. 41(2): the first period ended on 21 April 2023 and the third ends on 21 April 2033. -/
theorem delegation_periods :
    delegationPeriodEnd 0 = ⟨2023, 4, 21⟩ ∧ delegationPeriodEnd 2 = ⟨2033, 4, 21⟩ := by
  decide

/-- Art. 41(2) of this Regulation and Art. 43(2) of the PPE Regulation: the periods coincide. -/
theorem delegation_as_ppe (n : Nat) :
    delegationPeriodEnd n = PPERegulation.delegationPeriodEnd n := rfl

/-! ## Transitional provisions (Art. 44) -/

/-- Art. 44(1), (2): a product conforming to Directive 2009/142/EC and placed on the market
    before 21 April 2018 may still be made available (and, for an appliance, put into
    service). -/
def legacyAllowed (placed : Date) (conforms2009 : Bool) : Bool :=
  conforms2009 && decide (placed < application)

/-- Arts. 3 and 44: the product may be made available if it complies with this Regulation or
    falls under the transitional rule. -/
def mayBeMadeAvailable (complies2016 : Bool) (placed : Date) (conforms2009 : Bool) : Bool :=
  complies2016 || legacyAllowed placed conforms2009

/-- Art. 44: products placed on or after 21 April 2018 cannot rely on Directive 2009/142/EC. -/
theorem legacy_cutoff (p : Date) (c : Bool) (h : application ≤ p) :
    legacyAllowed p c = false := by
  have : decide (p < application) = false :=
    decide_eq_false (fun h2 => absurd (Nat.lt_of_lt_of_le h2 h) (Nat.lt_irrefl _))
  simp [legacyAllowed, this]

/-- Art. 44 (see Assumptions): the transitional rule has no end date; whether it applies does
    not depend on the day of making available. -/
theorem legacy_no_end (p : Date) (c : Bool) (h : legacyAllowed p c = true) :
    mayBeMadeAvailable false p c = true := by
  simp [mayBeMadeAvailable, h]

end EuLaw.InternalMarket.GasAppliances
