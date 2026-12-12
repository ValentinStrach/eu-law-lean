import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.FeedUndesirable
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Placing on the market and use of feed, Regulation (EC) No 767/2009

Regulation (EC) No 767/2009 of the European Parliament and of the Council of 13 July 2009 on
the placing on the market and use of feed, amending Regulation (EC) No 1831/2003 and repealing
Directives 79/373/EEC, 80/511/EEC, 82/471/EEC, 83/228/EEC, 93/74/EEC, 93/113/EC and 96/25/EC and
Decision 2004/217/EC (OJ L 229, 1.9.2009, p. 1), ELI <http://data.europa.eu/eli/reg/2009/767/oj>.

Version used: consolidated version 02009R0767-20181226, retrieved from CELLAR. CELLAR records
four amending acts, all earlier than that version and all included in it: Commission
Regulations (EU) No 568/2010 (Annex III, points 5, 6 and 8), No 939/2010 (Annex IV), 2017/2279
(Annexes II, IV, VI, VII and VIII) and 2018/1903 (corrections to Annexes IV, VI and VII). No
later amending act is recorded. CELLAR links no judgment of the Court of Justice to this act and
none is cited. Pending proposals were not checked against their text; none is modelled.

Reuse: feed is excluded from food by Art. 2(a) of Regulation 178/2002
(`GeneralFoodLaw.Exclusion.feed`); the feed business test reuses `GeneralFoodLaw.isFoodBusiness`
as `FeedHygiene` does; the traceability duty of Art. 5(1) for pet feed reuses
`GeneralFoodLaw.traceable` and `GeneralFoodLaw.chain_forward`; contaminated materials
(Art. 3(2)(p)) reuse `FeedUndesirable.withinLimit` (Directive 2002/32/EC); deadlines use
Regulation 1182/71 and the entry into force uses `OfficialJournal.entryIntoForce`.

## Checked figures and rules
* Art. 2(1), (3): feed for food-producing and non-food producing animals; water is outside the
  Regulation, but feed designed to be administered in water is inside.
* Art. 3(2)(c) to (k): food-producing animals, non-food producing animals (fur animals, pets,
  laboratory, zoo and circus animals); feed materials; compound feed is a mixture of at least
  two feed materials, complete if sufficient for a daily ration, complementary otherwise;
  mineral feed is complementary feed with at least 40 % crude ash.
* Art. 4(1) to (3): safe, no direct adverse effect on the environment or animal welfare; sound,
  genuine, unadulterated, fit for purpose, of merchantable quality; labelled according to the
  Regulation; Annex I complied with. Art. 4(1) and 4(2) apply Arts. 15 and 16 of Regulation
  178/2002 mutatis mutandis to feed for non-food producing animals.
* Art. 5(1): Arts. 18 and 20 of Regulation 178/2002 apply mutatis mutandis to feed for non-food
  producing animals. Art. 5(2), (3) and Art. 17(3): disclosure to the competent authority and,
  in an urgency, by it to the purchaser after balancing interests, if appropriate subject to a
  confidentiality clause.
* Art. 6 and Annex III, Chapter 1: the eight prohibited materials (Chapter 2, restricted
  materials, is empty).
* Art. 8(1): feed materials and complementary feed may not contain more than 100 times the
  maximum content fixed for complete feed, or five times for coccidiostats and histomonostats.
  Art. 8(2): only the 100 times level may be exceeded, and only for feed fulfilling a particular
  nutritional purpose of a listed intended use.
* Art. 9: dietetic feed only if its intended use is listed and it meets the essential nutritional
  characteristics. Art. 10(2) to (6): application by a person established in the Union or a
  Member State; EFSA consulted within three months of a valid application, opinion within six
  months of the request (extended while supplementary information is sought); decision within
  six months.
* Art. 11(1) to (3): not misleading; accompanying document for bulk; distance selling, with
  Arts. 15(b), (d), (e), 16(2)(c) and 17(1)(d) at the latest on delivery and the rest before
  the contract. Art. 12(2): the person responsible for the labelling.
* Art. 13(1) to (3): claims objective, verifiable, understandable, substantiated at placing on
  the market; unsubstantiated claims are misleading; optimisation of nutrition and support of
  physiological conditions allowed; no prevention, treatment or cure claims except authorised
  coccidiostats and histomonostats and nutritional imbalances without pathological symptoms; no
  particular nutritional purpose claim unless the listed requirements are met.
* Art. 15(a) to (g): the seven general particulars (approval number "if available"; moisture
  under Annex I, point 6). Art. 15(a) designations, including "compound feed" for pets other
  than cats and dogs. Art. 16(1), (2): feed materials. Art. 17(1), (2): compound feed, minimum
  storage life ("use before" a day for highly perishable feed, "best before" a month
  otherwise), composition in descending order by weight, emphasised feed materials with their
  percentage, quantitative information within plus or minus 15 %, categories for non-food
  producing animals except fur animals. Arts. 18 to 20: dietetic, pet food, non-compliant feed.
* Art. 21(1) to (7): written waiver by the purchaser; delivery to primary producers; whole grain
  mixes; compound feed of at most three feed materials; 20 kg sold in bulk to the final user;
  pet food multipacks up to 10 kg; particulars outside the label.
* Art. 23: sealed packaging, with the seven exceptions, (f) up to 50 kg.
* Art. 24: the Catalogue (particulars (a) to (e), first version by 21 March 2010, voluntary use,
  but a listed name only with all its provisions, notification of unlisted feed materials).
  Art. 25: the two Codes, voluntary, indication only with full compliance. Art. 26: development
  by the sectors, advisory procedure, regulatory procedure with scrutiny for impurities,
  botanical purity, moisture and compulsory declarations, conditions of Art. 26(4), publication
  of the Catalogue in the L series and of the Codes' references in the C series.
* Art. 32: transitional rules (stocks, Art. 8(2) products with a pending application, the Annex
  I, point 1 derogation until 1 September 2012). Art. 33: entry into force on the twentieth day
  after publication on 1 September 2009, application from 1 September 2010, Arts. 31 and 32 from
  entry into force.
* Annex I: impurities, botanical purity 95 % and 0.5 % per oil seed, iron at least 30 mg/kg at
  12 % moisture in milk replacer for calves up to 70 kg, binder at most 3 %, ash insoluble in
  HCl 2.2 % of dry matter with five exceptions if declared, moisture declaration above 5, 7, 10
  or 14 %.
* Annex II, points 2 and 4: dates as DD/MM/YY; instructions with maximum quantities.
* Annex IV, Part A: the tolerances for the 13 analytical constituents, energy value and protein
  value. Part B: tolerances for additives below the declared content (10 %, 100 units, 20 %,
  0.2 units, 40 %), the authorised minimum and maximum, three times above the declared content,
  and the maximum as upper value for micro-organisms.
* Annex V: compulsory declarations for the 18 categories of feed materials.
* Annexes VI and VII, Chapter II: analytical constituents of compound feed.
* Annex VIII: the labelling statements for contaminated materials and former foodstuffs.

## Assumptions
* "Safe" (Art. 4(1)(a)) and the qualitative requirements of Arts. 4(2)(a), 11(1), 13(1)(a) and
  14 are Boolean inputs; Art. 15 of Regulation 178/2002 is not modelled here.
* Art. 8(2) lifts only the 100 times level: the five times limit for coccidiostats and
  histomonostats is read as never lifted.
* Art. 10(5): when EFSA is consulted, the six months run from receipt of its opinion; the EFSA
  extension of Art. 10(4) equals the days of suspension and shifts the start of the period.
* Art. 13(2): optimisation and support claims remain subject to the conditions of Art. 13(1).
* Art. 15(f): the heading "additives" is required only when Annex VI or VII, Chapter I requires
  at least one additive to be listed.
* Annex IV, Part A: the table was read from a flattened text. "No limits are set" is read as the
  whole below-label column for moisture and for ash insoluble in HCl; band boundaries are read
  as "8 - 24" inclusive of both ends. The tolerances are continuous at every edge, so the choice
  of band at an edge does not matter (`continuity` below).
* Annex IV, Part B, point 2: a result below the authorised minimum is non-compliant whatever the
  tolerance; point 3: without an authorised maximum the excess may reach three times the
  tolerance; for micro-organisms with a maximum, the maximum is the only upper bound.
* Annex V: the flattened table lists no declaration after rows 2 (cereal grains), 4 (oil seeds,
  oil fruits), 6 (legume seeds) and 8 (tubers, roots); these rows are read as having no
  compulsory declaration rather than sharing the next row's.
* Annexes VI and VII, Chapter II: "Calcium ≥ 5 %", "Phosphorus ≥ 2 %" and "Magnesium ≥ 0,5 %"
  are read as declaration thresholds.
* Art. 17(2)(b): plus or minus 15 % is relative to the formulation value.

Not modelled: Arts. 1, 7, 27 to 31 (objective, guidelines, comitology, amendment of Regulation
1831/2003, repeals, penalties), Annex II, points 1, 3 and 5, Annex VI and VII, Chapter I in
detail, Annex IX.
-/

namespace EuLaw.Food.FeedMarketing

open EuLaw.Time EuLaw.Institutions

