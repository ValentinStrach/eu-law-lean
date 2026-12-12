import EuLawLean.Consumer.TextileLabelling

/-!
# Textile Fibre Names Regulation 1007/2011: tests

Realistic garments, furnishings and laboratory results, and the facts of C-339/17 (Verein für
lauteren Wettbewerb v Princesport: single-fibre clothing sold through an online catalogue), run
through `EuLaw.Consumer.TextileLabelling`. Masses are in arbitrary units (10 000 units for a
product unless stated); percentages in basis points. Qualitative findings (technically
unavoidable, same chemical type, cannot easily be stated) are stated as facts of each test.
-/

namespace EuLaw.Consumer.TextileLabellingTests

open EuLaw.Time EuLaw.Consumer.TextileLabelling
open EuLaw.Institutions.OfficialJournal (Language)

/-! ## Dates (Arts. 26 to 28) -/

#guard inForce == ⟨2011, 11, 7⟩
#guard regimeAt ⟨2012, 5, 7⟩ == .directive2008_121
#guard regimeAt ⟨2012, 5, 8⟩ == .regulation1007
-- Art. 26: stock labelled under Directive 2008/121/EC, placed on the market in March 2012.
#guard transitionalAvailable true ⟨2012, 3, 1⟩ ⟨2014, 11, 9⟩
#guard !transitionalAvailable true ⟨2012, 3, 1⟩ ⟨2014, 11, 10⟩
#guard !transitionalAvailable true ⟨2012, 5, 8⟩ ⟨2013, 1, 1⟩
-- Art. 22: delegated act notified on 15 March 2018, objection period extended to 15 July 2018.
#guard objectionPeriodEnd ⟨2018, 3, 15⟩ true == ⟨2018, 7, 15⟩
#guard !delegatedActMayEnterIntoForce ⟨2018, 3, 15⟩ ⟨2018, 6, 1⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2018, 3, 15⟩ ⟨2018, 7, 16⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2018, 3, 15⟩ ⟨2018, 4, 1⟩ false false true
#guard delegationPeriodEnd 1 == ⟨2021, 11, 7⟩
#guard reviewIssues.length == 5

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): a cotton T-shirt, a textile product. -/
def tShirt : Product := { category := .textileProduct, totalMass := 200, textileMass := 200 }
/-- Art. 2(2)(b): a sofa covering with 85 % textile components. -/
def sofaCover85 : Product := { category := .furnitureCovering, totalMass := 100, textileMass := 85 }
/-- Art. 2(2)(b): a sofa covering with 79 % textile components. -/
def sofaCover79 : Product := { category := .furnitureCovering, totalMass := 100, textileMass := 79 }
/-- Art. 2(2)(b): an umbrella covering with exactly 80 % textile components. -/
def umbrella80 : Product := { category := .umbrellaCovering, totalMass := 100, textileMass := 80 }
/-- Art. 2(2)(a): an office chair with 7.5 % textile fibres. -/
def officeChair : Product := { category := .otherProduct, totalMass := 12000, textileMass := 900 }
/-- Art. 2(2)(c)(ii): a mattress covering with 90 % textile components. -/
def mattressCover : Product := { category := .mattressCovering, totalMass := 50, textileMass := 45 }
/-- Art. 2(4): a suit made to measure by a self-employed tailor. -/
def tailoredSuit : Product := { tShirt with customisedByTailor := true }
/-- Art. 2(3): garments sewn by homeworkers on materials supplied. -/
def homework : Product := { tShirt with homeworkWithoutTransfer := true }
/-- Art. 2(2)(d): seat fabric incorporated in a car, composition specified. -/
def carSeatFabric : Product :=
  { category := .incorporatedTextile, totalMass := 40000, textileMass := 2000,
    compositionSpecified := true }

#guard inScope tShirt
#guard inScope sofaCover85
#guard !inScope sofaCover79
#guard inScope umbrella80
#guard !inScope officeChair
#guard inScope mattressCover
#guard !inScope tailoredSuit
#guard !inScope homework
#guard inScope carSeatFabric
#guard !inScope { carSeatFabric with compositionSpecified := false }
-- Art. 3(1)(b)(ii): a 3 mm polypropylene strip is a textile fibre, a 6 mm one is not.
#guard stripIsTextileFibre 3000 true true
#guard !stripIsTextileFibre 6000 true true

/-! ## Annex V and the trade mark exception (Art. 17) -/

