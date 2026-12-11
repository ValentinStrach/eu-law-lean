import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EC) No 715/2007: Euro 5 and Euro 6 emissions of light vehicles

Source: Regulation (EC) No 715/2007 of the European Parliament and of the Council of 20 June 2007
on type approval of motor vehicles with respect to emissions from light passenger and commercial
vehicles (Euro 5 and Euro 6), OJ L 171, 29.6.2007, p. 1,
ELI <http://data.europa.eu/eli/reg/2007/715/oj>, CELEX 32007R0715.

Version used: the consolidated text 02007R0715-20200901, retrieved from CELLAR, which includes
Commission Regulation (EC) No 692/2008 (M1, OJ L 199, 28.7.2008, p. 1: Table 1 of Annex I),
Regulation (EC) No 595/2009 (M2, OJ L 188, 18.7.2009, p. 1), Commission Regulation (EU)
No 566/2011 (M3, OJ L 158, 16.6.2011, p. 1), Commission Regulation (EU) No 459/2012 (M4,
OJ L 142, 1.6.2012, p. 16: Table 2 of Annex I and the particle number column of Table 1) and
Regulation (EU) 2018/858 (M5, OJ L 151, 14.6.2018, p. 1). CELLAR records no later amending act.
Regulation 2018/858 deleted Articles 6 to 9 (access to vehicle repair and maintenance
information, now in Regulation 2018/858) and points 14 and 15 of Article 3, and replaced the
title (which no longer mentions repair and maintenance information): those rules are therefore
not modelled here.

Repeal: the OJ text of Regulation (EU) 2024/1257 (Euro 7), OJ L, 2024/1257, 8.5.2024, was read on
CELLAR in this run. Its Art. 20(1) repeals Regulation 715/2007 with effect from 1 July 2030 and
reads references to it as references to Regulation 2024/1257 (correlation table in its
Annex VI); Art. 21 sets entry into force on the twentieth day after publication (28 May 2024)
and the application dates; Art. 10(4), (5), (6), (7), (9) and (10) set the dates from which
type-approval is refused and registration prohibited for vehicles not complying with Euro 7.
Pending proposals were not checked against their text; none is modelled.

## Units

Masses of pollutants in micrograms per km (`mg 60` is 60 mg/km; 4,5 mg/km is `4500`); particle
numbers in particles per km; reference masses in kg; money in cents.

## Checked figures and rules

* Art. 2(1): categories M1, M2, N1 and N2 with a reference mass not exceeding 2 610 kg;
  Art. 2(2): extension at the manufacturer's request up to 2 840 kg. The categories are those of
  `InternalMarket.VehicleTypeApproval` (Art. 4 of Regulation 2018/858), which replaced Annex II
  to Directive 70/156/EEC.
* Art. 3(2): vehicles designed to fulfil specific social needs: diesel M1 that are (a) special
  purpose vehicles above 2 000 kg, (b) above 2 000 kg for seven or more occupants including the
  driver, M1G excluded from 1 September 2012, or (c) above 1 760 kg built for wheelchair use.
  Art. 3(3): reference mass is the mass in running order less 75 kg plus 100 kg.
  Art. 3(10): defeat device.
* Art. 4(2): in-service conformity checked for up to five years or 100 000 km, whichever is the
  sooner; durability testing for type approval covers 160 000 km.
* Art. 5(2): prohibition of defeat devices and its three exceptions (a) to (c).
* Art. 10(1): from 2 July 2007, no refusal of a vehicle complying with Euro 5 or Euro 6.
  Art. 10(2): Euro 5 for new types from 1 September 2009 (1 September 2010 for N1 class II and
  III and N2). Art. 10(3): Euro 5 for all new vehicles from 1 January 2011 (1 January 2012 for
  N1 class II and III, N2 and social-needs vehicles); social-needs vehicles take the N1 class III
  limits in both. Art. 10(4): Euro 6 for new types from 1 September 2014 (1 September 2015).
  Art. 10(5): Euro 6 for all new vehicles from 1 September 2015 (1 September 2016).
  Art. 10(6): 5,0 mg/km PM from the dates of paragraphs 1 to 3; 4,5 mg/km PM and the particle
  number limit from 1 September 2011 (new types) and 1 January 2013 (all new vehicles).
  Art. 10(7): at the manufacturer's choice, 6 x 10^12 #/km for direct injection positive
  ignition vehicles until three years after the dates of paragraphs 4 and 5.
* Art. 11: replacement pollution control devices must be type approved, except those for
  vehicles approved before component type-approval requirements existed.
* Art. 12: incentives for at least Euro 5 vehicles until the Art. 10(3) dates; incentives
  exclusively for Euro 6 vehicles from the Art. 10(3) dates until the Art. 10(5) dates; amount
  not above the additional cost of the devices, installation included; Art. 18(2): Art. 12
  applies from 2 July 2007.
* Art. 13(1): penalties notified by 2 January 2009; Art. 13(2): the four infringements.
* Art. 17(1): 25 Directives repealed from 2 January 2013.
* Art. 18(1): entry into force on the third day after publication (29 June 2007), so
  2 July 2007; Art. 18(2): application from 3 January 2009, Arts. 10(1) and 12 from
  2 July 2007.
* Annex I, Table 1 (Euro 5) and Table 2 (Euro 6), transcribed cell by cell with their footnotes;
  Table 3 (evaporative emissions, 2,0 g/test); Table 4 (cold start at 266 K, -7 degrees C).
* Regulation 2024/1257, Arts. 10, 20 and 21 (see above).

## Case law (operative parts read on CELLAR in this run)

* C-693/18 X (criminal proceedings, 17 December 2020): point 1, software on the engine controller is an element of
  design; point 2, the emission control system includes upstream technologies such as exhaust
  gas recirculation; point 3, a device detecting test parameters to improve performance during
  approval is a defeat device even if the improvement is occasionally seen in normal use;
  point 4, such a device cannot fall within Art. 5(2)(a), even if it prevents ageing or clogging
  of the engine.
* C-128/20 GSMB Invest, C-134/20 Volkswagen and C-145/20 Porsche Inter Auto (14 July 2022):
  point 1 (C-128/20, C-134/20), a device ensuring compliance only between 15 and 33 degrees C
  and below 1 000 m is a defeat device; point 2, Art. 5(2)(a) applies only if the device strictly
  meets the need to avoid immediate risks of damage or accident to the engine, caused by a
  malfunction of a component, so serious as to give rise to a specific hazard when driving, and
  never to a device operating during most of the year under normal driving conditions;
  C-134/20 point 3, installation after putting into service, in a repair, is irrelevant;
  C-145/20 points 1 and 3, a vehicle with a prohibited defeat device lacks the normal quality and
  the lack of conformity is not minor, even if the consumer would still have bought it.