/-! ## Arts. 2 and 3: scope and definitions -/

/-- Art. 2(3): what is given to animals. -/
inductive Art2Object where
  /-- Water taken in directly by animals or intentionally incorporated into feed. -/
  | water
  /-- Feed designed to be administered in water. -/
  | feedForWater
  /-- Any other feed. -/
  | otherFeed
  deriving DecidableEq, Repr

/-- Art. 2(1), (3): the Regulation applies to feed, including feed administered in water, but
    not to water. -/
def inScope : Art2Object → Bool
  | .water => false
  | _ => true

/-- Art. 3(2)(c) to (f): the categories of animals. -/
inductive Animal where
  /-- (c) food-producing animal. -/
  | foodProducing
  /-- (e) fur animal. -/
  | furAnimal
  /-- (f) pet. -/
  | pet
  /-- (d) other non-food producing animals, such as laboratory, zoo or circus animals. -/
  | otherNonFood
  deriving DecidableEq, Repr

/-- Art. 3(2)(c), (d): whether an animal is food-producing. -/
def Animal.isFoodProducing : Animal → Bool
  | .foodProducing => true
  | _ => false

/-- Art. 3(2)(g) to (j): the types of feed. -/
inductive FeedType where
  /-- (g) feed material. -/
  | feedMaterial
  /-- (i) complete feed. -/
  | completeFeed
  /-- (j) complementary feed. -/
  | complementaryFeed
  deriving DecidableEq, Repr

/-- Art. 3(2)(g) to (k): the composition of a product offered as feed. Feed additives do not
    count as feed materials. Ash in hundredths of a percentage point. -/
structure Composition where
  /-- Number of feed materials it contains. -/
  feedMaterials : Nat
  /-- (i): sufficient for a daily ration by reason of its composition. -/
  sufficientForDailyRation : Bool
  /-- Crude ash, in hundredths of a percentage point. -/
  crudeAsh : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2)(g) to (j): a single feed material (with or without additives) is a feed material;
    a mixture of at least two is compound feed, complete if sufficient for a daily ration. -/
def classify (c : Composition) : FeedType :=
  if c.feedMaterials < 2 then .feedMaterial
  else if c.sufficientForDailyRation then .completeFeed
  else .complementaryFeed

/-- Art. 3(2)(k): mineral feed is complementary feed with at least 40 % crude ash. -/
def isMineralFeed (c : Composition) : Bool :=
  classify c == .complementaryFeed && decide (4000 ≤ c.crudeAsh)

/-- Art. 3(2)(h), (k): mineral feed is compound feed, never a feed material. -/
theorem mineral_is_compound (c : Composition) (h : isMineralFeed c = true) :
    2 ≤ c.feedMaterials := by
  unfold isMineralFeed classify at h
  by_cases h1 : c.feedMaterials < 2
  · simp [h1] at h
  · omega

/-- Art. 3(1)(a) with Art. 2(a) of Regulation 178/2002 (reused from `GeneralFoodLaw`): a product
    that is feed is never food, so it falls under this Regulation and not under food law. -/
theorem feed_not_food (s : GeneralFoodLaw.Substance) (h : s.exclusion = some .feed) :
    GeneralFoodLaw.isFood s = false :=
  GeneralFoodLaw.excluded_not_food s .feed h

/-- Art. 3(1)(a): a feed business, with the definition of Regulation 178/2002; the stage test is
    the one of `GeneralFoodLaw.isFoodBusiness` (as in `FeedHygiene`). -/
def isFeedBusiness (stages : List GeneralFoodLaw.Stage) : Bool :=
  GeneralFoodLaw.isFoodBusiness { stages := stages }

/-! ## Art. 4, Art. 6, Annexes I and III: safety and marketing requirements -/

/-- Annex III, Chapter 1: the prohibited materials (Chapter 2, restricted materials, lists
    none). -/
inductive ProhibitedMaterial where
  /-- Point 1: faeces, urine and separated digestive tract content. -/
  | faecesUrine
  /-- Point 2: hide treated with tanning substances. -/
  | tannedHide
  /-- Point 3: seeds and propagating material treated with plant protection products. -/
  | treatedSeeds
  /-- Point 4: wood treated with wood preservatives. -/
  | treatedWood
  /-- Point 5: waste from the treatment of waste water. -/
  | wasteWaterSludge
  /-- Point 6: solid urban waste, such as household waste. -/
  | solidUrbanWaste
  /-- Point 7: packaging from agri-food products. -/
  | packaging
  /-- Point 8: protein products from Candida yeasts cultivated on n-alkanes. -/
  | candidaOnAlkanes
  deriving DecidableEq, Repr

/-- Annex III, Chapter 1: the full list. -/
def prohibitedMaterials : List ProhibitedMaterial :=
  [.faecesUrine, .tannedHide, .treatedSeeds, .treatedWood, .wasteWaterSludge, .solidUrbanWaste,
    .packaging, .candidaOnAlkanes]

/-- Annex III, Chapter 1: eight prohibited materials. -/
theorem prohibitedMaterials_length : prohibitedMaterials.length = 8 := rfl

/-- Annex I, point 1: chemical impurities from manufacture and processing aids (in mg/kg) are not
    allowed unless the Catalogue fixes a maximum. -/
def impuritiesOk (content : Nat) (catalogueMax : Option Nat) : Bool :=
  match catalogueMax with
  | none => content == 0
  | some m => decide (content ≤ m)

/-- Annex I, point 2: botanical purity at least 95 % (or the Catalogue level), and residues of
    each other oil seed or oil fruit at most 0.5 %; all in hundredths of a percentage point. -/
def botanicalPurityOk (purity : Nat) (catalogueLevel : Option Nat) (oilSeedResidues : List Nat) :
    Bool :=
  decide (catalogueLevel.getD 9500 ≤ purity) && oilSeedResidues.all (fun r => decide (r ≤ 50))

/-- Annex I, point 3: iron in milk replacer for calves of at most 70 kg live weight: at least
    30 mg/kg of complete feed at 12 % moisture (`FeedUndesirable.referenceMoistureBp`). A
    sample with `moistureBp` moisture is normalised by cross multiplication. -/
def ironOk (calfKg ironMgPerKg moistureBp : Nat) : Bool :=
  if calfKg ≤ 70 then
    decide (30 * (10000 - moistureBp) ≤ ironMgPerKg * (10000 - FeedUndesirable.referenceMoistureBp))
  else true

/-- Annex I, point 4: a binding feed material is at most 3 % of the total weight (basis points
    of weight). -/
def binderOk (binderBp : Nat) : Bool := decide (binderBp ≤ 300)

/-- Annex I, point 5: the feed that may exceed 2.2 % ash insoluble in HCl if declared. -/
inductive AshException where
  /-- Feed materials. -/
  | feedMaterial
  /-- Compound feed containing authorised mineral binding agents. -/
  | mineralBinders
  /-- Mineral feed. -/
  | mineralFeed
  /-- Compound feed with more than 50 % rice or sugar beet by-products. -/
  | riceOrBeet
  /-- Compound feed for farmed fish with more than 15 % fish meal. -/
  | fishFeed
  deriving DecidableEq, Repr

/-- Annex I, point 5: ash insoluble in HCl at most 2.2 % of dry matter (hundredths of a
    percentage point), unless the feed falls under an exception and the level is declared. -/
def hclAshOk (ashDM : Nat) (exception : Option AshException) (declared : Bool) : Bool :=
  decide (ashDM ≤ 220) || (exception.isSome && declared)

/-- Annex I, point 6: the class of feed for the moisture declaration threshold. -/
inductive MoistureClass where
  /-- Mineral feed containing no organic substances: 5 %. -/
  | mineralInorganic
  /-- Milk replacer and compound feed with more than 40 % milk products: 7 %. -/
  | milkRich
  /-- Mineral feed containing organic substances: 10 %. -/
  | mineralOrganic
  /-- Other feed: 14 %. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I, point 6: the threshold above which moisture must be stated, in hundredths of a
    percentage point, unless Annex V or the Catalogue lays down another level. -/
def moistureThreshold (c : MoistureClass) (otherLevel : Option Nat := none) : Nat :=
  otherLevel.getD (match c with
    | .mineralInorganic => 500
    | .milkRich => 700
    | .mineralOrganic => 1000
    | .other => 1400)

/-- Art. 15(g) and Annex I, point 6: moisture must be stated only if it exceeds the threshold. -/
def moistureMustBeStated (c : MoistureClass) (moisture : Nat) (otherLevel : Option Nat := none) :
    Bool :=
  decide (moistureThreshold c otherLevel < moisture)

/-- Annex I, point 6: the thresholds increase from inorganic mineral feed to other feed. -/
theorem moistureThreshold_order :
    moistureThreshold .mineralInorganic < moistureThreshold .milkRich ∧
    moistureThreshold .milkRich < moistureThreshold .mineralOrganic ∧
    moistureThreshold .mineralOrganic < moistureThreshold .other := by decide

