import EuLawLean.Environment.Waste

/-! Tests for Directive 2008/98/EC (Waste Framework Directive), consolidated 02008L0098-20251016. -/

namespace EuLaw.Environment.Waste

open EuLaw.Time

/-! ### Art. 2: scope -/

#guard ({ material := .radioactiveWaste } : ScopeFacts).excluded
#guard ({ material := .landInSitu } : ScopeFacts).excluded
#guard ({ material := .wasteWaters, coveredByOtherUnionLaw := true } : ScopeFacts).excluded
#guard !({ material := .wasteWaters } : ScopeFacts).excluded
#guard ({ material := .animalByProducts false, coveredByOtherUnionLaw := true } : ScopeFacts).excluded
#guard !({ material := .animalByProducts true, coveredByOtherUnionLaw := true } : ScopeFacts).excluded
#guard !({ material := .relocatedSediments } : ScopeFacts).excluded
#guard ({ material := .relocatedSediments, provedNonHazardous := true } : ScopeFacts).excluded
#guard !({ material := .other, coveredByOtherUnionLaw := true } : ScopeFacts).excluded

/-! ### Art. 3(1), Art. 5 and C-9/00 Palin Granit -/

-- A holder throwing away packaging discards it.
#guard ({ discards := true } : HolderConduct).meetsDefinition
#guard !({} : HolderConduct).meetsDefinition
-- C-9/00: leftover quarry stone stored indefinitely awaiting possible use.
#guard ({ storedIndefinitelyAwaitingPossibleUse := true } : HolderConduct).meetsDefinition

/-- Blast furnace slag sold under contract to cement works, used as is. -/
private def slag : ByProductFacts := {
  productionResidue := true
  furtherUseCertain := true
  usableWithoutFurtherProcessing := true
  integralPartOfProduction := true
  furtherUseLawful := true }

#guard slag.isByProduct
#guard !({ slag with furtherUseCertain := false }).isByProduct
#guard !({ slag with usableWithoutFurtherProcessing := false }).isByProduct
#guard !({ slag with integralPartOfProduction := false }).isByProduct
#guard !({ slag with furtherUseLawful := false }).isByProduct
#guard !({ slag with productionResidue := false }).isByProduct
-- C-9/00: indefinite storage defeats certainty of use.
#guard !({ slag with storedIndefinitelyAwaitingPossibleUse := true }).isByProduct

-- A by-product is not waste even where the holder hands it over.
#guard !({ conduct := { discards := true }, byProduct := some slag } : Item).isWaste
#guard ({ conduct := { discards := true },
          byProduct := some { slag with furtherUseCertain := false } } : Item).isWaste
-- C-9/00: indefinite storage recorded on the holder's conduct defeats the by-product claim.
#guard ({ conduct := { storedIndefinitelyAwaitingPossibleUse := true },
          byProduct := some slag } : Item).isWaste

/-! ### Art. 6 and C-60/18 Tallinna Vesi -/

/-- Treated sewage sludge meeting the four conditions. -/
private def sludge : EndOfWasteFacts := {
  underwentRecovery := true
  specificPurpose := true
  marketOrDemand := true
  technicalAndProductRequirements := true
  noOverallAdverseImpact := true
  criteria := .none
  criteriaSatisfied := false }

#guard sludge.conditionsMet
-- C-60/18: no criteria at Union or national level and no decision: no recognition.
#guard !sludge.recognised
#guard ({ sludge with criteria := .caseByCase, criteriaSatisfied := true }).recognised
#guard ({ sludge with criteria := .national, criteriaSatisfied := true }).recognised
#guard !({ sludge with criteria := .union, criteriaSatisfied := false }).recognised
#guard !({ sludge with criteria := .union, marketOrDemand := false,
                       criteriaSatisfied := true }).recognised
#guard CriteriaLevel.applicable true true true == .union
#guard CriteriaLevel.applicable false true true == .national
#guard CriteriaLevel.applicable false false true == .caseByCase
#guard CriteriaLevel.applicable false false false == .none
#guard !({ conduct := { discards := true },
           endOfWaste := some { sludge with criteria := .national, criteriaSatisfied := true } }
          : Item).isWaste
#guard ({ conduct := { discards := true }, endOfWaste := some sludge } : Item).isWaste

/-! ### Art. 3(2), Annex III and Art. 7 -/

