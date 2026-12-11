import EuLawLean.Time.Calendar

/-!
# Undesirable substances in animal feed, Directive 2002/32/EC

Directive 2002/32/EC of the European Parliament and of the Council of 7 May 2002 on undesirable
substances in animal feed (OJ L 140, 30.5.2002, p. 10), ELI
<http://data.europa.eu/eli/dir/2002/32/oj>.

Version used: consolidated version 02002L0032-20191128 (28 November 2019), retrieved from
CELLAR. Its header lists 22 amending acts, M1 (Directive 2003/57/EC) to M22 (Commission
Regulation (EU) 2019/1869, which replaced the Section I rows for arsenic, lead and mercury and
amended the fluorine, cottonseed and Section V binder entries). The header also lists M11, Commission Directive
2009/124/EC, which the CELLAR list of amending acts for this run omits. Regulation (EU)
2019/1243 (M21) replaced the regulatory procedure with scrutiny by delegated acts (Arts. 7(2),
8, 10a, 10b). CELLAR records no amending act later than Regulation 2019/1869, which the version
used already includes. Pending proposals were not checked against their text; none is
modelled.

Annex I has seven sections and Annex II two dioxin items. This module models a subset of
Annex I (Section I: arsenic, cadmium, lead and mercury; Section II: aflatoxin B1; Section III:
hydrocyanic acid; Section V: dioxins and the sum of dioxins and dioxin-like PCBs) with all their
product rows, and all of Annex II.

Units: levels of Sections I to III are in µg/kg (the Annex gives mg/kg; 0,005 mg/kg is 5 µg/kg);
levels of Section V and Annex II are in pg WHO-TEQ/kg (the Annex gives ng/kg; 0,75 ng is 750 pg).
Moisture and phosphorus contents are in basis points (1 200 = 12 %). Shares of a daily ration
are in basis points.

Checked figures and rules:
* Art. 1: the Directive deals with undesirable substances in products intended for animal feed,
  without prejudice to the acts listed in Art. 1(2).
* Art. 2(i), (k), (l): the daily ration is calculated on a moisture content of 12 %; putting
  into circulation covers holding for sale, offering, sale and any transfer to third parties,
  free or not; an undesirable substance excludes pathogenic agents.
* Art. 3(1), (2): products may enter from third countries, be put into circulation or be used
  only if sound, genuine and of merchantable quality; they are deemed non-conforming if a level
  exceeds Annex I.
* Art. 4(2): investigations where maximum levels are exceeded or increased levels are detected;
  action thresholds in Annex II; information in the annual report, or immediately when of
  immediate relevance to other Member States.
* Art. 5: no mixing for dilution of products exceeding an Annex I maximum level.
* Art. 6: where no special provision exists for complementary feed, a complementary feed may not,
  taking into account its proportion in the daily ration, exceed the complete feed level.
* Art. 7(1), (2): provisional national reduction, fixing or prohibition on new information or a
  reassessment; immediate information of the other Member States and the Commission; the measure
  may be kept until the Commission decides (the duty to make the decision public is not
  modelled).
* Art. 8(1) to (3): delegated acts adapting Annexes I and II and setting acceptability criteria
  for detoxification processes; detoxified products must conform with Annex I.
* Art. 9: products complying with the Directive face no other restriction on circulation as
  regards undesirable substances than this Directive and Directive 95/53/EC.
* Art. 10: provisions with an effect on public or animal health or the environment are adopted
  after consulting the scientific committee.
* Art. 10a(2): delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 10a(6): objection period of
  two months from notification, extensible by two months.
* Art. 10b: urgency procedure, in force without delay, repealed on objection.
* Art. 11(2): three-month period under Art. 5(6) of Decision 1999/468/EC.
* Art. 13: at least the Directive applies to exports; re-export under Art. 12 of Regulation
  178/2002 remains possible.
* Art. 14(1): Directive 1999/29/EC repealed from 1 August 2003.
* Art. 15: transposition before 1 May 2003, application from 1 August 2003.
* Art. 16: entry into force on publication, 30 May 2002.
* Annex I, Section I, rows 1 (arsenic, total arsenic, footnotes 1 and 2), 2 (cadmium, footnote
  8: 0,75 mg/kg per 1 % phosphorus with a maximum of 7,5 for mineral feed with at least 7 %
  phosphorus), 4 (lead) and 5 (mercury, total mercury, footnote 13: wet weight basis for the
  1,0 mg/kg row). Section II, row 1 (aflatoxin B1). Section III, row 2 (hydrocyanic acid).
  Section V, rows 1 and 2 (a dash for compound feed for fur animals: no maximum level).
* Annex II: action thresholds for dioxins and for dioxin-like PCBs, with comment (3) (identify
  and reduce the source) and comment (4) (fish rows: record the information, an investigation may
  not be necessary).

Not modelled: the other rows of Annex I (fluorine, nitrite, melamine, rye ergot, the other plant
toxins, organochlorine compounds, non-dioxin-like PCBs, harmful botanical impurities, carry-over
of feed additives), footnotes 3 and 4 of Section V (fresh fish for fur and pet animals), the
acceptability criteria for detoxification adopted under Art. 8(2), the correlation table of
Annex III.

Assumptions:
* The Directive gives no conversion formula for "relative to a feed with a moisture content of
  12 %". A level measured on a sample with moisture `m` is normalised on a dry matter basis:
  `measured × (100 − 12) / (100 − m)`. The check is cross-multiplied
  (`measured × 8 800 ≤ limit × (10 000 − m)`) to avoid rounding.
* Where a product fits two exceptions of the same row, the first one listed applies (for
  example mineral feed for dogs gets the mineral feed level for mercury).
* "Fish" as a target animal means fish other than ornamental fish; ornamental fish are pet
  animals (the mercury row names them separately from fish).
* "Cattle (except calves)" includes dairy cattle (likewise sheep and goats) for cadmium.
* Young chickens under six weeks (hydrocyanic acid) are young poultry for aflatoxin B1.
* Feed materials whose origin the Annex does not settle (peat, leonardite, yeasts) carry their
  origin as an input; calcareous marine algae and shells, carbonates, phosphates and magnesium
  oxide or carbonate are of mineral origin; seaweed is of vegetable origin.
* The cadmium level of 0,75 mg/kg per 1 % phosphorus is pro rata (linear), rounded down to the
  µg.
* Art. 6: a complementary feed used at a share `s` of the daily ration complies if
  `level × s` does not exceed the complete feed level.
* Iron particles used as tracer have a row only for arsenic.
-/

namespace EuLaw.Food.FeedUndesirable

open EuLaw.Time

/-! ## Dates (Arts. 10a, 14, 15, 16) -/

/-- Art. 16: published in OJ L 140 of 30 May 2002. -/
def published : Date := ⟨2002, 5, 30⟩

/-- Art. 16: the Directive enters into force on the day of its publication. -/
def entryIntoForce : Date := published

/-- Art. 15, first paragraph: measures adopted "before 1 May 2003", so 30 April 2003 at the
latest. -/
def transpositionDeadline : Date := ⟨2003, 4, 30⟩