/-- Art. 4(1) to (3) and Art. 6(1): the facts about a feed offered for the market. -/
structure FeedFacts where
  /-- Art. 4(1)(a): safe (assessed under Art. 15 of Regulation 178/2002, applied mutatis
      mutandis to feed for non-food producing animals). -/
  safe : Bool
  /-- Art. 4(1)(b): a direct adverse effect on the environment or animal welfare. -/
  directAdverseEffect : Bool
  /-- Art. 4(2)(a): sound, genuine, unadulterated, fit for purpose, of merchantable quality. -/
  soundGenuine : Bool
  /-- Art. 4(2)(b): labelled, packaged and presented in accordance with the law. -/
  labellingCompliant : Bool
  /-- Art. 4(3): Annex I complied with (see the Annex I checks above). -/
  annexICompliant : Bool
  /-- Art. 6(1): the Annex III materials it contains or consists of. -/
  prohibited : List ProhibitedMaterial := []
  deriving DecidableEq, Repr

/-- Art. 4(1), (3) and Art. 6(1): the conditions for placing feed on the market and using it. -/
def mayBeUsed (f : FeedFacts) : Bool :=
  f.safe && !f.directAdverseEffect && f.annexICompliant && f.prohibited.isEmpty

/-- Art. 4(1) to (3) and Art. 6(1): the conditions for a feed business operator placing feed on
    the market (Art. 4(2) adds to Art. 4(1)). -/
def mayBePlaced (f : FeedFacts) : Bool :=
  mayBeUsed f && f.soundGenuine && f.labellingCompliant

/-- Art. 4(2): the operator's conditions are stricter than those of Art. 4(1). -/
theorem placed_implies_used (f : FeedFacts) (h : mayBePlaced f = true) : mayBeUsed f = true := by
  simp only [mayBePlaced, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 6(1): feed containing any Annex III material may not be placed on the market, however
    safe it otherwise is. -/
theorem prohibited_blocks (f : FeedFacts) (m : ProhibitedMaterial) (h : m ∈ f.prohibited) :
    mayBePlaced f = false := by
  have hne : f.prohibited.isEmpty = false := by
    cases hp : f.prohibited with
    | nil => rw [hp] at h; cases h
    | cons _ _ => rfl
  simp [mayBePlaced, mayBeUsed, hne]

/-- Art. 4(1)(b): a safe feed with a direct adverse effect on animal welfare is excluded. -/
theorem welfare_blocks (f : FeedFacts) (h : f.directAdverseEffect = true) :
    mayBeUsed f = false := by
  simp [mayBeUsed, h]

/-- Art. 3(2)(p) with Directive 2002/32/EC (reused from `FeedUndesirable`): contaminated material
    has an undesirable substance above the maximum level. -/
def isContaminated (b : FeedUndesirable.Basis) (measured moistureBp limit : Nat) : Bool :=
  !FeedUndesirable.withinLimit b measured moistureBp limit

/-- Art. 5(1) with Art. 18 of Regulation 178/2002 (reused from `GeneralFoodLaw`): the
    traceability duty applies to feed for every category of animal, mutatis mutandis to feed for
    non-food producing animals. -/
def traceabilityDutyApplies (_ : Animal) : Bool := true

/-- Art. 5(1) with Art. 18(3) of Regulation 178/2002 (`GeneralFoodLaw.chain_forward`): if every
    pet food business keeps one-step-forward records, a lot can be followed through the chain. -/
theorem petFood_chain_forward (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records)
    (h : GeneralFoodLaw.traceable log r) {l : Nat} {a b : GeneralFoodLaw.Operator}
    (hr : GeneralFoodLaw.Reaches log l a b) : GeneralFoodLaw.TracedForward r l a b :=
  GeneralFoodLaw.chain_forward log r h.2 hr

/-- Art. 5(3) and Art. 17(3): the competent authority may pass the information to the purchaser
    only in an urgency and after balancing the interests of manufacturers and purchasers. -/
def mayDiscloseToPurchaser (urgency balancingJustifies : Bool) : Bool :=
  urgency && balancingJustifies

/-! ## Art. 8: content of feed additives -/

/-- Art. 8(1): kinds of feed additive. -/
inductive AdditiveKind where
  /-- Coccidiostats and histomonostats. -/
  | coccidiostat
  /-- Any other feed additive with a fixed maximum content. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1): the multiple of the complete-feed maximum: 5 for coccidiostats and
    histomonostats, 100 otherwise. -/
def art8Multiple : AdditiveKind → Nat
  | .coccidiostat => 5
  | .other => 100

/-- Art. 8(1): the limit applies to feed materials and complementary feed. -/
def art8Applies : FeedType → Bool
  | .completeFeed => false
  | _ => true

/-- Art. 8(1): the ceiling for an additive whose maximum content in complete feed is
    `maxComplete` (mg/kg). -/
def art8Ceiling (k : AdditiveKind) (maxComplete : Nat) : Nat := art8Multiple k * maxComplete

/-- Art. 8(1), (2): whether the additive content (mg/kg) complies. Without a fixed maximum in
    complete feed there is no Art. 8 ceiling. The 100 times level (never the 5 times level) may
    be exceeded if the composition fulfils the particular nutritional purpose of a listed
    intended use (`pnpListed`). -/
def art8Compliant (t : FeedType) (k : AdditiveKind) (maxComplete : Option Nat) (content : Nat)
    (pnpListed : Bool) : Bool :=
  match maxComplete with
  | none => true
  | some m => !art8Applies t || decide (content ≤ art8Ceiling k m) ||
      (k == .other && pnpListed)

/-- Art. 8(1): the coccidiostat ceiling is never above the general ceiling. -/
theorem coccidiostat_stricter (m : Nat) : art8Ceiling .coccidiostat m ≤ art8Ceiling .other m := by
  simp only [art8Ceiling, art8Multiple]
  omega

/-- Art. 8(2): the dietetic derogation never lifts the five times limit for coccidiostats. -/
theorem derogation_not_for_coccidiostats (t : FeedType) (m c : Nat) (ht : art8Applies t = true)
    (hc : art8Ceiling .coccidiostat m < c) : art8Compliant t .coccidiostat (some m) c true = false := by
  simp only [art8Compliant, ht]
  have : decide (c ≤ art8Ceiling .coccidiostat m) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [this]

/-- Art. 8(2): the derogation does lift the 100 times level for other additives. -/
theorem derogation_for_others (t : FeedType) (m c : Nat) :
    art8Compliant t .other (some m) c true = true := by
  simp [art8Compliant]

/-- Art. 8(1): a lower content is never worse. -/
theorem art8_mono (t : FeedType) (k : AdditiveKind) (m : Option Nat) {c₁ c₂ : Nat}
    (h : c₁ ≤ c₂) (p : Bool) (hc : art8Compliant t k m c₂ p = true) :
    art8Compliant t k m c₁ p = true := by
  cases m with
  | none => rfl
  | some m =>
    simp only [art8Compliant, Bool.or_eq_true, decide_eq_true_eq] at hc ⊢
    rcases hc with (hc | hc) | hc
    · exact Or.inl (Or.inl hc)
    · exact Or.inl (Or.inr (Nat.le_trans h hc))
    · exact Or.inr hc

/-- Art. 8(1): complete feed is outside Art. 8 (it is bound by the authorising act directly). -/
theorem completeFeed_outside (k : AdditiveKind) (m : Option Nat) (c : Nat) (p : Bool) :
    art8Compliant .completeFeed k m c p = true := by
  cases m <;> simp [art8Compliant, art8Applies]

/-- Annex II, point 4: complementary feed and feed materials whose additives exceed the
    complete-feed maximum need instructions stating the maximum daily quantity. -/
def needsMaxQuantityInstructions (t : FeedType) (maxComplete content : Nat) : Bool :=
  art8Applies t && decide (maxComplete < content)

/-! ## Arts. 9 and 10: feed intended for particular nutritional purposes -/

/-- Art. 9: dietetic feed may be marketed as such only if its intended use is listed and it
    meets the essential nutritional characteristics set out in the list. -/
def mayBeMarketedAsDietetic (useListed meetsCharacteristics : Bool) : Bool :=
  useListed && meetsCharacteristics

/-- Art. 10(2): who may apply. -/
inductive Applicant where
  /-- A natural or legal person established in the Union. -/
  | personInUnion
  /-- A person established outside the Union. -/
  | personOutside
  /-- A Member State. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 10(2): a valid application comes from a person established in the Union or a Member
    State, with a dossier showing that the composition fulfils the purpose and has no adverse
    effects on animal or human health, the environment or animal welfare. -/
def validApplication (a : Applicant) (dossierPurpose dossierNoAdverse : Bool) : Bool :=
  a != .personOutside && dossierPurpose && dossierNoAdverse

open Reg1182_71 in
/-- Art. 10(4): the Commission seeks the EFSA opinion within three months of receipt of a valid
    application (day number, Regulation 1182/71). -/
def efsaRequestDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

open Reg1182_71 in
/-- Art. 10(4): EFSA gives its opinion within six months of receipt of the request, extended by
    the days during which supplementary information is sought. -/
def efsaOpinionDeadline (hol : List Date) (requestReceived : Date) (suspendedDays : Nat) : Nat :=
  periodEnd hol (requestReceived.addDays suspendedDays) (.months 6)

open Reg1182_71 in
/-- Art. 10(5), (6): the Commission decides within six months of receipt of a valid application
    or, if EFSA was consulted, of receipt of its opinion. -/
