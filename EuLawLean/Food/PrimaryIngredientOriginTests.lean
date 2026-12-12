import EuLawLean.Food.PrimaryIngredientOrigin

/-! # Origin disclosures on packages of coffee and biscuits -/

namespace EuLaw.Food.PrimaryIngredientOrigin.Tests

open EuLaw.Time (Date)

private def sale : Date := ⟨2026, 12, 12⟩
private def newStock : Stock := ⟨⟨2020, 4, 1⟩, ⟨2020, 4, 1⟩, true⟩

-- Art. 4: force, application and the two independent ways to qualify for sale of old stock.
#guard entryIntoForce == ⟨2018, 6, 1⟩
#guard !rulesApplyOn ⟨2020, 3, 31⟩ ⟨⟨2020, 3, 20⟩, ⟨2020, 3, 19⟩, true⟩
#guard rulesApplyOn ⟨2020, 4, 1⟩ newStock
#guard !rulesApplyOn sale {newStock with labelledOn := ⟨2020, 3, 31⟩}
#guard !rulesApplyOn sale {newStock with firstMarketedOn := ⟨2020, 3, 31⟩}
#guard rulesApplyOn sale {newStock with labelledOn := ⟨2020, 3, 31⟩, fromRemainingEarlierStock := false}

-- An assessed Italian origin for roasted coffee, with green beans sourced outside the EU.
-- The fact that the product has only one ingredient does not settle the origin of the beans.
private def beans : Ingredient := {key := "green coffee beans", amount := 100, originDiffers := true}
private def originText : PrintedDisclosure := {
  ingredientKey := beans.key, content := .geographical (.union .nonEU) true
  sameField := true, xHeight := 150 }
private def madeInItaly (disclosures : List PrintedDisclosure) : Occurrence :=
  ⟨.ordinaryOrigin, .words 200, disclosures⟩
private def coffee (indications : List Occurrence) : Label := {
  stock := newStock, largestSurface := 12_000, totalAmount := 100
  ingredients := [beans], occurrences := indications }

#guard (coffee [madeInItaly [originText]]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly []]).meetsDisclosureDuty sale
#guard (coffee []).meetsDisclosureDuty sale
#guard (coffee [madeInItaly [{originText with content := .differentOrigin true}]]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly [{originText with content := .differentOrigin false}]]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly [{originText with content := .geographical (.union .eu) false}]]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly [{originText with expressedInWords := false}]]).meetsDisclosureDuty sale
#guard ({coffee [madeInItaly []] with stock := ⟨⟨2020, 3, 20⟩, ⟨2020, 3, 19⟩, true⟩} : Label).meetsDisclosureDuty sale
#guard ({coffee [madeInItaly []] with sectorWithinScope := false} : Label).meetsDisclosureDuty sale
#guard ({coffee [madeInItaly []] with ingredients := [{beans with originDiffers := false}]} : Label).meetsDisclosureDuty sale

-- Regulation 1169/2011 Arts. 7 and 36: a correct mandatory "non-EU" statement for beans
-- grown in Brazil can be accompanied by a false "EU" assertion or an accurate farm-level
-- detail. The same disclosure duty is met in both cases. The accuracy results differ.
private def coffeeWithDetail (detail : Disclosure) : Label :=
  coffee [madeInItaly [originText, {originText with content := detail}]]
private def conflictingOrigins := coffeeWithDetail (.geographical (.union .eu) false)
private def accurateFarmDetail := coffeeWithDetail (.geographical .other true)
#guard conflictingOrigins.meetsDisclosureDuty sale
#guard !conflictingOrigins.allIngredientOriginsAccurate
#guard accurateFarmDetail.meetsDisclosureDuty sale
#guard accurateFarmDetail.allIngredientOriginsAccurate