* C-100/21 Mercedes-Benz Group (21 March 2023): point 1, the rules protect the individual
  purchaser against the manufacturer; point 2, compensation is a matter for national law,
  provided it is adequate.
* C-666/23 (1 August 2025): point 1, no exemption for an unavoidable error based on the type
  approval or on what the authority would have confirmed; point 2, a right to compensation also
  for a device installed by the manufacturer through a software update after approval; point 3,
  deduction of the benefit of use and a cap at 15 % of the purchase price are not precluded,
  provided the compensation is adequate.

## Assumptions

* "Diesel" in Art. 3(2) is read as compression ignition.
* The M1G exclusion of Art. 3(2)(b) is tested at the date of the act concerned (approval or
  registration).
* The "M" row of Annex I covers M1 and M2; social-needs vehicles take the N1 class III row only
  under Euro 5 (Art. 10(2) and (3)); Art. 10(4) and (5) contain no such rule.
* The 5,0 mg/km PM value and the absence of a particle number limit apply, for both tables,
  before the Art. 10(6) dates for the act concerned; footnote (1) to Table 2 (Euro 6 approvals
  before 1 September 2011 under the previous protocol) is read as consistent with that.
* The five-year window of Art. 4(2) runs from first registration.
* A compliance window at least as narrow as the one judged in C-128/20 (15 to 33 degrees C,
  below 1 000 m) is a defeat device; wider windows are left to the input
  `reducesEffectivenessInNormalUse`. A device detecting test conditions is treated as one that
  "systematically improves" performance during approval (C-693/18, points 3 and 4).
* "Most of the year" means more than half of the days of a 365-day year.
* For Euro 7, the small-volume dates of Art. 21 (fifth paragraph) govern both new types and new
  vehicles of small-volume manufacturers (fewer than 450 M2 and M3, or 6 000 N2 and N3, per
  year, Art. 3 of Regulation 2024/1257 read with its definitions). The "Euro 7ext" option of its
  Art. 5(2) (N2 of 3,5 to 5 tonnes derived from an N1 type, approved on N1 requirements) is not
  modelled: such vehicles keep the N2 dates. On those dates, small-volume M2 and N2 vehicles have
  no mandatory regime between 1 July 2030 and 1 July 2031; Art. 20(1), third subparagraph,
  reads references to Regulation 715/2007 as references to Regulation 2024/1257, which may be
  meant to bridge that year.
* The case law addresses only exception (a) of Art. 5(2). A device detecting test conditions
  escapes the prohibition in this model if (b) or (c) holds as an input; no judgment read here
  rules on that combination.
-/

namespace EuLaw.Transport.VehicleEmissions

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-! ## Units -/

/-- Annex I: `x` mg/km expressed in micrograms per km. -/
def mg (x : Nat) : Nat := x * 1000

/-- Annex I, Tables 1 and 2, column L6: 6,0 x 10^11 particles per km. -/
def pn11 : Nat := 600000000000

/-- Art. 10(7) and footnote (3) to Table 2: 6,0 x 10^12 particles per km. -/
def pn12 : Nat := 6000000000000

/-! ## Scope (Art. 2) and definitions (Art. 3) -/

/-- Art. 2(1): the categories covered (M1, M2, N1, N2). -/
def covered : Category → Bool
  | .M1 | .M2 | .N1 | .N2 => true
  | _ => false

/-- Art. 2(1): reference mass ceiling, 2 610 kg. -/
def baseLimitKg : Nat := 2610

/-- Art. 2(2): ceiling for an extension at the manufacturer's request, 2 840 kg. -/
def extendedLimitKg : Nat := 2840

/-- Art. 2(1) and (2): within scope, by category, reference mass and the manufacturer's request
    for an extension. -/
def inScope (c : Category) (referenceMassKg : Nat) (extensionRequested : Bool) : Bool :=
  covered c &&
    (decide (referenceMassKg ≤ baseLimitKg) ||
      (extensionRequested && decide (referenceMassKg ≤ extendedLimitKg)))

/-- Art. 3(3): reference mass, the mass in running order less 75 kg plus 100 kg. -/
def referenceMass (runningOrderKg : Nat) : Nat := runningOrderKg - 75 + 100

/-- Annex I, key: positive ignition (PI) or compression ignition (CI). -/
inductive Ignition where
  /-- PI. -/
  | positive
  /-- CI. -/
  | compression
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): date from which M1G vehicles are excluded, 1 September 2012. -/
def m1gExclusionDate : Date := ⟨2012, 9, 1⟩

/-- Art. 2, Art. 3(2) and Annex I: the facts about a vehicle that the Regulation uses. -/
structure Vehicle where
  /-- Art. 2(1): category. -/
  category : Category
  /-- Art. 3(3): reference mass in kg. -/
  referenceMassKg : Nat
  /-- Annex I: ignition type. -/
  ignition : Ignition
  /-- Art. 3(18), Annex I footnotes: direct injection engine. -/
  directInjection : Bool := false
  /-- Art. 3(2)(a): special purpose vehicle. -/
  specialPurpose : Bool := false
  /-- Art. 3(2)(b): occupants the vehicle is designed to carry, driver included. -/
  occupants : Nat := 5
  /-- Art. 3(2)(b): off-road vehicle of category M1G. -/
  m1g : Bool := false
  /-- Art. 3(2)(c): built for commercial purposes to accommodate wheelchair use inside. -/
  wheelchairCommercial : Bool := false
  /-- Art. 2(2): the manufacturer requested the extension up to 2 840 kg. -/
  extensionRequested : Bool := false
  deriving Repr

/-- Art. 2: the vehicle falls within scope. -/
def Vehicle.inScope (v : Vehicle) : Bool :=
  VehicleEmissions.inScope v.category v.referenceMassKg v.extensionRequested

/-- Art. 3(2): vehicle designed to fulfil specific social needs, at date `d`. -/
def Vehicle.socialNeeds (v : Vehicle) (d : Date) : Bool :=
  decide (v.category = .M1) && decide (v.ignition = .compression) &&
    ((v.specialPurpose && decide (v.referenceMassKg > 2000)) ||
      (decide (v.referenceMassKg > 2000) && decide (v.occupants ≥ 7) &&
        !(v.m1g && decide (m1gExclusionDate ≤ d))) ||
      (decide (v.referenceMassKg > 1760) && v.wheelchairCommercial))