def decisionDeadline (hol : List Date) (validReceived : Date) (opinionReceived : Option Date) :
    Nat :=
  periodEnd hol (opinionReceived.getD validReceived) (.months 6)

open Reg1182_71 in
/-- Art. 10(5) with Art. 3(4) of Regulation 1182/71: the decision deadline is a working day. -/
theorem decisionDeadline_working (hol : List Date) (v : Date) (o : Option Date) :
    isWorkingDay hol (decisionDeadline hol v o) = true :=
  periodEnd_isWorking hol _ _

open Reg1182_71 in
/-- Art. 10(4), (5): a later opinion never brings the decision deadline forward. -/
theorem decisionDeadline_mono (hol : List Date) (v : Date) {o₁ o₂ : Date} (h1 : o₁.Valid)
    (h2 : o₂.Valid) (h : o₁ ≤ o₂) :
    decisionDeadline hol v (some o₁) ≤ decisionDeadline hol v (some o₂) :=
  periodEnd_mono h1 h2 h hol _

/-! ## Arts. 11 to 14: principles, responsibility, claims, presentation -/

/-- Art. 11(1)(a) to (c): the ways labelling and presentation may mislead. -/
structure Presentation where
  /-- (a) misleading as to intended use or characteristics. -/
  misleadsCharacteristics : Bool := false
  /-- (b) effects it does not possess, or special characteristics all similar feeds have. -/
  falseEffects : Bool := false
  /-- (c) misleading as to compliance with the Catalogue or the Codes. -/
  falseCatalogueCompliance : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1): labelling and presentation shall not mislead. -/
def notMisleading (p : Presentation) : Bool :=
  !p.misleadsCharacteristics && !p.falseEffects && !p.falseCatalogueCompliance

/-- Art. 12(2): the person responsible for the labelling is the operator who first places the
    feed on the market or, where applicable, the operator under whose name it is marketed. -/
def responsibleForLabelling (firstPlacer : GeneralFoodLaw.Operator)
    (marketedUnder : Option GeneralFoodLaw.Operator) : GeneralFoodLaw.Operator :=
  marketedUnder.getD firstPlacer

/-- Art. 13(1) to (3): the subject of a claim. -/
inductive ClaimSubject where
  /-- (1) presence or absence of a substance, a nutritional characteristic, a process or a
      function related to them. -/
  | general
  /-- (2) optimisation of the nutrition and support or protection of physiological
      conditions. -/
  | optimisation
  /-- (3)(a) preventing, treating or curing a disease. `authorisedCoccidiostat`: an authorised
      coccidiostat or histomonostat; `imbalanceNoSymptom`: a nutritional imbalance with no
      associated pathological symptom. -/
  | disease (authorisedCoccidiostat imbalanceNoSymptom : Bool)
  /-- (3)(b) a particular nutritional purpose; `meetsListedUse`: the requirements of the list of
      intended uses are met. -/
  | particularPurpose (meetsListedUse : Bool)
  deriving DecidableEq, Repr

/-- Art. 13(1): a claim and its support. -/
structure Claim where
  /-- What the claim is about. -/
  subject : ClaimSubject
  /-- (1)(a) objective, verifiable by the authorities and understandable by the user. -/
  objectiveVerifiableUnderstandable : Bool
  /-- (1)(b) scientific substantiation available when the feed is placed on the market. -/
  substantiated : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3): claims of a prohibited type. -/
def prohibitedClaimType : ClaimSubject → Bool
  | .disease c i => !c && !i
  | .particularPurpose m => !m
  | _ => false

/-- Art. 13(1) to (3): whether a claim is permitted. -/
def claimPermitted (c : Claim) : Bool :=
  c.objectiveVerifiableUnderstandable && c.substantiated && !prohibitedClaimType c.subject

/-- Art. 13(1)(b), last sentences: an insufficiently substantiated claim makes the labelling
    misleading under Art. 11. -/
def claimMisleading (c : Claim) : Bool := !c.substantiated

/-- Art. 13(3)(a): a cure claim for an ordinary feed is never permitted, however well
    substantiated. -/
theorem cure_claim_prohibited (o : Bool) :
    claimPermitted ⟨.disease false false, o, true⟩ = false := by
  simp [claimPermitted, prohibitedClaimType]

/-- Art. 13(3)(a): the exception for nutritional imbalances without pathological symptoms. -/
theorem imbalance_claim_permitted :
    claimPermitted ⟨.disease false true, true, true⟩ = true := rfl

/-- Art. 13(1)(b): a permitted claim is never misleading for want of substantiation. -/
theorem permitted_not_misleading (c : Claim) (h : claimPermitted c = true) :
    claimMisleading c = false := by
  simp only [claimPermitted, Bool.and_eq_true] at h
  simp [claimMisleading, h.1.2]

/-- Art. 14(1), (2): presentation of the mandatory particulars, as Boolean facts. -/
def presentationOk (prominent legible inOfficialLanguage notObscured : Bool) : Bool :=
  prominent && legible && inOfficialLanguage && notObscured

/-! ## Arts. 15 to 21: mandatory labelling -/

/-- Arts. 15 to 20: the mandatory labelling particulars. -/
inductive Particular where
  /-- Art. 15(a) type of feed. -/
  | type_
  /-- Art. 15(b) name and address of the operator responsible for labelling. -/
  | operatorName
  /-- Art. 15(c) establishment approval number. -/
  | approvalNumber
  /-- Art. 15(d) batch or lot reference. -/
  | batchRef
  /-- Art. 15(e) net quantity. -/
  | netQuantity
  /-- Art. 15(f) list of additives. -/
  | additivesList
  /-- Art. 15(g) moisture content. -/
  | moisture
  /-- Art. 16(1)(a) name of the feed material. -/
  | materialName
  /-- Art. 16(1)(b) compulsory declaration (Annex V). -/
  | compulsoryDeclaration
  /-- Art. 16(2)(a) species, where the additives are restricted. -/
  | materialSpecies
  /-- Art. 16(2)(b) instructions for use, where a maximum additive content is set. -/
  | materialInstructions
  /-- Art. 16(2)(c) minimum storage life, for non-technological additives. -/
  | materialStorageLife
  /-- Art. 17(1)(a) species or categories of animals. -/
  | species
  /-- Art. 17(1)(b) instructions for proper use. -/
  | useInstructions
  /-- Art. 17(1)(c) producer, where not the person responsible for the labelling. -/
  | producerId
  /-- Art. 17(1)(d) minimum storage life. -/
  | storageLife
  /-- Art. 17(1)(e) composition. -/
  | composition
  /-- Art. 17(1)(f) analytical constituents (Annex VI or VII, Chapter II). -/
  | analyticalConstituents
  /-- Art. 18(a) the qualifying expression "dietetic". -/
  | dietetic
  /-- Art. 18(b) the particulars of the list of intended uses. -/
  | intendedUseParticulars
  /-- Art. 18(c) advice of a nutrition expert or veterinarian. -/
  | expertAdvice
  /-- Art. 19 free telephone number or other means of communication. -/
  | petFoodContact
  /-- Art. 20 and Annex VIII statement. -/
  | nonComplianceStatement
  deriving DecidableEq, Repr

/-- Arts. 15 to 21: the facts that decide which particulars are mandatory. -/
structure LabelCase where
  /-- The type of feed. -/
  kind : FeedType
  /-- Art. 15(c): the person responsible has an approval number. -/
  approvalNumberAvailable : Bool := true
  /-- Art. 15(f): Annex VI or VII, Chapter I requires at least one additive to be listed. -/
  listedAdditives : Bool := false
  /-- Art. 15(g), Annex I, point 6: moisture exceeds the threshold. -/
  moistureAboveThreshold : Bool := false
  /-- Art. 16(2)(a): additives not authorised for all species or with species maxima. -/
  additivesRestricted : Bool := false
  /-- Art. 16(2)(b): a maximum content of the additives is set. -/
  additiveMaxSet : Bool := false
  /-- Art. 16(2)(c): additives other than technological additives. -/
  nonTechnologicalAdditives : Bool := false
  /-- Art. 17(1)(c): the producer is the person responsible for the labelling. -/
  producerIsLabeller : Bool := true
  /-- Art. 18: feed intended for particular nutritional purposes. -/
  dietetic : Bool := false
  /-- Art. 19: pet food. -/
  petFood : Bool := false
  /-- Art. 20: feed under Annex VIII. -/
  nonCompliant : Bool := false
  /-- Art. 21(1): the purchaser has stated in writing before the transaction that he does not
      require the information. -/
  purchaserWaiver : Bool := false
  /-- Art. 21(3): a feed material without additives (other than preservatives or silage
      additives) delivered by a primary producer to a feed user for use on his own holding. -/
  primaryProductionDelivery : Bool := false
  /-- Art. 21(4): a mix of whole plant grains, seeds and fruit. -/
  wholeGrainMix : Bool := false
  /-- Art. 21(5): compound feed of at most three feed materials clearly indicated in the
      description. -/
  fewMaterialsDescribed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15 to 20: the particulars that apply before any derogation. -/
