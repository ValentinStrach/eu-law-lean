import EuLawLean.Food.FoodInformation

/-!
# Tests: General Food Law and food information to consumers

Realistic cases: a batch with a Listeria-positive sample, a four-step supply chain, RASFF
classification and deadlines, a cheese recall, and labels for a chocolate bar, a jam portion, a
sugar stick, a beer, a wine, a cheese, fresh chicken, salami and dry pasta.
-/

namespace EuLaw.Food.Tests

open EuLaw.Time
open EuLaw.Food.GeneralFoodLaw
open EuLaw.Food.FoodInformation

/-! ## Art. 2 and 3 -/

/- Bottled water and chewing gum are food; a cosmetic lip balm, even if swallowed, is not. -/
example : isFood { intendedForIngestion := true, reasonablyExpected := true } = true := by decide
example : isFood { intendedForIngestion := false, reasonablyExpected := true,
                   exclusion := some .cosmetic } = false := by decide
/- Cattle on the farm are not food; plants before harvest are not food. -/
example : isFood { intendedForIngestion := true, reasonablyExpected := true,
                   exclusion := some .liveAnimalNotPrepared } = false := by decide

/- A non-profit school canteen run by a municipality is a food business. -/
example : isFoodBusiness { stages := [.catering], forProfit := false, isPublic := true } = true := by
  decide
/- A company that holds no food at any stage is not. -/
example : isFoodBusiness { stages := [] } = false := by decide

/-! ## Art. 14(6): batch presumption -/

/-- Lot of 1 000 cheeses: one sample positive for Listeria monocytogenes, four negative. -/
def cheeseLot : Batch :=
  { findings := [.foundUnsafe, .foundSafe, .foundSafe, .foundSafe, .foundSafe], assessment := .none }

#guard cheeseLot.presumedUnsafe
#guard !cheeseLot.itemMayBePlaced .untested
#guard !cheeseLot.itemMayBePlaced .foundSafe

/-- After a detailed assessment (separate production line, all other sub-lots tested negative)
    finds no evidence, the rest of the lot can be sold, not the positive cheese. -/
def cheeseLotAssessed : Batch := { cheeseLot with assessment := .noEvidence }

#guard !cheeseLotAssessed.presumedUnsafe
#guard cheeseLotAssessed.itemMayBePlaced .untested
#guard !cheeseLotAssessed.itemMayBePlaced .foundUnsafe

/- A batch with only negative samples is not presumed unsafe. -/
#guard !({ findings := [.foundSafe, .untested], assessment := .none } : Batch).presumedUnsafe

/-! ## Art. 14(2): Berger -/

/- Game meat past its prime, rancid but not harmful: unsafe (unfit). -/
#guard !mayBePlacedOnMarket { injurious := false, unfit := true }

/-! ## Art. 18: traceability -/

/-- Farm 1 sells lot 7 of milk to dairy 2, which sells cheese lot 7 to wholesaler 3, then to
    supermarket 4, which sells to consumers. -/
def chain : List Transfer :=
  [⟨7, 1, .business 2⟩, ⟨7, 2, .business 3⟩, ⟨7, 3, .business 4⟩, ⟨7, 4, .finalConsumer⟩]

/-- Full records: each operator records what it received and the businesses it supplied (the
    supermarket does not record its customers). -/
def fullRecords : Records :=
  [(1, ⟨7, 1, .business 2⟩), (2, ⟨7, 1, .business 2⟩), (2, ⟨7, 2, .business 3⟩),
   (3, ⟨7, 2, .business 3⟩), (3, ⟨7, 3, .business 4⟩), (4, ⟨7, 3, .business 4⟩)]

example : traceable chain fullRecords := by
  constructor <;> intro t ht <;> simp [chain] at ht <;>
    rcases ht with rfl | rfl | rfl | rfl <;> intro o ho <;> cases ho <;> decide

#guard forwardOf fullRecords 2 7 == [.business 3]
#guard backOf fullRecords 4 7 == [3]

