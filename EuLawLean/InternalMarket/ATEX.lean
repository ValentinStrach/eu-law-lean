import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2014/34/EU: equipment for potentially explosive atmospheres (ATEX)

Directive 2014/34/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to equipment and protective systems
intended for use in potentially explosive atmospheres (recast), OJ L 96, 29.3.2014, p. 309,
ELI <http://data.europa.eu/eli/dir/2014/34/oj>, CELEX 32014L0034.

Version used: the consolidated text 02014L0034-20260530, retrieved from CELLAR on 11 December
2026. It includes the only amending act recorded by CELLAR, Directive (EU) 2024/2749 (M1, which
adds Art. 2 points 27 and 28 on Regulation (EU) 2024/2747 and the emergency procedures of
Chapter 5a, Arts. 38a to 38e), and its corrigendum C1 (OJ L 90717, 17.9.2025). CELLAR records
no amending act after M1.

Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is linked to the Directive by CELLAR; none is relied on.

## Modelled

* Scope and exclusions (Art. 1) with the definitions of equipment, protective systems and
  components (Art. 2(1) to (3)).
* Equipment groups and categories (Art. 2(6) to (8), Annex I), the levels of protection, the
  supplementary requirements of Annex II, part 2, and the letters G and D (Annex II, point
  1.0.5).
* Making available, trade fairs and national user protection (Art. 3), free movement (Art. 5).
* Economic operators: manufacturers (Art. 6(2), (3), (6)), authorised representatives (Art. 7),
  importers (Art. 8(2), (8)), distributors (Art. 9(2)), importers and distributors treated as
  manufacturers (Art. 10), identification of economic operators (Art. 11); the ten-year
  retention periods.
* Presumption of conformity (Art. 12(1)), the conformity assessment procedures by product kind
  and category (Art. 13), the declaration of conformity (Art. 14(3)), the CE marking, the
  notified body number and the specific marking of explosion protection (Art. 16, Annex II
  point 1.0.5).
* Notified bodies: requirements (Art. 21, as Boolean inputs), presumption (Art. 22),
  subcontracting (Art. 23), the objection period (Art. 25(5)), changes to notifications
  (Art. 27), the Commission's challenge (Art. 28(4)), operational obligations (Art. 29(3) to
  (5)), information obligations (Art. 31(1)).
* Safeguard: national procedure (Art. 35), Union safeguard procedure (Art. 36), compliant
  products presenting a risk (Art. 37), formal non-compliance (Art. 38), committee procedures
  (Art. 39).
* Emergency procedures (Arts. 38a to 38e).
* Dates: transitional provisions (Art. 41), transposition (Art. 42), repeal of Directive
  94/9/EC (Art. 43), entry into force and application (Art. 44).

Not modelled: the essential health and safety requirements of Annex II (other than point 1.0.5
and the category references), the content of the conformity assessment modules of Annexes III
to IX beyond the notified body number, the qualitative duties of Arts. 6(1), (4), (5), (7) to
(10), 8(1), (3) to (7), (9), 9(1), (3) to (5), Art. 13(6), Arts. 17 to 20, 24, 26, 30, 32 to
34 (Art. 34 refers to Arts. 15(3) and 16 to 29 of Regulation (EC) No 765/2008), penalties
(Art. 40) and Art. 45.

## Checked figures and rules

* Art. 1(1): equipment and protective systems for potentially explosive atmospheres; safety,
  controlling and regulating devices used outside them; components for incorporation.
* Art. 1(2)(a) to (g): seven exclusions; (b) only where the hazard results exclusively from
  explosive or unstable chemical substances; (c) domestic and non-commercial environments,
  rarely, solely from accidental leakage of fuel gas; (f) vehicles intended for use in a
  potentially explosive atmosphere are not excluded.
* Art. 2(1): equipment must be capable of causing an explosion through its own potential
  sources of ignition.
* Art. 2(6), (7), Annex I: group I (mines; categories M 1 and M 2), group II (other places;
  categories 1, 2 and 3); very high, high and normal level of protection; M 1 remains functional
  with an explosive atmosphere present, M 2 is de-energised; category 1 for atmospheres present
  continuously, for long periods or frequently, 2 occasionally, 3 unlikely or only infrequently
  and for a short period; supplementary requirements in Annex II points 2.0.1, 2.0.2, 2.1, 2.2
  and 2.3.
* Art. 6(2): EU declaration and CE marking for products other than components; written
  attestation for components; a single copy for a batch delivered to a single user.
* Art. 6(3), Art. 7(2)(a), Art. 8(8): 10 years after placing on the market; Art. 11: 10 years
  after being supplied and after supplying.
* Art. 7(1): Art. 6(1) and drawing up the technical documentation are not part of the mandate;
  Art. 7(2)(a) to (c) minimum tasks.
* Art. 13(1)(a): M 1 and 1: Annex III with Annex IV or Annex V; (b)(i): M 2 and 2 engines and
  electrical equipment: Annex III with Annex VI or Annex VII; (b)(ii): other M 2 and 2
  equipment: Annex VIII with communication of the technical documentation to a notified body;
  (c): category 3: Annex VIII; (d): Annex IX always available. Art. 13(2): protective systems:
  (a) or (d). Art. 13(3): components follow para. 1 without CE marking or declaration.
  Art. 13(4): Annex VIII also for the aspects of Annex II point 1.2.7. Art. 13(5): national
  authorisation for products other than components.
* Art. 16(1) to (4): visibly, legibly and indelibly on the product or data plate, otherwise on
  the packaging and accompanying documents; before placing on the market; notified body number
  where it is involved in the production control phase (Annexes IV point 5.1, V point 5.1, VI,
  VII point 5.1, IX point 5.1; not Annex VIII); then the specific marking of explosion
  protection, the group and category symbols and, for group II, G and/or D.
* Art. 25(5): two weeks with an accreditation certificate, two months without.
* Art. 35(7): three months from receipt of the information.
* Art. 38(1)(a) to (i): nine findings of formal non-compliance.
* Art. 38c(6)(c): an emergency authorisation cannot go beyond the last day of the internal
  market emergency mode; Art. 38c(7): no CE marking and Art. 5 does not apply.
* Art. 38d(5): the emergency presumption ends from the day following expiry or deactivation.
* Art. 41(1): products conforming to Directive 94/9/EC placed on the market before 20 April
  2016; Art. 42(1): transposition by 19 April 2016, application from 20 April 2016; Art. 43:
  repeal of Directive 94/9/EC from 20 April 2016; Art. 44: entry into force on the twentieth
  day following publication.

## Assumptions

* Art. 1(1)(b): devices are covered only when intended for use outside potentially explosive
  atmospheres and contributing to the safe functioning of equipment or protective systems;
  inside such an atmosphere they are assessed as equipment.
* Art. 1(2)(f): "public" in "by public road or rail networks" qualifies both roads and rail;
  "road, rail or water networks" for passengers covers any network.
* Art. 13(1), (3): a component or an Art. 1(1)(b) device takes the group and category of the
  equipment it is intended for. Art. 13(3) refers to paragraph 1 only; components of protective
  systems are not distinguished here.
* Art. 2(8): protective systems have no equipment category; their marking under Art. 16(4)
  therefore omits the group, category and G/D symbols here.
* Art. 16(4), Annex II point 1.0.5: the consolidated text read does not show the specific
  marking of explosion protection; it is rendered as the token "Ex". The category symbols are
  written "M1", "M2", "1", "2", "3".
