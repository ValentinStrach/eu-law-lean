import EuLawLean.Food.FeedHygiene

/-!
# Tests for the Feed Hygiene Regulation (EC) No 183/2005

Realistic cases for Arts. 2, 5, 6, 8, 9 to 11, 13 to 19, 21, 23, 24, 29, 30a and 34 and
Annexes I, IV and V.
-/

namespace EuLaw.Food.FeedHygieneTests

open EuLaw.Time EuLaw.Food EuLaw.Food.FeedHygiene

-- Art. 34: in force on publication (8 February 2005), applicable from 1 January 2006.
#guard entryIntoForce == ⟨2005, 2, 8⟩ && application == ⟨2006, 1, 1⟩
#guard guaranteeReportDue == ⟨2006, 2, 8⟩ && penaltiesNotificationDue == ⟨2007, 2, 8⟩

-- Art. 2: a feed mill is in scope; a hobby farmer mixing feed for the family pig is not.
def feedMill : ScopeFacts := { activity := .feedBusiness }
def familyPig : ScopeFacts := { activity := .feedBusiness, privateDomestic := true }
def homeDogFood : ScopeFacts :=
  { activity := .feedBusiness, privateDomestic := true, foodProducingAnimals := false }
def petShop : ScopeFacts :=
  { activity := .feedBusiness, foodProducingAnimals := false, petFoodRetail := true }
def petFoodFactory : ScopeFacts := { activity := .feedBusiness, foodProducingAnimals := false }
def hayToNeighbour : ScopeFacts := { activity := .feedBusiness, smallLocalSupply := true }
def dairyFeeding : ScopeFacts := { activity := .feeding }
def horseFeeding : ScopeFacts := { activity := .feeding, foodProducingAnimals := false }
def eggsAtFarmGate : ScopeFacts := { activity := .feeding, directSupply852 := true }
def soyImport : ScopeFacts := { activity := .thirdCountryTrade }
#guard inScope feedMill && inScope petFoodFactory && inScope dairyFeeding && inScope soyImport
#guard exclusion familyPig == some .privateProductionFoodAnimals
#guard exclusion homeDogFood == some .privateProductionNonFoodAnimals
#guard exclusion petShop == some .petFoodRetail
#guard exclusion hayToNeighbour == some .directSupplySmallLocal
#guard exclusion horseFeeding == some .feedingNonFoodAnimals
#guard exclusion eggsAtFarmGate == some .privateDomesticFeeding
-- Art. 2(3): national rules may cover the pet shop but not the feed mill.
#guard nationalRulesAllowed petShop && !nationalRulesAllowed feedMill

-- Arts. 5 and 6: an arable farm growing and drying grass is Annex I and needs no HACCP.
#guard annexFor .primaryProduction == .annexI && !haccpRequired .primaryProduction
#guard !haccpRequired .handlingAtPlaceOfProduction && !haccpRequired .transportToEstablishment
-- A pig farm mixing its own ration with a mineral premixture is Annex II and needs HACCP.
#guard haccpRequired (.mixing true [.additiveOrPremixture])
#guard haccpRequired (.mixing true [.vmpOrIntermediate])
-- Silage additives keep on-farm mixing in Annex I.
#guard !haccpRequired (.mixing true [.silageAdditive]) && !haccpRequired (.mixing true [])
#guard haccpRequired (.mixing false []) && haccpRequired .otherOperation

-- Art. 6(2): a compound feed plant with a full procedure complies; one missing verification
-- does not.
def fullProcedure : FoodHygiene.HaccpProcedure := { implemented := FoodHygiene.principles }
def noVerification : FoodHygiene.HaccpProcedure :=
  { implemented := FoodHygiene.principles.filter (· != .verification) }
def unreviewed : FoodHygiene.HaccpProcedure :=
  { implemented := FoodHygiene.principles, modifiedSinceReview := true }
#guard haccpCompliant .otherOperation (some fullProcedure)
#guard !haccpCompliant .otherOperation (some noVerification)
#guard !haccpCompliant .otherOperation (some unreviewed)
#guard !haccpCompliant .otherOperation none && haccpCompliant .primaryProduction none

-- Art. 8(2): financial guarantee proof only for Art. 5(2) operators and only once a Union
-- measure exists.
#guard guaranteeProofRequired .otherOperation true && !guaranteeProofRequired .otherOperation false
#guard !guaranteeProofRequired .primaryProduction true