/- The farm's lot can be followed to the supermarket from the records alone. -/
example : TracedForward fullRecords 7 1 4 :=
  chain_forward chain fullRecords
    (by intro t ht o ho; simp [chain] at ht; rcases ht with rfl | rfl | rfl | rfl <;> cases ho <;>
      decide)
    (.trans (b := 2) (.step (by decide)) (.trans (b := 3) (.step (by decide)) (.step (by decide))))

/-- If the dairy keeps no outgoing records, the forward trace stops at the dairy. -/
def brokenRecords : Records := fullRecords.filter fun p => !(p.1 == 2 && p.2.supplier == 2)
#guard forwardOf brokenRecords 2 7 == []

/-! ## Art. 19: recall -/

/-- The dairy learns of Listeria in a cheese already in supermarkets and possibly eaten; a
    withdrawal is not enough. -/
def listeriaRecall : RecallFacts :=
  { role := .initial, nonCompliant := true, leftControl := true, mayHaveReachedConsumer := true,
    otherMeasuresSufficient := false, mayBeInjurious := true }

#guard duties listeriaRecall ==
  { withdraw := true, informAuthority := true, informConsumers := true,
    recallFromConsumers := true, cooperate := false }

/-- Art. 19(1) and (2). The supermarket has sold the cheese in its original packaging. -/
def retailSale : RecallFacts := { listeriaRecall with role := .passiveDistributor }

#guard duties retailSale ==
  { withdraw := true, informAuthority := true, informConsumers := true,
    recallFromConsumers := true, cooperate := true }

/- Art. 19(1). Effective alternative measures remove only the need for a recall. -/
#guard duties { retailSale with otherMeasuresSufficient := true } ==
  { withdraw := true, informAuthority := true, informConsumers := true,
    recallFromConsumers := false, cooperate := true }

/-- Art. 19(1) and (2). A shop sent visibly spoiled but non-injurious food to another
    shop. No units reached consumers. Art. 19(3) is not the ground for the notification. -/
def onwardSupply : RecallFacts :=
  { retailSale with mayBeInjurious := false, mayHaveReachedConsumer := false }

#guard duties onwardSupply ==
  { withdraw := true, informAuthority := true, informConsumers := false,
    recallFromConsumers := false, cooperate := true }

/- Art. 19(2). The same shipment is still on the first shop's shelves. -/
#guard duties { onwardSupply with leftControl := false } ==
  { withdraw := true, informAuthority := false, informConsumers := false,
    recallFromConsumers := false, cooperate := true }

/- Art. 19(3). A health concern about stock held for sale triggers notice even before
   the operator suspects non-compliance with the safety requirements. -/
#guard duties { onwardSupply with
    leftControl := false, nonCompliant := false, mayBeInjurious := true } ==
  { withdraw := false, informAuthority := true, informConsumers := false,
    recallFromConsumers := false, cooperate := false }

/-- Art. 19(3) and (4). Both dairy and supermarket worked with the authorities. -/
def response : AuthorityResponse :=
  { preventiveActionReported := true, cooperationMayAddressRisk := true,
    obstructedCooperation := false, supplied := true, riskAction := true, collaborated := true }

#guard authorityFollowUpCompliant retailSale response
#guard authorityFollowUpCompliant listeriaRecall response
#guard !authorityFollowUpCompliant retailSale { response with preventiveActionReported := false }
#guard !authorityFollowUpCompliant listeriaRecall { response with obstructedCooperation := true }
#guard !authorityFollowUpCompliant listeriaRecall { response with collaborated := false }
#guard !authorityFollowUpCompliant onwardSupply { response with collaborated := false }
#guard authorityFollowUpCompliant onwardSupply { response with preventiveActionReported := false }
#guard authorityFollowUpCompliant onwardSupply
  { response with riskAction := false, collaborated := false }
#guard authorityFollowUpCompliant { onwardSupply with leftControl := false }
  { response with supplied := false, collaborated := false }

/- Mislabelled weight only (no health risk), still in the warehouse: no duty under Art. 19. -/
#guard duties { role := .initial, nonCompliant := false, leftControl := false,
                mayHaveReachedConsumer := false, otherMeasuresSufficient := true, mayBeInjurious := false } ==
  { withdraw := false, informAuthority := false, informConsumers := false,
    recallFromConsumers := false, cooperate := false }