#guard indicationRequired tShirt none false
#guard !indicationRequired tShirt (some .watchStraps) false
#guard !indicationRequired tShirt (some (.deviceCovers 150)) false
#guard indicationRequired tShirt (some (.deviceCovers 200)) false
#guard !indicationRequired tShirt (some (.tableMats 500)) false
#guard indicationRequired tShirt (some (.tableMats 501)) false
#guard indicationRequired tShirt (some (.sportsProtection true)) false
#guard indicationRequired tShirt (some (.disposable true)) false
-- A watch strap sold under a trade mark containing "cashmere" must be labelled.
#guard indicationRequired tShirt (some .watchStraps) true
#guard (AnnexV.flagsAndBanners).number == 42
#guard annexVI.length == 19
#guard inclusiveLabelOk (some .handkerchiefs) true true
#guard !inclusiveLabelOk none true true
#guard byTheMetreOk true true

/-! ## Fibre names (Art. 5, Annex I) -/

#guard nameMayDescribe "linen" .flax
#guard nameMayDescribe "nylon" .polyamide
#guard nameMayDescribe "cashmere wool" .cashmere
#guard !nameMayDescribe "silk" .polyester
#guard !nameMayDescribe "bamboo" .viscose
#guard !silkTermLawful .polyester true
#guard silkTermLawful .silk true
#guard celluloseAcetateName 8000 == some .acetate
#guard celluloseAcetateName 9500 == some .triacetate
#guard acrylonitrileName 6000 == some .modacrylic
#guard acrylonitrileName 9000 == some .acrylic
#guard acrylonitrileName 5000 == none
#guard isPpPaBicomponent 1500
#guard !isPpPaBicomponent 3000
#guard isPolyacrylate 4000 500 1000
#guard !isPolyacrylate 3500 500 1000
#guard isPolylactide 9000 170
#guard !isPolylactide 9000 120
#guard elastoName 9000 0 true == some .elastane
#guard elastoName 0 9600 true == some .elastolefin
#guard elastoName 9000 0 false == none
#guard Fibre.polyacrylate.source == .reg2018_122
#guard Fibre.ppPaBicomponent.source == .reg286_2012
#guard isNatural .flax
#guard !isNatural .lyocell
#guard allFibres.length == 47

/-! ## Agreed allowances (Art. 19(3), Annex IX) -/

#guard agreedAllowance .wool .combed == some 1825
#guard agreedAllowance .cashmere .default == some 1700
#guard agreedAllowance .cotton .mercerised == some 1050
#guard agreedAllowance .polyamide .filament == some 575
#guard agreedAllowance .polyamide .default == none
#guard agreedAllowance .polyacrylate .default == some 3000
-- 1 000 units of anhydrous cotton weigh 1 085 with the 8.50 % allowance.
#guard conditionedMass 1000 850 == 1085

/-! ## Pure products (Art. 7, Art. 10) and C-339/17 -/

/-- Arts. 7(2) and 20(2): extraneous fibres technically unavoidable. -/
def facts : Facts := { justified := true }

/-- Art. 7(2): cotton with 1.5 % extraneous polyester. -/
def cotton98 : Analysis := { fibres := [(.cotton, 9850), (.polyester, 150)], productMass := 10000 }
/-- Art. 7(2): cotton with exactly 2 % extraneous polyester. -/
def cotton2 : Analysis := { fibres := [(.cotton, 9800), (.polyester, 200)], productMass := 10000 }
/-- Art. 7(2): cotton with 2.5 % extraneous polyester. -/
def cotton97 : Analysis := { fibres := [(.cotton, 9750), (.polyester, 250)], productMass := 10000 }
/-- Art. 7(1): cotton only. -/
def cotton100 : Analysis := { fibres := [(.cotton, 10000)], productMass := 10000 }

#guard isPure cotton98 .cotton facts
#guard isPure cotton2 .cotton facts
#guard !isPure cotton97 .cotton facts
#guard isPure cotton97 .cotton { facts with carded := true }
#guard !isPure cotton98 .cotton {}
#guard isPure cotton100 .cotton {}
-- Art. 10(1): a cotton shirt with 6 % lurex stripes is pure cotton; with 8 % it is not.
/-- Art. 10(1): cotton shirt with 6 % decorative metallic yarn. -/
def lurex6 : Analysis :=
  { fibres := [(.cotton, 9400)], decorative := [(.metal, 600)], productMass := 10000 }
/-- Art. 10(1): cotton shirt with 8 % decorative metallic yarn. -/
def lurex8 : Analysis :=
  { fibres := [(.cotton, 9200)], decorative := [(.metal, 800)], productMass := 10000 }
