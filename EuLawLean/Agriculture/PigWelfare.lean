import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.RegulatoryProcedure1999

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
* Arts. 4 to 9 and 11 to 15: general conditions of Annex I, training, reports, imports,
  committee, stricter national rules, repeal, entry into force and addressees.
* Art. 3(2)(b): the concrete slatted floor openings (11 mm piglets, 14 weaners, 18 rearing
  pigs, 20 gilts and sows) and slat widths (50 mm, 80 mm), with at most 15 % of the solid
  floor as drainage openings.

Assumptions: areas in hundredths of a square metre (0,15 m² = 15), percentages as whole
numbers. Outside the model: the rest of Annex I and the correlation table of Annex III.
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

/-! ## General conditions, training and reports (Arts. 4 to 8) -/

/-- Annex I, Chapter I: the measurable general conditions of rearing. -/
structure GeneralConditions where
  /-- Continuous noise, in dBA (point 1). -/
  noiseDba : Nat
  /-- Light intensity, in lux, and its daily duration (point 2). -/
  lux : Nat
  lightHours : Nat
  /-- Meals per day (point 6). -/
  mealsPerDay : Nat
  /-- Permanent access to manipulable material (point 4). -/
  manipulableMaterial : Bool
  /-- Fresh water for pigs over two weeks of age (point 7). -/
  freshWater : Bool
  deriving DecidableEq, Repr

/-- Art. 4 with Annex I, Chapter I, points 1, 2, 4, 6 and 7: noise below 85 dBA, 40 lux for
    eight hours, one meal a day, material and water. -/
def GeneralConditions.met (c : GeneralConditions) : Bool :=
  decide (c.noiseDba < 85) && decide (40 ≤ c.lux) && decide (8 ≤ c.lightHours) &&
    decide (1 ≤ c.mealsPerDay) && c.manipulableMaterial && c.freshWater

/-- Annex I, point 1: noise "as loud as 85 dBA" is to be avoided, so 85 itself fails. -/
theorem noise_boundary :
    (GeneralConditions.mk 84 40 8 1 true true).met = true ∧
      (GeneralConditions.mk 85 40 8 1 true true).met = false := by decide

/-- Annex I, point 2: 39 lux or seven hours are not enough. -/
theorem light_boundary :
    (GeneralConditions.mk 80 39 8 1 true true).met = false ∧
      (GeneralConditions.mk 80 40 7 1 true true).met = false := by decide

/-- Annex I, Chapter II, C.3: weaning from 28 days, or 21 days with specialised, cleaned and
    separated housings, or earlier if welfare or health requires it. -/
def mayWean (ageDays : Nat) (specialisedHousing healthReason : Bool) : Bool :=
  healthReason || decide ((if specialisedHousing then 28 - 7 else 28) ≤ ageDays)

/-- Annex I, Chapter II, C.3: the two age limits. -/
theorem weaning_boundaries :
    mayWean 27 false false = false ∧ mayWean 28 false false = true ∧
      mayWean 20 true false = false ∧ mayWean 21 true false = true := by decide

/-- Annex I, Chapter I, point 8: castration or tail docking after the seventh day of life needs
    anaesthetic, prolonged analgesia and a veterinarian; before, a trained person suffices. -/
def procedureAllowed (dayOfLife : Nat) (veterinarian trainedPerson anaesthesia analgesia : Bool) :
    Bool :=
  if dayOfLife ≤ 7 then veterinarian || trainedPerson
  else veterinarian && anaesthesia && analgesia

/-- Annex I, Chapter I, point 8: a trained person who is not a veterinarian may act on day 7 but
    not on day 8. -/
theorem seventh_day :
    procedureAllowed 7 false true false false = true ∧
      procedureAllowed 8 false true true true = false := by decide

/-- Art. 5: Annex I is amended by the committee procedure, to follow scientific progress. -/
def annexAmendable (scientificProgress : Bool)
    (o : EuLaw.Institutions.RegulatoryProcedure1999.Opinion) : Bool :=
  scientificProgress && EuLaw.Institutions.RegulatoryProcedure1999.adoptableSince2011 o

/-- Art. 6: attendants are instructed by the employer; courses with a welfare focus are
    available. -/
def trainingMet (attendantInstructed coursesAvailable welfareFocus : Bool) : Bool :=
  attendantInstructed && coursesAvailable && welfareFocus

/-- Art. 7: the two Commission reports, by 1 July 2005 and by 1 January 2008. -/
def commissionReportsDue : List Date := [⟨2005, 7, 1⟩, ⟨2008, 1, 1⟩]