/-! ## Art. 7: precaution -/

/- An additive with conflicting genotoxicity data after an EFSA assessment: provisional
    suspension, reviewed in two years. -/
#guard precautionaryMeasureLawful
  { assessed := true, riskEstablished := false, possibleHarm := true, uncertainty := true }
  { proportionate := true, leastTradeRestrictive := true, reviewScheduled := true }
/- A permanent ban with no review is not a precautionary measure. -/
#guard !precautionaryMeasureLawful
  { assessed := true, riskEstablished := false, possibleHarm := true, uncertainty := true }
  { proportionate := true, leastTradeRestrictive := true, reviewScheduled := false }
/- A ban based on a purely hypothetical risk. -/
#guard measureBasis
  { assessed := true, riskEstablished := false, possibleHarm := false, uncertainty := true } ==
  .noBasis

/-! ## Art. 50 and RASFF -/

/- Salmonella in chicken already distributed to three Member States. -/
#guard classify { informal := false, borderRejection := false, risk := true, serious := true,
                  rapidActionElsewhere := true, onOtherMarket := true } == .alert
/- Aflatoxins above the limit in pistachios, consignment refused at a border control post. -/
#guard classify { informal := false, borderRejection := true, risk := true, serious := true,
                  rapidActionElsewhere := false, onOtherMarket := false } == .borderRejection
/- A risk with the product sold only in the notifying country. -/
#guard classify { informal := false, borderRejection := false, risk := true, serious := false,
                  rapidActionElsewhere := false, onOtherMarket := false } == .informationAttention
/- A press report about an unidentified product. -/
#guard classify { informal := true, borderRejection := false, risk := true, serious := true,
                  rapidActionElsewhere := true, onOtherMarket := true } == .news
/- Labelling fraud without health risk goes to the AAC as non-compliance. -/
#guard classify { informal := false, borderRejection := false, risk := false, serious := false,
                  rapidActionElsewhere := false, onOtherMarket := true } == .nonCompliance

/- Risk reported to the national contact point on Thursday 10 December 2026 at 10:30: the
    alert must be submitted before Saturday 12 December 2026 at 11:00 (48 hours from 11:00). -/
#guard submissionDeadline .alert (EuLaw.GDPR.Breach.minuteOf ⟨2026, 12, 10⟩ 10 30) ==
  some (EuLaw.GDPR.Breach.minuteOf ⟨2026, 12, 12⟩ 11 0)
#guard submissionDeadline .informationFollowUp 0 == none

/-! ## Regulation 1169/2011: labels -/

/-- Milk chocolate with hazelnuts, 100 g bar, largest surface 150 cm2. -/
def chocolate : Food :=
  { name := "Milk chocolate with hazelnuts"
    ingredients :=
      [{ name := "sugar" }, { name := "cocoa butter" },
       { name := "whole milk powder", allergen := some .milk },
       { name := "cocoa mass", characterising := true },
       { name := "hazelnuts", allergen := some .nuts, inName := true },
       { name := "emulsifier (soya lecithin)", allergen := some .soybeans },
       { name := "vanilla flavouring" }]
    largestSurface := 15000
    netQuantity := 100 }

#guard chocolate.allergens == [.soybeans, .milk, .nuts]
#guard chocolate.required ==
  [.name, .ingredients, .allergens, .quid, .netQuantity, .date, .operator, .nutrition]

def chocolateLabel : Label :=
  { shown := [.name, .ingredients, .allergens, .quid, .netQuantity, .date, .operator, .nutrition]
    xHeight := 120, emphasised := [.milk, .nuts, .soybeans] }

#guard compliant chocolate chocolateLabel
/- 1,0 mm characters on a 150 cm2 wrapper are too small. -/
#guard !compliant chocolate { chocolateLabel with xHeight := 100 }
/- Soya not emphasised. -/
#guard !compliant chocolate { chocolateLabel with emphasised := [.milk, .nuts] }
/- 'May contain' or a 'contains' box does not replace emphasis in the list. -/
#guard !compliant chocolate { chocolateLabel with emphasised := [], contains := [.milk, .nuts, .soybeans] }