/-! ## Annex I rows -/

/-- Annex I, Tables 1, 2 and 4: the rows (category M; N1 classes I, II, III; N2). -/
inductive RowClass where
  /-- Category M, all. -/
  | M
  /-- N1 class I, RM up to 1 305 kg. -/
  | N1I
  /-- N1 class II, 1 305 < RM up to 1 760 kg. -/
  | N1II
  /-- N1 class III, RM above 1 760 kg. -/
  | N1III
  /-- Category N2, all. -/
  | N2
  deriving DecidableEq, Repr

/-- Annex I: ordering of the rows by looseness of limits (helper for Annex I). -/
def RowClass.rank : RowClass → Nat
  | .M => 0
  | .N1I => 0
  | .N1II => 1
  | .N1III => 2
  | .N2 => 2

/-- Annex I, Table 1: the N1 class by reference mass (I up to 1 305 kg, II up to 1 760 kg, III
    above). -/
def n1Class (rm : Nat) : RowClass :=
  if rm ≤ 1305 then .N1I else if rm ≤ 1760 then .N1II else .N1III

/-- Annex I: the row of a category (M1 and M2 in row M). -/
def rowClass (c : Category) (rm : Nat) : Option RowClass :=
  match c with
  | .M1 => some .M
  | .M2 => some .M
  | .N1 => some (n1Class rm)
  | .N2 => some .N2
  | _ => none

/-- Art. 10(2) to (5): the later dates apply to N1 class II and III and to N2. -/
def RowClass.lagged : RowClass → Bool
  | .N1II | .N1III | .N2 => true
  | _ => false

/-- Art. 10(2) to (5): whether the vehicle takes the later dates. -/
def Vehicle.lagged (v : Vehicle) : Bool :=
  match rowClass v.category v.referenceMassKg with
  | some r => r.lagged
  | none => false

/-- Helper for Annex I: the N1 class is monotone in the reference mass. -/
theorem n1Class_mono {a b : Nat} (h : a ≤ b) : (n1Class a).rank ≤ (n1Class b).rank := by
  unfold n1Class
  repeat' split
  all_goals (simp only [RowClass.rank] <;> omega)

/-! ## Annex I, Tables 1 and 2 -/

/-- Annex I: the pollutants of Tables 1 and 2 (columns L1 to L6). -/
inductive Pollutant where
  /-- L1, carbon monoxide. -/
  | co
  /-- L2, total hydrocarbons. -/
  | thc
  /-- L3, non-methane hydrocarbons. -/
  | nmhc
  /-- L4, oxides of nitrogen. -/
  | nox
  /-- L2 + L4, combined hydrocarbons and oxides of nitrogen. -/
  | thcNox
  /-- L5, particulate matter mass. -/
  | pm
  /-- L6, particle number. -/
  | pn
  deriving DecidableEq, Repr

/-- Annex I: all pollutants of Tables 1 and 2. -/
def allPollutants : List Pollutant := [.co, .thc, .nmhc, .nox, .thcNox, .pm, .pn]

/-- Annex I, Tables 1 and 2: one row, PI and CI cell for each column; `none` transcribes a dash.
    Masses in micrograms per km, particle numbers per km. -/
structure Row where
  /-- L1 PI. -/
  coPI : Option Nat
  /-- L1 CI. -/
  coCI : Option Nat
  /-- L2 PI. -/
  thcPI : Option Nat
  /-- L2 CI. -/
  thcCI : Option Nat
  /-- L3 PI. -/
  nmhcPI : Option Nat
  /-- L3 CI. -/
  nmhcCI : Option Nat
  /-- L4 PI. -/
  noxPI : Option Nat
  /-- L4 CI. -/
  noxCI : Option Nat
  /-- L2 + L4 PI. -/
  thcNoxPI : Option Nat
  /-- L2 + L4 CI. -/
  thcNoxCI : Option Nat
  /-- L5 PI (direct injection only). -/
  pmPI : Option Nat
  /-- L5 CI. -/
  pmCI : Option Nat
  /-- L6 PI. -/
  pnPI : Option Nat
  /-- L6 CI. -/
  pnCI : Option Nat
  deriving DecidableEq, Repr

/-- Annex I: the cell of a row for an ignition type and a pollutant. -/
def Row.cell (r : Row) : Ignition → Pollutant → Option Nat
  | .positive, .co => r.coPI
  | .compression, .co => r.coCI
  | .positive, .thc => r.thcPI
  | .compression, .thc => r.thcCI
  | .positive, .nmhc => r.nmhcPI
  | .compression, .nmhc => r.nmhcCI
  | .positive, .nox => r.noxPI
  | .compression, .nox => r.noxCI
  | .positive, .thcNox => r.thcNoxPI
  | .compression, .thcNox => r.thcNoxCI
  | .positive, .pm => r.pmPI
  | .compression, .pm => r.pmCI
  | .positive, .pn => r.pnPI
  | .compression, .pn => r.pnCI

/-- Annex I, Table 1 (Euro 5, as replaced by Regulation 692/2008 and 459/2012), row by row. The
    PM cells read "5,0/4,5": the 4,5 mg/km value is recorded and the 5,0 value is applied by
    `applicableLimit` under Art. 10(6). -/
def euro5Row : RowClass → Row
  | .M =>
    { coPI := some (mg 1000), coCI := some (mg 500), thcPI := some (mg 100), thcCI := none,
      nmhcPI := some (mg 68), nmhcCI := none, noxPI := some (mg 60), noxCI := some (mg 180),
      thcNoxPI := none, thcNoxCI := some (mg 230), pmPI := some 4500, pmCI := some 4500,
      pnPI := none, pnCI := some pn11 }
  | .N1I =>
    { coPI := some (mg 1000), coCI := some (mg 500), thcPI := some (mg 100), thcCI := none,
      nmhcPI := some (mg 68), nmhcCI := none, noxPI := some (mg 60), noxCI := some (mg 180),
      thcNoxPI := none, thcNoxCI := some (mg 230), pmPI := some 4500, pmCI := some 4500,
      pnPI := none, pnCI := some pn11 }
  | .N1II =>
    { coPI := some (mg 1810), coCI := some (mg 630), thcPI := some (mg 130), thcCI := none,
      nmhcPI := some (mg 90), nmhcCI := none, noxPI := some (mg 75), noxCI := some (mg 235),
      thcNoxPI := none, thcNoxCI := some (mg 295), pmPI := some 4500, pmCI := some 4500,
      pnPI := none, pnCI := some pn11 }
  | .N1III =>
    { coPI := some (mg 2270), coCI := some (mg 740), thcPI := some (mg 160), thcCI := none,
      nmhcPI := some (mg 108), nmhcCI := none, noxPI := some (mg 82), noxCI := some (mg 280),
      thcNoxPI := none, thcNoxCI := some (mg 350), pmPI := some 4500, pmCI := some 4500,
      pnPI := none, pnCI := some pn11 }
  | .N2 =>
    { coPI := some (mg 2270), coCI := some (mg 740), thcPI := some (mg 160), thcCI := none,
      nmhcPI := some (mg 108), nmhcCI := none, noxPI := some (mg 82), noxCI := some (mg 280),
      thcNoxPI := none, thcNoxCI := some (mg 350), pmPI := some 4500, pmCI := some 4500,
      pnPI := none, pnCI := some pn11 }