def candidates (c : LabelCase) : List Particular :=
  [.type_, .operatorName] ++ (if c.approvalNumberAvailable then [.approvalNumber] else []) ++
  [.batchRef, .netQuantity] ++ (if c.listedAdditives then [.additivesList] else []) ++
  (if c.moistureAboveThreshold then [.moisture] else []) ++
  (if c.kind == .feedMaterial then
    [.materialName, .compulsoryDeclaration] ++
    (if c.additivesRestricted then [.materialSpecies] else []) ++
    (if c.additiveMaxSet then [.materialInstructions] else []) ++
    (if c.nonTechnologicalAdditives then [.materialStorageLife] else [])
  else
    [.species, .useInstructions] ++ (if c.producerIsLabeller then [] else [.producerId]) ++
    [.storageLife, .composition, .analyticalConstituents]) ++
  (if c.dietetic then [.dietetic, .intendedUseParticulars, .expertAdvice] else []) ++
  (if c.petFood then [.petFoodContact] else []) ++
  (if c.nonCompliant then [.nonComplianceStatement] else [])

/-- Art. 21(1), (3), (4), (5): the particulars a derogation dispenses with. -/
def waived (c : LabelCase) : Particular → Bool
  | .approvalNumber | .batchRef | .netQuantity | .moisture | .compulsoryDeclaration =>
      c.purchaserWaiver || (c.kind == .feedMaterial && c.primaryProductionDelivery)
  | .analyticalConstituents => c.wholeGrainMix
  | .species | .useInstructions => c.fewMaterialsDescribed
  | _ => false

/-- Arts. 15 to 21: the mandatory particulars. -/
def required (c : LabelCase) : List Particular :=
  (candidates c).filter (fun p => !waived c p)

/-- Arts. 15 to 21: a label (the particulars it gives) is complete. -/
def labelComplete (c : LabelCase) (shown : List Particular) : Bool :=
  (required c).all (fun p => shown.contains p)

/-- Art. 15(a), (b): the type of feed and the responsible operator are always required; no
    derogation of Art. 21 dispenses with them. -/
theorem type_and_operator_required (c : LabelCase) :
    Particular.type_ ∈ required c ∧ Particular.operatorName ∈ required c := by
  simp [required, candidates, waived]

/-- Art. 21(1): a written waiver by the purchaser never adds a particular. -/
theorem waiver_only_removes (c : LabelCase) (p : Particular)
    (h : p ∈ required { c with purchaserWaiver := true }) : p ∈ required c := by
  simp only [required, List.mem_filter] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  cases p <;> simp_all [waived]

/-- Art. 18(a): "dietetic" is required (and used) exclusively for feed intended for particular
    nutritional purposes. -/
theorem dietetic_exclusive (c : LabelCase) (h : c.dietetic = false) :
    Particular.dietetic ∉ required c := by
  simp only [required, List.mem_filter, candidates, h]
  by_cases hk : c.kind = .feedMaterial <;> simp [hk] <;> (try (intro h1; split at h1 <;> simp_all))

/-- Art. 15(a): the designations of the type of feed. -/
inductive Designation where
  | feedMaterial
  | completeFeed
  | complementaryFeed
  /-- May replace "complete feed". -/
  | completeMilkReplacer
  /-- May replace "complementary feed". -/
  | mineralFeed
  /-- May replace "complementary feed". -/
  | complementaryMilkReplacer
  /-- May replace "complete feed" or "complementary feed" for pets other than cats and dogs. -/
  | compoundFeed
  deriving DecidableEq, Repr

/-- Art. 15(a): whether a designation may be used for a feed of type `t`. -/
def designationAllowed (t : FeedType) (mineral milkReplacer petNotCatDog : Bool) :
    Designation → Bool
  | .feedMaterial => t == .feedMaterial
  | .completeFeed => t == .completeFeed
  | .complementaryFeed => t == .complementaryFeed
  | .completeMilkReplacer => t == .completeFeed && milkReplacer
  | .mineralFeed => t == .complementaryFeed && mineral
  | .complementaryMilkReplacer => t == .complementaryFeed && milkReplacer
  | .compoundFeed => t != .feedMaterial && petNotCatDog

/-- Art. 15(a): a feed material can only be designated "feed material". -/
theorem feedMaterial_designation (m r p : Bool) (d : Designation)
    (h : designationAllowed .feedMaterial m r p d = true) : d = .feedMaterial := by
  cases d <;> simp_all [designationAllowed]

/-- Art. 11(3): when particulars must reach a distance buyer. -/
inductive DistanceTiming where
  /-- On the material supporting the sale, or otherwise before the contract. -/
  | beforeContract
  /-- At the latest on delivery. -/
  | atDelivery
  deriving DecidableEq, Repr

/-- Art. 11(3): Arts. 15(b), (d), (e), 16(2)(c) and 17(1)(d) at the latest on delivery; every
    other particular before the conclusion of the contract. -/
def distanceTiming : Particular → DistanceTiming
  | .operatorName | .batchRef | .netQuantity | .materialStorageLife | .storageLife => .atDelivery
  | _ => .beforeContract

/-- Art. 21(2): particulars that may appear on the packaging outside the label (the label must
    say where). -/
def mayBeOutsideLabel : Particular → Bool
  | .approvalNumber | .batchRef | .netQuantity | .materialStorageLife | .producerId
  | .storageLife | .composition => true
  | _ => false

/-- Art. 21(7): on pet food packages of several containers with a combined weight up to 10 kg
    (in grams), these particulars may be given only on the outer packaging. -/
def petMultipackOuterOnly (combinedGrams : Nat) : Particular → Bool
  | .operatorName | .approvalNumber | .additivesList | .moisture | .useInstructions
  | .producerId | .composition | .analyticalConstituents => decide (combinedGrams ≤ 10000)
  | _ => false

/-- Art. 21(6): up to 20 kg (in grams) sold in bulk to the final user, the particulars may be
    shown by a notice at the point of sale. -/
def pointOfSaleNotice (grams : Nat) (bulkToFinalUser : Bool) : Bool :=
  bulkToFinalUser && decide (grams ≤ 20000)

/-- Art. 21(6): the particulars that must still reach the purchaser at the latest with the
    invoice. -/
def invoiceParticulars (t : FeedType) : List Particular :=
  if t == .feedMaterial then [.type_, .materialName, .compulsoryDeclaration]
  else [.type_, .species, .useInstructions]

/-- Art. 21(8): Member States may apply national rules to feed for animals kept for scientific
    or experimental purposes if the purpose is indicated on the label. -/
def nationalExperimentalRules (purposeOnLabel : Bool) : Bool := purposeOnLabel

/-- Art. 17(1)(d): the form of the minimum storage life. -/
inductive StorageLife where
  /-- "use before" a day. -/
  | useBefore (d : Date)
  /-- "best before" a month. -/
  | bestBefore (year month : Nat)
  deriving DecidableEq, Repr

/-- Art. 17(1)(d): "use before" with a day for feed highly perishable through degradation,
    "best before" with a month for other feed. -/
def storageLife (highlyPerishable : Bool) (expiry : Date) : StorageLife :=
  if highlyPerishable then .useBefore expiry else .bestBefore expiry.year expiry.month

/-- Annex II, point 2: two digits. -/
def pad2 (n : Nat) : String := if n < 10 then "0" ++ toString n else toString n

/-- Annex II, point 2: numeric dates as day, month and year, format "DD/MM/YY". -/
def fmtDate (d : Date) : String := pad2 d.day ++ "/" ++ pad2 d.month ++ "/" ++ pad2 (d.year % 100)

/-- Art. 17(1)(e): feed materials listed in descending order by weight (equal weights allowed). -/
def descending : List Nat → Bool
  | a :: b :: t => decide (b ≤ a) && descending (b :: t)
  | _ => true

/-- Art. 17(2)(a): a feed material emphasised in words, pictures or graphics needs its name and
    percentage by weight. -/
def emphasisOk (emphasised percentageGiven : Bool) : Bool := !emphasised || percentageGiven

/-- Art. 17(2)(b): quantitative information disclosed to the purchaser lies within plus or minus
    15 % of the formulation value. -/
def withinFormulationRange (formulation disclosed : Nat) : Bool :=
  decide (disclosed * 100 ≤ formulation * 115 ∧ formulation * 85 ≤ disclosed * 100)

/-- Art. 17(2)(b): the information is owed (on request) for food-producing animals when the
    percentages are not on the label. -/
def quantitativeInfoOwed (a : Animal) (percentagesOnLabel : Bool) : Bool :=
  a.isFoodProducing && !percentagesOnLabel

/-- Art. 17(2)(c): category names may replace feed material names for non-food producing animals
    other than fur animals. -/
def categoryNamesAllowed : Animal → Bool
  | .pet | .otherNonFood => true
  | _ => false

/-- Art. 17(2)(c): fur animals are non-food producing but excluded from category names. -/
theorem fur_no_categories : categoryNamesAllowed .furAnimal = false := rfl

/-! ## Annex V: compulsory declaration for feed materials (Art. 16(1)(b)) -/