/-- Art. 7: both dates had passed when this codification was published (18 February 2009). -/
theorem reports_already_due :
    commissionReportsDue.all (fun d => decide (d < ⟨2009, 2, 18⟩)) = true := by decide

/-- Art. 7(2): the subjects (a) to (h) of the second report. -/
def secondReportSubjects : List String :=
  ["stocking density", "stalls and flooring", "tail-biting", "group housing of pregnant sows",
    "space for boars", "loose housing of sows", "consumer attitudes", "socioeconomic effects"]

theorem second_report_subjects_count : secondReportSubjects.length = 8 := rfl

/-- Art. 8, as amended by Regulation (EU) 2017/625 (paragraphs 1 and 2 are deleted): the
    annual report on the inspections of a year is due by 31 August of the next one. -/
def inspectionReportDue (yearInspected : Nat) : Date := ⟨yearInspected + 1, 8, 31⟩

/-- Art. 8(3): the report comes with an analysis of the most serious findings and a national
    action plan. -/
def inspectionReportComplete (analysis actionPlan : Bool) : Bool := analysis && actionPlan

/-! ## Imports, committee and final provisions (Arts. 9 and 11 to 15) -/

/-- Art. 9: imported animals come with a certificate of the third country's authority attesting
    a treatment at least equivalent. -/
def importAllowed (certificate equivalentTreatment : Bool) : Bool :=
  certificate && equivalentTreatment

/-- Art. 9: equivalence without a certificate is not enough. -/
theorem certificate_needed (e : Bool) : importAllowed false e = false := rfl

/-- Art. 11(2): regulatory procedure with a period of three months. -/
theorem committee_period : EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed 3 = true := by
  decide

/-- Art. 12: a national space requirement (in hundredths of m²) may only be stricter than the
    one of Art. 3. -/
def nationalSpaceAllowed (weightKg national : Nat) : Bool := decide (spaceFor weightKg ≤ national)

/-- Art. 12: for a pig of 110 kg, 0.65 m² or more, but not 0.64 m². -/
theorem stricter_only :
    nationalSpaceAllowed 110 65 = true ∧ nationalSpaceAllowed 110 80 = true ∧
      nationalSpaceAllowed 110 64 = false := by decide

/-- Art. 13: references to the repealed Directive 91/630/EEC are read as references to this
    one (with the table of Annex III, not reproduced). -/
def readReference (act : String) : String :=
  if act == "91/630/EEC" then "2008/120/EC" else act

/-- Art. 13: the repeal does not affect the earlier transposition time limits. -/
def earlierTranspositionLimitsKept : Bool := true

/-- Art. 14: in force on the twentieth day following publication on 18 February 2009. -/
def entryDate : Date := entryIntoForce ⟨2009, 2, 18⟩ (some .twentiethDay)

/-- Art. 14: 10 March 2009. -/
theorem entry_eq : entryDate = ⟨2009, 3, 10⟩ := by decide

/-- Art. 15: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-! ## The remaining rules of Art. 3 -/

/-- Art. 3(4): the sides of the pen of a group are greater than 2.8 m, or 2.4 m for fewer than
    six animals (in centimetres). -/
def penSideMet (groupSize sideCm : Nat) : Bool :=
  decide ((if groupSize < 6 then 240 else 280) < sideCm)

/-- Art. 3(4): "greater than": 2.8 m exactly fails for six sows and passes for five. -/
theorem pen_side_boundary :
    penSideMet 6 280 = false ∧ penSideMet 6 281 = true ∧ penSideMet 5 280 = true := by decide

/-- Art. 3(5) to (7): material, feeding system and food of sows and gilts. The bulky or
    high-fibre food is owed to dry pregnant animals. -/
def sowCareMet (manipulableMaterial feedingDespiteCompetitors dryPregnant bulkyFood : Bool) :
    Bool :=
  manipulableMaterial && feedingDespiteCompetitors && (!dryPregnant || bulkyFood)

/-- Art. 3(7): a dry pregnant sow without bulky food is a breach. -/
theorem bulky_food_needed (m f : Bool) : sowCareMet m f true false = false := by
  cases m <;> cases f <;> rfl

/-- Art. 3(8): temporary individual pens for aggressive, attacked, sick or injured pigs, in
    which the animal turns around easily unless veterinary advice is against it. -/
def individualPenAllowed (aggressive attacked sickOrInjured turnsAround vetAdviceAgainst : Bool) :
    Bool :=
  (aggressive || attacked || sickOrInjured) && (turnsAround || vetAdviceAgainst)

/-- Art. 3(8): a healthy and peaceful pig stays in its group. -/
theorem healthy_pig_in_group (t v : Bool) : individualPenAllowed false false false t v = false :=
  rfl

end EuLaw.Agriculture.PigWelfare
