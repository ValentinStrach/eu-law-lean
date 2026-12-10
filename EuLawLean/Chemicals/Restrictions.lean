import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 1907/2006 (REACH): restrictions, Annex XVII (selected entries)

Source: consolidated version 02006R1907-20260622 (see `EuLaw.Chemicals.REACH.Registration`).
Art. 67(1): a substance on its own, in a mixture or in an article for which Annex XVII contains
a restriction is not manufactured, placed on the market or used unless it complies with the
conditions of that restriction. Each entry is modelled as data plus a predicate "restricted".
Annex XVII had entries up to 83 on 22 June 2026 (entry 83, 2,4-dinitrotoluene, added by
Regulation (EU) 2026/859; entry 78 amended by Regulation (EU) 2026/1168).

* Entry 51 (DEHP, DBP, BBP, DIBP; as replaced by Regulation (EU) 2018/2005): (1) and (2) toys
  and childcare articles; (3) after 7 July 2020, not placed on the market in articles,
  individually or in any combination, in a concentration equal to or greater than 0,1 % by
  weight of the plasticised material; (4) exemptions (industrial or open-air use without skin or
  mucous contact, aircraft and vehicles placed on the market before 7 January 2024 and their
  spare parts, articles placed on the market before 7 July 2020, laboratory devices, food
  contact, medical devices, EEE under RoHS, packaging of medicinal products).
* Entry 52 (DINP, DIDP, DNOP): toys and childcare articles which can be placed in the mouth by
  children, in concentrations greater than 0,1 % by weight of the plasticised material.
* Entry 63 (lead and its compounds): (1) jewellery: any individual part, equal to or greater
  than 0,05 % by weight (expressed as metal); (5) not for jewellery first placed on the market
  before 9 October 2013; (7) articles supplied to the general public which may be placed in the
  mouth by children (an accessible part smaller than 5 cm in one dimension): 0,05 %, unless the
  release rate does not exceed 0,05 micrograms per cm2 per hour; (10) not for articles first
  placed on the market before 1 June 2016; (11) gunshot of 1 % lead or more not discharged in or
  within 100 m of wetlands after 15 February 2023.
* Entry 78 (synthetic polymer microparticles, Regulation (EU) 2023/2055, in force on
  17 October 2023, amended by 2026/1168): (1) not placed on the market on their own or, where
  present to confer a sought-after characteristic, in mixtures in a concentration equal to or
  greater than 0,01 % by weight; (4) and (5) exemptions (industrial sites, medicinal products,
  contained or incorporated particles, R and D up to 1 tonne per year added by 2026/1168, ...);
  (6) later dates per use: 17 October 2027 rinse-off cosmetics; 17 October 2028 detergents,
  waxes, polishes, air care, fertilising products outside Regulation 2019/1009, other
  agricultural and horticultural products; 17 October 2029 fragrance encapsulation, leave-on
  cosmetics, medical devices; 17 October 2031 plant protection and biocidal products, granular
  infill for synthetic sports surfaces; 17 October 2035 lip, nail and make-up products.
  Products containing microbeads (abrasives) are caught from the start.
* Entry 82 (PFAS in firefighting foams, Regulation (EU) 2025/1988, in force on 23 October 2025):
  (1) not placed on the market or used as of 23 October 2030 in firefighting foams at 1 mg/L or
  more for the sum of all PFAS; (4) 50 mg/L for fluorine-free foams from cleaned equipment;
  (5) placing on the market: until 23 October 2026 in portable fire extinguishers, until
  23 April 2027 alcohol-resistant foams in portable fire extinguishers, until 23 October 2035 for
  Seveso establishments (Directive 2012/18/EU, not civil aviation), offshore oil and gas,
  military vessels, civilian ships with foams on board before 23 October 2025; (6) use: until
  23 April 2027 for training and testing and public fire services, until 31 December 2030 in
  portable fire extinguishers, until 23 October 2035 for the cases of (5)(c); (7) to (10)
  conditions, management plan and labelling as of 23 October 2026.

Correction to the brief: PFAS in firefighting foams is entry 82 (Regulation (EU) 2025/1988), not
entry 79; entry 79 is PFHxA (Regulation (EU) 2024/2462), whose paragraph 5 separately bans PFHxA
in civil aviation foams from 10 October 2029 (25 ppb). Entry 79 is not modelled.

## Reading of entry 82