-- Annex IV and Art. 10(1).
#guard annexIV1 .vitaminOther && annexIV1 (.antioxidant true) && !annexIV1 (.antioxidant false)
#guard annexIV1 (.microbialProtein false) && !annexIV1 (.microbialProtein true)
#guard annexIV2 .vitaminAorD && annexIV2 .traceCuSe && !annexIV2 .traceOther
#guard annexIV3 .coccidiostat && !annexIV3 .vitaminAorD
-- A mineral premixture with selenium needs approval; one with zinc only does not.
#guard (Activity.premixture [.traceCuSe, .traceOther]).unionApproval
#guard !(Activity.premixture [.traceOther, .vitaminOther]).unionApproval
-- A broiler farm adding a coccidiostat to its own feed needs approval; with vitamin A alone,
-- it does not.
#guard (Activity.compoundFeed false [.coccidiostat]).unionApproval
#guard !(Activity.compoundFeed false [.vitaminAorD]).unionApproval

-- Arts. 9 to 11: a grain farm, a premix plant, a national-approval case.
def grainFarm : Establishment := { stages := [.primaryProduction], status := .registered }
def premixPlant : Establishment :=
  { stages := [.processing], activities := [.premixture [.vitaminAorD]], status := .registered }
def premixApproved : Establishment := { premixPlant with status := .approved }
def nationalCase : Establishment :=
  { stages := [.storage], nationalApproval := true, status := .registered }
def unregisteredHaulier : Establishment := { stages := [.transport] }
#guard requiredStatus grainFarm == .registered && mayOperate grainFarm
#guard requiredStatus premixPlant == .approved && !mayOperate premixPlant
#guard mayOperate premixApproved && maySourceFrom premixApproved
#guard !mayOperate nationalCase && !mayOperate unregisteredHaulier

-- Arts. 13 and 17: first decision.
def goodVisit : VisitFindings := ⟨true, true⟩
def partialVisit : VisitFindings := ⟨true, false⟩
def badVisit : VisitFindings := ⟨false, true⟩
#guard firstDecision { visitBeforeStartUp := some goodVisit } == .full
#guard firstDecision { visitBeforeStartUp := some partialVisit } == .conditional
#guard firstDecision { visitBeforeStartUp := some badVisit } == .refused
#guard firstDecision {} == .refused
#guard firstDecision { traderWithoutHolding := true, declaration := true } == .full
#guard firstDecision { traderWithoutHolding := true } == .refused

-- Art. 13(2): conditional approval on 1 March 2026; new visit by 1 June 2026.
def cond : ConditionalApproval := { granted := ⟨2026, 3, 1⟩ }
#guard cond.revisitDeadline == ⟨2026, 6, 1⟩ && cond.expiry == ⟨2026, 6, 1⟩
-- Visit on 20 May 2026 finds everything in order: full approval.
def visitOk : FollowUpVisit := ⟨⟨2026, 5, 20⟩, goodVisit, true⟩
#guard followUp cond visitOk 0 == .full
-- Visit on 20 May 2026 finds clear progress: prolonged by two months, to 1 August 2026.
def visitProgress : FollowUpVisit := ⟨⟨2026, 5, 20⟩, partialVisit, true⟩
def cond5 : ConditionalApproval := { granted := ⟨2026, 3, 1⟩, extraMonths := 2 }
#guard followUp cond visitProgress 2 == .prolonged cond5
#guard cond5.expiry == ⟨2026, 8, 1⟩
-- A request for six more months is capped at six months in total (1 September 2026).
def condMax : ConditionalApproval := { granted := ⟨2026, 3, 1⟩, extraMonths := 6 }
#guard followUp cond visitProgress 6 == .prolonged condMax
#guard condMax.totalMonths == 6 && condMax.expiry == ⟨2026, 9, 1⟩
-- At six months, no further prolongation: the conditional approval ends.
def visitLate : FollowUpVisit := ⟨⟨2026, 8, 25⟩, partialVisit, true⟩
#guard followUp condMax visitLate 1 == .ended
-- No progress: ends. A visit after expiry: ends, even if all is in order.
#guard followUp cond ⟨⟨2026, 5, 20⟩, partialVisit, false⟩ 2 == .ended
#guard followUp cond ⟨⟨2026, 6, 15⟩, goodVisit, true⟩ 0 == .ended
-- Conditional approval granted on 30 November: three months end on 28 February.
#guard ({ granted := ⟨2026, 11, 30⟩ } : ConditionalApproval).expiry == ⟨2027, 2, 28⟩