/-- Art. 15, second paragraph: national measures apply from 1 August 2003. -/
def application : Date := ⟨2003, 8, 1⟩

/-- Art. 14(1): Directive 1999/29/EC is repealed from 1 August 2003. -/
def repealOf1999_29 : Date := ⟨2003, 8, 1⟩

/-- Art. 14(1) and 15: the repeal coincides with the application date, and both follow entry
into force and the transposition deadline. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < application ∧
      repealOf1999_29 = application := by
  decide

/-- Art. 10a(2): the delegation runs from 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 10a(2): end of the `k`-th five-year period (`k = 0` for the first one), given tacit
extension "for periods of an identical duration". -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 10a(2): the Commission report is due nine months before the end of the first
period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 10a(2): Parliament or Council may oppose the extension no later than three months
before the end of a period. -/
def extensionOppositionDeadline (k : Nat) : Date :=
  delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 10a(2): report, opposition deadline and end of the first period are in order. -/
theorem delegation_dates_in_order :
    delegationReportDue < extensionOppositionDeadline 0 ∧
      extensionOppositionDeadline 0 < delegationPeriodEnd 0 := by
  decide

/-- Art. 10a(6): end of the objection period, two months from notification, four if extended
at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 10a(6): the objection period never ends before notification. -/
theorem notified_le_objectionPeriodEnd {n : Date} (hn : n.Valid) (e : Bool) :
    n ≤ objectionPeriodEnd n e :=
  Date.toDays_le_addMonths hn _

/-- Art. 10a(6) and 10b: the procedure followed by a delegated act. -/
inductive Procedure where
  /-- Art. 10a(6): ordinary procedure. -/
  | ordinary
  /-- Art. 10b: urgency procedure, used under Arts. 7(2) and 8(1) on imperative grounds of
  urgency. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 10a(6) and 10b(1): facts about a delegated act at a given time. -/
structure DelegatedActFacts where
  /-- The act was adopted under the urgency procedure. -/
  procedure : Procedure
  /-- The objection period of Art. 10a(6) has expired. -/
  periodExpired : Bool
  /-- Both Parliament and Council told the Commission they will not object. -/
  bothWaived : Bool
  /-- Parliament or Council has objected. -/
  objected : Bool
  deriving DecidableEq, Repr

/-- Art. 10a(6) and 10b: whether the delegated act is (still) in force. Under Art. 10a(6) it
enters into force only without objection, after the period or on a joint waiver; under Art. 10b
it is in force at once and is repealed on objection. -/
def delegatedActInForce (f : DelegatedActFacts) : Bool :=
  match f.procedure with
  | .ordinary => !f.objected && (f.periodExpired || f.bothWaived)
  | .urgency => !f.objected

/-- Art. 10a(6) and 10b(2): an objection keeps the act out of force under either procedure. -/
theorem objection_blocks (f : DelegatedActFacts) (h : f.objected = true) :
    delegatedActInForce f = false := by
  unfold delegatedActInForce; cases f.procedure <;> simp [h]

/-- Art. 10b(1): an urgent act applies before the objection period runs out. -/
theorem urgency_applies_at_once :
    delegatedActInForce ⟨.urgency, false, false, false⟩ = true ∧
      delegatedActInForce ⟨.ordinary, false, false, false⟩ = false := by
  decide

/-- Art. 11(2): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def committeePeriodMonths : Nat := 3

/-! ## Art. 2: definitions -/

/-- Art. 2(k): dealings with a product intended for animal feed. -/
inductive Dealing where
  /-- Holding for the purposes of sale. -/
  | holdingForSale
  /-- Offering for sale. -/
  | offeringForSale
  /-- Sale. -/
  | sale
  /-- Any other transfer to third parties, free or not. -/
  | transferToThirdParty (free : Bool)
  /-- Holding for use on one's own holding (not a transfer). -/
  | ownUse
  deriving DecidableEq, Repr

/-- Art. 2(k): "putting into circulation" covers holding for sale, offering, sale and any
transfer to third parties, whether free or not. -/
def Dealing.isCirculation : Dealing → Bool
  | .ownUse => false
  | _ => true

/-- Art. 2(k): a free transfer is circulation just as a sale. -/
theorem free_transfer_is_circulation : (Dealing.transferToThirdParty true).isCirculation = true :=
  rfl

/-- Art. 2(l): facts about a substance present in a product intended for animal feed. -/
structure SubstanceFacts where
  /-- The substance is a pathogenic agent. -/
  pathogenicAgent : Bool
  /-- It is present in and/or on the product. -/
  present : Bool
  /-- It presents a potential danger to animal or human health or to the environment. -/
  potentialDanger : Bool
  /-- It could adversely affect livestock production. -/
  adverseToLivestock : Bool
  deriving DecidableEq, Repr

/-- Art. 2(l): an undesirable substance is any substance or product other than a pathogenic
agent, present in or on the product, which presents a potential danger or could adversely
affect livestock production. -/
def isUndesirable (f : SubstanceFacts) : Bool :=
  !f.pathogenicAgent && f.present && (f.potentialDanger || f.adverseToLivestock)

/-- Art. 2(l): pathogenic agents are never undesirable substances under this Directive. -/
theorem pathogen_excluded (f : SubstanceFacts) (h : f.pathogenicAgent = true) :
    isUndesirable f = false := by
  simp [isUndesirable, h]

/-- Art. 2(f), (g): a compound feed sufficient alone for a daily ration is complete; otherwise
it is complementary. -/
def isCompleteFeed (sufficientForDailyRation : Bool) : Bool := sufficientForDailyRation

/-- Art. 2(i), with Art. 6: share of a complementary feed in a daily ration, in basis points,
both quantities in grams at 12 % moisture. -/
def shareOfRationBp (complementaryGrams rationGrams : Nat) : Nat :=
  if rationGrams = 0 then 0 else complementaryGrams * 10000 / rationGrams

/-! ## Moisture content (Annex I, column headings) -/

/-- Annex I, column headings: the reference moisture content, 12 %, in basis points. -/
def referenceMoistureBp : Nat := 1200

/-- Annex I: the basis on which a maximum level is expressed. -/
inductive Basis where
  /-- Relative to a feed with a moisture content of 12 % (the general rule). -/
  | moisture12
  /-- On wet weight basis (Annex I, Section I, footnote 13). -/
  | wetWeight
  deriving DecidableEq, Repr

/-- Annex I, column headings: whether a level measured on a sample with `moistureBp` moisture
complies with `limit`. On the 12 % basis the reading is normalised on dry matter, cross
multiplied: `measured × 8 800 ≤ limit × (10 000 − moisture)`. -/
def withinLimit (b : Basis) (measured moistureBp limit : Nat) : Bool :=
  match b with
  | .wetWeight => decide (measured ≤ limit)
  | .moisture12 => decide (measured * 8800 ≤ limit * (10000 - moistureBp))

/-- Annex I: a sample at exactly 12 % moisture is compared directly with the level. -/
theorem withinLimit_reference (measured limit : Nat) :
    withinLimit .moisture12 measured referenceMoistureBp limit = decide (measured ≤ limit) := by
  simp only [withinLimit, referenceMoistureBp]
  apply decide_eq_decide.mpr
  omega

