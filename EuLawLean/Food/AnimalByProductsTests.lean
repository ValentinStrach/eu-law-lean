import EuLawLean.Food.AnimalByProducts

/-!
# Tests for the Animal By-products Regulation (EC) No 1069/2009

Realistic cases for Arts. 2, 3(19), 5, 8 to 14, 16(g), 18, 21 to 24 and 56.
-/

namespace EuLaw.Food.AnimalByProductsTests

open EuLaw.Time EuLaw.Food.AnimalByProducts

-- Fixtures.
def srm : Material := { components := [.specifiedRiskMaterial] }
def bse : Material := { components := [.tseSuspectOrConfirmed] }
def flightMeals : Material := { components := [.cateringWaste true] }
def restaurantWaste : Material := { components := [.cateringWaste false] }
def slurry : Material := { components := [.manure], farmKind := .manureOrDigestiveContent, caNoRisk := true }
def deadCow : Material := { components := [.fallenStock] }
def trimmings : Material := { components := [.rejectedNoDisease] }
def fatTrim : Material := { components := [.adiposeTissue] }
def oldBiscuits : Material := { components := [.formerFoodstuff] }
def mixedBin : Material := { components := [.rejectedNoDisease, .fallenStock] }
def mixedSrm : Material := { components := [.rejectedNoDisease, .fallenStock, .bodyWithSRM] }
def zooCarcass : Material := { components := [.zooAnimal] }
def ewe : Material := { components := [.bodyWithSRM] }
def fishOffal : Material := { components := [.aquaticProcessing], aquatic := true }
def rawMilkCat3 : Material := { components := [.liveAnimalProduct], farmKind := .milkOrColostrum, caNoRisk := true }

def goodRun : SterilisationRun := { particleMm := 40, coreTempDeciC := 1340, minutes := 20, pressureMbar := 3000 }
def coarseRun : SterilisationRun := { particleMm := 60, coreTempDeciC := 1340, minutes := 20, pressureMbar := 3000 }
def ps : Treatment := { processed := true, sterilisation := some goodRun, marked := true }
def psUnmarked : Treatment := { processed := true, sterilisation := some goodRun }
def rendered : Treatment := { processed := true }

-- Arts. 8 to 10: categories.
#guard srm.category == .cat1
#guard flightMeals.category == .cat1
#guard restaurantWaste.category == .cat3
#guard slurry.category == .cat2
#guard deadCow.category == .cat2
#guard trimmings.category == .cat3
#guard ({ components := [.experimentalAnimal true] } : Material).category == .cat1
#guard ({ components := [.experimentalAnimal false] } : Material).category == .cat2
#guard ({ components := [.unlisted] } : Material).category == .cat2

-- Arts. 8(g) and 9(g): mixtures take the higher-risk category.
#guard mixedBin.category == .cat2
#guard mixedSrm.category == .cat1
#guard categoryOf [.formerFoodstuff, .formerFeed] == .cat3

-- Art. 3(19): pressure sterilisation.
#guard goodRun.meets
#guard !coarseRun.meets
#guard !({ goodRun with minutes := 19 }).meets
#guard !({ goodRun with pressureMbar := 2990 }).meets
#guard !({ goodRun with uninterrupted := false }).meets

-- Art. 12: Category 1 routes.
#guard permitted srm {} .incineration
#guard permitted srm ps .incineration
#guard !permitted srm psUnmarked .incineration
#guard permitted srm ps .landfill
#guard !permitted srm {} .landfill
#guard !permitted bse ps .landfill
#guard permitted flightMeals {} .landfill
#guard permitted srm {} .fuel
#guard !permitted srm ps .organicFertiliser
#guard !permitted srm ps .petFood
#guard !permitted srm ps .compostOrBiogas
#guard !permitted ({ srm with isWaste := false }) {} .coIncineration
#guard !permitted ({ srm with caRequiresSterilisation := true }) rendered .incineration

-- Art. 13: Category 2 routes.
#guard permitted slurry {} .landApplication
#guard permitted slurry {} .compostOrBiogas
#guard !permitted ({ slurry with caNoRisk := false }) {} .landApplication
#guard permitted deadCow ps .compostOrBiogas
#guard !permitted deadCow {} .compostOrBiogas
#guard !permitted deadCow rendered .landfill
#guard permitted deadCow ps .landfill
#guard permitted deadCow ps .organicFertiliser
#guard !permitted deadCow ps .feedFarmed
#guard !permitted deadCow ps .feedFur

