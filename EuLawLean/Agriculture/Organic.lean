import EuLawLean.Time.Calendar

/-!
# Organic production and labelling of organic products, Regulation (EU) 2018/848

Regulation (EU) 2018/848 of the European Parliament and of the Council of 30 May 2018 on
organic production and labelling of organic products and repealing Council Regulation (EC)
No 834/2007 (OJ L 150, 14.6.2018, p. 1), ELI <http://data.europa.eu/eli/reg/2018/848/oj>.
Version used: consolidated text 02018R0848-20250325, retrieved from CELLAR, which includes
amendments M1 to M15: Delegated Regulations (EU) 2020/427 (itself amended by 2021/269),
2020/1794, 2021/642 (itself amended by 2025/452), 2021/715, 2021/716, 2021/1006, 2021/1691, 2021/1697, 2022/474,
2023/207, 2024/2867 and 2025/405, and Regulation (EU) 2020/1693 (postponement of application to
1 January 2022), plus corrigendum C1. CELLAR records no amending act after the consolidated version of 25 March 2025.

## Checked figures and rules

* Art. 2(1): products originating from agriculture (including aquaculture and beekeeping)
  listed in Annex I TFEU and products originating from them: (a) live or unprocessed products,
  (b) processed products for use as food, (c) feed; plus the twelve entries of Annex I to the
  Regulation. Art. 2(3): mass catering is outside the Regulation and the EU logo may not be
  used for it.
* Art. 9(7): a holding may be split into organic, in-conversion and non-organic units, clearly
  and effectively separated, with different species (livestock) or easily differentiated
  varieties (plants); for algae and aquaculture animals the same species is allowed.
  Art. 9(8): for perennial crops requiring at least three years of cultivation, the same or
  non-differentiable varieties are allowed within a conversion plan completed within a maximum
  of five years, with notice of each harvest at least 48 hours in advance. Art. 9(9): no
  species or variety requirement for research and educational centres, plant nurseries, seed
  multipliers and breeding operations.
* Art. 10(2): the conversion period starts at the earliest on notification under Art. 34(1).
  Art. 10(3): retroactive recognition only for land under Reg 1305/2013 programme measures or
  for land untreated for at least three years. Art. 10(4) and Art. 30(3): "in-conversion" only
  for plant reproductive material (at least 12 months of conversion) and single-crop plant
  food or feed (at least 12 months before harvest).
* Annex II, Part I, point 1.7.1: two years before sowing; two years before use as organic feed
  for grassland or perennial forage; three years before the first harvest for perennial crops
  other than forage. Point 1.7.5(b): may be reduced to one year for pasturages and open air
  areas used by non-herbivore species.
* Annex II, Part II, point 1.2.2: 12 months for bovine and equine animals for meat (and at least
  three quarters of their lifetime); six months for ovine, caprine and porcine animals and for
  animals for milk production; 10 weeks for poultry for meat other than Peking ducks, seven
  weeks for Peking ducks and six weeks for poultry for egg production, in each case brought in
  before they are three days old; 12 months for bees. Point 1.2.1: on simultaneous conversion
  of the unit and its animals, the animals may be organic at the end of the unit's period.
* Annex II, Part III, points 2.1 and 3.1.1: algae collection six months; algae cultivation six
  months or one full production cycle, whichever is longer; aquaculture 24, 12, six or three
  months by type of facility.
* Art. 28(2): on suspicion, the operator identifies and separates the product, does not market
  it as organic or in-conversion unless the suspicion is eliminated, and informs the authority
  where the suspicion is substantiated or cannot be eliminated. Art. 29(1): the authority
  investigates and provisionally prohibits marketing as organic pending the investigation.
  Art. 29(2): the product is barred only where use of non-authorised substances, failure to
  take precautionary measures, or failure to respond to previous requests is established.
  Art. 29(5): national thresholds may continue to apply, not to products of other Member States.
* Art. 30(5): for processed food, terms referring to organic production may be used (a) in the
  sales description and list of ingredients if at least 95 % of the agricultural ingredients
  by weight are organic, the food complies with Annex II Part IV and the flavourings condition
  is met; (b) only in the list of ingredients if less than 95 % are organic; (c) in the sales
  description and list where the main ingredient is a product of hunting or fishing and all
  other agricultural ingredients are organic. Lists under (b) and (c) state the total organic
  percentage. Art. 30(4): no terms for products that must be labelled as GMO.
  Art. 30(6): processed feed needs all agricultural ingredients organic and at least 95 % of
  the dry matter organic.
* Art. 32(1): control body code number whenever terms are used; EU logo compulsory on prepacked
  food bearing terms, except in-conversion products and Art. 30(5)(b) and (c).
  Art. 32(2): "EU Agriculture", "non-EU Agriculture" or "EU/non-EU Agriculture", disregarding
  ingredients up to 5 % of the total weight of agricultural raw materials.
* Art. 33(1): the EU logo only for products complying with the Regulation, never for Art. 30(5)(b)
  and (c) food or in-conversion products. Art. 33(3): optional for imported products.
* Art. 34(1) and Art. 35(2): notification and certificate before placing on the market;
  Art. 34(2): exemption for sellers of prepacked products directly to the final consumer.
  Art. 35(4): one control body per Member State per product category. Art. 35(5): no individual
  certificate for group members. Art. 35(8): Member States may exempt sellers of unpacked
  products other than feed where sales do not exceed 5 000 kg per year, turnover does not exceed
  EUR 20 000, or certification cost exceeds 2 % of turnover; stricter national limits allowed.
* Art. 36(1)(b): group members whose certification cost exceeds 2 % of turnover or standard
  output and whose turnover does not exceed EUR 25 000 or standard output EUR 15 000, or whose
  holding is at most 5 ha (0.5 ha greenhouses, 15 ha exclusively permanent grassland).
  Art. 36(1)(h): ICS manager and ICS inspector positions not combined. Art. 36(2): the
  certificate of the whole group is withdrawn where ICS deficiencies, at least the eight listed
  ones, affect the integrity of organic products. The Regulation sets no maximum number of
  members (Art. 36(4) only empowers implementing rules on group composition and dimension).
* Art. 45(1): imports as organic need (a) an Art. 2(1) product, (b) one of three alternative
  routes: (i) compliance with Chapters II to IV and certification by recognised control
  authorities or bodies (Art. 46), (ii) a third country recognised under a trade agreement
  (Art. 47), (iii) a third country recognised under Art. 33(2) of Reg 834/2007 (Art. 48), and
  (c) traceability. Art. 48(1): recognitions under (iii) expire on 31 December 2026.
  Art. 46(2)(c): no inspection of the same operator by the same inspector for more than three
  consecutive years; Art. 46(2a)(d) and (k): 30 calendar days for notifying dossier changes, 48
  consecutive months without certifying any operator.
* Art. 61: entry into force on the third day following publication (17 June 2018); application
  from 1 January 2022.

## Case law