/-- Annex I: a lower reading of the same sample never turns compliance into non-compliance. -/
theorem withinLimit_mono_measured (b : Basis) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) (w l : Nat)
    (hc : withinLimit b m₂ w l = true) : withinLimit b m₁ w l = true := by
  cases b <;> simp only [withinLimit, decide_eq_true_eq] at hc ⊢
  · exact Nat.le_trans (Nat.mul_le_mul_right _ h) hc
  · omega

/-- Annex I: the same reading on a drier sample is never worse. A wet sample is normalised
upwards to 12 % moisture, so the higher its moisture the stricter the check. -/
theorem withinLimit_mono_moisture (b : Basis) (m : Nat) {w₁ w₂ : Nat} (h : w₁ ≤ w₂) (l : Nat)
    (hc : withinLimit b m w₂ l = true) : withinLimit b m w₁ l = true := by
  cases b <;> simp only [withinLimit, decide_eq_true_eq] at hc ⊢
  · exact Nat.le_trans hc (Nat.mul_le_mul_left _ (Nat.sub_le_sub_left h _))
  · exact hc

/-- Annex I: a higher maximum level never turns compliance into non-compliance. -/
theorem withinLimit_mono_limit (b : Basis) (m w : Nat) {l₁ l₂ : Nat} (h : l₁ ≤ l₂)
    (hc : withinLimit b m w l₁ = true) : withinLimit b m w l₂ = true := by
  cases b <;> simp only [withinLimit, decide_eq_true_eq] at hc ⊢
  · exact Nat.le_trans hc (Nat.mul_le_mul_right _ h)
  · omega

/-! ## Products intended for animal feed (Art. 2 and the Annex I rows) -/

/-- Annex I, Sections I and V: origin of a feed material. -/
inductive Origin where
  /-- Vegetable (plant) origin. -/
  | vegetable
  /-- Animal origin. -/
  | animal
  /-- Mineral origin. -/
  | mineral
  /-- None of the three (for example micro-organisms). -/
  | other
  deriving DecidableEq, Repr

/-- Annex I, Sections I and V: fish, other aquatic animals and products derived thereof. -/
inductive AquaticProduct where
  /-- Fish oil. -/
  | fishOil
  /-- Hydrolysed fish protein containing more than 20 % fat. -/
  | hydrolysedProteinHighFat
  /-- Crustacea meal. -/
  | crustaceaMeal
  /-- Any other fish or aquatic animal product (for example fishmeal). -/
  | other
  deriving DecidableEq, Repr

/-- Annex I, Section I, row 5 (mercury): intended use of an aquatic feed material. -/
inductive AquaticUse where
  /-- Production of compound feed for food producing animals. -/
  | compoundFoodProducing
  /-- Production of compound feed for dogs, cats, ornamental fish and fur animals. -/
  | compoundPetFur
  /-- Canned wet feed material for direct feeding of dogs and cats. -/
  | cannedWetDogCat
  /-- Any other use. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: the feed materials named in the modelled rows (Art. 2(b)). -/
inductive Material where
  /-- Other feed material of vegetable origin. -/
  | vegetableOther
  /-- Vegetable oils and their by-products. -/
  | vegetableOil
  /-- Meal made from grass, dried lucerne and dried clover; dried (molasses) sugar beet pulp. -/
  | grassLucerneCloverBeetPulp
  /-- Palm kernel expeller. -/
  | palmKernelExpeller
  /-- Forage (hay, silage, fresh grass; Section I, footnote 3). -/
  | forage
  /-- Linseed. -/
  | linseed
  /-- Linseed cakes. -/
  | linseedCake
  /-- Manioc products and almond cakes. -/
  | maniocAlmondCake
  /-- Seaweed meal and feed materials derived from seaweed. -/
  | seaweed
  /-- Peat; leonardite (origin as an input). -/
  | peatLeonardite (origin : Origin)
  /-- Yeasts (origin as an input). -/
  | yeasts (origin : Origin)
  /-- Phosphates. -/
  | phosphates
  /-- Calcareous marine algae. -/
  | calcareousMarineAlgae
  /-- Calcium carbonate; calcium and magnesium carbonate (Section I, footnote 10). -/
  | calciumCarbonate
  /-- Calcareous marine shells. -/
  | calcareousMarineShells
  /-- Magnesium oxide. -/
  | magnesiumOxide
  /-- Magnesium carbonate. -/
  | magnesiumCarbonate
  /-- Other feed material of mineral origin. -/
  | mineralOther
  /-- Animal fat, including milk fat and egg fat. -/
  | animalFat
  /-- Other land animal products, including milk, milk products, eggs and egg products. -/
  | landAnimalOther
  /-- Fish, other aquatic animals and products derived thereof. -/
  | aquatic (p : AquaticProduct) (use : AquaticUse)
  deriving DecidableEq, Repr

/-- Annex I, Sections I and V: the origin of each feed material (see Assumptions). -/
def Material.origin : Material → Origin
  | .vegetableOther | .vegetableOil | .grassLucerneCloverBeetPulp | .palmKernelExpeller
  | .forage | .linseed | .linseedCake | .maniocAlmondCake | .seaweed => .vegetable
  | .peatLeonardite o | .yeasts o => o
  | .phosphates | .calcareousMarineAlgae | .calciumCarbonate | .calcareousMarineShells
  | .magnesiumOxide | .magnesiumCarbonate | .mineralOther => .mineral
  | .animalFat | .landAnimalOther | .aquatic _ _ => .animal

/-- Annex I, Section I: compounds of trace elements named in the arsenic, cadmium and lead
rows. -/
inductive TraceCompound where
  /-- Zinc oxide. -/
  | zincOxide
  /-- Manganous oxide. -/
  | manganousOxide
  /-- Cupric oxide. -/
  | cupricOxide
  /-- Cupric carbonate. -/
  | cupricCarbonate
  /-- Ferrous carbonate. -/
  | ferrousCarbonate
  /-- Copper (I) oxide. -/
  | copperIOxide
  /-- Cupric sulphate pentahydrate. -/
  | cupricSulphatePentahydrate
  /-- Dicopper chloride trihydroxide. -/
  | dicopperChlorideTrihydroxide
  /-- Dimanganese chloride trihydroxide. -/
  | dimanganeseChlorideTrihydroxide
  /-- Manganous sulphate monohydrate. -/
  | manganousSulphateMonohydrate
  /-- Any other compound of trace elements. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: feed additives by functional group (Art. 2(c)). -/
inductive Additive where
  /-- Functional group of compounds of trace elements. -/
  | traceElement (c : TraceCompound)
  /-- Functional groups of binders and anti-caking agents (Section V, footnote 5: also
  radionuclide and mycotoxin binders belonging to them); the flag marks clinoptilolite of
  volcanic origin or natrolite-phonolite. -/
  | binder (clinoptiloliteOrNatrolite : Bool)
  /-- Any other feed additive. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: kinds of complementary feed with their own rows. -/
