import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.Standardisation

/-!
# Directive 2014/33/EU: lifts and safety components for lifts

Directive 2014/33/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to lifts and safety components for lifts
(recast), OJ L 96, 29.3.2014, p. 251, ELI <http://data.europa.eu/eli/dir/2014/33/oj>, CELEX
32014L0033 (the Lifts Directive).

Version used: the consolidated text 02014L0033-20260530, retrieved from CELLAR on 11 December
2026. It includes the only amending act recorded by CELLAR, Directive (EU) 2024/2749 of
9 October 2024 (M1, OJ L, 2024/2749, 8.11.2024), which added the definitions of Art. 2(22) and
(23) and the emergency procedures of Chapter Va (Arts. 41a to 41e) linked to the Internal Market
Emergency and Resilience Act, Regulation (EU) 2024/2747. The transposition and application
dates of Directive 2024/2749 itself were not read in this run and are not modelled.

Pending proposals were not checked against their text; none is modelled.

The Directive follows the New Legislative Framework, like the Low Voltage Directive 2014/35/EU:
the shared parts are reused from `EuLaw.InternalMarket.LowVoltage` (10-year retention,
identification of suppliers, the three-month deemed-justified rule, the emergency conditions and
presumptions), `EuLaw.InternalMarket.Accreditation` (roles and Art. 30 of Regulation (EC)
No 765/2008 on the CE marking) and `EuLaw.InternalMarket.Standardisation` (the kinds of standard
of Regulation (EU) No 1025/2012).

## Modelled

* Scope (Art. 1) and the definition of a lift (Art. 2(1)): the transport of persons, persons and
  goods, or goods alone with an accessible carrier and controls within reach; the speed threshold
  of 0.15 m/s and the ten other exclusions of Art. 1(2); specific Union law covering the risks
  (Art. 1(3)); the safety components listed in Annex III.
* Free movement (Art. 3(2), (3)).
* Economic operators (Arts. 7 to 13): who handles lifts and who handles safety components
  (Art. 2(6) to (10)), retention of documents, the authorised representative's mandate, the
  checks of importers and distributors, corrective action, requalification as manufacturer,
  identification of suppliers and customers.
* Presumption of conformity (Art. 14), reusing the kinds of standard of Regulation 1025/2012.
* Conformity assessment: the three procedures for safety components (Art. 15) and the eight for
  lifts (Art. 16(1)), with the Annexes and modules involved (Annexes IV to XII); the
  availability of each lift procedure and the proof that every lift in scope has at least one
  (`unitVerification_mem`, `choice_nonempty`); the documents to the installer (Art. 16(2)); the
  declarant (Art. 17(4)); the CE marking and the notified body number (Arts. 18, 19); the
  three-level specimen of Annex IV, Part B, point 2(d); the static test at 1.25 times the rated
  load of Annex V, point 3.3(c); the 15-year retention by notified bodies (Annex IV, Part A,
  point 5, Part B, point 6, Annex VII, point 7, Annex XI, point 6).
* Safeguard procedure (Arts. 38 to 41): measures required from operators and provisional
  measures for lifts and for safety components, the three-month deemed-justified rule, the Union
  safeguard procedure, formal non-compliance.
* Emergency procedures (Arts. 41a to 41d): the cumulative conditions, prioritisation of
  conformity assessment, the national authorisation and its territorial validity, its end date
  and the absence of CE marking, alternative standards and common specifications.
* Dates: transitional provisions (Art. 44), transposition and application (Art. 45(1)), repeal
  of Directive 95/16/EC (Art. 47), entry into force and early application (Art. 48).

Not modelled: the essential health and safety requirements of Annex I (only referred to as a
Boolean), Art. 4, 5 and 6, the content of the EU declaration of conformity (Annex II), the
notification and operation of notified bodies (Arts. 20 to 36), market surveillance by
reference (Art. 37), compliant products presenting a risk (Art. 40, beyond the measures of
Art. 38), the market surveillance prioritisation of Art. 41e, the committee procedure (Art. 42),
penalties (Art. 43), review (Art. 46), addressees (Art. 49), the detailed content of the
quality systems, audits and technical documentation of Annexes IV to XII, and the correlation
tables (Annexes XIII and XIV). CELLAR links no judgment of the Court of Justice to the
Directive; none is relied on.

## Checked figures and rules

* Art. 1(1): persons; persons and goods; goods alone only if the carrier is accessible (a person
  may enter it without difficulty) and the controls are inside the carrier or within reach of a
  person inside it; safety components listed in Annex III for use in those lifts.
* Art. 1(2): eleven exclusions, (a) lifting appliances whose speed is not greater than 0,15 m/s,
  (b) construction site hoists, (c) cableways including funicular railways, (d) lifts specially
  designed and constructed for military or police purposes, (e) lifting appliances from which
  work can be carried out, (f) mine winding gear, (g) lifting appliances for lifting performers
  during artistic performances, (h) lifting appliances fitted in means of transport, (i) lifting
  appliances connected to machinery and intended exclusively for access to workstations, (j)
  rack and pinion trains, (k) escalators and mechanical walkways.
* Art. 1(3): specific Union law covering the risks wholly or partly displaces the Directive "in
  the case of such lifts ... and such risks".
* Art. 2(1): rigid guides inclined at more than 15 degrees to the horizontal, or a fixed course
  even without rigid guides.
* Art. 2(6) to (10): the installer places lifts on the market; manufacturers, importers and
  distributors are defined by reference to safety components only.
* Arts. 7(3), 8(3), 9(2)(a), 10(8): 10 years after placing on the market.
* Art. 7(8): the installer brings the lift into conformity; Arts. 8(8), 10(7): manufacturers and
  importers also withdraw or recall; Art. 11(4): distributors "make sure" the measures are taken.
* Art. 9(1): Art. 7(1) or 8(1) and drawing up the technical documentation are not part of the
  mandate; Art. 9(2)(a) to (c): minimum tasks.
* Art. 10(2): conformity assessment under Art. 15, technical documentation, CE marking,
  declaration and documents, Art. 8(5) and (6); Art. 11(2): CE marking, declaration, documents,
  instructions of Annex I point 6.1 in a language easily understood, Art. 8(5), (6), 10(3).
* Art. 12: own name or trade mark, or modification that may affect compliance.
* Art. 13: 10 years after being supplied and 10 years after supplying.
* Art. 14: harmonised standards whose references are published in the Official Journal.
* Art. 15: (a) Annex IV Part A plus Annex IX; (b) Annex IV Part A plus Annex VI; (c) Annex VII.
* Art. 16(1): (a) model lift with Annex IV Part B, then Annex V, X or XII; (b) quality system
  approved under Annex XI, then Annex V, X or XII; (c) Annex VIII; (d) Annex XI.
* Annex titles: IV module B, V final inspection (no module letter), VI module E, VII module H,
  VIII module G, IX module C 2, X module E, XI module H1, XII module D.
* Annex III: six points, point 4 with energy-accumulating buffers (non-linear, or with damping
  of the return movement) and energy-dissipating buffers; point 5 only where the jack devices are
  used as devices to prevent falls; point 6 only for safety circuits containing electronic
  components.
* Art. 19(3): notified body number on lifts for Annexes V, VIII, X, XI, XII; Art. 19(4): on safety
  components for Annexes VI, VII, IX.
