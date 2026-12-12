import EuLawLean.Food.FoodInformation
import EuLawLean.Institutions.OfficialJournal

/-!
# Origin of the primary ingredient of a food (Implementing Regulation (EU) 2018/775)

Source: [consolidation of 9 June 2019](https://eur-lex.europa.eu/eli/reg_impl/2018/775/2019-06-09/eng).
CELLAR, checked 12 December 2026, records Implementing Regulation 2019/802 correcting the
Greek text of Art. 1. It records no later amendment. The underlying rules are
[Regulation 1169/2011, Arts. 2, 9, 13 and 26](https://eur-lex.europa.eu/eli/reg/2011/1169/2025-04-01/eng).
[Commission Notice 2020/C 32/01](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52020XC0131%2801%29)
is interpretative guidance. Its questions 2.4.6, 3.2 and 4.1 to 5.3 inform the readings below.

The check concerns a marketed unit and one claimed geographical origin of the final food,
including every separate appearance of that claim. Evaluate distinct claimed origins separately.
The input includes every candidate primary ingredient and every ingredient named in an origin
statement, identified by a unique key across the label, and the disclosures accompanying each
appearance. A single declaration may cover several ingredients and is associated with each
ingredient it actually identifies. Origins and the meaning of signs or wording for consumers
are established facts. The mandatory disclosure
and the accuracy of all recorded ingredient-origin statements are assessed separately. Accuracy
is one aspect of [Regulation 1169/2011, Arts. 7(1)(a) and 36(2)](https://eur-lex.europa.eu/eli/reg/2011/1169/2025-04-01/eng).
The full assessment of whether information is misleading, ambiguous or confusing also depends
on its overall presentation. Customs origin, protection of intellectual property, supply-chain
evidence and other food information duties are outside this module. Applicable sectoral
exclusions are assessed separately, e.g. [Regulation 2019/787, Art. 14(2), on spirit drinks](https://eur-lex.europa.eu/eli/reg/2019/787/oj/eng).
-/

namespace EuLaw.Food.PrimaryIngredientOrigin

open EuLaw.Time (Date)

/-- Art. 4: third day following publication in OJ L 131 of 29 May 2018. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2018, 5, 29⟩ (some (.nthDayFollowing 3))

/-- Art. 4: the harmonised labelling rules apply from 1 April 2020. -/
def applicationDate : Date := ⟨2020, 4, 1⟩

/-- Art. 4: a unit may still belong to stocks of food already marketed or labelled before
    application. A replenishment cannot rely on the dates of the earlier stock. -/
structure Stock where
  firstMarketedOn : Date
  labelledOn : Date
  fromRemainingEarlierStock : Bool := true
  deriving Repr

/-- Art. 4: either earlier event suffices for sell-through while those stocks last. -/
def rulesApplyOn (sale : Date) (s : Stock) : Bool :=
  decide (applicationDate ≤ sale) &&
    !(s.fromRemainingEarlierStock &&
      decide (s.firstMarketedOn < applicationDate ∨ s.labelledOn < applicationDate))

/-- Art. 1(1), (2): classify the particular indication, independently of other marks on the
    package. An ordinary unregistered brand that gives the origin is an ordinary indication.
    Protected GI is the Art. 1(2) exemption pending specific rules. The listed schemes are
    Regulations 1151/2012, 1308/2013, 110/2008 and 251/2014 and international agreements.
    Whether a particular name is protected, including under successor legislation, is supplied.
    A geographic term in a customary or generic name depends on its common meaning. -/
inductive OriginSign where
  | ordinaryOrigin | customaryOrGeneric (understoodAsOrigin : Bool)
  | protectedGI | registeredOriginMark | doesNotGiveFoodOrigin
  deriving DecidableEq, Repr

/-- Art. 1: the exemption attaches to the specific sign. -/
def OriginSign.inScope : OriginSign → Bool
  | .ordinaryOrigin => true
  | .customaryOrGeneric understood => understood
  | _ => false

/-- Art. 2 with Regulation 1169/2011 Art. 2(2)(q): use the ingredient's amount and the
    food's total in the same units. The qualitative test concerns a quantitative ingredient
    declaration (QUID) normally required for this type, assessed separately from whether the
    particular label carries one. The candidate can itself be a compound ingredient. -/
structure Ingredient where
  key : String
  amount : Nat
  associatedWithFoodName : Bool := false
  normallyRequiresQUID : Bool := false
  originDiffers : Bool
  deriving Repr

/-- Art. 2 with Regulation 1169/2011 Art. 2(2)(q): strict majority or the qualitative limb. -/
def Ingredient.isPrimary (i : Ingredient) (total : Nat) : Bool :=
  decide (total < 2 * i.amount) || (i.associatedWithFoodName && i.normallyRequiresQUID)

/-- Art. 2(a)(i): the three expressions at Union level. -/
inductive UnionArea where
  | eu | nonEU | euAndNonEU
  deriving DecidableEq, Repr

/-- Art. 2(a)(i) to (vi): geographical level of the mandatory text for one ingredient.
    Country names may identify Member States, third countries or both. The transnational
    area under (ii) is one within several Member States or within third countries.
    Mixed levels concern the mandatory designation itself. Additional truthful voluntary
    details can supplement it (Commission Notice, questions 4.1 and 4.2). -/
inductive AreaDesignation where
  | union (area : UnionArea)
  | transnational (definedByInternationalLaw understoodByAverageConsumer : Bool)
  | faoFishingArea
  | seaOrFreshwaterBody (definedByInternationalLaw understoodByAverageConsumer : Bool)
  | countries (numberOfNamedCountries : Nat)
  | areaWithinOneCountry (understoodByAverageConsumer : Bool)
  | specificUnionRules (conformsToApplicableIngredientRules : Bool)
  | mixedLevels | other
  deriving DecidableEq, Repr

/-- Art. 2(a): a subnational region must be understood by normally informed average
    consumers. International legal definition is an alternative for (ii) and (iii). -/
def AreaDesignation.permitted : AreaDesignation → Bool
  | .union _ | .faoFishingArea => true
  | .transnational defined understood | .seaOrFreshwaterBody defined understood => defined || understood
  | .countries n => decide (0 < n)
  | .areaWithinOneCountry understood => understood
  | .specificUnionRules conforms => conforms
  | .mixedLevels | .other => false

/-- Art. 2(a), (b): the information is either a truthful geographical designation or a
    statement asserting that the ingredient comes from elsewhere. For that statement the
    Boolean records whether the wording identifies the ingredient and the claimed food origin
    with the prescribed or equivalent meaning. The underlying difference is a separate fact. -/
inductive Disclosure where
  | geographical (area : AreaDesignation) (accurateForIngredient : Bool)
  | differentOrigin (conveysDifferenceForThisIngredientAndFoodOrigin : Bool)
  deriving Repr

/-- Art. 2: assess the proposed statement for the ingredient it describes. -/
def Disclosure.sufficient (i : Ingredient) : Disclosure → Bool
  | .geographical area accurate => area.permitted && accurate
  | .differentOrigin equivalent => i.originDiffers && equivalent

/-- Art. 3(2), (3): x-height is measured in hundredths of a millimetre when words give
    the food's origin, including words accompanying a flag. A purely pictorial indication
    has no reference x-height. -/
inductive FoodOriginDisplay where
  | words (xHeight : Nat) | nonScriptural
  deriving Repr

/-- Art. 3(1) to (3): both forms need the absolute minimum. The relative minimum for words
    is compared by exact cross multiplication. Commission Notice question 5.3 reads Art. 3(1)
    with Regulation 1169/2011 Art. 13(2) and (3), including the smaller minimum for a largest
    surface strictly below 80 cm². The surface argument is in mm². -/
def heightOK (surface printed : Nat) (display : FoodOriginDisplay) : Bool :=
  FoodInformation.legible surface printed && match display with
  | .words foodHeight => decide (3 * foodHeight ≤ 4 * printed)
  | .nonScriptural => true

/-- Arts. 2 and 3: one piece of primary-ingredient information accompanying a given occurrence
    of the food origin, including any associated voluntary origin details. A word-like abbreviation must be intelligible without misleading local
    consumers. A symbol alone does not supply the ingredient origin (Notice, question 5.1).
    "Same field" means readable from a single viewing point (Regulation 1169/2011 Art. 2(2)(k)). -/
structure PrintedDisclosure where
  ingredientKey : String
  content : Disclosure
  expressedInWords : Bool := true
  sameField : Bool
  xHeight : Nat
  deriving Repr

/-- Arts. 1 to 3: each occurrence is paired with the information accompanying it. A food can
    also carry other statements or symbols outside the implementing Regulation. -/
structure Occurrence where
  sign : OriginSign
  display : FoodOriginDisplay
  disclosures : List PrintedDisclosure := []
  deriving Repr

/-- Arts. 2 and 3: content and presentation must both hold for the same disclosure. -/
def Occurrence.informs (o : Occurrence) (surface : Nat) (i : Ingredient) : Bool :=
  o.disclosures.any fun d =>
    d.ingredientKey == i.key && d.content.sufficient i && d.expressedInWords &&
      d.sameField && heightOK surface d.xHeight o.display

/-- Arts. 1 to 4: facts for the indicated origin. Supply a positive total and comparable
    ingredient amounts. The sectoral input records whether Art. 26(3) applies to the product
    under the applicable food legislation before considering the individual indications. -/
structure Label where
  sectorWithinScope : Bool := true
  stock : Stock
  largestSurface : Nat
  totalAmount : Nat
  ingredients : List Ingredient
  occurrences : List Occurrence
  deriving Repr

/-- Arts. 1 to 4: where a primary origin differs, each qualifying occurrence must inform the
    consumer about each primary ingredient, following Commission Notice questions 3.2 and 5.2.
    This checks for the presence of a sufficient disclosure. If no primary origin differs,
    there is no disclosure obligation under these rules. Other statements can still be false. -/
def Label.meetsDisclosureDuty (label : Label) (sale : Date) : Bool :=
  let primary := label.ingredients.filter (fun i => i.isPrimary label.totalAmount)
  if label.sectorWithinScope && rulesApplyOn sale label.stock && primary.any (·.originDiffers) then
    label.occurrences.all fun o =>
      !o.sign.inScope || primary.all (o.informs label.largestSurface)
  else true

/-- Regulation 1169/2011 Arts. 7(1)(a) and 36(2), Commission Notice question 4.1: assess
    the truth of every recorded assertion about ingredient origin, including voluntary details.
    A geographical detail can be accurate at a level unsuitable for the mandatory designation.
    A statement asserting a difference requires the named ingredient to come from elsewhere.
    The input supplies each named ingredient. This test concerns factual accuracy only. -/
def Label.allIngredientOriginsAccurate (label : Label) : Bool :=
  label.occurrences.all fun o => o.disclosures.all fun d =>
    match d.content with
    | .geographical _ accurate => accurate
    | .differentOrigin _ => label.ingredients.any fun i => i.key == d.ingredientKey && i.originDiffers

/-- Arts. 1 and 2: the implementing rules impose no primary-ingredient declaration when
    the label gives no origin for the final food. Other origin obligations are independent. -/
theorem no_food_origin_indication (label : Label) (sale : Date) :
    ({label with occurrences := []}).meetsDisclosureDuty sale = true := by
  simp [Label.meetsDisclosureDuty]

/-- Art. 2: an exact half alone cannot make an ingredient a primary ingredient. -/
theorem equal_half_needs_qualitative_test (i : Ingredient) :
    i.isPrimary (2 * i.amount) = (i.associatedWithFoodName && i.normallyRequiresQUID) := by
  simp [Ingredient.isPrimary]

/-- Art. 3: for an origin given in words, both independent size constraints are necessary
    and sufficient. No rounding down of the three-quarter threshold is possible. -/
theorem words_height_iff (surface printed food : Nat) :
    heightOK surface printed (.words food) = true ↔
    FoodInformation.minXHeight surface ≤ printed ∧ 3 * food ≤ 4 * printed := by
  simp [heightOK, FoodInformation.legible]

/-- Art. 3(3): the height of a purely pictorial food-origin sign does not set a relative floor. -/
theorem symbol_height_iff (surface printed : Nat) :
    heightOK surface printed .nonScriptural = true ↔ FoodInformation.minXHeight surface ≤ printed := by
  simp [heightOK, FoodInformation.legible]

/-- Art. 4: existing stocks labelled before application qualify for sell-through even where
    first marketing follows application. -/
theorem earlier_label_sells_through (sale : Date) (s : Stock)
    (labelled : s.labelledOn < applicationDate) (remaining : s.fromRemainingEarlierStock = true) :
    rulesApplyOn sale s = false := by
  simp [rulesApplyOn, labelled, remaining]

end EuLaw.Food.PrimaryIngredientOrigin
