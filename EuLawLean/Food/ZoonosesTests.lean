import EuLawLean.Food.Zoonoses

/-!
# Tests for Regulation (EC) No 2160/2003 (salmonella and zoonoses control)

Realistic cases for Arts. 1 to 10, 12, 16 and 18 and Annexes I and II (Parts B to E), with the
date dependence of the egg restriction (Regulation 1237/2007) and of the poultry meat criterion
(original text and Regulation 1086/2011).
-/

namespace EuLaw.Food.ZoonosesTests

open EuLaw.Time EuLaw.Food EuLaw.Food.Zoonoses

-- Art. 18: in force 12 December 2003, applicable 12 June 2004.
#guard application == ⟨2004, 6, 12⟩
#guard financialReportDue == ⟨2006, 12, 12⟩

-- Art. 1(3): a backyard flock and direct farm-gate sales are outside the Regulation.
#guard !inScope .privateDomestic && !inScope .directSupplySmall && inScope .commercial
#guard nationalRulesRequired .directSupplySmall && !nationalRulesRequired .privateDomestic

-- Art. 2(3)(b): two houses on the same farm with different status are one flock only if they
-- share the airspace.
def houseA : PoultryGroup := ⟨1, 1, true, 10⟩
def houseB : PoultryGroup := ⟨1, 2, true, 11⟩
def houseBShared : PoultryGroup := ⟨1, 2, true, 10⟩
#guard !sameFlock houseA houseB
#guard sameFlock houseA houseBShared

-- Art. 3(1)(a): a federal Member State with three authorities needs a contact point.
#guard contactPointNeeded 3 && !contactPointNeeded 1

-- Annex I: dates of the targets and of testing.
#guard targetDate .layingHens == ⟨2005, 12, 12⟩
#guard testingDate .broilers == ⟨2008, 6, 12⟩
#guard testingDate .breedingPigs == ⟨2010, 6, 12⟩
-- Footnote to column 4: a six-month postponement for missing data.
#guard targetDate .breedingPigs 6 == ⟨2009, 6, 12⟩
#guard (Population.slaughterPigs).stage == .slaughter

-- Art. 4(2), (3), (4), Art. 15: a target for laying hens, 2 % maximum positive.
def layerTarget : Target := ⟨some 200, none, some ⟨2010, 12, 31⟩, true, true⟩
def goodProcedure : TargetProcedure := ⟨true, true, true, ⟨2005, 11, 1⟩⟩
#guard layerTarget.wellFormed
#guard !({ layerTarget with maxPositiveBp := none } : Target).wellFormed
#guard targetProperlySet .layingHens 0 layerTarget goodProcedure
#guard !targetProperlySet .layingHens 0 layerTarget { goodProcedure with efsaConsulted := false }
#guard !targetProperlySet .layingHens 0 layerTarget { goodProcedure with established := ⟨2006, 1, 1⟩ }

-- Art. 4(5): broilers in transition from 12 June 2008 for three years.
#guard inTransitionalPeriod .broilers ⟨2010, 1, 1⟩
#guard !inTransitionalPeriod .broilers ⟨2011, 6, 12⟩
#guard transitionalCoverage .breedingGallus == some .fiveMostFrequent

-- Art. 5: a three-year national programme covering the three stages.
def nlProgramme : NationalProgramme :=
  ⟨true, 3, true, true, true, true, [.feedProduction, .primaryProduction, .processing]⟩
#guard nlProgramme.compliant
#guard !({ nlProgramme with years := 2 } : NationalProgramme).compliant
#guard !({ nlProgramme with stages := [.primaryProduction, .processing] } : NationalProgramme).compliant

-- Art. 5(7): six months after the target; Croatia joins on 1 July 2013, after the deadline.
#guard submissionDeadline ⟨2005, 12, 12⟩ none == ⟨2006, 6, 12⟩
#guard submissionDeadline ⟨2005, 12, 12⟩ (some ⟨2013, 7, 1⟩) == ⟨2013, 7, 1⟩

-- Art. 6(1): no request, six months; with a request on 1 March answered 20 April, two months.
#guard assessmentDeadline ⟨2006, 1, 15⟩ .noRequest == ⟨2006, 7, 15⟩
#guard assessmentDeadline ⟨2006, 1, 15⟩ (.request ⟨2006, 3, 1⟩ ⟨2006, 4, 20⟩) == ⟨2006, 6, 20⟩
#guard requestTimely ⟨2006, 1, 15⟩ (.request ⟨2006, 3, 1⟩ ⟨2006, 4, 20⟩)
#guard !requestTimely ⟨2006, 1, 15⟩ (.request ⟨2006, 3, 20⟩ ⟨2006, 4, 20⟩)
#guard answerTimely (.request ⟨2006, 3, 1⟩ ⟨2006, 4, 20⟩)
#guard !answerTimely (.request ⟨2006, 3, 1⟩ ⟨2006, 5, 2⟩)
#guard consideredForApproval false true

