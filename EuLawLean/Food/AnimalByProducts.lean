import EuLawLean.Environment.Waste
import EuLawLean.Food.FoodHygiene
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Animal By-products Regulation (EC) No 1069/2009

Regulation (EC) No 1069/2009 of the European Parliament and of the Council of 21 October 2009
laying down health rules as regards animal by-products and derived products not intended for
human consumption and repealing Regulation (EC) No 1774/2002 (OJ L 300, 14.11.2009, p. 1),
ELI <http://data.europa.eu/eli/reg/2009/1069/oj>.

Source: consolidated version 02009R1069-20191214 (14 December 2019), retrieved from CELLAR. It
includes all four amending acts recorded by CELLAR: Directive 2010/63/EU (M1, Art. 8(a)(iv),
animals used in scientific procedures), Regulation (EU) No 1385/2013 (M2, Mayotte, Art. 56),
Regulation (EU) 2017/625 (M3, official controls; definitions in Art. 3(10) and (15)) and
Regulation (EU) 2019/1009 (M4, fertilising products: Art. 5(2) to (4) and Art. 51a), with the
corrigendum OJ L 137, 24.5.2017, p. 40. CELLAR records no amending act after 2019/1009, so the
version used is the text in force. Pending proposals were not checked in this run and are not
modelled.

Checked figures and rules:
* Art. 2(1): scope (by-products excluded from human consumption, and products of animal origin
  destined irreversibly by the operator to other purposes). Art. 2(2): the eleven exclusions,
  among them wild animals other than wild game not suspected of disease (but not aquatic
  animals landed for commercial purposes), wild game not collected after killing, raw milk on
  the farm of origin, shells without soft tissue, catering waste unless it comes from
  international transport or is destined for feeding, pressure sterilisation, Art. 15(1)(b)
  methods, biogas or composting, and raw pet food from retail shops cut and stored solely to
  supply the consumer on the spot.
* Art. 3(19): pressure sterilisation: particle size at most 50 mm, core temperature above
  133 °C, at least 20 minutes without interruption, absolute pressure at least 3 bar;
  Art. 3(6): fur animals and fish are farmed animals.
* Art. 5(1): derived products of Art. 33 (cosmetics, medical devices, medicinal products)
  reach the end point at the stage regulated by that legislation; Art. 5(2): products of
  Arts. 32, 35 and 36 only where a delegated act determines an end point; Art. 5(4): first
  assessment within six months after 15 July 2019, end point no later than six months after
  the assessment is finalised.
* Art. 7(1), (2): categorisation by risk; derived products follow the category of their
  source material.
* Art. 8: Category 1 (TSE, eradication, pet, zoo and circus animals, experimental animals where
  the competent authority finds a serious risk, wild animals suspected of disease, specified
  risk material, illegal treatment, Group B(3) residues, waste water sludge, catering waste
  from international transport, mixtures with Category 1, Art. 8(g)).
* Art. 9: Category 2 (manure, non-mineralised guano and digestive tract content, fallen stock,
  foetuses, gametes not for breeding, dead-in-shell poultry, mixtures of Categories 2 and 3,
  Art. 9(g), and the residual Art. 9(h)).
* Art. 10: Category 3, points (a) to (p).
* Art. 11(1): the four feeding bans (intra-species processed animal protein for terrestrial
  animals other than fur animals; catering waste for farmed animals other than fur animals;
  herbage from land with organic fertilisers other than manure before a waiting period of at
  least 21 days; intra-species processed animal protein from farmed fish to farmed fish).
* Arts. 12, 13 and 14: the disposal and use routes of each category.
* Art. 16(g) and Art. 18(1), (2): special feeding derogations (Category 1 only Art. 8(b)(ii)
  material and zoo animal material, to zoo animals and necrophagous birds).
* Arts. 31(1)(a) and 35(a)(i), (iii): feed for farmed animals and pet food from Category 3
  other than Art. 10(n), (o), (p); raw petfood only from Art. 10(a), (b)(i) and (ii).
* Art. 21(2), (3): commercial documents and health certificates, with the manure derogation;
  Art. 22(1), (2): records and one step back, one step forward (reusing Art. 18 of Regulation
  (EC) No 178/2002 from `GeneralFoodLaw`).
* Art. 23(1), (4): registration and its derogations (registration under Regulation (EC)
  No 852/2004 from `FoodHygiene.AdminStatus`, approval under Regulation (EC) No 853/2004 from
  `HygieneAnimalOrigin.ApprovalStatus`); Art. 24(1), (2): activities that need
  approval, and approval for one or several categories.
* Art. 56: entry into force on the twentieth day after publication (4 December 2009),
  application from 4 March 2011, Art. 4 in Mayotte from 1 January 2021.

Relationship with the Waste Framework Directive: Art. 2(2)(b) of Directive 2008/98/EC excludes
animal by-products covered by this Regulation except those destined for incineration,
landfilling or use in a biogas or composting plant; `wasteScopeFacts` maps a route of this
Regulation to `EuLaw.Environment.Waste.ScopeFacts`. Catering waste outside the scope of this
Regulation (Art. 2(2)(g)) is ordinary waste; Art. 21(4) refers Category 3 catering waste to the
national measures of Art. 13 of that Directive.

Assumptions:
* Art. 2(2)(g): the three exceptions are alternatives; catering waste meeting any of them is in
  scope.
* Art. 8(a)(iv): experimental animals without a decision of the competent authority on a
  serious health risk are animals that died other than by slaughter for human consumption,
  hence Category 2 under Art. 9(f)(i).
* Arts. 8(g) and 9(g): a material is described by the list of its components; its category is
  the highest-risk category of any component, and Category 3 is the neutral element (an empty
  list is Category 3).
* Art. 12(c): "material referred to in Article 8(a)(i) and (ii)" is read as any material with a
  TSE component; Art. 12(d): direct landfill only for material consisting solely of catering
  waste from international transport.
* Art. 13(d): "pressure sterilisation, when applicable" is an input, set by the implementing
  measures.
* Art. 14: Art. 14(d) is read as requiring processing for feed, pet food and fertilisers; the
  further conditions of Art. 15 measures and of Arts. 32, 36 to 38 are not modelled.
  Art. 35(a)(ii) (imported pet food from Category 1 material of Art. 8(c)) is not modelled, so
  the statement that Category 1 material never becomes pet food holds only within the routes
  of Art. 12.
* Art. 22(3)(b): the period for keeping records is left to implementing measures; this module
  takes the number of years as a parameter and does not fix it.
* Art. 23(4): the derogations for establishments approved or registered under Regulations (EC)
  No 852/2004 and No 853/2004 and for farms are read as covering only the generation of animal
  by-products on site.

Not modelled: Art. 4 (starting point, beyond the Art. 4(1) notion), Art. 6 (animal health
restrictions on dispatch), Arts. 15, 17, 19 and 20 (implementing measures, research, burial and
burning, alternative methods), Arts. 25 to 30 (own checks, official controls, implementing
measures), Arts. 31 to 42 (placing on the market, import and export) except the origin rules of
Arts. 31(1)(a) and 35(a), Arts. 43 to 56 except the dates of Art. 56.
-/

namespace EuLaw.Food.AnimalByProducts

open EuLaw.Time

/-! ## Categories (Arts. 7 to 10) -/

/-- Art. 7(1): the three categories, in decreasing order of risk. -/
inductive Category where
  /-- Art. 8: Category 1, highest risk. -/
  | cat1
  /-- Art. 9: Category 2. -/
  | cat2
  /-- Art. 10: Category 3, lowest risk. -/
  | cat3
  deriving DecidableEq, Repr

/-- Art. 7(1): the level of risk reflected by each category (3 is the highest). -/
def Category.risk : Category → Nat
  | .cat1 => 3
  | .cat2 => 2
  | .cat3 => 1

/-- Arts. 8(g) and 9(g): the category of a mixture of two materials is the higher-risk one. -/
def Category.mix : Category → Category → Category
  | .cat1, _ => .cat1
  | _, .cat1 => .cat1
  | .cat2, _ => .cat2
  | _, .cat2 => .cat2
  | .cat3, .cat3 => .cat3