-- HP 7: 0.1 % of a Carc. 1B substance is enough, 0.09 % is not; Carc. 2 needs 1 %.
#guard ({ carcinogenic := [(.cat1B, 10)] } : Constituents).hp7
#guard !({ carcinogenic := [(.cat1B, 9)] } : Constituents).hp7
#guard !({ carcinogenic := [(.cat2, 99)] } : Constituents).hp7
-- HP 7: no summation of individual substances.
#guard !({ carcinogenic := [(.cat2, 60), (.cat2, 60)] } : Constituents).hp7
-- HP 10: Repr. 1A at 0.3 %, Repr. 2 at 3 %.
#guard ({ reprotoxic := [(.cat1A, 30)] } : Constituents).hp10
#guard !({ reprotoxic := [(.cat2, 299)] } : Constituents).hp10
-- HP 11: Muta. 2 at 1 %.
#guard ({ mutagenic := [(.cat2, 100)] } : Constituents).hp11
-- HP 8: 5 % of H314 substances, each above the 1 % cut-off.
#guard ({ skinCorr1BC := [300, 200] } : Constituents).hp8
#guard !({ skinCorr1BC := [300, 150, 90, 90] } : Constituents).hp8
-- HP 4 applies to 2 % Skin Corr. 1A, but not when HP 8 is triggered.
#guard ({ skinCorr1A := [200] } : Constituents).hp4
#guard !({ skinCorr1A := [600] } : Constituents).hp4
#guard ({ skinCorr1A := [600] } : Constituents).hp8
#guard ({ eyeDam1 := [1000] } : Constituents).hp4
#guard ({ irritant := [1500, 500] } : Constituents).hp4
#guard !({ irritant := [1500, 400] } : Constituents).hp4
-- HP 14: H420 at 0.1 %; weighted chronic sum: 0.25 % of H410 times 100 reaches 25 %.
#guard ({ h420 := [10] } : Constituents).hp14
#guard ({ h410 := [25] } : Constituents).hp14
#guard !({ h410 := [24] } : Constituents).hp14
#guard ({ h411 := [250] } : Constituents).hp14
#guard !({ h413 := [2499] } : Constituents).hp14
#guard ({ h413 := [2500] } : Constituents).hp14
#guard ({ h400 := [2500] } : Constituents).hp14
-- Annex III and Art. 3(2): an inert profile is non-hazardous, a lead battery paste is not.
#guard !isHazardous ({} : Constituents).properties
#guard isHazardous ({ reprotoxic := [(.cat1A, 500)], h410 := [100] } : Constituents).properties
#guard ({ reprotoxic := [(.cat1A, 500)], h410 := [100] } : Constituents).properties == [.hp10, .hp14]
#guard isHazardous ({ otherProperties := [.hp3] } : Constituents).properties

-- Art. 7(2) to (4).
#guard ({ listedAsHazardous := false, properties := [.hp14] } : ListedWaste).mayBeTreatedAsHazardous
#guard ({ listedAsHazardous := true, properties := [] } : ListedWaste).mayBeTreatedAsNonHazardous
#guard !({ listedAsHazardous := true, properties := [],
           propertiesLostByDilution := true } : ListedWaste).mayBeTreatedAsNonHazardous
#guard !({ listedAsHazardous := true, properties := [.hp8] } : ListedWaste).mayBeTreatedAsNonHazardous

/-! ### Art. 4: waste hierarchy -/

#guard ({ chosen := .recycling, bestAvailable := .recycling } : HierarchyChoice).lawful
#guard ({ chosen := .preparingForReuse, bestAvailable := .recycling } : HierarchyChoice).lawful
#guard !({ chosen := .disposal, bestAvailable := .recycling } : HierarchyChoice).lawful
-- Contaminated mixed plastics sent to energy recovery on a life-cycle assessment.
#guard ({ chosen := .otherRecovery, bestAvailable := .recycling,
          lifeCycleJustified := true } : HierarchyChoice).lawful

/-! ### Arts. 8 and 8a: extended producer responsibility -/

#guard ({ rolesDefined := true, targetsSet := true, reportingSystem := true,
          equalTreatment := true } : SchemeSetup).compliant
#guard !({ rolesDefined := true, targetsSet := true, reportingSystem := false,
           equalTreatment := true } : SchemeSetup).compliant
#guard ({ coverageNotCherryPicked := true, collectionAvailable := true, financialMeans := true,
          selfControl := true, publicInformation := true } : ProducerSide).compliant