inductive ComplementaryKind where
  /-- Mineral feed, with its phosphorus content in basis points at 12 % moisture (Section I,
  footnote 8). -/
  | mineral (phosphorusBp : Nat)
  /-- Long-term supply formulations of feed for particular nutritional purposes with a
  concentration of trace elements higher than 100 times the maximum content in complete
  feed. -/
  | longTermPNP
  /-- Any other complementary feed. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: target animals named in the modelled rows. -/
inductive Animal where
  /-- Dairy cattle. -/
  | dairyCattle
  /-- Calves. -/
  | calf
  /-- Other cattle. -/
  | cattleOther
  /-- Dairy sheep. -/
  | dairySheep
  /-- Lambs. -/
  | lamb
  /-- Other sheep. -/
  | sheepOther
  /-- Dairy goats. -/
  | dairyGoat
  /-- Kids. -/
  | kid
  /-- Other goats. -/
  | goatOther
  /-- Piglets. -/
  | piglet
  /-- Other pigs. -/
  | pigOther
  /-- Young chickens under six weeks (Section III, row 2). -/
  | youngChicken
  /-- Other young poultry animals. -/
  | youngPoultry
  /-- Other poultry. -/
  | poultryOther
  /-- Fish, other than ornamental fish (see Assumptions). -/
  | fish
  /-- Fur animals. -/
  | furAnimal
  /-- Dogs. -/
  | dog
  /-- Cats. -/
  | cat
  /-- Ornamental fish. -/
  | ornamentalFish
  /-- Other pet animals. -/
  | otherPet
  /-- Any other animal (horses, rabbits, ...). -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: pet animals (dogs, cats, ornamental fish and other pets). -/
def Animal.isPet : Animal → Bool
  | .dog | .cat | .ornamentalFish | .otherPet => true
  | _ => false