-- Arts. 14 and 15: conditions failing since 1 April 2026.
def failing : ControlFacts := { failingSince := some ⟨2026, 4, 1⟩ }
#guard measure failing ⟨2026, 10, 1⟩ == .suspend
#guard measure failing ⟨2027, 3, 31⟩ == .suspend
#guard measure failing ⟨2027, 4, 1⟩ == .revoke
#guard measure {} ⟨2026, 10, 1⟩ == .noMeasure
#guard measure { ceased := true } ⟨2026, 10, 1⟩ == .revoke
#guard measure { seriousOrRepeated := true, adequateGuarantees := false } ⟨2026, 10, 1⟩ == .revoke
#guard measure { seriousOrRepeated := true } ⟨2026, 10, 1⟩ == .noMeasure

-- Art. 16: adding premixture manufacture to a registered compound feed plant.
#guard amendActivities [.otherActivity] [.premixture [.traceCuSe]] true false == [.otherActivity, .premixture [.traceCuSe]]
#guard amendActivities [.otherActivity] [.premixture [.traceCuSe]] true true == [.premixture [.traceCuSe]]

-- Art. 18: notified on 15 December 2005, declared on 10 December 2007.
def onTime : TransitionalCase := ⟨.under9569, some ⟨2005, 12, 15⟩, some ⟨2007, 12, 10⟩⟩
def noDeclaration : TransitionalCase := ⟨.newlyCovered, some ⟨2005, 12, 15⟩, none⟩
def lateFiling : TransitionalCase := ⟨.newlyCovered, some ⟨2006, 1, 2⟩, none⟩
#guard mayContinue onTime ⟨2009, 1, 1⟩ && mayContinue noDeclaration ⟨2007, 6, 1⟩
#guard !mayContinue noDeclaration ⟨2008, 1, 2⟩ && !mayContinue lateFiling ⟨2006, 6, 1⟩
#guard transitionalDocument .newlyCovered == "application for registration"

-- Annex V, Chapter II: identifying numbers.
def idFR : IdentifyingNumber := ⟨true, "FR", "29123456"⟩
#guard idFR.wellFormed && idFR.render == "αFR29123456"
#guard !(IdentifyingNumber.mk true "FR" "291234567").wellFormed
#guard !(IdentifyingNumber.mk false "FR" "29").wellFormed
#guard !(IdentifyingNumber.mk true "FRA" "29").wellFormed
#guard !(IdentifyingNumber.mk true "DE" "AB-12").wellFormed
-- Art. 19(6).
#guard compiledListDue 2006 == none && compiledListDue 2026 == some ⟨2026, 11, 30⟩

-- Art. 21: a national guide for grain storage on farms.
def grainGuide : NationalGuide := ⟨true, true, true, true, true, true⟩
#guard grainGuide.passes && !({ grainGuide with annexI := false }).passes
#guard ({ grainGuide with concernsPrimary := false, annexI := false }).passes

-- Art. 23: soybean meal from a listed Brazilian plant meeting Union requirements.
def soy : ImportFacts := ⟨true, true, .dispatchEstablishment, .unionRequirements, false⟩
#guard importAllowed true false soy
#guard !importAllowed true false { soy with producer := .unlisted }
#guard !importAllowed true false { soy with standard := .specificAgreement }
#guard importAllowed true false { soy with standard := .specificAgreement, agreementExists := true }
-- Art. 24: before the lists, the interim conditions decide.
#guard importAllowed false true { soy with countryListed := false }

-- Art. 29: dioxin in pet food (serious risk to animal health) triggers the alert system.
def dioxinPetFood : FeedRisk := { serious := true, human := false, animal := true, environment := false, petFood := true }
#guard rasffApplies dioxinPetFood
#guard memberStateMustNotify dioxinPetFood (.restrictiveMeasure true)
#guard !memberStateMustNotify { dioxinPetFood with serious := false } (.restrictiveMeasure true)

-- Art. 30a: the second period ends on 26 July 2029; report by 26 October 2028.
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩ && delegationReportDue 1 == ⟨2028, 10, 26⟩
#guard oppositionDeadline 1 == ⟨2029, 4, 26⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

-- Annex I, Part A, II.2.
#guard recordsComplete primaryRecords && !recordsComplete [.plantProtection, .analyses]

end EuLaw.Food.FeedHygieneTests