#guard !EPRBasis.weee.fullCostCoverageApplies
#guard EPRBasis.textiles.fullCostCoverageApplies
#guard minimumProducerShareBp .unionLaw ⟨2010, 1, 1⟩ == 8000
#guard minimumProducerShareBp .nationalOnly ⟨2018, 7, 3⟩ == 5000
#guard minimumProducerShareBp .nationalOnly ⟨2018, 7, 4⟩ == 8000
-- A national scheme from 2005 may lower producers to 60 %, but not below its previous 70 %.
#guard ({ source := .nationalOnly, established := ⟨2005, 1, 1⟩, producerShareBp := 6000,
          remainderByWasteProducersOrDistributors := true, previousShareBp := 5500 }
          : CostDerogation).compliant
#guard !({ source := .nationalOnly, established := ⟨2005, 1, 1⟩, producerShareBp := 6000,
           remainderByWasteProducersOrDistributors := true, previousShareBp := 7000 }
           : CostDerogation).compliant
#guard !({ source := .unionLaw, established := ⟨2020, 1, 1⟩, producerShareBp := 7900,
           remainderByWasteProducersOrDistributors := true } : CostDerogation).compliant
#guard !({ source := .unionLaw, established := ⟨2020, 1, 1⟩, producerShareBp := 8500,
           remainderByWasteProducersOrDistributors := false } : CostDerogation).compliant
#guard existingSchemeDeadline .batteries == ⟨2025, 8, 18⟩
#guard existingSchemeDeadline .other == ⟨2023, 1, 5⟩

/-! ### Textiles: Arts. 3(4b), 22a, 22b, 22d and 41 -/

#guard ({ limb := some .ownBrandManufacturer } : TextileOperator).isProducer
#guard !({ limb := some .ownBrandManufacturer, selfEmployedTailor := true } : TextileOperator).isProducer
#guard !({ limb := some .firstSupplier, onlyUsedOrDerivedProducts := true } : TextileOperator).isProducer
#guard !({ limb := none } : TextileOperator).isProducer
#guard ({ limb := some .distanceSeller } : TextileOperator).mustAppointRepresentative true
#guard !({ limb := some .ownBrandReseller } : TextileOperator).mustAppointRepresentative true
-- Art. 41: 8 employees, EUR 1.5 million turnover, EUR 1 million balance sheet.
#guard isMicroEnterprise 8 150000000 100000000
#guard !isMicroEnterprise 10 150000000 100000000
-- Under the "and" reading, EUR 2.5 million turnover excludes the enterprise even with a small
-- balance sheet; an "or" reading would keep it micro.
#guard !isMicroEnterprise 8 250000000 100000000
#guard !textileRulesApply true ⟨2029, 4, 16⟩
#guard textileRulesApply true ⟨2029, 4, 17⟩
#guard textileRulesApply false ⟨2028, 4, 17⟩
#guard !textileRulesApply false ⟨2025, 10, 15⟩
#guard costCoverageStart true ⟨2027, 6, 17⟩ == ⟨2025, 10, 16⟩
#guard costCoverageStart false ⟨2027, 6, 17⟩ == ⟨2027, 6, 17⟩
#guard costCoverageStart false ⟨2028, 9, 1⟩ == ⟨2028, 4, 17⟩
-- Art. 22b(6)(b): complete application on 1 March 2028, registration by 24 May 2028.
#guard registrationDeadline ⟨2028, 3, 1⟩ == ⟨2028, 5, 24⟩
#guard textileWasteUponCollection false
#guard !textileWasteUponCollection true
#guard compositionalSurveyDeadline 0 == ⟨2026, 1, 1⟩
#guard compositionalSurveyDeadline 1 == ⟨2031, 1, 1⟩

/-! ### Arts. 9, 9a and 29: prevention and food waste -/

#guard programmeComplete PreventionMeasure.all
#guard !programmeComplete [.a, .b, .c]
-- Processing: 2021 to 2023 average of 100 000 t; 90 000 t meets the 10 % cut, 90 001 t does not.
#guard processingFoodTargetMet 110000 100000 90000 90000
#guard !processingFoodTargetMet 110000 100000 90000 90001
-- Retail, food services and households: 1.2 million t a year for 10 million people
-- (120 kg per capita); 84 kg per capita meets the 30 % cut.
#guard perCapitaFoodTargetMet 1200000 1200000 1200000 10000000 10000000 10000000 882000 10500000
#guard !perCapitaFoodTargetMet 1200000 1200000 1200000 10000000 10000000 10000000 883000 10500000
#guard foodTargetDeadline == ⟨2030, 12, 31⟩