/-- Art. 2(h): products intended for animal feed, by the categories of the Annex I rows. -/
inductive Product where
  /-- Feed material (Art. 2(b)). -/
  | material (m : Material)
  /-- Iron particles used as tracer (Section I, row 1). -/
  | ironTracer
  /-- Feed additive (Art. 2(c)). -/
  | additive (a : Additive)
  /-- Premixture (Art. 2(d)). -/
  | premixture
  /-- Complementary feed (Art. 2(f)) for a target animal; the flag marks pet food containing
  fish, other aquatic animals or seaweed products (Section I, row 1). -/
  | complementary (k : ComplementaryKind) (target : Animal) (fishOrSeaweed : Bool)
  /-- Complete feed (Art. 2(g)) for a target animal, same flag. -/
  | complete (target : Animal) (fishOrSeaweed : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(e): compound feed is complementary or complete feed. -/
def Product.target : Product → Option Animal
  | .complementary _ t _ => some t
  | .complete t _ => some t
  | _ => none

/-! ## Annex I: maximum levels -/

/-- Annex I: the substances modelled. -/
inductive Substance where
  /-- Section I, row 1: arsenic (total arsenic), µg/kg. -/
  | arsenic
  /-- Section I, row 2: cadmium, µg/kg. -/
  | cadmium
  /-- Section I, row 4: lead, µg/kg. -/
  | lead
  /-- Section I, row 5: mercury (total mercury), µg/kg. -/
  | mercury
  /-- Section II, row 1: aflatoxin B1, µg/kg. -/
  | aflatoxinB1
  /-- Section III, row 2: hydrocyanic acid, µg/kg. -/
  | hydrocyanicAcid
  /-- Section V, row 1: dioxins (PCDD/F), pg WHO-PCDD/F-TEQ/kg. -/
  | dioxins
  /-- Section V, row 2: sum of dioxins and dioxin-like PCBs, pg WHO-PCDD/F-PCB-TEQ/kg. -/
  | dioxinsAndDLPCBs
  deriving DecidableEq, Repr

/-- Annex I, Section I, row 1: arsenic, µg/kg. -/
def arsenicLevel : Product → Option Nat
  | .material m =>
    match m with
    | .grassLucerneCloverBeetPulp | .palmKernelExpeller => some 4000
    | .peatLeonardite _ => some 5000
    | .phosphates | .calcareousMarineAlgae => some 10000
    | .calciumCarbonate | .calcareousMarineShells => some 15000
    | .magnesiumOxide | .magnesiumCarbonate => some 20000
    | .aquatic _ _ => some 25000
    | .seaweed => some 40000
    | _ => some 2000
  | .ironTracer => some 50000
  | .additive (.traceElement c) =>
    match c with
    | .cupricSulphatePentahydrate | .cupricCarbonate | .dicopperChlorideTrihydroxide
    | .ferrousCarbonate | .dimanganeseChlorideTrihydroxide => some 50000
    | .zincOxide | .manganousOxide | .cupricOxide => some 100000
    | _ => some 30000
  | .additive _ => none
  | .premixture => none
  | .complementary k t f =>
    match k with
    | .mineral _ => some 12000
    | .longTermPNP => if t.isPet && f then some 10000 else some 30000
    | .other => if t.isPet && f then some 10000 else some 4000
  | .complete t f =>
    if t == .fish || t == .furAnimal then some 10000
    else if t.isPet && f then some 10000
    else some 2000

/-- Annex I, Section I, row 2, footnote 8: cadmium in mineral feed by phosphorus content (basis
points): 5 mg/kg below 7 %, from 7 % 0,75 mg/kg per 1 % with a maximum of 7,5 mg/kg. -/
def cadmiumMineral (phosphorusBp : Nat) : Nat :=
  if phosphorusBp < 700 then 5000
  else if phosphorusBp * 15 / 2 ≥ 7500 then 7500
  else phosphorusBp * 15 / 2

/-- Annex I, Section I, row 2: cadmium, µg/kg. -/
def cadmiumLevel : Product → Option Nat
  | .material .phosphates => some 10000
  | .material m =>
    match m.origin with
    | .vegetable => some 1000
    | .animal => some 2000
    | .mineral => some 2000
    | .other => none
  | .ironTracer => none
  | .additive (.traceElement c) =>
    match c with
    | .cupricOxide | .manganousOxide | .zincOxide | .manganousSulphateMonohydrate => some 30000
    | _ => some 10000
  | .additive (.binder _) => some 2000
  | .additive .other => none
  | .premixture => some 15000
  | .complementary k t _ =>
    match k with
    | .mineral p => some (cadmiumMineral p)
    | .longTermPNP => if t.isPet then some 2000 else some 15000
    | .other => if t.isPet then some 2000 else some 500
  | .complete t _ =>
    match t with
    | .dairyCattle | .cattleOther | .dairySheep | .sheepOther | .dairyGoat | .goatOther
    | .fish => some 1000
    | _ => if t.isPet then some 2000 else some 500

/-- Annex I, Section I, row 4: lead, µg/kg. -/
def leadLevel : Product → Option Nat
  | .material m =>
    match m with
    | .forage => some 30000
    | .phosphates | .calcareousMarineAlgae | .calcareousMarineShells => some 15000
    | .calciumCarbonate => some 20000
    | .yeasts _ => some 5000
    | _ => some 10000
  | .ironTracer => none
  | .additive (.traceElement c) =>
    match c with
    | .zincOxide => some 400000
    | .manganousOxide | .ferrousCarbonate | .cupricCarbonate | .copperIOxide => some 200000
    | _ => some 100000
  | .additive (.binder special) => if special then some 60000 else some 30000
  | .additive .other => none
  | .premixture => some 200000
  | .complementary k _ _ =>
    match k with
    | .mineral _ => some 15000
    | .longTermPNP => some 60000
    | .other => some 10000
  | .complete _ _ => some 5000

/-- Annex I, Section I, row 5: mercury in compound feed, µg/kg. -/
def mercuryCompound (mineral : Bool) (t : Animal) : Nat :=
  if mineral then 200
  else match t with
    | .fish => 200
    | .dog | .cat | .ornamentalFish | .furAnimal => 300
    | _ => 100

/-- Annex I, Section I, row 5: mercury, µg/kg. -/
def mercuryLevel : Product → Option Nat
  | .material (.aquatic _ u) =>
    match u with
    | .compoundFoodProducing => some 500
    | .compoundPetFur => some 1000
    | .cannedWetDogCat => some 300
    | .other => some 100
  | .material .calciumCarbonate => some 300
  | .material _ => some 100
  | .complementary (.mineral _) t _ => some (mercuryCompound true t)
  | .complementary _ t _ => some (mercuryCompound false t)
  | .complete t _ => some (mercuryCompound false t)
  | _ => none

/-- Annex I, Section II, row 1: aflatoxin B1 in compound feed, µg/kg: 5 for dairy and young
animals, 20 for other cattle, sheep, goats, pigs and poultry, 10 otherwise. -/
def aflatoxinCompound : Animal → Nat
  | .dairyCattle | .calf | .dairySheep | .lamb | .dairyGoat | .kid | .piglet
  | .youngChicken | .youngPoultry => 5
  | .cattleOther | .sheepOther | .goatOther | .pigOther | .poultryOther => 20
  | _ => 10

/-- Annex I, Section II, row 1: aflatoxin B1, µg/kg. -/
def aflatoxinLevel : Product → Option Nat
  | .material _ => some 20
  | .complementary _ t _ => some (aflatoxinCompound t)
  | .complete t _ => some (aflatoxinCompound t)
  | _ => none

/-- Annex I, Section III, row 2: hydrocyanic acid, µg/kg. No row for complementary feed, so
Art. 6 applies to it. -/
def hydrocyanicLevel : Product → Option Nat
  | .material .linseed => some 250000
  | .material .linseedCake => some 350000
  | .material .maniocAlmondCake => some 100000
  | .material _ => some 50000
  | .complete .youngChicken _ => some 10000
  | .complete _ _ => some 50000
  | _ => none

/-- Annex I, Section V, and Annex II: the product rows of the dioxin tables. -/
inductive DioxinRow where
  /-- Feed materials of plant origin. -/
  | plantOrigin
  /-- Vegetable oils and their by-products. -/
  | vegetableOil
  /-- Feed materials of mineral origin. -/
  | mineralOrigin
  /-- Animal fat, including milk fat and egg fat. -/
  | animalFat
  /-- Other land animal products. -/
  | landAnimalOther
  /-- Fish oil. -/
  | fishOil
  /-- Other fish and aquatic animal products. -/
  | aquaticOther
  /-- Hydrolysed fish protein containing more than 20 % fat. -/
  | hydrolysedFishProtein
  /-- Crustacea meal. -/
  | crustaceaMeal
  /-- Feed additives: binders and anti-caking agents. -/
  | binders
  /-- Feed additives: compounds of trace elements. -/
  | traceElements
  /-- Premixtures. -/
  | premixtures
  /-- Compound feed. -/
  | compound
  /-- Compound feed for pet animals and fish. -/
  | compoundPetFish
  deriving DecidableEq, Repr

/-- Annex I, Section V, and Annex II: the dioxin row of a product; `none` for products without
a row, including compound feed for fur animals (a dash in the Annex). -/
def dioxinRow : Product → Option DioxinRow
  | .material m =>
    match m with
    | .vegetableOil => some .vegetableOil
    | .animalFat => some .animalFat
    | .aquatic .fishOil _ => some .fishOil
    | .aquatic .hydrolysedProteinHighFat _ => some .hydrolysedFishProtein
    | .aquatic .crustaceaMeal _ => some .crustaceaMeal
    | .aquatic .other _ => some .aquaticOther
    | _ =>
      match m.origin with
      | .vegetable => some .plantOrigin
      | .mineral => some .mineralOrigin
      | .animal => some .landAnimalOther
      | .other => none
  | .ironTracer => none
  | .additive (.binder _) => some .binders
  | .additive (.traceElement _) => some .traceElements
  | .additive .other => none
  | .premixture => some .premixtures
  | .complementary _ t _ | .complete t _ =>
    if t == .furAnimal then none
    else if t.isPet || t == .fish then some .compoundPetFish
    else some .compound

/-- Annex I, Section V, row 1: maximum level for dioxins by row, pg WHO-PCDD/F-TEQ/kg. -/
def dioxinMax : DioxinRow → Nat
  | .plantOrigin | .vegetableOil | .mineralOrigin | .landAnimalOther => 750
  | .animalFat => 1500
  | .fishOil => 5000
  | .aquaticOther => 1250
  | .hydrolysedFishProtein | .crustaceaMeal => 1750
  | .binders => 750
  | .traceElements | .premixtures => 1000
  | .compound => 750
  | .compoundPetFish => 1750

/-- Annex I, Section V, row 2: maximum level for the sum of dioxins and dioxin-like PCBs by
row, pg WHO-PCDD/F-PCB-TEQ/kg. Crustacea meal falls in the general aquatic row. -/
def dioxinSumMax : DioxinRow → Nat
  | .plantOrigin => 1250
  | .vegetableOil => 1500
  | .mineralOrigin => 1000
  | .animalFat => 2000
  | .landAnimalOther => 1250
  | .fishOil => 20000
  | .aquaticOther | .crustaceaMeal => 4000
  | .hydrolysedFishProtein => 9000
  | .binders | .traceElements | .premixtures | .compound => 1500
  | .compoundPetFish => 5500

/-- Annex I: the maximum level of a substance for a product, in the unit of the substance;
`none` where Annex I sets no level. -/
def maxLevel (s : Substance) (p : Product) : Option Nat :=
  match s with
  | .arsenic => arsenicLevel p
  | .cadmium => cadmiumLevel p
  | .lead => leadLevel p
  | .mercury => mercuryLevel p
  | .aflatoxinB1 => aflatoxinLevel p
  | .hydrocyanicAcid => hydrocyanicLevel p
  | .dioxins => (dioxinRow p).map dioxinMax
  | .dioxinsAndDLPCBs => (dioxinRow p).map dioxinSumMax

/-- Annex I, Section I, footnote 13: the mercury level for aquatic feed materials intended for
compound feed for dogs, cats, ornamental fish and fur animals is on wet weight basis; every
other level is relative to 12 % moisture. -/
def basis (s : Substance) (p : Product) : Basis :=
  match s, p with
  | .mercury, .material (.aquatic _ .compoundPetFur) => .wetWeight
  | _, _ => .moisture12

/-- Annex I, Section I, footnote 13: the wet weight basis is confined to that mercury row. -/
theorem basis_wet_only_mercury (s : Substance) (p : Product) (h : basis s p = .wetWeight) :
    s = .mercury := by
  cases s <;> simp_all [basis]

/-- Annex I, Section I, footnote 2: rows for which the operator must, on request, show that
inorganic arsenic is below 2 ppm. -/
def inorganicArsenicCheck : Product → Bool
  | .material (.palmKernelExpeller) | .material (.peatLeonardite _)
  | .material (.aquatic _ _) | .material .seaweed => true
  | .complementary (.mineral _) _ _ => false
  | .complementary _ t f => t.isPet && f
  | .complete t f => t == .fish || t == .furAnimal || (t.isPet && f)
  | _ => false

/-- Annex I, Section I, row 2: the cadmium level for mineral feed never falls as phosphorus
rises. -/
theorem cadmiumMineral_mono {p q : Nat} (h : p ≤ q) : cadmiumMineral p ≤ cadmiumMineral q := by
  unfold cadmiumMineral
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Annex I, Section I, row 2: the cadmium level for mineral feed lies between 5 and
7,5 mg/kg. -/
theorem cadmiumMineral_bounds (p : Nat) : 5000 ≤ cadmiumMineral p ∧ cadmiumMineral p ≤ 7500 := by
  unfold cadmiumMineral
  split <;> (try split) <;> omega

/-- Annex I, Section II, row 1: exceptions run both ways; compound feed for beef cattle may
contain more aflatoxin B1 (20 µg/kg) than the general level (10), dairy feed less (5). -/
theorem aflatoxin_exceptions_both_ways :
    aflatoxinCompound .cattleOther > aflatoxinCompound .other ∧
      aflatoxinCompound .dairyCattle < aflatoxinCompound .other := by
  decide

/-! ## Annex II: action thresholds -/

/-- Annex II: the two substances with action thresholds. -/
inductive ThresholdSubstance where
  /-- Annex II, row 1: dioxins (PCDD/F). -/
  | dioxins
  /-- Annex II, row 2: dioxin-like PCBs alone (not the sum). -/
  | dlPCBs
  deriving DecidableEq, Repr

/-- Annex II, comments (3) and (4). -/
inductive Comment where
  /-- Comment (3): identify the source and, where possible, reduce or eliminate it. -/
  | identifySource
  /-- Comment (4): an investigation may not be necessary, but the information (sampling
  period, geographical origin, fish species ...) shall be recorded. -/
  | recordInformation
  deriving DecidableEq, Repr

/-- Annex II: comment of each row; the fish rows (fish oil, aquatic products, hydrolysed
protein, crustacea meal, compound feed for pets and fish) carry comment (4). -/
def DioxinRow.comment : DioxinRow → Comment
  | .fishOil | .aquaticOther | .hydrolysedFishProtein | .crustaceaMeal | .compoundPetFish =>
    .recordInformation
  | _ => .identifySource

/-- Annex II, row 1: action threshold for dioxins, pg WHO-PCDD/F-TEQ/kg. -/
def dioxinThreshold : DioxinRow → Nat
  | .plantOrigin | .vegetableOil | .mineralOrigin | .landAnimalOther => 500
  | .animalFat => 750
  | .fishOil => 4000
  | .aquaticOther => 750
  | .hydrolysedFishProtein | .crustaceaMeal => 1250
  | .binders | .traceElements | .premixtures | .compound => 500
  | .compoundPetFish => 1250

/-- Annex II, row 2: action threshold for dioxin-like PCBs, pg WHO-PCB-TEQ/kg. Crustacea meal
falls in the general aquatic row. -/
def dlPCBThreshold : DioxinRow → Nat
  | .plantOrigin | .mineralOrigin | .landAnimalOther => 350
  | .vegetableOil => 500
  | .animalFat => 750
  | .fishOil => 11000
  | .aquaticOther | .crustaceaMeal => 2000
  | .hydrolysedFishProtein => 5000
  | .binders => 500
  | .traceElements | .premixtures => 350
  | .compound => 500
  | .compoundPetFish => 2500

/-- Annex II: the action threshold of a product and its comment; `none` where Annex II has no
row. -/
def actionThreshold (s : ThresholdSubstance) (p : Product) : Option (Nat × Comment) :=
  (dioxinRow p).map fun r =>
    match s with
    | .dioxins => (dioxinThreshold r, r.comment)
    | .dlPCBs => (dlPCBThreshold r, r.comment)

/-- Annex I, Section V, row 1, and Annex II, row 1: on every row the dioxin action threshold
is below the maximum level, so investigations start before the ban bites. -/
theorem dioxin_threshold_lt_max (r : DioxinRow) : dioxinThreshold r < dioxinMax r := by
  cases r <;> decide

/-- Annex I, Section V, row 2, and Annex II, row 2: the dioxin-like PCB threshold is below the
maximum level for the sum on every row. -/
theorem dlPCB_threshold_lt_sum_max (r : DioxinRow) : dlPCBThreshold r < dioxinSumMax r := by
  cases r <;> decide

/-- Annex I, Section V: the maximum level for dioxins never exceeds that for the sum. -/
theorem dioxin_max_le_sum_max (r : DioxinRow) : dioxinMax r ≤ dioxinSumMax r := by
  cases r <;> decide

/-- Annex I, Section V: compound feed for fur animals has no dioxin maximum level (a dash in the Annex). -/
theorem fur_no_dioxin_level (f : Bool) :
    maxLevel .dioxins (.complete .furAnimal f) = none ∧
      actionThreshold .dioxins (.complete .furAnimal f) = none := by
  simp [maxLevel, actionThreshold, dioxinRow]

/-! ## Art. 3: conformity -/

/-- Art. 3(2): an analytical result for a substance, in its unit, with the moisture content of
the sample in basis points. -/
structure Result where
  /-- The substance analysed. -/
  substance : Substance
  /-- The level measured. -/
  measured : Nat
  /-- The moisture content of the sample, in basis points. -/
  moistureBp : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2) and Annex I: whether a result complies with the level for the product; a
