import EuLawLean.Agriculture.SeedPotatoes

/-!
# Tests for the marketing of seed potatoes, Directive 2002/56/EC

Realistic cases for the Annex I field and generation conditions, the Annex II lot tolerances,
size grades (Art. 10), labels (Arts. 12, 13, 15, 16, 18(f), 22(2), Annex III as amended by
Implementing Directive 2026/2250), the marketing routes (Arts. 3, 4, 6, 9, 18, 22), national
measures (Arts. 5, 8, 10(3), 17), Art. 20(7), Art. 21 and Art. 23(2). Percentages in basis
points.
-/

namespace EuLaw.Agriculture.SeedPotatoes.Tests

open EuLaw.Time
open EuLaw.Agriculture.SeedPotatoes

/-! ## Annex I -/

-- A clean basic crop: 0.05 % off-types, 0.6 % blackleg, 0.5 % mosaic and leaf roll, 2 % progeny virus.
def cleanField : FieldResults := ⟨5, 10, 60, 0, 0, 50, 0, 200⟩
-- Blackleg at 2 %: too much for basic (1 %), fine for certified (4 %).
def blacklegField : FieldResults := { cleanField with blackleg := 200 }
-- One PSTVd plant found: fails both categories (0 %).
def pstvdField : FieldResults := { cleanField with pstvd := 1 }
-- Leaf roll and mosaic at 7 %: above the certified 6 %.
def leafRollField : FieldResults := { cleanField with mosaicLeafRoll := 700 }

#guard fieldOk .basic cleanField == true
#guard fieldOk .basic blacklegField == false
#guard fieldOk .certified blacklegField == true
#guard fieldOk .certified pstvdField == false
#guard fieldOk .certified leafRollField == false
-- Annex I(1): 0.1 % off-types in the field is the basic limit exactly; 0.25 % in the progeny too.
#guard fieldOk .basic { cleanField with offTypes := 10, progenyOffTypes := 25 } == true
#guard fieldOk .basic { cleanField with progenyOffTypes := 26 } == false

-- Annex I(4): basic generation 3 after 4 pre-basic field generations (7 combined) is fine.
#guard generationOk .basic (some 3) 4 == true
-- Basic generation 4 after 4 pre-basic field generations: 8 combined, too many.
#guard generationOk .basic (some 4) 4 == false
-- Basic generation 5 is beyond the four basic generations.
#guard generationOk .basic (some 5) 0 == false
-- Certified generation 3 is beyond the two certified generations.
#guard generationOk .certified (some 3) 0 == false
-- No generation on the label: treated as the maximum (4 basic, 2 certified).
#guard effectiveGeneration .basic none == 4
#guard effectiveGeneration .certified none == 2
#guard generationOk .basic none 3 == true
#guard generationOk .basic none 4 == false

/-! ## Annex II -/

-- A good lot: 0.8 % earth, 0.2 % rot (0.1 % wet), 1 % blemishes, 2 % scab, 0.5 % shrivelled,
-- 1 % black scurf, 0.5 % powdery scab: total of items 2 to 6 is 5.2 %.
def goodLot : LotResults := ⟨80, 20, 10, 100, 200, 50, 0, 0, 100, 50⟩
-- Earth at 1.5 %: too much for basic (1 %), fine for certified (2 %).
def earthyLot : LotResults := { goodLot with earth := 150 }
-- Wet rot at 0.3 % (limit 0.2 % within the 0.5 % for rot).
def wetLot : LotResults := { goodLot with rot := 40, wetRot := 30 }
-- Ditylenchus destructor found: zero tolerance.
def nematodeLot : LotResults := { goodLot with ditylenchus := 1 }
-- Black scurf (Rhizoctonia) on 6 % by mass: above the 5 % of both categories.
def scurfLot : LotResults := { goodLot with blackScurf := 600 }
-- Total of items 2 to 6 at 7 %: fails basic (6 %), passes certified (8 %).
def heavyLot : LotResults := ⟨80, 50, 20, 300, 200, 50, 0, 0, 0, 100⟩

#guard goodLot.total == 520
#guard lotOk .basic goodLot == true
#guard lotOk .basic earthyLot == false
#guard lotOk .certified earthyLot == true
#guard lotOk .certified wetLot == false
#guard lotOk .certified nematodeLot == false
#guard lotOk .certified scurfLot == false
#guard heavyLot.total == 700
#guard lotOk .basic heavyLot == false
#guard lotOk .certified heavyLot == true
-- Art. 3(1): the lot, after sorting out the scurfy tubers, is re-examined officially.
#guard mayResumeAfterSorting .certified goodLot true == true
#guard mayResumeAfterSorting .certified goodLot false == false

/-! ## Art. 10: size -/

