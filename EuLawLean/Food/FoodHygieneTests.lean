import EuLawLean.Food.FoodHygiene

/-!
# Tests for Regulation (EC) No 852/2004

Realistic cases for Arts. 1, 2, 4, 5, 6, 8, 10, 13 and 18 and Annex II Chapters IX and XII.
-/

namespace EuLaw.Food.FoodHygieneTests

open EuLaw.Time EuLaw.Food.FoodHygiene

-- Art. 1(2)(a): a family growing vegetables for its own table.
#guard applies { exclusion := some .privatePrimaryProduction } = false
-- Art. 1(2)(c): a farmer selling a few crates of apples to the village shop; national rules apply.
#guard nationalRulesRequired { exclusion := some .directSupplySmallPrimary } = true
-- Art. 1(2)(d): a tannery handling hides only for gelatine production.
#guard applies { exclusion := some .gelatineRawMaterialCollector } = false
-- A restaurant.
#guard applies {} = true

-- Art. 2(1)(m): smoked salmon is processed; frozen sliced salmon is not.
#guard processed [.cutting, .smoking] = true
#guard processed [.cutting, .freezing] = false
-- Art. 2(1)(i): clean seawater may be used to wash fishery products on board.
#guard Water.primaryProductionOk .cleanSeawater = true
#guard Water.primaryProductionOk .other = false

-- Art. 4(1), Annex I Part A point 1(a): sorting potatoes on the farm stays under Annex I.
#guard annexFor { atPlaceOfProduction := true } = .annexIPartA
-- Annex I Part A point 1(c): a fisherman delivering his catch to the auction hall.
#guard annexFor { deliveryToEstablishment := true, plantFisheryOrGame := true } = .annexIPartA
-- Art. 4(2): a dairy farmer delivering milk (not plant, fishery or game) to a dairy: Annex II.
#guard annexFor { deliveryToEstablishment := true } = .annexII
-- Art. 4(2): a bakery.
#guard annexFor {} = .annexII

-- Art. 5(3): a grain farmer needs no HACCP procedure; a sandwich bar does.
#guard haccpRequired { primaryProduction := true } = false
#guard haccpRequired {} = true
-- Art. 5(2): a procedure without corrective actions.
#guard HaccpProcedure.compliant { implemented := [.hazardAnalysis, .criticalControlPoints, .criticalLimits, .monitoring, .verification, .documentation] } = false
-- Art. 5(5): a small butcher using a sector HACCP guide.
#guard HaccpProcedure.compliant { implemented := principles, source := .guide } = true
-- Art. 5(2), last subparagraph: a new recipe introduced without review.
#guard HaccpProcedure.compliant { implemented := principles, modifiedSinceReview := true } = false
#guard HaccpProcedure.compliant { implemented := principles, modifiedSinceReview := true, reviewedAfterModification := true } = true

-- Art. 6(2): a café: registration, no approval.
def cafe : Establishment := { stages := [.catering] }
#guard needsRegistration cafe = true
#guard needsApproval cafe = false
#guard adminOk cafe { notified := true } = true
#guard adminOk cafe {} = false
-- Art. 6(3)(b): a fish processing plant under 853/2004.
def fishPlant : Establishment := { animalOrigin := some { products := [.fisheryProducts], operations := [.handling] } }
#guard needsApproval fishPlant = true
#guard needsRegistration fishPlant = true
#guard adminOk fishPlant { notified := true, approved := true, onSiteVisits := 2 } = true
#guard adminOk fishPlant { notified := true, approved := true } = false
-- Art. 6(3)(b): a honey packer (no Annex III requirements): registration only.
def honeyPacker : Establishment := { animalOrigin := some { products := [.otherAnimalOrigin], operations := [.handling] } }
#guard needsApproval honeyPacker = false
#guard needsRegistration honeyPacker = true
-- Art. 6(3)(a): a sprout producer where national law requires approval.
#guard needsApproval { stages := [.primaryProduction], nationalApproval := true } = true

-- Art. 8(3): a national guide for fruit growers ignoring Annex I Part B.
#guard NationalGuide.forwardable { consulted := true, codexRegard := true, primaryProduction := true, practicable := true, suitable := true } = false
#guard NationalGuide.forwardable { consulted := true, codexRegard := true, practicable := true, suitable := true } = true

-- Art. 10: a third-country cannery complying with Arts. 3 to 6.
#guard hygieneRequirementsMet importArticles (fun _ => true) = true

-- Art. 13(6), (7): notification received on 15 March 2026, traditional methods: earliest 15 July 2026.
#guard (earliestAdoption ⟨2026, 3, 15⟩ .traditionalMethods true).key = 20260715
-- Art. 13(4)(b), (6): construction adaptation, four months requested: earliest 15 August 2026.
#guard (earliestAdoption ⟨2026, 3, 15⟩ .other true).key = 20260815
#guard mayAdoptAdaptation ⟨2026, 3, 15⟩ ⟨2026, 8, 1⟩ .other .constructionLayoutEquipment true false false = false
#guard mayAdoptAdaptation ⟨2026, 3, 15⟩ ⟨2026, 8, 15⟩ .other .constructionLayoutEquipment true false false = true
-- Art. 13(7)(b): the Commission signalled comments: only a decision allows adoption.
#guard mayAdoptAdaptation ⟨2026, 3, 15⟩ ⟨2026, 12, 1⟩ .traditionalMethods .otherRequirement false false true = false
#guard mayAdoptAdaptation ⟨2026, 3, 15⟩ ⟨2026, 12, 1⟩ .traditionalMethods .otherRequirement false true true = true

-- Art. 18: entry into force 20 May 2004; application 1 January 2006.
#guard inForce.key = 20040520
#guard (applicationDate inForce).key = 20060101
#guard (applicationDate ⟨2005, 3, 1⟩).key = 20060901

-- Annex II Chapter IX point 5: chilled ready meals unloaded at the shop door for ten minutes.
#guard coldChainOk true [⟨.transport, true, false⟩, ⟨.display, true, false⟩] = true
-- A pallet of yoghurt forgotten on the loading dock overnight.
#guard coldChainOk true [⟨.other, false, true⟩] = false
-- Dry pasta: no cold chain duty.
#guard coldChainOk false [⟨.other, false, false⟩] = true

-- Annex II Chapter XII: a kitchen porter supervised on the job; a HACCP lead without training.
#guard Staff.trainingOk { handlesFood := true, supervisedOrTrained := true } = true
#guard Staff.trainingOk { handlesFood := true, supervisedOrTrained := true, haccpResponsible := true } = false

end EuLaw.Food.FoodHygieneTests