/-- Annex I, Table 2 (Euro 6, as replaced by Regulation 459/2012), row by row. -/
def euro6Row : RowClass → Row
  | .M =>
    { coPI := some (mg 1000), coCI := some (mg 500), thcPI := some (mg 100), thcCI := none,
      nmhcPI := some (mg 68), nmhcCI := none, noxPI := some (mg 60), noxCI := some (mg 80),
      thcNoxPI := none, thcNoxCI := some (mg 170), pmPI := some 4500, pmCI := some 4500,
      pnPI := some pn11, pnCI := some pn11 }
  | .N1I =>
    { coPI := some (mg 1000), coCI := some (mg 500), thcPI := some (mg 100), thcCI := none,
      nmhcPI := some (mg 68), nmhcCI := none, noxPI := some (mg 60), noxCI := some (mg 80),
      thcNoxPI := none, thcNoxCI := some (mg 170), pmPI := some 4500, pmCI := some 4500,
      pnPI := some pn11, pnCI := some pn11 }
  | .N1II =>
    { coPI := some (mg 1810), coCI := some (mg 630), thcPI := some (mg 130), thcCI := none,
      nmhcPI := some (mg 90), nmhcCI := none, noxPI := some (mg 75), noxCI := some (mg 105),
      thcNoxPI := none, thcNoxCI := some (mg 195), pmPI := some 4500, pmCI := some 4500,
      pnPI := some pn11, pnCI := some pn11 }
  | .N1III =>
    { coPI := some (mg 2270), coCI := some (mg 740), thcPI := some (mg 160), thcCI := none,
      nmhcPI := some (mg 108), nmhcCI := none, noxPI := some (mg 82), noxCI := some (mg 125),
      thcNoxPI := none, thcNoxCI := some (mg 215), pmPI := some 4500, pmCI := some 4500,
      pnPI := some pn11, pnCI := some pn11 }
  | .N2 =>
    { coPI := some (mg 2270), coCI := some (mg 740), thcPI := some (mg 160), thcCI := none,
      nmhcPI := some (mg 108), nmhcCI := none, noxPI := some (mg 82), noxCI := some (mg 125),
      thcNoxPI := none, thcNoxCI := some (mg 215), pmPI := some 4500, pmCI := some 4500,
      pnPI := some pn11, pnCI := some pn11 }

/-- Annex I: the two emission stages (Table 1, Euro 5; Table 2, Euro 6). -/
inductive Stage where
  /-- Table 1. -/
  | euro5
  /-- Table 2. -/
  | euro6
  deriving DecidableEq, Repr

/-- Annex I: the table of a stage. -/
def table : Stage → RowClass → Row
  | .euro5 => euro5Row
  | .euro6 => euro6Row

/-- Annex I, Table 3: evaporative emissions, 2,0 g per test (in mg per test). -/
def evaporativeLimitMgPerTest : Nat := 2000

/-- Annex I, Table 4: cold start test at 266 K (-7 degrees C), CO and HC limits in micrograms
    per km (15 g/km is `mg 15000`). -/
def coldStartLimits : RowClass → Nat × Nat
  | .M => (mg 15000, mg 1800)
  | .N1I => (mg 15000, mg 1800)
  | .N1II => (mg 24000, mg 2700)
  | .N1III => (mg 30000, mg 3200)
  | .N2 => (mg 30000, mg 3200)

/-- Helper for Annex I: `a` is no looser than `b` where both cells have a value. -/
def leBoth : Option Nat → Option Nat → Bool
  | some a, some b => decide (a ≤ b)
  | _, _ => true

/-- Helper for Annex I: `a` is strictly tighter than `b`, both with a value. -/
def strictlyTighter : Option Nat → Option Nat → Bool
  | some a, some b => decide (a < b)
  | _, _ => false

/-- Annex I: no Euro 6 cell is looser than the corresponding Euro 5 cell. -/
theorem euro6_le_euro5 (r : RowClass) (i : Ignition) (p : Pollutant) :
    leBoth ((table .euro6 r).cell i p) ((table .euro5 r).cell i p) = true := by
  cases r <;> cases i <;> cases p <;> decide

/-- Annex I: Euro 6 tightens the diesel (CI) NOx limit in every row. -/
theorem euro6_tightens_diesel_nox (r : RowClass) :
    strictlyTighter ((table .euro6 r).noxCI) ((table .euro5 r).noxCI) = true := by
  cases r <;> decide

/-- Annex I: apart from the CI NOx and THC + NOx cells, the new PI particle number limit and the
    PM cells (Table 1 reads "5,0/4,5", Table 2 "4,5"), every Euro 6 cell equals its Euro 5
    cell. -/
theorem euro6_same_elsewhere (r : RowClass) (i : Ignition) (p : Pollutant)
    (hp : p ≠ .nox ∧ p ≠ .thcNox ∧ p ≠ .pn ∧ p ≠ .pm) :
    (table .euro6 r).cell i p = (table .euro5 r).cell i p := by
  cases r <;> cases i <;> cases p <;> simp_all <;> decide

/-- Annex I: rows M and N1 class I are identical, and so are N1 class III and N2. -/
theorem rows_identical (s : Stage) :
    table s .M = table s .N1I ∧ table s .N1III = table s .N2 := by
  cases s <;> decide

/-- Annex I: limits never tighten from N1 class I to II to III. -/
theorem n1_classes_mono (s : Stage) (i : Ignition) (p : Pollutant) :
    leBoth ((table s .N1I).cell i p) ((table s .N1II).cell i p) = true ∧
      leBoth ((table s .N1II).cell i p) ((table s .N1III).cell i p) = true := by
  cases s <;> cases i <;> cases p <;> decide