* Annex IV, Part B, point 2(d): the specimen lift serves at least three levels; Annex V,
  point 3.3(c): static test with 1,25 times the rated load; Annex IV, Part A, point 5 and Part B,
  point 6: the notified body keeps the certificate for 15 years from issue.
* Art. 38(1), (4): for a lift, corrective action by the installer, then restriction, prohibition
  or recall; for a safety component, also withdrawal. Art. 38(7): three months.
* Art. 39(2): justified measure, all Member States restrict or prohibit or recall the lift, or
  withdraw the safety component; unjustified, the measure is withdrawn; Art. 39(3): Art. 11 of
  Regulation 1025/2012 for shortcomings in harmonised standards.
* Art. 41(1)(a) to (i): nine formal findings; Art. 41(2): measures where non-compliance persists.
* Art. 41a(1) to (3): implementing act under Art. 28 of Regulation 2024/2747, designation as
  crisis-relevant goods, emergency mode, cumulatively; Art. 41c(8) also after the mode.
* Art. 41b(1): procedures requiring the mandatory involvement of a notified body.
* Art. 41c(5): validity in the authorising Member State and those recognising it until a Union
  implementing act; Art. 41c(7)(c): end date not beyond the last day of the emergency mode;
  Art. 41c(8): no CE marking.
* Art. 41d(1), (5), (6): as Art. 22b of Directive 2014/35/EU.
* Art. 44: lifts and safety components under Directive 95/16/EC placed on the market before
  20 April 2016. Art. 45(1): transposition by 19 April 2016, application from 20 April 2016.
  Art. 47: repeal of Directive 95/16/EC with effect from 20 April 2016. Art. 48: entry into force
  on the twentieth day following publication (29 March 2014, so 18 April 2014); the provisions
  listed in its second paragraph apply from 19 April 2016.

## Assumptions

* Art. 2(1): "serving specific levels" is read as qualifying both limbs of the definition. The
  angle is in tenths of a degree and "more than 15 degrees" is strict.
* Art. 1(2)(a): the speed is the rated speed of the carrier, in millimetres per second; 0,15 m/s
  (150 mm/s) itself is excluded ("not greater than").
* Art. 1(3): "partly covered" is modelled as the Directive applying to the remaining risks only
  (`coveredForOtherRisks`); which risks are covered is not modelled.
* Art. 1(1) second subparagraph: a safety component is within scope when it is listed in
  Annex III and intended for use in lifts within the first subparagraph (a Boolean input).
* Art. 16(1)(c), (d): unit verification and full quality assurance plus design examination are
  always open to the installer (they do not presuppose a prior certificate), whereas points (a)
  and (b) presuppose an EU-type examined model lift or an approved Annex XI quality system.
  Art. 15 procedures are all open to the manufacturer since each includes its own examination.
* Arts. 18 and 19(5): for Art. 30 of Regulation 765/2008, the installer stands in the place of
  the manufacturer (`Operator.toRole`), since Art. 2(21) has the installer indicate conformity of
  the lift by the CE marking.
* Art. 38(7): the three months are counted under Regulation 1182/71 from receipt, as for
  Art. 19(7) of Directive 2014/35/EU (reused).
* Art. 37 and the fifth subparagraph of Art. 38(1) refer to provisions of Regulation 765/2008
  that Regulation 2019/1020 deleted with effect from 16 July 2021 (see
  `EuLaw.InternalMarket.Accreditation`); the replacement references are not modelled.
* Art. 41c(5): recognition by another Member State is a list of Member State numbers; a Union
  implementing act under Art. 41c(3) or (4) extends validity to every Member State.
-/

namespace EuLaw.InternalMarket.Lifts

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 44, 45, 47, 48) -/

/-- Art. 48: publication in the Official Journal, OJ L 96, 29.3.2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 48 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 48: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 45(1) first subparagraph: transposition deadline. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 48 second paragraph: early application of Art. 1, Art. 2(1) to (4), Arts. 3 to 6, 15,
    16, Art. 19(1) to (4), Art. 44 and the listed parts of the Annexes. -/
def earlyApplication : Date := ⟨2016, 4, 19⟩

/-- Art. 45(1) second subparagraph: application of the transposing measures. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 47: repeal of Directive 95/16/EC. -/
def repealOf95_16 : Date := ⟨2016, 4, 20⟩

/-- Arts. 45, 47, 48: the dates are in order, and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ earlyApplication < application ∧
      repealOf95_16 = application := by decide

/-- Art. 44 first paragraph: a lift may be put into service, or a safety component made
    available, if it complies with this Directive, or if it complies with Directive 95/16/EC and
    was placed on the market before 20 April 2016. -/
def mayBePutIntoService (placed : Date) (complies2014 complies95_16 : Bool) : Bool :=
  complies2014 || (complies95_16 && decide (placed < application))

/-- Art. 44: a lift placed on 20 April 2016 under Directive 95/16/EC only is not protected; one
    placed the day before is. -/
theorem art44_cutoff :
    mayBePutIntoService application false true = false ∧
      mayBePutIntoService ⟨2016, 4, 19⟩ false true = true := by decide

/-- Art. 44 second paragraph: certificates and decisions of notified bodies under Directive
    95/16/EC remain valid. -/
def oldCertificateValid (issuedUnder95_16 : Bool) : Bool := issuedUnder95_16

/-! ## Scope (Arts. 1 and 2(1)) -/

/-- Art. 1(1)(a) to (c): what the lift is intended to transport. -/
inductive Transport where
  /-- Art. 1(1)(a). -/
  | persons
  /-- Art. 1(1)(b). -/
  | personsAndGoods
  /-- Art. 1(1)(c). -/
  | goodsOnly
  deriving DecidableEq, Repr

/-- Art. 1(2)(b) to (k): the excluded appliances other than the speed exclusion of point (a). -/
inductive Exclusion where
  /-- Art. 1(2)(b). -/
  | constructionSiteHoist
  /-- Art. 1(2)(c), including funicular railways. -/
  | cableway
  /-- Art. 1(2)(d): specially designed and constructed for military or police purposes. -/
  | militaryOrPolice
  /-- Art. 1(2)(e): lifting appliances from which work can be carried out. -/
  | workPlatform
  /-- Art. 1(2)(f). -/
  | mineWindingGear
  /-- Art. 1(2)(g): lifting performers during artistic performances. -/
  | theatreElevator
  /-- Art. 1(2)(h): fitted in means of transport. -/
  | inMeansOfTransport
  /-- Art. 1(2)(i): connected to machinery, exclusively for access to workstations. -/
  | machineryAccess
  /-- Art. 1(2)(j). -/
  | rackAndPinionTrain
  /-- Art. 1(2)(k). -/
  | escalatorOrWalkway
  deriving DecidableEq, Repr

/-- Art. 1(2)(b) to (k): the ten listed appliances. -/
def allExclusions : List Exclusion :=
  [.constructionSiteHoist, .cableway, .militaryOrPolice, .workPlatform, .mineWindingGear,
    .theatreElevator, .inMeansOfTransport, .machineryAccess, .rackAndPinionTrain,
    .escalatorOrWalkway]

/-- Art. 1(2): with the speed exclusion of point (a), eleven exclusions. -/
theorem allExclusions_complete (e : Exclusion) : e ∈ allExclusions ∧ allExclusions.length = 10 := by
  cases e <;> decide