* Annex I: the intended-use descriptions of each category are read as an assignment rule
  (`categoryFor`, `miningCategory`). Whether equipment of a higher category may be used where a
  lower one is intended is not modelled.
* Art. 16(2): "before the product is placed on the market" is read as no later than that day.
* Art. 25(5), Art. 35(7): periods are counted under Regulation 1182/71 from notification and
  receipt respectively; the body may act from the day after the period.
* Arts. 38b(1), 38c(1): "conformity assessment procedures ... that require mandatory involvement
  of a notified body" are read as the routes in which a notified body carries out an
  assessment (Annexes III to VII and IX, the tasks listed in Arts. 21(6), 23(4) and 29(1)); the
  mere communication of the technical documentation under Art. 13(1)(b)(ii) is not included.
* Art. 38d(6): "placed on the market" is read as placed on or before the last day of the
  emergency mode.
* Art. 35(1) and Art. 34 refer to Arts. 15(3), 16 to 29 and 21 of Regulation 765/2008, which
  Regulation 2019/1020 deleted with effect from 16 July 2021 (see
  `EuLaw.InternalMarket.Accreditation`); the replacement references were not checked and are
  not modelled.
* The ten-year periods, the Art. 10 requalification and the three-month safeguard period are
  modelled as in `EuLaw.InternalMarket.LowVoltage`, whose functions are reused.
-/

namespace EuLaw.InternalMarket.ATEX

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Dates (Arts. 41 to 44) -/

/-- Art. 44: publication in OJ L 96 of 29 March 2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 44 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 44: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 42(1) first subparagraph: transposition by 19 April 2016. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 42(1) second subparagraph, Art. 44 second paragraph: application from 20 April 2016. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 43: Directive 94/9/EC is repealed with effect from 20 April 2016. -/
def repealOf94_9 : Date := ⟨2016, 4, 20⟩

/-- Arts. 42 to 44: the dates are in order, and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      application = repealOf94_9 := by decide

/-- Art. 41(1): a product may be made available or put into service if it complies with this
    Directive, or with Directive 94/9/EC and was placed on the market before 20 April 2016. -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies94 : Bool) : Bool :=
  complies2014 || (complies94 && decide (placed < application))

/-- Art. 41(1): placed on 20 April 2016, conformity with Directive 94/9/EC is not enough; placed
    on 19 April 2016 it is. -/
theorem art41_cutoff :
    mayBeMadeAvailable ⟨2016, 4, 20⟩ false true = false ∧
      mayBeMadeAvailable ⟨2016, 4, 19⟩ false true = true := by decide

/-- Art. 41(2): the directive under which a certificate was issued. -/
inductive CertificateOrigin where
  /-- Issued under Directive 94/9/EC. -/
  | dir94_9
  /-- Issued under this Directive. -/
  | dir2014_34
  deriving DecidableEq, Repr

/-- Art. 41(2): certificates issued under Directive 94/9/EC are valid under this Directive. -/
def certificateValid : CertificateOrigin → Bool
  | _ => true

/-! ## Scope (Art. 1, Art. 2(1) to (3)) -/

/-- Art. 1(1): the kinds of product. -/
inductive Kind where
  /-- Art. 1(1)(a), Art. 2(1): equipment. -/
  | equipment
  /-- Art. 1(1)(a), Art. 2(2): protective systems. -/
  | protectiveSystem
  /-- Art. 1(1)(b): safety, controlling and regulating devices. -/
  | device
  /-- Art. 1(1)(c), Art. 2(3): components. -/
  | component
  deriving DecidableEq, Repr

/-- Art. 1(2)(f): the network on which a means of transport operates. -/
inductive Network where
  /-- By air. -/
  | air
  /-- A public road network. -/
  | publicRoad
  /-- A road network that is not public. -/
  | otherRoad
  /-- A public rail network. -/
  | publicRail
  /-- A rail network that is not public. -/
  | otherRail
  /-- By water. -/
  | water
  /-- No network (for example inside an installation). -/
  | offNetwork
  deriving DecidableEq, Repr

/-- Art. 1(2)(f): what the means of transport carries. -/
inductive Carriage where
  /-- Vehicles intended solely for transporting passengers. -/
  | passengersOnly
  /-- Means of transport designed for transporting goods. -/
  | goods
  deriving DecidableEq, Repr

/-- Art. 1(2)(f): a means of transport. -/
structure Transport where
  /-- What it carries. -/
  carriage : Carriage := .goods
  /-- Where it operates. -/
  network : Network := .publicRoad
  /-- Intended for use in a potentially explosive atmosphere. -/
  forExAtmosphere : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2)(f): passenger vehicles on any network, and goods transport by air, public road or
    rail networks or water, are excluded, unless intended for use in a potentially explosive
    atmosphere. -/
def Transport.excluded (t : Transport) : Bool :=
  !t.forExAtmosphere &&
    match t.carriage with
    | .passengersOnly => t.network != .offNetwork
    | .goods => t.network == .air || t.network == .publicRoad || t.network == .publicRail ||
        t.network == .water

/-- Art. 1(2)(a) to (g): the exclusions. -/
inductive Exclusion where
  /-- Art. 1(2)(a): medical devices; the flag says whether intended for use in a medical
      environment. -/
  | medicalDevice (inMedicalEnvironment : Bool)
  /-- Art. 1(2)(b): the hazard results from explosive or unstable chemical substances; the flag
      says whether exclusively. -/
  | explosiveSubstances (exclusively : Bool)
  /-- Art. 1(2)(c): domestic and non-commercial environment, atmosphere only rarely created,
      solely as a result of the accidental leakage of fuel gas. -/
  | domestic (domesticNonCommercial rarely solelyFuelGasLeak : Bool)
  /-- Art. 1(2)(d): personal protective equipment covered by Directive 89/686/EEC. -/
  | ppe
  /-- Art. 1(2)(e): seagoing vessels, mobile offshore units and equipment on board. -/
  | seagoingOrOffshore
  /-- Art. 1(2)(f): means of transport. -/
  | transport (t : Transport)
  /-- Art. 1(2)(g): equipment covered by Art. 346(1)(b) TFEU. -/
  | military346
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the exclusion applies on its facts. -/
def Exclusion.excludes : Exclusion → Bool
  | .medicalDevice m => m
  | .explosiveSubstances e => e
  | .domestic a b c => a && b && c
  | .ppe => true
  | .seagoingOrOffshore => true
  | .transport t => t.excluded
  | .military346 => true

/-- Art. 1 and Art. 2(1) to (3): the facts deciding scope. -/
structure Product where
  /-- Art. 1(1): the kind of product. -/
  kind : Kind := .equipment
  /-- Art. 1(1)(a), (b): intended for use in a potentially explosive atmosphere. -/
  forExAtmosphere : Bool := true
  /-- Art. 2(1): capable of causing an explosion through its own potential sources of
      ignition. -/
  ownIgnitionSource : Bool := true
  /-- Art. 1(1)(b): required for or contributing to the safe functioning of equipment and
      protective systems with respect to the risks of explosion. -/
  contributesToSafety : Bool := false
  /-- Art. 1(1)(c): intended to be incorporated into equipment or protective systems. -/
  forIncorporation : Bool := true
  /-- Art. 1(2): the exclusions invoked. -/
  exclusions : List Exclusion := []
  deriving DecidableEq, Repr

