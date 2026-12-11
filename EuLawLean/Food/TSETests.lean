import EuLawLean.Food.TSE

/-!
# Tests for the TSE Regulation (EC) No 999/2001

Realistic cases for Arts. 1, 3, 5 to 8, 12, 13, 15, 16 and 26 and Annexes II to V, VII and
VIII.
-/

namespace EuLaw.Food.TSETests

open EuLaw.Time EuLaw.Food.TSE

-- Art. 1(2): cosmetics are out of scope; a research sample kept in the lab too.
#guard !inScope ⟨false, true, some .cosmeticMedicinalDevice, false⟩
#guard !inScope ⟨false, true, some .researchProduct, false⟩
#guard inScope ⟨true, false, none, false⟩
#guard !inScope ⟨true, false, some .researchAnimal, false⟩

-- Annex II, Chapter C: fixtures for three countries.
def oldEpidemic : CountryFacts :=
  { decided := true, riskAnalysis := true, surveillanceA := false, surveillanceB := true,
    indigenousCase := true, importedCasesDestroyed := true, youngestCaseBornYearsAgo := 15,
    awarenessInPlace := true, awarenessYears := 20, feedBanInPlace := true, feedBanYears := 20,
    casesControlled := true }
def recentCase : CountryFacts := { oldEpidemic with youngestCaseBornYearsAgo := 6 }
def newFeedBan : CountryFacts :=
  { oldEpidemic with indigenousCase := false, feedBanYears := 5, surveillanceA := true, surveillanceB := false }
def noApplication : CountryFacts := { oldEpidemic with decided := false }

#guard classify oldEpidemic == .negligible
#guard classify recentCase == .controlled
#guard classify newFeedBan == .controlled
#guard classify { newFeedBan with feedBanYears := 8 } == .controlled
#guard classify { newFeedBan with feedBanYears := 8, surveillanceB := true } == .negligible
#guard classify noApplication == .undetermined
#guard classify { recentCase with casesControlled := false } == .undetermined
#guard classify { oldEpidemic with awarenessYears := 6 } == .controlled

-- Art. 5(2): decision six months after complete information; Art. 5(6): three months.
#guard decisionDeadline ⟨2026, 3, 15⟩ == ⟨2026, 9, 15⟩
#guard decisionDeadline ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩
#guard art5_6Applies ⟨2026, 1, 10⟩ none ⟨2026, 4, 11⟩
#guard !art5_6Applies ⟨2026, 1, 10⟩ none ⟨2026, 4, 10⟩
#guard !art5_6Applies ⟨2026, 1, 10⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩

-- Art. 6(1a) and Annex III: testing by subpopulation and age in months.
#guard mustTest .emergencySlaughter 25 false
#guard !mustTest .emergencySlaughter 24 false
#guard !mustTest .healthySlaughter 28 false
#guard mustTest .healthySlaughter 31 false
#guard mustTest .fallenStock 48 false
#guard !mustTest .fallenStock 48 true
#guard !mustTest .killedForDestruction 60 false
#guard remoteDerogationLawful 50000 500000
#guard !remoteDerogationLawful 50001 500000
-- C-562/08: the German rule tests a healthy 28-month steer that the Regulation does not require.
#guard muellerFleischRule .healthySlaughter 28 && !mustTest .healthySlaughter 28 false
-- Art. 6(1b) and (4).
#guard revisionEligible true 6 7
#guard !revisionEligible true 5 7
#guard reportDeadline 2026 == ⟨2027, 3, 31⟩
#guard summaryDeadline ⟨2027, 3, 31⟩ == ⟨2027, 6, 30⟩

-- Art. 7 and Annex IV: the feed ban.
def full : Conditions := ⟨true, false⟩
def calfReplacer : Feed := { ingredients := [⟨.milk, .bovine⟩, ⟨.pap, .fish⟩], milkReplacer := true }
def dairyRation : Feed := { ingredients := [⟨.milk, .bovine⟩, ⟨.eggs, .poultry⟩, ⟨.collagenGelatine, .porcine⟩] }
def mbmRation : Feed := { ingredients := [⟨.milk, .bovine⟩, ⟨.pap, .bovine⟩] }
def broilerFeed : Feed := { ingredients := [⟨.pap, .porcine⟩, ⟨.pap, .insect⟩, ⟨.calciumPhosphate, .porcine⟩] }
def pigFeed : Feed := { ingredients := [⟨.pap, .poultry⟩, ⟨.bloodProducts, .porcine⟩] }