/-- Arts. 8(g) and 9(g): mixing is commutative. -/
theorem Category.mix_comm (a b : Category) : a.mix b = b.mix a := by
  cases a <;> cases b <;> rfl

/-- Arts. 8(g) and 9(g): mixing is associative. -/
theorem Category.mix_assoc (a b c : Category) : (a.mix b).mix c = a.mix (b.mix c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Arts. 8(g) and 9(g): mixing a category with itself changes nothing. -/
theorem Category.mix_self (a : Category) : a.mix a = a := by
  cases a <;> rfl

/-- Helper for Arts. 8(g) and 9(g): Category 3 is neutral on the left. -/
theorem Category.cat3_mix (a : Category) : Category.cat3.mix a = a := by
  cases a <;> rfl

/-- Arts. 8(g) and 9(g): the risk of a mixture is the maximum of the risks. -/
theorem Category.risk_mix (a b : Category) : (a.mix b).risk = max a.risk b.risk := by
  cases a <;> cases b <;> decide

/-- Art. 8(g): any mixture with Category 1 material is Category 1. -/
theorem Category.mix_cat1 (a : Category) : a.mix .cat1 = .cat1 ∧ Category.cat1.mix a = .cat1 := by
  cases a <;> exact ⟨rfl, rfl⟩

/-- Art. 9(g): a mixture of Category 2 and Category 3 material is Category 2. -/
theorem Category.mix_cat2_cat3 : Category.cat2.mix .cat3 = .cat2 ∧ Category.cat3.mix .cat2 = .cat2 :=
  ⟨rfl, rfl⟩

/-- Helper for Art. 8: the only category of risk 3 is Category 1. -/
theorem Category.eq_cat1_of_risk {c : Category} (h : 3 ≤ c.risk) : c = .cat1 := by
  revert h; cases c <;> decide

/-- Arts. 8(g) and 9(g): the category of a mixture of several materials. -/
def mixAll (l : List Category) : Category := l.foldr Category.mix .cat3

/-- Helper for Arts. 8(g) and 9(g). -/
theorem mixAll_cons (c : Category) (l : List Category) : mixAll (c :: l) = c.mix (mixAll l) := rfl

/-- Arts. 8(g) and 9(g): mixing two mixtures gives the mixture of their categories. -/
theorem mixAll_append (l₁ l₂ : List Category) : mixAll (l₁ ++ l₂) = (mixAll l₁).mix (mixAll l₂) := by
  induction l₁ with
  | nil => simp only [List.nil_append]; exact (Category.cat3_mix _).symm
  | cons a l ih => simp only [List.cons_append, mixAll_cons, ih, Category.mix_assoc]

/-- Arts. 8(g) and 9(g): a mixture is at least as risky as each of its components. -/
theorem risk_le_mixAll {c : Category} {l : List Category} (h : c ∈ l) :
    c.risk ≤ (mixAll l).risk := by
  induction l with
  | nil => cases h
  | cons a l ih =>
    rw [mixAll_cons, Category.risk_mix]
    cases h with
    | head => exact Nat.le_max_left _ _
    | tail _ h' => exact Nat.le_trans (ih h') (Nat.le_max_right _ _)

/-- Art. 8(g): a mixture with a Category 1 component is Category 1. -/
theorem mixAll_eq_cat1 {l : List Category} (h : Category.cat1 ∈ l) : mixAll l = .cat1 :=
  Category.eq_cat1_of_risk (risk_le_mixAll h)

/-- Arts. 8, 9 and 10: the listed origins of animal by-products (one constructor per point). -/
inductive Origin where
  /-- Art. 8(a)(i): animals suspected of being infected by a TSE, or with a confirmed TSE. -/
  | tseSuspectOrConfirmed
  /-- Art. 8(a)(ii): animals killed in the context of TSE eradication measures. -/
  | tseEradication
  /-- Art. 8(a)(iii): pet animals, circus animals and other animals neither farmed nor wild. -/
  | petOrOtherKept
  /-- Art. 8(a)(iii): zoo animals. -/
  | zooAnimal
  /-- Art. 8(a)(iv): animals used in procedures under Directive 2010/63/EU; the flag records a
      decision of the competent authority that they may pose serious health risks. -/
  | experimentalAnimal (seriousRiskDecision : Bool)
  /-- Art. 8(a)(v): wild animals suspected of being infected with communicable diseases. -/
  | wildSuspected
  /-- Art. 8(b)(i): specified risk material. -/
  | specifiedRiskMaterial
  /-- Art. 8(b)(ii): bodies or parts of dead animals containing specified risk material. -/
  | bodyWithSRM
  /-- Art. 8(c): animals submitted to illegal treatment (Directives 96/22 and 96/23). -/
  | illegalTreatment
  /-- Art. 8(d): residues of Group B(3) substances above the permitted level. -/
  | residuesGroupB3
  /-- Art. 8(e): waste water material from plants processing Category 1 or removing SRM. -/
  | wasteWaterCat1
  /-- Art. 8(f) (flag true) and Art. 10(p) (flag false): catering waste; the flag records that
      it comes from means of transport operating internationally. -/
  | cateringWaste (international : Bool)
  /-- Art. 9(a): manure, non-mineralised guano and digestive tract content. -/
  | manure
  /-- Art. 9(b): waste water material from Category 2 plants or other slaughterhouses. -/
  | wasteWaterCat2
  /-- Art. 9(c): residues of authorised substances or contaminants above permitted levels. -/
  | residuesAuthorisedExceeding
  /-- Art. 9(d): products declared unfit for human consumption due to foreign bodies. -/
  | foreignBodies
  /-- Art. 9(e): non-compliant imports or intra-Union dispatches. -/
  | nonCompliantImport
  /-- Art. 9(f)(i): animals that died other than by slaughter or killing for human
      consumption, including animals killed for disease control (fallen stock). -/
  | fallenStock
  /-- Art. 9(f)(ii): foetuses. -/
  | foetus
  /-- Art. 9(f)(iii): oocytes, embryos and semen not destined for breeding. -/
  | gametesNotForBreeding
  /-- Art. 9(f)(iv): dead-in-shell poultry. -/
  | deadInShellPoultry
  /-- Art. 9(h): animal by-products not listed as Category 1 or Category 3. -/
  | unlisted
  /-- Art. 10(a): fit for human consumption but not intended for it for commercial reasons. -/
  | fitNotIntended
  /-- Art. 10(b)(i): rejected as unfit, without signs of communicable disease. -/
  | rejectedNoDisease
  /-- Art. 10(b)(ii): heads of poultry from animals fit for slaughter. -/
  | poultryHeads
  /-- Art. 10(b)(iii) to (v): hides, skins, horns, feet, pig bristles and feathers from animals
      fit for slaughter. -/
  | slaughterhouseParts
  /-- Art. 10(c): poultry and lagomorphs slaughtered on the farm. -/
  | onFarmPoultryLagomorph
  /-- Art. 10(d): blood of animals fit for slaughter. -/
  | slaughterhouseBlood
  /-- Art. 10(e): by-products of food production (degreased bones, greaves, separator sludge). -/
  | foodProductionResidue
  /-- Art. 10(f): former foodstuffs, withdrawn for commercial reasons or defects. -/
  | formerFoodstuff
  /-- Art. 10(g): former petfood and feed. -/
  | formerFeed
  /-- Art. 10(h): blood, placenta, wool, feathers, hair, horns, hoof cuts and raw milk from
      live healthy animals. -/
  | liveAnimalProduct
  /-- Art. 10(i): aquatic animals other than sea mammals, without signs of disease. -/
  | aquaticAnimal
  /-- Art. 10(j): by-products from aquatic animals from food establishments. -/
  | aquaticProcessing
  /-- Art. 10(k): shells with soft tissue, hatchery by-products, eggs, day-old chicks. -/
  | shellsEggsHatchery
  /-- Art. 10(l): invertebrates other than pathogenic species. -/
  | invertebrate
  /-- Art. 10(m): rodents and lagomorphs, other than Category 1 or 2 material. -/
  | rodentLagomorph
  /-- Art. 10(n): hides, skins, hooves, feathers, wool, horns, hair and fur from dead animals. -/
  | hidesFromDeadAnimals
  /-- Art. 10(o): adipose tissue from animals fit for slaughter. -/
  | adiposeTissue
  deriving DecidableEq, Repr