-- Art. 14: Category 3 routes.
#guard permitted trimmings rendered .feedFarmed
#guard !permitted trimmings {} .feedFarmed
#guard !permitted ({ trimmings with spoiled := true }) rendered .feedFarmed
#guard permitted ({ trimmings with spoiled := true }) {} .incineration
#guard !permitted fatTrim rendered .feedFarmed
#guard !permitted fatTrim rendered .petFood
#guard permitted fatTrim rendered .feedFur
#guard !permitted oldBiscuits {} .rawPetFood
#guard permitted ({ components := [.poultryHeads] } : Material) {} .rawPetFood
#guard !permitted restaurantWaste rendered .feedFarmed
#guard permitted restaurantWaste {} .compostOrBiogas
#guard permitted oldBiscuits rendered .feedFarmed
#guard permitted trimmings {} .rawPetFood
#guard !permitted trimmings {} .landfill
#guard permitted trimmings rendered .landfill
#guard permitted fishOffal {} .ensilage
#guard permitted rawMilkCat3 {} .landApplication
#guard !permitted trimmings {} .landApplication

-- Arts. 16(g) and 18: special feeding.
#guard specialFeeding zooCarcass false .zoo
#guard !specialFeeding zooCarcass false .necrophagousBirds
#guard specialFeeding ewe false .necrophagousBirds
#guard !specialFeeding srm false .zoo
#guard !specialFeeding bse false .zoo
#guard specialFeeding deadCow false .kennelOrShelter
#guard !specialFeeding deadCow true .kennelOrShelter
#guard !specialFeeding deadCow false .pets
#guard specialFeeding trimmings false .pets

-- Art. 11(1): feeding bans.
def pigsOnPigs : Feeding := { species := .porcine, pap := [{ species := .porcine }] }
def pigsOnPoultry : Feeding := { species := .porcine, pap := [{ species := .poultry }] }
def pigsOnSwill : Feeding := { species := .porcine, cateringWaste := true }
def dogsOnSwill : Feeding := { species := .other 1, farmed := false, cateringWaste := true }
def cowsOnPasture (d : Nat) : Feeding := { species := .bovine, herbageDays := some d }
def troutOnTrout : Feeding := { species := .trout, terrestrial := false, farmedFish := true, pap := [{ species := .trout, farmedFish := true }] }
def troutOnSalmon : Feeding := { species := .trout, terrestrial := false, farmedFish := true, pap := [{ species := .salmon, farmedFish := true }] }
#guard pigsOnPigs.prohibited
#guard !pigsOnPoultry.prohibited
#guard pigsOnSwill.prohibited
#guard !dogsOnSwill.prohibited
#guard (cowsOnPasture 20).prohibited
#guard !(cowsOnPasture 21).prohibited
#guard (cowsOnPasture 25).prohibited 30
#guard !(cowsOnPasture 30).prohibited 30
#guard troutOnTrout.prohibited
#guard !troutOnSalmon.prohibited

-- Art. 2: scope.
#guard !({ kind := .catering false false false } : Candidate).inScope
#guard ({ kind := .catering false true false } : Candidate).inScope
#guard ({ kind := .catering false false true } : Candidate).inScope
#guard ({ kind := .catering true false false } : Candidate).inScope
#guard !({ kind := .rawPetFoodRetail true } : Candidate).inScope
#guard ({ kind := .rawPetFoodRetail false } : Candidate).inScope
#guard !({ kind := .wildAnimal false false false } : Candidate).inScope
#guard ({ kind := .wildAnimal false false true } : Candidate).inScope
#guard ({ kind := .wildAnimal true false false } : Candidate).inScope
#guard !({ kind := .wildGameNotCollected } : Candidate).inScope
#guard !({ kind := .rawMilk true } : Candidate).inScope
#guard ({ kind := .rawMilk false } : Candidate).inScope
#guard !({ kind := .shells true } : Candidate).inScope
#guard ({ kind := .vesselMaterialAtSea true } : Candidate).inScope
#guard !({ kind := .excrement false } : Candidate).inScope
#guard !({ kind := .other, excludedFromHumanConsumption := false } : Candidate).inScope
#guard ({ kind := .other, excludedFromHumanConsumption := false, irreversibleDecision := true } : Candidate).inScope