/-- Nutrition per 100 g: fat 31 g, saturates 19 g, carbohydrate 56 g, sugars 55 g, protein
    7,5 g, salt 0,3 g. Energy: 2227 kJ / 533 kcal, 26 % of the reference intake. -/
def chocolateNutrients : Nutrients :=
  { fat := 310, saturates := 190, carbohydrate := 560, sugars := 550, protein := 75, salt := 3 }

#guard chocolateNutrients.kJ == 2227
#guard chocolateNutrients.kcal == 533
#guard energyRI chocolateNutrients.kcal == 26
#guard fopAllowed [.energy, .fat, .saturates, .sugars, .salt]
#guard !fopAllowed [.energy, .sugars]

/- Sugar-free chewing gum sweetened with erythritol and maltitol (polyols 60 g, of which
    erythritol 20 g): 40 g polyols at 10 kJ = 400 kJ, 96 kcal. -/
#guard ({ fat := 0, saturates := 0, carbohydrate := 600, sugars := 0, protein := 0, salt := 0,
          polyols := 600, erythritol := 200 } : Nutrients).kJ == 400
#guard ({ fat := 0, saturates := 0, carbohydrate := 600, sugars := 0, protein := 0, salt := 0,
          polyols := 600, erythritol := 200 } : Nutrients).kcal == 96

/- Salt from 400 mg sodium: 1 000 mg. -/
#guard saltFromSodium 400 == 1000

/-- Strawberry jam portion, 20 g, largest surface 20 cm2: no nutrition declaration (Annex V
    point 18) and 0,9 mm suffices. -/
def jamPortion : Food :=
  { name := "Strawberry jam"
    ingredients := [{ name := "sugar" }, { name := "strawberries", inName := true },
      { name := "gelling agent (pectin)" }, { name := "acid (citric acid)" }]
    largestSurface := 2000, netQuantity := 20 }

#guard jamPortion.required == [.name, .ingredients, .quid, .netQuantity, .date, .operator]
#guard compliant jamPortion { shown := jamPortion.required, xHeight := 90 }
#guard !compliant jamPortion { shown := jamPortion.required, xHeight := 80 }

/-- A 5 g sugar stick of 9 cm2: Art. 16(2) leaves name and net quantity (solid sugar has no
    date, Annex X 1(d)). -/
def sugarStick : Food :=
  { name := "Sugar", ingredients := [{ name := "sugar" }], ingredientListExempt := true,
                                       largestSurface := 900, netQuantity := 5, dateExempt := true }

#guard sugarStick.required == [.name, .netQuantity]

/- A 4 g portion of honey is below 5 g: no net quantity, but a 3 g sachet of pepper needs
    one (Annex IX 1(b)). -/
#guard !({ sugarStick with netQuantity := 4 } : Food).requires .netQuantity
#guard ({ sugarStick with netQuantity := 3, herbOrSpice := true } : Food).requires .netQuantity

/-- Lager, 330 ml at 5,0 % vol. with barley malt, no list of ingredients given: the barley
    must follow 'contains'; alcoholic strength, no nutrition declaration (Art. 16(4)). -/
def lager : Food :=
  { name := "Lager"
    ingredients := [{ name := "water" }, { name := "barley malt", allergen := some .glutenCereals },
      { name := "hops" }]
    largestSurface := 9000, liquid := true, netQuantity := 330, alcoholTenths := 50 }

#guard lager.required == [.name, .allergens, .netQuantity, .date, .operator, .alcohol]
#guard compliant lager { shown := lager.required, xHeight := 120, contains := [.glutenCereals] }
#guard !compliant lager { shown := lager.required, xHeight := 120 }
#guard unitOk lager .cl && !unitOk lager .g

/-- Red wine 75 cl at 13,5 % vol. with 100 mg/l total SO2: 'contains sulphites'; no date. -/
def wine : Food :=
  { name := "Red wine"
    ingredients := [{ name := "grapes" }, { name := "preservative (sulphur dioxide)",
                                            allergen := some .sulphites }]
    largestSurface := 12000, liquid := true, netQuantity := 750, alcoholTenths := 135,
    sulphites := 100, dateExempt := true }

