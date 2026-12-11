import EuLawLean.Fisheries.Eel

/-!
# Tests for Regulation (EC) No 1100/2007 (recovery of the European eel stock)

Realistic cases for `EuLaw.Fisheries.Eel`. Efforts are in fishing days and catches in kilograms;
the figures are illustrative, not taken from a particular Eel Management Plan or report.
-/

namespace EuLaw.Fisheries.Eel.Tests

open EuLaw.Time EuLaw.Fisheries.Eel

-- Art. 13: entry into force
#guard inForce == ⟨2007, 9, 25⟩

-- Art. 1: scope
def loireEstuary : Waters := ⟨.estuary, .icesVIII, true⟩
def balticLagoon : Waters := ⟨.coastalLagoon, .icesIII, true⟩
def danubeDelta : Waters := ⟨.riverOrInland, .blackSea, true⟩
def icelandicWaters : Waters := ⟨.communityWaters, .other, true⟩
def americanEel : Waters := ⟨.riverOrInland, .icesVII, false⟩
#guard loireEstuary.inScope false
#guard balticLagoon.inScope false
#guard !danubeDelta.inScope false
#guard danubeDelta.inScope true
#guard !icelandicWaters.inScope true
#guard !americanEel.inScope true

-- Art. 2(1): basin designation
#guard BasinDesignation.riverBasin.allowed false
#guard !BasinDesignation.wholeTerritory.allowed false
#guard BasinDesignation.regionalUnit.allowed true

-- Art. 2(4): 40 % escapement objective (pristine 1 000 t)
#guard objectiveMet 400 1000
#guard objectiveMet 520 1000
#guard !objectiveMet 399 1000
#guard objectiveMet 0 0

-- Art. 2(5) to (11): plan content
#guard examplePlan.complete
def noNonFishery : Plan := { examplePlan with measures := [.reduceCommercialFishing, .restocking] }
#guard !noNonFishery.complete
def noNonFisheryJustified : Plan := { noNonFishery with nonFisheryNotNecessary := true }
#guard noNonFisheryJustified.complete
def noRestockingPercentages : Plan := { examplePlan with restockingPercentages := false }
#guard !noRestockingPercentages.complete
def noTarget : Plan := { examplePlan with target := ⟨[], false⟩ }
#guard !noTarget.complete
#guard (TargetBasis.mk [.pre1980Data, .habitatBased] true).valid

-- Art. 3: exemption
def landlockedRequest : ExemptionRequest := ⟨⟨2007, 12, 20⟩, true, true⟩
def lateRequest : ExemptionRequest := ⟨⟨2008, 2, 1⟩, true, true⟩
#guard landlockedRequest.effective
#guard !lateRequest.effective
#guard !({ landlockedRequest with approved := false } : ExemptionRequest).effective

-- Arts. 4 and 5: the default reduction
def noPlan : PlanHistory := ⟨false, none, none, none, none, none⟩
#guard !noPlan.reductionRequired ⟨2008, 12, 31⟩
#guard noPlan.reductionRequired ⟨2009, 1, 1⟩
def exemptState : PlanHistory := { noPlan with exempt := true }
#guard !exemptState.reductionRequired ⟨2010, 1, 1⟩
def approvedPlan : PlanHistory := ⟨false, some ⟨2008, 12, 18⟩, some ⟨2009, 9, 15⟩, none, none, none⟩
#guard !approvedPlan.reductionRequired ⟨2009, 1, 1⟩
#guard !approvedPlan.reductionRequired ⟨2012, 1, 1⟩
def latePlan : PlanHistory := ⟨false, some ⟨2009, 3, 1⟩, some ⟨2010, 2, 1⟩, none, none, none⟩
#guard latePlan.reductionRequired ⟨2009, 6, 1⟩
#guard !latePlan.reductionRequired ⟨2010, 2, 1⟩
-- rejected on 15 March 2010: reduction due from 15 June 2010
def rejectedPlan : PlanHistory := ⟨false, some ⟨2008, 12, 30⟩, none, some ⟨2010, 3, 15⟩, none, none⟩
#guard rejectionReductionFrom ⟨2010, 3, 15⟩ == ⟨2010, 6, 15⟩
#guard !rejectedPlan.reductionRequired ⟨2010, 6, 14⟩
#guard rejectedPlan.reductionRequired ⟨2010, 6, 15⟩
-- revised plan submitted on 10 June 2010 and approved on 1 October 2010
def revisedPlan : PlanHistory := { rejectedPlan with revisedSubmitted := some ⟨2010, 6, 10⟩, revisedApprovedOn := some ⟨2010, 10, 1⟩ }
#guard revisedPlan.reductionRequired ⟨2010, 7, 1⟩
#guard !revisedPlan.reductionRequired ⟨2010, 10, 1⟩
-- a revision submitted after three months does not stop the reduction
def lateRevision : PlanHistory := { revisedPlan with revisedSubmitted := some ⟨2010, 7, 1⟩ }
#guard lateRevision.reductionRequired ⟨2011, 1, 1⟩

