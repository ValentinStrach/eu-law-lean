import EuLawLean.InternalMarket.NominalQuantities

/-!
# Directive 2007/45/EC on nominal quantities for prepacked products, tests

Compare the six complete sets of accepted whole ml inside their intervals to Annex
section 1. Also exercise fractional volumes, product classification, exceptions,
the unit of sale, expiry of national options and the implementation calendar.
-/

namespace EuLaw.InternalMarket.NominalQuantitiesTests

open EuLaw.Time EuLaw.InternalMarket.NominalQuantities

/-- Art. 8(1). A date after the national options expired and the shochu rule took effect. -/
private def today : Date := ⟨2026, 12, 12⟩

/-- Art. 1(1). A sealed, fixed-quantity retail product packed before purchase. -/
private def retail : Presentation := ⟨true, false, true, true, false, false⟩

/-- Art. 3 and Annex section 2. Ordinary still wine. -/
private def still : Drink := .wine .other false

/-- Art. 3 and Annex section 2. A spirit outside the shochu derogation. -/
private def spirit : Drink := .spirit false true true

/-- Art. 3 and Annex section 1. Check both endpoints independently of the size list,
    every whole ml on the interval, and one microlitre beyond each end. -/
private def checkRow (drink : Drink) (c : Category) (lo hi : Nat) (expected : List Nat) : Bool :=
  let accepted := (List.range' lo (hi + 1 - lo)).filter fun n => sizeAllowed today drink (ml n)
  category drink == c && (row c).lowerMl == lo && (row c).upperMl == hi &&
    inInterval c (ml lo) && inInterval c (ml hi) && accepted == expected &&
    !inInterval c (ml lo - 1) && !inInterval c (ml hi + 1) &&
    sizeAllowed today drink (ml lo - 1) && sizeAllowed today drink (ml hi + 1)

-- Art. 3 and Annex section 1, all six rows. Ordinary spirits have nine sizes.
#guard checkRow still .stillWine 100 1500 [100, 187, 250, 375, 500, 750, 1000, 1500]
#guard checkRow (.wine .arbois true) .yellowWine 100 1500 [620]
#guard checkRow .sparklingWine .sparklingWine 125 1500 [125, 200, 375, 750, 1500]
#guard checkRow .liqueurWine .liqueurWine 100 1500 [100, 200, 375, 500, 750, 1000, 1500]
#guard checkRow .aromatisedWine .aromatisedWine 100 1500 [100, 200, 375, 500, 750, 1000, 1500]
#guard checkRow spirit .spiritDrinks 100 2000 [100, 200, 350, 500, 700, 1000, 1500, 1750, 2000]

-- Art. 3. No rounding of a 187.5 ml split or a volume one microlitre inside a limit.
#guard !sizeAllowed today still 187500
#guard !sizeAllowed today .sparklingWine (ml 125 + 1)
#guard !sizeAllowed today spirit (ml 2000 - 1)
#guard !sizeAllowed today (.wine .arbois true) (ml 100)
#guard !sizeAllowed today (.wine .arbois true) (ml 1500)
#guard sizeAllowed today .sparklingWine (ml 120)
#guard !sizeAllowed today still (ml 120)

-- Art. 3 and Annex section 2. A listed designation and the specified bottle are cumulative.
#guard [Origin.cotesDuJura, .arbois, .lEtoile, .chateauChalon].all fun origin =>
  sizeAllowed today (.wine origin true) (ml 620) &&
    !sizeAllowed today (.wine origin false) (ml 620) &&
    !sizeAllowed today (.wine origin true) (ml 750) &&
    sizeAllowed today (.wine origin false) (ml 750)
#guard !sizeAllowed today (.wine .other true) (ml 620)

/-- Art. 3, Annex section 1, row 6 and Regulation 2019/787, Art. 48. A qualifying bottle. -/
private def shochu : Drink := .spirit true true true

-- Arts. 1 and 2 of Regulation 2018/1670, then Arts. 48, 49 and 51 of Regulation 2019/787.
#guard shochuBasis ⟨2019, 1, 31⟩ == .none
#guard shochuBasis ⟨2019, 2, 1⟩ == .reg110_2008
#guard shochuBasis ⟨2021, 5, 24⟩ == .reg110_2008
#guard shochuBasis ⟨2021, 5, 25⟩ == .reg2019_787
#guard [ml 720, ml 1800].all fun q =>
  !sizeAllowed ⟨2019, 1, 31⟩ shochu q &&
    sizeAllowed ⟨2019, 2, 1⟩ shochu q && sizeAllowed ⟨2021, 5, 24⟩ shochu q &&
    sizeAllowed ⟨2021, 5, 25⟩ shochu q && !sizeAllowed today spirit q &&
    !sizeAllowed today (.spirit true false true) q && !sizeAllowed today (.spirit true true false) q
#guard checkRow shochu .spiritDrinks 100 2000
  [100, 200, 350, 500, 700, 720, 1000, 1500, 1750, 1800, 2000]

/-- Art. 1(2). A 700 ml bottle of ordinary still wine fails the ordinary size test. -/
private def wine700 : Product := .annex (.single ⟨still, ml 700⟩)

/-- Art. 1(2). Sale in a duty-free shop for consumption outside the Union. -/
private def exportSale : Presentation :=
  { retail with dutyFreeShop := true, consumptionOutsideEU := true }

-- Arts. 1 and 2. Neither condition alone suffices. Other goods remain in scope.
#guard assess today retail wine700 == .sizeProhibited
#guard assess today exportSale wine700 == .outsideScope
#guard assess today { exportSale with dutyFreeShop := false } wine700 == .sizeProhibited
#guard assess today { exportSale with consumptionOutsideEU := false } wine700 == .sizeProhibited
#guard assess today exportSale .other == .freeMovement
#guard assess today { retail with packaged := false } .other == .outsideScope
#guard assess today { retail with purchaserPresent := true } wine700 == .outsideScope
#guard assess today { retail with predetermined := false } wine700 == .outsideScope
#guard assess today { retail with changeRequiresOpeningOrVisibleModification := false }
  wine700 == .outsideScope
#guard assess today retail (.annex (.single ⟨still, ml 3000⟩)) == .freeMovement

-- Art. 5. Two 187 ml prepackages pass separately but 374 ml fails as one.
-- Two 125 ml still wines fail separately. Two 125 ml shares pass as one 250 ml unit.
#guard packAllowed today (.multipack ⟨still, ml 187⟩ ⟨still, ml 187⟩ [])
#guard !packAllowed today (.composite still (ml 187) (ml 187) [])
#guard !packAllowed today (.multipack ⟨still, ml 125⟩ ⟨still, ml 125⟩ [])
#guard packAllowed today (.composite still (ml 125) (ml 125) [])
#guard packAllowed today (.composite still (ml 125) (ml 125) [ml 125])
-- Even with a total above 1500 ml, the third unit of the mixed multipack matters.
#guard packAllowed today (.multipack ⟨spirit, ml 700⟩ ⟨still, ml 750⟩ [⟨.sparklingWine, ml 200⟩])
#guard !packAllowed today (.multipack ⟨spirit, ml 700⟩ ⟨still, ml 750⟩ [⟨still, ml 200⟩])

/-- Art. 2(2). Hypothetical pre-existing, Treaty-compatible national rule. -/
private def retained : NationalRule := ⟨true, true⟩

-- Art. 2(2). Check both sides of each cut-off and the conditions for continuation.
#guard assess ⟨2009, 4, 10⟩ retail wine700 == .beforeApplication
#guard assess ⟨2009, 4, 11⟩ retail wine700 == .sizeProhibited
#guard !mayMaintain ⟨2009, 4, 10⟩ .milk retained
#guard mayMaintain ⟨2009, 4, 11⟩ .milk retained
#guard !mayMaintain application .butter ⟨false, true⟩
#guard !mayMaintain application .coffee ⟨true, false⟩
#guard [Sector.milk, .butter, .driedPasta, .coffee].all fun s =>
  assess ⟨2012, 10, 11⟩ retail (.transitional s retained) == .nationalOption &&
    assess ⟨2012, 10, 12⟩ retail (.transitional s retained) == .freeMovement
#guard mayMaintain ⟨2012, 10, 12⟩ .whiteSugar retained
#guard mayMaintain ⟨2013, 10, 11⟩ .whiteSugar retained
#guard !mayMaintain ⟨2013, 10, 12⟩ .whiteSugar retained
#guard assess today retail (.transitional .whiteSugar retained) == .freeMovement

/-- Art. 4(1). A 300 ml container with 200 ml nominal contents. -/
private def spray : CapacityLabel :=
  ⟨{ material := .metal, capacityMl := 300 }, some 300, true⟩

#guard assess today retail .other (some spray) == .freeMovement
#guard assess today retail .other (some { spray with indicatedMl := none }) == .capacityDefect
#guard !capacityOk { spray with indicatedMl := some 200 }
#guard !capacityOk { spray with unambiguous := false }
-- Art. 4(2). A separate indication of net volume is still required by Directive 75/324/EEC.
#guard !markingOk ⟨2009, 4, 10⟩ 300 .nonFlammable false { netWeight := false }
#guard markingOk application 300 .nonFlammable false { netWeight := false }
#guard !markingOk today 300 .nonFlammable false { netWeight := false, netVolume := false }
#guard !markingOk today 300 .nonFlammable false { netWeight := false, batchCode := false }

-- Arts. 6, 7 and 10. The switch is simultaneous even though the Directive is already in force.
#guard repealed ⟨2009, 4, 10⟩ == []
#guard repealed application == ["31975L0106", "31980L0232"]
#guard !metrologyScope ⟨2009, 4, 10⟩ true (ml 750)
#guard metrologyScope ⟨2009, 4, 10⟩ false (ml 750)
#guard metrologyScope application true (ml 750)
#guard !metrologyScope application true (ml 5 - 1)
#guard metrologyScope application true (ml 5)
#guard metrologyScope application true (ml 10000)
#guard !metrologyScope application true (ml 10000 + 1)

/-- Art. 8. The official publication accompanies the national measures with a reference. -/
private def measures : Transposition :=
  ⟨⟨2008, 10, 10⟩, ⟨2008, 10, 11⟩, ⟨2009, 4, 11⟩, true, false, true, true⟩

#guard transpositionOk measures
#guard !transpositionOk { measures with published := ⟨2008, 10, 12⟩ }
#guard !transpositionOk { measures with applicableFrom := ⟨2009, 4, 12⟩ }
#guard !transpositionOk { measures with referenceAtPublication := false }
#guard transpositionOk { measures with referenceAtPublication := false, referenceInMeasures := true }
#guard !transpositionOk { measures with informedCommissionForthwith := false }
#guard !transpositionOk { measures with mainTextsCommunicated := false }

/-- Art. 9(1). A hypothetical second report without a need for revision. -/
private def report : Report := ⟨⟨2025, 10, 11⟩, true, true, true, true, false, false⟩

#guard reportDue 0 == ⟨2015, 10, 11⟩
#guard reportDue 2 == ⟨2035, 10, 11⟩
#guard reportOk 1 report
#guard !reportOk 1 { report with submitted := ⟨2025, 10, 12⟩ }
#guard !reportOk 1 { report with economicAndSocialCommittee := false }
#guard !reportOk 1 { report with revisionNecessary := true }
#guard reportOk 1 { report with revisionNecessary := true, proposalAttached := true }

/-- Art. 9(2). Hypothetical national range for butter, in grams. -/
private def butter : RetainedRange :=
  ⟨.butter, application, ⟨2012, 10, 11⟩, [125, 250, 500], 125, 500⟩

#guard notificationOk [] []
#guard notificationOk [butter] [(application, butter)]
#guard !notificationOk [butter] [(⟨2009, 4, 12⟩, butter)]
#guard !notificationOk [butter] [(application, { butter with sizes := [125, 250] })]
#guard !notificationOk [butter] [(application, { butter with upper := 1000 })]
#guard !notificationOk [butter] [(application, { butter with last := ⟨2013, 10, 11⟩ })]
#guard !notificationOk [butter, { butter with sector := .coffee }] [(application, butter)]

-- Art. 9(3). Illustrative evidence only. No actual use of a derogation is asserted.
#guard monitoringOk measures.published [.france] ⟨true, [.france], ⟨2010, 5, 1⟩, true⟩
#guard !monitoringOk measures.published [.france] ⟨true, [], ⟨2010, 5, 1⟩, true⟩
#guard !monitoringOk measures.published [] ⟨true, [], ⟨2008, 10, 10⟩, true⟩
#guard !monitoringOk measures.published [] ⟨true, [], ⟨2010, 5, 1⟩, false⟩
-- Art. 11. Current Member States.
#guard addressees.length == 27

end EuLaw.InternalMarket.NominalQuantitiesTests