substance without a level for that product complies. Complementary feed without a special
provision (Art. 6) is checked separately by `art6Compliant`. -/
def Result.complies (p : Product) (r : Result) : Bool :=
  match maxLevel r.substance p with
  | none => true
  | some l => withinLimit (basis r.substance p) r.measured r.moistureBp l

/-- Art. 3(2) and Art. 4(1): all results comply with Annex I. -/
def annexICompliant (p : Product) (rs : List Result) : Bool := rs.all (·.complies p)

/-- Art. 3(1): the qualitative conditions, as inputs. -/
structure QualityFacts where
  /-- Sound. -/
  sound : Bool
  /-- Genuine. -/
  genuine : Bool
  /-- Of merchantable quality. -/
  merchantable : Bool
  /-- When correctly used, no danger to human or animal health or the environment and no
  adverse effect on livestock production. -/
  noDangerWhenCorrectlyUsed : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the three activities subject to the same rule. -/
inductive Activity where
  /-- Entry for use in the Union from third countries. -/
  | entryFromThirdCountry
  /-- Putting into circulation (Art. 2(k)). -/
  | circulation
  /-- Use. -/
  | use
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): whether a product may enter, be put into circulation or be used. Art. 6
is checked separately by `art6Compliant`. -/
def permitted (q : QualityFacts) (p : Product) (rs : List Result) (_a : Activity) : Bool :=
  q.sound && q.genuine && q.merchantable && q.noDangerWhenCorrectlyUsed && annexICompliant p rs