C-240/23 (Herbaria Kräuterparadies, Grand Chamber, 4 October 2024), operative part read:
Art. 30(2) and 33(1) mean that neither the EU logo nor, in principle, terms referring to organic
production may be used for a processed food imported under Art. 45(1)(b)(iii) and 48(1) that
does not comply with the production rules of the Regulation; the third country's organic logo
may be used. See `herbaria`.

## Assumptions

* Weights are in grams, already computed under Annex II, Part IV, point 2.2.4 (which additives,
  yeast and other substances count as agricultural ingredients). A food with no agricultural
  ingredient does not meet the 95 % condition (and could not meet point 2.1(a) of Part IV).
* Products of hunting or fishing are agricultural ingredients (they are Annex I TFEU products)
  but are never organic (Art. 3(2)); hence the Art. 30(5)(c) route may show an organic share
  below 95 % (`huntingFishing_below95`).
* Art. 36(1)(b)(i) is read as: cost above 2 % of turnover or of standard output, and turnover
  at most EUR 25 000 or standard output at most EUR 15 000.
* Art. 35(8)(a) to (c) are alternatives (joined by "or").
* Art. 9(8): the five years run from the start of the conversion plan, counted in months.
* Part II, point 1.2.1: on simultaneous conversion the animal is organic either at the end of
  the unit's conversion period or at the end of its species period, whichever comes first.
* Bovine and equine animals: the three quarters of lifetime are counted in days from the
  later of birth and start of conversion to the date of the event.
* Poultry brought in at three days old or more is outside point 1.2.2 (no period returned).
* For imports, the EU logo and terms require compliance with the Regulation on every route
  (the text of Arts. 30(2) and 33(1)); the operative part of C-240/23 addresses route (iii), and
  para. 68 of the judgment states the same for route (ii). The third-country logo is modelled
  only for route (iii), as in the operative part.
* Art. 48(1): "expire on 31 December 2026" is read inclusively (imports on that day still
  qualify).
* Qualitative duties (separation, precautionary measures, ICS set-up, traceability) are Boolean
  inputs.

Not modelled: objectives and principles (Arts. 4 to 8), detailed production rules (Arts. 11 to
27 and Annex II beyond conversion), Art. 31, official controls (Arts. 37 to 44), Art. 45(2) to
(5), exports, delegated and implementing powers, transitional rules (Arts. 49 to 60).
-/

namespace EuLaw.Agriculture.Organic

open EuLaw.Time

/-! ## Dates (Arts. 48 and 61) -/

/-- Art. 61: publication in OJ L 150 of 14 June 2018. -/
def published : Date := ⟨2018, 6, 14⟩

/-- Art. 61, first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 61, second paragraph (as amended by Regulation (EU) 2020/1693): application from
1 January 2022. -/
def application : Date := ⟨2022, 1, 1⟩

/-- Art. 48(1), second subparagraph: recognitions of third countries for equivalence under
Art. 33(2) of Regulation (EC) No 834/2007 expire on 31 December 2026. -/
def equivalenceExpiry : Date := ⟨2026, 12, 31⟩

/-- Helper for Annex II conversion periods (Art. 10): adding more months never gives an earlier
date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-! ## Scope (Art. 2 and Annex I) -/

/-- Art. 2(1): the classes of products. -/
inductive ProductClass where
  /-- Art. 2(1)(a): live or unprocessed agricultural products, including seeds and other plant
  reproductive material. -/
  | liveOrUnprocessed
  /-- Art. 2(1)(b): processed agricultural products for use as food. -/
  | processedFood
  /-- Art. 2(1)(c): feed. -/
  | feed
  /-- Art. 2(1), second subparagraph: other products listed in Annex I to the Regulation. -/
  | annexI
  /-- Any other product. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: other products referred to in Art. 2(1). -/
inductive AnnexIProduct where
  | yeast | mateSweetcornVineLeavesEtc | salt | silkwormCocoon | gumsAndResins | beeswax
  | essentialOils | naturalCorkStoppers | cotton | wool | rawHidesAndSkins
  | herbalPreparations
  deriving DecidableEq, Repr

/-- Annex I: the twelve entries. -/
def annexIList : List AnnexIProduct :=
  [.yeast, .mateSweetcornVineLeavesEtc, .salt, .silkwormCocoon, .gumsAndResins, .beeswax,
    .essentialOils, .naturalCorkStoppers, .cotton, .wool, .rawHidesAndSkins,
    .herbalPreparations]

/-- Annex I lists twelve products. -/
theorem annexI_length : annexIList.length = 12 := rfl

/-- Art. 2(1) and (3): a product and the operation in which it is handled. -/
structure ScopeCase where
  cls : ProductClass
  /-- Art. 2(1): the product is listed in Annex I TFEU or originates from such products. -/
  annexITFEU : Bool
  /-- Art. 2(3): a mass catering operation carried out by a mass caterer. -/
  massCatering : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (3): whether the Regulation applies. -/
def inScope (c : ScopeCase) : Bool :=
  !c.massCatering &&
    match c.cls with
    | .liveOrUnprocessed | .processedFood | .feed => c.annexITFEU
    | .annexI => true
    | .other => false

/-- Art. 2(3): mass catering operations are outside the Regulation. -/
theorem massCatering_outside (c : ScopeCase) (h : c.massCatering = true) :
    inScope c = false := by
  simp [inScope, h]

/-! ## Split production (Art. 9(7) to (9)) -/

/-- Art. 9(7): the sector of the non-organic production unit. -/
inductive Sector where
  | livestock | plants | algaeAquaculture
  deriving DecidableEq, Repr

/-- Art. 9(7) to (9): a holding split into organic, in-conversion and non-organic units. -/
structure SplitHolding where
  sector : Sector
  /-- Art. 9(7): units clearly and effectively separated. -/
  clearSeparation : Bool
  /-- Art. 9(7)(a) and second subparagraph: the non-organic unit has the same species. -/
  sameSpecies : Bool
  /-- Art. 9(7)(b): the non-organic varieties can be easily differentiated. -/
  easilyDifferentiated : Bool
  /-- Art. 9(9): research or educational centre, plant nursery, seed multiplier or breeding. -/
  researchNurseryBreeding : Bool
  /-- Art. 9(8): perennial crop requiring a cultivation period of at least three years. -/
  perennialThreeYears : Bool
  /-- Art. 9(8): the production is within a conversion plan. -/
  conversionPlan : Bool
  /-- Art. 9(8): months from the start of the plan to completed conversion of the last part. -/
  planMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 9(8): the derogation for perennial crops (maximum five years). -/
def art9_8Applies (s : SplitHolding) : Bool :=
  s.sector == .plants && s.perennialThreeYears && s.conversionPlan && decide (s.planMonths ≤ 60)

/-- Art. 9(7) to (9): whether the split of the holding is allowed. -/
def splitAllowed (s : SplitHolding) : Bool :=
  s.clearSeparation &&
    (s.researchNurseryBreeding ||
      match s.sector with
      | .livestock => !s.sameSpecies
      | .plants => s.easilyDifferentiated || art9_8Applies s
      | .algaeAquaculture => true)