-- Waste Framework Directive, Art. 2(2)(b).
#guard !(wasteScopeFacts {} .incineration).excluded
#guard (wasteScopeFacts {} .feedFarmed).excluded

-- Art. 5: end point.
#guard endPointReached (.regulatedProduct true) false
#guard !endPointReached (.regulatedProduct false) true
#guard !endPointReached .organicFertiliser false
#guard endPointReached .organicFertiliser true
#guard !endPointReached .feed true
#guard assessmentStartDeadline == ⟨2020, 1, 15⟩
-- Six months from Friday 13 March 2026 end on Sunday 13 September 2026: moved to Monday.
#guard endPointDeadline [] ⟨2026, 3, 13⟩ == ⟨2026, 9, 14⟩

-- Arts. 21 and 22: documents and records.
def truckload : Consignment := { document := .commercial }
def noDoc : Consignment := { document := .none }
def manureLocal : Consignment := { document := .none, withoutDocumentsAuthorised := true }
def certNeeded : Consignment := { document := .commercial, healthCertificateRequired := true }
def noQuantity : Consignment := { document := .commercial, contents := { quantity := false } }
def unmarked : Consignment := { document := .commercial, markingRequired := true, contents := { marking := false } }
#guard truckload.transportOk
#guard !noDoc.transportOk
#guard manureLocal.transportOk
#guard !manureLocal.recordRequired
#guard truckload.recordRequired
#guard !certNeeded.transportOk
#guard ({ certNeeded with document := .healthCertificate }).transportOk
#guard !noQuantity.transportOk
#guard ({ noQuantity with alternativeSystem := true }).transportOk
#guard !unmarked.transportOk
-- Art. 22(3)(b): the period is a parameter; two years is used here only as an example value.
#guard retainedFor ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ 2
#guard !retainedFor ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ 2
-- Art. 22(2): one step forward and one step back, with the queries of `GeneralFoodLaw`.
def records : EuLaw.Food.GeneralFoodLaw.Records := [(1, ⟨7, 1, .business 2⟩), (2, ⟨7, 1, .business 2⟩), (2, ⟨7, 2, .business 3⟩)]
#guard EuLaw.Food.GeneralFoodLaw.forwardOf records 1 7 == [.business 2]
#guard EuLaw.Food.GeneralFoodLaw.backOf records 2 7 == [1]
#guard EuLaw.Food.GeneralFoodLaw.backOf records 3 7 == []

-- Arts. 23 and 24: registration and approval.
#guard ({ activities := [.processing] } : Plant).requirement == .approval
#guard ({ activities := [.storageByProducts, .transport] } : Plant).requirement == .approval
#guard ({ activities := [.storageDerived true] } : Plant).requirement == .registration
#guard ({ activities := [.storageDerived false] } : Plant).requirement == .approval
#guard ({ activities := [.transport] } : Plant).requirement == .registration
#guard ({ activities := [.generation], farm := true } : Plant).requirement == .none
#guard ({ activities := [.generation] } : Plant).requirement == .registration
#guard ({ activities := [.generation, .transport], hygiene852 := { notified := true } } : Plant).requirement == .registration
#guard ({ activities := [.generation], hygiene852 := { notified := true } } : Plant).requirement == .none
#guard ({ activities := [.generation], hygieneApproval := .withdrawn } : Plant).requirement == .registration
#guard ({ categories := [.cat3] } : Approval).covers .cat3
#guard !({ categories := [.cat3] } : Approval).covers .cat2
#guard !({ categories := [.cat2, .cat3] } : Approval).covers .cat2
#guard ({ categories := [.cat2, .cat3], separation := .permanentStrict } : Approval).covers .cat2
#guard ({ categories := [.cat1, .cat3], separation := .temporaryShortage true } : Approval).covers .cat1
#guard !({ categories := [.cat1, .cat3], separation := .temporaryShortage false } : Approval).covers .cat1

-- Art. 56: dates.
#guard !applies ⟨2011, 3, 3⟩
#guard applies ⟨2011, 3, 4⟩
#guard !applies ⟨2020, 12, 31⟩ true
#guard applies ⟨2021, 1, 1⟩ true

end EuLaw.Food.AnimalByProductsTests
