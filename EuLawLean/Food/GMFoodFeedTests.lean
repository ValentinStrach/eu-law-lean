import EuLawLean.Food.GMFoodFeed

/-!
# Tests for Regulation (EC) No 1829/2003 on genetically modified food and feed

Realistic cases for Arts. 2(5), 3, 4, 5 to 7, 11, 12, 13, 15, 16, 24, 25, 28, 47 and 49.
-/

namespace EuLaw.Food.GMFoodFeedTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.GMFoodFeed

-- Art. 49: in force 7 November 2003, applicable from 18 April 2004.
#guard published.addDays 20 = entryIntoForce
#guard published.addMonths 6 = applicationDate
#guard Date.ofDays transitionalEnd = ⟨2007, 4, 18⟩

-- Art. 2(5) and C-442/09 point 1: a transgenic maize plant is a GMO; its pollen, no longer
-- capable of reproduction, is not.
def btMaize : EuLaw.Environment.GMO.Organism := { techniques := [.recombinantNucleicAcid] }
#guard isGMO btMaize true
#guard !isGMO btMaize false

-- Art. 2(5): a conventionally mutagenised variety is excluded via Annex I B of Dir 2001/18.
def oldMutant : EuLaw.Environment.GMO.Organism :=
  { techniques := [.mutagenesis { conventionalLongSafetyRecord := true }] }
#guard !isGMO oldMutant true

-- Art. 3(1)(c) and C-442/09 point 2: honey containing GM pollen is in scope.
def honey : Product := { sector := .food, containsIngredientFromGMO := true }
#guard honey.inScope
#guard !({ sector := .food } : Product).inScope
-- Art. 15(1)(c): soybean meal produced from GM soya.
#guard ({ sector := .feed, producedFromGMO := true } : Product).inScope

-- Arts. 4(1), 4(3), 16(1): requirements.
def safe : SafetyFacts := ⟨false, false, false, false⟩
#guard authorisable .food safe true true
#guard !authorisable .food safe false true
#guard !authorisable .food safe true false
#guard !authorisable .feed { safe with impairsAnimalProducts := true } true true
#guard authorisable .food { safe with impairsAnimalProducts := true } true true
#guard !authorisable .food { safe with adverseEffects := true } true true

-- Art. 5(2)(a)(i): application received Monday 2 March 2026, acknowledgement by Monday 16 March.
#guard Date.ofDays (acknowledgementDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 3, 16⟩

-- Art. 6(1): six months from 2 March 2026 is Wednesday 2 September 2026.
#guard Date.ofDays (opinionTarget [] ⟨2026, 3, 2⟩ 0) = ⟨2026, 9, 2⟩
-- Extended by 45 days awaiting supplementary information: 16 October 2026 (a Friday).
#guard Date.ofDays (opinionTarget [] ⟨2026, 3, 2⟩ 45) = ⟨2026, 10, 16⟩
-- Art. 6(4): national authority opinion three months from 10 March 2026.
#guard Date.ofDays (nationalOpinionDeadline [] ⟨2026, 3, 10⟩) = ⟨2026, 6, 10⟩
-- Art. 6(7): public comments 30 days from Thursday 3 September 2026: Monday 5 October.
#guard Date.ofDays (publicCommentDeadline [] ⟨2026, 9, 3⟩) = ⟨2026, 10, 5⟩
-- Art. 7(1): draft decision three months after the opinion of 2 September 2026: Wednesday
-- 2 December 2026.
#guard Date.ofDays (draftDecisionDeadline [] ⟨2026, 9, 2⟩) = ⟨2026, 12, 2⟩
#guard Date.ofDays (indicativeDraftDeadline [] ⟨2026, 3, 2⟩ 0) = ⟨2026, 12, 2⟩
-- Order: acknowledgement, opinion target, draft decision.
#guard acknowledgementDeadline [] ⟨2026, 3, 2⟩ < opinionTarget [] ⟨2026, 3, 2⟩ 0
#guard opinionTarget [] ⟨2026, 3, 2⟩ 0 < indicativeDraftDeadline [] ⟨2026, 3, 2⟩ 0

-- Arts. 7(5) and 11: an authorisation of 15 July 2016 lapses after 15 July 2026.
def soy : Authorisation :=
  { product := "MON 87701 soybean", sector := .food, holder := "Holder NV",
    uniqueId := some "XYZ-ØØØØ1-1", start := ⟨2016, 7, 15⟩ }