/-- Art. 9(8)(a): the harvest is notified at least 48 hours in advance (times in hours). -/
def harvestNoticeOk (noticeHour harvestHour : Nat) : Bool := noticeHour + 48 ≤ harvestHour

/-- Art. 9(7)(a): the same livestock species in organic and non-organic units is not allowed,
except for the operators of Art. 9(9). -/
theorem split_livestock_sameSpecies (s : SplitHolding) (h1 : s.sector = .livestock)
    (h2 : s.sameSpecies = true) (h3 : s.researchNurseryBreeding = false) :
    splitAllowed s = false := by
  simp [splitAllowed, h1, h2, h3]

/-- Art. 9(7): no split is allowed without clear and effective separation. -/
theorem split_needs_separation (s : SplitHolding) (h : s.clearSeparation = false) :
    splitAllowed s = false := by
  simp [splitAllowed, h]

/-- Art. 9(8): a conversion plan longer than five years does not benefit from the derogation. -/
theorem art9_8_five_years (s : SplitHolding) (h : 60 < s.planMonths) :
    art9_8Applies s = false := by
  have : ¬ s.planMonths ≤ 60 := by omega
  simp [art9_8Applies, this]

/-! ## Conversion (Art. 10 and Annex II) -/

/-- Annex II, Part I, points 1.7.1 and 1.7.5(b): the kind of crop or land. -/
inductive CropKind where
  /-- Point 1.7.1: crops other than grassland, forage and perennial crops (before sowing). -/
  | annual
  /-- Point 1.7.1: grassland or perennial forage (before use as organic feed). -/
  | grasslandOrPerennialForage
  /-- Point 1.7.1: perennial crops other than forage (before the first harvest). -/
  | perennialOther
  /-- Point 1.7.5(b): pasturages and open air areas used by non-herbivore species. -/
  | nonHerbivorePasture
  deriving DecidableEq, Repr

/-- Annex II, Part I, points 1.7.1 and 1.7.5(b): minimum conversion period in months. -/
def cropMonths : CropKind → Nat
  | .annual => 24
  | .grasslandOrPerennialForage => 24
  | .perennialOther => 36
  | .nonHerbivorePasture => 12

/-- Annex II, Part I, point 1.7.1 (with Art. 10(2): the period starts at the earliest on
notification): the product is organic if the reference event (sowing, use as feed or first
harvest) is on or after the end of the conversion period. -/
def plantOrganic (k : CropKind) (start event : Date) : Bool :=
  decide (start.addMonths (cropMonths k) ≤ event)

/-- Annex II, Part I, point 1.7.1: once organic, a later event is also organic. -/
theorem plantOrganic_mono {k : CropKind} {start e₁ e₂ : Date}
    (h : plantOrganic k start e₁ = true) (he : e₁ ≤ e₂) : plantOrganic k start e₂ = true := by
  unfold plantOrganic at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans h he

/-- Annex II, Part I, point 1.7.1: the three-year period for perennial crops is the longest;
whatever satisfies it also satisfies the two-year period. -/
theorem perennial_implies_annual {start event : Date} (hv : start.Valid)
    (h : plantOrganic .perennialOther start event = true) :
    plantOrganic .annual start event = true := by
  unfold plantOrganic at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (addMonths_le_addMonths hv (by decide : cropMonths .annual ≤ 36)) h

/-- Annex II, Part I, point 1.7.1: grassland has the same two-year period as annual crops, not
three years. -/
theorem grassland_two_years : cropMonths .grasslandOrPerennialForage = 24 := rfl

/-- Annex II, Part II, point 1.2.2: livestock categories. -/
inductive Livestock where
  /-- Point (a): bovine and equine animals for meat production. -/
  | bovineEquineMeat
  /-- Point (b): ovine, caprine and porcine animals. -/
  | ovineCaprinePorcine
  /-- Point (b): animals for milk production. -/
  | milkAnimals
  /-- Point (c): poultry for meat production other than Peking ducks. -/
  | poultryMeat
  /-- Point (d): Peking ducks. -/
  | pekingDuck
  /-- Point (e): poultry for egg production. -/
  | layingHens
  /-- Point (f): bees. -/
  | bees
  deriving DecidableEq, Repr

/-- Annex II: a conversion period in months or in weeks. -/
inductive Period where
  | months (n : Nat)
  | weeks (n : Nat)
  deriving DecidableEq, Repr

/-- Annex II: the end date of a conversion period started on `start`. -/
def Period.endDate (start : Date) : Period → Date
  | .months n => start.addMonths n
  | .weeks n => start.addDays (7 * n)

/-- Annex II, Part II, point 1.2.2: conversion period by type of animal production. -/
def livestockPeriod : Livestock → Period
  | .bovineEquineMeat => .months 12
  | .ovineCaprinePorcine => .months 6
  | .milkAnimals => .months 6
  | .poultryMeat => .weeks 10
  | .pekingDuck => .weeks 7
  | .layingHens => .weeks 6
  | .bees => .months 12

/-- Annex II, Part II, point 1.2.2(c) to (e): the poultry periods apply to birds brought in
before they are three days old. -/
def youngPoultryOnly : Livestock → Bool
  | .poultryMeat | .pekingDuck | .layingHens => true
  | _ => false

/-- Annex II, Part II, point 1.2.2: an animal in conversion. -/
structure Animal where
  kind : Livestock
  birth : Date
  /-- Point 1.2.2(c) to (e): brought in before it was three days old. -/
  broughtInYoung : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part II, point 1.2.2(a): at least three quarters of the lifetime under the
conversion rules (days counted from the later of birth and start of conversion). -/
def threeQuartersLifetime (birth start event : Date) : Bool :=
  decide (3 * (event.toDays - birth.toDays) ≤ 4 * (event.toDays - max start.toDays birth.toDays))

/-- Annex II, Part II, point 1.2.2: the animal and its products are organic at `event`. -/
def livestockOrganic (a : Animal) (start event : Date) : Bool :=
  (!youngPoultryOnly a.kind || a.broughtInYoung) &&
    decide ((livestockPeriod a.kind).endDate start ≤ event) &&
    (a.kind != .bovineEquineMeat || threeQuartersLifetime a.birth start event)

/-- Annex II, Part II, point 1.2.1: on simultaneous conversion of the unit and of its animals,
the animals may be organic at the end of the unit's conversion period (Part I, points 1.7.1 and
1.7.5(b)) even if their own period is longer. -/
def animalOrganicSimultaneous (a : Animal) (unit : CropKind) (start event : Date) : Bool :=
  livestockOrganic a start event || plantOrganic unit start event

/-- Annex II, Part II, point 1.2.1: simultaneous conversion never makes an animal organic later
than its own period would. -/
theorem simultaneous_no_later (a : Animal) (u : CropKind) (start event : Date)
    (h : livestockOrganic a start event = true) :
    animalOrganicSimultaneous a u start event = true := by
  simp [animalOrganicSimultaneous, h]

