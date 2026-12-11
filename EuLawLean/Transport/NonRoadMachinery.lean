import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2016/1628: engines for non-road mobile machinery (Stage V)

Source: Regulation (EU) 2016/1628 of the European Parliament and of the Council of
14 September 2016 on requirements relating to gaseous and particulate pollutant emission limits
and type-approval for internal combustion engines for non-road mobile machinery, amending
Regulations (EU) No 1024/2012 and (EU) No 167/2013, and amending and repealing Directive
97/68/EC, OJ L 252, 16.9.2016, p. 53, ELI <http://data.europa.eu/eli/reg/2016/1628/oj>,
CELEX 32016R1628.

Version used: the consolidated text 02016R1628-20220717, retrieved from CELLAR, which includes
Regulation (EU) 2020/1040 (M1, OJ L 231, 17.7.2020, p. 1: second, third and fifth
subparagraphs of Art. 58(5), Art. 58(7)(b) and (d)), Regulation (EU) 2021/1068 (M2, OJ L 230,
30.6.2021, p. 1: sixth subparagraph of Art. 58(5), Art. 58(7)(e)), Regulation (EU) 2022/992
(M3, OJ L 169, 27.6.2022, p. 43: Art. 55(2)) and the corrigendum OJ L 231, 6.9.2019, p. 29
(C1, Art. 62). CELLAR records no amending act after Regulation 2022/992. Pending proposals were
not checked against their text; none is modelled. CELLAR links no judgment of the Court of
Justice to this Regulation; none is cited.

## Units

Power in watts (so that the strict and non-strict kW bounds of Annex I stay exact), swept
volume in cubic millimetres, mass emissions in mg/kWh, particle number in particles per kWh,
gas energy ratio in basis points.

## Checked figures and rules

* Art. 1: subject matter (emission limits, EU type-approval, market surveillance).
* Art. 2(1): engines of the Art. 4(1) categories installed or to be installed in non-road
  mobile machinery. Art. 2(2): the thirteen exclusions (a) to (m); (g) and (m) only below
  19 kW.
* Art. 3: definitions used here: (11) replacement engine, (15) hand-held SI engine (dry weight
  below 20 kg in point (c)), (20) GER, (21), (22) constant- and variable-speed engine,
  (26) reference power, (30) engine production date (month and year), (31) transition period,
  (32) transition engine, (33) machine production date, (35) generating set, (38) snowmobile
  (unladen mass at most 454 kg), (39) ATV, (40) SbS (at least 300 kg, design speed 25 km/h or
  more, at most six people), (54) OEM.
* Art. 4(1): the ten categories NRE, NRG (above 560 kW, generating sets only), NRSh (hand-held
  SI below 19 kW), NRS (SI below 56 kW), IWP and IWA (inland waterway vessels, 19 kW or more),
  RLL (locomotives), RLR (railcars), SMB (SI snowmobiles), ATS (SI ATVs and SbS); CI engines of
  snowmobiles, ATVs and SbS are NRE. Art. 4(1)(1)(b), (5)(b), (8)(b): NRE below 560 kW in place
  of Stage V IWP, IWA, RLL or RLR; IWP in place of IWA under Art. 24(8); RLR in place of RLL.
  Art. 4(2): variable-speed in place of constant-speed. Art. 4(3): auxiliary railway engines
  are NRE or NRS.
* Annex I: sub-categories by ignition, speed, power range and, for NRSh and NRS, swept volume
  (50, 80, 225 and 1 000 cm3) and rated speed (3 600 rpm); the note sending SI engines below
  19 kW and 80 cm3 in non-hand-held machinery to NRSh.
* Annex II: every Stage V row of Tables II-1 to II-10 (CO, HC, NOx or HC + NOx, PM, PN,
  A factor), footnote (1) of Table II-1 (PM 0,60 g/kWh for hand-startable, air-cooled direct
  injection engines), the alternative of Table II-4 for NRS-v-2b and NRS-v-3
  ((HC + NOx) x CO^0,784 <= 8,57 with CO <= 20,6 and HC + NOx <= 2,7, computed exactly), and the
  HC formula for gaseous-fuelled engines, HC = 0,19 + 1,5 x A x GER capped at 0,19 + A, with the
  combined limit reduced by 0,19 and applied to NOx only.
* Annex III: mandatory dates for EU type-approval and placing on the market: 1 January 2018 and
  2019 in general; 2019 and 2020 for NRE-v-5, NRE-c-5, IWP-4 and IWA-4; 2020 and 2021 for RLL
  and RLR.
* Art. 5(3), (4): only type-approved engines and machinery with them may be placed on the
  market; no impediment for compliant engines.
* Art. 8(8), Art. 10(a), Art. 11(3): ten years of retention after placing on the market.
  Art. 8(10), (11): representatives of manufacturers established outside the Union.
* Art. 11(2), Art. 13(2): checks by importers and distributors before placing or making
  available.
* Art. 15(1) to (6): OEM obligations; Art. 15(2) and Art. 16: OEMs, importers and distributors
  treated as manufacturers.
* Art. 17: notification of suppliers and customers for five years from placing on the market.
* Art. 18(2): Stage V limits from the Annex III placing dates; a family over several power
  ranges takes the earliest dates. Art. 22(3): no non-compliant approval after the Annex III
  approval dates. Art. 30(1), (2)(a): unlimited validity, ended by new mandatory requirements.
* Art. 32(2): the supplementary statutory marking for exempted, transition and replacement
  engines. Art. 33(1): temporary marking for engines delivered under Art. 34(3).
* Art. 34(1) to (8): export, armed forces (fire services, civil defence, public order and
  emergency medical services are not armed forces), separate after-treatment, field testing,
  explosive atmospheres (shall), lifeboats (may), rail replacement engines, advanced rail
  projects (list by 17 September 2017).
* Art. 35(2): the three conditions of the new-technology exemption; Art. 35(4)(c): provisional
  approval for at least 36 months; Art. 35(6): revocation six months after a refusal.
* Art. 37(1)(a): production report within 45 days after the end of each calendar year;
  Art. 37(4): copy kept 20 years after the end of validity. Art. 22(6): information package
  kept at least 25 years.
* Art. 55(2) (as amended by Regulation 2022/992): delegation for 10 years from 6 October 2016.
* Art. 57(1): penalties notified by 7 October 2018; Art. 57(2): the fourteen infringements.
* Art. 58(1) to (4): old approvals and old-law placing until the Annex III dates.
  Art. 58(5) and (7): transition engines; the machine must be produced within 18 months of the
  start of the transition period (inside it, not added to it); period of 24 months, extended
  to 36 months (small OEMs below 100 machines a year, group-wide, and mobile cranes, for NRE
  with a 2020 date), 48 months (NRS below 19 kW in snow throwers, 18-month period plus 24),
  36 months (2019 dates, 18-month period plus 12) and 33 months (other 2020 dates, 18-month
  period plus 6). Art. 58(6): conditions for transition engines. Art. 58(8), (13): markings.
  Art. 58(9): RLL above 2 000 kW on an isolated 1 520 mm network until 17 September 2026.
  Art. 58(10): replacement NRS (19 kW or more) and NRG engines for 15 years; Art. 58(11):
  replacement NRE engines for 20 years. Art. 58(12): cotton harvesting machinery until
  17 September 2026.
* Art. 59: Member States inform by 31 December 2021, Commission report by 31 December 2022.
  Art. 60: reports by 31 December 2018, 2020 and 2025.
* Art. 64: repeal of Directive 97/68/EC from 1 January 2017. Art. 65: entry into force on the
  twentieth day after publication (6 October 2016), application from 1 January 2017, Art. 61
  from 6 October 2016.

## Assumptions

1. Annex III, Table III-1 prints no dates on the NRE-v-2 and NRE-v-4 rows (merged cells); they
   are read as the dates of the rows above (1 January 2018 and 2019).
