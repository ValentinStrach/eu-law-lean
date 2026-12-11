import EuLawLean.Agriculture.PlantHealth

/-!
# Tests for the Plant Health Law, Regulation (EU) 2016/2031

Realistic cases for the pest categories (Arts. 3 to 6, 32, 36, Annex I), notification and
demarcation (Arts. 11, 13, 14, 16, 18, 19), protected zones (Arts. 32, 35), the RNQP prohibition
(Art. 37), Annex IV, registration (Art. 65), phytosanitary certificates (Arts. 72, 75, 76) and plant
passports (Arts. 79 to 83). Pest facts below are illustrative inputs, not findings of the
Commission.
-/

namespace EuLaw.Agriculture.PlantHealth.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Agriculture.PlantHealth

/-! ## Pest categories -/

-- A bacterium spread by insect vectors, present in a limited part of the Union, with severe
-- impact on olive trees: meets Art. 3 and Annex I, Section 2.
def vectorBorne : QuarantineAssessment :=
  { identityEstablished := true, presence := .limitedPart,
    entry := { associated := true, survivesTransport := true, transferable := true },
    establishment := { hostsAvailable := true, environmentFavourable := true,
                       practicesFavourable := true, biologySupports := true },
    spread := { hostsPresent := true },
    impact := { points := [.cropLosses, .streetTreesParks], unacceptable := true },
    feasibleMeasures := true }
def oliveBacterium : Pest :=
  { union := vectorBorne, listedUQP := true, severe := { importantTrees := true },
    listedPriority := true }
-- The same pest before it is listed (Art. 5(3) duty to add it).
def oliveUnlisted : Pest := { oliveBacterium with listedUQP := false, listedPriority := false }
-- A widely distributed pest left on the list (Art. 5(3) duty to remove it).
def widespread : Pest :=
  { union := { vectorBorne with presence := .widelyDistributed }, listedUQP := true }
-- A virus present in the Union, transmitted mainly through fruit tree propagating material.
def stoneFruitVirus : Pest :=
  { union := { identityEstablished := true, presence := .widelyDistributed },
    mainlyViaPlantsForPlanting := true, unacceptableImpactOnIntendedUse := true,
    rnqpMeasuresFeasible := true, listedRNQP := true }

#guard vectorBorne.isQuarantinePest == true
#guard oliveBacterium.isUnionQuarantinePest == true
#guard oliveBacterium.isPriorityPest == true
#guard oliveBacterium.isRNQP == false
#guard oliveUnlisted.isUnionQuarantinePest == false
#guard oliveUnlisted.art5_3Action == .add
#guard widespread.isUnionQuarantinePest == false
#guard widespread.art5_3Action == .remove
#guard oliveBacterium.art5_3Action == .keep
#guard stoneFruitVirus.isRNQP == true
#guard stoneFruitVirus.isPriorityPest == false
-- Annex I, Section 1, point (3)(b): establishment needs all four conditions.
#guard ({ vectorBorne with establishment := { hostsAvailable := true } }).isQuarantinePest == false
-- Annex I, Section 1, point (4): an unacceptable impact must concern at least one point.
#guard ({ vectorBorne with impact := { unacceptable := true } }).isQuarantinePest == false
-- Art. 30(1), Annex I, Section 3: provisional qualification needs a direct effect (points (a)-(g)).
#guard provisionallyQualifiesUnion vectorBorne == true
#guard provisionallyQualifiesUnion { vectorBorne with impact := { points := [.employment], unacceptable := true } } == false
-- Annex I, Section 2: no severe impact, no priority pest even if listed.
#guard ({ oliveBacterium with severe := {} }).isPriorityPest == false

/-! ## Protected zones (Arts. 32 and 35) -/

def pzBlight : PZCandidate :=
  { zone := vectorBorne, presentInUnion := true, absentFromZone := true,
    boundariesWithMaps := true, surveyYears := 3 }