/-- Art. 1(3): coverage of the risks by specific Union law. -/
inductive SpecificLaw where
  /-- No specific Union law covers the risks. -/
  | notCovered
  /-- The risks are partly covered. -/
  | partly
  /-- The risks are wholly covered. -/
  | wholly
  deriving DecidableEq, Repr

/-- Arts. 1 and 2(1): the facts of a lifting appliance. -/
structure Appliance where
  /-- Art. 2(1): serves specific levels. -/
  servesSpecificLevels : Bool := true
  /-- Art. 2(1): the carrier moves along rigid guides. -/
  rigidGuides : Bool := true
  /-- Art. 2(1): inclination of the guides to the horizontal, in tenths of a degree. -/
  guideAngleTenthDeg : Nat := 900
  /-- Art. 2(1): moves along a fixed course without rigid guides. -/
  fixedCourse : Bool := false
  /-- Art. 1(1): permanently serves buildings and constructions. -/
  permanentlyServesBuilding : Bool := true
  /-- Art. 1(1)(a) to (c). -/
  transport : Transport := .persons
  /-- Art. 1(1)(c): a person may enter the carrier without difficulty. -/
  carrierAccessible : Bool := true
  /-- Art. 1(1)(c): controls inside the carrier or within reach of a person inside. -/
  controlsWithinReach : Bool := true
  /-- Art. 1(2)(a): rated speed in millimetres per second. -/
  speedMmS : Nat := 1000
  /-- Art. 1(2)(b) to (k). -/
  exclusion : Option Exclusion := none
  /-- Art. 1(3). -/
  specificLaw : SpecificLaw := .notCovered
  deriving DecidableEq, Repr

/-- Art. 2(1): a lift is a lifting appliance serving specific levels whose carrier moves along
    rigid guides inclined at more than 15 degrees, or which moves along a fixed course. -/
def Appliance.isLift (a : Appliance) : Bool :=
  a.servesSpecificLevels && ((a.rigidGuides && decide (150 < a.guideAngleTenthDeg)) || a.fixedCourse)

/-- Art. 1(1)(a) to (c): the purpose condition. -/
def Appliance.purposeCovered (a : Appliance) : Bool :=
  match a.transport with
  | .persons | .personsAndGoods => true
  | .goodsOnly => a.carrierAccessible && a.controlsWithinReach

/-- Art. 1(1): a lift permanently serving buildings and constructions, for a covered purpose. -/
def Appliance.covers (a : Appliance) : Bool :=
  a.isLift && a.permanentlyServesBuilding && a.purposeCovered

/-- Art. 1(2): excluded, by speed (point (a)) or by kind (points (b) to (k)). -/
def Appliance.excluded (a : Appliance) : Bool :=
  decide (a.speedMmS ≤ 150) || a.exclusion.isSome

/-- Art. 1: the result of the scope test. -/
inductive Scope where
  /-- The Directive applies. -/
  | covered
  /-- Art. 1(3): the Directive applies only to the risks not covered by specific Union law. -/
  | coveredForOtherRisks
  /-- The Directive does not apply. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 1(1) to (3): scope for lifts. -/
def liftScope (a : Appliance) : Scope :=
  if a.covers && !a.excluded then
    match a.specificLaw with
    | .notCovered => .covered
    | .partly => .coveredForOtherRisks
    | .wholly => .outside
  else .outside

/-- Art. 1: the lift is within the Directive, at least for some risks. -/
def inScope (a : Appliance) : Bool := liftScope a != .outside

/-- Art. 1(2): any listed exclusion takes the appliance out, whatever its other features. -/
theorem exclusion_overrides (a : Appliance) (e : Exclusion) (h : a.exclusion = some e) :
    liftScope a = .outside := by
  have hx : a.excluded = true := by simp [Appliance.excluded, h]
  simp [liftScope, hx]

/-- Art. 1(2)(a): 0,15 m/s is excluded, 0,151 m/s is not. -/
theorem speed_boundary :
    liftScope { speedMmS := 150 } = .outside ∧ liftScope { speedMmS := 151 } = .covered := by
  decide

/-- Art. 2(1): guides inclined at exactly 15 degrees do not make a lift, 15.1 degrees do; a fixed
    course without rigid guides is enough. -/
theorem angle_boundary :
    liftScope { guideAngleTenthDeg := 150 } = .outside ∧
      liftScope { guideAngleTenthDeg := 151 } = .covered ∧
      liftScope { rigidGuides := false, fixedCourse := true } = .covered := by decide

/-- Art. 1(1)(c) counterexample: a goods-only lift is covered only if a person can enter the
    carrier and reach the controls; a dumbwaiter is outside. -/
theorem goods_only_needs_access :
    liftScope { transport := .goodsOnly } = .covered ∧
      liftScope { transport := .goodsOnly, carrierAccessible := false } = .outside ∧
      liftScope { transport := .goodsOnly, controlsWithinReach := false } = .outside := by decide

/-- Art. 1(3): partial coverage keeps the Directive for the other risks; full coverage ends it. -/
theorem specific_law :
    liftScope { specificLaw := .partly } = .coveredForOtherRisks ∧
      liftScope { specificLaw := .wholly } = .outside := by decide

