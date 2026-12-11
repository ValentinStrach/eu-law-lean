import EuLawLean.Food.FoodContactMaterials

/-!
# Tests for Regulation (EC) No 1935/2004 (food contact materials)

Realistic cases for Arts. 1 to 6, 8 to 12, 14 to 18, 20, 21, 23 and 25 to 28 and Annex I.
-/

namespace EuLaw.Food.FoodContactMaterialsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.FoodContactMaterials

-- Art. 1(2), (3): a new frying pan, a filled wine bottle, a printed carton, and exclusions.
def fryingPan : Item := { intendedForFood := true }
def filledBottle : Item := { intendedForFood := true, inContact := true }
def printedCarton : Item := { reasonablyExpected := true }
def antiqueJug : Item := { intendedForFood := true, exclusion := some .antique }
def cheeseWax : Item := { intendedForFood := true, exclusion := some .edibleCoating }
def waterMain : Item := { reasonablyExpected := true, exclusion := some .fixedWaterSupply }
def toolboxShelf : Item := { inContact := true }
#guard inScope fryingPan && inScope filledBottle && inScope printedCarton
#guard !inScope antiqueJug && !inScope cheeseWax && !inScope waterMain
#guard !inScope toolboxShelf

-- Art. 2(1)(b): free samples are placed on the market; own use is not.
#guard isPlacingOnMarket .otherTransfer true && isPlacingOnMarket .holdingForSale false
#guard !isPlacingOnMarket .ownUseWithoutTransfer false

-- Art. 2(2): an oxygen absorber is active; a time-temperature indicator is intelligent.
def ttIndicator : Design := { monitorsCondition := true }
#guard oxygenAbsorber.isActive && !oxygenAbsorber.isIntelligent
#guard ttIndicator.isIntelligent && !ttIndicator.isActive
#guard !({ extendsShelfLife := true } : Design).isActive

-- Art. 2(2)(c): a charity reusing jars is a business.
#guard isBusiness { stages := [.distribution], forProfit := false }
#guard !isBusiness { stages := [] }

-- Arts. 3 and 4: migration facts.
def cleanPlastic : Migration := {}
def leakyGlaze : Migration := { endangersHealth := true }
def taintedTaste : Migration := { deterioratesOrganoleptic := true }
def absorberChange : Migration := { changesComposition := true, changesComplyFoodLaw := true }
def maskingAbsorber : Migration := { absorberChange with misleadingChange := true }
def unauthorisedRelease : Migration := { absorberChange with releasedSubstancesAuthorised := false }
def lyingIndicator : Migration := { misleadingInformation := true }
def noGmp : Migration := { gmp := false }
#guard compliesArts3And4 {} cleanPlastic
#guard !compliesArts3And4 {} leakyGlaze && !compliesArts3And4 oxygenAbsorber leakyGlaze
#guard !compliesArts3And4 {} taintedTaste
#guard compliesArts3And4 oxygenAbsorber absorberChange
#guard !compliesArts3And4 oxygenAbsorber maskingAbsorber
#guard !compliesArts3And4 oxygenAbsorber unauthorisedRelease
#guard !compliesArts3And4 ttIndicator lyingIndicator && compliesArts3And4 {} lyingIndicator
#guard !compliesArts3And4 {} noGmp
#guard !compliesArts3And4 {} { misleadingPresentation := true }

-- Art. 4(5), (6): an absorber sachet in a meat tray must say it is active and not edible.
#guard activeLabelOk oxygenAbsorber { indicatesNature := true, inContact := true, nonEdiblePartsIdentified := true }
#guard !activeLabelOk oxygenAbsorber { indicatesNature := true, inContact := true }
#guard !activeLabelOk ttIndicator {}
#guard activeLabelOk {} {}

-- Annex I and Art. 5(1).
#guard annexI.length == 17 && Group.plastics.number == 10 && Group.wood.number == 17
#guard specificMeasurePossible (.group .paperBoard) && specificMeasurePossible (.recycled .plastics)
#guard specificMeasurePossible (.combination [.plastics, .adhesives])
#guard !specificMeasurePossible .unlisted && !specificMeasurePossible (.combination [])
#guard MeasurePoint.a.procedure == .scrutinyShortened && MeasurePoint.m.procedure == .regulatory
#guard MeasurePoint.k.procedure == .scrutiny && MeasurePoint.n.procedure == .scrutiny