/-- Annex V: the 18 categories of feed materials. -/
inductive MaterialCategory where
  | forages | cerealGrains | cerealProducts | oilSeeds | oilSeedProducts | legumeSeeds
  | legumeProducts | tubers | tuberProducts | sugarBeet | sugarCane | otherSeeds | otherPlants
  | milkProducts | landAnimal | fish | minerals | miscellaneous
  deriving DecidableEq, Repr

/-- Annex V: the items of a compulsory declaration. -/
inductive Declared where
  | crudeProtein | crudeFibre | crudeFat | starch | totalSugar | hclAsh | moisture | lactose
  | calcium | sodium | phosphorus | otherMinerals
  deriving DecidableEq, Repr

/-- Annex V: the analysis of a feed material, in hundredths of a percentage point; ash insoluble
    in HCl on dry matter. -/
structure MaterialAnalysis where
  crudeProtein : Nat := 0
  crudeFat : Nat := 0
  crudeFibre : Nat := 0
  starch : Nat := 0
  sugar : Nat := 0
  moisture : Nat := 0
  lactose : Nat := 0
  hclAshDM : Nat := 0
  deriving DecidableEq, Repr

/-- Annex V: an item declared only above a threshold. -/
def ifAbove (x threshold : Nat) (d : Declared) : List Declared :=
  if threshold < x then [d] else []

/-- Annex V: the compulsory declaration of a feed material of category `c`. -/
def annexV (c : MaterialCategory) (a : MaterialAnalysis) : List Declared :=
  match c with
  | .forages => ifAbove a.crudeProtein 1000 .crudeProtein ++ [.crudeFibre]
  | .cerealGrains | .oilSeeds | .legumeSeeds | .tubers => []
  | .cerealProducts => ifAbove a.starch 2000 .starch ++ ifAbove a.crudeProtein 1000 .crudeProtein ++
      ifAbove a.crudeFat 500 .crudeFat ++ [.crudeFibre]
  | .oilSeedProducts => ifAbove a.crudeProtein 1000 .crudeProtein ++
      ifAbove a.crudeFat 500 .crudeFat ++ [.crudeFibre]
  | .legumeProducts => ifAbove a.crudeProtein 1000 .crudeProtein ++ [.crudeFibre]
  | .tuberProducts => [.starch, .crudeFibre] ++ ifAbove a.hclAshDM 350 .hclAsh
  | .sugarBeet => ifAbove a.crudeFibre 1500 .crudeFibre ++ [.totalSugar] ++
      ifAbove a.hclAshDM 350 .hclAsh
  | .sugarCane => ifAbove a.crudeFibre 1500 .crudeFibre ++ [.totalSugar]
  | .otherSeeds => [.crudeProtein, .crudeFibre] ++ ifAbove a.crudeFat 1000 .crudeFat
  | .otherPlants => ifAbove a.crudeProtein 1000 .crudeProtein ++ [.crudeFibre]
  | .milkProducts => [.crudeProtein] ++ ifAbove a.moisture 500 .moisture ++
      ifAbove a.lactose 1000 .lactose
  | .landAnimal | .fish => ifAbove a.crudeProtein 1000 .crudeProtein ++
      ifAbove a.crudeFat 500 .crudeFat ++ ifAbove a.moisture 800 .moisture
  | .minerals => [.calcium, .sodium, .phosphorus, .otherMinerals]
  | .miscellaneous => ifAbove a.crudeProtein 1000 .crudeProtein ++ [.crudeFibre] ++
      ifAbove a.crudeFat 1000 .crudeFat ++ ifAbove a.starch 3000 .starch ++
      ifAbove a.sugar 1000 .totalSugar ++ ifAbove a.hclAshDM 350 .hclAsh

/-! ## Annexes VI and VII, Chapter II: analytical constituents of compound feed -/

/-- Annexes VI and VII, Chapter II: the target species that matter. -/
inductive Species where
  | pig | poultry | ruminant | cat | dog | furAnimal | otherSpecies
  deriving DecidableEq, Repr

/-- Annexes VI and VII, Chapter II: the kinds of compound feed. -/
inductive CompoundKind where
  | complete | mineral | otherComplementary
  deriving DecidableEq, Repr

/-- Annexes VI and VII, Chapter II: the analytical constituents. -/
inductive Analyte where
  | crudeProtein | crudeFibre | crudeFat | crudeAsh | calcium | sodium | phosphorus | lysine
  | methionine | magnesium
  deriving DecidableEq, Repr

/-- Annex VI, Chapter II: pigs and poultry. -/
def Species.pigOrPoultry : Species → Bool
  | .pig | .poultry => true
  | _ => false

/-- Annex VII, Chapter II: cats, dogs and fur animals. -/
def Species.catDogFur : Species → Bool
  | .cat | .dog | .furAnimal => true
  | _ => false

/-- Annex VI, Chapter II: the analytical constituents of compound feed for food-producing
    animals; calcium, phosphorus and magnesium in hundredths of a percentage point. -/
def constituentsFoodProducing (k : CompoundKind) (s : Species) (ca p mg : Nat) : List Analyte :=
  let aa : List Analyte := if s.pigOrPoultry then [.lysine, .methionine] else []
  match k with
  | .complete =>
      [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh, .calcium, .sodium, .phosphorus] ++ aa
  | .mineral => [.calcium, .sodium, .phosphorus] ++ aa ++
      (if s == .ruminant then [.magnesium] else [])
  | .otherComplementary => [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh] ++
      (if 500 ≤ ca then [.calcium] else []) ++ [.sodium] ++
      (if 200 ≤ p then [.phosphorus] else []) ++ aa ++
      (if s == .ruminant && decide (50 ≤ mg) then [.magnesium] else [])

/-- Annex VII, Chapter II: the analytical constituents of compound feed for non-food producing
    animals. -/
def constituentsNonFood (k : CompoundKind) (s : Species) : List Analyte :=
  match k with
  | .mineral => [.calcium, .sodium, .phosphorus]
  | _ => if s.catDogFur then [.crudeProtein, .crudeFibre, .crudeFat, .crudeAsh] else []

/-! ## Annex VIII: non-compliant feed (Art. 20) -/

/-- Annex VIII: the cases of feed not complying with safety and marketing requirements. -/
inductive NonCompliance where
  /-- Point 1: contaminated material to be detoxified in approved establishments. -/
  | detoxification
  /-- Point 2: contaminated material to be cleaned. -/
  | cleaning
  /-- Point 3: former foodstuffs to be processed. -/
  | formerFood
  deriving DecidableEq, Repr

/-- Annex VIII: the statement on the label; `x` is the undesirable substance or the process. -/
def annexVIIIStatement (x : String) : NonCompliance → String
  | .detoxification => "feed with excessive level(s) of " ++ x ++
      ", only to be used as feed after detoxification in approved establishments"
  | .cleaning => "feed with excessive level(s) of " ++ x ++
      ", only to be used as feed after adequate cleaning"
  | .formerFood => "former food, only to be used as feed material after " ++ x

/-! ## Art. 23: packaging -/

/-- Art. 23(2): the ways feed may be supplied. -/
inductive Supply where
  /-- (a) feed materials. -/
  | feedMaterial
  /-- (b) compound feed made only by mixing grain or whole fruit. -/
  | grainMix
  /-- (c) between producers of compound feed. -/
  | betweenProducers
  /-- (d) directly from the producer to the feed user. -/
  | producerToUser
  /-- (e) from producers to packaging firms. -/
  | toPackager
  /-- (f) compound feed for the final user taken directly from a sealed package (grams). -/
  | fromSealed (grams : Nat)
  /-- (g) blocks or licks. -/
  | blocksOrLicks
  /-- Any other compound feed supply. -/
  | otherCompound
  deriving DecidableEq, Repr

/-- Art. 23(1), (2): whether feed may be supplied in bulk or unsealed. -/
def mayBeUnsealed : Supply → Bool
  | .fromSealed g => decide (g ≤ 50000)
  | .otherCompound => false
  | _ => true

/-! ## Arts. 24 to 26: Catalogue and Codes -/

/-- Art. 24(1): the particulars of each Catalogue entry. -/
structure CatalogueEntry where
  /-- (a) name. -/
  name : String
  /-- (b) identification number. -/
  number : String
  /-- (c) description, with the manufacturing process if appropriate. -/
  description : String
  /-- (d) particulars replacing the compulsory declaration, if any. -/
  declaration : List Declared := []
  deriving DecidableEq, Repr

/-- Art. 24(2): the first Catalogue by 21 March 2010. -/
def catalogueDeadline : Date := ⟨2010, 3, 21⟩

/-- Art. 24(5): use of the Catalogue is voluntary, but a listed name may be used only if all
    relevant provisions of the Catalogue are complied with. -/
def catalogueNameOk (listed nameUsed compliesWithEntry : Bool) : Bool :=
  !(listed && nameUsed) || compliesWithEntry

/-- Art. 24(6): the first person placing an unlisted feed material on the market notifies it
    to the representatives of the European feed business sectors (the public register). -/
def mustNotifyRegister (listed firstPlacing : Bool) : Bool := !listed && firstPlacing

/-- Art. 25(4): use of a Code is voluntary, but it may be indicated only if all its relevant
    provisions are complied with. -/
def codeIndicationOk (indicated compliesWithCode : Bool) : Bool := !indicated || compliesWithCode