Read literally, paragraph 1 applies only from 23 October 2030, so the "derogations" of
paragraphs 5(a), 5(b) and 6(a), which end earlier, would have no effect. Recitals 31 to 34
explain them as shorter transitional periods (12 and 18 months for portable extinguishers,
18 months for training, testing and public fire services). The model follows the recitals: each
category of placing on the market or use has its own cut-off date, and "until D" is read as
permitted up to and including D, prohibited from the day after; "as of D" as prohibited from D.

## Units

Concentrations by weight are in mg/kg (ppm, exact natural numbers): 0,1 % = 1 000, 0,05 % = 500,
0,01 % = 100, 1 % = 10 000. Entry 82 concentrations are in micrograms per litre: 1 mg/L = 1 000.

## Assumptions

* Entry 52: the limit is applied to the sum of the three phthalates (the entry does not say
  "individually or in any combination" as entry 51 does): an assumption.
* Exemptions, the product category, whether microparticles confer a sought-after
  characteristic, and the lead release test result are inputs.
-/

namespace EuLaw.Chemicals.REACH.Restrictions

open EuLaw.Time

/-! ## Entries 51 and 52: phthalates -/

/-- Concentrations (mg/kg of the plasticised material) of the entry 51 phthalates. -/
structure Entry51Phthalates where
  dehp : Nat := 0
  dbp : Nat := 0
  bbp : Nat := 0
  dibp : Nat := 0
  deriving Repr

/-- "Individually or in any combination": the sum. -/
def Entry51Phthalates.sum (p : Entry51Phthalates) : Nat := p.dehp + p.dbp + p.bbp + p.dibp

/-- Entry 51 threshold: 0,1 % (equal to or greater than). -/
def entry51Limit : Nat := 1000

/-- Date of entry 51(3): placing on the market after 7 July 2020. -/
def entry51ArticlesDate : Date := ⟨2020, 7, 7⟩

/-- Kind of product for entries 51 and 52. -/
inductive PhthalateProduct where
  | toyOrChildcare (mouthable : Bool)
  | otherArticle
  deriving DecidableEq, Repr

/-- Entry 51: placing on the market on `date` of a plasticised material is restricted. For other
    articles: after 7 July 2020, unless exempt under paragraph 4. -/
def entry51Restricted (product : PhthalateProduct) (exempt : Bool) (date : Date)
    (c : Entry51Phthalates) : Bool :=
  match product with
  | .toyOrChildcare _ => c.sum ≥ entry51Limit
  | .otherArticle => !exempt && decide (entry51ArticlesDate < date) && c.sum ≥ entry51Limit

/-- Concentrations (mg/kg of the plasticised material) of DINP, DIDP, DNOP. -/
structure Entry52Phthalates where
  dinp : Nat := 0
  didp : Nat := 0
  dnop : Nat := 0
  deriving Repr

/-- Entry 52: toys and childcare articles which can be placed in the mouth, greater than
    0,1 %. -/
def entry52Restricted (product : PhthalateProduct) (c : Entry52Phthalates) : Bool :=
  match product with
  | .toyOrChildcare true => c.dinp + c.didp + c.dnop > 1000
  | _ => false

/-! ## Entry 63: lead -/

/-- Entry 63 limit: 0,05 % (equal to or greater than). -/
def leadLimit : Nat := 500

/-- A part of an article, with its lead concentration (mg/kg, as metal) and mass (mg). -/
structure Part where
  massMg : Nat
  leadPpm : Nat
  deriving Repr

/-- Entry 63(1), (3), (4), (5): jewellery is restricted if any individual part reaches
    0,05 %, unless first placed on the market before 9 October 2013 or exempt. -/
def entry63Jewellery (exempt : Bool) (firstPlaced : Date) (parts : List Part) : Bool :=
  !exempt && decide (⟨2013, 10, 9⟩ ≤ firstPlaced) && parts.any (·.leadPpm ≥ leadLimit)

/-- Entry 63(7), (8), (10): articles for the general public that may be placed in the mouth by
    children; the limit does not apply if the release rate is at most
    0,05 micrograms/cm2/h (`releaseOk`). -/
def entry63Mouthable (exempt releaseOk : Bool) (firstPlaced : Date) (parts : List Part) : Bool :=
  !exempt && !releaseOk && decide (⟨2016, 6, 1⟩ ≤ firstPlaced) &&
    parts.any (·.leadPpm ≥ leadLimit)

/-- Entry 63(11): discharging gunshot of 1 % lead or more in or within 100 m of wetlands after
    15 February 2023 (unless the Member State uses the option of paragraph 12). -/
