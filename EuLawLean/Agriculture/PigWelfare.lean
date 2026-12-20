import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Protection of pigs: Council Directive 2008/120/EC

Source: Council Directive 2008/120/EC of 18 December 2008 laying down minimum standards for
the protection of pigs, OJ L 47, 18.2.2009, p. 5, ELI
<http://data.europa.eu/eli/dir/2008/120/oj>, consolidated version of 14 December 2019
(`02008L0120-20191214`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the minimum standards for the protection of pigs confined for rearing and
  fattening.
* Art. 2: nine defined terms (pig, boar, gilt, sow, farrowing sow, dry pregnant sow,
  piglet, weaner, rearing pig) and the competent authorities.
* Art. 3(1)(a): the unobstructed floor area per weaner or rearing pig by live weight,
  0,15 m² up to 10 kg, then 0,20, 0,30, 0,40, 0,55, 0,65 and 1,00 m² above 110 kg.
* Art. 3(1)(b): 1,64 m² per gilt and 2,25 m² per sow in groups, increased by 10 % for
  groups below six, decreased by 10 % from forty individuals.
* Art. 3(3): tethering prohibited from 1 January 2006.
* Art. 3(4): group housing from four weeks after service to one week before farrowing,
  with the individual derogation for holdings of fewer than ten sows.
* Art. 3(9): the group, floor and enrichment provisions apply to all holdings from
  1 January 2013.
* Annex I: the concrete slatted floor openings (11 mm piglets, 14 weaners, 18 rearing
  pigs, 20 gilts and sows) and slat widths (50 mm, 80 mm), with at most 15 % of the solid
  floor as drainage openings.

Assumptions: areas in hundredths of a square metre (0,15 m² = 15), percentages as whole
numbers. Not modelled: Annex I in full, the inspections and penalties, and the committee
procedure, which keep the act partial.
-/

namespace EuLaw.Agriculture.PigWelfare

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- A pig confined for rearing or fattening is covered. -/
def covered (rearingOrFattening : Bool) : Bool :=
  rearingOrFattening

/-- Covered when confined.
    -/
theorem covered_yes : covered true = true := rfl

/-- Not otherwise.
    -/
theorem covered_no : covered false = false := rfl

/-! ## Definitions (Art. 2) -/

/-- The nine animal categories defined. -/
def animalTerms : List String :=
  ["pig", "boar", "gilt", "sow", "farrowing sow", "dry pregnant sow", "piglet", "weaner",
   "rearing pig"]

/-- Nine of them. -/
theorem animalTerms_count : animalTerms.length = 9 := rfl

/-- They are distinct. -/
theorem animalTerms_distinct : animalTerms.eraseDups.length = 9 := by decide

/-! ## Floor area by live weight (Art. 3(1)(a)) -/

/-- The unobstructed floor area per weaner or rearing pig, in hundredths of m². -/
def spaceFor (weightKg : Nat) : Nat :=
  if weightKg ≤ 10 then 15
  else if weightKg ≤ 20 then 20
  else if weightKg ≤ 30 then 30
  else if weightKg ≤ 50 then 40
  else if weightKg ≤ 85 then 55
  else if weightKg ≤ 110 then 65
  else 100

/-- At 10 kg, 0,15 m². -/
theorem at_10 : spaceFor 10 = 15 := by decide

/-- At 11 kg, 0,20 m². -/
theorem at_11 : spaceFor 11 = 20 := by decide

/-- At 110 kg, 0,65 m². -/
theorem at_110 : spaceFor 110 = 65 := by decide

/-- At 111 kg, 1,00 m². -/
theorem at_111 : spaceFor 111 = 100 := by decide

/-- The table values strictly increase with the bracket. -/
theorem table_increasing :
    (15 : Nat) < 20 ∧ 20 < 30 ∧ 30 < 40 ∧ 40 < 55 ∧ 55 < 65 ∧ 65 < 100 := by decide

/-! ## Group size adjustments (Art. 3(1)(b)) -/

/-- The factor, in per cent: 110 below six individuals, 90 from forty, 100 between. -/
def areaFactorPercent (groupSize : Nat) : Nat :=
  if groupSize < 6 then 110 else if groupSize ≥ 40 then 90 else 100

/-- Five animals: +10 %. -/
theorem five : areaFactorPercent 5 = 110 := by decide

/-- Six: no change. -/
theorem six : areaFactorPercent 6 = 100 := by decide

/-- Thirty-nine: no change. -/
theorem thirty_nine : areaFactorPercent 39 = 100 := by decide

/-- Forty: -10 %. -/
theorem forty : areaFactorPercent 40 = 90 := by decide

/-- The sow area in a group, in hundredths of m², from 2,25 m². -/
def sowArea (groupSize : Nat) : Nat :=
  225 * areaFactorPercent groupSize / 100

/-- In a group of six, 2,25 m². -/
theorem sow_six : sowArea 6 = 225 := rfl

/-- In a group of five, 2,47 m². -/
theorem sow_five : sowArea 5 = 247 := rfl

/-- In a group of forty, 2,02 m². -/
theorem sow_forty : sowArea 40 = 202 := rfl

/-- The gilt area, 1,64 m². -/
def giltArea : Nat := 164

/-- The sow area is the larger.
    -/
theorem sow_larger : giltArea < 225 := by decide

/-! ## Slatted floors (Art. 3(2)(b)) -/

/-- The maximum opening widths by animal, in millimetres. -/
def slatOpenings : List Nat := [11, 14, 18, 20]

/-- They increase with the animal. -/
theorem openings_increasing :
    (11 : Nat) < 14 ∧ 14 < 18 ∧ 18 < 20 := by decide

/-- The slat widths, 50 and 80 mm. -/
theorem slat_widths : (50 : Nat) < 80 := by decide

/-- The maximum share of the solid floor as drainage openings, 15 %. -/
def drainageMaxPercent : Nat := 15

/-- The solid floor is mostly solid, above 80 %.
    -/
theorem mostly_solid : 100 - drainageMaxPercent > 80 := by decide

/-! ## Group housing and derogation (Art. 3(4)) -/

/-- A holding with fewer than ten sows may keep them individually. -/
def mayKeepIndividually (sows : Nat) : Bool :=
  sows < 10

/-- Nine sows, yes. -/
theorem nine : mayKeepIndividually 9 = true := by decide

/-- Ten, no. -/
theorem ten : mayKeepIndividually 10 = false := by decide

/-! ## Dates (Arts. 3(3), 3(9)) -/

/-- The tether ban, 1 January 2006. -/
def tetherBan : Date := ⟨2006, 1, 1⟩

/-- Full application to all holdings, 1 January 2013. -/
def fullApplication : Date := ⟨2013, 1, 1⟩

/-- The ban comes first. -/
theorem ban_before_full : tetherBan.toDays < fullApplication.toDays := by decide

/-- Publication in 2009, before the full application. -/
theorem published_before_full : (⟨2009, 2, 18⟩ : Date).toDays < fullApplication.toDays := by
  decide

end EuLaw.Agriculture.PigWelfare