-- Arts. 4(2) and 4(3): 50 % reduction (2004-2006 average effort 1 000 days)
def effortBase : Baseline := ⟨1100, 1000, 900⟩
#guard reducedBy 5000 effortBase 500
#guard !reducedBy 5000 effortBase 501
#guard (Reduction.mk .effort effortBase 480 0).compliant
#guard !(Reduction.mk .effort effortBase 700 300).compliant
-- catches: average 6 000 kg, current 4 000 kg, 1 000 kg equivalent escapement by turbine stops
def catchBase : Baseline := ⟨7000, 6000, 5000⟩
#guard (Reduction.mk .catches catchBase 4000 1000).compliant
#guard !(Reduction.mk .catches catchBase 4000 999).compliant
#guard (Reduction.mk .catches catchBase 3000 0).compliant

-- Art. 5(2) and (3): implementation and year-round fishing
#guard implementationDue ⟨2009, 5, 1⟩ == ⟨2009, 7, 1⟩
#guard implementationDue ⟨2010, 3, 1⟩ == ⟨2010, 3, 1⟩
#guard yearRoundFishing true true none ⟨2009, 7, 1⟩
#guard !yearRoundFishing true true none ⟨2009, 6, 30⟩
#guard yearRoundFishing true true (some ⟨2009, 4, 1⟩) ⟨2009, 6, 30⟩
#guard !yearRoundFishing true false none ⟨2010, 1, 1⟩

-- Art. 6: transboundary basins
def rhine : Basin := ⟨3, false, true, true⟩
def minho : Basin := ⟨2, true, false, false⟩
def narva : Basin := ⟨1, false, true, false⟩
#guard rhine.jointRequired
#guard !rhine.nationalPartAllowed
#guard minho.nationalPartAllowed
#guard narva.nationalPartAllowed

-- Art. 7: restocking
#guard isSmallEel 70
#guard !isSmallEel 120
#guard reservationApplies true true
#guard !reservationApplies false true
#guard requiredShareBp 0 ⟨2009, 12, 1⟩ none == 3500
#guard requiredShareBp 2 ⟨2011, 12, 1⟩ none == 4500
#guard requiredShareBp 3 ⟨2013, 7, 31⟩ none == 6000
#guard requiredShareBp 8 ⟨2012, 1, 1⟩ none == 6000
#guard requiredShareBp 4 ⟨2014, 1, 1⟩ (some 5000) == 5000
-- 10 000 kg of glass eels caught
#guard reservedEnough 10000 6000 6000
#guard !reservedEnough 10000 5999 6000
#guard planYear ⟨2009, 7, 1⟩ ⟨2010, 6, 30⟩ == 0
#guard planYear ⟨2009, 7, 1⟩ ⟨2013, 7, 31⟩ == 4
#guard (Schedule.mk ⟨2009, 7, 1⟩ [3500, 4100, 4700, 5300, 6000]).valid
#guard !(Schedule.mk ⟨2009, 7, 1⟩ [3500, 4000, 4500, 5000, 5500]).valid
#guard !(Schedule.mk ⟨2009, 7, 1⟩ [3000, 4000, 5000, 6000]).valid
#guard !(Schedule.mk ⟨2009, 7, 1⟩ [3500, 5000, 5200, 6000]).valid
-- a plan applied from 1 October 2013 must reserve 60 % from its first year
#guard !(Schedule.mk ⟨2013, 10, 1⟩ [3500, 4000]).valid
#guard (Schedule.mk ⟨2013, 10, 1⟩ [6000]).valid
#guard conservationMeasure true 150 true
#guard !conservationMeasure true 200 true
#guard (RestockingSystems.mk true true).ok
#guard !(RestockingSystems.mk true false).ok

-- Art. 8: Community waters (average 1 000 fishing days)
#guard isCommunityWaters true false
#guard !isCommunityWaters true true
#guard art8RequiredBp ⟨2009, 6, 30⟩ == 0
#guard art8RequiredBp ⟨2009, 7, 1⟩ == 1500
#guard art8RequiredBp ⟨2011, 1, 1⟩ == 3000
#guard art8RequiredBp ⟨2014, 7, 1⟩ == 5000
#guard communityWatersCompliant effortBase 850 ⟨2009, 9, 1⟩
#guard !communityWatersCompliant effortBase 850 ⟨2010, 9, 1⟩
#guard communityWatersCompliant effortBase 700 ⟨2013, 9, 1⟩
#guard !communityWatersCompliant effortBase 700 ⟨2014, 9, 1⟩

-- Art. 9: reports
#guard reportDeadline 0 == ⟨2012, 6, 30⟩
#guard reportDeadline 2 == ⟨2018, 6, 30⟩
#guard reportDeadline 3 == ⟨2024, 6, 30⟩
#guard (Report.mk true true true true).complete
#guard !(Report.mk true true false true).complete

-- Arts. 10 to 12
#guard (ControlSystem.mk true true).ok
#guard !(ControlSystem.mk true false).ok
#guard (FishingInfo.mk false false false true).compliant ⟨2008, 6, 1⟩
#guard !(FishingInfo.mk false true true true).compliant ⟨2009, 1, 1⟩
#guard (FishingInfo.mk true true true true).compliant ⟨2009, 1, 1⟩
#guard (TradeControls.mk false false false).compliant ⟨2009, 6, 30⟩
#guard !(TradeControls.mk true true false).compliant ⟨2009, 7, 1⟩

end EuLaw.Fisheries.Eel.Tests