/-- Art. 1(1), Art. 2(1) to (3): the product falls within one of the three limbs. -/
def Product.covered (p : Product) : Bool :=
  match p.kind with
  | .equipment => p.forExAtmosphere && p.ownIgnitionSource
  | .protectiveSystem => p.forExAtmosphere
  | .device => !p.forExAtmosphere && p.contributesToSafety
  | .component => p.forIncorporation

/-- Art. 1: the Directive applies when the product is covered and no exclusion applies. -/
def inScope (p : Product) : Bool := p.covered && !(p.exclusions.any Exclusion.excludes)

/-- Art. 1(2): an applicable exclusion takes the product out of scope. -/
theorem exclusion_overrides (p : Product) (e : Exclusion) (he : e ∈ p.exclusions)
    (hx : e.excludes = true) : inScope p = false := by
  have h : p.exclusions.any Exclusion.excludes = true := List.any_eq_true.mpr ⟨e, he, hx⟩
  simp [inScope, h]

/-- Art. 1(2)(f) last sentence: a vehicle intended for use in a potentially explosive
    atmosphere is never excluded as a means of transport. -/
theorem vehicle_for_ex_not_excluded (c : Carriage) (n : Network) :
    (Exclusion.transport ⟨c, n, true⟩).excludes = false := rfl

/-- Art. 1(2)(c): all three conditions are needed for the domestic exclusion. -/
theorem domestic_needs_all (a b c : Bool) :
    (Exclusion.domestic a b c).excludes = true ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> decide

/-- Art. 2(1): equipment without its own potential source of ignition is not equipment. -/
theorem no_ignition_source_outside :
    inScope { ownIgnitionSource := false } = false := by decide

/-- Art. 1: non-vacuity: plain equipment for a potentially explosive atmosphere is in scope. -/
theorem equipment_in_scope : inScope {} = true := by decide

/-! ## Groups and categories (Art. 2(6) to (8), Annex I) -/

/-- Art. 2(6), (7): equipment groups. -/
inductive Group where
  /-- Art. 2(6): mines endangered by firedamp and/or combustible dust. -/
  | I
  /-- Art. 2(7): other places liable to be endangered by explosive atmospheres. -/
  | II
  deriving DecidableEq, Repr

/-- Art. 16(4), Annex II point 1.0.5: the symbol of the equipment group. -/
def Group.symbol : Group → String
  | .I => "I"
  | .II => "II"

/-- Art. 2(6) to (8), Annex I: equipment categories. -/
inductive Category where
  /-- Annex I point 1(a): category M 1. -/
  | M1
  /-- Annex I point 1(b): category M 2. -/
  | M2
  /-- Annex I point 2(a): category 1. -/
  | c1
  /-- Annex I point 2(b): category 2. -/
  | c2
  /-- Annex I point 2(c): category 3. -/
  | c3
  deriving DecidableEq, Repr

/-- Art. 2(6), (7): the group of each category. -/
def Category.group : Category → Group
  | .M1 | .M2 => .I
  | _ => .II

/-- Art. 16(4), Annex II point 1.0.5: the symbol of the category. -/
def Category.symbol : Category → String
  | .M1 => "M1"
  | .M2 => "M2"
  | .c1 => "1"
  | .c2 => "2"
  | .c3 => "3"

/-- Art. 2(8), Annex I: the level of protection a category ensures. -/
inductive Level where
  /-- Annex I point 2(c). -/
  | normal
  /-- Annex I points 1(b), 2(b). -/
  | high
  /-- Annex I points 1(a), 2(a). -/
  | veryHigh
  deriving DecidableEq, Repr

/-- Helper for Annex I: rank of the level of protection. -/
def Level.rank : Level → Nat
  | .normal => 1
  | .high => 2
  | .veryHigh => 3

/-- Annex I: level of protection by category. -/
def Category.level : Category → Level
  | .M1 | .c1 => .veryHigh
  | .M2 | .c2 => .high
  | .c3 => .normal

/-- Annex I: how the requisite level of protection is ensured. -/
inductive Basis where
  /-- Annex I points 1(a), 2(a): an independent second means of protection, or two independent
      faults. -/
  | twoFaults
  /-- Annex I point 1(b): normal operation and more severe conditions (rough handling, changing
      environmental conditions). -/
  | severeConditions
  /-- Annex I point 2(b): frequently occurring disturbances or equipment faults normally taken
      into account. -/
  | frequentFaults
  /-- Annex I point 2(c): normal operation. -/
  | normalOperation
  deriving DecidableEq, Repr

/-- Annex I: the basis of protection of each category. -/
def Category.basis : Category → Basis
  | .M1 | .c1 => .twoFaults
  | .M2 => .severeConditions
  | .c2 => .frequentFaults
  | .c3 => .normalOperation

/-- Annex I point 1(b): category M 2 equipment is intended to be de-energised in the event of an
    explosive atmosphere; M 1 remains functional (point 1(a)). -/
def Category.deEnergised : Category → Bool
  | .M2 => true
  | _ => false

/-- Annex I: the point of Annex II with the supplementary requirements for the category. -/
def Category.supplementaryPoint : Category → String
  | .M1 => "2.0.1"
  | .M2 => "2.0.2"
  | .c1 => "2.1"
  | .c2 => "2.2"
  | .c3 => "2.3"

/-- Art. 2(6), Annex I point 1: group I has no category with a normal level of protection. -/
theorem groupI_not_normal (c : Category) (h : c.group = .I) : c.level ≠ .normal := by
  revert h; cases c <;> decide

/-- Annex I point 1: the category of mining equipment, M 1 if it must remain functional with an
    explosive atmosphere present, M 2 otherwise. -/
def miningCategory (remainsFunctional : Bool) : Category :=
  if remainsFunctional then .M1 else .M2

/-- Annex I point 2: how often an explosive atmosphere occurs where group II equipment is
    intended for use. -/
inductive Occurrence where
  /-- Point 2(a): present continuously, for long periods or frequently. -/
  | continuousOrFrequent
  /-- Point 2(b): likely to occur occasionally. -/
  | occasional
  /-- Point 2(c): unlikely, or only infrequently and for a short period. -/
  | unlikelyOrShort
  deriving DecidableEq, Repr

/-- Helper for Annex I point 2: rank of the occurrence. -/
def Occurrence.rank : Occurrence → Nat
  | .continuousOrFrequent => 3
  | .occasional => 2
  | .unlikelyOrShort => 1

/-- Annex I point 2: the group II category intended for the occurrence. -/
def categoryFor : Occurrence → Category
  | .continuousOrFrequent => .c1
  | .occasional => .c2
  | .unlikelyOrShort => .c3

/-- Annex I point 2: the more frequent the atmosphere, the higher the level of protection. -/
theorem categoryFor_level (o : Occurrence) : (categoryFor o).level.rank = o.rank := by
  cases o <;> rfl

/-- Annex I point 2: the categories for occurrences are all in group II. -/
theorem categoryFor_groupII (o : Occurrence) : (categoryFor o).group = .II := by
  cases o <;> rfl

/-- Annex II point 1.0.5: the kind of explosive atmosphere, for group II. -/
inductive Atmosphere where
  /-- Gases, vapours or mists: letter G. -/
  | gas
  /-- Dust: letter D. -/
  | dust
  deriving DecidableEq, Repr

/-- Annex II point 1.0.5: the letter. -/
def Atmosphere.letter : Atmosphere → String
  | .gas => "G"
  | .dust => "D"

/-! ## Making available, free movement (Arts. 3 and 5) -/

/-- Art. 3(3): a non-compliant product may be shown at trade fairs, exhibitions and
    demonstrations if a visible sign states that it does not comply and is not for sale. -/