#guard isPure lurex6 .cotton {}
#guard !isPure lurex8 .cotton facts
-- Art. 10 is optional: stating the 6 % metallic yarn also conforms.
#guard conforms { composition := .single .cotton [] } lurex6 {}
#guard conforms { composition := .multi [(.cotton, 9400), (.metal, 600)] none } lurex6 {}
-- Art. 10(2): a polyamide carpet with 1.5 % antistatic steel fibres is pure polyamide.
/-- Art. 10(2): polyamide carpet with 1.5 % antistatic metal fibres. -/
def carpet : Analysis :=
  { fibres := [(.polyamide, 9850)], antistatic := [(.metal, 150)], productMass := 10000 }
#guard isPure carpet .polyamide {}
-- Art. 20(5) raises only the Art. 20(2) and (3) tolerances, not Art. 7(2).
#guard !isPure cotton97 .cotton { facts with authorisedExtraneousBp := 500 }
#guard !isPure { carpet with antistatic := [(.metal, 300)], fibres := [(.polyamide, 9700)] } .polyamide {}

-- C-339/17: a pure cotton product labelled "cotton" alone, or "100 % pure cotton".
/-- Art. 7 and C-339/17: a pure cotton product labelled "cotton". -/
def princesportPlain : Label := { composition := .single .cotton [] }
/-- Art. 7 and C-339/17: the same labelled "100 % pure cotton". -/
def princesportJoint : Label := { composition := .single .cotton [.hundredPercent, .pureWord] }
#guard conforms princesportPlain cotton100 {}
#guard conforms princesportJoint cotton100 {}
#guard !art9_1Applies princesportPlain.composition
#guard pureTermsLawful [.hundredPercent, .pureWord] true
#guard !pureTermsLawful [.allWord] false
-- A 95/5 cotton/elastane T-shirt cannot be labelled "cotton".
/-- Art. 9(1): a 95/5 cotton and elastane T-shirt. -/
def stretchTee : Analysis := { fibres := [(.cotton, 9500), (.elastane, 500)], productMass := 10000 }
#guard !conforms princesportPlain stretchTee facts
-- Art. 7(2) "no more than 2 %" versus Art. 20(2) "does not reach 2 %".
#guard shareAtMost 200 10000 200
#guard !shareBelow 200 10000 200

/-! ## Fleece wool (Art. 8) -/

/-- Art. 8(1): wool never reused, not processed beyond need, not damaged. -/
def woolFacts : Facts :=
  { justified := true, woolNotReused := true, woolNotProcessed := true, woolNotDamaged := true }

/-- Art. 8(3): wool sweater with 0.2 % extraneous polyamide. -/
def sweater : Analysis := { fibres := [(.wool, 9980), (.polyamide, 20)], productMass := 10000 }
/-- Art. 8(3): wool sweater with 0.4 % extraneous polyamide. -/
def sweater04 : Analysis := { fibres := [(.wool, 9960), (.polyamide, 40)], productMass := 10000 }
/-- Art. 8(1): label "100 % virgin wool". -/
def virginLabel : Label := { composition := .single .wool [.hundredPercent], virginWoolName := true }

#guard virginWoolPure sweater woolFacts
#guard conforms virginLabel sweater woolFacts
-- 0.4 % extraneous fibres: still pure wool (Art. 7(2)), but not "virgin wool" (Art. 8(3)).
#guard !virginWoolPure sweater04 woolFacts
#guard isPure sweater04 .wool woolFacts
-- Recycled wool cannot be "virgin wool".
#guard !virginWoolPure sweater { woolFacts with woolNotReused := false }
-- Carded: Art. 8(3) still caps extraneous fibres at 0.3 %.
#guard !virginWoolPure sweater04 { woolFacts with carded := true }
-- Art. 8(2): a 60/40 virgin wool and polyester coat.
/-- Art. 8(2): a coat found at 59/41 wool and polyester. -/
def coat : Analysis := { fibres := [(.wool, 5900), (.polyester, 4100)], productMass := 10000 }
/-- Art. 8(2): label "60 % virgin wool, 40 % polyester". -/
def coatLabel : Label :=
  { composition := .multi [(.wool, 6000), (.polyester, 4000)] none, virginWoolName := true }
#guard conforms coatLabel coat woolFacts
#guard !conforms { coatLabel with composition := .multi [(.wool, 6000), (.polyester, 4000)] (some 0) } coat woolFacts
/-- Art. 8(2)(b): a coat with 24 % wool. -/
def lightCoat : Analysis := { fibres := [(.polyester, 7600), (.wool, 2400)], productMass := 10000 }
/-- Art. 8(2)(b): label stating 24 % wool. -/
def lightCoatLabel : Label :=
  { composition := .multi [(.polyester, 7600), (.wool, 2400)] none, virginWoolName := true }