#guard pzBlight.recognisable == true
-- Art. 32(4)(b): two years of surveys are not enough for a permanent zone...
#guard ({ pzBlight with surveyYears := 2 }).recognisable == false
-- ...but one suffices for a temporary zone (Art. 32(6)).
#guard ({ pzBlight with surveyYears := 1, temporary := true }).recognisable == true
-- Art. 32(1): a Union quarantine pest cannot be a protected zone quarantine pest.
#guard ({ pzBlight with isUQP := true }).recognisable == false
-- Art. 32(6): recognised on 1 March 2026, the temporary zone expires on 1 March 2029.
#guard temporaryPZExpiry ⟨2026, 3, 1⟩ == ⟨2029, 3, 1⟩

-- Art. 35(4): presence confirmed on Monday 15 December 2025. Three months end on Sunday
-- 15 March 2026, so the period runs to Monday 16 March 2026 (Reg 1182/71 Art. 3(4)).
#guard demarcationDeadline christmas2025 ⟨2025, 12, 15⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard eradicationDeadline christmas2025 ⟨2025, 12, 15⟩ none == (⟨2027, 12, 15⟩ : Date).toDays
def outbreak : PZOutbreak := { confirmed := ⟨2025, 12, 15⟩, demarcatedOn := some ⟨2026, 3, 16⟩ }
-- Demarcated on the last day; on 1 June 2027 eradication is still running: no revocation.
#guard mustRevoke christmas2025 outbreak ⟨2027, 6, 1⟩ == false
-- On 16 December 2027 the 24 months have run out without success: revocation.
#guard mustRevoke christmas2025 outbreak ⟨2027, 12, 16⟩ == true
-- A longer period of 36 months set in the implementing act avoids it.
#guard mustRevoke christmas2025 { outbreak with longerMonths := some 36 } ⟨2027, 12, 16⟩ == false
-- Demarcated one day late: revocation under Art. 35(4)(a).
#guard mustRevoke christmas2025 { outbreak with demarcatedOn := some ⟨2026, 3, 17⟩ } ⟨2026, 4, 1⟩ == true
-- Art. 35(3): surveys not carried out.
#guard mustRevoke christmas2025 { outbreak with surveysCarriedOut := false } ⟨2026, 1, 5⟩ == true

/-! ## RNQPs on plants for planting (Art. 37) -/

def virusLot : RNQPLot := { incidenceBp := 50, threshold := some 100 }
#guard art37Prohibited virusLot == false
#guard art37Prohibited { virusLot with incidenceBp := 101 } == true
#guard art37Prohibited { virusLot with incidenceBp := 101, forDisinfection := true } == false
#guard art37Prohibited { virusLot with incidenceBp := 101, categoryCovered := false } == false
#guard art37Prohibited { incidenceBp := 1 } == true

/-! ## Notification and demarcation (Arts. 11 to 19) -/

def nurseryFind : Finding := { knownInTerritory := false }
def secondRegion : Finding := { knownInTerritory := true, presentInPartBefore := false }
def portFind : Finding := { inConsignment := true }
def endemic : Finding := { knownInTerritory := true, presentInPartBefore := true }

#guard nurseryFind.situation == some .newToTerritory
#guard secondRegion.situation == some .newPart
#guard portFind.situation == some .consignment
#guard endemic.mustNotify == false
#guard ({ nurseryFind with confirmed := false }).mustNotify == false
#guard nurseryFind.mustEradicate false == true
-- Art. 17(1), second subparagraph: an Art. 28(2) containment act.
#guard secondRegion.mustEradicate true == false
-- Art. 17(1): a consignment finding triggers notification but not eradication of an area.
#guard portFind.mustNotify == true
#guard portFind.mustEradicate false == false
#guard nurseryFind.demarcation false == .required
#guard nurseryFind.demarcation true == .surveyFirst
#guard portFind.demarcation false == .notRequired
#guard nurseryFind.informPublic true == true
#guard bufferZoneRequired true == false