/-- Annex I: diesel vehicles have no separate THC or NMHC limit (dashes), only THC + NOx. -/
theorem ci_no_thc (s : Stage) (r : RowClass) :
    (table s r).thcCI = none ∧ (table s r).nmhcCI = none ∧ (table s r).thcNoxCI ≠ none := by
  cases s <;> cases r <;> decide

/-! ## Art. 10: application dates -/

/-- Art. 10: the act regulated, approval of a new type or registration, sale or entry into
    service of a new vehicle. -/
inductive Act where
  /-- Art. 10(2), (4): EC or national type approval of a new type. -/
  | newType
  /-- Art. 10(3), (5): registration, sale or entry into service of a new vehicle. -/
  | newVehicle
  deriving DecidableEq, Repr

/-- Art. 10(1) and Art. 18(2): voluntary Euro 5 or Euro 6 approval from 2 July 2007. -/
def voluntaryDate : Date := ⟨2007, 7, 2⟩

/-- Art. 10(2) and (3): Euro 5 dates, by lag (N1 class II and III, N2) and social needs. -/
def euro5DateOf (lag social : Bool) : Act → Date
  | .newType => if lag then ⟨2010, 9, 1⟩ else ⟨2009, 9, 1⟩
  | .newVehicle => if lag || social then ⟨2012, 1, 1⟩ else ⟨2011, 1, 1⟩

/-- Art. 10(4) and (5): Euro 6 dates, by lag (N1 class II and III, N2). -/
def euro6DateOf (lag : Bool) : Act → Date
  | .newType => if lag then ⟨2015, 9, 1⟩ else ⟨2014, 9, 1⟩
  | .newVehicle => if lag then ⟨2016, 9, 1⟩ else ⟨2015, 9, 1⟩

/-- Art. 10(2) and (3): the Euro 5 date of a vehicle at date `d`. -/
def euro5Date (v : Vehicle) (a : Act) (d : Date) : Date :=
  euro5DateOf v.lagged (v.socialNeeds d) a

/-- Art. 10(4) and (5): the Euro 6 date of a vehicle. -/
def euro6Date (v : Vehicle) (a : Act) : Date := euro6DateOf v.lagged a

/-- Art. 10(2) to (5): the stage whose limits are mandatory for the act at date `d`. -/
def requiredStage (v : Vehicle) (a : Act) (d : Date) : Option Stage :=
  if euro6Date v a ≤ d then some .euro6
  else if euro5Date v a d ≤ d then some .euro5
  else none

/-- Art. 10(1): from 2 July 2007 national authorities may not refuse a vehicle complying with
    Euro 5 or Euro 6 on emission grounds. -/
def mayNotRefuse (d : Date) (compliesEuro5OrEuro6 : Bool) : Bool :=
  decide (voluntaryDate ≤ d) && compliesEuro5OrEuro6

/-- Art. 10: every Euro 5 date precedes the corresponding Euro 6 date. -/
theorem euro5_before_euro6 (lag social : Bool) (a : Act) :
    euro5DateOf lag social a < euro6DateOf lag a := by
  cases lag <;> cases social <;> cases a <;> decide

/-- Art. 10: new types are always caught no later than new vehicles. -/
theorem newType_first (lag social : Bool) :
    euro5DateOf lag social .newType < euro5DateOf lag social .newVehicle ∧
      euro6DateOf lag .newType < euro6DateOf lag .newVehicle := by
  cases lag <;> cases social <;> decide

/-- Art. 10(2) to (5): the lagged classes get exactly one more year for Euro 6. -/
theorem euro6_lag_one_year (a : Act) :
    euro6DateOf true a = (euro6DateOf false a).addMonths 12 := by
  cases a <;> decide

/-- Art. 10(4) and (5): once Euro 6 is required, it stays required. -/
theorem euro6_required_mono (v : Vehicle) (a : Act) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h₁ : requiredStage v a d₁ = some .euro6) : requiredStage v a d₂ = some .euro6 := by
  unfold requiredStage at *
  by_cases hc : euro6Date v a ≤ d₁
  · have : euro6Date v a ≤ d₂ := Nat.le_trans hc h
    simp [this]
  · simp only [hc, ↓reduceIte] at h₁
    split at h₁ <;> simp at h₁

/-! ## Art. 10(6), (7): particulates, and the applicable limit -/

/-- Art. 10(6), second subparagraph: 4,5 mg/km PM and the particle number limit from
    1 September 2011 for new types. -/
def pm45TypeDate : Date := ⟨2011, 9, 1⟩

/-- Art. 10(6), second subparagraph: the same for all new vehicles from 1 January 2013. -/
def pm45VehicleDate : Date := ⟨2013, 1, 1⟩

/-- Art. 10(6): whether the 4,5 mg/km PM value and the particle number limit apply. -/
def newPmRegime (a : Act) (d : Date) : Bool :=
  match a with
  | .newType => decide (pm45TypeDate ≤ d)
  | .newVehicle => decide (pm45VehicleDate ≤ d)

/-- Art. 10(7) and footnote (3) to Table 2: end of the 6 x 10^12 option, three years after the
    Art. 10(4) or (5) date. -/
def pnOptionEnd (v : Vehicle) (a : Act) : Date := (euro6Date v a).addMonths 36

/-- Art. 10(2), (3) and Annex I: the row whose limits apply (N1 class III for social-needs
    vehicles under Euro 5). -/
def limitRow (v : Vehicle) (s : Stage) (d : Date) : Option RowClass :=
  if s = .euro5 ∧ v.socialNeeds d = true then some .N1III
  else rowClass v.category v.referenceMassKg

/-- Annex I with Art. 10(6), (7) and the footnotes: the limit applicable to a vehicle for a
    pollutant, at stage `s`, for act `a` at date `d`; `pnOption` is the manufacturer's choice
    under Art. 10(7). `none` means no limit. -/
def applicableLimit (v : Vehicle) (s : Stage) (a : Act) (d : Date) (pnOption : Bool)
    (p : Pollutant) : Option Nat :=
  match limitRow v s d with
  | none => none
  | some r =>
    let cell := (table s r).cell v.ignition p
    let indirectPI := v.ignition = .positive ∧ v.directInjection = false
    match p with
    | .pm =>
      if indirectPI then none
      else if newPmRegime a d then cell
      else cell.map (fun _ => 5000)
    | .pn =>
      if indirectPI then none
      else if newPmRegime a d = false then none
      else if s = .euro6 ∧ v.ignition = .positive ∧ pnOption = true ∧ d < pnOptionEnd v a
        then some pn12
      else cell
    | _ => cell

