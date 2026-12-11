import EuLawLean.Fisheries.NorthSea

/-!
# Tests for Regulation (EU) 2018/973 (North Sea demersal multiannual plan)

Realistic cases for `EuLaw.Fisheries.NorthSea`. The reference points and ranges below are
illustrative orders of magnitude, not figures from a particular ICES advice.
-/

namespace EuLaw.Fisheries.NorthSea.Tests

open EuLaw.Time EuLaw.Fisheries.NorthSea

-- Fixtures: a saithe-like stock (MSY Flower 0.22, FMSY point value 0.29, MSY Fupper 0.36;
-- Blim 107 000 t, MSY Btrigger 149 000 t) and its decisions
def saitheRanges : FRanges := ⟨220, 290, 360⟩
def saitheRefs : RefPoints := ⟨107000, 149000⟩
def noGround : Grounds := ⟨false, false, 60000, 55000⟩
def mixedGround : Grounds := ⟨true, false, 60000, 55000⟩
def bigCut : Grounds := ⟨false, false, 60000, 47000⟩
def atPoint : Decision := ⟨290, 300, []⟩
def inUpper : Decision := ⟨350, 400, []⟩
def tooRisky : Decision := ⟨250, 500, []⟩
def reducedF : Decision := ⟨200, 450, []⟩
def withClosure : Decision := ⟨100, 450, [.suspendTargetedFishery, .reduceOpportunities]⟩
def noMeasure : Decision := ⟨100, 450, []⟩

-- Stocks of Art. 1(1)
#guard listedStocks.length == 11
#guard stocksOf .sole == 2
#guard stocksOf .whiting == 1
#guard subarea4FunctionalUnits.contains 32
#guard !subarea4FunctionalUnits.contains 11

-- Areas: the North Sea (2a, 3a, 4) and the Western Waters do not overlap
#guard inNorthSea (.ices 4 (some 'b') true)
#guard inNorthSea (.ices 3 (some 'a') true)
#guard !inNorthSea (.ices 3 (some 'd') true)
#guard !inNorthSea (.ices 4 none false)
#guard !inNorthSea (.ices 7 (some 'd') true)
#guard WesternWaters.inWesternWaters (.ices 7 (some 'd') true)
#guard adjustmentAllowed (.ices 6 (some 'a') true)
#guard !adjustmentAllowed (.ices 8 (some 'a') true)
#guard !adjustmentAllowed (.ices 5 (some 'b') false)

-- Art. 1(3): in 7d (adjacent waters for cod), targets and safeguard TACs apply, landing
-- obligation details of this plan do not
#guard applies (inNorthSea (.ices 7 (some 'd') true)) .targets
#guard applies (inNorthSea (.ices 7 (some 'd') true)) .safeguardOpportunities
#guard !applies (inNorthSea (.ices 7 (some 'd') true)) .landingObligation
#guard applies (inNorthSea (.ices 4 none true)) .landingObligation

-- Regimes: hake (listed in the Western Waters plan, point (19)) caught as by-catch in the
-- North Sea keeps the Western Waters ranges; a by-catch stock without data is precautionary
#guard regime ⟨.byCatch, false, true, false⟩ == .otherPlan
#guard regime ⟨.byCatch, false, false, false⟩ == .precautionary
#guard regime ⟨.byCatch, false, false, true⟩ == .bestAdvice
#guard regime ⟨.listed, true, false, true⟩ == .fmsyRanges
#guard regime ⟨.listed, false, false, false⟩ == .comparableConservation
#guard rangesFrom false true == .westernWaters
#guard rangesFrom true false == .northSea
#guard rangesFrom false false == .none

-- Status and ceilings (Arts. 4 and 7)
#guard status saitheRefs 200000 == .aboveTrigger
#guard status saitheRefs 149000 == .atTrigger
#guard status saitheRefs 120000 == .belowTrigger
#guard status saitheRefs 90000 == .belowBlim
#guard maxF saitheRanges saitheRefs noGround 200000 == 290
#guard maxF saitheRanges saitheRefs mixedGround 200000 == 360
#guard maxF saitheRanges saitheRefs bigCut 200000 == 360
#guard maxF saitheRanges saitheRefs mixedGround 149000 == 290
#guard maxF saitheRanges saitheRefs mixedGround 120000 == 233
#guard maxF saitheRanges saitheRefs noGround 90000 == 175

-- Art. 4(5)(c): a cut from 60 000 t to 47 000 t (21.7 %) is a ground, to 55 000 t is not
#guard bigCut.variation
#guard !noGround.variation

-- Lawfulness (Arts. 4(3) to (6), 7(1), 7(2))
#guard lawful saitheRanges saitheRefs noGround 200000 atPoint
#guard !lawful saitheRanges saitheRefs noGround 200000 inUpper
#guard lawful saitheRanges saitheRefs mixedGround 200000 inUpper
#guard !lawful saitheRanges saitheRefs mixedGround 200000 tooRisky
#guard lawful saitheRanges saitheRefs noGround 120000 reducedF
#guard !lawful saitheRanges saitheRefs noGround 120000 atPoint
#guard lawful saitheRanges saitheRefs noGround 90000 withClosure
#guard !lawful saitheRanges saitheRefs noGround 90000 noMeasure

-- Art. 8: specific conservation measures below MSY Btrigger or on advice for a by-catch stock
#guard conservationMeasuresAvailable false saitheRefs 120000
#guard !conservationMeasuresAvailable false saitheRefs 200000
#guard conservationMeasuresAvailable true saitheRefs 200000

-- Art. 9: technical measures and Norway lobster in 3a
#guard technicalMeasureAllowed false true
#guard !technicalMeasureAllowed true true
#guard nephrops3aUndersize true 100
#guard !nephrops3aUndersize true 110

-- Art. 10(3): Norway lobster TAC in 2a and 4 as the sum of nine functional units and the rest
#guard nephropsTac [1200, 900, 5000, 1800, 1100, 300, 600, 800, 400] 700 == 12800

-- Art. 11: landing obligation
#guard landingObligationApplies .commercial ⟨true, false⟩
#guard !landingObligationApplies .recreational ⟨true, false⟩
#guard !landingObligationApplies .commercial ⟨false, false⟩
#guard deMinimisWithinCfp 5 100000 5000
#guard !deMinimisWithinCfp 5 100000 5001

-- Art. 12: authorisations and the cod 7d capacity ceiling
def frenchTrawler : Authorisation := ⟨[.ices 4 (some 'c') true, .ices 7 (some 'd') true], some 400, true⟩
#guard mayFishIn frenchTrawler (.ices 7 (some 'd') true)
#guard !mayFishIn frenchTrawler (.ices 4 (some 'b') true)
#guard gearCategory .bottomTrawlSeine 80 == some .aII
#guard gearCategory .bottomTrawlSeine 120 == some .aI
#guard gearCategory .bottomTrawlSeine 20 == some .aIII
#guard gearCategory .beamTrawl 100 == some .bII
#guard gearCategory .trammelNet 0 == some .d
#guard gearCategory .other 100 == none
#guard cod7dCapacityLawful 52000 48000 52000
#guard !cod7dCapacityLawful 52001 48000 52000

-- Arts. 14 to 16: dates
#guard jointRecommendationsFor 2027 == ⟨2026, 7, 1⟩
#guard evaluationDue 1 == ⟨2028, 8, 6⟩
#guard delegationEnd 1 == ⟨2028, 8, 5⟩
#guard objectionEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

-- Arts. 18 and 19
#guard repealed.length == 2
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2018, 8, 5⟩

end EuLaw.Fisheries.NorthSea.Tests