-- Art. 16(b): eradication requiring eight years or more started on 1 March 2020.
#guard mustNotifyAuthority true false (.infestedLongEradication ⟨2020, 3, 1⟩) ⟨2028, 2, 29⟩ == false
#guard mustNotifyAuthority true false (.infestedLongEradication ⟨2020, 3, 1⟩) ⟨2028, 3, 1⟩ == true
#guard mustNotifyAuthority true false .infestedContainment ⟨2026, 1, 5⟩ == false
-- Art. 14(2): the authority waived notification for a pest known to occur in the area.
#guard mustNotifyAuthority true true .outside ⟨2026, 1, 5⟩ == false

#guard annualSurveyRequired .infested true false == false
#guard annualSurveyRequired .buffer true false == true
#guard mayAbolish true false == false

/-! ## Surveys and plans (Arts. 22 to 25, 29) -/

#guard annualReportDeadline 2025 == ⟨2026, 4, 30⟩
#guard surveyDue true true == false
#guard ({ years := 7 } : SurveyProgramme).valid == true
#guard ({ years := 4 } : SurveyProgramme).valid == false
#guard ({ years := 11 } : SurveyProgramme).valid == false
-- Art. 25(4): a pest added to the list on Tuesday 6 January 2026: plan by Wednesday 6 January 2027.
#guard contingencyPlanDeadline [] ⟨2019, 10, 10⟩ (some ⟨2026, 1, 6⟩) == (⟨2027, 1, 6⟩ : Date).toDays
-- Art. 25(4): list established on a hypothetical Thursday 10 October 2019: four years run to
-- Tuesday 10 October 2023.
#guard contingencyPlanDeadline [] ⟨2019, 10, 10⟩ none == (⟨2023, 10, 10⟩ : Date).toDays
-- Art. 29(3): confirmation on Friday 16 January 2026, assessment by Monday 17 January 2028
-- (16 January 2028 is a Sunday).
#guard art29AssessmentDeadline [] ⟨2026, 1, 16⟩ == (⟨2028, 1, 17⟩ : Date).toDays

/-! ## Annex IV -/

-- Grown outdoors, open shipment, from a non-IPPC country, but no host characteristic.
#guard ({ grownOutdoors := true, notClosedContainers := true, nonIPPC := true, repetitiveInterceptions := true } : AnnexIVFacts).likelyRisk == false
#guard ({ latentPests := true, grownOutdoors := true, notClosedContainers := true } : AnnexIVFacts).likelyRisk == true
#guard ({ latentPests := true, grownOutdoors := true } : AnnexIVFacts).likelyRisk == false

/-! ## Registration (Arts. 65 and 66) -/

#guard ({ smallDirectToFinalUsers := true } : Operator).mustRegister == false
#guard ({ smallDirectToFinalUsers := true, distanceSales := true } : Operator).mustRegister == true
#guard ({ smallDirectToFinalUsers := true, distanceSales := true, seedsOnly := true } : Operator).mustRegister == false
#guard ({ smallDirectToFinalUsers := true, pointADisapplied := true } : Operator).mustRegister == true
#guard ({ transportOnly := true } : Operator).mustRegister == false
-- Art. 66(5): new address on Monday 1 December 2025, update by Wednesday 31 December 2025.
#guard contactUpdateDeadline christmas2025 ⟨2025, 12, 1⟩ == (⟨2025, 12, 31⟩ : Date).toDays

/-! ## Phytosanitary certificates (Arts. 72 to 76) -/

def rosesImport : Introduction := { commodity := .plantsForPlanting }
def mangoes : Introduction := { commodity := .other, listedArt72 := true }
def mangoesInLuggage : Introduction :=
  { mangoes with luggage := true, nonCommercial := true, listedArt75 := true, maxQuantity := some 5, quantity := 2 }