-- Art. 23: periods.
#guard Procedure.regulatory.periodsMonths == [3] && Procedure.scrutinyShortened.periodsMonths == [2, 1, 2]
#guard annexAmendmentProcedure == .scrutiny && existingDirectiveAmendmentProcedure == .scrutinyShortened

-- Arts. 6 and 16(2): national rules on, say, ceramics only absent a specific measure.
#guard nationalMeasureAllowed false true && !nationalMeasureAllowed true true
#guard !nationalMeasureAllowed false false
#guard nationalDeclarationAllowed false && !nationalDeclarationAllowed true

-- Art. 7.
#guard efsaConsultationRequired true

-- Art. 8.
#guard applicationNeeded true false && !applicationNeeded true true && !applicationNeeded false false
#guard authorisable true {} cleanPlastic && !authorisable true {} leakyGlaze

-- Arts. 9 and 10: a valid application received Monday 3 March 2025.
def fullFile : Application := ⟨true, true, true⟩
def noSummary : Application := ⟨true, true, false⟩
#guard fullFile.valid && !noSummary.valid
def receipt : Date := ⟨2025, 3, 3⟩
-- Art. 9(1)(b)(i): 14 days end on Monday 17 March 2025.
#guard Date.ofDays (acknowledgementDeadline [] receipt) == ⟨2025, 3, 17⟩
-- Art. 10(1): six months end on Wednesday 3 September 2025.
#guard Date.ofDays (opinionDeadline [] receipt 0 0) == ⟨2025, 9, 3⟩
-- Extension by six months: Tuesday 3 March 2026; more than six is capped.
#guard Date.ofDays (opinionDeadline [] receipt 0 6) == ⟨2026, 3, 3⟩
#guard opinionDeadline [] receipt 0 9 == opinionDeadline [] receipt 0 6
-- Art. 10(2): 30 days of suspension restart the clock on 2 April 2025: Thursday 2 October 2025.
#guard Date.ofDays (opinionDeadline [] receipt 30 0) == ⟨2025, 10, 2⟩
-- A period ending on a Saturday moves to Monday: receipt 6 June 2025, six months to
-- Saturday 6 December 2025, so Monday 8 December 2025.
#guard Date.ofDays (opinionDeadline [] ⟨2025, 6, 6⟩ 0 0) == ⟨2025, 12, 8⟩

-- Art. 10(4).
#guard ({ designation := true, conditionsAppropriate := true, conditionsGiven := true, methodAssessment := true } : FavourableOpinion).complete
#guard !({ designation := true, conditionsAppropriate := true, conditionsGiven := false, methodAssessment := true } : FavourableOpinion).complete
#guard ({ designation := true, conditionsAppropriate := false, conditionsGiven := false, methodAssessment := true } : FavourableOpinion).complete

-- Art. 11(2), (3), (4).
#guard explanationOwed true (.draft false) && !explanationOwed true (.draft true)
#guard explanationOwed true .noDraft && !explanationOwed false .noDraft
#guard authorisationProcedure false true == .scrutinyShortened
#guard authorisationProcedure true true == .urgency && authorisationProcedure true false == .scrutinyShortened
#guard operatorCompliesAuthorisation true true && !operatorCompliesAuthorisation true false

-- Art. 12(1), (2).
#guard mayApplyForModification false true && !mayApplyForModification false false
#guard ({ referenceToOriginal := true, newDossier := true, newSummary := true } : ModificationApplication).complete
#guard !({ referenceToOriginal := false, newDossier := true, newSummary := true } : ModificationApplication).complete

-- Art. 14: aware on 10 January 2025; request by Monday 10 March 2025.
#guard mayTriggerReview .memberState && mayTriggerReview (.person true) && !mayTriggerReview (.person false)
#guard Date.ofDays (reviewRequestDeadline [] ⟨2025, 1, 10⟩) == ⟨2025, 3, 10⟩
#guard Date.ofDays (reviewDecisionDeadline [] ⟨2025, 3, 10⟩) == ⟨2025, 5, 12⟩