/-- Annex I: a measured value respects a limit (`none`: no limit). -/
def withinLimit : Option Nat → Nat → Bool
  | none, _ => true
  | some l, m => decide (m ≤ l)

/-- Art. 4(1) and Annex I: the measured emissions `m` meet every limit of stage `s`. -/
def compliesStage (v : Vehicle) (s : Stage) (a : Act) (d : Date) (pnOption : Bool)
    (m : Pollutant → Nat) : Bool :=
  allPollutants.all fun p => withinLimit (applicableLimit v s a d pnOption p) (m p)

/-- Annex I, footnotes (1) to Table 1 and (2) to Table 2: indirect injection petrol vehicles
    have no particulate limit. -/
theorem indirect_pi_no_pm (v : Vehicle) (s : Stage) (a : Act) (d : Date) (o : Bool)
    (hi : v.ignition = .positive) (hd : v.directInjection = false) :
    applicableLimit v s a d o .pm = none ∧ applicableLimit v s a d o .pn = none := by
  unfold applicableLimit
  split <;> simp [hi, hd]

/-! ## Art. 3(10) and Art. 5(2): defeat devices, with the case law -/

/-- Art. 3(10) and Art. 5(2), read with C-693/18, C-128/20, C-134/20 and C-145/20: the facts
    about a device. -/
structure Device where
  /-- Art. 3(10): element of design (software on the engine controller counts, C-693/18
      point 1). -/
  elementOfDesign : Bool
  /-- Art. 3(10): senses temperature, speed, RPM, gear, manifold vacuum or another parameter. -/
  sensesParameter : Bool
  /-- Art. 3(10): activates, modulates, delays or deactivates part of the emission control
      system, upstream (EGR) or downstream (C-693/18 point 2). -/
  actsOnEmissionControl : Bool
  /-- Art. 3(10): reduces effectiveness under conditions reasonably expected in normal use. -/
  reducesEffectivenessInNormalUse : Bool
  /-- C-693/18 points 3 and 4: detects approval test conditions to improve performance then. -/
  detectsTestConditions : Bool := false
  /-- C-128/20 and C-134/20 point 1: compliance only within this window (lowest and highest
      outside temperature in degrees C, highest altitude in m). -/
  complianceWindow : Option (Int × Int × Nat) := none
  /-- Art. 5(2)(a) as read in C-128/20, C-134/20, C-145/20 point 2: strictly meets the need to
      avoid immediate risks of damage or accident to the engine, caused by a malfunction of a
      component, so serious as to give rise to a specific hazard when driving. -/
  strictlyNeededAgainstImmediateRisk : Bool := false
  /-- C-128/20, C-134/20, C-145/20 point 2: days per year on which it operates under normal
      driving conditions. -/
  operatingDaysPerYear : Nat := 0
  /-- Art. 5(2)(b): does not function beyond the requirements of engine starting. -/
  onlyEngineStarting : Bool := false
  /-- Art. 5(2)(c): the conditions are substantially included in the test procedures for
      evaporative and average tailpipe emissions. -/
  conditionsInTestProcedures : Bool := false
  /-- C-134/20 point 3: installed after entry into service, during a repair (irrelevant). -/
  installedInRepair : Bool := false
  deriving Repr

/-- C-128/20 and C-134/20 point 1: a window at least as narrow as 15 to 33 degrees C and below
    1 000 m. -/
def narrowWindow : Option (Int × Int × Nat) → Bool
  | none => false
  | some (lo, hi, alt) => decide (15 ≤ lo) && decide (hi ≤ 33) && decide (alt ≤ 1000)

/-- Art. 3(10), with C-693/18 and C-128/20: the device is a defeat device. -/
def Device.isDefeatDevice (x : Device) : Bool :=
  x.elementOfDesign && x.sensesParameter && x.actsOnEmissionControl &&
    (x.reducesEffectivenessInNormalUse || x.detectsTestConditions ||
      narrowWindow x.complianceWindow)

/-- C-128/20, C-134/20 and C-145/20 point 2: operating during most of the year. -/
def mostOfYear (days : Nat) : Bool := decide (365 < 2 * days)

/-- Art. 5(2)(a), as interpreted in C-693/18 point 4 and C-128/20, C-134/20, C-145/20 point 2. -/
def Device.exceptionA (x : Device) : Bool :=
  x.strictlyNeededAgainstImmediateRisk && !x.detectsTestConditions &&
    !mostOfYear x.operatingDaysPerYear

/-- Art. 5(2): one of the three exceptions applies. -/
def Device.excepted (x : Device) : Bool :=
  x.exceptionA || x.onlyEngineStarting || x.conditionsInTestProcedures

/-- Art. 5(2): the use of the device is prohibited. -/
def Device.prohibited (x : Device) : Bool := x.isDefeatDevice && !x.excepted

/-- C-693/18 point 4: a device improving performance during approval tests never benefits from
    Art. 5(2)(a). -/
theorem test_detection_not_exceptionA (x : Device) (h : x.detectsTestConditions = true) :
    x.exceptionA = false := by
  simp [Device.exceptionA, h]

/-- C-128/20, C-134/20, C-145/20 point 2: a device operating most of the year never benefits
    from Art. 5(2)(a). -/
theorem most_of_year_not_exceptionA (x : Device) (h : mostOfYear x.operatingDaysPerYear = true) :
    x.exceptionA = false := by
  simp [Device.exceptionA, h]

/-- C-128/20 and C-134/20 point 1: a thermal window of 15 to 33 degrees C below 1 000 m makes a
    defeat device of any design element acting on the emission control system. -/
theorem thermal_window_is_defeat (x : Device) (h1 : x.elementOfDesign = true)
    (h2 : x.sensesParameter = true) (h3 : x.actsOnEmissionControl = true)
    (hw : x.complianceWindow = some (15, 33, 1000)) : x.isDefeatDevice = true := by
  simp [Device.isDefeatDevice, h1, h2, h3, hw, narrowWindow]

/-- C-134/20 point 3: installation in a repair after entry into service does not change the
    prohibition. -/
theorem repair_irrelevant (x : Device) (b : Bool) :
    ({ x with installedInRepair := b }).prohibited = x.prohibited := rfl