/-- Art. 1(1): a lift in scope is a lift within Art. 2(1) and is not excluded. -/
theorem inScope_spec (a : Appliance) (h : inScope a = true) :
    a.isLift = true ∧ a.excluded = false := by
  unfold inScope liftScope at h
  by_cases hc : (a.covers && !a.excluded) = true
  · simp only [Appliance.covers, Bool.and_eq_true, Bool.not_eq_true'] at hc
    exact ⟨hc.1.1.1, hc.2⟩
  · simp [hc] at h

/-- Annex III, point 4: buffers. -/
inductive Buffer where
  /-- Point 4(a): energy-accumulating, with or without the features of (i) and (ii). -/
  | accumulating (nonLinear returnDamped : Bool)
  /-- Point 4(b): energy-dissipating. -/
  | dissipating
  deriving DecidableEq, Repr

/-- Annex III: kinds of lift component. -/
inductive Component where
  /-- Point 1: devices for locking landing doors. -/
  | landingDoorLock
  /-- Point 2: devices to prevent falls (Annex I, point 3.2). -/
  | fallPrevention
  /-- Point 3: overspeed limitation devices. -/
  | overspeedLimiter
  /-- Point 4: buffers. -/
  | buffer (b : Buffer)
  /-- Point 5: safety devices fitted to jacks of hydraulic power circuits; `preventFalls`:
      used as devices to prevent falls. -/
  | hydraulicJackDevice (preventFalls : Bool)
  /-- Point 6: electric safety devices in the form of safety circuits; `electronic`: containing
      electronic components. -/
  | electricSafetyCircuit (electronic : Bool)
  /-- Any other component. -/
  | other
  deriving DecidableEq, Repr

/-- Annex III: the point listing the component, if any. -/
def Component.annexIIIPoint : Component → Option Nat
  | .landingDoorLock => some 1
  | .fallPrevention => some 2
  | .overspeedLimiter => some 3
  | .buffer (.accumulating nonLinear returnDamped) =>
    if nonLinear || returnDamped then some 4 else none
  | .buffer .dissipating => some 4
  | .hydraulicJackDevice preventFalls => if preventFalls then some 5 else none
  | .electricSafetyCircuit electronic => if electronic then some 6 else none
  | .other => none

/-- Art. 1(1) second subparagraph: a safety component listed in Annex III, for use in lifts
    within the Directive. -/
def componentInScope (c : Component) (forCoveredLifts : Bool) : Bool :=
  c.annexIIIPoint.isSome && forCoveredLifts

/-- Annex III: one witness for each entry. -/
def annexIIIList : List Component :=
  [.landingDoorLock, .fallPrevention, .overspeedLimiter, .buffer (.accumulating true false),
    .buffer (.accumulating false true), .buffer .dissipating, .hydraulicJackDevice true,
    .electricSafetyCircuit true]

/-- Annex III: the witnesses cover the six points. -/
theorem annexIII_points :
    (annexIIIList.filterMap Component.annexIIIPoint).eraseDups = [1, 2, 3, 4, 5, 6] := by decide

/-- Annex III, point 4(a) counterexample: a linear energy-accumulating buffer without damping of
    the return movement is not a safety component; nor are a jack device not used to prevent
    falls (point 5) and a safety circuit without electronic components (point 6). -/
theorem annexIII_counterexamples :
    componentInScope (.buffer (.accumulating false false)) true = false ∧
      componentInScope (.hydraulicJackDevice false) true = false ∧
      componentInScope (.electricSafetyCircuit false) true = false := by decide

/-! ## Free movement (Art. 3) -/

/-- Art. 3(2): a non-conforming lift or component may be shown at a trade fair, exhibition or
    demonstration if a visible sign clearly indicates the non-conformity. -/
def mayBeShown (conforms visibleSign : Bool) : Bool := conforms || visibleSign

/-- Art. 3(3): national requirements protecting persons when lifts are put into service or used
    are allowed, unless they mean modifying the lifts in a way not specified in the Directive. -/
def nationalUseRequirementAllowed (requiresUnspecifiedModification : Bool) : Bool :=
  !requiresUnspecifiedModification

/-! ## Economic operators (Arts. 7 to 13) -/

/-- Art. 2(6) to (11): the economic operators. -/
inductive Operator where
  /-- Art. 2(6): designs, manufactures, installs and places the lift on the market. -/
  | installer
  /-- Art. 2(7): manufactures a safety component and markets it under its name or trade mark. -/
  | manufacturer
  /-- Art. 2(8): established in the Union, mandated by an installer or a manufacturer. -/
  | authorisedRepresentative
  /-- Art. 2(9): places a safety component from a third country on the Union market. -/
  | importer
  /-- Art. 2(10): makes a safety component available, other than the manufacturer or importer. -/
  | distributor
  deriving DecidableEq, Repr

/-- Art. 1(1): the two kinds of product. -/
inductive Product where
  /-- A lift. -/
  | lift
  /-- A safety component for lifts. -/
  | component
  deriving DecidableEq, Repr

/-- Art. 2(6) to (10): the products each operator deals with. Lifts are placed on the market by
    installers only; there are no importers or distributors of lifts. -/
def Operator.handles : Operator → Product → Bool
  | .installer, .lift => true
  | .authorisedRepresentative, _ => true
  | .manufacturer, .component | .importer, .component | .distributor, .component => true
  | _, _ => false

/-- Art. 2(9), (10): importers and distributors only deal with safety components. -/
theorem no_importer_of_lifts :
    Operator.handles .importer .lift = false ∧ Operator.handles .distributor .lift = false := by
  decide

/-- Arts. 18, 19(5): the role under Art. 30 of Regulation 765/2008; the installer takes the
    place of the manufacturer (see Assumptions). -/
def Operator.toRole : Operator → Accreditation.Role
  | .installer | .manufacturer => .manufacturer
  | .authorisedRepresentative => .authorisedRepresentative
  | .importer => .importer
  | .distributor => .distributor

/-- Art. 12: an importer or distributor placing a safety component on the market under its own
    name or trade mark, or modifying it so that compliance may be affected, is a manufacturer. -/
def effectiveOperator (o : Operator) (ownNameOrMark modifiesAffectingCompliance : Bool) :
    Operator :=
  match o with
  | .importer | .distributor =>
    if ownNameOrMark || modifiesAffectingCompliance then .manufacturer else o
  | _ => o

/-- Art. 12: the same rule as Art. 10 of Directive 2014/35/EU, reused from
    `EuLaw.InternalMarket.LowVoltage`. -/
theorem effectiveOperator_as_lvd (o : Operator) (a b : Bool) :
    (effectiveOperator o a b).toRole = LowVoltage.effectiveRole o.toRole a b := by
  cases o <;> cases a <;> cases b <;> decide

/-- Arts. 7(3), 8(3), 9(2)(a), 10(8): the documents kept for the authorities. -/
inductive Document where
  /-- Art. 7(2), 8(2): technical documentation. -/
  | technicalDocumentation
  /-- Art. 17: EU declaration of conformity. -/
  | declaration
  /-- Arts. 7(3), 8(3): approval decisions, where applicable. -/
  | approvalDecisions
  deriving DecidableEq, Repr

/-- Art. 7(3) (installer), Art. 8(3) (manufacturer), Art. 9(2)(a) (authorised representative),
    Art. 10(8) (importer: copies of the declaration and approval decisions; it only ensures that
    the technical documentation can be made available). Distributors keep none. -/
def keeps : Operator → List Document
  | .installer | .manufacturer | .authorisedRepresentative =>
    [.technicalDocumentation, .declaration, .approvalDecisions]
  | .importer => [.declaration, .approvalDecisions]
  | .distributor => []

/-- Arts. 7(3), 8(3), 9(2)(a), 10(8): `o` must hold `doc` on `today`; the 10-year period is
    `LowVoltage.retentionEnd`. -/
def mustKeep (o : Operator) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps o) && decide (today ≤ LowVoltage.retentionEnd placed)

/-- Art. 10(8): the importer keeps the declaration but not the technical documentation. -/
theorem importer_keeps :
    Document.declaration ∈ keeps .importer ∧ Document.technicalDocumentation ∉ keeps .importer := by
  decide

/-- Annex IV, Part A, point 5, Part B, point 6, Annex VII, point 7, Annex XI, point 6: the
    notified body keeps certificates and approval decisions for 15 years from issue. -/
def notifiedBodyRetentionEnd (issued : Date) : Date := issued.addMonths 180

/-- Annex IV: the notified body's period never ends before issue. -/
theorem issued_le_notifiedBodyRetentionEnd {d : Date} (h : d.Valid) :
    d ≤ notifiedBodyRetentionEnd d :=
  Date.toDays_le_addMonths h 180

/-- Annex IV, Part B, points 6 and 11: for a certificate issued on the day the lift is placed on
    the market, the notified body keeps it five years longer than the installer. -/
theorem retention_example :
    notifiedBodyRetentionEnd ⟨2020, 1, 15⟩ = ⟨2035, 1, 15⟩ ∧
      LowVoltage.retentionEnd ⟨2020, 1, 15⟩ = ⟨2030, 1, 15⟩ := by decide

/-- Arts. 7 to 9: the tasks of installers and manufacturers, for the mandate of Art. 9. -/
inductive Task where
  /-- Art. 7(1), 8(1): design and manufacture in accordance with the requirements. -/
  | designAndManufacture
  /-- Art. 7(2), 8(2): drawing up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 7(2), 8(2): carrying out the conformity assessment. -/
  | conformityAssessment
  /-- Art. 9(2)(a): keeping the documents for 10 years. -/
  | keepDocuments
  /-- Art. 9(2)(b): providing information on reasoned request. -/
  | provideInformation
  /-- Art. 9(2)(c): cooperating with the authorities. -/
  | cooperate
  deriving DecidableEq, Repr

