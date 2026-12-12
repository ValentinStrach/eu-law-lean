import EuLawLean.Environment.PaintsVOC

/-! Boundary cases for Directive 2004/42/EC, Arts. 1 to 4, 14 and 15 and Annexes I to III. -/

namespace EuLaw.Environment.PaintsVOC.Tests

open EuLaw.Time

#guard entryIntoForce == ⟨2004, 4, 30⟩
#guard transpositionDeadline == ⟨2005, 10, 30⟩
#guard authorityNotifiedInTime ⟨2005, 1, 4⟩ ⟨2005, 4, 30⟩
#guard !authorityNotifiedInTime ⟨2005, 1, 4⟩ ⟨2005, 5, 1⟩
#guard !authorityNotifiedInTime ⟨2005, 4, 30⟩ ⟨2005, 1, 4⟩
private def domestic : Transposition := ⟨⟨2005, 10, 30⟩, true, true, true, true⟩
#guard domestic.satisfies
#guard !({domestic with effective := ⟨2005, 10, 31⟩} : Transposition).satisfies
#guard !({domestic with correspondenceTableCommunicated := false} : Transposition).satisfies
#guard interiorWall 25000 == .matt && interiorWall 25001 == .glossy
#guard trimWoodstain (some 4999) == .minimalBuildWoodstain
#guard trimWoodstain (some 5000) == .trimVarnishWoodstain
#guard isWashPrimer 50 true false false && !isWashPrimer 49 true false false
#guard !isWashPrimer 50 false false false && isWashPrimer 0 false true false && isWashPrimer 0 false false true
#guard isVOC true (-10000) && isVOC true 250000 && !isVOC true 250001 && !isVOC false 20000

-- The two paint columns can converge, stay unchanged, or fall by different amounts.
#guard Paint.matt.limits == ⟨75, 30, 400, 30⟩
#guard Paint.exteriorMineral.limit .solventBorne .two == 430
#guard Paint.trimCladding.limit .waterBorne .two == 130
#guard Paint.trimVarnishWoodstain.limit .solventBorne .two == 400
#guard Paint.minimalBuildWoodstain.limit .solventBorne .two == 700
#guard Paint.primer.limit .solventBorne .one == 450
#guard Paint.bindingPrimer.limit .solventBorne .two == 750
#guard Paint.onePackPerformance.limit .waterBorne .two == 140
#guard Paint.twoPackPerformance.limit .solventBorne .one == 550
#guard Paint.multicoloured.limit .waterBorne .one == 150
#guard Paint.decorativeEffect.limit .solventBorne .two == 200
#guard ([.preparatory, .precleaner, .bodyfiller, .surfacerOrGeneralPrimer, .washPrimer, .topcoat, .specialFinish]
  : List Refinish).map Refinish.limit == [850, 200, 250, 540, 780, 420, 840]

private def matt : Product := .building (interiorWall 25000) .waterBorne true false
private def sold : Transaction := ⟨true, false, false⟩
private def donated : Transaction := ⟨false, true, false⟩
private def imported : Transaction := ⟨false, false, true⟩
private def now : Date := ⟨2026, 12, 12⟩
-- A one-litre, one-kilogram ready-to-use batch. 45 g of VOC are present but 15 g
-- become part of the coating during drying. The label states the product maximum, 30 g/l.
private def paint : Sample := ⟨1000000, 45000, 15000, 1000, 350, true⟩
private def label (c : Subcategory) (limitGL maximumMilliGL : Nat) : Label :=
  ⟨c, fun _ => some limitGL, maximumMilliGL⟩
private def sale : File where
  product := matt
  date := now
  transaction := sold
  sample := paint
  method := .astmD2369_2003
  nationalRevisionInEffect := true
  label := some (label (.paint .matt) 30 30000)
  productMaximumMilliGL := 30000
  provedProduction := none
  installation := none
  heritage := none
  quantityMl := 1000