/-- Art. 5(2): a test-cycle device without (b) or (c) is prohibited (C-693/18). -/
theorem test_cycle_device_prohibited (x : Device) (h1 : x.elementOfDesign = true)
    (h2 : x.sensesParameter = true) (h3 : x.actsOnEmissionControl = true)
    (ht : x.detectsTestConditions = true) (hb : x.onlyEngineStarting = false)
    (hc : x.conditionsInTestProcedures = false) : x.prohibited = true := by
  simp [Device.prohibited, Device.isDefeatDevice, Device.excepted, Device.exceptionA,
    h1, h2, h3, ht, hb, hc]

/-! ## Civil consequences (C-145/20, C-100/21, C-666/23) -/

/-- C-145/20 point 1, on Art. 2(2)(d) of Directive 1999/44/EC: a vehicle fitted with a prohibited
    defeat device (Art. 5(2)) does not show the normal quality, even with a valid type
    approval. -/
def lacksNormalQuality (prohibitedDevice _validTypeApproval : Bool) : Bool := prohibitedDevice

/-- C-145/20 point 3, on Art. 3(6) of Directive 1999/44/EC: classification of the lack of
    conformity as minor is excluded where a defeat device prohibited by Art. 5(2) is present,
    whatever the consumer would have done. -/
def minorExcluded (prohibitedDevice _wouldStillHaveBought : Bool) : Bool := prohibitedDevice

/-- C-100/21 and C-666/23: a purchaser's claim against the manufacturer. -/
structure Claim where
  /-- Art. 5(2): the vehicle has a prohibited defeat device. -/
  prohibitedDevice : Bool
  /-- C-100/21 point 2: the purchaser suffered loss or damage. -/
  lossSuffered : Bool
  /-- C-666/23 point 2: installed by the manufacturer, at production or through a later
      software update. -/
  installedByManufacturer : Bool
  /-- C-666/23 point 1: the authority granted type approval or would have confirmed. -/
  approvalOrConfirmation : Bool := false
  /-- C-666/23 point 3: purchase price in cents. -/
  priceCents : Nat
  deriving Repr

/-- C-100/21 point 1 and C-666/23 points 1 and 2: EU law requires a right to compensation. -/
def Claim.rightRequired (c : Claim) : Bool :=
  c.prohibitedDevice && c.lossSuffered && c.installedByManufacturer

/-- C-666/23 point 1: type approval or the authority's view gives no unavoidable-error
    defence. -/
theorem approval_no_defence (c : Claim) (b : Bool) :
    ({ c with approvalOrConfirmation := b }).rightRequired = c.rightRequired := rfl

/-- C-666/23 point 3: a cap at 15 % of the purchase price, in cents, is not precluded, provided
    the compensation is adequate (a question of national law, C-100/21 point 2). -/
def fifteenPercentCap (c : Claim) : Nat := c.priceCents * 15 / 100

/-! ## Art. 4(2): durability and in-service conformity -/

/-- Art. 4(2): durability testing for type approval covers 160 000 km. -/
def durabilityKm : Nat := 160000

/-- Art. 4(2): in-service conformity is checked up to 100 000 km. -/
def inServiceMaxKm : Nat := 100000

/-- Art. 4(2): or up to five years (60 months), whichever is the sooner. -/
def inServiceMaxMonths : Nat := 60

/-- Art. 4(2): a check at `check` of a vehicle first registered at `firstReg` with `km` on the
    odometer falls within the in-service conformity period. -/
def inServiceWindow (firstReg check : Date) (km : Nat) : Bool :=
  decide (check ≤ firstReg.addMonths inServiceMaxMonths) && decide (km ≤ inServiceMaxKm)

/-- Art. 4(2): the in-service distance is shorter than the durability distance. -/
theorem inService_lt_durability : inServiceMaxKm < durabilityKm := by decide

/-- Art. 4(2): "whichever is the sooner": a vehicle within the window at a higher mileage is
    within it at a lower one. -/