#guard wine.required == [.name, .allergens, .netQuantity, .operator, .alcohol]
/- At 8 mg/l, sulphites are not an Annex II allergen. -/
#guard ({ wine with sulphites := 8 } : Food).allergens == []

/-- Mature Cheddar (Art. 19(1)(d), no list): the name 'cheese' refers to milk. -/
def cheddar : Food :=
  { name := "Mature Cheddar cheese"
    ingredients := [{ name := "milk", allergen := some .milk }, { name := "salt" }]
    ingredientListExempt := true, nameRefersTo := [.milk], largestSurface := 10000,
    netQuantity := 200 }

#guard compliant cheddar { shown := cheddar.required, xHeight := 120 }
/- Sold as "Ambert" with no reference to cheese: 'contains milk' needed (Notice, point 24). -/
#guard !compliant { cheddar with nameRefersTo := [] } { shown := cheddar.required, xHeight := 120 }
/- With a voluntary list of ingredients the milk must be emphasised (Notice, point 25). -/
#guard !compliant { cheddar with ingredientListExempt := false }
  { shown := ({ cheddar with ingredientListExempt := false } : Food).required, xHeight := 120 }

/- Unpackaged bread at a bakery (Art. 44): allergens in any form, e.g. a sign. -/
#guard allergenOk
  { name := "Sesame bread", prepacked := false, largestSurface := 0, netQuantity := 500,
    ingredients := [{ name := "wheat flour", allergen := some .glutenCereals },
      { name := "sesame seeds", allergen := some .sesame }] }
  { shown := [], xHeight := 0, contains := [.glutenCereals, .sesame] }

/-! ## Dates -/

/-- Fresh chicken breast: 'use by', day and month. Use by 12 December 2026, still on sale on
    13 December: unsafe (Art. 24(1)). -/
def chicken : Food :=
  { name := "Chicken breast fillets", ingredients := [{ name := "chicken" }],
                                                        ingredientListExempt := true, highlyPerishable := true, largestSurface := 20000,
    netQuantity := 400 }

#guard chicken.dateKind == .useBy
#guard wording chicken.dateKind .dayMonth == "use by"
#guard !mayBePlacedOnMarket (withDate ⟨false, false⟩ chicken.dateKind ⟨2026, 12, 12⟩ ⟨2026, 12, 13⟩)
#guard mayBePlacedOnMarket (withDate ⟨false, false⟩ chicken.dateKind ⟨2026, 12, 12⟩ ⟨2026, 12, 12⟩)
#guard !formatSufficient .useBy 0 .monthYear

/- Dry pasta keeping 24 months: 'Best before end 2028' suffices. -/
#guard formatSufficient .bestBefore 24 .year
#guard wording .bestBefore .year == "Best before end"
/- Yoghurt keeping 1 month (best before): day and month. -/
#guard formatSufficient .bestBefore 1 .dayMonth && !formatSufficient .bestBefore 1 .monthYear
/- Biscuits keeping 12 months: month and year, not year alone. -/
#guard formatSufficient .bestBefore 12 .monthYear && !formatSufficient .bestBefore 12 .year
/- Biscuits past 'best before' can still be sold if safe. -/
#guard mayBePlacedOnMarket (withDate ⟨false, false⟩ .bestBefore ⟨2026, 1, 1⟩ ⟨2026, 12, 10⟩)

/-! ## QUID -/

/- Strawberry jam made with 45 kg of strawberries per 100 kg: 45 %. -/
#guard quidPercent 45 100 == 45
/- Salami: 133 g of pork used per 100 g of finished product after drying. -/
#guard quidAfterMoistureLoss 1330 1500 1000 == .gramsPer100g 133
/- Baked biscuits: 30 g butter, total indicated 80 g, for 95 g of biscuit: 31 %. -/
#guard quidAfterMoistureLoss 30 80 95 == .percent 31

end EuLaw.Food.Tests