-- A 35/55 grade: limits above 35 mm in multiples of five, 20 mm range, 2 % under and 1 % over.
def grade3555 : SizeGrade := ⟨35, 55, 200, 100⟩
-- A 28/50 grade: lower limit below 35 mm, so no multiple of five needed; 22 mm range.
def grade2850 : SizeGrade := ⟨28, 50, 100, 100⟩
-- A 25/55 grade: 30 mm range, more than 25 mm.
def grade2555 : SizeGrade := ⟨25, 55, 0, 0⟩
-- A 37/57 grade: limits not multiples of five above 35 mm.
def grade3757 : SizeGrade := ⟨37, 57, 0, 0⟩
-- A 22/40 grade: below the minimum 25 mm mesh.
def grade2240 : SizeGrade := ⟨22, 40, 0, 0⟩
-- A 35/55 grade with 3.5 % undersized tubers.
def undersized : SizeGrade := { grade3555 with undersize := 350 }

#guard sizeOk grade3555 none == true
#guard sizeOk grade2850 none == true
#guard sizeOk grade2555 none == false
#guard sizeOk grade3757 none == false
#guard sizeOk grade2240 none == false
#guard sizeOk undersized none == false
-- Art. 10(3): a national 20 mm variation still admits 35/55 but not 28/50.
#guard sizeOk grade3555 (some 20) == true
#guard sizeOk grade2850 (some 20) == false

/-! ## Labels -/

#guard labelColour .basic == .white
#guard labelColour .certified == .blue
#guard labelColour .preBasic == .whiteVioletLine
#guard labelColour .unlistedVariety == .brown

def june2027 : Date := ⟨2027, 6, 1⟩
def march2028 : Date := ⟨2028, 3, 1⟩

-- Annex III(A): ten particulars (with 2a); from 2028 an eleventh for true potato seed varieties.
#guard (annexIIIParticulars june2027 true).length == 10
#guard (annexIIIParticulars march2028 true).length == 11
#guard (annexIIIParticulars march2028 false).length == 10
-- Art. 18(f): six particulars on the pre-basic label.
#guard preBasicParticulars.length == 6
-- Annex III(B): 110 x 67 mm minimum, either way round; 100 x 70 mm is too small.
#guard dimensionsOk 110 67 == true
#guard dimensionsOk 67 110 == true
#guard dimensionsOk 100 70 == false

-- A blue certified label on a new sealed bag, all ten particulars, adhesive label.
def certifiedBag : Package :=
  { homogeneous := true, closed := true, newOrClean := true, sealedOfficially := true,
    labelOrSealInSystem := true, nonReusable := false, resealed := false,
    resealedOfficially := false, labelUnused := true, colour := .blue, officialLanguage := true,
    particulars := annexIIIParticulars june2027 false, width := 120, height := 80,
    stringHole := false, stringHoleSealed := false, printedOrAdhesive := true,
    documentInside := false, smallPackageDerogation := false }
-- The same bag resealed by the packer without official supervision.
def privatelyResealed : Package := { certifiedBag with resealed := true, particulars := certifiedBag.particulars ++ [.resealing] }
-- The same bag with a string-hole label not fixed by an official seal.
def looseLabel : Package := { certifiedBag with stringHole := true, printedOrAdhesive := false, documentInside := true }
-- A label without adhesive or print, and no official document inside.
def noDocument : Package := { certifiedBag with printedOrAdhesive := false }
-- A white pre-basic label with a violet line and the Art. 18(f) particulars.
def preBasicBag : Package := { certifiedBag with colour := .whiteVioletLine, particulars := preBasicParticulars }
-- A brown Art. 22 label stating the less stringent requirements.
def brownBag : Package := { certifiedBag with colour := .brown, particulars := annexIIIParticulars june2027 false ++ [.lessStringent] }

#guard packageOk june2027 .certified false false false false certifiedBag == true
#guard packageOk june2027 .basic false false false false certifiedBag == false
#guard packageOk june2027 .certified false false false false privatelyResealed == false
#guard packageOk june2027 .certified false false false false { privatelyResealed with resealedOfficially := true } == true
#guard packageOk june2027 .certified false false false false looseLabel == false
#guard packageOk june2027 .certified false false false false noDocument == false
-- Art. 16: a chemically treated lot must say so on the label.
#guard packageOk june2027 .certified false false true false certifiedBag == false
-- Art. 15: a GM variety must be indicated.
#guard packageOk june2027 .certified false true false false certifiedBag == false
-- 2026/2250: a true potato seed variety needs the indication from 1 January 2028 only.
#guard packageOk june2027 .certified true false false false certifiedBag == true
#guard packageOk march2028 .certified true false false false certifiedBag == false
#guard packageOk june2027 .preBasic false false false false preBasicBag == true
#guard packageOk june2027 .unlistedVariety false false false true brownBag == true
#guard packageOk june2027 .unlistedVariety false false false true certifiedBag == false
-- Arts. 11(2), 12(3), 13(2): a national small-package derogation.
#guard packageOk june2027 .certified false false false false { noDocument with smallPackageDerogation := true } == true