theorem inServiceWindow_km_mono {f c : Date} {k₁ k₂ : Nat} (hk : k₁ ≤ k₂)
    (h : inServiceWindow f c k₂ = true) : inServiceWindow f c k₁ = true := by
  simp only [inServiceWindow, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-! ## Art. 11: replacement pollution control devices -/

/-- Art. 11(1) to (3): sale or installation of a new replacement pollution control device is
    allowed if it is of an approved type, or if it is for a vehicle approved before component
    type-approval requirements were adopted. -/
def replacementAllowed (forPreComponentVehicle typeApproved : Bool) : Bool :=
  forPreComponentVehicle || typeApproved

/-! ## Art. 12: financial incentives -/

/-- Art. 12(1): the two kinds of incentive scheme. -/
inductive Scheme where
  /-- Second subparagraph: vehicles complying at least with Table 1. -/
  | atLeastEuro5
  /-- Third subparagraph: vehicles complying exclusively with Table 2. -/
  | exclusivelyEuro6
  deriving DecidableEq, Repr

/-- Art. 12(1) and Art. 18(2): the scheme is valid for the vehicle at date `d`. -/
def incentiveWindow (v : Vehicle) (s : Scheme) (d : Date) : Bool :=
  match s with
  | .atLeastEuro5 => decide (voluntaryDate ≤ d) && decide (d < euro5Date v .newVehicle d)
  | .exclusivelyEuro6 =>
    decide (euro5Date v .newVehicle d ≤ d) && decide (d < euro6Date v .newVehicle)

/-- Art. 12(3): the incentive does not exceed the additional cost of the devices, installation
    included. -/
def incentiveAmountOk (incentiveCents extraCostCents : Nat) : Bool :=
  decide (incentiveCents ≤ extraCostCents)

/-- Art. 12(1): the two incentive windows never overlap. -/
theorem incentive_windows_disjoint (v : Vehicle) (d : Date) :
    ¬ (incentiveWindow v .atLeastEuro5 d = true ∧ incentiveWindow v .exclusivelyEuro6 d = true) := by
  intro ⟨h1, h2⟩
  simp only [incentiveWindow, Bool.and_eq_true, decide_eq_true_eq] at h1 h2
  have a : d.toDays < (euro5Date v .newVehicle d).toDays := h1.2
  have b : (euro5Date v .newVehicle d).toDays ≤ d.toDays := h2.1
  omega

/-! ## Art. 13: penalties -/

/-- Art. 13(2): the infringements subject to penalties. -/
inductive Infringement where
  /-- (a) false declarations in approval or recall procedures. -/
  | falseDeclarations
  /-- (b) falsifying test results for type approval or in-service conformity. -/
  | falsifiedTests
  /-- (c) withholding data that could lead to recall or withdrawal of approval. -/
  | withholdingData
  /-- (d) use of defeat devices. -/
  | defeatDevices
  deriving DecidableEq, Repr

/-- Art. 13(2): the list of infringements. -/
def infringements : List Infringement :=
  [.falseDeclarations, .falsifiedTests, .withholdingData, .defeatDevices]

/-- Art. 13(2): the list is complete. -/
theorem infringements_complete (i : Infringement) : i ∈ infringements := by
  cases i <;> decide

/-- Art. 13(1): Member States notify their penalty provisions by 2 January 2009. -/
def penaltiesNotifiedBy : Date := ⟨2009, 1, 2⟩

/-! ## Arts. 17 and 18: repeal, entry into force, application -/

/-- Art. 17(1): the 25 Directives repealed. -/
def repealedDirectives : List String :=
  ["70/220/EEC", "72/306/EEC", "74/290/EEC", "77/102/EEC", "78/665/EEC", "80/1268/EEC",
    "83/351/EEC", "88/76/EEC", "88/436/EEC", "89/458/EEC", "91/441/EEC", "93/59/EEC",
    "93/116/EC", "94/12/EC", "96/44/EC", "96/69/EC", "98/69/EC", "98/77/EC", "1999/100/EC",
    "1999/102/EC", "2001/1/EC", "2001/100/EC", "2002/80/EC", "2003/76/EC", "2004/3/EC"]

/-- Art. 17(1): 25 Directives. -/
theorem repealedDirectives_length : repealedDirectives.length = 25 := by decide

/-- Art. 17(1) and (4): repeal with effect from 2 January 2013. -/
def directivesRepealedFrom : Date := ⟨2013, 1, 2⟩

/-- Art. 18(1): publication in OJ L 171 of 29 June 2007. -/
def published : Date := ⟨2007, 6, 29⟩

/-- Art. 18(1): entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 18(1): in force on 2 July 2007, the date from which Arts. 10(1) and 12 apply. -/
theorem inForce_eq : inForce = ⟨2007, 7, 2⟩ ∧ inForce = voluntaryDate := by decide

/-- Art. 18(2): general application from 3 January 2009. -/
def appliesFrom : Date := ⟨2009, 1, 3⟩

/-! ## Repeal by Regulation (EU) 2024/1257 (Euro 7) -/

/-- Regulation 2024/1257, Art. 21: publication in the OJ L series on 8 May 2024. -/
def euro7Published : Date := ⟨2024, 5, 8⟩

/-- Regulation 2024/1257, Art. 21: entry into force on the twentieth day after publication. -/
def euro7InForce : Date := entryIntoForce euro7Published (some .twentiethDay)

/-- Regulation 2024/1257, Art. 21: in force on 28 May 2024. -/
theorem euro7InForce_eq : euro7InForce = ⟨2024, 5, 28⟩ := by decide

/-- Regulation 2024/1257, Art. 20(1): Regulation 715/2007 repealed with effect from
    1 July 2030. -/
def repealDate : Date := ⟨2030, 7, 1⟩

/-- Regulation 2024/1257, Art. 20(1): Regulation 715/2007 still applies at `d`. -/
def reg715Applies (d : Date) : Bool := decide (d < repealDate)

/-- Regulation 2024/1257, Arts. 10(4) to (7), (9), (10) and 21: the date from which Euro 7 is
    mandatory, by category, small-volume manufacturer and act. -/
def euro7Date (c : Category) (smallVolume : Bool) (a : Act) : Option Date :=
  match c with
  | .M1 | .N1 =>
    if smallVolume then some ⟨2030, 7, 1⟩
    else match a with
      | .newType => some ⟨2026, 11, 29⟩
      | .newVehicle => some ⟨2027, 11, 29⟩
  | .M2 | .M3 | .N2 | .N3 =>
    if smallVolume then some ⟨2031, 7, 1⟩
    else match a with
      | .newType => some ⟨2028, 5, 29⟩
      | .newVehicle => some ⟨2029, 5, 29⟩
  | .O3 | .O4 =>
    match a with
      | .newType => some ⟨2028, 5, 29⟩
      | .newVehicle => some ⟨2029, 5, 29⟩
  | _ => none

/-- Regulation 2024/1257, Art. 10(4) to (7), (9), (10): Euro 7 is mandatory for the act at
    date `d`. -/
def euro7Mandatory (c : Category) (smallVolume : Bool) (a : Act) (d : Date) : Bool :=
  match euro7Date c smallVolume a with
  | some e => decide (e ≤ d)
  | none => false

/-- Art. 10 of Regulation 715/2007 and Art. 10 of Regulation 2024/1257: the emission regime
    required. -/
inductive Regime where
  /-- No Euro stage is mandatory under either Regulation. -/
  | noneRequired
  /-- Euro 5, Table 1 of Annex I. -/
  | euro5
  /-- Euro 6, Table 2 of Annex I. -/
  | euro6
  /-- Euro 7, Regulation 2024/1257. -/
  | euro7
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 10 of Regulation 715/2007, Arts. 10, 20 and 21 of Regulation 2024/1257: the
    regime mandatory for a vehicle at date `d`. -/
def mandatoryRegime (v : Vehicle) (smallVolume : Bool) (a : Act) (d : Date) : Regime :=
  if euro7Mandatory v.category smallVolume a d then .euro7
  else if v.inScope && reg715Applies d then
    match requiredStage v a d with
    | some .euro6 => .euro6
    | some .euro5 => .euro5
    | none => .noneRequired
  else .noneRequired

/-- Regulation 2024/1257, Arts. 20(1) and 21: for M1 and N1, every Euro 7 date falls on or before the repeal of
    Regulation 715/2007, so no M1 or N1 vehicle is left without a regime. -/
theorem m1n1_euro7_before_repeal (c : Category) (hc : c = .M1 ∨ c = .N1) (sv : Bool) (a : Act)
    (e : Date) (h : euro7Date c sv a = some e) : e ≤ repealDate := by
  rcases hc with rfl | rfl <;> cases sv <;> cases a <;> simp [euro7Date] at h <;> subst h <;>
    decide

/-- Regulation 2024/1257, Art. 10(4) and (5): Euro 7 dates for new types precede those for new vehicles by one
    year for M1 and N1. -/
theorem euro7_types_first :
    euro7Date .M1 false .newType = some ⟨2026, 11, 29⟩ ∧
      euro7Date .M1 false .newVehicle = some ⟨2027, 11, 29⟩ := by decide

end EuLaw.Transport.VehicleEmissions