/-- Arts. 8, 9 and 10: the category of each listed origin. -/
def Origin.category : Origin → Category
  | .tseSuspectOrConfirmed | .tseEradication | .petOrOtherKept | .zooAnimal | .wildSuspected
  | .specifiedRiskMaterial | .bodyWithSRM | .illegalTreatment | .residuesGroupB3
  | .wasteWaterCat1 => .cat1
  | .experimentalAnimal decision => if decision then .cat1 else .cat2
  | .cateringWaste international => if international then .cat1 else .cat3
  | .manure | .wasteWaterCat2 | .residuesAuthorisedExceeding | .foreignBodies
  | .nonCompliantImport | .fallenStock | .foetus | .gametesNotForBreeding
  | .deadInShellPoultry | .unlisted => .cat2
  | .fitNotIntended | .rejectedNoDisease | .poultryHeads | .slaughterhouseParts
  | .onFarmPoultryLagomorph
  | .slaughterhouseBlood | .foodProductionResidue | .formerFoodstuff | .formerFeed
  | .liveAnimalProduct | .aquaticAnimal | .aquaticProcessing | .shellsEggsHatchery
  | .invertebrate | .rodentLagomorph | .hidesFromDeadAnimals | .adiposeTissue => .cat3

/-- Art. 8(a)(i) and (ii): TSE material. -/
def Origin.isTSE : Origin → Bool
  | .tseSuspectOrConfirmed | .tseEradication => true
  | _ => false

/-- Arts. 14(d)(i) and 31(1)(a): Category 3 material of Art. 10(n), (o) and (p), excluded from
    feed for farmed animals. -/
def Origin.excludedFromFarmedFeed : Origin → Bool
  | .hidesFromDeadAnimals | .adiposeTissue | .cateringWaste false => true
  | _ => false

/-- Art. 35(a)(iii): material from which raw petfood may be derived (Art. 10(a), (b)(i) and
    (ii)). -/
def Origin.rawPetFoodSource : Origin → Bool
  | .fitNotIntended | .rejectedNoDisease | .poultryHeads => true
  | _ => false

/-- Art. 18(2)(a): Category 1 material that may be fed to zoo animals (Art. 8(b)(ii) material
    and material derived from zoo animals). -/
def Origin.art18ZooFeedable : Origin → Bool
  | .bodyWithSRM | .zooAnimal => true
  | _ => false

/-- Art. 18(2)(b): Category 1 material that may be fed to necrophagous birds (Art. 8(b)(ii)). -/
def Origin.art18BirdFeedable : Origin → Bool
  | .bodyWithSRM => true
  | _ => false

/-- Art. 8(a)(i), (ii): TSE material is Category 1. -/
theorem Origin.tse_cat1 (o : Origin) (h : o.isTSE = true) : o.category = .cat1 := by
  cases o <;> first | rfl | (simp [Origin.isTSE] at h)

/-- Art. 8(f) and Art. 10(p): catering waste is Category 1 if and only if it comes from
    international transport. -/
theorem Origin.catering_category (i : Bool) :
    (Origin.cateringWaste i).category = if i then .cat1 else .cat3 := rfl

/-- Art. 9(h): unlisted animal by-products are Category 2. -/
theorem Origin.unlisted_cat2 : Origin.unlisted.category = .cat2 := rfl

/-- Arts. 7(1) and 8(g), 9(g): the category of a material made of several components. -/
def categoryOf (l : List Origin) : Category := mixAll (l.map Origin.category)

/-- Arts. 8(g) and 9(g): mixing two materials gives the higher-risk category. -/
theorem categoryOf_append (l₁ l₂ : List Origin) :
    categoryOf (l₁ ++ l₂) = (categoryOf l₁).mix (categoryOf l₂) := by
  simp only [categoryOf, List.map_append, mixAll_append]

/-- Arts. 8(g) and 9(g): adding a component never lowers the risk. -/
theorem categoryOf_cons_risk (o : Origin) (l : List Origin) :
    (categoryOf l).risk ≤ (categoryOf (o :: l)).risk := by
  simp only [categoryOf, List.map_cons, mixAll_cons, Category.risk_mix]
  exact Nat.le_max_right _ _

/-! ## Scope (Art. 2) -/

/-- Art. 2(2): the facts about the kind of material that decide the exclusions. -/
inductive Kind where
  /-- Art. 2(2)(a): wild animals, with the flags: wild game, suspected of communicable
      disease, aquatic animals landed for commercial purposes. -/
  | wildAnimal (wildGame suspected aquaticLandedCommercially : Bool)
  /-- Art. 2(2)(b): wild game not collected after killing (good hunting practice). -/
  | wildGameNotCollected
  /-- Art. 2(2)(c): by-products of wild game and wild game meat under Art. 1(3)(e) of
      Regulation (EC) No 853/2004 (hunters supplying small quantities of wild game or wild game
      meat, see `HygieneAnimalOrigin.Exclusion`). -/
  | wildGameDirectSupply
  /-- Art. 2(2)(d) (flag true) and Art. 9(f)(iii): oocytes, embryos and semen. -/
  | gametes (forBreeding : Bool)
  /-- Art. 2(2)(e): raw milk and colostrum; the flag records that they are obtained, kept,
      disposed of or used on the farm of origin. -/
  | rawMilk (onFarmOfOrigin : Bool)
  /-- Art. 2(2)(f): shells from shellfish; the flag records that soft tissue and flesh have
      been removed. -/
  | shells (softTissueRemoved : Bool)
  /-- Art. 2(2)(g): catering waste with its three exceptions: international transport,
      destined for feeding, destined for pressure sterilisation, Art. 15(1)(b) methods, biogas
      or composting. -/
  | catering (international forFeeding forProcessingBiogasOrCompost : Bool)
  /-- Art. 2(2)(h): material from fishing vessels disposed of at sea; the flag records material
      from on-board evisceration of fish with signs of communicable disease. -/
  | vesselMaterialAtSea (diseasedEvisceration : Bool)
  /-- Art. 2(2)(i): raw pet food from retail shops; the flag records that cutting and storage
      serve solely to supply the consumer directly on the spot. -/
  | rawPetFoodRetail (solelyDirectSupplyOnSpot : Bool)
  /-- Art. 2(2)(j): raw pet food from animals slaughtered on the farm for private domestic
      consumption. -/
  | rawPetFoodPrivateSlaughter
  /-- Art. 2(2)(k): excrement and urine; the flag records manure or non-mineralised guano. -/
  | excrement (manureOrGuano : Bool)
  /-- Any other material. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the material is excluded from the scope of the Regulation. -/
def Kind.excluded : Kind → Bool
  | .wildAnimal game suspected aquatic => !game && !suspected && !aquatic
  | .wildGameNotCollected | .wildGameDirectSupply | .rawPetFoodPrivateSlaughter => true
  | .gametes forBreeding => forBreeding
  | .rawMilk onFarm => onFarm
  | .shells removed => removed
  | .catering international feeding processing => !international && !feeding && !processing
  | .vesselMaterialAtSea diseased => !diseased
  | .rawPetFoodRetail solely => solely
  | .excrement manureOrGuano => !manureOrGuano
  | .other => false

/-- Art. 2: a candidate material. -/
structure Candidate where
  /-- The kind of material, for the exclusions of Art. 2(2). -/
  kind : Kind := .other
  /-- Art. 2(1)(a): excluded from human consumption under Union legislation. -/
  excludedFromHumanConsumption : Bool := true
  /-- Art. 2(1)(b): a product of animal origin, or raw material for one, which the operator has
      irreversibly destined for purposes other than human consumption. -/
  irreversibleDecision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the material falls within the scope of the Regulation. -/
def Candidate.inScope (c : Candidate) : Bool :=
  (c.excludedFromHumanConsumption || c.irreversibleDecision) && !c.kind.excluded

/-- Art. 2(2)(g): catering waste is outside the scope unless one of the three exceptions
    applies. -/
theorem catering_excluded_iff (i f p : Bool) :
    (Kind.catering i f p).excluded = (!i && !f && !p) := rfl