-- Art. 7: an integrator's programme approved in one Member State only.
def integrator : OperatorProgramme := ⟨true, true, [1]⟩
#guard integrator.mayApprove && integrator.partOfNational 1 && !integrator.partOfNational 2
#guard !({ integrator with compliesAnnexII := false } : OperatorProgramme).mayApprove

-- Art. 8(2): a feed additive against salmonella is outside Art. 8(1)(a) to (c).
#guard !art8RulesApply true

-- Art. 9(1): hatching eggs from a breeding flock dispatched in 2007.
def hatchingTested : Consignment := ⟨.breedingGallus, ⟨2007, 3, 1⟩, some ⟨2007, 2, 20⟩, true⟩
def hatchingUntested : Consignment := { hatchingTested with tested := none }
def hatchingEarly : Consignment := { hatchingUntested with dispatched := ⟨2006, 11, 1⟩ }
#guard hatchingTested.testingCompliant
#guard !hatchingUntested.testingCompliant
#guard hatchingEarly.testingCompliant
#guard !({ hatchingTested with certificateComplete := false } : Consignment).testingCompliant

-- Art. 9(2), (3): Finland and Sweden keep their special guarantees.
#guard mayRequireNationalCriteria .finlandOrSweden && !mayRequireNationalCriteria (.other false)

-- Art. 10: a third country exporting day-old chicks after 12 December 2006.
def tcGood : ThirdCountryProgramme := ⟨true, true, true, false, false⟩
def tcLax : ThirdCountryProgramme := ⟨true, true, true, true, true⟩
#guard mayBeListed .breedingGallus ⟨2008, 1, 1⟩ tcGood
#guard !mayBeListed .breedingGallus ⟨2008, 1, 1⟩ tcLax
#guard mayBeListed .breedingGallus ⟨2006, 1, 1⟩ tcLax
#guard art5_7Applies .regular && !art5_7Applies .establishingOrResuming

-- Art. 12: quality assurance and methods.
#guard qualityAssuranceDeadline (some ⟨2010, 1, 1⟩) == ⟨2012, 1, 1⟩
#guard testAcceptable true true false true false && !testAcceptable true false true false false

-- Annex II, Part B: sampling.
#guard samplingPhases .broilers == [.leavingForSlaughter]
#guard layingSampleOverdue .breedingGallus 15 && !layingSampleOverdue .breedingGallus 14
#guard layingSampleOverdue .layingHens 106 && !layingSampleOverdue .layingHens 100
#guard resultsBeforeSlaughterRequired .turkeys && !resultsBeforeSlaughterRequired .slaughterPigs
#guard !immunologicalTestingAllowed true false && immunologicalTestingAllowed true true

-- Annex II, Part C: S. Enteritidis confirmed in a broiler parent flock.
def parentSE : BreedingFinding := ⟨.enteritidis, false, false, true⟩
def parentMonophasic : BreedingFinding := ⟨.monophasicTyphimurium, true, true, false⟩
def parentUnconfirmed : BreedingFinding := ⟨.typhimurium, false, false, false⟩
#guard parentSE.triggersMeasures && parentMonophasic.triggersMeasures
#guard !parentUnconfirmed.triggersMeasures
#guard !breedingEggFateAllowed parentSE .incubatedOrSold && breedingEggFateAllowed parentSE .treatedForHumanConsumption

-- Annex II, Part D: target serotypes for laying hens (Art. 4(5)).
def layerTargets : Serotype → Bool := Serotype.isEnteritidisOrTyphimurium
-- A clean commercial flock outside any national programme.
def noProgramme : LayerFlock := ⟨true, false, false, false, false, none, false⟩
-- A flock in the programme infected with S. Infantis (no target serotype).
def infantisFlock : LayerFlock := ⟨true, true, false, false, false, some .infantis, false⟩
-- A flock in the programme infected with S. Enteritidis.
def seFlock : LayerFlock := { infantisFlock with infectedWith := some .enteritidis }
-- A flock identified as the source of an outbreak.
def outbreakFlock : LayerFlock := { infantisFlock with infectedWith := none, outbreakSource := true }

