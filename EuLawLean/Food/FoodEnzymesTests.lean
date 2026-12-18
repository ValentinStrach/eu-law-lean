import EuLawLean.Food.FoodEnzymes

/-!
# Tests for the food enzymes Regulation (EC) No 1332/2008

Realistic cases for Arts. 1 to 24 of consolidated version 02008R1332-20121203.
-/

namespace EuLaw.Food.FoodEnzymesTests

open EuLaw.Time EuLaw.Food EuLaw.Food.FoodEnzymes

-- Art. 1: the three provisions.
#guard provisions.length == 3
#guard .communityList ∈ provisions && .conditionsOfUse ∈ provisions && .labellingRules ∈ provisions

-- Art. 2: rennet added to milk for coagulation is a food enzyme in scope.
def rennet : FoodEnzymeFacts := ⟨.animals, true, true, [.processing]⟩
#guard rennet.isFoodEnzyme
#guard inScope rennet.isFoodEnzyme none false
-- An enzyme used only to produce a food additive (Art. 2(2)(a)) or a processing aid
-- (Art. 2(2)(b)) is out of scope, but the same enzyme used as such in food is covered.
#guard !inScope true (some .foodAdditive) false
#guard !inScope true (some .processingAid) false
#guard inScope true none false
-- A microbial culture traditionally used in cheese making, incidentally producing enzymes
-- (Art. 2(4), recital (4)), is not a food enzyme.
#guard microbialCultureExcluded true true false
#guard !inScope true none (microbialCultureExcluded true true false)
-- A culture specifically used to produce enzymes is not excluded by Art. 2(4).
#guard !microbialCultureExcluded true true true

-- Art. 3(2)(a): invertase from an Aspergillus niger fermentation, added during manufacturing.
def invertase : FoodEnzymeFacts := ⟨.fermentationProduct, true, true, [.manufacturing]⟩
#guard invertase.isFoodEnzyme
#guard allStages.length == 7
-- A digestive enzyme for human consumption: not added to food, not a food enzyme.
def digestiveEnzyme : FoodEnzymeFacts := ⟨.microOrganisms, true, false, []⟩
#guard !digestiveEnzyme.isFoodEnzyme
-- Never added at any stage: not a food enzyme.
#guard !(⟨.plants, true, true, []⟩ : FoodEnzymeFacts).isFoodEnzyme
-- Art. 3(2)(b): a preparation with one enzyme and incorporated additives for storage/dilution.
#guard (⟨1, true, true, [.storage, .dilution]⟩ : PreparationFacts).isFoodEnzymePreparation
#guard !(⟨0, true, true, [.storage]⟩ : PreparationFacts).isFoodEnzymePreparation
#guard !(⟨1, true, false, [.storage]⟩ : PreparationFacts).isFoodEnzymePreparation

-- Arts. 4, 5 and 7: a two-entry sample of the Community list.
def invertaseEntry : ListEntry :=
  { name := "E 1103 Invertase", specifications := "from Aspergillus niger; purity per list",
    foods := ["sugar confectionery"], conditions := "quantum satis", limit := ⟨none⟩,
    saleToFinalConsumerRestricted := false, foodLabelling := [] }
def lysozymeEntry : ListEntry :=
  { name := "E 1105 Lysozyme", specifications := "from hen egg white",
    foods := ["cheese"], conditions := "at most 400 mg/kg", limit := ⟨some 400⟩,
    saleToFinalConsumerRestricted := true, foodLabelling := ["specific treatment of the food"] }
def sampleList : CommunityList := [invertaseEntry, lysozymeEntry]
-- Art. 4: only listed enzymes may be placed on the market as such.
#guard mayPlaceAsSuch sampleList "E 1103 Invertase"
#guard !mayPlaceAsSuch sampleList "E 9999 Unknown"
-- Art. 7(2)(d), quantum satis: any amount of invertase in confectionery.
#guard mayPlaceOnMarket sampleList "E 1103 Invertase" "sugar confectionery" 100000
-- Art. 7(2)(c), (d): lysozyme only in cheese and at most 400.
#guard mayPlaceOnMarket sampleList "E 1105 Lysozyme" "cheese" 400
#guard !mayPlaceOnMarket sampleList "E 1105 Lysozyme" "cheese" 401
#guard !mayPlaceOnMarket sampleList "E 1105 Lysozyme" "wine" 100
-- Art. 5: an unlisted enzyme is prohibited in food as well.
#guard !mayPlaceOnMarket sampleList "E 9999 Unknown" "cheese" 1

-- Art. 6: general conditions for inclusion.
#guard inclusionConditions false true false
#guard !inclusionConditions true true false
#guard !inclusionConditions false false false
#guard !inclusionConditions false true true
#guard misleadingAspects.length == 6

-- Art. 7(1), (3): inclusion and amendment under the procedure of Regulation 1331/2008.
#guard mayBeIncluded true true
#guard !mayBeIncluded false true
#guard listAmendedBy1331 true && !listAmendedBy1331 false