def entry63Gunshot (memberStateOption : Bool) (date : Date) (leadPpm : Nat)
    (withinWetland100m : Bool) : Bool :=
  !memberStateOption && withinWetland100m && decide (⟨2023, 2, 15⟩ < date) && leadPpm ≥ 10000

/-! ## Entry 78: synthetic polymer microparticles -/

/-- Uses with their own date under entry 78(6). -/
inductive MicroUse where
  /-- Microparticles on their own, microbeads, glitter and other uses: from entry into force. -/
  | general
  | fragranceEncapsulation
  | rinseOff
  | lipNailMakeup
  | leaveOn
  | detergentsWaxesPolishesAirCare
  | medicalDevices
  | fertilisingProductsOutsideFPR
  | plantProtectionBiocides
  | agriculturalHorticultural
  | granularInfill
  deriving DecidableEq, Repr

/-- Entry into force of Regulation (EU) 2023/2055 (twentieth day after publication on
    27 September 2023). -/
def entry78Start : Date := ⟨2023, 10, 17⟩

/-- Entry 78(1) and (6): the date from which the restriction applies to a use. -/
def entry78From : MicroUse → Date
  | .general => entry78Start
  | .fragranceEncapsulation => ⟨2029, 10, 17⟩
  | .rinseOff => ⟨2027, 10, 17⟩
  | .lipNailMakeup => ⟨2035, 10, 17⟩
  | .leaveOn => ⟨2029, 10, 17⟩
  | .detergentsWaxesPolishesAirCare => ⟨2028, 10, 17⟩
  | .medicalDevices => ⟨2029, 10, 17⟩
  | .fertilisingProductsOutsideFPR => ⟨2028, 10, 17⟩
  | .plantProtectionBiocides => ⟨2031, 10, 17⟩
  | .agriculturalHorticultural => ⟨2028, 10, 17⟩
  | .granularInfill => ⟨2031, 10, 17⟩

/-- All uses. -/
def MicroUse.all : List MicroUse :=
  [.general, .fragranceEncapsulation, .rinseOff, .lipNailMakeup, .leaveOn,
   .detergentsWaxesPolishesAirCare, .medicalDevices, .fertilisingProductsOutsideFPR,
   .plantProtectionBiocides, .agriculturalHorticultural, .granularInfill]

/-- Entry 78(1) limit: 0,01 % (equal to or greater than). -/
def entry78Limit : Nat := 100

/-- A product for entry 78. -/
structure MicroProduct where
  use : MicroUse
  /-- Microparticles on their own (not in a mixture). -/
  onTheirOwn : Bool := false
  /-- Present to confer a sought-after characteristic. -/
  soughtAfter : Bool := true
  /-- Microbeads (abrasives): caught from the start, para. 6(b), (c), (e), (f). -/
  microbeads : Bool := false
  /-- Concentration in mg/kg. -/
  ppm : Nat
  /-- Paragraphs 4 and 5. -/
  exempt : Bool := false
  deriving Repr

/-- The date applying: microbeads are not covered by the later dates. -/
def MicroProduct.from (p : MicroProduct) : Date :=
  if p.microbeads then entry78Start else entry78From p.use

/-- Entry 78: placing on the market on `date` is restricted. -/
def entry78Restricted (date : Date) (p : MicroProduct) : Bool :=
  !p.exempt && decide (p.from ≤ date) &&
    (p.onTheirOwn || (p.soughtAfter && p.ppm ≥ entry78Limit))

/-! ## Entry 82: PFAS in firefighting foams -/

/-- Categories of placing on the market or use. -/
inductive FoamCase where
  | portableExtinguisher
  | portableExtinguisherAlcoholResistant
  | trainingTesting
  | publicFireServices
  /-- Para. 5(c): Seveso establishments, offshore oil and gas, military vessels, civilian
      ships with foams on board before 23 October 2025. -/
  | longDerogation
  /-- Everything else, including civil aviation. -/
  | other
  deriving DecidableEq, Repr

/-- The last day on which placing on the market is permitted (para. 1 and 5). -/
def placingLastDay : FoamCase → Date
  | .portableExtinguisher => ⟨2026, 10, 23⟩
  | .portableExtinguisherAlcoholResistant => ⟨2027, 4, 23⟩
  | .longDerogation => ⟨2035, 10, 23⟩
  | _ => ⟨2030, 10, 22⟩