#guard rosesImport.certificateRequired == true
#guard mangoes.certificateRequired == true
#guard mangoesInLuggage.certificateRequired == false
#guard ({ mangoesInLuggage with quantity := 6 }).certificateRequired == true
#guard ({ mangoesInLuggage with nonCommercial := false }).certificateRequired == true
#guard ({ rosesImport with luggage := true, nonCommercial := true, listedArt75 := true }).certificateRequired == true
#guard ({ commodity := .seeds } : Introduction).certificateRequired == false

def cert : Certificate := { issued := ⟨2026, 1, 2⟩, departure := ⟨2026, 1, 16⟩ }
#guard cert.acceptable == true
#guard ({ cert with departure := ⟨2026, 1, 17⟩ }).acceptable == false
#guard ({ cert with euLanguages := [] }).acceptable == false
#guard ({ cert with addressedToNPPO := false }).acceptable == false
#guard ({ cert with additionalDeclarationNeeded := true }).acceptable == false
#guard ({ cert with form := .partB, notOriginCountry := true, originalAttached := true }).acceptable == true
#guard ({ cert with form := .partB, notOriginCountry := true }).acceptable == false
#guard ({ cert with form := .partB, originalAttached := true }).acceptable == false
#guard ({ cert with ippcParty := false }).acceptable == false
#guard ({ cert with ippcParty := false, byNotifiedAuthority := true }).acceptable == true
#guard ({ cert with electronic := true }).acceptable == false
#guard ({ cert with electronic := true, viaIMSOC := true }).acceptable == true

/-! ## Plant passports (Arts. 79 to 83) -/

def overCounter : Movement := { commodity := .plantsForPlanting, toFinalUser := true }
def webshop : Movement := { overCounter with distanceContract := true }
def toNursery : Movement := { commodity := .plantsForPlanting }
def pzFirewood : Movement := { commodity := .other, pzListed := true, toFinalUser := true }

#guard overCounter.requiredPassport == .notRequired
#guard webshop.requiredPassport == .union
#guard ({ webshop with art81_3Act := true }).requiredPassport == .notRequired
#guard toNursery.requiredPassport == .union
#guard pzFirewood.requiredPassport == .protectedZone
#guard ({ commodity := .seeds } : Movement).requiredPassport == .notRequired
#guard ({ commodity := .seeds, listedArt79 := true } : Movement).requiredPassport == .union
-- Art. 81(2): a small quantity cap of 10 units per period.
#guard ({ overCounter with smallQuantityCap := some 10, quantity := 10 }).requiredPassport == .notRequired
#guard ({ overCounter with smallQuantityCap := some 10, quantity := 11 }).requiredPassport == .union
-- Art. 82: between nearby premises of the same operator; across a border only with approval.
#guard ({ toNursery with samePremisesClose := true }).requiredPassport == .notRequired
#guard ({ toNursery with samePremisesClose := true, crossBorder := true }).requiredPassport == .union
#guard ({ toNursery with samePremisesClose := true, crossBorder := true, crossBorderApproved := true }).requiredPassport == .notRequired

def label : PassportLabel := {}
#guard labelCompliant .union label false == true
#guard labelCompliant .union { label with traceabilityCode := false } (traceabilityExempt true true false) == true
#guard labelCompliant .union { label with traceabilityCode := false } (traceabilityExempt true true true) == false
#guard labelCompliant .protectedZone label false == false
#guard labelCompliant .protectedZone { label with pzPests := true } false == true

#guard mayIssue .union {} true true == true
#guard mayIssue .union {} true false == false
#guard mayIssue .protectedZone { fromDemarcatedArea := true } true true == false
#guard mayIssue .union { fromDemarcatedArea := true } true true == true
#guard authorisable true false == false
#guard retentionEnd ⟨2026, 2, 28⟩ == ⟨2029, 2, 28⟩

end EuLaw.Agriculture.PlantHealth.Tests