/-- Art. 2(2)(g)(i): catering waste from international transport is always in scope. -/
theorem international_catering_in_scope (f p : Bool) :
    ({ kind := .catering true f p } : Candidate).inScope = true := by
  cases f <;> cases p <;> rfl

/-- Art. 2(2)(a): wild animals suspected of disease are always in scope (and then Category 1,
    Art. 8(a)(v)). -/
theorem wild_suspected_in_scope (g a : Bool) :
    ({ kind := .wildAnimal g true a } : Candidate).inScope = true := by
  cases g <;> cases a <;> rfl

/-- Art. 2(2)(k): manure is never excluded as excrement. -/
theorem manure_not_excluded : (Kind.excrement true).excluded = false := rfl

/-! ## Pressure sterilisation (Art. 3(19)) -/

/-- Art. 3(19): the parameters of a processing run. Units: millimetres, tenths of a degree
    Celsius, minutes and millibar (absolute). -/
structure SterilisationRun where
  /-- Particle size after reduction, in mm. -/
  particleMm : Nat
  /-- Core temperature, in tenths of a degree Celsius. -/
  coreTempDeciC : Nat
  /-- Duration at that temperature, in minutes. -/
  minutes : Nat
  /-- The run took place without interruption. -/
  uninterrupted : Bool := true
  /-- Absolute pressure, in millibar. -/
  pressureMbar : Nat
  deriving DecidableEq, Repr

/-- Art. 3(19): particle size not more than 50 mm, core temperature more than 133 °C, at least
    20 minutes without interruption, absolute pressure at least 3 bar. -/
def SterilisationRun.meets (r : SterilisationRun) : Bool :=
  r.particleMm ≤ 50 && r.coreTempDeciC > 1330 && r.minutes ≥ 20 && r.uninterrupted &&
    r.pressureMbar ≥ 3000

/-- Art. 3(19): the temperature threshold is strict: exactly 133 °C is not enough. -/
theorem exactly133_fails :
    ({ particleMm := 50, coreTempDeciC := 1330, minutes := 20, pressureMbar := 3000 }
      : SterilisationRun).meets = false := by decide

/-- Art. 3(19): raising the temperature, time or pressure of a compliant run keeps it
    compliant. -/