/-- The last day on which use is permitted (para. 1 and 6). -/
def useLastDay : FoamCase → Date
  | .trainingTesting | .publicFireServices => ⟨2027, 4, 23⟩
  | .portableExtinguisher | .portableExtinguisherAlcoholResistant => ⟨2030, 12, 31⟩
  | .longDerogation => ⟨2035, 10, 23⟩
  | .other => ⟨2030, 10, 22⟩

/-- Para. 1 and 4: the concentration limit in micrograms per litre (sum of all PFAS). -/
def foamLimit (cleanedEquipmentFluorineFree : Bool) : Nat :=
  if cleanedEquipmentFluorineFree then 50000 else 1000

/-- Entry 82: placing on the market (`placing = true`) or use on `date` is restricted. -/
def entry82Restricted (placing : Bool) (c : FoamCase) (cleaned : Bool) (date : Date)
    (pfasUgPerL : Nat) : Bool :=
  let last := if placing then placingLastDay c else useLastDay c
  decide (last < date) && pfasUgPerL ≥ foamLimit cleaned

/-- Para. 7 to 9: conditions, management plan and labelling apply as of 23 October 2026 to foams
    at 1 mg/L or more still lawfully placed on the market or used. -/
def entry82LabellingApplies (date : Date) (pfasUgPerL : Nat) : Bool :=
  decide (⟨2026, 10, 23⟩ ≤ date) && pfasUgPerL ≥ 1000

/-! ## Theorems -/

/-- Entries 51 and 52 differ at the boundary: exactly 0,1 % is caught by entry 51 ("equal to
    or greater than") but not by entry 52 ("greater than"). -/
theorem entry51_52_boundary :
    entry51Restricted (.toyOrChildcare true) false ⟨2026, 12, 10⟩ { dehp := 1000 } = true ∧
    entry52Restricted (.toyOrChildcare true) { dinp := 1000 } = false := by decide

/-- Entry 51 is monotone in the concentration. -/
theorem entry51_mono (pr : PhthalateProduct) (e : Bool) (d : Date) {a b : Entry51Phthalates}
    (h : a.sum ≤ b.sum) (ha : entry51Restricted pr e d a = true) :
    entry51Restricted pr e d b = true := by
  cases pr <;> simp_all [entry51Restricted] <;> omega

/-- Entry 63(1): the test is on each individual part, so a jewellery item with one part at or
    above 0,05 % is restricted whatever the lead content of the other parts. -/
theorem entry63_anyPart (parts : List Part) (p : Part) (hp : p ∈ parts)
    (hl : leadLimit ≤ p.leadPpm) (d : Date) (hd : (⟨2013, 10, 9⟩ : Date) ≤ d) :
    entry63Jewellery false d parts = true := by
  simp only [entry63Jewellery, Bool.not_false, Bool.true_and, Bool.and_eq_true,
    decide_eq_true_eq, List.any_eq_true]
  exact ⟨hd, p, hp, by simpa using hl⟩

/-- Entry 78: every transitional date is on or after the entry into force and no later than
    17 October 2035: from that date every use is caught. -/
theorem entry78_dates_bounded :
    MicroUse.all.all (fun u => decide (entry78Start ≤ entry78From u) &&
      decide (entry78From u ≤ ⟨2035, 10, 17⟩)) = true := by decide

/-- Entry 78: microbeads are caught from the entry into force whatever the use. -/
theorem entry78_microbeads (p : MicroProduct) (hm : p.microbeads = true) :
    p.from = entry78Start := by simp [MicroProduct.from, hm]

/-- Entry 82: after 23 October 2035, foams at 1 mg/L or more are neither placed on the market
    nor used, in any category. -/
theorem entry82_total_after_2035 (placing : Bool) (c : FoamCase) (d : Date)
    (hd : (⟨2035, 10, 23⟩ : Date) < d) (x : Nat) (hx : 1000 ≤ x) :
    entry82Restricted placing c false d x = true := by
  have hle : ∀ c, (placingLastDay c).toDays ≤ (⟨2035, 10, 23⟩ : Date).toDays ∧
      (useLastDay c).toDays ≤ (⟨2035, 10, 23⟩ : Date).toDays := by
    intro c; cases c <;> decide
  have h1 : (⟨2035, 10, 23⟩ : Date).toDays < d.toDays := hd
  obtain ⟨hp, hu⟩ := hle c
  simp only [entry82Restricted, foamLimit, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true,
    decide_eq_true_eq]
  refine ⟨?_, hx⟩
  cases placing
  · show (useLastDay c).toDays < d.toDays
    omega
  · show (placingLastDay c).toDays < d.toDays
    omega

end EuLaw.Chemicals.REACH.Restrictions