#guard feedAllowed (.ruminant true) full calfReplacer
#guard !feedAllowed (.ruminant false) full calfReplacer
#guard !feedAllowed (.ruminant true) ⟨false, false⟩ calfReplacer
#guard feedAllowed (.ruminant false) ⟨false, false⟩ dairyRation
#guard !feedAllowed (.ruminant false) full mbmRation
#guard feedAllowed .poultry full broilerFeed
#guard !feedAllowed .porcine full broilerFeed
#guard feedAllowed .porcine full pigFeed
#guard !feedAllowed .poultry full pigFeed
#guard feedAllowed .aquaculture full broilerFeed
#guard !feedAllowed .otherFarmed full broilerFeed
-- Fur animals and pets are outside Chapter I(b): ruminant meal is not banned for them.
#guard feedAllowed .fur ⟨false, false⟩ mbmRation
#guard feedAllowed .nonFarmed ⟨false, false⟩ mbmRation
-- Ruminant blood products: banned for every farmed animal except fur animals.
#guard !allowed .porcine false full ⟨.bloodProducts, .bovine⟩
#guard allowed .porcine false full ⟨.bloodProducts, .porcine⟩
-- Phosphates: banned for ruminants, allowed with conditions for pigs.
#guard !allowed (.ruminant false) false full ⟨.calciumPhosphate, .porcine⟩
#guard allowed .porcine false full ⟨.calciumPhosphate, .bovine⟩
-- Bone spicules in plant feed (Chapter II(e)): only after the risk assessment.
#guard !allowed (.ruminant false) false full ⟨.boneSpicules, .bovine⟩
#guard allowed (.ruminant false) false ⟨false, true⟩ ⟨.boneSpicules, .bovine⟩

-- Art. 7(4): undetermined-risk export or storage.
def mbmForPigs : FeedConsignment := ⟨true, true, false, true, true⟩
def dogFood : FeedConsignment := ⟨false, true, true, true, true⟩
#guard !art7_4Allowed .undetermined false mbmForPigs
#guard art7_4Allowed .undetermined true mbmForPigs
#guard art7_4Allowed .controlled false mbmForPigs
#guard art7_4Allowed .undetermined false dogFood

-- Annex V: SRM.
def controlledMS : Origin := ⟨.controlled, true⟩
def negligibleMS : Origin := ⟨.negligible, true⟩
#guard isSRM .bovine controlledMS 13 false .brain
#guard !isSRM .bovine controlledMS 12 false .brain
#guard !isSRM .bovine controlledMS 13 false .mandible
#guard isSRM .bovine controlledMS 2 false .smallIntestineLast4m
#guard !isSRM .bovine controlledMS 40 false .vertebralExcluded
#guard isSRM .bovine controlledMS 31 false .dorsalRootGanglia
#guard isSRM .bovine negligibleMS 13 false .spinalCord
#guard !isSRM .bovine negligibleMS 40 false .vertebralColumn
#guard !isSRM .bovine negligibleMS 40 false .mesentery
#guard isSRM .caprine negligibleMS 9 true .skull
#guard !isSRM .caprine negligibleMS 9 false .skull
#guard !isSRM .cervid controlledMS 40 false .brain
#guard !isSRM .bovine controlledMS 40 false .tongue

-- Art. 8(1), (2) and Annex V, point 4.4.
#guard !srmUseAllowed annexXAlternativeTests none false .humanFood
#guard !srmUseAllowed annexXAlternativeTests (some "any test") true .farmedFeed
#guard srmUseAllowed annexXAlternativeTests none false .disposal

-- Annex V, point 10.
def wholeCarcass : Consignment := ⟨false, [.vertebralColumn], true, false⟩
def heads : Consignment := ⟨true, [.skull, .brain], false, false⟩
#guard dispatchAllowed wholeCarcass
#guard !dispatchAllowed heads
#guard dispatchAllowed { heads with destinationAgreed := true }
#guard !exportAllowed wholeCarcass
#guard exportAllowed { wholeCarcass with srm := [] }