-- Date dependence: table eggs from a flock outside the programme, allowed until 31 December
-- 2008, barred from 1 January 2009.
#guard eggUseAllowed layerTargets ⟨2008, 12, 31⟩ noProgramme .tableEgg
#guard !eggUseAllowed layerTargets ⟨2009, 1, 1⟩ noProgramme .tableEgg
-- S. Infantis: barred under the original Part D (any infection), allowed under the new one.
#guard !eggUseAllowed layerTargets ⟨2008, 6, 1⟩ infantisFlock .tableEgg
#guard eggUseAllowed layerTargets ⟨2009, 6, 1⟩ infantisFlock .tableEgg
-- S. Enteritidis: never table eggs from the date of application; treated eggs always allowed.
#guard !eggUseAllowed layerTargets ⟨2005, 1, 1⟩ seFlock .tableEgg
#guard !eggUseAllowed layerTargets ⟨2012, 1, 1⟩ seFlock .tableEgg
#guard eggUseAllowed layerTargets ⟨2012, 1, 1⟩ seFlock .treated
-- Before the date of application nothing applies.
#guard eggUseAllowed layerTargets ⟨2004, 1, 1⟩ seFlock .tableEgg
-- The outbreak-source rule applies from 1 November 2007.
#guard partDVersion ⟨2007, 11, 1⟩ outbreakFlock == .amended
#guard partDVersion ⟨2007, 11, 1⟩ infantisFlock == .original
#guard partDVersion ⟨2004, 6, 11⟩ infantisFlock == .notYet

-- Annex II, Part D, point 2(a) to (c): Class B, marked, packaging centre only if the authority
-- is satisfied.
#guard RestrictedEggHandling.compliant ⟨true, true, true, true⟩
#guard !RestrictedEggHandling.compliant ⟨true, true, true, false⟩
#guard !RestrictedEggHandling.compliant ⟨false, true, false, false⟩

-- Annex II, Part D, point 4: lifting after a negative 300-bird examination.
def lift300 : LiftingCase := ⟨true, true, .caecaOviducts 300, false, true⟩
#guard lift300.mayLift
#guard !({ lift300 with protocol := .caecaOviducts 200 } : LiftingCase).mayLift
#guard !({ lift300 with noAntimicrobialsVerified := false } : LiftingCase).mayLift
#guard ConfirmationProtocol.valid (.eggs 4000 40) && !ConfirmationProtocol.valid (.eggs 4000 50)
#guard ConfirmationProtocol.valid (.samples 7 25 true) && !ConfirmationProtocol.valid (.samples 7 25 false)

-- Annex II, Part E: five 25 g units of broiler meat.
def clean : SampleUnit := ⟨25, []⟩
def infantisUnit : SampleUnit := ⟨25, [.infantis]⟩
def seUnit : SampleUnit := ⟨25, [.enteritidis]⟩
def cleanBatch : PoultryMeatBatch := ⟨.broilers, false, [clean, clean, clean, clean, clean]⟩
def infantisBatch : PoultryMeatBatch :=
  ⟨.broilers, false, [clean, infantisUnit, clean, clean, clean]⟩
def seBatch : PoultryMeatBatch := ⟨.turkeys, false, [clean, clean, seUnit, clean, clean]⟩
def seForCooking : PoultryMeatBatch := { seBatch with forTreatment := true }
def pork : PoultryMeatBatch := { seBatch with population := .slaughterPigs }

-- The criterion by date: none, original, Row 1.28.
#guard meatCriterion ⟨2010, 12, 11⟩ == .notYet
#guard meatCriterion ⟨2010, 12, 12⟩ == .absenceAllSalmonella
#guard meatCriterion ⟨2011, 11, 30⟩ == .absenceAllSalmonella
#guard meatCriterion ⟨2011, 12, 1⟩ == .row128

-- S. Infantis: compliant before 12 December 2010, not compliant in 2011, compliant again
-- from 1 December 2011 (Row 1.28 covers only S. Enteritidis and S. Typhimurium).
#guard meatCompliant ⟨2010, 6, 1⟩ infantisBatch
#guard !meatCompliant ⟨2011, 6, 1⟩ infantisBatch
#guard meatCompliant ⟨2012, 6, 1⟩ infantisBatch
-- S. Enteritidis fails under both criteria.
#guard !meatCompliant ⟨2011, 6, 1⟩ seBatch && !meatCompliant ⟨2015, 6, 1⟩ seBatch
#guard meatCompliant ⟨2015, 6, 1⟩ cleanBatch
-- Part E, point 3: meat for heat treatment; pig meat is not poultry meat.
#guard meatCompliant ⟨2015, 6, 1⟩ seForCooking && meatCompliant ⟨2015, 6, 1⟩ pork
-- Row 1.28 needs five units.
#guard !meatCompliant ⟨2015, 6, 1⟩ { cleanBatch with units := [clean, clean, clean] }
#guard meatCompliant ⟨2011, 6, 1⟩ { cleanBatch with units := [clean, clean, clean] }

-- C-443/13 Reindl: the same result at retail (an Innsbruck supermarket) as at processing.
#guard meatCompliantAt .retail ⟨2012, 6, 1⟩ seBatch == meatCompliantAt .processing ⟨2012, 6, 1⟩ seBatch
-- With Art. 14 of Regulation 178/2002.
#guard !mayBePlaced ⟨false, false⟩ ⟨2012, 6, 1⟩ seBatch && mayBePlaced ⟨false, false⟩ ⟨2012, 6, 1⟩ cleanBatch

end EuLaw.Food.ZoonosesTests