#guard sale.assess == .ordinaryCompliance
#guard ({sale with transaction := donated} : File).assess == .ordinaryCompliance
#guard ({sale with transaction := imported} : File).assess == .ordinaryCompliance
#guard ({sale with transaction := ⟨false, false, false⟩} : File).assess == .noPlacement
#guard ({sale with product := .building .matt .waterBorne true true} : File).assess == .outsideProductScope
#guard ({sale with product := .building .matt .waterBorne false false} : File).assess == .outsideProductScope
#guard ({sale with product := .vehicle .topcoat true false} : File).assess == .outsideProductScope
#guard ({sale with product := .other} : File).assess == .outsideProductScope
#guard ({sale with label := none} : File).assess == .defectiveLabel
#guard ({sale with label := some (label (.paint .glossy) 30 30000)} : File).assess == .defectiveLabel
#guard ({sale with label := some (label (.paint .matt) 75 30000)} : File).assess == .defectiveLabel
#guard ({sale with label := some (label (.paint .matt) 30 29999)} : File).assess == .defectiveLabel
#guard ({sale with method := .iso11890Part2_2006} : File).assess == .insufficientMeasurement
#guard ({sale with sample := {paint with incorporatedDuringDryingMg := 45001}} : File).assess == .insufficientMeasurement
#guard ({sale with sample := {paint with waterMl := 1001}} : File).assess == .insufficientMeasurement

-- If 1 mg more of the final diluted mixture remains VOC, the fraction exceeds the
-- ceiling by 0.001 g/l. An accurate label does not cure it.
private def excess : File := {sale with
  sample := {paint with grossVOCMg := 45001}
  productMaximumMilliGL := 30001
  label := some (label (.paint .matt) 30 30001)}
#guard excess.assess == .overLimit
#guard ({sale with sample := {paint with grossVOCMg := 44999}} : File).assess == .ordinaryCompliance

-- Exactly 15% by mass accepts the part 1 alternative with no reactive diluent.
private def fraction : Sample := ⟨1000000, 150000, 0, 1000, 300, false⟩
#guard fraction.methodAllowed true .iso11890Part1_2007
#guard !({fraction with grossVOCMg := 149999} : Sample).methodAllowed true .iso11890Part1_2007
#guard ({fraction with grossVOCMg := 149999} : Sample).methodAllowed true .iso11890Part2_2006
#guard !fraction.methodAllowed false .iso11890Part2_2006 && fraction.methodAllowed false .iso11890Part2_2002
#guard !fraction.methodAllowed true .iso11890Part2_2002 && !fraction.methodAllowed true .other
#guard !revisedMethods ⟨2010, 12, 9⟩ true && revisedMethods ⟨2010, 12, 10⟩ true
#guard !revisedMethods ⟨2012, 6, 9⟩ false && revisedMethods ⟨2012, 6, 10⟩ false

-- Body-shop preparations retain their water. A topcoat with 210 g of VOC in one litre,
-- of which 500 ml is water, is at the 420 g/l ceiling on the required basis.
private def auto (r : Refinish) (s : Sample) (maximumMilliGL : Nat) : File :=
  {sale with
    product := .vehicle r true true
    method := .iso11890Part2_2006
    sample := s
    label := some (label (Row.vehicle r).subcategory r.limit maximumMilliGL)
    productMaximumMilliGL := maximumMilliGL}
private def top : Sample := {fraction with grossVOCMg := 210000, waterMl := 500}
#guard (auto .topcoat top 420000).assess == .ordinaryCompliance
#guard (auto .topcoat {top with grossVOCMg := 210001} 420002).assess == .overLimit
#guard 210001 ≤ Refinish.topcoat.limit * top.volumeMl
#guard (auto .topcoat {top with waterMl := 1000} 420000).assess == .insufficientMeasurement
#guard (auto .precleaner {top with grossVOCMg := 200000} 200000).assess == .ordinaryCompliance
#guard (auto .precleaner {top with grossVOCMg := 200001} 200001).assess == .overLimit
#guard (auto .preparatory {top with grossVOCMg := 850000} 850000).assess == .ordinaryCompliance
#guard (auto .specialFinish {top with grossVOCMg := 420000} 840000).assess == .ordinaryCompliance