/-- Art. 9(1) second subparagraph: the tasks that may form part of the mandate. -/
def Task.delegable : Task → Bool
  | .designAndManufacture | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 9(2)(a) to (c): the tasks the mandate must at least allow. -/
def mandateMinimum : List Task := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 9(1), (2): a written mandate with only delegable tasks and at least the minimum. -/
def mandateValid (written : Bool) (tasks : List Task) : Bool :=
  written && tasks.all Task.delegable && mandateMinimum.all (· ∈ tasks)

/-- Art. 9: the minimum mandate is valid; adding the technical documentation makes it invalid. -/
theorem mandate_examples :
    mandateValid true mandateMinimum = true ∧
      mandateValid true (.drawUpTechnicalDocumentation :: mandateMinimum) = false ∧
      mandateValid false mandateMinimum = false := by decide

/-- Art. 10(2): what the importer checks before placing a safety component on the market. -/
structure ImporterChecks where
  /-- Art. 10(2): the manufacturer carried out the Art. 15 procedure. -/
  conformityAssessment : Bool := true
  /-- Art. 10(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 10(2): the component bears the CE marking. -/
  ceMarking : Bool := true
  /-- Art. 10(2): accompanied by the declaration and the required documents. -/
  declarationAndDocuments : Bool := true
  /-- Art. 10(2), 8(5): type, batch or serial number. -/
  identification : Bool := true
  /-- Art. 10(2), 8(6): manufacturer's name and postal address. -/
  manufacturerContact : Bool := true
  /-- Art. 10(2) second subparagraph: reason to believe it does not conform to Art. 5(2). -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1), (2): the importer may place the component on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.declarationAndDocuments &&
    c.identification && c.manufacturerContact && !c.reasonToBelieveNonConforming

/-- Art. 11(2): what the distributor checks before making a safety component available. -/
structure DistributorChecks where
  /-- Art. 11(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 11(2): EU declaration of conformity and required documents. -/
  declarationAndDocuments : Bool := true
  /-- Art. 11(2): instructions of Annex I, point 6.1, in a language easily understood. -/
  instructionsInLanguage : Bool := true
  /-- Art. 11(2): the manufacturer complied with Art. 8(5) and (6). -/
  manufacturerMarkings : Bool := true
  /-- Art. 11(2): the importer complied with Art. 10(3) (true when there is no importer). -/
  importerContact : Bool := true
  /-- Art. 11(2) second subparagraph: reason to believe it does not conform to Art. 5(2). -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2): the distributor may make the component available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.declarationAndDocuments && c.instructionsInLanguage && c.manufacturerMarkings &&
    c.importerContact && !c.reasonToBelieveNonConforming

/-- Art. 11(2) differs from Art. 10(2): the distributor does not check the technical
    documentation, the importer does. -/
theorem importer_needs_techdoc (c : ImporterChecks) (h : c.technicalDocumentation = false) :
    c.mayPlace = false := by
  simp [ImporterChecks.mayPlace, h]

/-- Arts. 7(8), 8(8), 10(7), 11(4): actions on a product found not to conform. -/
inductive Action where
  /-- Bring the product into conformity. -/
  | bringIntoConformity
  /-- Withdraw it (Art. 2(19): safety components only). -/
  | withdraw
  /-- Recall it. -/
  | recall
  /-- Art. 11(4): make sure the corrective measures are taken. -/
  | makeSureMeasuresTaken
  /-- Inform the competent national authorities, where there is a risk. -/
  | informAuthorities
  deriving DecidableEq, Repr

/-- Art. 7(8) (installer), Art. 8(8) (manufacturer), Art. 10(7) (importer), Art. 11(4)
    (distributor). The authorised representative only cooperates (Art. 9(2)(c)). -/
def actionsOnNonConformity (o : Operator) (presentsRisk : Bool) : List Action :=
  let inform := if presentsRisk then [Action.informAuthorities] else []
  match o with
  | .installer => [.bringIntoConformity] ++ inform
  | .manufacturer | .importer => [.bringIntoConformity, .withdraw, .recall] ++ inform
  | .distributor => [.makeSureMeasuresTaken] ++ inform
  | .authorisedRepresentative => []

/-- Art. 7(8): the installer's own corrective measures do not include withdrawal or recall. -/
theorem installer_no_withdrawal (r : Bool) :
    Action.withdraw ∉ actionsOnNonConformity .installer r ∧
      Action.recall ∉ actionsOnNonConformity .installer r := by
  cases r <;> decide

/-- Art. 13: end of the period to identify the supplier (10 years after being supplied) or the
    customer (10 years after supplying), as Art. 11 of Directive 2014/35/EU. -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-! ## Presumption of conformity (Art. 14) -/

/-- Art. 14: conformity with a harmonised standard (Art. 2(13), Regulation 1025/2012) whose
    reference is published in the Official Journal gives a presumption of conformity with the
    requirements it covers. -/
def presumed (kind : Standardisation.Kind) (referencePublished : Bool) : Bool :=
  decide (kind = .harmonisedStandard) && referencePublished

/-- Art. 14 counterexample: a European standard that is not harmonised, or a harmonised standard
    whose reference is not published, gives no presumption. -/
theorem presumption_needs_harmonised_published :
    presumed .europeanStandard true = false ∧ presumed .harmonisedStandard false = false ∧
      presumed .harmonisedStandard true = true := by decide

/-! ## Conformity assessment procedures (Arts. 15, 16, Annexes IV to XII) -/

/-- Annexes IV to XII: the conformity assessment Annexes. -/
inductive Annex where
  /-- Annex IV, Part A: EU-type examination of safety components (module B). -/
  | IVA
  /-- Annex IV, Part B: EU-type examination of lifts (module B). -/
  | IVB
  /-- Annex V: final inspection for lifts. -/
  | V
  /-- Annex VI: product quality assurance for safety components (module E). -/
  | VI
  /-- Annex VII: full quality assurance for safety components (module H). -/
  | VII
  /-- Annex VIII: unit verification for lifts (module G). -/
  | VIII
  /-- Annex IX: conformity to type with random checking for safety components (module C 2). -/
  | IX
  /-- Annex X: product quality assurance for lifts (module E). -/
  | X
  /-- Annex XI: full quality assurance plus design examination for lifts (module H1). -/
  | XI
  /-- Annex XII: production quality assurance for lifts (module D). -/
  | XII
  deriving DecidableEq, Repr

/-- Annexes IV to XII, titles: the module letter; Annex V has none. -/
def Annex.module : Annex → Option String
  | .IVA | .IVB => some "B"
  | .V => none
  | .VI | .X => some "E"
  | .VII => some "H"
  | .VIII => some "G"
  | .IX => some "C 2"
  | .XI => some "H1"
  | .XII => some "D"

/-- Annexes IV to XII, titles: whether the Annex concerns lifts (otherwise safety components). -/
def Annex.forLifts : Annex → Bool
  | .IVB | .V | .VIII | .X | .XI | .XII => true
  | _ => false

/-- Art. 19(3): the Annexes after which the notified body's number follows the CE marking on a
    lift. -/