#guard !conforms lightCoatLabel lightCoat woolFacts
#guard conforms { lightCoatLabel with virginWoolName := false } lightCoat woolFacts
-- Art. 8(2)(c): a scribbled mixture with two other fibres cannot use the name.
/-- Art. 8(2)(c): a wool, polyamide and acrylic blend. -/
def blend : Analysis :=
  { fibres := [(.wool, 5000), (.polyamide, 3000), (.acrylic, 2000)], productMass := 10000 }
/-- Art. 8(2)(c): its virgin wool label. -/
def blendLabel : Label :=
  { composition := .multi [(.wool, 5000), (.polyamide, 3000), (.acrylic, 2000)] none,
    virginWoolName := true }
#guard conforms blendLabel blend woolFacts
#guard !conforms blendLabel blend { woolFacts with scribbled := true }

/-! ## Multi-fibre products (Arts. 9 and 20) -/

/-- Art. 20(3): a shirt found at 63/37 polyester and cotton. -/
def shirt : Analysis := { fibres := [(.polyester, 6300), (.cotton, 3700)], productMass := 10000 }
/-- Art. 20(3): a shirt found at 61/39 polyester and cotton. -/
def shirtOff : Analysis := { fibres := [(.polyester, 6100), (.cotton, 3900)], productMass := 10000 }
/-- Art. 9(1): label "65 % polyester, 35 % cotton". -/
def shirtLabel : Label := { composition := .multi [(.polyester, 6500), (.cotton, 3500)] none }

#guard conforms shirtLabel shirt {}
#guard !conforms shirtLabel shirtOff {}
-- Art. 20(5): with an authorised 5 % tolerance the 4-point gap passes.
#guard conforms shirtLabel shirtOff { authorisedToleranceBp := 500 }
-- Art. 9(1): ascending order is not allowed.
#guard !conforms { composition := .multi [(.cotton, 3500), (.polyester, 6500)] none } shirt {}
-- Percentages must total 100 %.
#guard !conforms { composition := .multi [(.polyester, 6500), (.cotton, 3000)] none } shirt {}
-- Unlisted fibres cannot be named, only included in "other fibres" (Arts. 5(1) and 9(5)).
#guard !multiWellFormed [(.polyester, 6500), (.unlisted, 3500)] none

-- Art. 20(2) to (4): 1.5 % viscose found in a cotton/polyester shirt not on the label.
/-- Art. 20(2): a shirt with 1.5 % extraneous viscose. -/
def shirtVis : Analysis :=
  { fibres := [(.cotton, 5900), (.polyester, 3950), (.viscose, 150)], productMass := 10000 }
/-- Art. 9(1): label "60 % cotton, 40 % polyester". -/
def shirtVisLabel : Label := { composition := .multi [(.cotton, 6000), (.polyester, 4000)] none }
#guard conforms shirtVisLabel shirtVis { justified := true, sameChemicalType := true }
-- Not of the same chemical type: no cumulation, the stated percentages must be exact.
#guard !conforms shirtVisLabel shirtVis { justified := true }
-- Not technically unavoidable: must be indicated.
#guard !conforms shirtVisLabel shirtVis { sameChemicalType := true }
-- Exactly 2 % reaches the Art. 20(2) threshold.
/-- Art. 20(2): a shirt with exactly 2 % extraneous viscose. -/
def shirtVis2 : Analysis :=
  { fibres := [(.cotton, 5880), (.polyester, 3920), (.viscose, 200)], productMass := 10000 }
#guard !conforms shirtVisLabel shirtVis2 { justified := true, sameChemicalType := true }
#guard conforms shirtVisLabel shirtVis2 { justified := true, sameChemicalType := true, carded := true }

-- Art. 9(2): "90 % cotton, 10 % other fibres".
/-- Art. 9(2): label "90 % cotton, 10 % other fibres". -/
def otherLabel : Label := { composition := .multi [(.cotton, 9000)] (some 1000) }
/-- Art. 9(2): cotton with 4 % elastane and 6 % polyamide. -/
def twoSmall : Analysis :=
  { fibres := [(.cotton, 9000), (.elastane, 400), (.polyamide, 600)], productMass := 10000 }