/-- Art. 3(2): one result above an Annex I level bars entry, circulation and use, whatever the
qualitative facts. -/
theorem exceeding_not_permitted (q : QualityFacts) (p : Product) (rs : List Result)
    (a : Activity) {r : Result} (hr : r ∈ rs) (hx : r.complies p = false) :
    permitted q p rs a = false := by
  have : annexICompliant p rs = false := by
    unfold annexICompliant
    cases h : rs.all (·.complies p) with
    | false => rfl
    | true =>
      have := List.all_eq_true.mp h r hr
      simp [hx] at this
  simp [permitted, this]

/-- Art. 3(1), (2): the deeming is one way; meeting Annex I does not by itself make a product
conform (a product unsound for another reason is barred). -/
theorem annexI_not_sufficient :
    ∃ q p rs, annexICompliant p rs = true ∧ permitted q p rs .circulation = false :=
  ⟨⟨false, true, true, true⟩, .premixture, [], rfl, rfl⟩

/-! ## Art. 4(2): investigations and information -/

/-- Art. 4(2) and Annex II: the response to a finding. -/
inductive Response where
  /-- Nothing required. -/
  | none
  /-- Annex II, comment (4): record the information. -/
  | recordOnly
  /-- Art. 4(2): investigate to identify the source, and reduce or eliminate it. -/
  | investigateSource
  deriving DecidableEq, Repr

/-- Annex II: the response to a level (pg TEQ/kg at 12 % moisture) measured against the action
threshold of the product. -/
def thresholdResponse (s : ThresholdSubstance) (p : Product) (measured : Nat) : Response :=
  match actionThreshold s p with
  | none => .none
  | some (t, c) =>
    if measured > t then
      match c with
      | .identifySource => .investigateSource
      | .recordInformation => .recordOnly
    else .none

/-- Art. 4(2): an exceeded maximum level always calls for an investigation; otherwise the
Annex II response applies. -/
def art4Response (exceedsMax : Bool) (threshold : Response) : Response :=
  if exceedsMax then .investigateSource else threshold

/-- Art. 4(2): an exceeded maximum level is investigated even on a fish row. -/
theorem exceeded_max_investigated (r : Response) : art4Response true r = .investigateSource :=
  rfl

/-- Art. 4(2), second subparagraph: how the findings are transmitted. -/
inductive Channel where
  /-- In the annual report under Art. 22 of Directive 95/53/EC. -/
  | annualReport
  /-- Immediately, to the Commission and the other Member States. -/
  | immediate
  deriving DecidableEq, Repr

/-- Art. 4(2), second subparagraph: immediate transmission when the information is of
immediate relevance to other Member States, otherwise in the annual report. -/
def channel (immediateRelevance : Bool) : Channel :=
  if immediateRelevance then .immediate else .annualReport

/-! ## Art. 5: no dilution -/

/-- Art. 5: a lot to be mixed, with its own analytical results. -/
structure Lot where
  /-- The product. -/
  product : Product
  /-- Its results. -/
  results : List Result
  deriving DecidableEq, Repr

/-- Art. 5: the purpose of a mixing operation. -/
inductive MixPurpose where
  /-- Dilution of an undesirable substance. -/
  | dilution
  /-- Any other purpose (for example manufacturing compound feed). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: mixing for dilution is barred where any lot exceeds its own Annex I level. Each lot
is tested against its own level, not the level of the mixture. -/
def art5Allows (purpose : MixPurpose) (lots : List Lot) : Bool :=
  match purpose with
  | .dilution => lots.all fun l => annexICompliant l.product l.results
  | .other => true

/-- Art. 5 with Art. 3(2): a non-compliant lot may not be mixed for dilution, nor used for any
other purpose. -/
theorem noncompliant_lot_blocked (q : QualityFacts) (lots : List Lot) {l : Lot} (hl : l ∈ lots)
    (hx : annexICompliant l.product l.results = false) :
    art5Allows .dilution lots = false ∧ permitted q l.product l.results .use = false := by
  constructor
  · unfold art5Allows
    cases h : lots.all (fun l => annexICompliant l.product l.results) with
    | false => rfl
    | true =>
      have := List.all_eq_true.mp h l hl
      simp [hx] at this
  · simp [permitted, hx]

/-- Art. 5: the level of a two-lot blend, weighted by mass (both at 12 % moisture). -/
def blendLevel (c₁ m₁ c₂ m₂ : Nat) : Nat :=
  if m₁ + m₂ = 0 then 0 else (c₁ * m₁ + c₂ * m₂) / (m₁ + m₂)

/-- Art. 5: maize at 30 µg/kg aflatoxin B1 (level 20) blended 1:1 with clean maize gives
15 µg/kg, which would pass, yet the dilution is barred. -/
theorem dilution_barred_though_blend_passes :
    blendLevel 30 1 0 1 ≤ 20 ∧
      art5Allows .dilution
        [⟨.material .vegetableOther, [⟨.aflatoxinB1, 30, 1200⟩]⟩,
         ⟨.material .vegetableOther, [⟨.aflatoxinB1, 0, 1200⟩]⟩] = false := by
  decide

/-! ## Art. 6: complementary feed without a special provision -/

/-- Art. 6: Annex I has a special provision for complementary feed of the given target when it
sets a level for that complementary feed itself. -/
def hasSpecialProvision (s : Substance) (k : ComplementaryKind) (t : Animal) (f : Bool) : Bool :=
  (maxLevel s (.complementary k t f)).isSome

/-- Art. 6: complementary feed used at `shareBp` of the daily ration complies if its level,
weighted by that share, does not exceed the complete feed level; where Annex I has a special
provision, that provision governs instead. -/
def art6Compliant (s : Substance) (k : ComplementaryKind) (t : Animal) (f : Bool)
    (measured shareBp : Nat) : Bool :=
  if hasSpecialProvision s k t f then true
  else match maxLevel s (.complete t f) with
    | none => true
    | some l => decide (measured * shareBp ≤ l * 10000)

/-- Art. 6: hydrocyanic acid has no complementary feed row, so Art. 6 governs it. -/
theorem hydrocyanic_art6 (k : ComplementaryKind) (t : Animal) (f : Bool) :
    hasSpecialProvision .hydrocyanicAcid k t f = false := by
  simp [hasSpecialProvision, maxLevel, hydrocyanicLevel]