/-! ## Marketing routes -/

-- A certified lot of an ordinary variety, generation 2, produced from basic seed.
def certifiedLot : Case :=
  { route := .certification, category := .certified, maintenance := true, intendedMainly := true,
    origin := .basicSeed, priorFoundBasic := false, field := blacklegField, generation := some 2,
    preBasicField := 3, lot := heavyLot, officialExamination := true, certified := true,
    preBasicConditions := false, size := grade3555, nationalVariation := none,
    microDerogation := false, sproutInhibitors := false, authorised := false,
    applicationSubmitted := false, gm := false, gmMeasures := false, supplyDecision := false,
    unlisted := false, treated := false, tps := false, package := certifiedBag }

#guard mayMarket june2027 certifiedLot == true
-- Art. 9: the same lot treated with a sprout inhibitor.
#guard mayMarket june2027 { certifiedLot with sproutInhibitors := true } == false
-- Art. 3(1): the same lot claimed as basic (blackleg 2 %, total 7 %) fails.
#guard mayMarket june2027 { certifiedLot with category := .basic } == false
-- Art. 2(c)(i): produced from ware potatoes.
#guard mayMarket june2027 { certifiedLot with origin := .other } == false
-- Art. 2(c)(i): from a prior generation found to meet the basic conditions.
#guard mayMarket june2027 { certifiedLot with origin := .priorGeneration, priorFoundBasic := true } == true
-- Art. 10: graded 25/55.
#guard mayMarket june2027 { certifiedLot with size := grade2555 } == false
-- Art. 3(4): micropropagated minitubers under a size derogation.
#guard mayMarket june2027 { certifiedLot with size := grade2240, microDerogation := true } == true

-- Arts. 4 and 18: a pre-basic lot meeting the 2014/21/EU conditions under its own label.
def preBasicLot : Case := { certifiedLot with route := .preBasic, preBasicConditions := true, package := preBasicBag }
#guard mayMarket june2027 preBasicLot == true
#guard mayMarket june2027 { preBasicLot with package := certifiedBag } == false
#guard mayMarket june2027 { preBasicLot with officialExamination := false } == false

-- Art. 6(1)(b): trial quantities of a variety with a catalogue application, authorised.
def trialLot : Case := { certifiedLot with route := .trial, certified := false, authorised := true, applicationSubmitted := true }
#guard mayMarket june2027 trialLot == true
#guard mayMarket june2027 { trialLot with gm := true } == false
#guard mayMarket june2027 { trialLot with gm := true, gmMeasures := true } == true
-- Art. 6(1)(a): scientific purposes need no catalogue application.
#guard mayMarket june2027 { trialLot with route := .scientific, applicationSubmitted := false } == true

-- Art. 22: an unlisted variety under a supply-difficulty decision, brown label.
def supplyLot : Case := { certifiedLot with route := .supplyDifficulty, certified := false, supplyDecision := true, unlisted := true, package := brownBag }
#guard mayMarket june2027 supplyLot == true
#guard mayMarket june2027 { supplyLot with supplyDecision := false } == false

/-! ## National measures, Art. 20(7), Art. 21, Art. 23(2) -/

#guard nationalMeasureOk .stricterConditions true false false false == true
#guard nationalMeasureOk .stricterConditions false false false false == false
#guard nationalMeasureOk .harmfulOrganisms false false true false == true
#guard nationalMeasureOk .other true true true false == false
#guard nationalMeasureOk .healthOrProperty false false false true == false

#guard experimentOk 7 == true
#guard experimentOk 8 == false

#guard areaProhibitionPossible [true, true, true] false == true
#guard areaProhibitionPossible [true, true, true] true == false
#guard areaProhibitionPossible [true, false, true, true] false == false

-- Art. 21: a national decision of 1970, relied on in 2027 and in 2032.
#guard equivalent ⟨2027, 1, 1⟩ (.national ⟨1970, 5, 1⟩) false true == true
#guard equivalent ⟨2032, 1, 1⟩ (.national ⟨1970, 5, 1⟩) false true == false
#guard equivalent ⟨2032, 1, 1⟩ (.national ⟨1970, 5, 1⟩) true true == true
-- A national decision taken in 1976, after the right expired.
#guard equivalent ⟨2027, 1, 1⟩ (.national ⟨1976, 1, 1⟩) false true == false
-- Art. 21(4): a decision of a Member State acceding on 1 May 2004 taken in June 2004.
#guard equivalent ⟨2027, 1, 1⟩ (.newMemberState ⟨2004, 6, 1⟩ ⟨2004, 5, 1⟩ ⟨2004, 12, 31⟩) false true == true
#guard equivalent ⟨2027, 1, 1⟩ .council false false == true

-- Art. 23(2): a 25 kg import from a third country, and a 1.5 kg sample.
#guard (importParticulars 25000).length == 7
#guard importParticulars 1500 == []

end EuLaw.Agriculture.SeedPotatoes.Tests