def mayBeShown (complies visibleSign : Bool) : Bool := complies || visibleSign

/-- Art. 3(2): national requirements to protect persons using products are allowed unless they
    require modifications not specified in the Directive. -/
def userProtectionAllowed (requiresUnspecifiedModification : Bool) : Bool :=
  !requiresUnspecifiedModification

/-- Art. 5, with Art. 38c(7): Member States may not impede a compliant product, except one
    placed on the market under an emergency authorisation, to which Art. 5 does not apply. -/
def freeMovement (complies crisisAuthorised : Bool) : Bool := complies && !crisisAuthorised

/-! ## Conformity assessment (Arts. 12 to 14) -/

/-- Art. 12(1): conformity with a harmonised standard whose reference is published gives a
    presumption of conformity with the requirements it covers. -/
def presumedConforming (conformsToStandard referencePublished : Bool) : Bool :=
  conformsToStandard && referencePublished

/-- Art. 13: the conformity assessment routes. -/
inductive Route where
  /-- Art. 13(1)(a): Annex III (EU-type examination) with Annex IV (quality assurance of the
      production process). -/
  | typeExamAndProductionQA
  /-- Art. 13(1)(a): Annex III with Annex V (product verification). -/
  | typeExamAndProductVerification
  /-- Art. 13(1)(b)(i): Annex III with Annex VI (internal production control plus supervised
      product testing). -/
  | typeExamAndSupervisedTesting
  /-- Art. 13(1)(b)(i): Annex III with Annex VII (product quality assurance). -/
  | typeExamAndProductQA
  /-- Art. 13(1)(c), 13(4): Annex VIII (internal production control). -/
  | internalControl
  /-- Art. 13(1)(b)(ii): Annex VIII with communication of the technical documentation to a
      notified body, which acknowledges receipt and retains it. -/
  | internalControlWithDeposit
  /-- Art. 13(1)(d): Annex IX (unit verification). -/
  | unitVerification
  deriving DecidableEq, Repr

/-- Art. 13(1): the Annexes making up each route. -/
def Route.annexes : Route → List String
  | .typeExamAndProductionQA => ["III", "IV"]
  | .typeExamAndProductVerification => ["III", "V"]
  | .typeExamAndSupervisedTesting => ["III", "VI"]
  | .typeExamAndProductQA => ["III", "VII"]
  | .internalControl => ["VIII"]
  | .internalControlWithDeposit => ["VIII"]
  | .unitVerification => ["IX"]

/-- Arts. 21(6), 29(1): a notified body carries out an assessment (Annexes III to VII and IX). -/
def Route.bodyAssesses : Route → Bool
  | .internalControl | .internalControlWithDeposit => false
  | _ => true

/-- Art. 13(1)(b)(ii): a notified body is involved at all (assessment or receipt of the
    technical documentation). -/
def Route.bodyInvolved : Route → Bool
  | .internalControl => false
  | _ => true

/-- Art. 16(3) with Annexes IV point 5.1, V point 5.1, VI, VII point 5.1 and IX point 5.1: the
    notified body's identification number follows the CE marking; not under Annex VIII. -/
def Route.bodyNumber : Route → Bool
  | .typeExamAndProductionQA | .typeExamAndProductVerification | .typeExamAndSupervisedTesting
  | .typeExamAndProductQA | .unitVerification => true
  | _ => false

/-- Art. 13(1) to (3): the routes available for a product of kind `k`, of category `c` (the
    category of the equipment it is for, for components and devices; ignored for protective
    systems), where `engineOrElectrical` says whether it is an internal combustion engine or
    electrical equipment. -/
def routes (k : Kind) (c : Category) (engineOrElectrical : Bool) : List Route :=
  match k with
  | .protectiveSystem =>
    [.typeExamAndProductionQA, .typeExamAndProductVerification, .unitVerification]
  | _ =>
    match c with
    | .M1 | .c1 => [.typeExamAndProductionQA, .typeExamAndProductVerification, .unitVerification]
    | .M2 | .c2 =>
      if engineOrElectrical then
        [.typeExamAndSupervisedTesting, .typeExamAndProductQA, .unitVerification]
      else [.internalControlWithDeposit, .unitVerification]
    | .c3 => [.internalControl, .unitVerification]

/-- Art. 13(4): for the safety aspects of Annex II point 1.2.7, Annex VIII may also be
    followed. -/
def routesForAspect (k : Kind) (c : Category) (engineOrElectrical point127 : Bool) :
    List Route :=
  if point127 && !(routes k c engineOrElectrical).contains .internalControl then
    routes k c engineOrElectrical ++ [.internalControl]
  else routes k c engineOrElectrical

/-- Art. 13(1)(d), 13(2): unit verification is always available. -/
theorem unitVerification_always (k : Kind) (c : Category) (e : Bool) :
    Route.unitVerification ∈ routes k c e := by
  cases k <;> cases c <;> cases e <;> decide

/-- Art. 13(1)(a), 13(2): for categories M 1 and 1, and for protective systems, every route has a
    notified body carry out an assessment. -/
theorem veryHigh_needs_body (k : Kind) (c : Category) (e : Bool)
    (h : c.level = .veryHigh ∨ k = .protectiveSystem) :
    ∀ r ∈ routes k c e, r.bodyAssesses = true := by
  revert h; cases k <;> cases c <;> cases e <;> decide

/-- Art. 13(1)(c): plain internal production control is available exactly for category 3
    products other than protective systems. -/
theorem internalControl_iff (k : Kind) (c : Category) (e : Bool) :
    Route.internalControl ∈ routes k c e ↔ (k ≠ .protectiveSystem ∧ c = .c3) := by
  cases k <;> cases c <;> cases e <;> decide

/-- Art. 13(4): Annex VIII becomes available for the point 1.2.7 aspects of category 1
    equipment. -/
theorem point127_adds_internalControl :
    Route.internalControl ∈ routesForAspect .equipment .c1 false true ∧
      Route.internalControl ∉ routesForAspect .equipment .c1 false false := by decide

/-- Art. 13(1)(b)(ii), Art. 16(3): counterexample: the communication of the technical
    documentation involves a notified body but gives no identification number. -/
theorem deposit_no_number :
    Route.internalControlWithDeposit.bodyInvolved = true ∧
      Route.internalControlWithDeposit.bodyNumber = false := by decide

/-- Art. 16(3): the number is affixed exactly where a notified body assesses. -/
theorem bodyNumber_iff (r : Route) : r.bodyNumber = r.bodyAssesses := by
  cases r <;> rfl

/-- Art. 6(2), Art. 13(3): what the manufacturer issues. -/
inductive Attestation where
  /-- Art. 6(2) second subparagraph: EU declaration of conformity and CE marking. -/
  | declarationAndCE
  /-- Art. 6(2) third subparagraph, Art. 13(3): written attestation of conformity. -/
  | writtenAttestation
  deriving DecidableEq, Repr

/-- Art. 6(2), Art. 13(3): components get a written attestation, other products a declaration
    and the CE marking. -/
def attestation : Kind → Attestation
  | .component => .writtenAttestation
  | _ => .declarationAndCE

/-- Art. 6(2) fourth subparagraph: number of copies of the declaration or attestation; one copy
    may accompany a batch where a large number of products is delivered to a single user. -/
def copiesRequired (units : Nat) (largeNumberToSingleUser : Bool) : Nat :=
  if largeNumberToSingleUser then min units 1 else units