def Annex.numberOnLift : Annex → Bool
  | .V | .VIII | .X | .XI | .XII => true
  | _ => false

/-- Art. 19(4): the Annexes after which the notified body's number follows the CE marking on a
    safety component. -/
def Annex.numberOnComponent : Annex → Bool
  | .VI | .VII | .IX => true
  | _ => false

/-- Art. 15(a) to (c): the procedures for safety components. -/
inductive ComponentProcedure where
  /-- Art. 15(a): EU-type examination and random checking. -/
  | typeExamRandomChecking
  /-- Art. 15(b): EU-type examination and product quality assurance. -/
  | typeExamProductQA
  /-- Art. 15(c): full quality assurance. -/
  | fullQA
  deriving DecidableEq, Repr

/-- Art. 15: the Annexes of each procedure. -/
def ComponentProcedure.annexes : ComponentProcedure → List Annex
  | .typeExamRandomChecking => [.IVA, .IX]
  | .typeExamProductQA => [.IVA, .VI]
  | .fullQA => [.VII]

/-- Art. 15: the three procedures. -/
def allComponentProcedures : List ComponentProcedure :=
  [.typeExamRandomChecking, .typeExamProductQA, .fullQA]

/-- Art. 16(1)(a)(i) to (iii), (b)(i) to (iii): the final step after a type-examined model lift
    or an approved quality system. -/
inductive FinalStep where
  /-- Annex V. -/
  | finalInspection
  /-- Annex X. -/
  | productQA
  /-- Annex XII. -/
  | productionQA
  deriving DecidableEq, Repr

/-- Art. 16(1): the Annex of each final step. -/
def FinalStep.annex : FinalStep → Annex
  | .finalInspection => .V
  | .productQA => .X
  | .productionQA => .XII

/-- Art. 16(1)(a) to (d): the procedures for lifts. -/
inductive LiftProcedure where
  /-- Art. 16(1)(a): model lift with EU-type examination (Annex IV, Part B), then a final step. -/
  | modelLift (s : FinalStep)
  /-- Art. 16(1)(b): quality system approved under Annex XI, then a final step. -/
  | qualitySystem (s : FinalStep)
  /-- Art. 16(1)(c): unit verification (Annex VIII). -/
  | unitVerification
  /-- Art. 16(1)(d): full quality assurance plus design examination (Annex XI). -/
  | fullQADesign
  deriving DecidableEq, Repr

/-- Art. 16(1): the Annexes of each procedure. -/
def LiftProcedure.annexes : LiftProcedure → List Annex
  | .modelLift s => [.IVB, s.annex]
  | .qualitySystem s => [.XI, s.annex]
  | .unitVerification => [.VIII]
  | .fullQADesign => [.XI]

/-- Art. 16(1): the eight procedures. -/
def allLiftProcedures : List LiftProcedure :=
  [.modelLift .finalInspection, .modelLift .productQA, .modelLift .productionQA,
    .qualitySystem .finalInspection, .qualitySystem .productQA, .qualitySystem .productionQA,
    .unitVerification, .fullQADesign]

/-- Art. 16(1): the list is complete and has eight distinct procedures. -/
theorem allLiftProcedures_complete (p : LiftProcedure) :
    p ∈ allLiftProcedures ∧ allLiftProcedures.length = 8 ∧ allLiftProcedures.Nodup := by
  refine ⟨?_, rfl, by decide⟩
  cases p with
  | modelLift s => cases s <;> decide
  | qualitySystem s => cases s <;> decide
  | unitVerification => decide
  | fullQADesign => decide

/-- Arts. 15, 16: the procedures for lifts only use lift Annexes, those for safety components
    only component Annexes. -/
theorem annexes_match :
    allLiftProcedures.all (fun p => p.annexes.all Annex.forLifts) = true ∧
      allComponentProcedures.all (fun p => p.annexes.all (fun a => !a.forLifts)) = true := by
  decide

/-- Art. 19(3): every lift procedure involves a notified body whose number follows the CE
    marking; none is carried out by the installer alone. -/
theorem lift_needs_notified_body (p : LiftProcedure) :
    p.annexes.any Annex.numberOnLift = true := by
  cases p with
  | modelLift s => cases s <;> decide
  | qualitySystem s => cases s <;> decide
  | unitVerification => decide
  | fullQADesign => decide

/-- Art. 19(4): every procedure for safety components involves a notified body whose number
    follows the CE marking. -/
theorem component_needs_notified_body (p : ComponentProcedure) :
    p.annexes.any Annex.numberOnComponent = true := by
  cases p <;> decide

/-- Art. 16(1)(a): EU-type examination is never the last step; it is followed by a final step. -/
theorem typeExam_not_last (p : LiftProcedure) : p.annexes.getLast? ≠ some .IVB := by
  cases p with
  | modelLift s => cases s <;> decide
  | qualitySystem s => cases s <;> decide
  | unitVerification => decide
  | fullQADesign => decide

/-- Art. 16(1)(a), (b): the facts that open the procedures with a final step. -/
structure LiftFacts where
  /-- Art. 16(1)(a): designed and manufactured in accordance with a model lift that has
      undergone an EU-type examination under Annex IV, Part B. -/
  typeExaminedModel : Bool := false
  /-- Art. 16(1)(b): designed and manufactured under a quality system approved under Annex XI. -/
  approvedQualitySystem : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(1): whether the procedure is open to the installer (see Assumptions). -/
def available (f : LiftFacts) : LiftProcedure → Bool
  | .modelLift _ => f.typeExaminedModel
  | .qualitySystem _ => f.approvedQualitySystem
  | .unitVerification => true
  | .fullQADesign => true

/-- Arts. 1 and 16(1): the procedures open for an appliance: none outside the Directive. -/
def procedureChoice (a : Appliance) (f : LiftFacts) : List LiftProcedure :=
  if inScope a then allLiftProcedures.filter (available f) else []

/-- Art. 16(1)(c): unit verification is open for every lift within the Directive. -/
theorem unitVerification_mem (a : Appliance) (f : LiftFacts) (h : inScope a = true) :
    LiftProcedure.unitVerification ∈ procedureChoice a f := by
  simp only [procedureChoice, h, ite_true]
  rw [List.mem_filter]
  exact ⟨by decide, rfl⟩

/-- Art. 16(1): every lift within the Directive has at least one available conformity
    assessment procedure. -/
theorem choice_nonempty (a : Appliance) (f : LiftFacts) (h : inScope a = true) :
    procedureChoice a f ≠ [] :=
  List.ne_nil_of_mem (unitVerification_mem a f h)

/-- Art. 16(1): every procedure chosen is one of the eight and is open on the facts. -/
theorem choice_sound (a : Appliance) (f : LiftFacts) (p : LiftProcedure)
    (h : p ∈ procedureChoice a f) : p ∈ allLiftProcedures ∧ available f p = true := by
  unfold procedureChoice at h
  split at h
  · exact List.mem_filter.mp h
  · simp at h

/-- Art. 16(1): with more facts, more procedures are open (monotonicity). -/
theorem available_mono (f g : LiftFacts)
    (h1 : f.typeExaminedModel = true → g.typeExaminedModel = true)
    (h2 : f.approvedQualitySystem = true → g.approvedQualitySystem = true)
    (p : LiftProcedure) (hp : available f p = true) : available g p = true := by
  cases p with
  | modelLift _ => exact h1 hp
  | qualitySystem _ => exact h2 hp
  | unitVerification => rfl
  | fullQADesign => rfl