/-- Annex II, Part III, point 3.1.1: types of aquaculture facility. -/
inductive AquaFacility where
  /-- Point (a): facilities that cannot be drained, cleaned and disinfected. -/
  | notDrainable
  /-- Point (b): facilities that have been drained or fallowed. -/
  | drainedOrFallowed
  /-- Point (c): facilities drained, cleaned and disinfected. -/
  | drainedCleanedDisinfected
  /-- Point (d): open water facilities, including bivalve molluscs. -/
  | openWater
  deriving DecidableEq, Repr

/-- Annex II, Part III, point 3.1.1: aquaculture conversion periods in months. -/
def aquaMonths : AquaFacility → Nat
  | .notDrainable => 24
  | .drainedOrFallowed => 12
  | .drainedCleanedDisinfected => 6
  | .openWater => 3

/-- Annex II, Part III, point 2.1.1: algae collection, six months. -/
def algaeCollectionMonths : Nat := 6

/-- Annex II, Part III, point 2.1.2: algae cultivation, six months or one full production cycle,
whichever is the longer. -/
def algaeCultivationMonths (cycleMonths : Nat) : Nat := max 6 cycleMonths

/-- Annex II, Part III, point 2.1.2: never shorter than algae collection. -/
theorem algaeCultivation_ge_collection (c : Nat) :
    algaeCollectionMonths ≤ algaeCultivationMonths c := by
  show 6 ≤ max 6 c
  exact Nat.le_max_left 6 c

/-- Art. 10(3): retroactive recognition of a previous period, either for land under measures of
a programme under Regulation (EU) No 1305/2013 or for land untreated for at least three years. -/
def retroactiveRecognition (rdpMeasures : Bool) (untreatedYears : Nat) : Bool :=
  rdpMeasures || decide (3 ≤ untreatedYears)

/-- Art. 10(4) and Art. 30(3): products produced during the conversion period. -/
inductive ConversionProduct where
  /-- Art. 10(4)(a): plant reproductive material. -/
  | plantReproductiveMaterial
  /-- Art. 10(4)(b): food or feed of plant origin with a single agricultural crop ingredient. -/
  | singleCropPlantFoodOrFeed
  /-- Plant food or feed with more than one agricultural crop ingredient. -/
  | multiCropPlantProduct
  /-- Products of animal origin, algae or aquaculture. -/
  | animalOrAquatic
  deriving DecidableEq, Repr

/-- Art. 10(4) and Art. 30(3): whether the product may be marketed as "in-conversion"
(at least 12 months of conversion before harvest). -/
def inConversionLabelAllowed (p : ConversionProduct) (start harvest : Date) : Bool :=
  match p with
  | .plantReproductiveMaterial | .singleCropPlantFoodOrFeed => decide (start.addMonths 12 ≤ harvest)
  | _ => false

/-- Art. 10(4): products of animal origin are never marketed as in-conversion. -/
theorem animal_never_inConversion (start harvest : Date) :
    inConversionLabelAllowed .animalOrAquatic start harvest = false := rfl

/-- Art. 10(4) and Annex II, Part I, point 1.7.1: whatever is organic as an annual crop could
already have been marketed as in-conversion. -/
theorem organic_implies_inConversion {start event : Date} (hv : start.Valid)
    (h : plantOrganic .annual start event = true) :
    inConversionLabelAllowed .singleCropPlantFoodOrFeed start event = true := by
  unfold plantOrganic at h
  unfold inConversionLabelAllowed
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (addMonths_le_addMonths hv (by decide : 12 ≤ cropMonths .annual)) h

/-! ## Precautionary measures and suspected non-compliance (Arts. 28 and 29) -/

/-- Art. 28(2): the operator's situation where a non-authorised product or substance is
present. -/
structure OperatorSuspicion where
  nonAuthorisedPresent : Bool
  /-- Art. 28(2)(b): the suspicion has been substantiated. -/
  substantiated : Bool
  /-- Art. 28(2)(c): the suspicion has been eliminated. -/
  eliminated : Bool
  deriving DecidableEq, Repr

/-- Art. 28(2)(c): the operator may market the product as organic or in-conversion only if
there is no suspicion or it has been eliminated. -/
def operatorMayMarket (s : OperatorSuspicion) : Bool :=
  !s.nonAuthorisedPresent || (s.eliminated && !s.substantiated)

/-- Art. 28(2)(d): the operator must immediately inform the authority where the suspicion is
substantiated or cannot be eliminated. -/
def operatorMustInform (s : OperatorSuspicion) : Bool :=
  s.nonAuthorisedPresent && (s.substantiated || !s.eliminated)

/-- Art. 28(2)(c) and (d): an operator that may not market the product must inform the
authority. -/
theorem mustInform_of_not_market (s : OperatorSuspicion) (h : operatorMayMarket s = false) :
    operatorMustInform s = true := by
  cases s with
  | mk p sub e => cases p <;> cases sub <;> cases e <;> simp_all [operatorMayMarket, operatorMustInform]

/-- Art. 29(1)(a): events that trigger an official investigation. -/
def investigationTriggered (substantiatedInfo informedByOperator detected : Bool) : Bool :=
  substantiatedInfo || informedByOperator || detected

/-- Art. 29: the state of the official investigation. -/
inductive Investigation where
  /-- No investigation. -/
  | none
  /-- Art. 29(1)(b): pending. -/
  | pending
  /-- Art. 29(2): concluded with what has been established: (a) use of non-authorised products
  or substances, (b) failure to take the precautionary measures of Art. 28(1), (c) failure to
  respond to previous requests. -/
  | concluded (usedNonAuthorised noPrecautions ignoredRequests : Bool)
  deriving DecidableEq, Repr

/-- Arts. 29(1)(b), 29(2) and 29(5): whether the product may be marketed as organic or
in-conversion. `nationalBar` is a national threshold rule kept under Art. 29(5), which applies
only to products of that Member State (`domestic`). -/
def authorityPermits (nationalBar domestic : Bool) : Investigation → Bool
  | .none => true
  | .pending => false
  | .concluded u p r => !(u || p || r) && !(nationalBar && domestic)

/-- Art. 29(1)(b): provisional prohibition while the investigation is pending. -/
theorem pending_prohibits (n d : Bool) : authorityPermits n d .pending = false := rfl

/-- Art. 29(2): mere presence, without an established fault, does not bar the product (absent a
national rule under Art. 29(5)). -/
theorem presence_alone_not_barred (d : Bool) :
    authorityPermits false d (.concluded false false false) = true := rfl

/-- Art. 29(5): a national threshold rule cannot bar products of other Member States. -/
theorem nationalRule_not_against_others (n : Bool) :
    authorityPermits n false (.concluded false false false) = true := by
  cases n <;> rfl

/-- Art. 29(2): any established ground bars the product. -/
theorem established_ground_bars (n d u p r : Bool) (h : (u || p || r) = true) :
    authorityPermits n d (.concluded u p r) = false := by
  simp [authorityPermits, h]