/-- Art. 6: arsenic, cadmium, lead, mercury, aflatoxin B1 and dioxins in complementary feed for
farm animals have their own rows, so Art. 6 does not apply to them. -/
theorem metals_special (k : ComplementaryKind) :
    hasSpecialProvision .arsenic k .pigOther false = true ∧
      hasSpecialProvision .cadmium k .pigOther false = true ∧
      hasSpecialProvision .lead k .pigOther false = true ∧
      hasSpecialProvision .mercury k .pigOther false = true ∧
      hasSpecialProvision .aflatoxinB1 k .pigOther false = true ∧
      hasSpecialProvision .dioxins k .pigOther false = true := by
  cases k <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 6: at a full daily ration (10 000 basis points) the test is the complete feed level. -/
theorem art6_full_ration (t : Animal) (f : Bool) (k : ComplementaryKind) (m : Nat) :
    art6Compliant .hydrocyanicAcid k t f m 10000 =
      decide (m ≤ (hydrocyanicLevel (.complete t f)).getD 0) := by
  simp only [art6Compliant, hydrocyanic_art6, maxLevel, Bool.false_eq_true, ite_false]
  cases t <;> simp only [hydrocyanicLevel, Option.getD] <;> exact decide_eq_decide.mpr (by omega)

/-- Art. 6: a smaller share never turns compliance into non-compliance. -/
theorem art6_mono_share (s : Substance) (k : ComplementaryKind) (t : Animal) (f : Bool)
    (m : Nat) {a b : Nat} (h : a ≤ b) (hc : art6Compliant s k t f m b = true) :
    art6Compliant s k t f m a = true := by
  unfold art6Compliant at hc ⊢
  cases hs : hasSpecialProvision s k t f
  · simp only [hs, Bool.false_eq_true, ite_false] at hc ⊢
    cases hl : maxLevel s (.complete t f) with
    | none => rfl
    | some l =>
      simp only [hl, decide_eq_true_eq] at hc ⊢
      exact Nat.le_trans (Nat.mul_le_mul_left _ h) hc
  · rfl

/-! ## Art. 7: safeguard -/

/-- Art. 7(1): the provisional national measure. -/
inductive NationalMeasure where
  /-- Reduce an existing maximum level to the new level. -/
  | reduce (newLevel : Nat)
  /-- Fix a maximum level for a substance not listed. -/
  | fix (level : Nat)
  /-- Prohibit the presence of the substance. -/
  | prohibit
  deriving DecidableEq, Repr

/-- Art. 7(1): the measure only tightens: a reduction must lower an existing level, a new level
is fixed only where Annex I has none. -/
def NationalMeasure.tightens (existing : Option Nat) : NationalMeasure → Bool
  | .reduce n => match existing with
    | some l => decide (n < l)
    | none => false
  | .fix _ => existing.isNone
  | .prohibit => true

/-- Art. 7(1), (2): facts about a national safeguard measure. -/
structure SafeguardFacts where
  /-- Grounds based on new information or a reassessment made since adoption. -/
  newInformation : Bool
  /-- The grounds demonstrate a danger to animal or human health or to the environment. -/
  demonstratesDanger : Bool
  /-- The other Member States and the Commission were informed immediately, with grounds. -/
  informedImmediately : Bool
  /-- The Commission has taken its decision under Art. 7(2). -/
  commissionDecided : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (2): whether a Member State may (still) apply the measure: new grounds showing a
danger, immediate information, a tightening measure, and no Commission decision yet. -/
def safeguardMayApply (f : SafeguardFacts) (existing : Option Nat) (m : NationalMeasure) :
    Bool :=
  f.newInformation && f.demonstratesDanger && f.informedImmediately && m.tightens existing &&
    !f.commissionDecided

/-- Art. 7(1): a "reduction" that raises or keeps the level is not a safeguard. -/
theorem safeguard_reduce_lowers (f : SafeguardFacts) (l n : Nat)
    (h : safeguardMayApply f (some l) (.reduce n) = true) : n < l := by
  simp only [safeguardMayApply, NationalMeasure.tightens, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 7(2), third subparagraph: the measure lapses once the Commission decides. -/
theorem safeguard_until_decision (f : SafeguardFacts) (e : Option Nat) (m : NationalMeasure)
    (h : f.commissionDecided = true) : safeguardMayApply f e m = false := by
  simp [safeguardMayApply, h]

/-! ## Art. 8(3): detoxification -/

/-- Art. 8(2), second indent, and Art. 8(3): a detoxified product may circulate only if the
process is acceptable and the product then conforms with Annex I. The acceptability criteria
are set by delegated act and are an input here. -/
def detoxifiedConforms (processAcceptable : Bool) (p : Product) (after : List Result) : Bool :=
  processAcceptable && annexICompliant p after

/-- Art. 8(3) with Art. 5: detoxification does not relax Annex I. -/
theorem detox_no_relaxation (b : Bool) (p : Product) (rs : List Result)
    (h : detoxifiedConforms b p rs = true) : annexICompliant p rs = true := by
  simp [detoxifiedConforms] at h
  exact h.2

/-! ## Arts. 9, 10 and 13 -/

/-- Art. 9: the legal basis of a national restriction on circulation concerning undesirable
substances. -/
inductive RestrictionBasis where
  /-- This Directive (Annex I levels, Art. 7 safeguard). -/
  | thisDirective
  /-- Directive 95/53/EC (official inspections). -/
  | dir95_53
  /-- Any other basis. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9: a product complying with the Directive may be restricted only under this Directive
or Directive 95/53/EC. -/
def restrictionAllowed (compliant : Bool) (b : RestrictionBasis) : Bool :=
  !compliant || b != .other

/-- Art. 9: no other national restriction on a compliant product. -/
theorem compliant_free_circulation : restrictionAllowed true .other = false := rfl

/-- Art. 10: consultation of the scientific committee is required for provisions that may
affect public or animal health or the environment. -/
def consultationRequired (affectsHealthOrEnvironment : Bool) : Bool := affectsHealthOrEnvironment

/-- Art. 13: a product made in the Union for export complies at least with the Directive, unless
re-export is authorised under the conditions of Art. 12 of Regulation (EC) No 178/2002. -/
def mayExport (compliant reExportAuthorisedUnderArt12 : Bool) : Bool :=
  compliant || reExportAuthorisedUnderArt12

/-- Art. 13(1): without a re-export authorisation the Directive applies to exports in full. -/
theorem export_needs_compliance : mayExport false false = false := rfl

/-! ## Non-vacuity -/

/-- Art. 3: a realistic compliant case: compound feed for dairy cows with 3 µg/kg aflatoxin
B1, 0,2 mg/kg lead and 0,5 ng TEQ/kg dioxins, sampled at 13 % moisture, may be used. -/
theorem nonvacuous :
    permitted ⟨true, true, true, true⟩ (.complete .dairyCattle false)
      [⟨.aflatoxinB1, 3, 1300⟩, ⟨.lead, 200, 1300⟩, ⟨.dioxins, 500, 1300⟩] .use = true := by
  decide

end EuLaw.Food.FeedUndesirable
