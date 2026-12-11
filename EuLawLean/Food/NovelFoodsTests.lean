import EuLawLean.Food.NovelFoods

/-!
# Tests for Regulation (EU) 2015/2283 (novel foods)

Realistic cases for Arts. 2, 3, 6, 7, 10 to 12, 14, 15, 17, 18, 26 to 28, 35 and 36.
-/

namespace EuLaw.Food.NovelFoodsTests

open EuLaw.Time EuLaw.Food.NovelFoods

def today : Date := ⟨2026, 12, 11⟩

-- A safe-use history: compositional data, a significant number of people, use since 1950.
def longHistory : SafeUseHistory :=
  { compositionalData := true, significantNumberOfPeople := true, continuedUseSince := some ⟨1950, 1, 1⟩ }

-- Art. 3(2)(a)(v): dried mealworm larvae (whole insects), first marketed in the Union in 2014.
def mealworm : FoodFacts :=
  { significantUnionUseFrom := some ⟨2014, 1, 1⟩, fromAnimal := true, primaryProduction := true }
#guard isNovel mealworm today
-- Art. 3(2)(c): the same insects, eaten in a third country for decades, are a traditional food.
def mealwormTraditional : FoodFacts := { mealworm with thirdCountryHistory := longHistory }
#guard isTraditional mealwormTraditional today
#guard !isTraditional mealworm today

-- C-141/22: sprouted buckwheat flour enriched with spermidine (production process, not propagation).
def buckwheatFlour : FoodFacts :=
  { fromPlant := true, propagation := { isPropagatingPractice := false } }
#guard isNovel buckwheatFlour today
-- Even with a Union history, the enrichment process is not a propagating practice.
#guard isNovel { buckwheatFlour with unionHistory := longHistory } today

-- Art. 3(2)(a)(iv): a new apple variety obtained by traditional crossing, with a Union history.
def newApple : FoodFacts :=
  { significantUnionUseFrom := some ⟨2005, 9, 1⟩, fromPlant := true, unionHistory := longHistory,
    propagation := { firstUnionFoodUse := some ⟨1900, 1, 1⟩ } }
#guard !isNovel newApple today
-- A variety from a new propagating practice with significant compositional changes is novel.
#guard isNovel { newApple with propagation := { firstUnionFoodUse := some ⟨2010, 1, 1⟩, significantChanges := true } } today
-- Without significant changes, the new practice keeps the exception.
#guard !isNovel { newApple with propagation := { firstUnionFoodUse := some ⟨2010, 1, 1⟩ } } today

-- Art. 3(2)(a)(ii), (vii): UV-treated mushroom powder rich in vitamin D.
def uvMushroom : FoodFacts :=
  { fromMicroFungiAlgae := true, process := some { firstUnionFoodUse := some ⟨2012, 1, 1⟩, significantChanges := true },
    primaryProduction := true, thirdCountryHistory := longHistory }
#guard isNovel uvMushroom today
#guard inCategory uvMushroom today .newProcess
-- Art. 3(2)(c): a food under point (vii) cannot be a traditional food.
#guard !isTraditional uvMushroom today

-- Art. 3(2)(a)(vi): cultivated meat from animal cell culture.
def cultivatedMeat : FoodFacts := { fromCellCulture := true }
#guard isNovel cultivatedMeat today

-- Art. 3(2)(a): the 15 May 1997 cut-off for a microalgae food.
def algae (first : Date) : FoodFacts := { significantUnionUseFrom := some first, fromMicroFungiAlgae := true }
#guard !isNovel (algae ⟨1997, 5, 14⟩) today
#guard isNovel (algae ⟨1997, 5, 15⟩) today
-- Irrespective of accession: use in a later Member State before its accession still counts.
#guard !isNovel { algae ⟨1990, 1, 1⟩ with useOnlyBeforeAccession := true } today

-- Art. 3(2)(a)(viii), (ix), (f): iron in engineered nanoparticles of 50 nm, and a natural one.
def nanoIron : Nanomaterial := { intentionallyProduced := true, minDimensionNm := 50 }
#guard nanoIron.engineered
#guard !({ nanoIron with minDimensionNm := 300 } : Nanomaterial).engineered
#guard ({ nanoIron with minDimensionNm := 300, retainsNanoscaleProperties := true } : Nanomaterial).engineered
#guard !({ nanoIron with intentionallyProduced := false } : Nanomaterial).engineered
def ironSupplement : FoodFacts := { vitaminMineralUse := true, nano := some nanoIron }
#guard inCategory ironSupplement today .vitaminsMinerals
#guard !inCategory ironSupplement today .nanomaterial
#guard isNovel ironSupplement today

