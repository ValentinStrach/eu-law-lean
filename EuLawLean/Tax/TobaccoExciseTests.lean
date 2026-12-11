import EuLawLean.Tax.TobaccoExcise

/-!
# Tests: Directive 2011/64/EU, excise duty on manufactured tobacco

Realistic scenarios checked with `#guard`. Amounts in euro cents per 1 000 cigarettes, per
kilogram or per 1 000 items; rates in basis points. The figures are illustrative, not the rates
of any particular Member State.
-/

namespace EuLaw.Tax.TobaccoExcise.Tests

open EuLaw.Time EuLaw.Tax.TobaccoExcise

/-! ## Arts. 2 to 5: classification -/

def baseRoll : Roll :=
  { smokableAsIs := false, exclusivelyForSmokingAsIs := false, tubeInsertion := false,
    paperWrapping := false, entirelyNatural := false, naturalWrapper := false,
    threshedBlendFiller := false, reconstitutedWrapperFull := false, reconstitutedBinder := false,
    spiralAngleDeg := 0, unitWeightMg := 0, circumference := 0, length := 0 }

def kingSize : Roll := { baseRoll with smokableAsIs := true, length := 700 }
def premiumCigar : Roll :=
  { baseRoll with
    smokableAsIs := true
    exclusivelyForSmokingAsIs := true
    entirelyNatural := true
    naturalWrapper := true
    unitWeightMg := 12000
    circumference := 600
    length := 1400 }
def cigarillo : Roll :=
  { baseRoll with
    smokableAsIs := true
    exclusivelyForSmokingAsIs := true
    threshedBlendFiller := true
    reconstitutedWrapperFull := true
    unitWeightMg := 2500
    circumference := 350
    length := 900 }
-- Light reconstituted-wrapper roll with binder and spiral wrapper: only the old Art. 4(2) test.
def lightRoll : Roll :=
  { cigarillo with
    unitWeightMg := 1500
    circumference := 250
    reconstitutedBinder := true
    spiralAngleDeg := 35 }
-- C-638/17: natural wrapper partly covered by paper at the filter, looks like a cigarette.
def paperTipped : Roll :=
  { baseRoll with
    smokableAsIs := true
    exclusivelyForSmokingAsIs := true
    naturalWrapper := true
    unitWeightMg := 1000
    length := 840 }

def item (c : TobaccoContent) (f : Form) : Item := ⟨c, false, f⟩

-- Art. 3(1)(a): an ordinary cigarette.
#guard classify .france 2026 false (item .whole (.roll kingSize)) == some .cigarettes
-- Art. 4(1)(a): natural wrapper.
#guard classify .france 2026 false (item .whole (.roll premiumCigar)) == some .cigarsCigarillos
-- Art. 4(1)(b): reconstituted wrapper, 2,5 g, 35 mm.
#guard classify .france 2026 false (item .whole (.roll cigarillo)) == some .cigarsCigarillos
-- Art. 4(1)(b): above 10 g the reconstituted-wrapper roll is not a cigar.
#guard !isCigarArt4_1 { cigarillo with unitWeightMg := 10500 }
-- Art. 4(2): Germany could still treat the light roll as a cigar in 2014, not in 2015.
#guard classify .germany 2014 false (item .whole (.roll lightRoll)) == some .cigarsCigarillos
#guard classify .germany 2015 false (item .whole (.roll lightRoll)) == some .cigarettes
#guard classify .france 2014 false (item .whole (.roll lightRoll)) == some .cigarettes
-- C-638/17.
#guard classify .lithuania 2026 false (item .whole (.roll paperTipped)) == some .cigarsCigarillos
-- Art. 3(1)(b): tobacco inserted into a paper tube by the consumer.
#guard classify .italy 2026 false (item .whole (.roll { baseRoll with tubeInsertion := true }))
  == some .cigarettes
-- Art. 2(2): a tobacco-free herbal cigarette is a cigarette; a medical one is not taxed.
#guard classify .spain 2026 false (item .noTobacco (.roll kingSize)) == some .cigarettes
#guard classify .spain 2026 false ⟨.noTobacco, true, .roll kingSize⟩ == none
-- Art. 4(3) covers only products "in part" of other substances: no tobacco, no cigar.
#guard classify .spain 2026 false (item .noTobacco (.roll premiumCigar)) == some .cigarettes