/-- Art. 25(1): the two Codes. -/
inductive Code where
  /-- For pet food. -/
  | petFood
  /-- For compound feed for food-producing animals (with a possible fur animal section). -/
  | foodProducing
  deriving DecidableEq, Repr

/-- Art. 26: the measures concerning the Catalogue and the Codes. -/
inductive Measure where
  /-- An amendment to the Catalogue setting the maximum of chemical impurities (Annex I,
      point 1). -/
  | catalogueImpurities
  /-- An amendment setting botanical purity (Annex I, point 2). -/
  | catalogueBotanicalPurity
  /-- An amendment setting moisture levels (Annex I, point 6). -/
  | catalogueMoisture
  /-- An amendment setting particulars replacing the compulsory declaration (Art. 16(1)(b)). -/
  | catalogueDeclaration
  /-- Any other amendment to the Catalogue. -/
  | catalogueOther
  /-- A Code or its amendment. -/
  | code
  deriving DecidableEq, Repr

/-- Art. 28: the committee procedures. -/
inductive Procedure where
  /-- Art. 28(2): advisory procedure. -/
  | advisory
  /-- Art. 28(4): regulatory procedure with scrutiny. -/
  | scrutiny
  deriving DecidableEq, Repr

/-- Art. 26(2), (3): the procedure for each measure. -/
def procedureFor : Measure → Procedure
  | .catalogueOther | .code => .advisory
  | _ => .scrutiny

/-- Art. 26(1), (4): a measure may be adopted only if developed by the sectors in consultation
    with users (a), in collaboration with the authorities (b), taking account of EFSA opinions
    and developments (c), applicable throughout the Union and suitable for the objectives. -/
def measureAdoptable (consulted collaborated tookAccount unionWide suitable : Bool) : Bool :=
  consulted && collaborated && tookAccount && unionWide && suitable

/-- Art. 26(5): the Official Journal series of publication. -/
def publicationSeries : Measure → OfficialJournal.Series
  | .code => .C
  | _ => .L

/-- Art. 26(3): Codes are never adopted under the regulatory procedure with scrutiny. -/
theorem code_advisory : procedureFor .code = .advisory := rfl

/-! ## Annex IV: permitted tolerances (Art. 11(5)) -/

/-- Annex IV: the direction of the deviation from the labelled value. -/
inductive Side where
  | below | above
  deriving DecidableEq, Repr

/-- Annex IV, Part A: the feed concerned (two rows of the table depend on it). -/
inductive AnimalGroup where
  | foodProducing | nonFood
  deriving DecidableEq, Repr

/-- Annex IV, Part A: the analytical constituents. -/
inductive Constituent where
  | crudeFat | crudeProtein | crudeAsh | crudeFibre | sugar | starch | calcium | magnesium
  | sodium | totalPhosphorus | ashInsolubleHCl | potassium | moisture
  deriving DecidableEq, Repr

/-- Annex IV, footnote (1): a tolerance is absolute (in the unit of the declared content,
    here hundredths of a percentage point) or relative (per mille of the declared content). -/
inductive Tol where
  /-- Absolute value to subtract or add. -/
  | absolute (n : Nat)
  /-- Relative value, per mille of the declared content. -/
  | relative (perMille : Nat)
  /-- "No limits are set". -/
  | noLimit
  deriving DecidableEq, Repr

/-- Annex IV: whether a deviation `dev` from the declared content `d` is allowed; relative
    tolerances are checked by cross multiplication, with no rounding. -/
def Tol.allows (t : Tol) (d dev : Nat) : Bool :=
  match t with
  | .absolute n => decide (dev ≤ n)
  | .relative r => decide (dev * 1000 ≤ d * r)
  | .noLimit => true

/-- Annex IV: the tolerance times 1000, for comparisons (0 for "no limits are set", which
    `Tol.allows` treats as unlimited). -/
def Tol.bound1000 (t : Tol) (d : Nat) : Nat :=
  match t with
  | .absolute n => n * 1000
  | .relative r => d * r
  | .noLimit => 0

/-- Annex IV, Part B, point 3: three times a tolerance. -/
def Tol.triple : Tol → Tol
  | .absolute n => .absolute (3 * n)
  | .relative r => .relative (3 * r)
  | .noLimit => .noLimit

/-- Annex IV, Part A: the three bands of a row: below `lo`, from `lo` to `hi`, above `hi`. -/
def band3 (d lo hi : Nat) (t₁ t₂ t₃ : Tol) : Tol :=
  if d < lo then t₁ else if d ≤ hi then t₂ else t₃

/-- Annex IV, Part A, moisture above the labelled value: 0.4 below 2 %, 20 % from 2 to under
    5 %, 1 from 5 to 12.5 %, 8 % above 12.5 %. -/
def moistureAbove (d : Nat) : Tol :=
  if d < 200 then .absolute 40 else if d < 500 then .relative 200
  else if d ≤ 1250 then .absolute 100 else .relative 80

/-- Annex IV, Part A, point 2: the tolerance for constituent `c` on side `s` at declared
    content `d` (hundredths of a percentage point). -/
def tolerance : Constituent → Side → AnimalGroup → Nat → Tol
  | .crudeFat, .below, .foodProducing, d => band3 d 800 2400 (.absolute 100) (.relative 125) (.absolute 300)
  | .crudeFat, .above, .foodProducing, d => band3 d 800 2400 (.absolute 200) (.relative 250) (.absolute 600)
  | .crudeFat, .below, .nonFood, d => band3 d 1600 2400 (.absolute 200) (.relative 125) (.absolute 300)
  | .crudeFat, .above, .nonFood, d => band3 d 1600 2400 (.absolute 400) (.relative 250) (.absolute 600)
  | .crudeProtein, _, .foodProducing, d => band3 d 800 2400 (.absolute 100) (.relative 125) (.absolute 300)
  | .crudeProtein, _, .nonFood, d => band3 d 1600 2400 (.absolute 200) (.relative 125) (.absolute 300)
  | .crudeAsh, .below, _, d => band3 d 800 3200 (.absolute 200) (.relative 250) (.absolute 800)
  | .crudeAsh, .above, _, d => band3 d 800 3200 (.absolute 100) (.relative 125) (.absolute 400)
  | .crudeFibre, _, _, d => band3 d 1000 2000 (.absolute 175) (.relative 175) (.absolute 350)
  | .sugar, .below, _, d => band3 d 1000 2000 (.absolute 175) (.relative 175) (.absolute 350)
  | .sugar, .above, _, d => band3 d 1000 2000 (.absolute 350) (.relative 350) (.absolute 700)
  | .starch, _, _, d => band3 d 1000 2000 (.absolute 350) (.relative 350) (.absolute 700)
  | .calcium, .below, _, d => band3 d 100 500 (.absolute 30) (.relative 300) (.absolute 150)
  | .calcium, .above, _, d => band3 d 100 500 (.absolute 60) (.relative 600) (.absolute 300)
  | .magnesium, .below, _, d => band3 d 100 500 (.absolute 30) (.relative 300) (.absolute 150)
  | .magnesium, .above, _, d => band3 d 100 500 (.absolute 60) (.relative 600) (.absolute 300)
  | .sodium, .below, _, d => band3 d 100 500 (.absolute 30) (.relative 300) (.absolute 150)
  | .sodium, .above, _, d => band3 d 100 500 (.absolute 60) (.relative 600) (.absolute 300)
  | .totalPhosphorus, _, _, d => band3 d 100 500 (.absolute 30) (.relative 300) (.absolute 150)
  | .ashInsolubleHCl, .below, _, _ => .noLimit
  | .ashInsolubleHCl, .above, _, d => band3 d 100 500 (.absolute 30) (.relative 300) (.absolute 150)
  | .potassium, .below, _, d => band3 d 100 500 (.absolute 20) (.relative 200) (.absolute 100)
  | .potassium, .above, _, d => band3 d 100 500 (.absolute 40) (.relative 400) (.absolute 200)
  | .moisture, .below, _, _ => .noLimit
  | .moisture, .above, _, d => moistureAbove d

/-- Annex IV, Part A, point 2: whether the analysed value complies with the labelled value. -/
def withinTolerance (c : Constituent) (g : AnimalGroup) (declared analysed : Nat) : Bool :=
  if analysed < declared then (tolerance c .below g declared).allows declared (declared - analysed)
  else (tolerance c .above g declared).allows declared (analysed - declared)

/-- Annex IV, Part A: the energy value and protein value. -/
inductive ValueKind where
  | energy | protein
  deriving DecidableEq, Repr

/-- Annex IV, Part A, footnote (2): the tolerance for energy value (5 % below, 10 % above) and
    protein value (10 % below, 20 % above), unless a tolerance is laid down by an EU, national
    or CEN method. -/
def valueTolerance (v : ValueKind) (s : Side) (methodTolerance : Option Tol := none) : Tol :=
  methodTolerance.getD (match v, s with
    | .energy, .below => .relative 50
    | .energy, .above => .relative 100
    | .protein, .below => .relative 100
    | .protein, .above => .relative 200)

/-- Helper for Annex IV: a tolerance always allows no deviation. -/
theorem Tol.allows_zero (t : Tol) (d : Nat) : t.allows d 0 = true := by
  cases t <;> simp [Tol.allows]