-- Art. 3(2)(a)(x): an extract used only in supplements before 1997, now proposed for yoghurts.
def extractInYoghurt : FoodFacts := { onlySupplementsBeforeCutoff := true, intendedForOtherFoods := true }
#guard isNovel extractInYoghurt today
#guard !isNovel { extractInYoghurt with intendedForOtherFoods := false } today

-- A conventional food in no category is never novel.
#guard !isNovel { significantUnionUseFrom := some ⟨2020, 1, 1⟩ } today

-- Art. 3(2)(b): 25 years before the notification.
def history1996 : SafeUseHistory := { longHistory with continuedUseSince := some ⟨1996, 6, 1⟩ }
#guard !history1996.holds ⟨2021, 5, 31⟩
#guard history1996.holds ⟨2021, 6, 1⟩
#guard !({ history1996 with compositionalData := false } : SafeUseHistory).holds today

-- Art. 2: scope.
#guard inScope {}
#guard !inScope { gmFood := true }
#guard !inScope { use := .flavouring }
#guard !inScope { use := .extractionSolvent }

-- Art. 3(1): a substance that is food.
def flourSubstance : GeneralFoodLaw.Substance := { intendedForIngestion := true, reasonablyExpected := true }
#guard isNovelFood flourSubstance buckwheatFlour today
#guard !isNovelFood { flourSubstance with exclusion := some .feed } buckwheatFlour today

-- Art. 7.
#guard meetsArt7 { noSafetyRisk := true, notMisleading := true }
#guard !meetsArt7 { noSafetyRisk := true, notMisleading := true, replacesOtherFood := true, nutritionallyDisadvantageous := true }
#guard !meetsArt7 { noSafetyRisk := true, notMisleading := false }

-- Arts. 26, 27: data protection for an entry included on 1 March 2023 for applicant 1.
def claim : DataClaim :=
  { requested := true, verifiable := true, designatedProprietary := true, exclusiveRight := true, necessary := true }
#guard grantsProtection claim
#guard !grantsProtection { claim with necessary := false }
#guard !grantsProtection { claim with traditional := true }
def entry : Entry := { includedOn := ⟨2023, 3, 1⟩, applicant := 1, dataProtected := true }
#guard entry.mayPlace 1 ⟨2024, 1, 10⟩ true
#guard !entry.mayPlace 2 ⟨2024, 1, 10⟩ true
#guard !entry.mayPlace 2 ⟨2028, 3, 1⟩ true
#guard entry.mayPlace 2 ⟨2028, 3, 2⟩ true
-- Art. 27(1)(d): a competitor authorised on its own data may place the food.
#guard ({ entry with otherAuthorised := [2] } : Entry).mayPlace 2 ⟨2024, 1, 10⟩ true
-- Art. 28(5): protection capped by the health claim protection ending 30 June 2027.
#guard ({ entry with healthClaimProtectionEnd := some ⟨2027, 6, 30⟩ } : Entry).mayPlace 2 ⟨2027, 7, 1⟩ true
-- Art. 6(2): conditions of use not respected.
#guard !entry.mayPlace 1 ⟨2024, 1, 10⟩ false

-- Art. 6(2) and Art. 35(2).
#guard !mayBePlaced { novel := true } 3 today
#guard mayBePlaced { novel := false } 3 today
#guard mayBePlaced { novel := true, scope := { use := .foodAdditive } } 3 today
#guard mayBePlaced { novel := true, entry := some entry } 1 today
def transOk : Transitional := { eligible := true, submittedOn := some ⟨2019, 12, 20⟩ }
#guard mayBePlaced { novel := true, transitional := some transOk } 3 ⟨2021, 6, 1⟩
#guard !mayBePlaced { novel := true, transitional := some { transOk with decidedOn := some ⟨2021, 1, 1⟩ } } 3 ⟨2021, 6, 1⟩
#guard transOk.covers ⟨2021, 6, 1⟩
#guard !({ transOk with submittedOn := some ⟨2020, 1, 3⟩ } : Transitional).covers ⟨2021, 6, 1⟩
#guard ({ transOk with submittedOn := some ⟨2020, 1, 2⟩ } : Transitional).covers ⟨2021, 6, 1⟩