/-- Art. 9(2): cotton with 10 % elastane. -/
def oneTen : Analysis := { fibres := [(.cotton, 9000), (.elastane, 1000)], productMass := 10000 }
/-- Art. 9(5): cotton with 10 % of a fibre not listed in Annex I. -/
def newFibre : Analysis := { fibres := [(.cotton, 9000), (.unlisted, 1000)], productMass := 10000 }
#guard conforms otherLabel twoSmall { cannotEasilyBeStated := true }
#guard !conforms otherLabel twoSmall {}
#guard !conforms otherLabel oneTen { cannotEasilyBeStated := true }
/-- Art. 9(2): cotton with 5 % elastane. -/
def oneFive : Analysis := { fibres := [(.cotton, 9500), (.elastane, 500)], productMass := 10000 }
/-- Art. 9(2): label "95 % cotton, 5 % other fibres". -/
def oneFiveLabel : Label := { composition := .multi [(.cotton, 9500)] (some 500) }
#guard conforms oneFiveLabel oneFive { cannotEasilyBeStated := true }
-- Art. 9(5): a fibre not yet listed in Annex I, whatever its share.
#guard conforms otherLabel newFibre {}
-- Art. 9(4): "mixed fibres".
#guard conforms { composition := .mixedFibres } twoSmall { hardToState := true }
#guard !conforms { composition := .mixedFibres } twoSmall {}

-- Art. 9(3) and Art. 10(3): cotton linen union.
/-- Art. 9(3): pure cotton warp and pure flax weft, 45 % flax. -/
def unionFabric : UnionFabric :=
  { warp := { fibres := [(.cotton, 5500)], productMass := 5500 },
    weft := { fibres := [(.flax, 4500)], productMass := 4500 },
    flaxMass := 4500, unsizedMass := 10000 }
#guard cottonLinenUnion unionFabric {} {}
#guard !cottonLinenUnion { unionFabric with flaxMass := 3500 } {} {}
#guard !cottonLinenUnion { unionFabric with weft := { fibres := [(.flax, 4000), (.cotton, 500)], productMass := 4500 } } {} facts

/-! ## Components, Annex IV, animal parts (Arts. 11 to 13) -/

#guard componentLabelRequired ⟨true, 1000⟩ 10000
#guard !componentLabelRequired ⟨false, 1000⟩ 10000
#guard componentLabelRequired ⟨false, 3000⟩ 10000
#guard singleLabelForUnit true true
#guard !corsetryComponentRequired 800 10000
#guard corsetryComponentRequired 1000 10000
#guard embroideryLabelRequired 1200 10000
#guard !embroideryLabelRequired 900 10000
-- A parka with a fur trim on the hood.
#guard !art12Compliant true ["80 % polyester, 20 % polyamide"] true
#guard art12Compliant true [animalOriginPhrase] true
#guard art12Compliant false [] true

/-! ## Operators, documents and languages (Arts. 14 to 16) -/

#guard commercialDocumentsSuffice .economicOperator
#guard commercialDocumentsSuffice .contractingAuthority
#guard !commercialDocumentsSuffice .consumer
#guard abbreviationAllowed true false true
#guard !abbreviationAllowed false false true
-- Shirts made outside the Union and imported by a wholesaler.
#guard labelSuppliers { manufacturerInUnion := false } == [.importer]
#guard labelSuppliers { manufacturerInUnion := true } == [.manufacturer]
-- A retailer selling the shirts under its own brand.
#guard labelSuppliers { manufacturerInUnion := false, distributorOwnName := true } == [.importer, .distributor]
#guard duties { manufacturerInUnion := true } .distributor == [.ensureLabelled, .avoidConfusion]
#guard duties { manufacturerInUnion := true, distributorModifies := true } .distributor == [.supplyAndAccuracy, .ensureLabelled, .avoidConfusion]
-- Art. 16(3): Belgium (Dutch, French, German).
#guard !languageCompliant [.fr, .nl] [.nl, .fr, .de] false
#guard languageCompliant [.fr, .nl, .de] [.nl, .fr, .de] false
#guard languageCompliant [.fr, .nl] [.nl, .fr, .de] true
#guard smallYarnLanguageCompliant [.it] true

/-! ## New fibre names and delegated acts (Arts. 6 and 21) -/

/-- Art. 6 and Annex II: a complete technical file. -/
def file : TechnicalFile := ⟨true, true, true, true, true, true, true, true⟩
#guard applicationComplete true file
#guard !applicationComplete true { file with samples := false }
#guard delegatedAmendmentAllowed .i .newFibreName
#guard !delegatedAmendmentAllowed .i .technicalProgress
#guard delegatedAmendmentAllowed .ix .technicalProgress
#guard !delegatedAmendmentAllowed .x .technicalProgress

end EuLaw.Consumer.TextileLabellingTests