/-- Art. 16(1): two procedures without prior certificates, all eight with both. -/
theorem choice_counts :
    (procedureChoice {} {}).length = 2 ∧
      (procedureChoice {} { typeExaminedModel := true }).length = 5 ∧
      (procedureChoice {} { typeExaminedModel := true, approvedQualitySystem := true }).length = 8 ∧
      procedureChoice { speedMmS := 100 } { typeExaminedModel := true } = [] := by decide

/-- Art. 15: the procedures open for a component: all three if it is within the Directive. -/
def componentChoice (c : Component) (forCoveredLifts : Bool) : List ComponentProcedure :=
  if componentInScope c forCoveredLifts then allComponentProcedures else []

/-- Art. 15(c): full quality assurance is open for every safety component within the Directive. -/
theorem component_choice_nonempty (c : Component) (b : Bool) (h : componentInScope c b = true) :
    ComponentProcedure.fullQA ∈ componentChoice c b := by
  simp only [componentChoice, h, ite_true]
  decide

/-- Art. 16(2): in cases (a) and (b), where the designer and manufacturer is not the person
    installing and testing, the former supplies the documents and information to the latter. -/
def mustSupplyDocuments (p : LiftProcedure) (samePerson : Bool) : Bool :=
  match p with
  | .modelLift _ | .qualitySystem _ => !samePerson
  | _ => false

/-- Art. 17(4): who assumes responsibility by drawing up the declaration. -/
def declarant : Product → Operator
  | .lift => .installer
  | .component => .manufacturer

/-- Annex IV, Part B, point 2(d): the specimen lift serves at least three levels (top, middle and
    bottom). -/
def specimenOk (levels : Nat) : Bool := decide (3 ≤ levels)

/-- Annex V, point 3.3(c): the static test load, in grams, for a rated load in kilograms (1,25
    times the rated load). -/
def staticTestLoadGrams (ratedKg : Nat) : Nat := ratedKg * 1250

/-- Annex V, point 3.3(c): the static test load exceeds the rated load by a quarter. -/
theorem staticTestLoad_quarter (r : Nat) : staticTestLoadGrams r = r * 1000 + r * 250 := by
  unfold staticTestLoadGrams; omega

/-- Annex V, point 4: after a refusal, a new application goes to the same notified body. -/
def reapplicationBody (firstBody : Nat) (_requested : Nat) : Nat := firstBody

/-! ## CE marking (Arts. 18 and 19) -/

/-- Arts. 18, 19: the facts of a CE marking on a lift or safety component. -/
structure CEFacts where
  /-- Art. 18: the general principles of Art. 30 of Regulation 765/2008. -/
  affixing : Accreditation.CEAffixing := { affixedBy := Operator.installer.toRole }
  /-- Art. 19(1): on each lift car or each safety component (or an inseparable label). -/
  onCarOrComponent : Bool := true
  /-- Art. 19(2): affixed before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 19(3), (4): followed by the identification number of the notified body. -/
  numberFollows : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 18, 19(1) to (4): the CE marking is correct, given whether a number is required. -/
def ceMarkingOk (c : CEFacts) (numberRequired : Bool) : Bool :=
  c.affixing.lawful && c.onCarOrComponent && c.beforePlacing && (!numberRequired || c.numberFollows)

/-- Art. 19(3): whatever the procedure, a correct CE marking on a lift carries the notified body
    number. -/
theorem lift_ce_carries_number (c : CEFacts) (p : LiftProcedure)
    (h : ceMarkingOk c (p.annexes.any Annex.numberOnLift) = true) : c.numberFollows = true := by
  rw [lift_needs_notified_body] at h
  simp only [ceMarkingOk, Bool.and_eq_true, Bool.not_true, Bool.false_or] at h
  exact h.2

/-- Art. 18, Art. 30(1) of Regulation 765/2008 counterexample: a marking affixed by an importer
    is not lawful. -/
theorem importer_ce_unlawful :
    ceMarkingOk { affixing := { affixedBy := Operator.importer.toRole } } true = false := by decide

/-! ## Safeguard procedure (Arts. 38 to 41) -/

/-- Arts. 38, 39: measures concerning a non-compliant product. -/
inductive Measure where
  /-- Corrective action to bring the product into compliance. -/
  | correctiveAction
  /-- Withdrawal from the market (Art. 2(19)). -/
  | withdraw
  /-- Recall (Art. 2(18)). -/
  | recall
  /-- Restriction or prohibition of placing on the market, making available or use. -/
  | restrictOrProhibit
  deriving DecidableEq, Repr

/-- Art. 38(1) second and third subparagraphs: what the authorities require of the installer
    (lift) or of the relevant economic operator (safety component). -/
def requiredOfOperator : Product → List Measure
  | .lift => [.correctiveAction]
  | .component => [.correctiveAction, .withdraw, .recall]

/-- Art. 38(4): provisional measures where the operator does not act in time. -/
def provisionalMeasures : Product → List Measure
  | .lift => [.restrictOrProhibit, .recall]
  | .component => [.restrictOrProhibit, .withdraw, .recall]

/-- Arts. 2(19), 38: a lift is never "withdrawn"; that measure is for safety components. -/
theorem lifts_never_withdrawn :
    Measure.withdraw ∉ requiredOfOperator .lift ∧ Measure.withdraw ∉ provisionalMeasures .lift ∧
      Measure.withdraw ∈ provisionalMeasures .component := by decide