-- Art. 3(2): 70 mm is one cigarette, 100 mm two, 120 mm three, 141 mm four.
#guard cigaretteCount 700 == 1 && cigaretteCount 800 == 1 && cigaretteCount 1000 == 2
#guard cigaretteCount 1100 == 2 && cigaretteCount 1200 == 3 && cigaretteCount 1410 == 4

def rollingTobacco : LooseTobacco :=
  { cutOrPressed := true, smokableWithoutIndustrialProcessing := true, refuseForRetail := false,
    fineShare := 6000, soldForRolling := true }
def pipeTobacco : LooseTobacco := { rollingTobacco with fineShare := 1500, soldForRolling := false }
def coarseForRolling : LooseTobacco := { rollingTobacco with fineShare := 2000 }
-- C-674/19: water-pipe tobacco with 24 % tobacco.
def waterPipe : LooseTobacco := { pipeTobacco with fineShare := 500 }
-- C-638/15: partly stripped leaf tobacco smokable after hand-cutting.
def strippedLeaf : LooseTobacco := { pipeTobacco with fineShare := 0 }

-- Art. 5(2): more than 25 % of particles below 1,5 mm.
#guard classify .belgium 2026 false (item .whole (.loose rollingTobacco)) == some .fineCut
#guard classify .belgium 2026 false (item .whole (.loose pipeTobacco)) == some .otherSmoking
-- Art. 5(2), second subparagraph: optional extension to coarser tobacco sold for rolling.
#guard classify .belgium 2026 true (item .whole (.loose coarseForRolling)) == some .fineCut
#guard classify .belgium 2026 false (item .whole (.loose coarseForRolling)) == some .otherSmoking
#guard classify .lithuania 2026 false (item .partly (.loose waterPipe)) == some .otherSmoking
#guard classify .czechia 2026 false (item .whole (.loose strippedLeaf)) == some .otherSmoking
-- Art. 5(1)(a): leaf needing industrial processing is not smoking tobacco.
#guard classify .czechia 2026 false
  (item .whole (.loose { strippedLeaf with smokableWithoutIndustrialProcessing := false })) == none

#guard isManufacturer true true && !isManufacturer false true
#guard (Category.fineCut).isSmokingTobacco && !(Category.cigarettes).isSmokingTobacco

/-! ## Arts. 7 and 8: structure and band -/

def mixedWithFloor : CigaretteDuty :=
  { specific := 9000, adValoremBp := 2000, excludeCustoms := false, minimum := .uniform 15000 }

-- Art. 7(1): EUR 90 + 20 % of EUR 300 = EUR 150; at EUR 200 the minimum of EUR 150 binds.
#guard mixedWithFloor.dutyOn 30000 0 == 15000
#guard mixedWithFloor.dutyOn 20000 0 == 15000
#guard mixedWithFloor.dutyOn 40000 0 == 17000
-- Art. 7(1), second subparagraph: customs duties excluded from the base.
#guard adValoremBase true 30000 1000 == 29000 && adValoremBase false 30000 1000 == 30000
-- C-428/13.
#guard (MinimumRule.uniform 15000).lawful && !(MinimumRule.belowPrice 15000 25000).lawful

-- Art. 8(4): EUR 90 specific, 20 % ad valorem, 21 % VAT, WAP EUR 300.
#guard vatIncluded 30000 2100 == 5206
#guard totalTaxBurden 9000 2000 2100 30000 == 20206
#guard bandMet 2026 9000 2000 2100 30000
-- 5 % of the burden was enough in 2013, 7,5 % is needed from 2014.
#guard bandMet 2013 1100 5000 2000 30000 && !bandMet 2014 1100 5000 2000 30000
-- Art. 8(5): a WAP fall from EUR 500 to EUR 400 in 2026 brings the share above 76,5 %;
-- the Member State may wait until 31 December 2027 before adjusting.
#guard !bandMet 2027 25000 100 2000 40000
#guard bandCompliant 2027 25000 100 2000 40000 (some (2026, 50000))
#guard !bandCompliant 2028 25000 100 2000 40000 (some (2026, 50000))

-- Art. 8(2): WAP of 600 thousand cigarettes at EUR 300 and 400 thousand at EUR 250 per 1 000.
def releases2025 : List Release := [⟨30000, 600⟩, ⟨25000, 400⟩]
#guard wap releases2025 == 28000
#guard wapDeadline 2026 == ⟨2026, 3, 1⟩ && wapReferenceYear 2026 == 2025

/-! ## Arts. 10 to 12: minimum on cigarettes -/