/-- Art. 6(2): the single-user rule never requires more copies than products. -/
theorem copiesRequired_le (u : Nat) (b : Bool) : copiesRequired u b ≤ u := by
  unfold copiesRequired; split <;> omega

/-- Art. 13(5): a national authorisation without the procedures, for products other than
    components, on a duly justified request, where use is in the interests of protection; it is
    valid on the territory of the authorising Member State only. -/
def nationalDerogation (k : Kind) (justifiedRequest interestsOfProtection : Bool) : Bool :=
  k != .component && justifiedRequest && interestsOfProtection

/-- Art. 14(3): a single declaration lists every Union act requiring one. -/
def declarationWellFormed (listed required : List String) : Bool :=
  required.all listed.contains

/-! ## Marking (Art. 6(6), Art. 16, Annex II point 1.0.5) -/

/-- Art. 16(3): the notified body number to follow the CE marking, if any. -/
def nbNumber (r : Route) (number : String) : Option String :=
  if r.bodyNumber then some number else none

/-- Art. 6(6), Art. 13(3), Art. 16(3), (4), Annex II point 1.0.5: the marking sequence: CE, the
    notified body number, the specific marking of explosion protection, the group and category
    symbols and, for group II, G and/or D. Components bear none of these. -/
def marking (k : Kind) (cat : Option Category) (atm : List Atmosphere) (nb : Option String) :
    List String :=
  match k with
  | .component => []
  | _ =>
    ["CE"] ++ nb.toList ++ ["Ex"] ++
      (match cat with
        | some c => [c.group.symbol, c.symbol] ++
            (if c.group == .II then atm.map Atmosphere.letter else [])
        | none => [])

/-- Art. 16(4): the CE marking comes first for products other than components. -/
theorem marking_starts_with_ce (k : Kind) (hk : k ≠ .component) (cat : Option Category)
    (atm : List Atmosphere) (nb : Option String) : (marking k cat atm nb).head? = some "CE" := by
  cases k <;> simp_all [marking]

/-- Art. 13(3), Art. 6(6): components bear no CE marking and no marking of explosion
    protection. -/
theorem component_unmarked (cat : Option Category) (atm : List Atmosphere) (nb : Option String) :
    marking .component cat atm nb = [] := rfl

/-- Annex II point 1.0.5: G and D are for group II only. -/
theorem groupI_no_letter :
    marking .equipment (some .M1) [.gas, .dust] none = ["CE", "Ex", "I", "M1"] := by decide

/-- Art. 16(1): visibly, legibly and indelibly on the product or its data plate; where not
    possible or not warranted, on the packaging and the accompanying documents. -/
def placementOk (onProductPossible onProductOrPlate onPackaging onDocuments : Bool) : Bool :=
  if onProductPossible then onProductOrPlate else onPackaging && onDocuments

/-- Art. 16(1): the packaging alone is not enough. -/
theorem packaging_alone : placementOk false false true false = false := rfl

/-- Art. 16(2): the CE marking is affixed before (no later than) placing on the market. -/
def affixedInTime (affixed placed : Date) : Bool := decide (affixed ≤ placed)

/-! ## Economic operators (Arts. 6 to 11) -/

/-- Art. 10: an importer or distributor placing a product on the market under its own name or
    trade mark, or modifying it so that compliance may be affected, is a manufacturer (reused
    from `LowVoltage.effectiveRole`). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 10: an importer selling under its own brand is a manufacturer. -/
theorem importer_own_brand : effectiveRole .importer true false = .manufacturer := by decide

/-- Arts. 6(3), 7(2)(a), 8(8), Annex III point 9: the documents kept for the authorities. -/
inductive Document where
  /-- Art. 6(2), (3): technical documentation. -/
  | technicalDocumentation
  /-- Art. 6(3): EU declaration of conformity or, for components, attestation of conformity. -/
  | declarationOrAttestation
  /-- Annex III point 9: EU-type examination certificate. -/
  | typeExaminationCertificate
  deriving DecidableEq, Repr

/-- Art. 6(3) (manufacturer), Art. 7(2)(a) (authorised representative), Art. 8(8) (importer: a
    copy of the declaration or attestation; it only ensures the technical documentation can be
    made available). Distributors keep neither. -/
def keeps : Role → List Document
  | .manufacturer => [.technicalDocumentation, .declarationOrAttestation, .typeExaminationCertificate]
  | .authorisedRepresentative => [.declarationOrAttestation, .technicalDocumentation]
  | .importer => [.declarationOrAttestation]
  | _ => []

/-- Arts. 6(3), 7(2)(a), 8(8): end of the 10-year retention period. -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Art. 6(3): the period is 120 months. -/
theorem retentionEnd_eq (placed : Date) : retentionEnd placed = placed.addMonths 120 := rfl

/-- Arts. 6(3), 7(2)(a), 8(8): the operator `r` must hold `doc` on `today`. -/
def mustKeep (r : Role) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps r) && decide (today ≤ retentionEnd placed)

/-- Art. 6(3): the retention period never ends before placing on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) :
    placed ≤ retentionEnd placed :=
  LowVoltage.placed_le_retentionEnd h

/-- Art. 9: a distributor keeps no documents. -/
theorem distributor_keeps_nothing (d : Document) (p t : Date) :
    mustKeep .distributor d p t = false := by
  simp [mustKeep, keeps]

/-- Art. 11 second paragraph: end of the 10-year period to identify the supplier or the
    customer. -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 11: the operator must still identify the other operator on `today`. -/
def mustIdentify (event today : Date) : Bool := decide (today ≤ identificationEnd event)

/-- Art. 7: tasks a manufacturer might entrust to an authorised representative. -/
inductive Task where
  /-- Art. 6(1): design and manufacture in accordance with Annex II. -/
  | designAndManufacture
  /-- Art. 6(2): drawing up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 7(2)(a): keeping the declaration or attestation and the technical documentation. -/
  | keepDocuments
  /-- Art. 7(2)(b): providing information on a reasoned request. -/
  | provideInformation
  /-- Art. 7(2)(c): cooperating with the authorities. -/
  | cooperate
  /-- Annex III point 10: lodging the application for EU-type examination. -/
  | lodgeApplication
  /-- Annex VIII point 5: CE marking and declaration of conformity. -/
  | ceAndDeclaration
  deriving DecidableEq, Repr

/-- Art. 7(1) second subparagraph: Art. 6(1) and drawing up the technical documentation are
    not part of the mandate. -/
def Task.delegable : Task → Bool
  | .designAndManufacture | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 7(2)(a) to (c): the minimum content of the mandate. -/
def mandateMinimum : List Task := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 7(1), (2): a written mandate, with only delegable tasks, covering the minimum. -/
def mandateValid (written : Bool) (tasks : List Task) : Bool :=
  written && tasks.all Task.delegable && mandateMinimum.all tasks.contains

/-- Art. 7(1): a mandate including the technical documentation is invalid. -/
theorem mandate_no_techdoc (w : Bool) (ts : List Task) :
    mandateValid w (.drawUpTechnicalDocumentation :: ts) = false := by
  simp [mandateValid, Task.delegable]