-- Art. 8: GM conditions.
#guard gmoAuthorisationNeeded false false
#guard !gmoAuthorisationNeeded true false
#guard gmoAuthorisationNeeded true true
#guard !newSourceNeedsAuthorisation true true
#guard newSourceNeedsAuthorisation true false

-- Arts. 9 and 15: interpretation decisions under the regulatory procedure; the committee.
#guard interpretationProcedure == .regulatory
#guard transitionalMeasuresProcedure == .regulatoryWithScrutiny
#guard art5_6PeriodMonths == 3
#guard committeeName == "Standing Committee on the Food Chain and Animal Health"

-- Arts. 10 and 11: B2B labelling.
#guard b2bLabellingOk true true true
#guard !b2bLabellingOk false true true
#guard !b2bLabellingOk true false true
#guard allB2BParticulars.length == 11
-- A complete B2B package: every required particular on the packaging.
#guard allB2BParticulars.all (fun p => p.onPackaging (p.required true true true) false false)
-- (c) is required only if necessary, (e) only if omission precludes appropriate use,
-- (k) only where relevant.
#guard B2BParticular.storageConditions.required true false false
#guard !(B2BParticular.storageConditions.required false false false)
#guard B2BParticular.instructions.required false true false
#guard !(B2BParticular.instructions.required false false false)
#guard B2BParticular.allergenInfo.required false false true
#guard !(B2BParticular.allergenInfo.required false false false)
-- Art. 11(4): "not for retail sale" moves only (e) to (g) to the consignment documents.
#guard B2BParticular.instructions.onPackaging true true false == false
#guard B2BParticular.operator.onPackaging true true false == false
#guard B2BParticular.quantityLimit.onPackaging true true false == false
#guard B2BParticular.name.onPackaging true true false == true
-- Art. 11(5): with tankers nothing has to be on the packaging.
#guard allB2BParticulars.all (fun p => p.onPackaging true false true == false)
-- Art. 11(2), (3): ingredient lists in descending order of weight.
#guard descendingByWeight [50, 30, 20]
#guard !descendingByWeight [50, 60, 20]

-- Art. 12: the final consumer gets only the name and the use statement.
#guard consumerParticulars.length == 2

-- Art. 13: the three reserved subjects.
#guard otherLabellingLaws.length == 3

-- Art. 14: information obligations.
#guard informImmediately true true
#guard !informImmediately true false
#guard dataDueBeforeMarketing true true
#guard !dataDueBeforeMarketing true false
#guard actualUseReported false false false
#guard actualUseReported true true true
#guard !actualUseReported true true false

-- Art. 16: the financing legal basis.
#guard financingLegalBasis == "Art. 66(1)(c) of Regulation (EC) No 882/2004"

-- Art. 17: Register, deadline (42 months after the Art. 9(1) implementing measures of
-- Regulation 1331/2008, applied here from 11 January 2013), adoption conditions.
#guard (Register.mk ["E 1103 Invertase"] true true).compliant
#guard !(Register.mk ["E 1103 Invertase"] false true).compliant
def measures2013 : Date := ⟨2013, 1, 11⟩
#guard applicationDeadline measures2013 == ⟨2016, 7, 11⟩
#guard measures2013.addMonths 24 == ⟨2015, 1, 11⟩
#guard applicationDeadline measures2013 == measures2013.addMonths 42
example : measures2013.addMonths 24 ≤ applicationDeadline measures2013 := by decide
#guard listAdoptable true && !listAdoptable false
#guard nineMonthOpinionPeriodApplies == false

-- Art. 18: mandatory inclusions and the 20 January 2010 sell-off.
#guard mandatoryInclusions.length == 5
#guard mayStillBeMarketed true ⟨2009, 6, 1⟩ ⟨2011, 6, 1⟩ ⟨2011, 6, 1⟩
#guard mayStillBeMarketed false ⟨2010, 1, 19⟩ ⟨2012, 6, 1⟩ ⟨2012, 6, 1⟩
#guard !mayStillBeMarketed false ⟨2010, 1, 20⟩ ⟨2012, 6, 1⟩ ⟨2012, 6, 1⟩
#guard !mayStillBeMarketed false ⟨2010, 1, 19⟩ ⟨2012, 6, 1⟩ ⟨2012, 6, 2⟩

-- Arts. 19 to 23: the five amendments; Art. 23 excludes in-scope enzymes from novel foods.
#guard amendments.length == 5
#guard novelFoodsExclusion true && !novelFoodsExclusion false

-- Art. 24 and M1: dates and their order.
#guard published == ⟨2008, 12, 31⟩
#guard inForce == ⟨2009, 1, 20⟩
#guard labellingAppliesFrom == ⟨2010, 1, 20⟩
#guard art4Applies ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩
#guard !art4Applies ⟨2015, 1, 1⟩ ⟨2014, 12, 31⟩
#guard nationalRulesApply ⟨2015, 1, 1⟩ ⟨2014, 12, 31⟩
#guard !nationalRulesApply ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩
#guard m1Published == ⟨2012, 11, 13⟩
#guard m1InForce == ⟨2012, 12, 3⟩
example : inForce < labellingAppliesFrom ∧ labellingAppliesFrom < m1InForce := by decide

end EuLaw.Food.FoodEnzymesTests