-- Art. 11(1): valid application received on Thursday 15 January 2026: opinion by 15 October 2026.
#guard Date.ofDays (efsaDeadline [] ⟨2026, 1, 15⟩) == ⟨2026, 10, 15⟩
-- Art. 17(1): six months for a traditional food: 15 July 2026.
#guard Date.ofDays (traditionalEfsaDeadline [] ⟨2026, 1, 15⟩) == ⟨2026, 7, 15⟩
-- Art. 11(4): a 90-day extension, Commission informed on Monday 4 May 2026, no objection.
def ext : Extension := { days := 90, informedOn := ⟨2026, 5, 4⟩ }
#guard Date.ofDays (efsaDeadline [] ⟨2026, 1, 15⟩ (some ext)) == ⟨2027, 1, 13⟩
-- An objection on the eighth working day (14 May 2026) blocks it; one on 15 May comes too late.
#guard ext.effective []
#guard !({ ext with objectedOn := some ⟨2026, 5, 14⟩ } : Extension).effective []
#guard ({ ext with objectedOn := some ⟨2026, 5, 15⟩ } : Extension).effective []
#guard Date.ofDays (efsaDeadline [] ⟨2026, 1, 15⟩ (some { ext with objectedOn := some ⟨2026, 5, 14⟩ })) == ⟨2026, 10, 15⟩
-- Art. 11(1): forwarding at the latest one month after the validity check of 2 March 2026.
#guard Date.ofDays (forwardDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 2⟩

-- Art. 12(1): opinion published on Friday 30 October 2026; seven months end on Sunday
-- 30 May 2027, so the draft is due on Monday 31 May 2027.
#guard Date.ofDays (draftDeadline [] (.opinionPublished ⟨2026, 10, 30⟩)) == ⟨2027, 5, 31⟩
-- Art. 28(4): stayed, resumed on 1 March 2027: seven months afresh, 1 October 2027.
#guard Date.ofDays (draftDeadline [] (.opinionPublished ⟨2026, 10, 30⟩) (some ⟨2027, 3, 1⟩)) == ⟨2027, 10, 1⟩
-- Art. 21(1): 30 days for risk management information.
#guard Date.ofDays (draftDeadline [] (.opinionPublished ⟨2026, 10, 30⟩) none 30) == ⟨2027, 6, 30⟩
-- Art. 18(1): three months for a traditional food: Saturday 30 January 2027, so Monday 1 February.
#guard Date.ofDays (traditionalDraftDeadline [] ⟨2026, 10, 30⟩) == ⟨2027, 2, 1⟩

-- Arts. 14, 15: notification forwarded on Monday 2 March 2026; four months end on 2 July 2026.
def fw : Date := ⟨2026, 3, 2⟩
#guard Date.ofDays (objectionDeadline [] fw) == ⟨2026, 7, 2⟩
#guard notificationAuthorised [] fw []
#guard !notificationAuthorised [] fw [{ objector := .memberState, submittedOn := ⟨2026, 7, 2⟩ }]
#guard notificationAuthorised [] fw [{ objector := .memberState, submittedOn := ⟨2026, 7, 3⟩ }]
#guard notificationAuthorised [] fw [{ objector := .memberState, submittedOn := ⟨2026, 5, 1⟩, dulyReasonedSafety := false }]
#guard mayApplyUnderArt16 [] fw [{ objector := .authority, submittedOn := ⟨2026, 6, 1⟩ }]
#guard authorityMustPublish [] fw [{ objector := .authority, submittedOn := ⟨2026, 6, 1⟩ }]
#guard !authorityMustPublish [] fw [{ objector := .memberState, submittedOn := ⟨2026, 6, 1⟩ }]

-- Arts. 10(2), 14, 3(2)(e): complete and incomplete files.
#guard valid true notificationItems [.applicant, .description, .composition, .countryOfOrigin, .historyData, .conditionsAndLabelling]
#guard !valid true notificationItems [.applicant, .description, .composition, .countryOfOrigin, .conditionsAndLabelling]
#guard valid true (applicationItems false) [.applicant, .description, .productionProcess, .composition, .safetyEvidence, .conditionsAndLabelling]
#guard !valid true (applicationItems true) [.applicant, .description, .productionProcess, .composition, .safetyEvidence, .conditionsAndLabelling]
#guard !valid false notificationItems notificationItems

-- Art. 36.
#guard entryIntoForce == ⟨2015, 12, 31⟩
#guard appliesFrom "13" == ⟨2015, 12, 31⟩
#guard appliesFrom "26" == ⟨2018, 1, 1⟩

end EuLaw.Food.NovelFoodsTests