-- From 2014: EUR 100 at WAP EUR 160 is 62,5 %: met.
#guard art10Met .france 2026 10000 16000
-- EUR 84 is 60 % of WAP EUR 140 but below EUR 90.
#guard !art10Met .france 2026 8400 14000
-- EUR 115 at WAP EUR 300 (38 %): exempt from the 60 % test.
#guard art10Met .poland 2026 11500 30000
#guard !art10Met .poland 2026 11400 30000
-- Transitional period: Bulgaria in 2016 only had to meet 57 % and EUR 64; France did not
-- benefit from it.
#guard art10Met .bulgaria 2016 7000 11000
#guard !art10Met .france 2016 7000 11000
#guard !art10Met .bulgaria 2018 7000 11000
-- Art. 10(1): EUR 101 waived the 57 % before 2014.
#guard art10Met .france 2013 10100 30000

-- Art. 11(1): the WAP rose from EUR 160 to EUR 180 in 2026; grace until 31 December 2027.
#guard !art10Met .france 2027 10000 18000
#guard art10Compliant .france 2027 10000 18000 (.wapChange 2026 16000)
#guard !art10Compliant .france 2028 10000 18000 (.wapChange 2026 16000)
-- Art. 11(2): VAT from 20 % to 21 % frees 69 basis points of the WAP.
#guard vatAllowance 2000 2100 == 69
#guard !art10Met .france 2026 10700 18000
#guard art10Compliant .france 2026 10700 18000 (.vatIncrease 2026 2000 2100)
#guard !art10Compliant .france 2028 10700 18000 (.vatIncrease 2026 2000 2100)
-- No relief below EUR 90.
#guard !art10Compliant .france 2027 8900 14000 (.wapChange 2026 12000)

-- Art. 12(1): Azores and Madeira, half the minimum.
#guard art12PortugalEligible 450 && !art12PortugalEligible 600
#guard art12PortugalMet 2026 5000 15000 && !art10Met .portugal 2026 5000 15000
-- Art. 12(2): Corsica.
#guard corsicaCigarettes 2012 == some (4400, 0) && corsicaCigarettes 2014 == some (5000, 8800)
#guard corsicaCigarettes 2015 == some (5700, 9000) && corsicaCigarettes 2016 == none

/-! ## Art. 14: other manufactured tobacco -/

-- Cigars: EUR 12 per 1 000 items, or 5 % of the price.
#guard art14Met .cigarsCigarillos 2026 1200 100000
#guard art14Met .cigarsCigarillos 2026 1000 20000
#guard !art14Met .cigarsCigarillos 2026 1000 30000
-- Fine-cut: 50 % of WAP EUR 150 per kg is EUR 75; EUR 60 per kg suffices anyway.
#guard art14Met .fineCut 2026 6000 15000 && !art14Met .fineCut 2026 5900 15000
#guard art14Met .fineCut 2017 5400 15000 && !art14Met .fineCut 2018 5400 15000
-- Other smoking tobacco: EUR 22 per kg or 20 %.
#guard art14Met .otherSmoking 2026 2200 50000 && !art14Met .otherSmoking 2026 2100 50000
#guard minimumAmountAllowed .mixed && !minimumAmountAllowed .specific
#guard OtherGroup.ofCategory .cigarettes == none
#guard corsicaOther .fineCut 2013 == some 3000 && corsicaOther .cigarsCigarillos 2016 == none

/-! ## Arts. 15 to 18 and 22 -/

#guard minimumSalePriceRuleCompatible true && !minimumSalePriceRuleCompatible false
#guard collectionCompliant false false && !collectionCompliant true false
#guard !exemptionMandatory .destroyed
-- Art. 18(1): 1 October 2026 is a Thursday; 1 October 2028 is a Sunday.
#guard exchangeRateDay [] 2026 == Date.toDays ⟨2026, 10, 1⟩
#guard exchangeRateDay [] 2028 == Date.toDays ⟨2028, 10, 2⟩
#guard exchangeRateAppliesFrom 2026 == ⟨2027, 1, 1⟩
-- Art. 18(2): an increase of 3 % (300 units, below the EUR 5 equivalent of 500) may be skipped.
#guard mayKeepAmount 10000 10300 500 && !mayKeepAmount 10000 10600 500
#guard !mayKeepAmount 10000 10300 200
#guard entryIntoForce == ⟨2011, 1, 1⟩
#guard nextReportYear 2026 == 2030 && repealed.length == 3

end EuLaw.Tax.TobaccoExcise.Tests