-- Art. 15: a boxed set of kitchen knives, a soup spoon and a filled jar.
def knivesLabel : LabelFacts :=
  { indication := some .annexIISymbol, responsiblePerson := true, traceabilityLabel := true, legible := true }
def spoonLabel : LabelFacts :=
  { clearlyIntended := true, responsiblePerson := true, traceabilityLabel := true, legible := true }
def noSymbol : LabelFacts := { knivesLabel with indication := none }
def smudged : LabelFacts := { knivesLabel with legible := false }
def nonStick : LabelFacts := { knivesLabel with instructionsNeeded := true }
def filledJar : LabelFacts := { inContactWhenPlaced := true }
#guard art15Complies {} knivesLabel && art15Complies {} spoonLabel
#guard !art15Complies {} noSymbol && !art15Complies {} smudged
#guard !art15Complies {} nonStick && art15Complies {} { nonStick with instructionsGiven := true }
#guard art15Complies {} filledJar
#guard !art15Complies oxygenAbsorber knivesLabel
#guard art15Complies oxygenAbsorber { knivesLabel with activeInformation := true }

-- Art. 15(4): retail sale needs points (a), (b), (e) in an understood language.
#guard retailTradeAllowed {} knivesLabel true && !retailTradeAllowed {} knivesLabel false
#guard retailTradeAllowed {} filledJar false

-- Art. 15(5), (6): Belgium may require French, Dutch and German.
#guard languagesOk [.fr, .nl, .de] [.de, .en, .fr, .nl] && !languagesOk [.fr, .nl] [.fr, .en]

-- Art. 15(7), (8).
#guard placementAllowed .retail .useIndication .nearbyNotice false
#guard !placementAllowed .retail .responsiblePerson .nearbyNotice false
#guard placementAllowed .retail .responsiblePerson .nearbyNotice true
#guard !placementAllowed .retail .traceability .accompanyingDocuments true
#guard placementAllowed .otherStage .traceability .accompanyingDocuments false
#guard !placementAllowed .otherStage .useIndication .nearbyNotice true

-- Art. 15(9): a glazed plate releasing lead may not bear the symbol.
#guard !mayBearUseIndication {} leakyGlaze true && mayBearUseIndication {} cleanPlastic true
#guard !mayBearUseIndication {} cleanPlastic false

-- Art. 16(1).
#guard declarationOk true true true && !declarationOk true true false && declarationOk false false false

-- Arts. 17 and 28: traceability applies from 27 October 2006.
#guard decide (art17Applies ≤ (⟨2007, 1, 1⟩ : Date)) && decide ((⟨2006, 10, 26⟩ : Date) < art17Applies)
#guard identifiable false true false && !identifiable false false false

-- Art. 17(2) with Art. 18 of Regulation 178/2002: one-step queries over records.
def converterSupply : GeneralFoodLaw.Transfer := ⟨7, 1, .business 2⟩
def records : GeneralFoodLaw.Records := [(1, converterSupply), (2, converterSupply)]
#guard GeneralFoodLaw.forwardOf records 1 7 == [.business 2]
#guard GeneralFoodLaw.backOf records 2 7 == [1]

-- Art. 18.
def frenchSafeguard : Safeguard := ⟨true, true, true⟩
#guard frenchSafeguard.lawful && !({ frenchSafeguard with detailedGrounds := false }).lawful
#guard mayRetain frenchSafeguard false false && !mayRetain frenchSafeguard true false
#guard safeguardAmendmentProcedure == .regulatory

-- Art. 20(2).
#guard confidentialityGrantable .detailedDescriptions true false
#guard !confidentialityGrantable .detailedDescriptions true true
#guard confidentialityGrantable .trademark true true && !confidentialityGrantable .trademark false false

-- Art. 21.
#guard mayShareData true true true true && !mayShareData true true false true

-- Arts. 25 to 28.
#guard OldProvision.d80_590_annex.readAs == "Annex II"
#guard transitionalMarketingAllowed ⟨2004, 11, 30⟩ true false
#guard !transitionalMarketingAllowed ⟨2004, 12, 3⟩ true false
#guard !transitionalMarketingAllowed ⟨2004, 11, 30⟩ true true
#guard Institutions.OfficialJournal.entryIntoForce published none == ⟨2004, 12, 3⟩

end EuLaw.Food.FoodContactMaterialsTests