/-! ## Terms referring to organic production (Art. 30) -/

/-- Art. 30(5): a processed food. Weights in grams, computed under Annex II, Part IV,
point 2.2.4. -/
structure ProcessedFood where
  /-- Total weight of agricultural ingredients. -/
  agriculturalWeight : Nat
  /-- Weight of the organic agricultural ingredients. -/
  organicWeight : Nat
  /-- Art. 30(5)(a)(i): compliance with Part IV of Annex II and the Art. 16(3) rules. -/
  compliesPartIV : Bool
  /-- Art. 30(5)(b)(ii) and (c)(iv): compliance with points 1.5, 2.1(a), 2.1(b) and 2.2.1 of
  Part IV (without the restriction on non-organic agricultural ingredients). -/
  compliesPartIVCore : Bool
  /-- Art. 30(5)(a)(iii): flavourings natural and all their components organic. -/
  flavouringsOk : Bool
  /-- Art. 30(5)(b)(i): the organic ingredients comply with the production rules. -/
  organicIngredientsComply : Bool
  /-- Art. 30(5)(c)(i): the main ingredient is a product of hunting or fishing. -/
  mainIngredientHuntingFishing : Bool
  /-- Art. 30(5)(c)(ii): the term relates to another, organic, ingredient. -/
  termRelatesToOtherOrganic : Bool
  /-- Art. 30(5)(c)(iii): all other agricultural ingredients are organic. -/
  otherAgriculturalOrganic : Bool
  /-- Art. 30(4): Union law requires GMO labelling for the product. -/
  gmoLabelling : Bool
  deriving DecidableEq, Repr

/-- Art. 30(5)(a)(ii): at least 95 % of the agricultural ingredients by weight are organic. -/
def meets95 (f : ProcessedFood) : Bool :=
  decide (0 < f.agriculturalWeight ∧ 95 * f.agriculturalWeight ≤ 100 * f.organicWeight)

/-- Art. 30(5)(b)(i): less than 95 % of the agricultural ingredients by weight are organic. -/
def below95 (f : ProcessedFood) : Bool :=
  decide (100 * f.organicWeight < 95 * f.agriculturalWeight)

/-- Art. 30(5)(a) with Art. 30(4): sales description and list of ingredients. -/
def routeA (f : ProcessedFood) : Bool :=
  !f.gmoLabelling && f.compliesPartIV && f.flavouringsOk && meets95 f

/-- Art. 30(5)(b) with Art. 30(4): list of ingredients only. -/
def routeB (f : ProcessedFood) : Bool :=
  !f.gmoLabelling && f.organicIngredientsComply && f.compliesPartIVCore && below95 f

/-- Art. 30(5)(c) with Art. 30(4): main ingredient from hunting or fishing. -/
def routeC (f : ProcessedFood) : Bool :=
  f.mainIngredientHuntingFishing && f.termRelatesToOtherOrganic && f.otherAgriculturalOrganic &&
    f.compliesPartIVCore && !f.gmoLabelling

/-- Art. 30(5): where terms referring to organic production may appear. -/
inductive Placement where
  /-- Points (a) and (c): sales description and list of ingredients. -/
  | salesDescription
  /-- Point (b): list of ingredients only. -/
  | ingredientsListOnly
  /-- No reference to organic production. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 30(5): whether terms may appear in the sales description. -/
def termInSalesDescription (f : ProcessedFood) : Bool := routeA f || routeC f

/-- Art. 30(5): the placement allowed for terms referring to organic production. -/
def placement (f : ProcessedFood) : Placement :=
  if termInSalesDescription f then .salesDescription
  else if routeB f then .ingredientsListOnly
  else .none

/-- Art. 30(5), third subparagraph: lists under points (b) and (c) state the total percentage
of organic ingredients. -/
def percentageRequired (f : ProcessedFood) : Bool :=
  (!routeA f && routeC f) || (!termInSalesDescription f && routeB f)

/-- Art. 30(5)(a): route (a) implies the 95 % threshold. -/
theorem routeA_meets95 (f : ProcessedFood) (h : routeA f = true) : meets95 f = true := by
  unfold routeA at h
  simp only [Bool.and_eq_true] at h
  exact h.2

/-- Art. 30(5)(a)(ii): the 95 % threshold is necessary for a term in the sales description of
a processed food whose main ingredient is not a product of hunting or fishing. -/
theorem sales_description_requires_95 (f : ProcessedFood) (h : termInSalesDescription f = true)
    (hm : f.mainIngredientHuntingFishing = false) :
    95 * f.agriculturalWeight ≤ 100 * f.organicWeight := by
  have hA : routeA f = true := by
    unfold termInSalesDescription routeC at h
    simp only [hm, Bool.false_and, Bool.or_false] at h
    exact h
  have h95 := routeA_meets95 f hA
  unfold meets95 at h95
  simp only [decide_eq_true_eq] at h95
  exact h95.2

/-- Art. 30(5)(a)(ii) and (b)(i): the two thresholds are mutually exclusive. -/
theorem meets95_below95_exclusive (f : ProcessedFood) (h1 : meets95 f = true) :
    below95 f = false := by
  unfold meets95 at h1
  unfold below95
  simp only [decide_eq_true_eq] at h1
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 30(5): routes (a) and (b) never both apply. -/
theorem routeA_routeB_exclusive (f : ProcessedFood) (h : routeA f = true) :
    routeB f = false := by
  have := meets95_below95_exclusive f (routeA_meets95 f h)
  unfold routeB
  simp [this]

/-- Art. 30(5)(a)(ii): raising the organic share keeps the 95 % threshold met. -/
theorem meets95_mono (f : ProcessedFood) {w : Nat} (hw : f.organicWeight ≤ w)
    (h : meets95 f = true) : meets95 { f with organicWeight := w } = true := by
  unfold meets95 at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 30(4): a product requiring GMO labelling never bears terms referring to organic
production. -/
theorem gmo_no_term (f : ProcessedFood) (h : f.gmoLabelling = true) : placement f = .none := by
  simp [placement, termInSalesDescription, routeA, routeB, routeC, h]

/-- Art. 30(5)(c): a wild salmon pie (main ingredient wild salmon, 700 g, counted as an
agricultural ingredient) with 300 g of organic vegetables and no other agricultural
ingredient. -/
def wildSalmonPie : ProcessedFood :=
  { agriculturalWeight := 1000, organicWeight := 300, compliesPartIV := false,
    compliesPartIVCore := true, flavouringsOk := true, organicIngredientsComply := true,
    mainIngredientHuntingFishing := true, termRelatesToOtherOrganic := true,
    otherAgriculturalOrganic := true, gmoLabelling := false }

/-- Art. 30(5)(c): counterexample showing that the hunting or fishing exception is real: the
term may appear in the sales description with an organic share of 30 %. -/
theorem huntingFishing_below95 :
    termInSalesDescription wildSalmonPie = true ∧ meets95 wildSalmonPie = false := by decide