/-! ### Art. 11(2) to (5): targets -/

#guard requiredRateBp {} 2024 == 0
#guard requiredRateBp {} 2025 == 5500
#guard requiredRateBp {} 2029 == 5500
#guard requiredRateBp {} 2030 == 6000
#guard requiredRateBp {} 2035 == 6500
-- Postponement of (c) by five years: 50 % in 2025, then 55 % by 2030 alongside (d).
#guard requiredRateBp { c := 5 } 2025 == 5000
#guard requiredRateBp { c := 5 } 2030 == 6000
#guard requiredRateBp { c := 5, d := 5 } 2030 == 5500
#guard requiredRateBp { c := 5, d := 5, e := 5 } 2035 == 6000
#guard requiredRateBp { c := 5, d := 5, e := 5 } 2040 == 6500
#guard ({ c := 5, d := 5, e := 5 } : Postponement).valid
#guard !({ c := 6 } : Postponement).valid
-- A seven-year postponement counts as five.
#guard requiredRateBp { c := 7 } 2030 == requiredRateBp { c := 5 } 2030
#guard requiredRateBp { c := 7 } 2027 == 5000
#guard municipalTargetMet {} 2025 550 1000
#guard !municipalTargetMet {} 2025 549 1000
#guard municipalTargetMet { c := 5 } 2025 500 1000
#guard !municipalTargetMet {} 2030 590 1000

-- Art. 11(3)(a): strictly below 20 % or strictly above 60 %.
#guard postponementEligible 1999 5000
#guard !postponementEligible 2000 6000
#guard postponementEligible 2500 6001
-- Art. 11(3)(b): exactly 24 months before 31 December 2025 is timely, one day later is not.
#guard notificationTimely MunicipalTarget.c.deadline ⟨2023, 12, 31⟩
#guard !notificationTimely MunicipalTarget.c.deadline ⟨2024, 1, 1⟩
-- The assumption matters: June 2023 is timely from 31 December 2025, late from 1 January 2025.
#guard notificationTimely MunicipalTarget.c.deadline ⟨2023, 6, 1⟩
#guard !notificationTimely MunicipalTarget.c.deadlineStrict ⟨2023, 6, 1⟩
#guard mayPostpone .d 1500 7000 ⟨2027, 3, 1⟩ true 5
#guard !mayPostpone .d 1500 7000 ⟨2027, 3, 1⟩ false 5
#guard !mayPostpone .d 1500 7000 ⟨2027, 3, 1⟩ true 6
#guard !mayPostpone .d 3000 5000 ⟨2027, 3, 1⟩ true 5
#guard planRevisionRequestDeadline ⟨2023, 11, 30⟩ == ⟨2024, 2, 29⟩

#guard householdMaterialsTargetMet 2020 500 1000
#guard !householdMaterialsTargetMet 2021 499 1000
#guard constructionTargetMet 2022 700 1000
#guard !constructionTargetMet 2022 699 1000
#guard constructionTargetMet 2019 0 1000

/-! ### Art. 11a: calculation -/

private def lots : List Lot := [
  { kind := .preparedForReuse, weightKg := 50 },
  { kind := .enteringRecycling, weightKg := 300 },
  { kind := .sortingOutput true true, weightKg := 100 },
  { kind := .sortingOutput true false, weightKg := 40 },
  { kind := .bioWasteTreatment false true, weightKg := 80 },
  { kind := .bioWasteTreatment true true, weightKg := 70 },
  { kind := .endOfWasteMaterial false, weightKg := 30 },
  { kind := .incinerationMetals true, weightKg := 10 },
  { kind := .energyRecovery, weightKg := 200 },
  { kind := .enteringRecycling, weightKg := 25, collectedHere := false },
  { kind := .enteringRecycling, weightKg := 15, exportedOutsideUnion := true },
  { kind := .enteringRecycling, weightKg := 20, exportedOutsideUnion := true,
    exportConditionsMet := true } ]

-- 2026: 50 + 300 + 100 + 80 + 70 + 10 + 20 = 630 kg; from 2027 the mixed bio-waste drops out.
#guard countedKg 2026 lots == 630
#guard countedKg 2027 lots == 550
-- With 1000 kg of municipal waste generated: 55 % met in 2026 data, and still in 2027.
#guard municipalTargetMet {} 2026 (countedKg 2026 lots) 1000
#guard municipalTargetMet {} 2027 (countedKg 2027 lots) 1000
#guard !municipalTargetMet {} 2030 (countedKg 2030 lots) 1000