/-- Art. 38(7): the provisional measure is deemed justified once three months from receipt have
    run without objection, as Art. 19(7) of Directive 2014/35/EU. -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 38(7): once deemed justified, it stays so. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u) (o : Bool)
    (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true :=
  LowVoltage.deemedJustified_mono hol r h o ht

/-- Art. 38(7) counterexample: an objection prevents the presumption. -/
theorem objection_blocks (hol : List Date) (r t : Date) : deemedJustified hol r t true = false := by
  simp [deemedJustified, LowVoltage.deemedJustified]

/-- Art. 39(1): the Union safeguard procedure starts on objections or where the Commission
    considers the measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 39(2): consequences of the Commission's decision. -/
inductive Outcome where
  /-- Art. 39(2) first subparagraph: all Member States restrict, prohibit or recall the lift. -/
  | allRestrictOrRecallLift
  /-- Art. 39(2) second subparagraph: all Member States withdraw the safety component. -/
  | allWithdrawComponent
  /-- Art. 39(2) fourth subparagraph: the Member State withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 39(2): the outcome by product. -/
def art39Outcome (p : Product) (justified : Bool) : Outcome :=
  if !justified then .measureWithdrawn
  else match p with
    | .lift => .allRestrictOrRecallLift
    | .component => .allWithdrawComponent

/-- Art. 39(3): Art. 11 of Regulation 1025/2012 applies only where the measure is justified and
    the cause is a shortcoming in harmonised standards (Art. 38(5)(b)). -/
def standardObjection (justified harmonisedShortcoming : Bool) : Bool :=
  justified && harmonisedShortcoming

/-- Art. 41(1)(a) to (i): the findings of formal non-compliance. -/
inductive Finding where
  /-- (a) CE marking in violation of Art. 30 of Regulation 765/2008 or Art. 19. -/
  | ceViolation
  /-- (b) CE marking not affixed. -/
  | ceMissing
  /-- (c) notified body number wrongly affixed or missing. -/
  | numberIrregular
  /-- (d) no EU declaration of conformity. -/
  | noDeclaration
  /-- (e) declaration not drawn up correctly. -/
  | declarationIncorrect
  /-- (f) technical documentation unavailable or incomplete. -/
  | techDocIncomplete
  /-- (g) name or address not indicated under Arts. 7(6), 8(6), 10(3). -/
  | contactMissing
  /-- (h) identification not indicated under Arts. 7(5), 8(5). -/
  | identificationMissing
  /-- (i) documents of Arts. 7(7), 8(7) missing or not compliant. -/
  | documentsMissing
  deriving DecidableEq, Repr

/-- Art. 41(1): the facts, one Boolean per finding (true: the irregularity exists). -/
structure FormalFacts where
  /-- Art. 41(1)(a). -/
  ceViolation : Bool := false
  /-- Art. 41(1)(b). -/
  ceMissing : Bool := false
  /-- Art. 41(1)(c). -/
  numberIrregular : Bool := false
  /-- Art. 41(1)(d). -/
  noDeclaration : Bool := false
  /-- Art. 41(1)(e). -/
  declarationIncorrect : Bool := false
  /-- Art. 41(1)(f). -/
  techDocIncomplete : Bool := false
  /-- Art. 41(1)(g). -/
  contactMissing : Bool := false
  /-- Art. 41(1)(h). -/
  identificationMissing : Bool := false
  /-- Art. 41(1)(i). -/
  documentsMissing : Bool := false
  deriving DecidableEq, Repr

/-- Art. 41(1): the findings made. -/
def findings (f : FormalFacts) : List Finding :=
  [(f.ceViolation, Finding.ceViolation), (f.ceMissing, .ceMissing),
    (f.numberIrregular, .numberIrregular), (f.noDeclaration, .noDeclaration),
    (f.declarationIncorrect, .declarationIncorrect), (f.techDocIncomplete, .techDocIncomplete),
    (f.contactMissing, .contactMissing), (f.identificationMissing, .identificationMissing),
    (f.documentsMissing, .documentsMissing)].filterMap (fun x => if x.1 then some x.2 else none)

/-- Art. 41: the Member State's response. -/
inductive Art41Response where
  /-- No formal non-compliance. -/
  | nothing
  /-- Art. 41(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 41(2): restrict, prohibit, recall or withdraw where it persists. -/
  | restrict
  deriving DecidableEq, Repr

/-- Art. 41(1), (2): the response to the findings. -/
def art41Response (f : FormalFacts) (persists : Bool) : Art41Response :=
  if (findings f).isEmpty then .nothing else if persists then .restrict else .requireEnd

/-- Art. 41: a compliant product gives rise to no finding. -/
theorem compliant_no_findings : findings {} = [] := by decide

/-- Art. 41(2): restriction only follows a finding. -/
theorem restrict_needs_finding (f : FormalFacts) (p : Bool) (h : art41Response f p = .restrict) :
    findings f ≠ [] := by
  intro he
  simp [art41Response, he] at h

/-! ## Emergency procedures (Arts. 41a to 41d) -/

/-- Art. 41a(1) to (3): the cumulative conditions, as Art. 22a of Directive 2014/35/EU. -/
def emergencyApplies (c : LowVoltage.EmergencyConditions) : Bool := LowVoltage.emergencyApplies c

/-- Art. 41a(3) second subparagraph: Art. 41c(8) also applies after expiry or deactivation of
    the emergency mode, provided it was activated. -/
def art41c8Applies (c : LowVoltage.EmergencyConditions) (modeWasActivated : Bool) : Bool :=
  c.art28Act && c.crisisRelevant && modeWasActivated

/-- Art. 41b(1), (2): priority processing by notified bodies for listed lifts and components
    subject to a procedure requiring a notified body. -/
def art41bApplies (c : LowVoltage.EmergencyConditions) (listed procedureNeedsBody : Bool) :
    Bool :=
  emergencyApplies c && listed && procedureNeedsBody

/-- Arts. 16, 19(3), 41b(1): since every lift procedure needs a notified body, every listed lift
    is prioritised during the emergency. -/
theorem listed_lift_prioritised (c : LowVoltage.EmergencyConditions)
    (h : emergencyApplies c = true) (p : LiftProcedure) :
    art41bApplies c true (p.annexes.any Annex.numberOnLift) = true := by
  rw [lift_needs_notified_body]
  simp [art41bApplies, h]

/-- Art. 41c(1), (2), (5), (7)(c): a national authorisation to place a lift or component on the
    market without the notified body procedure. -/
structure Authorisation where
  /-- Art. 41c(1), (2): the authorising Member State. -/
  grantedBy : Nat
  /-- Art. 41c(5): Member States that recognised it. -/
  recognisedBy : List Nat := []
  /-- Art. 41c(3), (4): validity extended to the Union by an implementing act. -/
  unionExtension : Bool := false
  /-- Art. 41c(7)(c): end date of validity. -/
  endDate : Date
  deriving DecidableEq, Repr

/-- Art. 41c(3), (5): the territory where the authorisation is valid. -/
def Authorisation.validIn (a : Authorisation) (ms : Nat) : Bool :=
  a.unionExtension || ms == a.grantedBy || a.recognisedBy.contains ms

/-- Art. 41c(7)(c): the end date cannot go beyond the last day of the emergency mode. -/
def Authorisation.endDateOk (a : Authorisation) (modeEnd : Date) : Bool := decide (a.endDate ≤ modeEnd)

/-- Art. 41c(8): an authorised lift or component does not bear the CE marking. -/
def ceAllowed (authorisedUnderArt41c : Bool) : Bool := !authorisedUnderArt41c

/-- Art. 41c(5): without an implementing act, an authorisation is valid at home only. -/
theorem authorisation_home_only (n m : Nat) (d : Date) (h : m ≠ n) :
    Authorisation.validIn { grantedBy := n, endDate := d } m = false := by
  simp [Authorisation.validIn, h]

/-- Art. 41d(1): alternative standards or common specifications, as Art. 22b(1) of Directive
    2014/35/EU. -/
def art41dAvailable (crisisRelevant noReferenceExpected disruptionRestrictsUse : Bool) : Bool :=
  LowVoltage.art22bAvailable crisisRelevant noReferenceExpected disruptionRestrictsUse

/-- Art. 41d(5): presumption from the listed standards or specifications until the last day of
    the emergency mode. -/
def emergencyPresumption (conforms : Bool) (modeEnd today : Date) : Bool :=
  LowVoltage.emergencyPresumption conforms modeEnd today

/-- Art. 41d(5): no presumption from the day following expiry or deactivation. -/
theorem presumption_ends (c : Bool) (m : Date) :
    emergencyPresumption c m (m.addDays 1) = false :=
  LowVoltage.presumption_ends c m

/-- Art. 41d(6): products placed on the market by the end of the mode remain deemed conforming,
    unless there is sufficient reason to believe they present a risk. -/
def deemedConformingAfter (conforms : Bool) (placed modeEnd : Date) (riskSuspected : Bool) :
    Bool :=
  LowVoltage.deemedConformingAfter conforms placed modeEnd riskSuspected

end EuLaw.InternalMarket.Lifts