/-- Annex IV: the labelled value itself always complies. -/
theorem withinTolerance_self (c : Constituent) (g : AnimalGroup) (d : Nat) :
    withinTolerance c g d d = true := by
  simp [withinTolerance, Tol.allows_zero]

/-- Helper for Annex IV: a three-band row with absolute, relative, absolute tolerances that
    agree at both edges is non-decreasing in the declared content. -/
theorem band3_mono {lo hi a r b d₁ d₂ : Nat} (hlh : lo ≤ hi) (hlo : a * 1000 = lo * r)
    (hhi : hi * r = b * 1000) (hd : d₁ ≤ d₂) :
    (band3 d₁ lo hi (.absolute a) (.relative r) (.absolute b)).bound1000 d₁ ≤
      (band3 d₂ lo hi (.absolute a) (.relative r) (.absolute b)).bound1000 d₂ := by
  have m1 : d₁ * r ≤ d₂ * r := Nat.mul_le_mul_right r hd
  have m2 : lo * r ≤ hi * r := Nat.mul_le_mul_right r hlh
  unfold band3
  repeat' split
  all_goals simp only [Tol.bound1000]
  all_goals first
    | omega
    | (have := Nat.mul_le_mul_right r (show lo ≤ d₂ by omega); omega)
    | (have := Nat.mul_le_mul_right r (show d₁ ≤ hi by omega); omega)

/-- Helper for Annex IV: the moisture row is non-decreasing in the declared content. -/
theorem moistureAbove_mono {d₁ d₂ : Nat} (hd : d₁ ≤ d₂) :
    (moistureAbove d₁).bound1000 d₁ ≤ (moistureAbove d₂).bound1000 d₂ := by
  unfold moistureAbove
  repeat' split
  all_goals simp only [Tol.bound1000]
  all_goals omega

/-- Annex IV, Part A: the permitted deviation never shrinks as the declared content rises (the
    tolerances are continuous at every band edge). -/
theorem tolerance_mono (c : Constituent) (s : Side) (g : AnimalGroup) {d₁ d₂ : Nat}
    (hd : d₁ ≤ d₂) : (tolerance c s g d₁).bound1000 d₁ ≤ (tolerance c s g d₂).bound1000 d₂ := by
  cases c <;> cases s <;> cases g <;> simp only [tolerance] <;>
    first
    | exact band3_mono (by decide) (by decide) (by decide) hd
    | exact moistureAbove_mono hd
    | exact Nat.le_refl _

/-- Annex IV, Part A: continuity at band edges, for example crude fat: 12.5 % of 8 % is 1
    point and 12.5 % of 24 % is 3 points, so the absolute and relative tolerances agree. -/
theorem continuity :
    (Tol.relative 125).bound1000 800 = (Tol.absolute 100).bound1000 800 ∧
    (Tol.relative 125).bound1000 2400 = (Tol.absolute 300).bound1000 2400 ∧
    (Tol.relative 200).bound1000 500 = (Tol.absolute 100).bound1000 500 ∧
    (Tol.relative 80).bound1000 1250 = (Tol.absolute 100).bound1000 1250 := by decide

/-- Annex IV, Part A: the tolerances are not symmetric: 1.5 points too much fat on a 4 % label
    is tolerated, 1.5 points too little is not. -/
theorem fat_asymmetric :
    withinTolerance .crudeFat .foodProducing 400 550 = true ∧
    withinTolerance .crudeFat .foodProducing 400 250 = false := by decide

/-! ### Annex IV, Part B: feed additives -/

/-- Annex IV, Part B, point 1: the tolerance below the declared content, in thousandths of a
    unit (1 unit is 1 mg, 1 000 IU, 10^9 CFU or 100 enzyme activity units per kg): 10 % from
    1 000 units, 100 units from 500, 20 % from 1 unit, 0.2 units from 0.5 units, 40 % below. -/
def additiveTolerance (d : Nat) : Tol :=
  if 1000000 ≤ d then .relative 100
  else if 500000 ≤ d then .absolute 100000
  else if 1000 ≤ d then .relative 200
  else if 500 ≤ d then .absolute 200
  else .relative 400

/-- Annex IV, Part B, point 1: the tolerance never shrinks as the declared content rises. -/
theorem additiveTolerance_mono {d₁ d₂ : Nat} (hd : d₁ ≤ d₂) :
    (additiveTolerance d₁).bound1000 d₁ ≤ (additiveTolerance d₂).bound1000 d₂ := by
  unfold additiveTolerance
  repeat' split
  all_goals simp only [Tol.bound1000]
  all_goals omega

/-- Annex IV, Part B: an additive check, contents in thousandths of a unit per kg. -/
structure AdditiveCheck where
  /-- The declared content. -/
  declared : Nat
  /-- The analysed content. -/
  analysed : Nat
  /-- Point 2: minimum content in the authorising act. -/
  authMin : Option Nat := none
  /-- Points 2 and 3: maximum content in the authorising act. -/
  authMax : Option Nat := none
  /-- Point 3: a micro-organism. -/
  microorganism : Bool := false
  deriving DecidableEq, Repr

/-- Annex IV, Part B, points 1 to 3: whether the analysed content complies. -/
def additiveCompliant (a : AdditiveCheck) : Bool :=
  if a.analysed < a.declared then
    (additiveTolerance a.declared).allows a.declared (a.declared - a.analysed) &&
      (match a.authMin with | none => true | some m => decide (m ≤ a.analysed))
  else
    match a.authMax with
    | none => (additiveTolerance a.declared).triple.allows a.declared (a.analysed - a.declared)
    | some m =>
      if a.microorganism then decide (a.analysed ≤ m)
      else (additiveTolerance a.declared).triple.allows a.declared (a.analysed - a.declared) &&
        decide (a.analysed ≤ m)

/-- Helper for Annex IV, Part B, point 3: tripling a tolerance triples the deviation. -/
theorem Tol.triple_bound1000 (t : Tol) (d : Nat) : t.triple.bound1000 d = 3 * t.bound1000 d := by
  cases t with
  | absolute n => simp only [Tol.triple, Tol.bound1000, Nat.mul_assoc]
  | relative r => simp only [Tol.triple, Tol.bound1000]; exact Nat.mul_left_comm d 3 r
  | noLimit => rfl

/-- Annex IV, Part B, point 3: the upward deviation allowed is three times the downward one. -/
theorem triple_bound (d : Nat) :
    (additiveTolerance d).triple.bound1000 d = 3 * (additiveTolerance d).bound1000 d :=
  Tol.triple_bound1000 _ d

/-- Annex IV, Part B, points 2, 3: exceeding the authorised maximum is never tolerated. -/
theorem above_max_noncompliant (a : AdditiveCheck) (m : Nat) (hm : a.authMax = some m)
    (h : m < a.analysed) (hd : a.declared ≤ a.analysed) : additiveCompliant a = false := by
  have h1 : ¬ a.analysed < a.declared := by omega
  have h2 : decide (a.analysed ≤ m) = false := by simp; omega
  simp only [additiveCompliant, h1, hm, ↓reduceIte, h2, Bool.and_false]
  split <;> rfl

/-! ## Arts. 32 and 33: dates -/

/-- Art. 33 with the OJ reference: published in OJ L 229 of 1 September 2009. -/
def published : Date := ⟨2009, 9, 1⟩

/-- Art. 33, first paragraph: entry into force on the twentieth day following publication
    (`OfficialJournal.entryIntoForce`). -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published none

/-- Art. 33, second paragraph: application from 1 September 2010. -/
def application : Date := ⟨2010, 9, 1⟩

/-- Art. 33, third paragraph: Arts. 31 and 32 apply from entry into force; the others from
    1 September 2010. -/
def articleApplies (art : Nat) (d : Date) : Bool :=
  if art = 31 ∨ art = 32 then decide (entryIntoForce ≤ d) else decide (application ≤ d)

/-- Art. 30 and Art. 31: repeal and notification of penalties on 1 September 2010. -/
def repealDate : Date := ⟨2010, 9, 1⟩

/-- Art. 32(3): the derogation from Annex I, point 1 ends on 1 September 2012. -/
def impurityDerogationEnd : Date := ⟨2012, 9, 1⟩

/-- Art. 32(1): feed placed on the market or labelled under the repealed Directives before
    1 September 2010 may stay on the market until stocks are exhausted. -/
def oldStockMayStay (labelledUnderOldRules : Bool) (labelled : Date) : Bool :=
  labelledUnderOldRules && decide (labelled < application)

/-- Art. 32(2): Art. 8(2) feed lawfully marketed before 1 September 2010 may stay until the
    decision on an application submitted before that date. -/
def pendingDieteticMayStay (marketed applied : Date) (decided : Bool) : Bool :=
  decide (marketed < application) && decide (applied < application) && !decided

/-- Art. 32(3): feed materials may be placed on the market under the old impurity conditions
    until the Catalogue maximum is fixed, but not on or after 1 September 2012. -/
def impurityDerogation (d : Date) (maxFixed meetsOldConditions : Bool) : Bool :=
  !maxFixed && meetsOldConditions && decide (d < impurityDerogationEnd)

end EuLaw.Food.FeedMarketing