/-- Art. 30(5)(a): a muesli with 96 % organic agricultural ingredients. -/
def muesli : ProcessedFood :=
  { agriculturalWeight := 1000, organicWeight := 960, compliesPartIV := true,
    compliesPartIVCore := true, flavouringsOk := true, organicIngredientsComply := true,
    mainIngredientHuntingFishing := false, termRelatesToOtherOrganic := false,
    otherAgriculturalOrganic := false, gmoLabelling := false }

/-- Art. 30(5)(a): non-vacuity witness for the sales description route. -/
theorem muesli_sales : placement muesli = .salesDescription := by decide

/-- Art. 30(5)(a)(i): the 95 % threshold is not sufficient: the same muesli without compliance
with Part IV of Annex II cannot use the term in its sales description. -/
theorem threshold_not_sufficient :
    meets95 { muesli with compliesPartIV := false } = true ∧
      termInSalesDescription { muesli with compliesPartIV := false } = false := by decide

/-- Art. 30(6): a processed feed. Dry matter in grams. -/
structure ProcessedFeed where
  /-- Art. 30(6)(a): compliance with Parts II, III and V of Annex II and Art. 17(3) rules. -/
  compliesAnnexII : Bool
  /-- Art. 30(6)(b): all ingredients of agricultural origin are organic. -/
  allAgriculturalOrganic : Bool
  dryMatter : Nat
  organicDryMatter : Nat
  deriving DecidableEq, Repr

/-- Art. 30(6): terms in the sales description and list of ingredients of processed feed. -/
def feedTermAllowed (f : ProcessedFeed) : Bool :=
  f.compliesAnnexII && f.allAgriculturalOrganic &&
    decide (0 < f.dryMatter ∧ 95 * f.dryMatter ≤ 100 * f.organicDryMatter)

/-! ## Compulsory indications and the EU logo (Arts. 32 and 33) -/

/-- Arts. 30(3), 30(5) and 33(1): the kind of product bearing terms. -/
inductive LabelKind where
  /-- An organic product, including processed food under Art. 30(5)(a). -/
  | organic
  /-- Art. 30(5)(b): terms in the list of ingredients only. -/
  | processedListOnly
  /-- Art. 30(5)(c): main ingredient from hunting or fishing. -/
  | processedHuntingFishing
  /-- Art. 30(3): in-conversion product. -/
  | inConversion
  deriving DecidableEq, Repr

/-- Arts. 32 and 33: the labelling case. -/
structure LabelCase where
  kind : LabelKind
  /-- Art. 33(1): the product complies with the Regulation. -/
  compliesRegulation : Bool
  food : Bool
  prepacked : Bool
  /-- Art. 33(3): imported from a third country. -/
  importedFromThirdCountry : Bool
  /-- Art. 2(3): product of a mass catering operation. -/
  massCatering : Bool
  deriving DecidableEq, Repr

/-- Art. 33(1) and Art. 2(3): the EU logo may be used. -/
def euLogoAllowed (c : LabelCase) : Bool :=
  c.compliesRegulation && !c.massCatering && c.kind == .organic

/-- Art. 32(1)(b) and Art. 33(3): the EU logo is compulsory on prepacked food, except for
in-conversion products and Art. 30(5)(b) and (c) food; optional for imports. -/
def euLogoMandatory (c : LabelCase) : Bool :=
  euLogoAllowed c && c.food && c.prepacked && !c.importedFromThirdCountry

/-- Art. 32(1)(a): the code number of the control authority or body appears whenever terms
are used. -/
def controlCodeRequired (bearsTerms : Bool) : Bool := bearsTerms

/-- Arts. 32(1)(b) and 33(1): whenever the logo is compulsory, it is allowed. -/
theorem mandatory_allowed (c : LabelCase) (h : euLogoMandatory c = true) :
    euLogoAllowed c = true := by
  unfold euLogoMandatory at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 33(1), third subparagraph: no EU logo for in-conversion products and Art. 30(5)(b) and
(c) food. -/
theorem logo_only_organic (c : LabelCase) (h : c.kind ≠ .organic) : euLogoAllowed c = false := by
  simp [euLogoAllowed, h]

/-- Art. 32(2): the place of farming indication. -/
inductive Origin where
  | eu
  | nonEu
  | euNonEu
  deriving DecidableEq, Repr

/-- Art. 32(2): whether an indication is permitted, given the weights of agricultural raw
materials farmed in the Union and in third countries; up to 5 % of the total may be
disregarded. -/
def originPermitted (eu nonEu : Nat) : Origin → Bool
  | .eu => decide (0 < eu ∧ 20 * nonEu ≤ eu + nonEu)
  | .nonEu => decide (0 < nonEu ∧ 20 * eu ≤ eu + nonEu)
  | .euNonEu => decide (0 < eu ∧ 0 < nonEu)

/-- Art. 32(2): some indication is always available for a product with raw materials. -/
theorem origin_exists (eu nonEu : Nat) (h : 0 < eu + nonEu) :
    ∃ o, originPermitted eu nonEu o = true := by
  by_cases h1 : 0 < eu
  · by_cases h2 : 0 < nonEu
    · exact ⟨.euNonEu, by simp [originPermitted, h1, h2]⟩
    · exact ⟨.eu, by simp [originPermitted]; omega⟩
  · exact ⟨.nonEu, by simp [originPermitted]; omega⟩

/-- Art. 32(2): "EU Agriculture" and "non-EU Agriculture" are never both permitted. -/
theorem origin_eu_nonEu_exclusive (eu nonEu : Nat) (h : originPermitted eu nonEu .eu = true) :
    originPermitted eu nonEu .nonEu = false := by
  simp only [originPermitted, decide_eq_true_eq, decide_eq_false_iff_not] at *
  omega