-- A PDO or a registered origin mark excludes only that indication. An additional Italian
-- flag can require accompanying words even on that same package.
private def mark (s : OriginSign) : Occurrence := ⟨s, .nonScriptural, []⟩
#guard (coffee [mark .protectedGI, mark .registeredOriginMark]).meetsDisclosureDuty sale
#guard !(coffee [mark .registeredOriginMark, mark .ordinaryOrigin]).meetsDisclosureDuty sale
#guard (coffee [mark (.customaryOrGeneric false), mark .doesNotGiveFoodOrigin]).meetsDisclosureDuty sale
#guard !(coffee [mark (.customaryOrGeneric true)]).meetsDisclosureDuty sale

-- Art. 3: 75 % of 2.01 mm is 1.5075 mm. A declaration measuring 1.50 mm falls short.
#guard heightOK 8_000 150 (.words 200)
#guard !heightOK 8_000 150 (.words 201)
#guard heightOK 8_000 151 (.words 201)
#guard !heightOK 8_000 119 (.words 100)
#guard heightOK 8_000 120 (.words 100)
#guard heightOK 7_999 90 .nonScriptural
#guard !heightOK 7_999 89 .nonScriptural
#guard !heightOK 8_000 90 .nonScriptural
#guard !heightOK 7_999 90 (.words 121)
#guard (coffee [⟨.ordinaryOrigin, .nonScriptural, [{originText with xHeight := 120}]⟩]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly [{originText with sameField := false}]]).meetsDisclosureDuty sale
#guard !(coffee [madeInItaly [originText], madeInItaly []]).meetsDisclosureDuty sale

-- Art. 2(a): different geographical levels cannot be substituted for a permitted level.
-- A list of actual countries may include both a Member State and a third country.
#guard !AreaDesignation.mixedLevels.permitted
#guard (AreaDesignation.countries 2).permitted
#guard !(AreaDesignation.countries 0).permitted
#guard (AreaDesignation.transnational true false).permitted
#guard !(AreaDesignation.transnational false false).permitted
#guard AreaDesignation.faoFishingArea.permitted
#guard (AreaDesignation.seaOrFreshwaterBody false true).permitted
#guard !(AreaDesignation.areaWithinOneCountry false).permitted
#guard (AreaDesignation.specificUnionRules true).permitted
#guard !(AreaDesignation.specificUnionRules false).permitted

-- Arts. 1 and 2: in French almond biscuits, the flour exceeds half. Almonds satisfy the
-- separate qualitative test. France is also the origin of the almonds, so naming France
-- for them can complete the disclosures but denying French origin for them cannot.
private def flour : Ingredient := {key := "wheat flour", amount := 51, originDiffers := true}
private def almonds : Ingredient := {
  key := "almonds", amount := 20, associatedWithFoodName := true, normallyRequiresQUID := true
  originDiffers := false }
private def flourText : PrintedDisclosure :=
  {originText with ingredientKey := flour.key, content := .differentOrigin true}
private def almondText : PrintedDisclosure :=
  {originText with ingredientKey := almonds.key, content := .geographical (.countries 1) true}
private def biscuits (disclosures : List PrintedDisclosure) : Label :=
  {coffee [] with ingredients := [flour, almonds], occurrences := [⟨.ordinaryOrigin, .words 180, disclosures⟩]}

#guard !(biscuits [flourText]).meetsDisclosureDuty sale
#guard (biscuits [flourText, almondText]).meetsDisclosureDuty sale
#guard !(biscuits [flourText, {almondText with content := .differentOrigin true}]).meetsDisclosureDuty sale
#guard !(biscuits [flourText, almondText, {almondText with content := .differentOrigin true}]).allIngredientOriginsAccurate
#guard !({flour with amount := 50} : Ingredient).isPrimary 100
#guard flour.isPrimary 100
#guard almonds.isPrimary 100
#guard !({almonds with normallyRequiresQUID := false} : Ingredient).isPrimary 100
#guard !({almonds with associatedWithFoodName := false} : Ingredient).isPrimary 100

end EuLaw.Food.PrimaryIngredientOrigin.Tests