theorem SterilisationRun.meets_mono (r : SterilisationRun) (t m p : Nat) (h : r.meets = true)
    (ht : r.coreTempDeciC ≤ t) (hm : r.minutes ≤ m) (hp : r.pressureMbar ≤ p) :
    ({ r with coreTempDeciC := t, minutes := m, pressureMbar := p }).meets = true := by
  simp only [SterilisationRun.meets, Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨⟨⟨⟨h1, by omega⟩, by omega⟩, h4⟩, by omega⟩

/-! ## Disposal and use (Arts. 12 to 14) -/

/-- Arts. 13(e)(ii), 13(f) and 14(l): farm materials with special routes. -/
inductive FarmKind where
  /-- None of the materials below. -/
  | none
  /-- Manure and digestive tract content separated from the digestive tract. -/
  | manureOrDigestiveContent
  /-- The digestive tract itself (Art. 13(e)(ii) only). -/
  | digestiveTract
  /-- Milk, milk-based products and colostrum. -/
  | milkOrColostrum
  /-- Eggs and egg products (Art. 13(e)(ii) only). -/
  | eggs
  deriving DecidableEq, Repr

/-- Art. 4(1): an animal by-product (or derived product, Art. 7(2)) identified by its operator:
    its components and the facts the disposal routes of Arts. 12 to 14 depend on. -/
structure Material where
  /-- Arts. 8 to 10: the origins of the components (one for a pure material). -/
  components : List Origin
  /-- Arts. 12(b), 13(b), 14(b): the material is waste (Art. 3(27)). -/
  isWaste : Bool := true
  /-- Arts. 13(g), 14(g): the material originates from aquatic animals. -/
  aquatic : Bool := false
  /-- Art. 14(d): changed through decomposition or spoilage so as to present an unacceptable
      risk. -/
  spoiled : Bool := false
  /-- Arts. 13(e)(ii), 13(f), 14(l): farm material kind. -/
  farmKind : FarmKind := .none
  /-- Arts. 13(e)(ii), 13(f), 14(l): the competent authority does not consider the material to
      present a risk of spreading serious transmissible (or communicable) disease. -/
  caNoRisk : Bool := false
  /-- Art. 14(h): shells from shellfish (other than Art. 2(2)(f)) and egg shells. -/
  shellsOrEggShells : Bool := false
  /-- Arts. 12(a)(ii), 13(a)(ii): the competent authority requires pressure sterilisation
      before incineration of processed material. -/
  caRequiresSterilisation : Bool := false
  /-- Art. 13(d): pressure sterilisation is not applicable to this material for organic
      fertilisers (as set by the implementing measures). -/
  sterilisationNotApplicable : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 7 to 10: the category of the material. -/
def Material.category (m : Material) : Category := categoryOf m.components

/-- Art. 8(a)(i), (ii): the material contains TSE material. -/
def Material.tse (m : Material) : Bool := m.components.any Origin.isTSE

/-- Art. 12(d): the material consists only of catering waste from international transport. -/
def Material.onlyInternationalCatering (m : Material) : Bool :=
  !m.components.isEmpty && m.components.all (· == .cateringWaste true)

/-- Arts. 14(d)(i), 31(1)(a) and 35(a)(i): the material contains Art. 10(n), (o) or (p)
    material. -/
def Material.feedExcluded (m : Material) : Bool := m.components.any Origin.excludedFromFarmedFeed

/-- Art. 8(g): a material with a Category 1 component is Category 1. -/
theorem Material.category_cat1_of_mem {m : Material} {o : Origin} (ho : o ∈ m.components)
    (hc : o.category = .cat1) : m.category = .cat1 :=
  mixAll_eq_cat1 (List.mem_map.mpr ⟨o, ho, hc⟩)

/-- Arts. 12 to 14: the treatment applied before the route. -/
structure Treatment where
  /-- Processing by a method other than pressure sterilisation (Art. 15(1)(b)). -/
  processed : Bool := false
  /-- Art. 3(19): a pressure sterilisation run, if any. -/
  sterilisation : Option SterilisationRun := none
  /-- Arts. 12 and 13: permanent marking of the resulting material. -/
  marked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(19): the treatment includes a compliant pressure sterilisation run. -/
def Treatment.pressureSterilised (t : Treatment) : Bool :=
  match t.sterilisation with
  | some r => r.meets
  | none => false

/-- Arts. 12 to 14: the material has been processed (by any method). -/
def Treatment.processedAny (t : Treatment) : Bool := t.processed || t.pressureSterilised

/-- Arts. 12 to 14: the disposal and use routes. -/
inductive Route where
  /-- Arts. 12(a), 13(a), 14(a): incineration as waste. -/
  | incineration
  /-- Arts. 12(b), 13(b), 14(b): co-incineration, if the material is waste. -/
  | coIncineration
  /-- Arts. 12(c), (d), 13(c), 14(c): burial in an authorised landfill. -/
  | landfill
  /-- Arts. 12(e), 13(h), 14(i): fuel for combustion. -/
  | fuel
  /-- Arts. 12(f), 13(i), 14(j): derived products of Arts. 33, 34 and 36. -/
  | derivedProduct
  /-- Arts. 13(d), 14(d)(iv): organic fertilisers or soil improvers (Art. 32). -/
  | organicFertiliser
  /-- Arts. 13(e), (g), 14(f), (g), (k): composting or transformation into biogas. -/
  | compostOrBiogas
  /-- Arts. 13(f), 14(l): application to land without processing. -/
  | landApplication
  /-- Arts. 13(g), 14(g): ensilage of material from aquatic animals. -/
  | ensilage
  /-- Art. 14(d)(i): feed for farmed animals other than fur animals (Art. 31). -/
  | feedFarmed
  /-- Art. 14(d)(ii): feed for fur animals (Art. 36). -/
  | feedFur
  /-- Art. 14(d)(iii): pet food (Art. 35(a)(i)). -/
  | petFood
  /-- Art. 14(e): raw petfood (Art. 35(a)(iii)). -/
  | rawPetFood
  /-- Art. 14(h): use of shells and egg shells under conditions of the competent authority. -/
  | shellUse
  deriving DecidableEq, Repr

/-- Art. 14(d)(i) to (iii), (e): routes that end in feeding animals. -/
def Route.isFeed : Route → Bool
  | .feedFarmed | .feedFur | .petFood | .rawPetFood => true
  | _ => false

/-- Art. 12: the routes open to Category 1 material. -/
def Route.openToCat1 : Route → Bool
  | .incineration | .coIncineration | .landfill | .fuel | .derivedProduct => true
  | _ => false

/-- Arts. 12(a), (b), 13(a), (b): directly, or after processing with permanent marking and
    pressure sterilisation if the competent authority so requires. -/
def directOrMarked (m : Material) (t : Treatment) : Bool :=
  !t.processedAny || (t.marked && (!m.caRequiresSterilisation || t.pressureSterilised))

/-- Art. 12: the routes for Category 1 material. -/
def cat1Route (m : Material) (t : Treatment) : Route → Bool
  | .incineration => directOrMarked m t
  | .coIncineration => m.isWaste && directOrMarked m t
  | .landfill => (!m.tse && t.pressureSterilised && t.marked) || m.onlyInternationalCatering
  | .fuel | .derivedProduct => true
  | _ => false

/-- Art. 13: the routes for Category 2 material. -/
def cat2Route (m : Material) (t : Treatment) : Route → Bool
  | .incineration => directOrMarked m t
  | .coIncineration => m.isWaste && directOrMarked m t
  | .landfill => t.pressureSterilised && t.marked
  | .organicFertiliser =>
    t.processedAny && t.marked && (t.pressureSterilised || m.sterilisationNotApplicable)
  | .compostOrBiogas =>
    (t.pressureSterilised && t.marked) || m.aquatic ||
      (m.farmKind != .none && m.caNoRisk)
  | .landApplication =>
    (m.farmKind == .manureOrDigestiveContent || m.farmKind == .milkOrColostrum) && m.caNoRisk
  | .ensilage => m.aquatic
  | .fuel | .derivedProduct => true
  | _ => false

/-- Art. 14, with the origin rules of Arts. 31(1)(a) and 35(a)(i), (iii): the routes for
    Category 3 material. -/
def cat3Route (m : Material) (t : Treatment) : Route → Bool
  | .incineration => true
  | .coIncineration => m.isWaste
  | .landfill => t.processedAny
  | .feedFarmed => t.processedAny && !m.spoiled && !m.feedExcluded
  | .petFood => t.processedAny && !m.spoiled && !m.feedExcluded
  | .feedFur | .organicFertiliser => t.processedAny && !m.spoiled
  | .rawPetFood => m.components.all Origin.rawPetFoodSource
  | .compostOrBiogas | .fuel | .derivedProduct => true
  | .ensilage => m.aquatic
  | .shellUse => m.shellsOrEggShells
  | .landApplication => m.farmKind == .milkOrColostrum && m.caNoRisk

/-- Arts. 12 to 14: the route is permitted for the material after the treatment. -/
def permitted (m : Material) (t : Treatment) (r : Route) : Bool :=
  match m.category with
  | .cat1 => cat1Route m t r
  | .cat2 => cat2Route m t r
  | .cat3 => cat3Route m t r

/-- Art. 12: Category 1 material only goes to incineration, co-incineration, landfill, fuel or
    the derived products of Arts. 33, 34 and 36. -/
theorem cat1_routes (m : Material) (t : Treatment) (r : Route) (hc : m.category = .cat1)
    (h : permitted m t r = true) : r.openToCat1 = true := by
  unfold permitted at h
  rw [hc] at h
  cases r <;> first | rfl | (simp [cat1Route] at h)

/-- Art. 12: under the routes of Art. 12, Category 1 material never goes to feed or pet food
    (the derogations of Art. 18(2) are in `specialFeeding`; Art. 35(a)(ii) on imported pet food
    is not modelled). -/
theorem cat1_never_feed (m : Material) (t : Treatment) (r : Route) (hc : m.category = .cat1)
    (hr : r.isFeed = true) : permitted m t r = false := by
  unfold permitted
  rw [hc]
  cases r <;> first | rfl | (simp [Route.isFeed] at hr)

/-- Art. 13: under the routes of Art. 13, Category 2 material never goes to feed or pet food
    (the derogations of Art. 18(1), fur animals included, are in `specialFeeding`). -/
theorem cat2_never_feed (m : Material) (t : Treatment) (r : Route) (hc : m.category = .cat2)
    (hr : r.isFeed = true) : permitted m t r = false := by
  unfold permitted
  rw [hc]
  cases r <;> first | rfl | (simp [Route.isFeed] at hr)

/-- Arts. 12 to 14 and 31(1)(a): feed for farmed animals comes only from Category 3. -/
theorem feedFarmed_cat3 {m : Material} {t : Treatment} (h : permitted m t .feedFarmed = true) :
    m.category = .cat3 := by
  revert h
  unfold permitted
  cases m.category <;> simp [cat1Route, cat2Route]

/-- Art. 8(f), Art. 10(p) and Art. 14(d)(i): material containing catering waste never goes to
    feed for farmed animals. -/
theorem catering_never_farmed_feed (m : Material) (t : Treatment) (i : Bool)
    (h : Origin.cateringWaste i ∈ m.components) : permitted m t .feedFarmed = false := by
  cases hp : permitted m t .feedFarmed
  · rfl
  · have hc := feedFarmed_cat3 hp
    cases i with
    | true =>
      have h1 := Material.category_cat1_of_mem h rfl
      rw [h1] at hc
      cases hc
    | false =>
      have hx : m.feedExcluded = true := List.any_eq_true.mpr ⟨_, h, rfl⟩
      unfold permitted at hp
      rw [hc] at hp
      simp [cat3Route, hx] at hp

/-- Arts. 12(a), 13(a), 14(a): incineration without prior processing is open to every
    material. -/
theorem incineration_direct (m : Material) : permitted m {} .incineration = true := by
  unfold permitted
  cases m.category <;> rfl

/-- Arts. 12(c), (d) and 14(c): counterexample to "a lower-risk category may use every route of
    a higher-risk one": catering waste from international transport (Category 1) may go to
    landfill directly, while unprocessed Category 3 material may not. -/
theorem landfill_not_antitone :
    permitted { components := [.cateringWaste true] } {} .landfill = true ∧
    permitted { components := [.fitNotIntended] } {} .landfill = false := by decide

/-- Art. 14(d)(i): non-vacuity witness: processed Category 3 material from a slaughterhouse may
    become feed for farmed animals. -/
theorem feedFarmed_witness :
    permitted { components := [.rejectedNoDisease] } { processed := true } .feedFarmed = true := by
  decide

/-- Art. 13(e)(ii) and (f): eggs may be composted without processing, but not applied to land. -/
theorem eggs_compost_not_land :
    permitted { components := [.unlisted], farmKind := .eggs, caNoRisk := true } {}
      .compostOrBiogas = true ∧
    permitted { components := [.unlisted], farmKind := .eggs, caNoRisk := true } {}
      .landApplication = false := by decide

/-! ## Special feeding (Arts. 16(g) and 18) -/

/-- Arts. 16(g) and 18: the recipients of special feeding. -/
inductive SpecialRecipient where
  /-- Art. 18(1)(a), (2)(a): zoo animals. -/
  | zoo
  /-- Art. 18(1)(b): circus animals. -/
  | circus
  /-- Art. 18(1)(c): reptiles and birds of prey other than zoo or circus animals. -/
  | reptileOrBirdOfPrey
  /-- Art. 18(1)(d): fur animals. -/
  | fur
  /-- Art. 18(1)(e): wild animals. -/
  | wild
  /-- Art. 18(1)(e), (2)(b): endangered or protected necrophagous birds and other species in
      their natural habitat. -/
  | necrophagousBirds
  /-- Art. 18(1)(f), (g): dogs from recognised kennels or packs, dogs and cats in shelters. -/
  | kennelOrShelter
  /-- Art. 18(1)(h): maggots and worms for fishing bait. -/
  | bait
  /-- Art. 16(g): pet animals. -/
  | pets
  deriving DecidableEq, Repr

/-- Arts. 16(g) and 18(1), (2): the competent authority may authorise feeding the material to
    the recipient. `diedOfDisease` records that Category 2 material comes from animals killed or
    dead because of a (suspected) communicable disease. -/
def specialFeeding (m : Material) (diedOfDisease : Bool) : SpecialRecipient → Bool
  | .pets => m.category == .cat3
  | .zoo =>
    match m.category with
    | .cat1 => m.components.all Origin.art18ZooFeedable
    | .cat2 => !diedOfDisease
    | .cat3 => true
  | .necrophagousBirds =>
    match m.category with
    | .cat1 => m.components.all Origin.art18BirdFeedable
    | .cat2 => !diedOfDisease
    | .cat3 => true
  | _ =>
    match m.category with
    | .cat1 => false
    | .cat2 => !diedOfDisease
    | .cat3 => true

/-- Art. 18(2): Category 1 material may be fed, by derogation, only to zoo animals and
    necrophagous birds. -/
theorem cat1_special_only (m : Material) (d : Bool) (r : SpecialRecipient)
    (hc : m.category = .cat1) (h : specialFeeding m d r = true) :
    r = .zoo ∨ r = .necrophagousBirds := by
  cases r <;> simp_all [specialFeeding]

/-- Art. 18(2): TSE material is not among the Category 1 material that may be fed. -/
theorem Origin.tse_not_feedable (o : Origin) (h : o.isTSE = true) :
    o.art18ZooFeedable = false ∧ o.art18BirdFeedable = false := by
  cases o <;> first | exact ⟨rfl, rfl⟩ | (simp [Origin.isTSE] at h)

/-- Arts. 12 and 18(2): material containing TSE material is never fed to any animal, by the
    routes of Art. 12 or the derogations of Arts. 16(g) and 18. -/
theorem tse_never_fed (m : Material) (o : Origin) (ho : o ∈ m.components) (ht : o.isTSE = true) :
    (∀ t r, r.isFeed = true → permitted m t r = false) ∧
    (∀ d r, specialFeeding m d r = false) := by
  have hc : m.category = .cat1 := Material.category_cat1_of_mem ho (Origin.tse_cat1 o ht)
  have hn := Origin.tse_not_feedable o ht
  have hz : m.components.all Origin.art18ZooFeedable = false := by
    cases h : m.components.all Origin.art18ZooFeedable
    · rfl
    · have := List.all_eq_true.mp h o ho
      rw [hn.1] at this
      cases this
  have hb : m.components.all Origin.art18BirdFeedable = false := by
    cases h : m.components.all Origin.art18BirdFeedable
    · rfl
    · have := List.all_eq_true.mp h o ho
      rw [hn.2] at this
      cases this
  refine ⟨fun t r hr => cat1_never_feed m t r hc hr, fun d r => ?_⟩
  cases r <;> simp [specialFeeding, hc, hz, hb]

/-! ## Feeding bans (Art. 11) -/

/-- Art. 11(1): animal species, for the intra-species recycling bans. -/
inductive Species where
  /-- Cattle. -/
  | bovine
  /-- Sheep. -/
  | ovine
  /-- Goats. -/
  | caprine
  /-- Pigs. -/
  | porcine
  /-- Poultry. -/
  | poultry
  /-- Mink (a fur animal). -/
  | mink
  /-- Salmon. -/
  | salmon
  /-- Trout. -/
  | trout
  /-- Any other species, by code. -/
  | other (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 11(1)(a), (d): a source of processed animal protein in the feed. -/
structure PAPSource where
  /-- The species of the animals from whose bodies the protein is derived. -/
  species : Species
  /-- Art. 11(1)(d): the bodies are those of farmed fish. -/
  farmedFish : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1): a feeding of animals. -/
structure Feeding where
  /-- The species fed. -/
  species : Species
  /-- Art. 3(6): the animals fed are farmed animals (fur animals and farmed fish included). -/
  farmed : Bool := true
  /-- Art. 11(1)(a), (b): the animals fed are fur animals. -/
  fur : Bool := false
  /-- Art. 11(1)(a): the animals fed are terrestrial animals. -/
  terrestrial : Bool := true
  /-- Art. 11(1)(d): the animals fed are farmed fish. -/
  farmedFish : Bool := false
  /-- Art. 11(1)(a), (d): processed animal protein in the feed. -/
  pap : List PAPSource := []
  /-- Art. 11(1)(b): the feed is, contains or is derived from catering waste. -/
  cateringWaste : Bool := false
  /-- Art. 11(1)(c): herbage from land where organic fertilisers or soil improvers other than
      manure were applied, with the days elapsed between application and grazing or cutting. -/
  herbageDays : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 11(1)(c): the waiting period is at least 21 days. -/
def minWaitingDays : Nat := 21

/-- Art. 11(1)(a): intra-species processed animal protein for terrestrial animals other than
    fur animals. -/
def Feeding.banA (f : Feeding) : Bool :=
  f.terrestrial && !f.fur && f.pap.any (fun s => s.species == f.species)

/-- Art. 11(1)(b): catering waste for farmed animals other than fur animals. -/
def Feeding.banB (f : Feeding) : Bool := f.farmed && !f.fur && f.cateringWaste

/-- Art. 11(1)(c): herbage before the waiting period (`period`, as set by the implementing
    measures, never less than 21 days) has expired. -/
def Feeding.banC (f : Feeding) (period : Nat) : Bool :=
  f.farmed && match f.herbageDays with
    | some d => decide (d < max minWaitingDays period)
    | none => false

/-- Art. 11(1)(d): processed animal protein from farmed fish of the same species. -/
def Feeding.banD (f : Feeding) : Bool :=
  f.farmedFish && f.pap.any (fun s => s.farmedFish && s.species == f.species)

/-- Art. 11(1): the feeding is prohibited. -/
def Feeding.prohibited (f : Feeding) (period : Nat := minWaitingDays) : Bool :=
  f.banA || f.banB || f.banC period || f.banD

/-- Art. 11(1)(a): intra-species recycling of processed animal protein is banned for every
    terrestrial animal other than fur animals. -/
theorem intraSpecies_banned (f : Feeding) (period : Nat) (h1 : f.terrestrial = true)
    (h2 : f.fur = false) (s : PAPSource) (hs : s ∈ f.pap) (hsp : s.species = f.species) :
    f.prohibited period = true := by
  have : f.pap.any (fun s => s.species == f.species) = true :=
    List.any_eq_true.mpr ⟨s, hs, by simp [hsp]⟩
  simp [Feeding.prohibited, Feeding.banA, h1, h2, this]

/-- Art. 11(1)(b): catering waste is banned as feed for farmed animals other than fur
    animals. -/
theorem catering_feed_banned (f : Feeding) (period : Nat) (h1 : f.farmed = true)
    (h2 : f.fur = false) (h3 : f.cateringWaste = true) : f.prohibited period = true := by
  simp [Feeding.prohibited, Feeding.banB, h1, h2, h3]

/-- Art. 11(1)(c): grazing less than 21 days after the application is banned whatever the
    waiting period set by the implementing measures. -/
theorem herbage_21_days (f : Feeding) (period d : Nat) (h1 : f.farmed = true)
    (h2 : f.herbageDays = some d) (h3 : d < 21) : f.prohibited period = true := by
  have : d < max minWaitingDays period := Nat.lt_of_lt_of_le h3 (Nat.le_max_left _ _)
  simp [Feeding.prohibited, Feeding.banC, h1, h2, this]

/-- Art. 11(1)(c): once the waiting period has expired, waiting longer keeps the herbage
    allowed. -/
theorem banC_antitone (f : Feeding) (period d d' : Nat) (h2 : f.herbageDays = some d)
    (hd : d ≤ d') (h : f.banC period = false) :
    ({ f with herbageDays := some d' }).banC period = false := by
  simp only [Feeding.banC, h2] at h ⊢
  cases hf : f.farmed
  · rfl
  · rw [hf] at h
    simp only [Bool.true_and, minWaitingDays] at h ⊢
    have h' := of_decide_eq_false h
    exact decide_eq_false (by omega)

/-- Art. 11(1)(a), (2)(b): counterexample: feeding mink with mink protein is not banned by
    Art. 11(1)(a), since fur animals are excepted (conditions may be laid down under
    Art. 11(2)(b)). -/
theorem fur_intraSpecies_not_banned :
    ({ species := .mink, fur := true, pap := [{ species := .mink }] } : Feeding).prohibited
      = false := by decide

/-- Art. 11(1)(d): counterexample: salmon protein from wild salmon fed to farmed salmon is not
    caught by Art. 11(1)(d), which covers only protein from farmed fish (fish are not
    terrestrial, so Art. 11(1)(a) does not apply either). -/
theorem wild_fish_protein_not_banned :
    ({ species := .salmon, terrestrial := false, farmedFish := true,
       pap := [{ species := .salmon }] } : Feeding).prohibited = false := by decide

/-! ## End point (Art. 5) and derived products (Art. 7(2)) -/

/-- Arts. 31 to 36: the kinds of derived products for the end point. -/
inductive DerivedKind where
  /-- Art. 31: feed for farmed animals. -/
  | feed
  /-- Art. 32: organic fertilisers and soil improvers. -/
  | organicFertiliser
  /-- Art. 33: cosmetics, medical devices, medicinal products; the flag records that the
      product has reached the stage of manufacturing regulated by that legislation. -/
  | regulatedProduct (regulatedStageReached : Bool)
  /-- Art. 34: intermediate products. -/
  | intermediate
  /-- Art. 35: pet food. -/
  | petFood
  /-- Art. 36: other derived products. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the derived product has reached the end point in the manufacturing chain.
    `endPointDetermined` records that a delegated act under Art. 5(2) has determined an end
    point and the product has passed it. -/
def endPointReached (k : DerivedKind) (endPointDetermined : Bool) : Bool :=
  match k with
  | .regulatedProduct reached => reached
  | .organicFertiliser | .petFood | .other => endPointDetermined
  | .feed | .intermediate => false

/-- Art. 5: feed for farmed animals never leaves the Regulation. -/
theorem feed_no_end_point (e : Bool) : endPointReached .feed e = false := rfl

/-- Art. 7(2): the category of a derived product is that of the material it is derived from. -/
def derivedCategory (source : Material) : Category := source.category

/-- Art. 5(4): reference date of the first assessment (15 July 2019). -/
def assessmentReference : Date := ⟨2019, 7, 15⟩

/-- Art. 5(4): the Commission initiates the first assessment within six months after 15 July
    2019 (computed under Regulation 1182/71, without public holidays). -/
def assessmentStartDeadline : Date :=
  Reg1182_71.periodEndDate [] assessmentReference (.months 6)

/-- Art. 5(4): the first assessment is due by 15 January 2020. -/
theorem assessmentStartDeadline_eq : assessmentStartDeadline = ⟨2020, 1, 15⟩ := by decide

/-- Art. 5(4): the end point is determined no later than six months after the assessment is
    finalised (Regulation 1182/71, with the given public holidays). -/
def endPointDeadline (hol : List Date) (finalised : Date) : Date :=
  Reg1182_71.periodEndDate hol finalised (.months 6)

/-! ## Transport documents and traceability (Arts. 21 and 22) -/

/-- Art. 21(2): the document accompanying a consignment. -/
inductive Document where
  /-- No document. -/
  | none
  /-- Art. 21(2): commercial document. -/
  | commercial
  /-- Art. 21(2): health certificate. -/
  | healthCertificate
  deriving DecidableEq, Repr

/-- Art. 21(3): the minimum contents of the document. -/
structure DocumentContents where
  /-- The origin. -/
  origin : Bool := true
  /-- The destination. -/
  destination : Bool := true
  /-- The quantity. -/
  quantity : Bool := true
  /-- A description of the products. -/
  description : Bool := true
  /-- Their marking. -/
  marking : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 21 and 22: a consignment in transport. -/
structure Consignment where
  /-- Art. 21(2): the accompanying document. -/
  document : Document
  /-- Art. 21(3): its contents. -/
  contents : DocumentContents := {}
  /-- Art. 21(2), (6)(a): a health certificate is required. -/
  healthCertificateRequired : Bool := false
  /-- Art. 21(3): marking of the products is required. -/
  markingRequired : Bool := false
  /-- Art. 21(2), second subparagraph: authorised transport of manure within a farm or between
      farms and users in the same Member State; Art. 21(6)(b): low-risk derogation. -/
  withoutDocumentsAuthorised : Bool := false
  /-- Art. 21(3), second subparagraph: alternative system authorised for domestic transport. -/
  alternativeSystem : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21(3): the document contains the minimum information. -/
def Consignment.contentsOk (c : Consignment) : Bool :=
  c.alternativeSystem ||
    (c.contents.origin && c.contents.destination && c.contents.quantity &&
      c.contents.description && (!c.markingRequired || c.contents.marking))

/-- Art. 21(2): the right kind of document accompanies the consignment. -/
def Consignment.documentOk (c : Consignment) : Bool :=
  match c.document with
  | .healthCertificate => true
  | .commercial => !c.healthCertificateRequired
  | .none => false

/-- Art. 21(2), (3): the consignment is lawfully documented. -/
def Consignment.transportOk (c : Consignment) : Bool :=
  c.withoutDocumentsAuthorised || (c.documentOk && c.contentsOk)

/-- Art. 22(1): the operators must keep a record of the consignment and its document. -/
def Consignment.recordRequired (c : Consignment) : Bool := !c.withoutDocumentsAuthorised

/-- Art. 21(2): where a health certificate is required and no derogation applies, a commercial
    document is not enough. -/
theorem healthCertificate_needed (c : Consignment) (h1 : c.healthCertificateRequired = true)
    (h2 : c.withoutDocumentsAuthorised = false) (h : c.transportOk = true) :
    c.document = .healthCertificate := by
  revert h
  unfold Consignment.transportOk Consignment.documentOk
  cases c.document <;> simp [h1, h2]

/-- Art. 22(1): records are kept for every consignment that needs a document. -/
theorem record_unless_derogation (c : Consignment) (h : c.withoutDocumentsAuthorised = false) :
    c.recordRequired = true := by
  simp [Consignment.recordRequired, h]

/-- Art. 22(3)(b): the records are kept for `years` years from the consignment (the period is
    a parameter, set by implementing measures). -/
def retainedFor (consigned keptUntil : Date) (years : Nat) : Bool :=
  decide ((consigned.addMonths (12 * years)).toDays ≤ keptUntil.toDays)

/-- Art. 22(3)(b): keeping records longer never breaches the retention period. -/
theorem retainedFor_mono (c k k' : Date) (y : Nat) (h : retainedFor c k y = true)
    (hk : k.toDays ≤ k'.toDays) : retainedFor c k' y = true := by
  simp only [retainedFor, decide_eq_true_eq] at *
  omega

/-- Art. 22(2)(a), (b): every operator can identify the operators it supplied and those that
    supplied it; the same one step forward and one step back duty as Art. 18 of Regulation
    (EC) No 178/2002, reused from `GeneralFoodLaw`. -/
def traceable (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records) : Prop :=
  GeneralFoodLaw.traceable log r

/-- Art. 22(2): with these records a consignment can be followed forward through the whole chain
    of operators, using only their own records. -/
theorem traceable_chain_forward (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records)
    (h : traceable log r) {l : Nat} {a b : GeneralFoodLaw.Operator}
    (hr : GeneralFoodLaw.Reaches log l a b) : GeneralFoodLaw.TracedForward r l a b :=
  GeneralFoodLaw.chain_forward log r h.2 hr

/-- Art. 22(2): and traced back to every operator it came through. -/
theorem traceable_chain_back (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records)
    (h : traceable log r) {l : Nat} {a b : GeneralFoodLaw.Operator}
    (hr : GeneralFoodLaw.Reaches log l a b) : GeneralFoodLaw.TracedBack r l b a :=
  GeneralFoodLaw.chain_back log r h.1 hr

/-! ## Registration and approval (Arts. 23 and 24) -/

/-- Arts. 23(1) and 24(1): activities involving animal by-products or derived products. -/
inductive Activity where
  /-- Art. 24(1)(a): processing by pressure sterilisation, Art. 15(1)(b) methods or alternative
      methods. -/
  | processing
  /-- Art. 24(1)(b): incineration; the flag records a permit to operate under Directive
      2000/76/EC. -/
  | incineration (iedPermit : Bool)
  /-- Art. 24(1)(c): co-incineration; the flag records such a permit. -/
  | coIncineration (iedPermit : Bool)
  /-- Art. 24(1)(d): use as fuel for combustion. -/
  | fuelCombustion
  /-- Art. 24(1)(e): manufacturing of pet food. -/
  | petFoodManufacture
  /-- Art. 24(1)(f): manufacturing of organic fertilisers and soil improvers. -/
  | fertiliserManufacture
  /-- Art. 24(1)(g): transformation into biogas or compost. -/
  | biogasOrCompost
  /-- Art. 24(1)(h): handling after collection (sorting, cutting, chilling, removing SRM). -/
  | handling
  /-- Art. 24(1)(i): storage of animal by-products. -/
  | storageByProducts
  /-- Art. 24(1)(j): storage of derived products for disposal, fuel, feed or fertiliser; the
      flag records the exclusions (feed plants under Regulation (EC) No 183/2005, storage at the
      place of direct application). -/
  | storageDerived (excludedStorage : Bool)
  /-- Art. 23(1)(a), (4): generation of animal by-products. -/
  | generation
  /-- Art. 23(1)(a): transport. -/
  | transport
  /-- Art. 23(1)(a): placing on the market, distribution or use. -/
  | tradeOrUse
  deriving DecidableEq, Repr

/-- Art. 24(1): the activity requires approval of the establishment or plant. -/
def Activity.needsApproval : Activity → Bool
  | .processing | .fuelCombustion | .petFoodManufacture | .fertiliserManufacture
  | .biogasOrCompost | .handling | .storageByProducts => true
  | .incineration permit | .coIncineration permit => !permit
  | .storageDerived excluded => !excluded
  | .generation | .transport | .tradeOrUse => false

/-- Art. 23(4): generation of animal by-products. -/
def Activity.isGeneration : Activity → Bool
  | .generation => true
  | _ => false

/-- Arts. 23 and 24: what an establishment or plant needs. -/
inductive Requirement where
  /-- Art. 24: approval. -/
  | approval
  /-- Art. 23: registration. -/
  | registration
  /-- Neither (Art. 23(4) derogation, or no activity). -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 23 and 24: an establishment or plant. -/
structure Plant where
  /-- Its activities. -/
  activities : List Activity
  /-- Art. 23(4): its approval status under Regulation (EC) No 853/2004. -/
  hygieneApproval : EuLaw.Food.HygieneAnimalOrigin.ApprovalStatus := .none
  /-- Art. 23(4): its registration status under Regulation (EC) No 852/2004 (Art. 6(2) of that
      Regulation). -/
  hygiene852 : EuLaw.Food.FoodHygiene.AdminStatus := {}
  /-- Art. 23(4), second subparagraph: a farm or other premises where animals are kept. -/
  farm : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 23(1), (4) and 24(1): approval if any activity needs it; otherwise registration,
    unless the plant only generates animal by-products as an approved or registered food
    establishment or as a farm. -/
def Plant.requirement (p : Plant) : Requirement :=
  if p.activities.any Activity.needsApproval then .approval
  else if p.activities.isEmpty then .none
  else if p.activities.all Activity.isGeneration &&
      (p.hygieneApproval.allowsOperation || p.hygiene852.notified || p.farm) then .none
  else .registration

/-- Art. 24(1)(b) and Art. 23(1): an incinerator with a permit under Directive 2000/76/EC needs
    no approval but must still be registered. -/
theorem permitted_incinerator_registers :
    ({ activities := [.incineration true] } : Plant).requirement = .registration := by decide

/-- Art. 23(4): a slaughterhouse approved under Regulation (EC) No 853/2004 that only generates
    animal by-products needs no separate registration. -/
theorem approved_slaughterhouse_no_registration :
    ({ activities := [.generation], hygieneApproval := .full } : Plant).requirement = .none := by
  decide

/-- Art. 24(2)(b): how operations with several categories are carried out. -/
inductive Separation where
  /-- No separation. -/
  | none
  /-- Art. 24(2)(b)(i): permanently under strict separation. -/
  | permanentStrict
  /-- Art. 24(2)(b)(ii): temporarily, in response to a capacity shortage; the flag records an
      epizootic outbreak or other extraordinary and unforeseen circumstances. -/
  | temporaryShortage (outbreakOrExtraordinary : Bool)
  deriving DecidableEq, Repr

/-- Art. 24(2): the approval of an establishment or plant. -/
structure Approval where
  /-- Art. 24(2)(a), (b): the categories for which it is approved. -/
  categories : List Category
  /-- Art. 24(2)(b): the separation regime for several categories. -/
  separation : Separation := .none
  deriving DecidableEq, Repr

/-- Art. 24(2): an approval for several categories needs strict permanent separation or a
    temporary shortage due to an outbreak or extraordinary circumstances. -/
def Approval.valid (a : Approval) : Bool :=
  a.categories.length ≤ 1 ||
    match a.separation with
    | .permanentStrict => true
    | .temporaryShortage b => b
    | .none => false

/-- Art. 24(2): the plant may operate with material of the category. -/
def Approval.covers (a : Approval) (c : Category) : Bool := a.valid && a.categories.contains c

/-! ## Dates (Art. 56) -/

/-- Art. 56: publication in OJ L 300 of 14 November 2009. -/
def published : Date := ⟨2009, 11, 14⟩

/-- Art. 56, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2009, 12, 4⟩

/-- Art. 56, second paragraph: application from 4 March 2011. -/
def applicationDate : Date := ⟨2011, 3, 4⟩

/-- Art. 56, third paragraph: Art. 4 applies to Mayotte from 1 January 2021. -/
def mayotteArt4Date : Date := ⟨2021, 1, 1⟩

/-- Art. 56: entry into force follows the twentieth-day rule. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 56: the Regulation (or, for Art. 4 in Mayotte, that Article) applies on the date. -/
def applies (d : Date) (art4InMayotte : Bool := false) : Bool :=
  if art4InMayotte then decide (mayotteArt4Date ≤ d) else decide (applicationDate ≤ d)

/-- Art. 56: entry into force, application and the Mayotte date are in order. -/
theorem dates_ordered : inForce < applicationDate ∧ applicationDate < mayotteArt4Date := by
  decide

/-! ## Relationship with the Waste Framework Directive -/

/-- Art. 2(2)(b) of Directive 2008/98/EC: the routes of this Regulation that keep animal
    by-products within the Waste Framework Directive (incineration, landfill, biogas or
    composting; Arts. 12 to 14 here). -/
def Route.wasteFrameworkDestination : Route → Bool
  | .incineration | .coIncineration | .landfill | .compostOrBiogas => true
  | _ => false

/-- Art. 2 and Arts. 12 to 14: the Waste Framework Directive scope facts of a candidate sent
    along a route; "covered by other Union legislation" means within the scope of this
    Regulation. -/
def wasteScopeFacts (c : Candidate) (r : Route) : EuLaw.Environment.Waste.ScopeFacts :=
  { material := .animalByProducts r.wasteFrameworkDestination, coveredByOtherUnionLaw := c.inScope }

/-- Art. 2 and Arts. 12 to 14: the Waste Framework Directive is excluded exactly when the
    material is within this Regulation and does not go to incineration, landfill, biogas or
    composting. -/
theorem waste_excluded_iff (c : Candidate) (r : Route) :
    (wasteScopeFacts c r).excluded = (c.inScope && !r.wasteFrameworkDestination) := rfl

/-- Art. 2(2)(g): domestic catering waste sent to landfill is outside this Regulation and
    within the Waste Framework Directive. -/
theorem domestic_catering_is_waste :
    ({ kind := .catering false false false } : Candidate).inScope = false ∧
    (wasteScopeFacts { kind := .catering false false false } .landfill).excluded = false := by
  decide

end EuLaw.Food.AnimalByProducts