-- Stock transitions. The 2007 scheme had no predecessor limit. In 2010 documented
-- old architectural stock still has to meet phase I. An old production date for a
-- vehicle product cannot open a new grace period in 2010.
#guard ({excess with date := ⟨2006, 12, 31⟩} : File).assess == .beforeFirstPhase
private def phaseOneStock : File := {sale with
  date := ⟨2007, 1, 1⟩
  label := none
  provedProduction := some ⟨2006, 12, 31⟩}
#guard phaseOneStock.assess == .sellThrough
#guard ({phaseOneStock with date := ⟨2007, 12, 31⟩} : File).assess == .sellThrough
#guard ({phaseOneStock with date := ⟨2008, 1, 1⟩} : File).assess == .defectiveLabel
#guard ({phaseOneStock with provedProduction := none} : File).assess == .defectiveLabel
#guard ({phaseOneStock with provedProduction := some ⟨2007, 1, 1⟩} : File).assess == .defectiveLabel

private def phaseTwoStock : File := {sale with
  date := ⟨2010, 1, 1⟩
  sample := {paint with grossVOCMg := 55000}
  label := some (label (.paint .matt) 75 40000)
  productMaximumMilliGL := 40000
  provedProduction := some ⟨2009, 12, 31⟩}
#guard ({phaseTwoStock with date := ⟨2009, 12, 31⟩} : File).assess == .ordinaryCompliance
#guard phaseTwoStock.assess == .sellThrough
#guard ({phaseTwoStock with date := ⟨2010, 12, 31⟩} : File).assess == .sellThrough
#guard ({phaseTwoStock with date := ⟨2011, 1, 1⟩} : File).assess == .defectiveLabel
#guard ({phaseTwoStock with provedProduction := some ⟨2010, 1, 1⟩} : File).assess == .defectiveLabel
#guard ({phaseTwoStock with label := none} : File).assess == .defectiveLabel
private def badEarlier : File := {phaseTwoStock with
  sample := {paint with grossVOCMg := 91000}
  productMaximumMilliGL := 76000
  label := some ⟨.paint .matt, fun | .one => some 75 | .two => some 30, 76000⟩}
#guard badEarlier.assess == .overLimit
#guard ({phaseTwoStock with product := .vehicle .precleaner true true} : File).assess == .defectiveLabel

-- Only a sale for exclusive use in a covered activity at a registered/authorised site
-- benefits. An ordinary repair shop or a dual-use retail product fails.
private def industrial : File := {excess with label := none, installation := some ⟨true, true, true⟩}
#guard industrial.assess == .industrialExemption
#guard ({industrial with transaction := donated} : File).assess == .defectiveLabel
#guard ({industrial with installation := some ⟨false, true, true⟩} : File).assess == .defectiveLabel
#guard ({industrial with installation := some ⟨true, false, true⟩} : File).assess == .defectiveLabel
#guard ({industrial with installation := some ⟨true, true, false⟩} : File).assess == .defectiveLabel

private def permit : HeritageLicence := ⟨true, .designatedBuilding, true, true, 1000⟩
private def monument : File := {excess with heritage := some permit}
#guard monument.assess == .heritageSale
#guard ({monument with quantityMl := 1001} : File).assess == .overLimit
#guard ({monument with label := none} : File).assess == .defectiveLabel
#guard ({monument with transaction := imported} : File).assess == .overLimit
#guard ({monument with heritage := some {permit with validForThisSaleAndPurchase := false}} : File).assess == .overLimit
#guard ({monument with heritage := some {permit with object := .other}} : File).assess == .overLimit
#guard ({monument with heritage := some {permit with restorationOrMaintenance := false}} : File).assess == .overLimit
#guard ({monument with heritage := some {permit with strictlyLimited := false}} : File).assess == .overLimit

-- The competent State's individual authorisation concerns this transaction only.
#guard restrictionPrecluded sale.product (sale.assess == .ordinaryCompliance) .harmonisedProductRequirement
#guard !restrictionPrecluded sale.product true .consumerOrWorkerProtection
#guard !restrictionPrecluded (.vehicle .topcoat true true) true .emissionsFromRefinishing
#guard !restrictionPrecluded (.building .matt .waterBorne true true) true .harmonisedProductRequirement
#guard !restrictionPrecluded excess.product false .harmonisedProductRequirement

end EuLaw.Environment.PaintsVOC.Tests