2. Table II-4 prints "19 <= P <= 30" for NRS-v-2a while Annex I gives "19 <= P < 30"; the
   sub-category follows Annex I, so a 30 kW engine is NRS-v-3.
3. The transition period starts on the Annex III date and includes it; a period of N months
   ends on the day before the same date N months later (Art. 3(31): "the first 24 months
   following the dates"). Art. 3(1) second subparagraph of Regulation 1182/71 does not apply,
   since the start is a calendar date, not an event.
4. Production dates are a month and a year (Art. 3(30), (33)). "Not later than 18 months
   following the start" is read as: the production month begins before the start plus 18
   months (start 1 January 2019: June 2020 at the latest).
5. An engine placed on the market on its own during the transition period is not yet in a
   machine; the machine production condition is then not checked.
6. An engine is gaseous-fuelled for Annex II, specific provisions, when its GER is above 0.
7. The net power of Art. 2(2)(g) and (m) is taken equal to the reference power.
8. Art. 58(11)(a): "expired not more than 20 years before the placing on the market" is read
   as: placing on or before the expiry date plus 20 years.
9. Art. 58(9) and (12): "a period that ends no later than 17 September 2026" includes that day.
10. Qualitative conditions (technical difficulties, disproportionate costs, compliance with
    Art. 24(8), compliance with earlier limits) are Boolean inputs.

Not modelled: test cycles and procedures (Arts. 24, 25, Annexes IV, V), Annex VI limits for
special purpose engines, in-service monitoring (Art. 19), the type-approval procedure and
conformity of production (Arts. 20 to 29, 31), safeguard and recall procedures (Arts. 38 to
42), technical services (Arts. 45 to 54), the amendments to other acts (Arts. 61 to 63).
-/

namespace EuLaw.Transport.NonRoadMachinery

open EuLaw.Time

/-! ## Engines and use (Arts. 2, 3, 4) -/

/-- Art. 3(13), (14): compression ignition or spark ignition. -/
inductive Ignition where
  /-- Art. 3(13): compression ignition. -/
  | ci
  /-- Art. 3(14): spark ignition. -/
  | si
  deriving DecidableEq, Repr

/-- Art. 3(21), (22): constant-speed or variable-speed engine. -/
inductive Speed where
  /-- Art. 3(22). -/
  | variableSpeed
  /-- Art. 3(21). -/
  | constantSpeed
  deriving DecidableEq, Repr

/-- Art. 4(1): the ten engine categories. -/
inductive Category where
  | NRE | NRG | NRSh | NRS | IWP | IWA | RLL | RLR | SMB | ATS
  deriving DecidableEq, Repr

/-- Art. 4(1): name of the category. -/
def Category.name : Category → String
  | .NRE => "NRE" | .NRG => "NRG" | .NRSh => "NRSh" | .NRS => "NRS" | .IWP => "IWP"
  | .IWA => "IWA" | .RLL => "RLL" | .RLR => "RLR" | .SMB => "SMB" | .ATS => "ATS"

/-- Art. 4(1) and (3): the use for which the engine is exclusively intended. -/
inductive Use where
  /-- Art. 4(1)(1)(a): any other non-road mobile machinery. -/
  | general
  /-- Art. 3(35), Art. 4(1)(2): generating sets. -/
  | generatingSet
  /-- Art. 3(15), Art. 4(1)(3): hand-held machinery. -/
  | handHeld
  /-- Art. 4(1)(5): propulsion of inland waterway vessels. -/
  | inlandPropulsion
  /-- Art. 4(1)(6): auxiliary engines of inland waterway vessels. -/
  | inlandAuxiliary
  /-- Art. 4(1)(7): propulsion of locomotives. -/
  | locomotive
  /-- Art. 4(1)(8): propulsion of railcars. -/
  | railcar
  /-- Art. 4(3): auxiliary railway vehicles and auxiliary engines of railcars and locomotives. -/
  | railAuxiliary
  /-- Art. 3(38), Art. 4(1)(9): snowmobiles. -/
  | snowmobile
  /-- Art. 3(39), (40), Art. 4(1)(10): ATVs and SbS. -/
  | atvOrSbs
  deriving DecidableEq, Repr

/-- Art. 4 and Annex I: the characteristics of an engine that decide its category and
    sub-category. -/
structure Engine where
  /-- Art. 3(13), (14). -/
  ignition : Ignition
  /-- Art. 3(21), (22). -/
  speed : Speed
  /-- Art. 3(26): reference power, in watts. -/
  powerW : Nat
  /-- Art. 4(1): exclusive use. -/
  use : Use
  /-- Annex I, Tables I-3 and I-4: swept volume in mm3. -/
  sweptMm3 : Nat := 0
  /-- Annex I, Table I-4: rated speed (Art. 3(29)) in rpm. -/
  ratedRpm : Nat := 0
  deriving Repr

/-- Art. 3(15): equipment features deciding whether an SI engine below 19 kW is hand-held. -/
structure Equipment where
  /-- Art. 3(15)(a). -/
  carriedThroughout : Bool
  /-- Art. 3(15)(b). -/
  multiPositional : Bool
  /-- Art. 3(15)(c): dry weight including the engine, in grams. -/
  dryWeightG : Nat
  /-- Art. 3(15)(c)(i). -/
  operatorSupportsOrCarries : Bool
  /-- Art. 3(15)(c)(ii). -/
  supportOrAttitudinalControl : Bool
  /-- Art. 3(15)(c)(iii). -/
  generatorOrPump : Bool
  deriving Repr

/-- Art. 3(15): the equipment meets at least one of points (a), (b), (c). -/
def Equipment.isHandHeld (q : Equipment) : Bool :=
  q.carriedThroughout || q.multiPositional ||
    (decide (q.dryWeightG < 20000) &&
      (q.operatorSupportsOrCarries || q.supportOrAttitudinalControl || q.generatorOrPump))

/-- Art. 3(38): a snowmobile has a maximum unladen mass of 454 kg. -/
def isSnowmobile (onSnowWithTracksAndSkis : Bool) (unladenKg : Nat) : Bool :=
  onSnowWithTracksAndSkis && decide (unladenKg ≤ 454)

/-- Art. 3(39): ATV: four or more wheels with low-pressure tyres, straddle seat, at most one
    passenger, handlebars. -/
def isATV (unpavedLowPressureHandlebars : Bool) (wheels passengers : Nat) : Bool :=
  unpavedLowPressureHandlebars && decide (4 ≤ wheels) && decide (passengers ≤ 1)

/-- Art. 3(40): SbS: at least 300 kg unladen, design speed of 25 km/h or more, at most six
    people including the driver; the other features are one input. -/
def isSideBySide (otherFeatures : Bool) (unladenKg designSpeedKmh people : Nat) : Bool :=
  otherFeatures && decide (300 ≤ unladenKg) && decide (25 ≤ designSpeedKmh) &&
    decide (people ≤ 6)

/-- Art. 2(2): engines to which the Regulation does not apply. -/
inductive Exclusion where
  /-- Art. 2(2)(a): propulsion of vehicles of Directive 2007/46/EC. -/
  | roadVehicle
  /-- Art. 2(2)(b): propulsion of agricultural and forestry tractors. -/
  | tractor
  /-- Art. 2(2)(c): propulsion of L-category vehicles of Regulation 168/2013. -/
  | lCategoryVehicle
  /-- Art. 2(2)(d): stationary machinery. -/
  | stationary
  /-- Art. 2(2)(e): sea-going vessels with a maritime certificate. -/
  | seaGoingVessel
  /-- Art. 2(2)(f): craft outside the scope of Directive 2016/1629. -/
  | craftOutsideInlandDirective
  /-- Art. 2(2)(g): inland waterway vessels, below 19 kW. -/
  | smallInlandVessel
  /-- Art. 2(2)(h): recreational craft and watercraft of Directive 2013/53/EU. -/
  | watercraft
  /-- Art. 2(2)(i): aircraft. -/
  | aircraft
  /-- Art. 2(2)(j): recreational vehicles other than snowmobiles, ATVs and SbS. -/
  | recreationalVehicle
  /-- Art. 2(2)(k): competition use only. -/
  | competition
  /-- Art. 2(2)(l): portable fire-fighting pumps. -/
  | fireFightingPump
  /-- Art. 2(2)(m): reduced-scale models below 19 kW. -/
  | scaleModel
  deriving DecidableEq, Repr

/-- Art. 2(2): an exclusion applies; points (g) and (m) only below 19 kW net power. -/
def Exclusion.applies (x : Exclusion) (powerW : Nat) : Bool :=
  match x with
  | .smallInlandVessel | .scaleModel => decide (powerW < 19000)
  | _ => true

/-- Art. 2(1), (2): the engine is within scope (its features as listed in `xs`). Inland
    waterway engines below 19 kW are excluded by point (g) whatever the list. -/
def inScope (e : Engine) (xs : List Exclusion) : Bool :=
  xs.all (fun x => !x.applies e.powerW) &&
    !((e.use == .inlandPropulsion || e.use == .inlandAuxiliary) && decide (e.powerW < 19000))

/-- Art. 4(1)(1)(a), (3), (4) and the note to Table I-4: residual category of an engine not
    reserved to a specific use: SI below 56 kW is NRS (NRSh below 19 kW and 80 cm3), the rest
    NRE. -/
def residualCategory (e : Engine) : Category :=
  if e.ignition = .si ∧ e.powerW < 56000 then
    (if e.powerW < 19000 ∧ e.sweptMm3 < 80000 then .NRSh else .NRS)
  else .NRE

/-- Art. 4(1): the category of an engine; `none` for a zero reference power and for inland
    waterway engines below 19 kW (excluded by Art. 2(2)(g)). -/
def category (e : Engine) : Option Category :=
  if e.powerW = 0 then none else
  match e.use with
  | .inlandPropulsion => if 19000 ≤ e.powerW then some .IWP else none
  | .inlandAuxiliary => if 19000 ≤ e.powerW then some .IWA else none
  | .locomotive => some .RLL
  | .railcar => some .RLR
  | .snowmobile => some (if e.ignition = .si then .SMB else .NRE)
  | .atvOrSbs => some (if e.ignition = .si then .ATS else .NRE)
  | .generatingSet => some (if 560000 < e.powerW then .NRG else residualCategory e)
  | .handHeld =>
    some (if e.ignition = .si ∧ e.powerW < 19000 then .NRSh else residualCategory e)
  | .general | .railAuxiliary => some (residualCategory e)

/-- Art. 4(1)(1)(b), (5)(b), (8)(b): an engine of category `engineCat` may be used in place of
    an engine of category `target`: always for the same category; NRE below 560 kW for Stage V
    IWP, IWA, RLL or RLR; IWP for IWA if it complies with Art. 24(8); RLR for RLL. -/
def mayStandIn : Category → Category → Nat → Bool → Bool
  | .NRE, .IWP, p, _ | .NRE, .IWA, p, _ | .NRE, .RLL, p, _ | .NRE, .RLR, p, _ =>
    decide (p < 560000)
  | .IWP, .IWA, _, art24_8 => art24_8
  | .RLR, .RLL, _, _ => true
  | a, b, _, _ => a == b

/-- Art. 4(2): a variable-speed engine may replace a constant-speed engine of the same
    category. -/
def speedCompatible (engine required : Speed) : Bool :=
  engine == required || (engine == .variableSpeed && required == .constantSpeed)

/-- Art. 15(3), Art. 57(2)(j): an OEM may install an engine approved in `approved` in machinery
    whose use calls for the category of `e` only within the kinds of exclusive use of Art. 4. -/
def installationAllowed (approved : Category) (e : Engine) (art24_8 : Bool) : Bool :=
  match category e with
  | none => false
  | some c => mayStandIn approved c e.powerW art24_8

/-! ## Sub-categories (Annex I) -/

/-- Annex I: the speed letter of a sub-category ("v", "c", "vr", "vi"). -/
inductive SpeedTag where
  | v | c | vr | vi
  deriving DecidableEq, Repr

/-- Annex I, Tables I-3 and I-4: the swept volume letter of a sub-category. -/
inductive Letter where
  | noLetter | a | b
  deriving DecidableEq, Repr

/-- Annex I: a sub-category, such as NRE-v-5 or NRS-vr-1a. -/
structure SubCategory where
  /-- Art. 4(1). -/
  cat : Category
  /-- Annex I: speed operation. -/
  tag : SpeedTag
  /-- Annex I: power range number. -/
  band : Nat
  /-- Annex I: swept volume letter. -/
  letter : Letter := .noLetter
  deriving DecidableEq, Repr

/-- Annex I: printed name of the speed tag. -/
def SpeedTag.name : SpeedTag → String
  | .v => "v" | .c => "c" | .vr => "vr" | .vi => "vi"

/-- Annex I: printed name of the letter. -/
def Letter.name : Letter → String
  | .noLetter => "" | .a => "a" | .b => "b"

/-- Annex I: the code of a sub-category, such as "NRE-v-5". -/
def SubCategory.code (s : SubCategory) : String :=
  s!"{s.cat.name}-{s.tag.name}-{s.band}{s.letter.name}"

/-- Annex I: speed tag of categories split into variable and constant speed. -/
def speedTag : Speed → SpeedTag
  | .variableSpeed => .v
  | .constantSpeed => .c

/-- Annex I, Table I-1: the NRE power range: 1 (below 8 kW), 2 (below 19), 3 (below 37),
    4 (below 56), 5 (below 130), 6 (up to and including 560), 7 (above 560). -/
def nreBand (p : Nat) : Nat :=
  if p < 8000 then 1 else if p < 19000 then 2 else if p < 37000 then 3
  else if p < 56000 then 4 else if p < 130000 then 5 else if p ≤ 560000 then 6 else 7

/-- Annex I, Tables I-5 and I-6: the IWP and IWA power range: 1 (below 75 kW), 2 (below 130),
    3 (below 300), 4 (300 or more). -/
def inlandBand (p : Nat) : Nat :=
  if p < 75000 then 1 else if p < 130000 then 2 else if p < 300000 then 3 else 4

/-- Annex I, Table I-4: NRS below 19 kW is "vr" for variable speed at 3 600 rpm or more or for
    constant speed, "vi" for variable speed below 3 600 rpm. -/
def nrsSmallTag (e : Engine) : SpeedTag :=
  if e.speed = .constantSpeed ∨ 3600 ≤ e.ratedRpm then .vr else .vi

/-- Annex I, Tables I-1 to I-10: the sub-category of an engine of category `c`; `none` where
    the engine falls outside the ranges of that category. -/
def subCategory (c : Category) (e : Engine) : Option SubCategory :=
  if e.powerW = 0 then none else
  match c with
  | .NRE =>
    if nreBand e.powerW ≤ 4 ∧ e.ignition = .si then none
    else some ⟨.NRE, speedTag e.speed, nreBand e.powerW, .noLetter⟩
  | .NRG => if 560000 < e.powerW then some ⟨.NRG, speedTag e.speed, 1, .noLetter⟩ else none
  | .NRSh =>
    if e.ignition = .si ∧ e.powerW < 19000 then
      some ⟨.NRSh, .v, 1, if e.sweptMm3 < 50000 then .a else .b⟩
    else none
  | .NRS =>
    if e.ignition ≠ .si then none
    else if e.powerW < 19000 then
      (if e.sweptMm3 < 80000 then none
       else some ⟨.NRS, nrsSmallTag e, 1, if e.sweptMm3 < 225000 then .a else .b⟩)
    else if e.powerW < 30000 then
      some ⟨.NRS, .v, 2, if e.sweptMm3 ≤ 1000000 then .a else .b⟩
    else if e.powerW < 56000 then some ⟨.NRS, .v, 3, .noLetter⟩
    else none
  | .IWP =>
    if 19000 ≤ e.powerW then some ⟨.IWP, speedTag e.speed, inlandBand e.powerW, .noLetter⟩
    else none
  | .IWA =>
    if 19000 ≤ e.powerW then some ⟨.IWA, speedTag e.speed, inlandBand e.powerW, .noLetter⟩
    else none
  | .RLL => some ⟨.RLL, speedTag e.speed, 1, .noLetter⟩
  | .RLR => some ⟨.RLR, speedTag e.speed, 1, .noLetter⟩
  | .SMB => if e.ignition = .si then some ⟨.SMB, .v, 1, .noLetter⟩ else none
  | .ATS => if e.ignition = .si then some ⟨.ATS, .v, 1, .noLetter⟩ else none

/-- Art. 4(1) and Annex I: category and sub-category of an engine. -/
def classify (e : Engine) : Option SubCategory :=
  (category e).bind (fun c => subCategory c e)

/-! ## Stage V limits (Annex II) -/

/-- Annex II: one row of Stage V limits; masses in mg/kWh, PN in particles per kWh, A factor
    in mg/kWh; `none` where the table shows no limit. -/
structure Limits where
  /-- CO. -/
  co : Nat
  /-- HC, where set separately. -/
  hc : Option Nat := none
  /-- NOx, where set separately. -/
  nox : Option Nat := none
  /-- Combined HC + NOx. -/
  hcNox : Option Nat := none
  /-- PM mass. -/
  pm : Option Nat := none
  /-- PN. -/
  pn : Option Nat := none
  /-- A factor for gaseous-fuelled engines. -/
  aFactor : Option Nat := none
  deriving DecidableEq, Repr

/-- Annex II: the PN limit 1 x 10^12 per kWh. -/
def pnLimit : Nat := 1000000000000

/-- Annex II, Tables II-1 to II-10: the Stage V limits of a sub-category; footnote (1) of
    Table II-1 for hand-startable, air-cooled direct injection NRE engines below 8 kW. -/
def limits (s : SubCategory) (handStartAirCooledDI : Bool := false) : Option Limits :=
  match s.cat, s.band, s.letter with
  | .NRE, 1, _ =>
    some { co := 8000, hcNox := some 7500,
           pm := some (if handStartAirCooledDI then 600 else 400), aFactor := some 1100 }
  | .NRE, 2, _ => some { co := 6600, hcNox := some 7500, pm := some 400, aFactor := some 1100 }
  | .NRE, 3, _ | .NRE, 4, _ =>
    some { co := 5000, hcNox := some 4700, pm := some 15, pn := some pnLimit,
           aFactor := some 1100 }
  | .NRE, 5, _ =>
    some { co := 5000, hc := some 190, nox := some 400, pm := some 15, pn := some pnLimit,
           aFactor := some 1100 }
  | .NRE, 6, _ =>
    some { co := 3500, hc := some 190, nox := some 400, pm := some 15, pn := some pnLimit,
           aFactor := some 1100 }
  | .NRE, 7, _ =>
    some { co := 3500, hc := some 190, nox := some 3500, pm := some 45, aFactor := some 6000 }
  | .NRG, 1, _ =>
    some { co := 3500, hc := some 190, nox := some 670, pm := some 35, aFactor := some 6000 }
  | .NRSh, 1, .a => some { co := 805000, hcNox := some 50000 }
  | .NRSh, 1, .b => some { co := 603000, hcNox := some 72000 }
  | .NRS, 1, .a => some { co := 610000, hcNox := some 10000 }
  | .NRS, 1, .b => some { co := 610000, hcNox := some 8000 }
  | .NRS, 2, .a => some { co := 610000, hcNox := some 8000 }
  | .NRS, 2, .b | .NRS, 3, _ => some { co := 4400, hcNox := some 2700 }
  | .IWP, 1, _ | .IWA, 1, _ =>
    some { co := 5000, hcNox := some 4700, pm := some 300, aFactor := some 6000 }
  | .IWP, 2, _ | .IWA, 2, _ =>
    some { co := 5000, hcNox := some 5400, pm := some 140, aFactor := some 6000 }
  | .IWP, 3, _ | .IWA, 3, _ =>
    some { co := 3500, hc := some 1000, nox := some 2100, pm := some 100, aFactor := some 6000 }
  | .IWP, 4, _ | .IWA, 4, _ =>
    some { co := 3500, hc := some 190, nox := some 1800, pm := some 15, pn := some pnLimit,
           aFactor := some 6000 }
  | .RLL, 1, _ =>
    some { co := 3500, hcNox := some 4000, pm := some 25, aFactor := some 6000 }
  | .RLR, 1, _ =>
    some { co := 3500, hc := some 190, nox := some 2000, pm := some 15, pn := some pnLimit,
           aFactor := some 6000 }
  | .SMB, 1, _ => some { co := 275000, hc := some 75000 }
  | .ATS, 1, _ => some { co := 400000, hcNox := some 8000 }
  | _, _, _ => none

/-- Annex II: measured emissions of an engine (mg/kWh, PN per kWh) and its average GER in basis
    points (Art. 3(20); 10 000 for a single-fuel gas engine, 0 for a liquid-fuel engine). -/
structure Measured where
  /-- CO. -/
  co : Nat
  /-- HC. -/
  hc : Nat
  /-- NOx. -/
  nox : Nat
  /-- PM mass. -/
  pm : Nat := 0
  /-- PN. -/
  pn : Nat := 0
  /-- Average GER in basis points. -/
  gerBp : Nat := 0
  deriving Repr

/-- Annex II, specific provisions, point 1: HC limit of a gaseous-fuelled engine in µg/kWh,
    0,19 + 1,5 x A x GER g/kWh, capped at 0,19 + A (A in mg/kWh, GER in basis points). -/
def gasHcLimitUg (a gerBp : Nat) : Nat :=
  min (190000 + 3 * a * gerBp / 20) (190000 + a * 1000)

/-- Helper for Annex II: an optional limit is met. -/
def withinOpt (lim : Option Nat) (x : Nat) : Bool :=
  match lim with
  | none => true
  | some l => decide (x ≤ l)

/-- Annex II, Table II-4, footnote (*1): (HC + NOx) x CO^0,784 <= 8,57 with CO <= 20,6 g/kWh and
    HC + NOx <= 2,7 g/kWh. As 0,784 = 98/125, the first condition is computed exactly as
    h^125 x c^98 <= 857^125 x 10^419 with h and c in mg/kWh. -/
def nrsAlternative (m : Measured) : Bool :=
  decide (m.co ≤ 20600) && decide (m.hc + m.nox ≤ 2700) &&
    decide ((m.hc + m.nox) ^ 125 * m.co ^ 98 ≤ 857 ^ 125 * 10 ^ 419)

/-- Annex II, Table II-4: the alternative applies to NRS-v-2b and NRS-v-3. -/
def nrsAlternativeApplies (s : SubCategory) : Bool :=
  s.cat == .NRS && (s.band == 3 || (s.band == 2 && s.letter == .b))

/-- Art. 18(2) and Annex II: the measured emissions meet the Stage V limits of the
    sub-category, with the gaseous-fuel provisions (points 1 to 3) where an A factor is set:
    the HC limit follows the formula, and a combined limit, reduced by 0,19 g/kWh, applies to
    NOx only. -/
def meetsStageV (s : SubCategory) (m : Measured) (handStartAirCooledDI : Bool := false) :
    Bool :=
  match limits s handStartAirCooledDI with
  | none => false
  | some l =>
    let gas : Bool := decide (0 < m.gerBp) && l.aFactor.isSome
    let gasHc := gasHcLimitUg (l.aFactor.getD 0) m.gerBp
    let hcNoxOk : Bool := match l.hcNox with
      | none => true
      | some lim =>
        if gas then decide (m.hc * 1000 ≤ gasHc) && decide (m.nox + 190 ≤ lim)
        else decide (m.hc + m.nox ≤ lim)
    let hcOk : Bool := match l.hc with
      | none => true
      | some lim => if gas then decide (m.hc * 1000 ≤ gasHc) else decide (m.hc ≤ lim)
    ((decide (m.co ≤ l.co) && hcNoxOk) || (nrsAlternativeApplies s && nrsAlternative m)) &&
      hcOk && withinOpt l.nox m.nox && withinOpt l.pm m.pm && withinOpt l.pn m.pn

/-! ## Dates of application (Annex III, Arts. 18, 22, 30, 58(1) to (4)) -/

/-- Annex III: the year of the mandatory date for placing on the market of Stage V engines
    (1 January): 2020 for NRE-5, IWP-4 and IWA-4, 2021 for RLL and RLR, 2019 otherwise. -/
def pomYear (s : SubCategory) : Nat :=
  match s.cat with
  | .NRE => if s.band = 5 then 2020 else 2019
  | .IWP | .IWA => if s.band = 4 then 2020 else 2019
  | .RLL | .RLR => 2021
  | _ => 2019

/-- Annex III: mandatory date for placing on the market of engines. -/
def placingDate (s : SubCategory) : Date := ⟨pomYear s, 1, 1⟩

/-- Annex III: mandatory date for EU type-approval of engines, one year earlier. -/
def approvalDate (s : SubCategory) : Date := ⟨pomYear s - 1, 1, 1⟩

/-- Art. 18(2), Art. 58(1): Stage V limits apply to engines placed on the market on `d`. -/
def stageVPlacingRequired (s : SubCategory) (d : Date) : Bool := decide (placingDate s ≤ d)

/-- Art. 22(3), Art. 58(2): after the approval date only Stage V approvals are granted. -/
def stageVApprovalRequired (s : SubCategory) (d : Date) : Bool := decide (approvalDate s ≤ d)

/-- Art. 58(2) first subparagraph: approvals under the legislation applicable on 5 October 2016
    may be granted until the Annex III approval date. -/
def mayGrantOldApproval (s : SubCategory) (d : Date) : Bool := decide (d < approvalDate s)

/-- Art. 30(2)(a), Art. 58(1) to (4): approvals and placing under the old regime remain possible
    until the Annex III placing date. -/
def mayPlaceOldEngine (s : SubCategory) (d : Date) : Bool := decide (d < placingDate s)

/-- Art. 18(2) second subparagraph, point (c): a family covering several power ranges takes the
    earliest placing year of its sub-categories (2021, the latest Annex III year, for none). -/
def familyPomYear : List SubCategory → Nat
  | [] => 2021
  | s :: ss => min (pomYear s) (familyPomYear ss)

/-! ## Transition engines (Art. 3(31), (32), Art. 58(5) to (8)) -/

/-- Art. 3(30), (33): a production date is a month and a year. -/
structure YearMonth where
  /-- Year. -/
  year : Nat
  /-- Month, 1 to 12. -/
  month : Nat
  deriving DecidableEq, Repr

/-- Art. 3(30), (33): first day of the production month. -/
def YearMonth.first (ym : YearMonth) : Date := ⟨ym.year, ym.month, 1⟩

/-- Art. 58(5) and (7): the six cases of the transition period. -/
inductive TransitionCase where
  /-- Art. 58(5) first subparagraph, (7)(a): RLL and RLR (2021). -/
  | base
  /-- Art. 58(5) second and third subparagraphs, (7)(b): NRE with a 2020 date, small OEM or
      mobile crane. -/
  | smallOemOrCrane
  /-- Art. 58(5) fourth subparagraph, (7)(c): NRS below 19 kW in snow throwers. -/
  | snowThrower
  /-- Art. 58(5) fifth subparagraph, (7)(d): other 2019 dates. -/
  | date2019
  /-- Art. 58(5) sixth subparagraph, (7)(e): other 2020 dates. -/
  | date2020
  deriving DecidableEq, Repr

/-- Art. 58(5): the facts deciding the transition case. -/
structure TransitionFacts where
  /-- Art. 58(5) second subparagraph: total yearly production below 100 machines with
      combustion engines, all OEMs under common control counted as one. -/
  smallOem : Bool := false
  /-- Art. 3(45), Art. 58(5) third subparagraph. -/
  mobileCrane : Bool := false
  /-- Art. 3(46), Art. 58(5) fourth subparagraph. -/
  snowThrower : Bool := false
  deriving Repr

/-- Art. 58(5) second subparagraph: an OEM group is small if the yearly production of all its
    OEMs under common control is below 100 machines. -/
def isSmallOem (groupYearlyProduction : List Nat) : Bool :=
  decide (groupYearlyProduction.foldr (· + ·) 0 < 100)

/-- Art. 58(5): the transition case of a sub-category. -/
def transitionCase (s : SubCategory) (f : TransitionFacts) : TransitionCase :=
  if s.cat = .NRS ∧ s.band = 1 ∧ f.snowThrower = true then .snowThrower
  else if pomYear s = 2019 then .date2019
  else if pomYear s = 2020 then
    (if s.cat = .NRE ∧ (f.smallOem = true ∨ f.mobileCrane = true) then .smallOemOrCrane
     else .date2020)
  else .base

/-- Art. 58(5): extensions in months of the transition period and of the 18-month period. -/
def TransitionCase.extension : TransitionCase → Nat × Nat
  | .base => (0, 0)
  | .smallOemOrCrane => (12, 12)
  | .snowThrower => (24, 24)
  | .date2019 => (12, 12)
  | .date2020 => (9, 6)

/-- Art. 58(7): the limit in months of the period for placing transition engines on the
    market. -/
def TransitionCase.periodMonths : TransitionCase → Nat
  | .base => 24
  | .smallOemOrCrane => 36
  | .snowThrower => 48
  | .date2019 => 36
  | .date2020 => 33

/-- Art. 58(5): months after the start of the transition period within which the machine must
    be produced (18 plus the extension). -/
def TransitionCase.productionMonths (c : TransitionCase) : Nat := 18 + c.extension.2

/-- Art. 58(7): first day after the transition period (Assumption 3). -/
def transitionEnd (s : SubCategory) (f : TransitionFacts) : Date :=
  (placingDate s).addMonths (transitionCase s f).periodMonths

/-- Art. 58(7): last day of the transition period. -/
def lastTransitionDay (s : SubCategory) (f : TransitionFacts) : Date :=
  Date.ofDays ((transitionEnd s f).toDays - 1)

/-- Art. 58(5): first day of the first month in which the machine may no longer be produced
    (Assumption 4). -/
def machineProductionCutoff (s : SubCategory) (f : TransitionFacts) : Date :=
  (placingDate s).addMonths (transitionCase s f).productionMonths

/-- Art. 3(32), Art. 58(6): a transition engine is produced before the Annex III placing date
    and complies with the latest limits applicable on 5 October 2016 (point (a)) or belongs to
    a power range or application not subject to Union limits on that day (points (b), (c)). -/
def isTransitionEngine (s : SubCategory) (engineProduction : YearMonth)
    (latest2016Limits notSubjectIn2016 : Bool) : Bool :=
  decide (engineProduction.first < placingDate s) && (latest2016Limits || notSubjectIn2016)

/-- Art. 58(5) and (7): a transition engine, or the machine in which it is installed, may be
    placed on the market on `placing`: within the transition period and, where installed,
    with a machine produced before the cutoff (Assumption 5). -/
def transitionPlacingAllowed (s : SubCategory) (f : TransitionFacts) (transition : Bool)
    (machineProduction : Option YearMonth) (placing : Date) : Bool :=
  transition && decide (placingDate s ≤ placing) && decide (placing < transitionEnd s f) &&
    (match machineProduction with
     | none => true
     | some ym => decide (ym.first < machineProductionCutoff s f))

/-! ## Replacement engines and other derogations (Arts. 3(11), 34, 58(9) to (12)) -/

/-- Art. 34 and Art. 58: whether Member States must, may or may not authorise. -/
inductive Permission where
  /-- "shall authorise". -/
  | mandatory
  /-- "may authorise". -/
  | optional
  /-- not authorised under that provision. -/
  | notAllowed
  /-- Art. 34(1), (2): the engine is not subject to the Regulation. -/
  | outsideScope
  deriving DecidableEq, Repr

/-- Art. 3(11): an engine exclusively replacing an installed engine and complying with a lower
    stage than the one applicable on the replacement date. -/
def isReplacementEngine (replacesInstalledEngine lowerStage : Bool) : Bool :=
  replacesInstalledEngine && lowerStage

/-- Art. 34(7): replacement RLL or RLR engines. For an original placed on or before
    31 December 2011, upon recognition of significant technical difficulties, with the limits of
    31 December 2011 or stricter; for a later original, with the limits the original had to
    meet. -/
def railReplacement (cat : Category) (originalPlaced : Date) (technicalDifficulties
    meetsReferenceLimits : Bool) : Permission :=
  if (cat = .RLL ∨ cat = .RLR) ∧ meetsReferenceLimits = true then
    (if originalPlaced ≤ ⟨2011, 12, 31⟩ then
      (if technicalDifficulties then .optional else .notAllowed)
     else .optional)
  else .notAllowed

/-- Art. 58(10): replacement NRS engines of 19 kW or more and NRG engines, whose category or
    power range was not type-approved at Union level on 31 December 2016, for 15 years from the
    Annex III placing date. -/
def replacement58_10 (s : SubCategory) (powerW : Nat) (notApproved2016 : Bool)
    (placing : Date) : Permission :=
  if ((s.cat = .NRS ∧ 19000 ≤ powerW) ∨ s.cat = .NRG) ∧ notApproved2016 = true ∧
      placingDate s ≤ placing ∧ placing < (placingDate s).addMonths 180 then .mandatory
  else .notAllowed

/-- Art. 58(11): replacement NRE engines for 20 years from the Annex III placing date:
    (a) 19 to 560 kW, with a stage expired at most 20 years before placing (Assumption 8) and at
    least as stringent as the original; (b) above 560 kW, not type-approved at Union level on
    31 December 2016. -/
def replacement58_11 (s : SubCategory) (powerW : Nat) (stageExpired : Option Date)
    (atLeastOriginal notApproved2016 : Bool) (placing : Date) : Permission :=
  let window := decide (placingDate s ≤ placing) && decide (placing < (placingDate s).addMonths 240)
  let pointA := decide (19000 ≤ powerW) && decide (powerW ≤ 560000) && atLeastOriginal &&
    (match stageExpired with
     | none => true
     | some x => decide (placing ≤ x.addMonths 240))
  let pointB := decide (560000 < powerW) && notApproved2016
  if s.cat = .NRE ∧ window = true ∧ (pointA || pointB) = true then .mandatory else .notAllowed

/-- Art. 58(9): last day for RLL engines above 2 000 kW on an isolated 1 520 mm network. -/
def isolatedNetworkEnd : Date := ⟨2026, 9, 17⟩

/-- Art. 58(9): Member States may authorise RLL engines above 2 000 kW (maximum net power) for
    locomotives running only on a technically isolated 1 520 mm network, meeting at least the
    limits of 31 December 2011, until 17 September 2026. -/
def isolatedNetwork (cat : Category) (maxNetPowerW : Nat) (isolated1520 meets2011 : Bool)
    (placing : Date) : Permission :=
  if cat = .RLL ∧ 2000000 < maxNetPowerW ∧ isolated1520 = true ∧ meets2011 = true ∧
      placing ≤ isolatedNetworkEnd then .optional
  else .notAllowed

/-- Art. 58(12): Member States may disapply the Regulation to engines in cotton harvesting
    machinery until 17 September 2026. -/
def cottonHarvestingOptOut (d : Date) : Bool := decide (d ≤ isolatedNetworkEnd)

/-- Art. 34(2): bodies that are not armed forces. -/
inductive Body where
  /-- Armed forces. -/
  | armedForces
  /-- Fire services. -/
  | fireService
  /-- Civil defence services. -/
  | civilDefence
  /-- Forces maintaining public order. -/
  | publicOrder
  /-- Emergency medical services. -/
  | emergencyMedical
  deriving DecidableEq, Repr

/-- Art. 34(2): only engines for use by the armed forces are exempted. -/
def armedForcesExempt (b : Body) : Bool := b == .armedForces

/-- Arts. 5(3), 34 and 58: the legal basis on which an engine is placed on the market. -/
inductive Route where
  /-- Art. 5(3): EU type-approved engine. -/
  | typeApproved
  /-- Art. 34(1): engine for export to third countries. -/
  | forExport
  /-- Art. 34(2): engine for the armed forces. -/
  | armedForces
  /-- Art. 34(3): engine delivered separately from its after-treatment system. -/
  | separateAftertreatment
  /-- Art. 34(4): temporary placing for field testing. -/
  | fieldTesting
  /-- Art. 34(5): special purpose engine for potentially explosive atmospheres. -/
  | explosiveAtmosphere
  /-- Art. 34(6): special purpose engine for lifeboat launch and recovery. -/
  | lifeboat
  /-- Art. 34(7): replacement RLL or RLR engine. -/
  | railReplacement
  /-- Art. 34(8): RLL or RLR engine of an advanced project. -/
  | railProject
  /-- Art. 58(5): transition engine. -/
  | transition
  /-- Art. 58(9): RLL engine for an isolated 1 520 mm network. -/
  | isolatedNetwork
  /-- Art. 58(10), (11): replacement engine. -/
  | replacement58
  deriving DecidableEq, Repr

/-- Art. 32(2): the statutory marking carries supplementary information for engines of
    points (a) to (e). -/
def supplementaryMarking : Route → Bool
  | .forExport | .armedForces | .explosiveAtmosphere | .lifeboat | .railProject
  | .fieldTesting | .transition | .railReplacement | .replacement58 => true
  | .typeApproved | .separateAftertreatment | .isolatedNetwork => false

/-- Art. 33(1): a temporary marking for engines delivered under Art. 34(3). -/
def temporaryMarking (r : Route) : Bool := r == .separateAftertreatment

/-- Art. 5(4), Art. 34(3) to (8), Art. 58(5), (9) to (11): duty of the Member State; export
    and armed forces engines are outside the Regulation (Art. 34(1), (2)). -/
def routePermission : Route → Permission
  | .typeApproved | .fieldTesting | .explosiveAtmosphere | .replacement58 => .mandatory
  | .separateAftertreatment | .transition => .mandatory
  | .forExport | .armedForces => .outsideScope
  | .lifeboat | .railReplacement | .railProject | .isolatedNetwork => .optional

/-- Art. 34(8): Member States communicate the advanced rail projects by 17 September 2017. -/
def railProjectListDeadline : Date := ⟨2017, 9, 17⟩

/-- Art. 35(2): the three conditions of the new-technology exemption. -/
def newTechnologyConditions (reasonsStated environmentalImplications testsProveIt : Bool) :
    Bool :=
  reasonsStated && environmentalImplications && testsProveIt

/-- Art. 35(4)(c): a provisional approval is valid for at least 36 months. -/
def provisionalMinimumEnd (issued : Date) : Date := issued.addMonths 36

/-- Art. 35(6): revocation six months after the Commission's refusal. -/
def provisionalRevocation (refusal : Date) : Date := refusal.addMonths 6

/-! ## Economic operators and OEMs (Arts. 8 to 17, 37) -/

/-- Art. 8(8), Art. 10(a), Art. 11(3): documents kept for ten years after placing on the
    market. -/
def retentionEnd (placing : Date) : Date := placing.addMonths 120

/-- Art. 17: suppliers and customers notified on request for five years from placing on the
    market. -/
def notificationPeriodEnd (placing : Date) : Date := placing.addMonths 60

/-- Art. 37(1)(a): production report within 45 days following the end of calendar year `y`,
    computed under Regulation 1182/71. -/
def productionReportDue (hol : List Date) (y : Nat) : Date :=
  Reg1182_71.periodEndDate hol ⟨y, 12, 31⟩ (.days 45)

/-- Art. 37(4): production list kept 20 years after the end of validity of the approval. -/
def productionListRetentionEnd (validityEnd : Date) : Date := validityEnd.addMonths 240

/-- Art. 22(6): information package available at least 25 years after the end of validity. -/
def packageRetentionEnd (validityEnd : Date) : Date := validityEnd.addMonths 300

/-- Art. 8(10), (11): a manufacturer established outside the Union appoints a representative for
    type-approval and one (possibly the same) for market surveillance. -/
def representativesOk (establishedInUnion approvalRep surveillanceRep : Bool) : Bool :=
  establishedInUnion || (approvalRep && surveillanceRep)

/-- Art. 11(1), (2): an importer places an engine only if it is type-approved, the certificate
    is available, it bears the statutory marking and it complies with Art. 8(5). -/
def importerMayPlace (typeApproved certificate marking art8_5 : Bool) : Bool :=
  typeApproved && certificate && marking && art8_5

/-- Art. 13(2): a distributor verifies points (a) to (d) before making an engine available. -/
def distributorMayMakeAvailable (art8_5 importerChecks marking instructions : Bool) : Bool :=
  art8_5 && importerChecks && marking && instructions

/-- Art. 15(2): an OEM not following the instructions, or adversely modifying the engine, is
    treated as a manufacturer. -/
def oemTreatedAsManufacturer (followsInstructions adverseModification : Bool) : Bool :=
  !followsInstructions || adverseModification

/-- Art. 16: an importer or distributor marketing under its own name or modifying the engine so
    that compliance may be affected is treated as a manufacturer. -/
def resellerTreatedAsManufacturer (ownName modifiesCompliance : Bool) : Bool :=
  ownName || modifiesCompliance

/-- Art. 15(4) to (6): marking and information duties of OEMs. -/
inductive OemDuty where
  /-- Art. 15(4): duplicate marking where the engine marking is not visible. -/
  | duplicateMarking
  /-- Art. 15(5): machine production date in the marking for transition engines. -/
  | machineProductionDate
  /-- Art. 15(6): assembly information for engines delivered under Art. 34(3). -/
  | assemblyInformation
  deriving DecidableEq, Repr

/-- Art. 15(4) to (6): the OEM duties triggered by the facts. -/
def oemDuties (markingVisible transitionEngine separateAftertreatment : Bool) : List OemDuty :=
  (if markingVisible then [] else [.duplicateMarking]) ++
  (if transitionEngine then [.machineProductionDate] else []) ++
  (if separateAftertreatment then [.assemblyInformation] else [])

/-- Art. 57(2): the infringements subject to penalties, points (a) to (n). -/
inductive Infringement where
  | falseDeclarations | falsifiedTests | withheldData | defeatStrategy | refusedAccess
  | placingWithoutApproval | transitionMisuse | newTechnologyRestriction | modifiedEngine
  | wrongExclusiveUse | specialPurposeMisuse | replacementMisuse | machineryWithoutApproval
  | railProjectRestriction
  deriving DecidableEq, Repr

/-- Art. 57(2): all fourteen infringements. -/
def infringements : List Infringement :=
  [.falseDeclarations, .falsifiedTests, .withheldData, .defeatStrategy, .refusedAccess,
   .placingWithoutApproval, .transitionMisuse, .newTechnologyRestriction, .modifiedEngine,
   .wrongExclusiveUse, .specialPurposeMisuse, .replacementMisuse, .machineryWithoutApproval,
   .railProjectRestriction]

/-! ## Dates of the act (Arts. 34(8), 55, 57, 59, 60, 64, 65) -/

/-- Art. 65(1): publication in OJ L 252 of 16 September 2016. -/
def published : Date := ⟨2016, 9, 16⟩

/-- Art. 65(1): entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 65(2), Art. 64(1): application from 1 January 2017, the date of repeal of Directive
    97/68/EC. -/
def applicationDate : Date := ⟨2017, 1, 1⟩

/-- Art. 65(2): Art. 61 applies from 6 October 2016. -/
def art61Date : Date := ⟨2016, 10, 6⟩

/-- Art. 55(2), as amended by Regulation 2022/992: the delegation runs 10 years from
    6 October 2016. -/
def delegationEnd : Date := (⟨2016, 10, 6⟩ : Date).addMonths 120

/-- Art. 57(1): penalties notified to the Commission by 7 October 2018. -/
def penaltiesNotification : Date := ⟨2018, 10, 7⟩

/-- Art. 59(1), (2): Member States inform by 31 December 2021; Commission report by
    31 December 2022. -/
def reportDates : Date × Date := (⟨2021, 12, 31⟩, ⟨2022, 12, 31⟩)

/-- Art. 60(1) to (3): review reports by 31 December 2018, 2020 and 2025. -/
def reviewDates : List Date := [⟨2018, 12, 31⟩, ⟨2020, 12, 31⟩, ⟨2025, 12, 31⟩]

/-! ## Theorems -/

/-- Annex I, Table I-1: the NRE power range is one of 1 to 7. -/
theorem nreBand_range (p : Nat) : 1 ≤ nreBand p ∧ nreBand p ≤ 7 := by
  unfold nreBand
  repeat' split
  all_goals omega

/-- Annex I, Table I-1: NRE-5 is exactly 56 ≤ P < 130 kW. -/
theorem nreBand_five_iff (p : Nat) : nreBand p = 5 ↔ 56000 ≤ p ∧ p < 130000 := by
  unfold nreBand
  repeat' split
  all_goals omega

/-- Annex I, Table I-1: NRE-6 includes 560 kW; NRE-7 starts above it. -/
theorem nreBand_six_iff (p : Nat) : nreBand p = 6 ↔ 130000 ≤ p ∧ p ≤ 560000 := by
  unfold nreBand
  repeat' split
  all_goals omega

/-- Annex I, Tables I-5, I-6: the inland power range is one of 1 to 4. -/
theorem inlandBand_range (p : Nat) : 1 ≤ inlandBand p ∧ inlandBand p ≤ 4 := by
  unfold inlandBand
  repeat' split
  all_goals omega

/-- Art. 4(1)(2): an NRG engine has a reference power above 560 kW. -/
theorem category_NRG {e : Engine} (h : category e = some .NRG) : 560000 < e.powerW := by
  unfold category residualCategory at h
  split at h
  · simp at h
  · split at h <;> (repeat' split at h) <;> simp_all <;> omega

/-- Art. 2(2)(g), Art. 4(1)(5), (6): inland waterway engines below 19 kW have no category. -/
theorem category_small_inland {e : Engine}
    (hu : e.use = .inlandPropulsion ∨ e.use = .inlandAuxiliary) (hp : e.powerW < 19000) :
    category e = none := by
  unfold category
  rcases hu with hu | hu <;> simp [hu] <;> intro _ <;> omega

/-- Art. 4(1)(9): a CI snowmobile engine is NRE, never SMB. -/
theorem snowmobile_ci {e : Engine} (hu : e.use = .snowmobile) (hi : e.ignition = .ci)
    (hp : e.powerW ≠ 0) : category e = some .NRE := by
  unfold category
  simp [hu, hi, hp]

/-- Art. 4(1)(1)(b): an NRE engine of 560 kW or more may not stand in for IWP. -/
theorem nre_standIn_limit (p : Nat) (h : 560000 ≤ p) (b : Bool) :
    mayStandIn .NRE .IWP p b = false := by
  simp [mayStandIn]
  omega

/-- Art. 4(1): substitution only goes one way: IWA engines may not replace IWP engines. -/
theorem iwa_not_for_iwp (p : Nat) (b : Bool) : mayStandIn .IWA .IWP p b = false := by
  rfl

/-- Annex II, specific provisions, point 1: the gaseous HC limit is at least 0,19 g/kWh. -/
theorem gasHc_lower (a g : Nat) : 190000 ≤ gasHcLimitUg a g := by
  unfold gasHcLimitUg
  exact Nat.le_min.mpr ⟨Nat.le_add_right _ _, Nat.le_add_right _ _⟩

/-- Annex II, specific provisions, point 1: the gaseous HC limit never exceeds 0,19 + A. -/
theorem gasHc_upper (a g : Nat) : gasHcLimitUg a g ≤ 190000 + a * 1000 := by
  unfold gasHcLimitUg
  exact Nat.min_le_right _ _

/-- Annex II, specific provisions, point 1: the gaseous HC limit grows with the GER. -/
theorem gasHc_mono (a : Nat) {g₁ g₂ : Nat} (h : g₁ ≤ g₂) :
    gasHcLimitUg a g₁ ≤ gasHcLimitUg a g₂ := by
  unfold gasHcLimitUg
  have h1 : 3 * a * g₁ ≤ 3 * a * g₂ := Nat.mul_le_mul_left _ h
  have h2 : 3 * a * g₁ / 20 ≤ 3 * a * g₂ / 20 := Nat.div_le_div_right h1
  exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) (by omega), Nat.min_le_right _ _⟩

/-- Helper for Annex II: lower emissions still meet an optional limit. -/
theorem withinOpt_mono {lim : Option Nat} {x y : Nat} (h : withinOpt lim x = true)
    (hy : y ≤ x) : withinOpt lim y = true := by
  cases lim with
  | none => rfl
  | some l => simp [withinOpt] at h ⊢; omega

/-- Annex II, counterexample to monotonicity in power: the NOx limit of NRE-7 (3,50 g/kWh) is
    far above that of NRE-6 (0,40 g/kWh), and NRE-7 has no PN limit. -/
theorem nre_limits_not_monotone :
    (limits ⟨.NRE, .v, 6, .noLetter⟩).bind (·.nox) = some 400 ∧
    (limits ⟨.NRE, .v, 7, .noLetter⟩).bind (·.nox) = some 3500 ∧
    (limits ⟨.NRE, .v, 6, .noLetter⟩).bind (·.pn) = some pnLimit ∧
    (limits ⟨.NRE, .v, 7, .noLetter⟩).bind (·.pn) = none := by
  decide

/-- Annex III: the placing year is 2019, 2020 or 2021. -/
theorem pomYear_cases (s : SubCategory) :
    pomYear s = 2019 ∨ pomYear s = 2020 ∨ pomYear s = 2021 := by
  unfold pomYear
  split <;> (try split) <;> simp

/-- Annex III: the approval date always precedes the placing date. -/
theorem approval_before_placing (s : SubCategory) : approvalDate s < placingDate s := by
  unfold approvalDate placingDate
  rcases pomYear_cases s with h | h | h <;> rw [h] <;> decide

/-- Art. 58(2): whenever an old approval may still be granted, old engines may still be
    placed. -/
theorem oldApproval_implies_oldPlacing (s : SubCategory) (d : Date)
    (h : mayGrantOldApproval s d = true) : mayPlaceOldEngine s d = true := by
  have hs := approval_before_placing s
  simp only [mayGrantOldApproval, mayPlaceOldEngine, decide_eq_true_eq] at h ⊢
  exact Nat.lt_trans h hs

/-- Annex III, counterexample: dates are not monotone in power: NRE-5 (56 to 130 kW) applies
    a year after NRE-6 (130 to 560 kW). -/
theorem nre5_later_than_nre6 :
    pomYear ⟨.NRE, .v, 5, .noLetter⟩ = 2020 ∧ pomYear ⟨.NRE, .v, 6, .noLetter⟩ = 2019 := by
  decide

/-- Art. 18(2)(c): a family takes a date no later than that of any of its sub-categories. -/
theorem familyPomYear_le (subs : List SubCategory) (s : SubCategory) (h : s ∈ subs) :
    familyPomYear subs ≤ pomYear s := by
  induction subs with
  | nil => cases h
  | cons t ts ih =>
    simp only [familyPomYear]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.min_le_left _ _
    · exact Nat.le_trans (Nat.min_le_right _ _) (ih h')

/-- Art. 58(5) and (7): each period of Art. 58(7) is 24 months plus the Art. 58(5)
    extension. -/
theorem periodMonths_eq (c : TransitionCase) : c.periodMonths = 24 + c.extension.1 := by
  cases c <;> rfl

/-- Art. 58(5) and (7): the machine production window ends before the transition period, and
    both are at least as long as in the original text (18 and 24 months). -/
theorem production_within_period (c : TransitionCase) :
    18 ≤ c.productionMonths ∧ c.productionMonths < c.periodMonths ∧ 24 ≤ c.periodMonths := by
  cases c <;> decide

/-- Art. 58(5) and (7): on the Annex III dates, the production cutoff falls before the end of
    the transition period. -/
theorem cutoff_before_end (y : Nat) (hy : y = 2019 ∨ y = 2020 ∨ y = 2021)
    (c : TransitionCase) :
    (Date.mk y 1 1).addMonths c.productionMonths < (Date.mk y 1 1).addMonths c.periodMonths := by
  rcases hy with rfl | rfl | rfl <;> cases c <;> decide

/-- Art. 58(5) and (7): for every sub-category and facts, the production cutoff precedes the end
    of the transition period. -/
theorem machineCutoff_before_end (s : SubCategory) (f : TransitionFacts) :
    machineProductionCutoff s f < transitionEnd s f := by
  unfold machineProductionCutoff transitionEnd placingDate
  exact cutoff_before_end _ (pomYear_cases s) _

/-- Art. 58(5) and (7): the window is an interval: allowed on `d₂` implies allowed on any
    earlier day from the Annex III date. -/
theorem transition_window {s : SubCategory} {f : TransitionFacts} {t : Bool}
    {m : Option YearMonth} {d₁ d₂ : Date} (h : transitionPlacingAllowed s f t m d₂ = true)
    (h₁ : placingDate s ≤ d₁) (h₂ : d₁ ≤ d₂) : transitionPlacingAllowed s f t m d₁ = true := by
  unfold transitionPlacingAllowed at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨ht, _⟩, h3⟩, h4⟩ := h
  exact ⟨⟨⟨ht, h₁⟩, Nat.lt_of_le_of_lt h₂ h3⟩, h4⟩

/-- Art. 58(5), non-vacuity: a 2019 NRE-v-6 transition engine in a machine produced in June
    2021 may be placed on the market on 31 December 2021. -/
theorem transition_witness :
    transitionPlacingAllowed ⟨.NRE, .v, 6, .noLetter⟩ {} true (some ⟨2021, 6⟩)
      ⟨2021, 12, 31⟩ = true := by
  decide

/-- Art. 58(11): replacement engines are never authorised before the Annex III date. -/
theorem replacement_not_before (s : SubCategory) (p : Nat) (x : Option Date) (a b : Bool)
    (d : Date) (h : d < placingDate s) : replacement58_11 s p x a b d = .notAllowed := by
  unfold replacement58_11
  have : decide (placingDate s ≤ d) = false := by
    simp only [decide_eq_false_iff_not]
    exact Nat.not_le_of_lt h
  simp [this]

/-- Art. 34(2): fire services are not armed forces. -/
theorem fire_not_armed : armedForcesExempt .fireService = false := rfl

/-- Art. 57(2): fourteen infringements, points (a) to (n). -/
theorem infringements_length : infringements.length = 14 := rfl

/-- Art. 65(1): the Regulation entered into force on 6 October 2016. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2016, 10, 6⟩ := by decide

end EuLaw.Transport.NonRoadMachinery