#guard Date.ofDays soy.expiry = ⟨2026, 7, 15⟩
#guard soy.validOn ⟨2026, 7, 15⟩ false
#guard !soy.validOn ⟨2026, 7, 16⟩ false
-- Art. 11(1): renewal application on 15 July 2025 is timely; on 16 July 2025 it is late.
#guard soy.renewalTimely ⟨2025, 7, 15⟩
#guard !soy.renewalTimely ⟨2025, 7, 16⟩
-- Art. 11(4): automatic extension while the Commission has not decided.
#guard automaticallyExtended true true false
#guard !automaticallyExtended true false false
#guard soy.validOn ⟨2026, 12, 11⟩ (automaticallyExtended true true false)
-- Art. 11(1): the renewal runs to 15 July 2036.
#guard Date.ofDays soy.renew.expiry = ⟨2036, 7, 15⟩

-- Art. 28: register lookups.
def register : Register := [soy, { soy with sector := .feed, start := ⟨2020, 1, 10⟩ }]
#guard register.authorised "MON 87701 soybean" .feed ⟨2026, 12, 11⟩
#guard !register.authorised "MON 87701 soybean" .food ⟨2026, 12, 11⟩
#guard !register.authorised "unknown maize" .food ⟨2026, 12, 11⟩

-- Arts. 4(2), 47 and C-442/09 point 3.
def traces : Presence := ⟨10, true, true⟩
def opinion : TransitionalFacts := ⟨true, true, true⟩
#guard !mayPlaceOnMarket ⟨2026, 12, 11⟩ traces false false opinion
#guard mayPlaceOnMarket ⟨2026, 12, 11⟩ traces true true opinion
#guard !mayPlaceOnMarket ⟨2026, 12, 11⟩ traces true false opinion
#guard mayPlaceOnMarket ⟨2026, 12, 11⟩ ⟨0, false, false⟩ false false opinion
-- Art. 47: tolerated on 18 April 2007, not on 19 April 2007 nor before 18 April 2004.
#guard mayPlaceOnMarket ⟨2007, 4, 18⟩ traces false false opinion
#guard !mayPlaceOnMarket ⟨2007, 4, 19⟩ traces false false opinion
#guard !mayPlaceOnMarket ⟨2004, 4, 17⟩ traces false false opinion
#guard !mayPlaceOnMarket ⟨2005, 6, 1⟩ ⟨60, true, true⟩ false false opinion
#guard !mayPlaceOnMarket ⟨2005, 6, 1⟩ traces false false { opinion with notRejected := false }

-- Arts. 12 and 13: chocolate bar with GM soya lecithin used on purpose.
def lecithinGM : Ingredient := ⟨"soya lecithin", "soya", .producedFromGMO, ⟨10000, false, false⟩⟩
def sugar : Ingredient := ⟨"sugar", "sugar beet", .producedFromGMO, ⟨0, false, false⟩⟩
#guard foodLabellingRequired true [sugar, lecithinGM]
#guard labelEntries .food [sugar, lecithinGM] =
  [("soya lecithin", "produced from genetically modified soya")]
-- Art. 12(1): not delivered as such to the final consumer or mass caterers.
#guard !foodLabellingRequired false [sugar, lecithinGM]
-- Art. 12(2): 0.7 % adventitious with steps shown: no label; 0.95 %: label.
def flour (bp : Nat) : Ingredient := ⟨"maize flour", "maize", .containsGMO, ⟨bp, true, true⟩⟩
#guard !foodLabellingRequired true [flour 70]
#guard !foodLabellingRequired true [flour 90]
#guard foodLabellingRequired true [flour 95]
#guard labelEntries .food [flour 95] = [("maize flour", "genetically modified")]
-- Art. 13(1)(e): sweets in a container of 8 cm2; a 25 cm2 pack.
#guard displayNextToFood true 800
#guard !displayNextToFood true 2500
#guard displayNextToFood false 2500
-- Art. 13(2): high-oleic soybean oil differs in composition.
#guard ({ differsFromCounterpart := true, ethicalOrReligiousConcerns := false,
          noCounterpart := false } : AdditionalParticulars).required
#guard !(⟨false, false, false⟩ : AdditionalParticulars).required

-- Arts. 24 and 25: compound feed with GM soybean meal and maize gluten traces.
def soyMeal : Ingredient := ⟨"soybean meal", "soya", .producedFromGMO, ⟨10000, false, false⟩⟩
def gluten : Ingredient := ⟨"maize gluten feed", "maize", .producedFromGMO, ⟨50, true, true⟩⟩
#guard feedLabellingRequired [soyMeal, gluten]
#guard !feedLabellingRequired [gluten]
#guard labelEntries .feed [soyMeal, gluten] =
  [("soybean meal", "produced from genetically modified soya")]
#guard labelEntries .feed [⟨"maize grain", "maize", .containsGMO, ⟨10000, false, false⟩⟩] =
  [("maize grain", "genetically modified maize")]

end EuLaw.Food.GMFoodFeedTests