/-- Art. 8(2): what an importer checks before placing a product on the market. -/
structure ImporterChecks where
  /-- Art. 8(2): the conformity assessment procedure of Art. 13 was carried out. -/
  conformityAssessment : Bool := true
  /-- Art. 8(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 8(2): the product bears the CE marking, where applicable. -/
  ceMarking : Bool := true
  /-- Art. 8(2): the declaration or attestation and the required documents accompany it. -/
  documents : Bool := true
  /-- Art. 8(2) with Art. 6(5): type, batch or serial number. -/
  identification : Bool := true
  /-- Art. 8(2) with Art. 6(6): specific marking of explosion protection. -/
  exMarking : Bool := true
  /-- Art. 8(2) with Art. 6(7): manufacturer's name and address. -/
  manufacturerContact : Bool := true
  /-- Art. 8(2) second subparagraph: the importer believes the product does not conform. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the importer may place the product on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.documents &&
    c.identification && c.exMarking && c.manufacturerContact && !c.believesNonConforming

/-- Art. 9(2): what a distributor checks before making a product available. -/
structure DistributorChecks where
  /-- Art. 9(2): CE marking, where applicable. -/
  ceMarking : Bool := true
  /-- Art. 9(2): the declaration or attestation and the required documents. -/
  documents : Bool := true
  /-- Art. 9(2): instructions and safety information in a language easily understood by
      end-users in the Member State. -/
  instructions : Bool := true
  /-- Art. 9(2) with Art. 6(5) to (7): the manufacturer's markings and contact details. -/
  manufacturerMarkings : Bool := true
  /-- Art. 9(2) with Art. 8(3): the importer's contact details. -/
  importerContact : Bool := true
  /-- Art. 9(2) second subparagraph: the distributor believes the product does not conform. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the distributor may make the product available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.documents && c.instructions && c.manufacturerMarkings && c.importerContact &&
    !c.believesNonConforming

/-- Art. 8(2): a missing Ex marking stops the importer. -/
theorem importer_needs_ex : ({ exMarking := false } : ImporterChecks).mayPlace = false := rfl

/-! ## Notified bodies (Arts. 21 to 31) -/

/-- Art. 21(2) to (11): the requirements for a notified body, as Boolean facts. -/
structure BodyFacts where
  /-- Art. 21(2): established under national law of a Member State with legal personality. -/
  established : Bool := true
  /-- Art. 21(3): third-party body independent of the organisation or product. -/
  thirdParty : Bool := true
  /-- Art. 21(4): not designer, manufacturer, supplier, user etc. of the products assessed. -/
  notInvolved : Bool := true
  /-- Art. 21(5) to (7): integrity, technical competence, personnel and procedures. -/
  competent : Bool := true
  /-- Art. 21(8): impartiality; remuneration not dependent on number or results. -/
  impartial : Bool := true
  /-- Art. 21(9): liability insurance. -/
  insured : Bool := true
  /-- Art. 21(9): liability assumed by the State, or the Member State directly responsible. -/
  stateLiability : Bool := false
  /-- Art. 21(10): professional secrecy. -/
  secrecy : Bool := true
  /-- Art. 21(11): participation in standardisation and coordination activities. -/
  coordination : Bool := true
  deriving DecidableEq, Repr

/-- Art. 21(1): the body meets paragraphs 2 to 11. -/
def BodyFacts.meetsArt21 (b : BodyFacts) : Bool :=
  b.established && b.thirdParty && b.notInvolved && b.competent && b.impartial &&
    (b.insured || b.stateLiability) && b.secrecy && b.coordination

/-- Art. 21(9): State liability replaces insurance. -/
theorem state_replaces_insurance :
    ({ insured := false, stateLiability := true } : BodyFacts).meetsArt21 = true := rfl

/-- Art. 22: conformity with published harmonised standards gives a presumption of meeting
    Art. 21 in so far as they cover it. -/
def presumedArt21 (conformsToStandard referencePublished : Bool) : Bool :=
  conformsToStandard && referencePublished

/-- Art. 23(1), (3): subcontracting requires a subcontractor meeting Art. 21, information of
    the notifying authority and the client's agreement; Art. 23(2): the body stays fully
    responsible. -/
def subcontractingAllowed (meetsArt21 informed clientAgrees : Bool) : Bool :=
  meetsArt21 && informed && clientAgrees

/-- Art. 25(5): the objection period: two weeks with an accreditation certificate, two months
    without. -/
def objectionPeriod (accredited : Bool) : Period := if accredited then .weeks 2 else .months 2

/-- Art. 25(5): end (day number) of the objection period, counted under Regulation 1182/71. -/
def objectionEnd (hol : List Date) (notified : Date) (accredited : Bool) : Nat :=
  periodEnd hol notified (objectionPeriod accredited)

/-- Art. 25(1), (5): the body may act as a notified body on `today`: it meets Art. 21, no
    objection was raised, and the period has run. -/
def mayActAsNotified (hol : List Date) (notified today : Date)
    (meetsArt21 accredited objection : Bool) : Bool :=
  meetsArt21 && !objection && decide (objectionEnd hol notified accredited < today.toDays)

/-- Art. 25(5): an accredited body waits at least two weeks. -/
theorem accredited_waits (hol : List Date) (n : Date) :
    n.toDays + 14 ≤ objectionEnd hol n true := by
  have := lastDay_le_periodEnd hol n (.weeks 2)
  simp only [Period.lastDay] at this
  simp only [objectionEnd, objectionPeriod, ↓reduceIte]
  omega

/-- Art. 25(5): once allowed to act, the body stays allowed later. -/
theorem mayAct_mono (hol : List Date) (n : Date) {t u : Date} (h : t ≤ u) (m a o : Bool)
    (ht : mayActAsNotified hol n t m a o = true) : mayActAsNotified hol n u m a o = true := by
  have h' : t.toDays ≤ u.toDays := h
  simp only [mayActAsNotified, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  exact ⟨ht.1, by omega⟩

/-- Art. 27(1): the notifying authority restricts, suspends or withdraws the notification when
    the body no longer meets Art. 21 or fails its obligations. -/
def notificationMeasureRequired (noLongerMeets failing : Bool) : Bool := noLongerMeets || failing

/-- Art. 27(2): the files are processed by another notified body or kept available. -/
def filesSecured (processedByOther keptAvailable : Bool) : Bool := processedByOther || keptAvailable

/-- Art. 29(3) to (5): the steps of a notified body on its findings. -/
inductive BodyStep where
  /-- Art. 29(3): issue the certificate. -/
  | issue
  /-- Art. 29(3): require corrective measures and not issue a certificate. -/
  | requireCorrectionNoCertificate
  /-- Art. 29(4): require corrective measures, suspend or withdraw if necessary. -/
  | requireCorrection
  /-- Art. 29(5): restrict, suspend or withdraw the certificate. -/
  | restrictSuspendOrWithdraw
  /-- Art. 29(4): nothing to do. -/
  | noAction
  deriving DecidableEq, Repr

/-- Art. 29(3): the initial decision. -/
def initialDecision (requirementsMet : Bool) : BodyStep :=
  if requirementsMet then .issue else .requireCorrectionNoCertificate

/-- Art. 29(4), (5): monitoring after issue. -/
def monitoringSteps (stillComplies correctionEffective : Bool) : List BodyStep :=
  if stillComplies then [.noAction]
  else if correctionEffective then [.requireCorrection]
  else [.requireCorrection, .restrictSuspendOrWithdraw]

/-- Art. 29(3): no certificate is issued without the requirements being met. -/
theorem no_certificate_without_compliance : initialDecision false ≠ .issue := by decide

/-- Art. 31(1): events a notified body reports to its notifying authority. -/
inductive BodyEvent where
  /-- Art. 31(1)(a): refusal, restriction, suspension or withdrawal of a certificate. -/
  | certificateRefusedOrWithdrawn
  /-- Art. 31(1)(b): circumstances affecting the scope or conditions of notification. -/
  | scopeAffected
  /-- Art. 31(1)(c): requests for information from market surveillance authorities. -/
  | surveillanceRequest
  /-- Art. 31(1)(d): activities performed; the flag says whether requested. -/
  | activities (requested : Bool)
  deriving DecidableEq, Repr

/-- Art. 31(1): reporting duty; point (d) only on request. -/
def mustReport : BodyEvent → Bool
  | .activities r => r
  | _ => true

/-! ## Safeguard (Arts. 35 to 39) -/

/-- Art. 35(1), Art. 37(1): the facts of a national evaluation. -/
structure Evaluation where
  /-- Art. 35(1): sufficient reason to believe the product presents a risk to the health or
      safety of persons or to domestic animals or property. -/
  sufficientReason : Bool := true
  /-- Art. 35(1): the product does not comply with the Directive. -/
  nonCompliant : Bool := true
  /-- Art. 37(1): the compliant product nevertheless presents a risk. -/
  compliantButRisk : Bool := false
  /-- Art. 35(2): non-compliance is not restricted to the national territory. -/
  beyondTerritory : Bool := false
  /-- Art. 35(4): the operator took adequate corrective action within the period. -/
  correctedInTime : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 35 and 37: steps of the national procedure. -/
inductive Step where
  /-- Art. 35(1) first subparagraph: evaluation. -/
  | evaluate
  /-- Art. 35(1) second subparagraph: require corrective action, withdrawal or recall. -/
  | requireCorrection
  /-- Art. 35(1) third subparagraph: inform the relevant notified body. -/
  | informNotifiedBody
  /-- Art. 35(2): inform the Commission and the other Member States of the results. -/
  | informResults
  /-- Art. 35(4) first subparagraph: provisional measures. -/
  | provisionalMeasures
  /-- Art. 35(4) second subparagraph: inform the Commission and Member States of them. -/
  | informMeasures
  /-- Art. 37(1): require measures so the compliant product no longer presents the risk. -/
  | requireRiskMeasures
  /-- Art. 37(3): immediately inform the Commission and the other Member States. -/
  | informImmediately
  deriving DecidableEq, Repr

/-- Arts. 35(1), (2), (4) and 37(1), (3): the steps the market surveillance authorities take. -/
def nationalSteps (e : Evaluation) : List Step :=
  if !e.sufficientReason then []
  else if e.nonCompliant then
    [.evaluate, .requireCorrection, .informNotifiedBody] ++
      (if e.beyondTerritory then [.informResults] else []) ++
      (if e.correctedInTime then [] else [.provisionalMeasures, .informMeasures])
  else if e.compliantButRisk then [.evaluate, .requireRiskMeasures, .informImmediately]
  else [.evaluate]

/-- Art. 35(4): provisional measures only after the operator failed to correct in time, and
    only for non-compliant products. -/
theorem provisional_only_after_failure (e : Evaluation)
    (h : Step.provisionalMeasures ∈ nationalSteps e) :
    e.correctedInTime = false ∧ e.nonCompliant = true := by
  revert h
  obtain ⟨a, b, c, d, f⟩ := e
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

/-- Art. 35(1): the notified body is informed whenever non-compliance is found. -/
theorem body_informed (e : Evaluation) (h1 : e.sufficientReason = true)
    (h2 : e.nonCompliant = true) : Step.informNotifiedBody ∈ nationalSteps e := by
  obtain ⟨a, b, c, d, f⟩ := e
  simp only at h1 h2
  subst h1 h2
  cases c <;> cases d <;> cases f <;> decide

/-- Art. 35(7): end (day number) of the three months from receipt of the information, reused
    from `LowVoltage.art19ObjectionEnd`. -/
def art35ObjectionEnd (hol : List Date) (received : Date) : Nat :=
  LowVoltage.art19ObjectionEnd hol received

/-- Art. 35(7): the provisional measure is deemed justified once three months have run without
    objection. -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 35(7): once deemed justified, it stays so later. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u) (o : Bool)
    (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true :=
  LowVoltage.deemedJustified_mono hol r h o ht

/-- Art. 35(5): the cause indicated by the authorities. -/
inductive Cause where
  /-- Art. 35(5)(a): failure to meet requirements on health or safety of persons, domestic
      animals or property. -/
  | failsRequirements
  /-- Art. 35(5)(b): shortcomings in the harmonised standards of Art. 12. -/
  | standardShortcoming
  deriving DecidableEq, Repr

/-- Art. 36(1): the Union safeguard procedure starts on objections or where the Commission
    considers the national measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 36(2), (3): consequences of the Commission's decision. -/
inductive Outcome where
  /-- Art. 36(2): all Member States withdraw the product from their markets. -/
  | allWithdraw
  /-- Art. 36(2), (3): withdrawal and the procedure of Art. 11 of Regulation 1025/2012. -/
  | allWithdrawAndStandardProcedure
  /-- Art. 36(2): the Member State concerned withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 36(2), (3): the outcome of the Union safeguard procedure. -/
def art36Outcome (justified : Bool) (cause : Cause) : Outcome :=
  if !justified then .measureWithdrawn
  else match cause with
    | .standardShortcoming => .allWithdrawAndStandardProcedure
    | .failsRequirements => .allWithdraw

/-- Art. 39(2) to (4): the committee procedures. -/
inductive CommitteeProcedure where
  /-- Art. 39(2): Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 39(3): Art. 5 of Regulation 182/2011. -/
  | examination
  /-- Art. 39(4): Art. 8 with Art. 5 of Regulation 182/2011. -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Art. 39: the implementing acts of the Directive that name a committee procedure. -/
inductive ImplementingAct where
  /-- Art. 28(4): corrective measures for a notified body. -/
  | notifiedBodyCorrection
  /-- Art. 37(4): compliant products presenting a risk. -/
  | compliantRisk
  /-- Art. 38a(4): corrective actions, procedures, labelling and traceability in an emergency. -/
  | emergencyRules
  /-- Art. 38c(2), (3): extension of an emergency authorisation to the Union. -/
  | authorisationExtension
  /-- Art. 38d(3): standards or common specifications for crisis-relevant goods. -/
  | emergencyStandards
  deriving DecidableEq, Repr

/-- Arts. 28(4), 37(4), 38a(4), 38c(2), (3), 38d(3): the procedure; urgency allows immediately
    applicable acts only under Arts. 37(4) and 38c(3). Art. 36(1) names no procedure. -/
def procedureFor (a : ImplementingAct) (urgency : Bool) : CommitteeProcedure :=
  match a with
  | .notifiedBodyCorrection => .advisory
  | .compliantRisk | .authorisationExtension =>
    if urgency then .immediatelyApplicable else .examination
  | .emergencyRules | .emergencyStandards => .examination

/-- Art. 38(1): the facts checked for formal non-compliance. -/
structure FormalFacts where
  /-- Art. 38(1)(b): the CE marking, where required, is affixed. -/
  ceAffixed : Bool := true
  /-- Art. 38(1)(a): it is affixed in line with Art. 30 of Regulation 765/2008 and Art. 16. -/
  ceLawful : Bool := true
  /-- Art. 38(1)(c): the marking of explosion protection, group and category symbols and other
      markings are affixed in line with Annex II point 1.0.5. -/
  exMarking : Bool := true
  /-- Art. 38(1)(d): the notified body number, where required, is affixed in line with
      Art. 16. -/
  nbNumber : Bool := true
  /-- Art. 38(1)(e): the declaration or attestation accompanies the product. -/
  declarationAccompanies : Bool := true
  /-- Art. 38(1)(f): it has been drawn up correctly. -/
  declarationCorrect : Bool := true
  /-- Art. 38(1)(g): the technical documentation is available and complete. -/
  technicalDocumentation : Bool := true
  /-- Art. 38(1)(h): the information of Art. 6(7) or 8(3) is present, true and complete. -/
  contactInformation : Bool := true
  /-- Art. 38(1)(i): other administrative requirements of Arts. 6 and 8 are fulfilled. -/
  otherAdministrative : Bool := true
  deriving DecidableEq, Repr

/-- Art. 38(1)(a) to (i). -/
inductive Finding where
  /-- Point (a). -/
  | ceViolation
  /-- Point (b). -/
  | ceMissing
  /-- Point (c). -/
  | exMarking
  /-- Point (d). -/
  | nbNumber
  /-- Point (e). -/
  | declarationMissing
  /-- Point (f). -/
  | declarationIncorrect
  /-- Point (g). -/
  | technicalDocumentation
  /-- Point (h). -/
  | contactInformation
  /-- Point (i). -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 38(1): the findings made; a missing CE marking is not also an unlawful one. -/
def findings (f : FormalFacts) : List Finding :=
  (if f.ceAffixed then (if f.ceLawful then [] else [.ceViolation]) else [.ceMissing]) ++
  (if f.exMarking then [] else [.exMarking]) ++
  (if f.nbNumber then [] else [.nbNumber]) ++
  (if f.declarationAccompanies then [] else [.declarationMissing]) ++
  (if f.declarationCorrect then [] else [.declarationIncorrect]) ++
  (if f.technicalDocumentation then [] else [.technicalDocumentation]) ++
  (if f.contactInformation then [] else [.contactInformation]) ++
  (if f.otherAdministrative then [] else [.otherAdministrative])

/-- Art. 38(2): where the non-compliance persists, the Member State restricts or prohibits the
    product or ensures its recall or withdrawal. -/
def mustRestrict (f : FormalFacts) (persists : Bool) : Bool := persists && !(findings f).isEmpty

/-- Art. 38(1): a fully compliant product gives no finding. -/
theorem no_findings : findings {} = [] := rfl

/-! ## Emergency procedures (Arts. 38a to 38e) -/

/-- Art. 38a(1) to (3) first subparagraph: the emergency procedures apply only with an
    implementing act under Art. 28 of Regulation (EU) 2024/2747, to products designated as
    crisis-relevant goods, during the internal market emergency mode. -/
def emergencyApplies (implementingAct crisisRelevant emergencyActive : Bool) : Bool :=
  implementingAct && crisisRelevant && emergencyActive

/-- Art. 38a(3) second subparagraph: Art. 38c(7) also applies after the emergency mode. -/
def art38c7Applies (authorised : Bool) : Bool := authorised

/-- Art. 38b(1), (2): applications for routes with an assessment by a notified body are
    processed as a matter of priority. -/
def prioritised (listed : Bool) (r : Route) : Bool := listed && r.bodyAssesses

/-- Art. 38b(1): category 3 internal production control is never prioritised. -/
theorem internalControl_not_prioritised (l : Bool) : prioritised l .internalControl = false := by
  cases l <;> rfl

/-- Art. 38c(1): a Member State may authorise a listed product for which a route requiring a
    notified body was not carried out, on a duly justified request, compliance with Annex II
    having been demonstrated. -/
def derogationAvailable (listed justifiedRequest complianceDemonstrated : Bool) (r : Route) :
    Bool :=
  listed && justifiedRequest && complianceDemonstrated && r.bodyAssesses

/-- Art. 38c: an emergency authorisation. -/
structure Authorisation where
  /-- Art. 38c(1): the authorising Member State. -/
  grantedBy : String
  /-- Art. 38c(4): Member States that recognised it. -/
  recognisedBy : List String := []
  /-- Art. 38c(2), (3): extended to the Union by implementing act. -/
  unionExtension : Bool := false
  /-- Art. 38c(6)(c): end date of validity. -/
  endDate : Date
  deriving DecidableEq, Repr

/-- Art. 38c(2), (4): where the authorisation is valid. -/
def Authorisation.validIn (a : Authorisation) (ms : String) : Bool :=
  a.unionExtension || a.grantedBy == ms || a.recognisedBy.contains ms

/-- Art. 38c(4): without an extension, it is not valid in a Member State that neither granted
    nor recognised it. -/
theorem validIn_without_extension (a : Authorisation) (ms : String) (h1 : a.unionExtension = false)
    (h2 : (a.grantedBy == ms) = false) (h3 : a.recognisedBy.contains ms = false) :
    a.validIn ms = false := by
  unfold Authorisation.validIn
  rw [h1, h2, h3]
  rfl

/-- Art. 38c(6)(c): the end date cannot go beyond the last day of the emergency mode. -/
def Authorisation.endOk (a : Authorisation) (emergencyLastDay : Date) : Bool :=
  decide (a.endDate ≤ emergencyLastDay)

/-- Art. 38c(6)(c): a lawful authorisation ends within the emergency mode. -/
theorem endOk_spec (a : Authorisation) (l : Date) (h : a.endOk l = true) : a.endDate ≤ l :=
  of_decide_eq_true h

/-- Art. 6(2), Art. 13(3), Art. 38c(7): the CE marking is required for products other than
    components, except those placed on the market under an emergency authorisation. -/
def ceRequired (k : Kind) (crisisAuthorised : Bool) : Bool :=
  k != .component && !crisisAuthorised

/-- Art. 38c(7): an emergency-authorised product never bears the CE marking. -/
theorem no_ce_crisis (k : Kind) : ceRequired k true = false := by
  cases k <;> rfl

/-- Art. 38d(1): the Commission may list standards or set common specifications for
    crisis-relevant goods where no harmonised standard is published or expected, or the
    emergency significantly restricts the use of published ones. -/
def emergencyStandardsPossible (crisisRelevant noHarmonised severeDisruption : Bool) : Bool :=
  crisisRelevant && (noHarmonised || severeDisruption)

/-- Art. 38d(5): manufacturers may rely on the emergency presumption on `day` only up to the
    last day of the emergency mode. -/
def emergencyPresumption (day emergencyLastDay : Date) : Bool := decide (day ≤ emergencyLastDay)

/-- Art. 38d(5): the presumption is gone from the day following expiry or deactivation. -/
theorem presumption_ends (d : Date) : emergencyPresumption (d.addDays 1) d = false := by
  have h1 := (Date.ofDays_spec (d.toDays + 1)).2
  simp only [emergencyPresumption, decide_eq_false_iff_not]
  intro h
  change (Date.ofDays (d.toDays + 1)).toDays ≤ d.toDays at h
  omega

/-- Art. 38d(6): products placed on the market in conformity with the emergency standards stay
    deemed in conformity after the emergency, unless there is sufficient reason to believe they
    present a risk. -/
def deemedConformingAfter (placed emergencyLastDay : Date) (conforms risk : Bool) : Bool :=
  conforms && !risk && decide (placed ≤ emergencyLastDay)

/-- Art. 38e(1): market surveillance is prioritised for listed products. -/
def surveillancePriority (listed emergencyActive : Bool) : Bool := listed && emergencyActive

end EuLaw.InternalMarket.ATEX