/-! ### Separate collection: Arts. 10(3), 11(1), 20(1) and 22(1) -/

#guard separateCollectionRequired .paper ⟨2020, 1, 1⟩ {}
#guard !separateCollectionRequired .textiles ⟨2024, 12, 31⟩ {}
#guard separateCollectionRequired .textiles ⟨2025, 1, 1⟩ {}
#guard !separateCollectionRequired .textiles ⟨2025, 6, 1⟩ { notTechnicallyFeasible := true }
#guard separateCollectionRequired .householdHazardous ⟨2025, 6, 1⟩ { notTechnicallyFeasible := true }
#guard !separateCollectionRequired .bioWaste ⟨2023, 12, 30⟩ {}
#guard separateCollectionRequired .bioWaste ⟨2023, 12, 31⟩ {}
#guard !bioWasteCompliant ⟨2024, 1, 1⟩ {} false false
#guard bioWasteCompliant ⟨2024, 1, 1⟩ {} true false
#guard bioWasteCompliant ⟨2024, 1, 1⟩ { disproportionateCosts := true } false false

/-! ### Art. 14: costs -/

#guard CostBearer.originalProducer.mayBear false
#guard !CostBearer.productProducer.mayBear false
#guard CostBearer.distributor.mayBear true

/-! ### Art. 8(1): application of Art. 8a -/

#guard art8aApplication true false == .mandatory
#guard art8aApplication false true == .asDecidedByMemberState
#guard art8aApplication false false == .notApplicable

/-! ### Arts. 18 and 20(2): mixing -/

private def blending : MixingOperation := {
  memberStateAllows := true, permitArt23 := true, art13Complied := true,
  noIncreasedImpact := true, conformsBAT := true }

#guard blending.lawful
#guard !({ blending with permitArt23 := false }).lawful
#guard !({ blending with conformsBAT := false }).lawful
#guard !({ blending with memberStateAllows := false }).lawful
#guard ({ blending with permitArt23 := false, householdMixedWaste := true }).lawful
#guard mixingRemedy true true == .separation
#guard mixingRemedy true false == .treatmentInPermittedFacility

/-! ### Arts. 23 to 26: permits -/

private def fullContent : PermitContent := {
  typesAndQuantities := true, technicalRequirements := true, safetyMeasures := true,
  method := true, monitoring := true, closureAftercare := true }

#guard mayIssuePermit fullContent true false false
#guard !mayIssuePermit fullContent false false false
#guard !mayIssuePermit fullContent true true false
#guard !mayIssuePermit { fullContent with monitoring := false } true false false

-- A builder recovering its own crushed concrete under national general rules.
#guard !({ kind := .recovery, memberStateExempts := true, generalRules := true }
          : TreatmentActivity).permitRequired
#guard ({ kind := .recovery, memberStateExempts := true, generalRules := true }
          : TreatmentActivity).registrationRequired
#guard ({ kind := .recovery, memberStateExempts := true, generalRules := true, hazardous := true }
          : TreatmentActivity).permitRequired
#guard ({ kind := .disposal, ownWasteAtPlaceOfProduction := false, memberStateExempts := true,
          generalRules := true } : TreatmentActivity).permitRequired
#guard !({ kind := .disposal, ownWasteAtPlaceOfProduction := true, memberStateExempts := true,
           generalRules := true } : TreatmentActivity).permitRequired

/-! ### Arts. 35 and 37 -/

#guard recordsKeptUntil ⟨2026, 3, 15⟩ false == ⟨2029, 3, 15⟩
#guard recordsKeptUntil ⟨2026, 3, 15⟩ true == ⟨2027, 3, 15⟩
#guard reportingDeadline 2025 == ⟨2027, 6, 30⟩

/-! ### Arts. 40 to 42 and Directive (EU) 2025/1892 -/

#guard entryIntoForce == ⟨2008, 12, 12⟩
#guard transpositionDeadline == repealDate
#guard revision2025EntryIntoForce == ⟨2025, 10, 16⟩
#guard revision2025EntryIntoForce ≤ revision2025Transposition
#guard revision2025Transposition ≤ textileSchemeDeadline
#guard textileSchemeDeadline ≤ microEnterpriseStart

end EuLaw.Environment.Waste