-- Art. 8 with the General Food Law: safe food derived from SRM is still blocked.
#guard !foodMayBePlaced ⟨false, false⟩ true
#guard foodMayBePlaced ⟨false, false⟩ false
#guard !foodMayBePlaced ⟨false, true⟩ false

-- Arts. 3(1)(h), (l) and 12.
#guard suspected false false true
#guard suspected true true false
#guard !suspected true false false
#guard isRapidTest true 24
#guard !isRapidTest true 48
#guard otherAnimalRestricted .bovine .bovine false false
#guard !otherAnimalRestricted .bovine .ovine false false
#guard !otherAnimalRestricted .bovine .bovine true false
#guard !suspectMeasureLawful .movementRestriction true
#guard suspectMeasureLawful .movementRestriction false

-- Art. 13, Annex I point 2(b) and Annex VII: cohort and progeny of a cow confirmed in 2026.
def daisy : Bovine := { id := 1, birth := ⟨2019, 4, 10⟩, herd := 7 }
def herdMate : Bovine := { id := 2, birth := ⟨2020, 2, 1⟩, herd := 7 }
def olderMate : Bovine := { id := 3, birth := ⟨2018, 3, 1⟩, herd := 7 }
def otherHerd : Bovine := { id := 4, birth := ⟨2019, 5, 1⟩, herd := 9 }
def fedTogether : Bovine := { id := 5, birth := ⟨2017, 1, 1⟩, herd := 3, rearedWithCase := true }
def calf : Bovine := { id := 6, birth := ⟨2024, 9, 1⟩, herd := 7, dam := some 1 }
def oldCalf : Bovine := { id := 7, birth := ⟨2022, 1, 1⟩, herd := 7, dam := some 1 }
def onset : Date := ⟨2026, 3, 1⟩

#guard inCohort daisy herdMate
#guard !inCohort daisy olderMate
#guard !inCohort daisy otherHerd
#guard inCohort daisy fedTogether
#guard !inCohort daisy daisy
#guard isAtRiskProgeny daisy true onset calf
#guard !isAtRiskProgeny daisy true onset oldCalf
#guard cullDecision false true true false true false == .spare
#guard cullDecision false true false true true true == .defer
#guard cullDecision false true false false true true == .kill
#guard cullDecision false false false false false false == .notAtRisk
#guard compensationDue .atRiskKilled && !compensationDue .other

-- Art. 15(2) and Annex VIII, Chapter B.
#guard progenyBanned true ⟨2024, 9, 1⟩ onset
#guard !progenyBanned true ⟨2023, 9, 1⟩ onset
#guard !progenyBanned false ⟨2025, 9, 1⟩ onset

-- Art. 16.
#guard Product.unrestricted .milkDairy && !Product.unrestricted .freshMeat
#guard !art16_2Allowed .controlled true false
#guard art16_2Allowed .negligible false false
#guard art16_3BovineAllowed ⟨2001, 1, 1⟩ ⟨2009, 1, 1⟩ 7
#guard !art16_3BovineAllowed ⟨2001, 1, 1⟩ ⟨2008, 12, 31⟩ 10
#guard !art16_3BovineAllowed ⟨2001, 1, 1⟩ ⟨2012, 1, 1⟩ 6
def goodMeat : MeatConditions := ⟨true, true, true, true, true⟩
#guard art16_3RuminantFoodAllowed .undetermined .freshMeat goodMeat true
#guard !art16_3RuminantFoodAllowed .undetermined .other goodMeat true
#guard !art16_3RuminantFoodAllowed .undetermined .freshMeat goodMeat false
#guard art16_3RuminantFoodAllowed .controlled .other goodMeat false
-- Art. 16(4): a steer that spent 30 hours in an undetermined-risk region.
#guard movedCategory .negligible [(.undetermined, 30), (.controlled, 10)] false == .undetermined
#guard movedCategory .negligible [(.undetermined, 20), (.controlled, 48)] false == .controlled
#guard movedCategory .negligible [(.undetermined, 30)] true == .negligible

-- Art. 26.
#guard Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing) == ⟨2001, 6, 1⟩
#guard applicationDate == ⟨2001, 7, 1⟩

end EuLaw.Food.TSETests