/-- Art. 32(2): where more than 5 % comes from each side, only "EU/non-EU Agriculture" is
permitted. -/
theorem origin_mixed_only (eu nonEu : Nat) (h1 : eu + nonEu < 20 * nonEu)
    (h2 : eu + nonEu < 20 * eu) :
    originPermitted eu nonEu .eu = false ∧ originPermitted eu nonEu .nonEu = false ∧
      originPermitted eu nonEu .euNonEu = true := by
  simp only [originPermitted, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-! ## Certification (Arts. 34 and 35) -/

/-- Arts. 34(2) and 35(8): an operator selling directly to the final consumer. -/
structure Seller where
  prepacked : Bool
  feed : Bool
  directToFinalConsumer : Bool
  /-- Arts. 34(2) and 35(8): produces, prepares, stores other than at the point of sale,
  imports from a third country, or subcontracts such activities. -/
  otherActivities : Bool
  /-- Art. 35(8)(a): sales in kg per year. -/
  salesKg : Nat
  /-- Art. 35(8)(b): annual turnover in unpacked organic products, in cents. -/
  turnoverCents : Nat
  /-- Art. 35(8)(c): potential certification cost, in cents. -/
  certCostCents : Nat
  deriving DecidableEq, Repr

/-- Art. 34(2): exemption from notification and from the certificate for sellers of prepacked
organic products directly to the final consumer. -/
def art34_2Exempt (s : Seller) : Bool :=
  s.prepacked && s.directToFinalConsumer && !s.otherActivities

/-- Art. 35(8): the limits applied by a Member State (EU ceilings or stricter national limits). -/
structure ExemptionLimits where
  kg : Nat
  turnoverCents : Nat
  /-- Point (c): cost share threshold in basis points. -/
  costShareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 35(8)(a) to (c): 5 000 kg, EUR 20 000, 2 %. -/
def euLimits : ExemptionLimits := ⟨5000, 2000000, 200⟩

/-- Art. 35(8): the national limits are no less strict than the Union limits. -/
def ExemptionLimits.stricter (n : ExemptionLimits) : Bool :=
  n.kg ≤ euLimits.kg && n.turnoverCents ≤ euLimits.turnoverCents &&
    euLimits.costShareBp ≤ n.costShareBp

/-- Art. 35(8): a Member State may exempt the seller from the certificate (points (a) to (c)
read as alternatives). -/
def art35_8Exemptable (l : ExemptionLimits) (s : Seller) : Bool :=
  !s.prepacked && !s.feed && s.directToFinalConsumer && !s.otherActivities &&
    (decide (s.salesKg ≤ l.kg) || decide (s.turnoverCents ≤ l.turnoverCents) ||
      decide (l.costShareBp * s.turnoverCents < 10000 * s.certCostCents))

/-- Art. 35(8), second subparagraph: stricter national limits exempt fewer sellers. -/
theorem stricter_fewer (n : ExemptionLimits) (hn : n.stricter = true) (s : Seller)
    (h : art35_8Exemptable n s = true) : art35_8Exemptable euLimits s = true := by
  simp only [ExemptionLimits.stricter, art35_8Exemptable, Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq] at hn h ⊢
  have hk : n.kg ≤ 5000 := hn.1.1
  have ht : n.turnoverCents ≤ 2000000 := hn.1.2
  have hc : 200 ≤ n.costShareBp := hn.2
  simp only [euLimits]
  obtain ⟨hl, hr⟩ := h
  refine ⟨hl, ?_⟩
  rcases hr with (h1 | h2) | h3
  · left; left; omega
  · left; right; omega
  · right
    have : 200 * s.turnoverCents ≤ n.costShareBp * s.turnoverCents :=
      Nat.mul_le_mul_right _ hc
    omega

/-- Art. 35(2): placing on the market as organic requires a certificate unless exempt under
Art. 34(2) or Art. 35(8). -/
def mayPlaceAsOrganic (hasCertificate memberStateExempts : Bool) (l : ExemptionLimits)
    (s : Seller) : Bool :=
  hasCertificate || art34_2Exempt s || (memberStateExempts && art35_8Exemptable l s)

/-- Art. 35(7): the product categories for certification. -/
inductive CertCategory where
  | unprocessedPlants | livestock | algaeAquaculture | processedFood | feed | wine | other
  deriving DecidableEq, Repr

/-- Art. 35(4): at most one control body per Member State and category of products. The list
holds (Member State code, category, control body code) for each certificate. -/
def singleBodyOk (certs : List (String × CertCategory × String)) : Bool :=
  certs.all fun c => certs.all fun d => !(c.1 == d.1 && c.2.1 == d.2.1) || c.2.2 == d.2.2

/-- Art. 35(5): a member of a group may not hold an individual certificate for activities
covered by the group certificate. -/
def individualCertificateAllowed (groupMember coveredByGroup : Bool) : Bool :=
  !(groupMember && coveredByGroup)

/-! ## Groups of operators (Art. 36) -/

/-- Art. 36(1)(b)(ii): kind of holding. -/
inductive HoldingType where
  | general
  | greenhouse
  /-- Exclusively permanent grassland. -/
  | permanentGrassland
  deriving DecidableEq, Repr

/-- Art. 36(1)(b)(ii): maximum holding area in square metres (5 ha, 0.5 ha, 15 ha). -/
def maxArea : HoldingType → Nat
  | .general => 50000
  | .greenhouse => 5000
  | .permanentGrassland => 150000

/-- Art. 36(1): a member of a group. Amounts in cents, areas in square metres. -/
structure Member where
  /-- Art. 36(1)(a): farmer or producer of algae or aquaculture animals. -/
  farmerOrAquaculture : Bool
  certCostCents : Nat
  turnoverCents : Nat
  standardOutputCents : Nat
  holdingArea : Nat
  holdingType : HoldingType
  deriving DecidableEq, Repr

/-- Art. 36(1)(b)(i): certification cost above 2 % of turnover or standard output, and annual
turnover at most EUR 25 000 or standard output at most EUR 15 000. -/
def smallByCost (m : Member) : Bool :=
  (decide (m.turnoverCents < 50 * m.certCostCents) ||
      decide (m.standardOutputCents < 50 * m.certCostCents)) &&
    (decide (m.turnoverCents ≤ 2500000) || decide (m.standardOutputCents ≤ 1500000))

/-- Art. 36(1)(b)(ii): holding within the maximum area. -/
def smallByArea (m : Member) : Bool := decide (m.holdingArea ≤ maxArea m.holdingType)

/-- Art. 36(1)(a) and (b): the member is eligible. -/
def memberEligible (m : Member) : Bool :=
  m.farmerOrAquaculture && (smallByCost m || smallByArea m)

/-- Art. 36(1): a group of operators. -/
structure Group where
  members : List Member
  /-- Art. 36(1)(c) and (d): established in a Member State or third country, legal
  personality. -/
  establishedWithLegalPersonality : Bool
  /-- Art. 36(1)(e): geographical proximity in the same Member State or third country. -/
  proximity : Bool
  /-- Art. 36(1)(f): joint marketing system. -/
  jointMarketing : Bool
  /-- Art. 36(1)(g): system for internal controls with the documented procedures. -/
  ics : Bool
  /-- Art. 36(1)(h): an ICS manager and at least one ICS inspector are appointed. -/
  managerAndInspector : Bool
  /-- Art. 36(1)(h): the ICS manager and inspector positions are combined. -/
  positionsCombined : Bool

/-- Art. 36(1): the group meets the requirements. -/
def groupValid (g : Group) : Bool :=
  !g.members.isEmpty && g.members.all memberEligible && g.establishedWithLegalPersonality &&
    g.proximity && g.jointMarketing && g.ics && g.managerAndInspector && !g.positionsCombined

/-- Art. 36(1)(b)(ii): a smaller holding of the same type stays eligible. -/
theorem smallByArea_mono (m : Member) {a : Nat} (ha : a ≤ m.holdingArea)
    (h : smallByArea m = true) : smallByArea { m with holdingArea := a } = true := by
  unfold smallByArea at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 36(1)(b): every member of a valid group meets one of the two size criteria. -/
theorem groupValid_members (g : Group) (h : groupValid g = true) (m : Member)
    (hm : m ∈ g.members) : smallByCost m = true ∨ smallByArea m = true := by
  unfold groupValid at h
  simp only [Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.1.1.1.1.1.2 m hm
  simp only [memberEligible, Bool.and_eq_true, Bool.or_eq_true] at this
  exact this.2

/-- Art. 36(1)(h): a group whose ICS manager is also the inspector is not valid. -/
theorem combined_positions_invalid (g : Group) (h : g.positionsCombined = true) :
    groupValid g = false := by
  simp [groupValid, h]

/-- Art. 36(2), second subparagraph: deficiencies in the ICS. -/
inductive IcsDeficiency where
  /-- Point (a): products from suspended or withdrawn members or units. -/
  | suspendedMembersProducts
  /-- Point (b): marketing products for which the ICS manager prohibited the organic reference. -/
  | prohibitedProductsMarketed
  /-- Point (c): new members or activities without the internal approval procedure. -/
  | unapprovedMembers
  /-- Point (d): no annual physical on-the-spot inspection of a member. -/
  | noAnnualInspection
  /-- Point (e): suspended or withdrawn members not indicated in the list. -/
  | listNotUpdated
  /-- Point (f): serious deviations between internal and official controls. -/
  | seriousDeviations
  /-- Point (g): serious deficiencies in measures or follow-up. -/
  | followUpDeficiencies
  /-- Point (h): inadequate number or competences of ICS inspectors. -/
  | inadequateInspectors
  deriving DecidableEq, Repr

/-- Art. 36(2): the certificate of the whole group is withdrawn where ICS deficiencies affect the
integrity of organic and in-conversion products. -/
def withdrawGroupCertificate (ds : List IcsDeficiency) (affectsIntegrity : Bool) : Bool :=
  !ds.isEmpty && affectsIntegrity

/-! ## Imports (Arts. 45 to 48) -/

/-- Art. 45(1)(b): the three alternative routes. -/
inductive ImportRoute where
  /-- Point (i): compliance with the Regulation, controls by bodies recognised under Art. 46. -/
  | compliance
  /-- Point (ii): third country recognised under a trade agreement (Art. 47). -/
  | tradeAgreement
  /-- Point (iii): third country recognised under Reg 834/2007 (Art. 48). -/
  | equivalence834
  deriving DecidableEq, Repr

/-- Art. 45(1): a product imported for placing on the Union market as organic. -/
structure ImportCase where
  route : ImportRoute
  /-- Art. 45(1)(a): a product referred to in Art. 2(1). -/
  art2Product : Bool
  /-- Art. 45(1)(c): traceability information available at any time. -/
  traceability : Bool
  /-- Art. 45(1)(b)(i): compliance with Chapters II, III and IV. -/
  compliesChaptersIIToIV : Bool
  /-- Art. 45(1)(b)(i): certificates from control authorities or bodies recognised under
  Art. 46. -/
  recognisedCertificates : Bool
  /-- Art. 45(1)(b)(ii): compliance with the conditions of the trade agreement. -/
  meetsAgreement : Bool
  /-- Art. 45(1)(b)(iii): compliance with the third country's equivalent rules. -/
  compliesThirdCountryRules : Bool
  /-- Art. 45(1)(b)(iii): certificate of inspection. -/
  certificateOfInspection : Bool
  /-- Date of import. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 45(1)(b), with the expiry of Art. 48(1): the chosen route is met. -/
def routeMet (i : ImportCase) : Bool :=
  match i.route with
  | .compliance => i.compliesChaptersIIToIV && i.recognisedCertificates
  | .tradeAgreement => i.meetsAgreement
  | .equivalence834 =>
      decide (i.date ≤ equivalenceExpiry) && i.compliesThirdCountryRules &&
        i.certificateOfInspection

/-- Art. 45(1): the product may be imported as organic. -/
def importableAsOrganic (i : ImportCase) : Bool :=
  i.art2Product && routeMet i && i.traceability

/-- Arts. 30(2) and 33(1), as interpreted in C-240/23: the EU logo and terms referring to organic
production require compliance with the Regulation, whatever the import route. -/
def importEuLogoAllowed (i : ImportCase) : Bool :=
  importableAsOrganic i && i.compliesChaptersIIToIV

/-- C-240/23, operative part, second paragraph: the organic logo of a third country recognised
under Art. 48(1) may be used in the Union. -/
def thirdCountryLogoAllowed (i : ImportCase) : Bool :=
  importableAsOrganic i && i.route == .equivalence834

/-- Art. 48(1): after 31 December 2026 the equivalence route is closed. -/
theorem equivalence_expired (i : ImportCase) (hr : i.route = .equivalence834)
    (hd : equivalenceExpiry < i.date) : importableAsOrganic i = false := by
  have : ¬ i.date ≤ equivalenceExpiry := fun h => absurd (Nat.lt_of_lt_of_le hd h) (Nat.lt_irrefl _)
  simp [importableAsOrganic, routeMet, hr, this]

/-- Art. 45(1)(b)(i): an import under the compliance route may bear the EU logo. -/
theorem compliance_route_logo (i : ImportCase) (hr : i.route = .compliance)
    (h : importableAsOrganic i = true) : importEuLogoAllowed i = true := by
  unfold importableAsOrganic routeMet at h
  rw [hr] at h
  simp only [Bool.and_eq_true] at h
  simp [importEuLogoAllowed, importableAsOrganic, routeMet, hr, h.1.1, h.1.2.1, h.1.2.2, h.2]

/-- C-240/23: a processed food imported from a country recognised under Art. 48(1) which
complies with that country's rules but not with the Regulation (minerals and vitamins of
non-plant origin). -/
def herbariaCase : ImportCase :=
  { route := .equivalence834, art2Product := true, traceability := true,
    compliesChaptersIIToIV := false, recognisedCertificates := false, meetsAgreement := false,
    compliesThirdCountryRules := true, certificateOfInspection := true,
    date := ⟨2024, 10, 4⟩ }

/-- C-240/23 (operative part): importable as organic, no EU logo or terms, third-country logo
allowed. -/
theorem herbaria :
    importableAsOrganic herbariaCase = true ∧ importEuLogoAllowed herbariaCase = false ∧
      thirdCountryLogoAllowed herbariaCase = true := by decide

/-- Art. 46(2)(c): the same inspector may not inspect an operator for more than three
consecutive years. -/
def rotationOk (consecutiveYears : Nat) : Bool := consecutiveYears ≤ 3

/-- Art. 46(2a)(d) and (k): grounds for withdrawal of recognition based on periods: changes to
the technical dossier notified after more than 30 calendar days, or no operator certified for
48 consecutive months. -/
def periodWithdrawalGround (dossierNoticeDays monthsWithoutCertification : Nat) : Bool :=
  decide (30 < dossierNoticeDays) || decide (48 ≤ monthsWithoutCertification)

end EuLaw.Agriculture.Organic
