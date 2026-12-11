import EuLawLean.Fisheries.WesternWaters

/-!
# Tests for Regulation (EU) 2019/472 (Western Waters multiannual plan)

Realistic cases for `EuLaw.Fisheries.WesternWaters`. The reference points and ranges below are
illustrative orders of magnitude, not figures from a particular ICES advice.
-/

namespace EuLaw.Fisheries.WesternWaters.Tests

open EuLaw.Time EuLaw.Fisheries.WesternWaters

-- Fixtures: a hake-like stock (F 0.19 to 0.36, point value 0.26; Blim 32 000 t, MSY Btrigger
-- 46 000 t) and its decisions
def hakeRanges : FRanges := ⟨190, 260, 360⟩
def hakeRefs : RefPoints := ⟨32000, 46000⟩
def noGround : Grounds := ⟨false, false, 50000, 48000⟩
def mixed : Grounds := ⟨true, false, 50000, 48000⟩
def bigCut : Grounds := ⟨false, false, 50000, 39000⟩
def smallCut : Grounds := ⟨false, false, 50000, 40000⟩
def atPoint : Decision := ⟨260, 300, []⟩
def inUpper : Decision := ⟨330, 420, []⟩
def tooRisky : Decision := ⟨250, 500, []⟩
def reduced : Decision := ⟨200, 450, []⟩
def withClosure : Decision := ⟨100, 400, [.suspendTargetedFishery, .technical]⟩
def noMeasure : Decision := ⟨100, 400, []⟩

-- Status by biomass (Arts. 4(5) and 8)
#guard status hakeRefs 60000 == .aboveTrigger
#guard status hakeRefs 46000 == .atTrigger
#guard status hakeRefs 40000 == .belowTrigger
#guard status hakeRefs 31999 == .belowBlim

-- Art. 4(3): above MSY Btrigger without a ground, the ceiling is the FMSY point value
#guard maxF hakeRanges hakeRefs noGround 60000 == 260
#guard lawful hakeRanges hakeRefs noGround 60000 atPoint
#guard !lawful hakeRanges hakeRefs noGround 60000 inUpper
-- Art. 4(5)(a): mixed fisheries allow the upper range above MSY Btrigger
#guard maxF hakeRanges hakeRefs mixed 60000 == 360
#guard lawful hakeRanges hakeRefs mixed 60000 inUpper
-- Art. 4(5)(c): a 22 % cut at the point value allows the upper range; a 20 % cut does not
#guard bigCut.any && !smallCut.any
#guard lawful hakeRanges hakeRefs bigCut 60000 inUpper
#guard !lawful hakeRanges hakeRefs smallCut 60000 inUpper
-- Art. 4(5): "above" MSY Btrigger: at exactly MSY Btrigger the upper range is closed
#guard maxF hakeRanges hakeRefs mixed 46000 == 260
-- Art. 4(7): a 5 % probability of falling below Blim is too much
#guard !lawful hakeRanges hakeRefs noGround 60000 tooRisky

-- Art. 8(1): at 40 000 t the ceiling is 0.26 x 40 000 / 46 000 = 0.226
#guard maxF hakeRanges hakeRefs mixed 40000 == 226
#guard lawful hakeRanges hakeRefs mixed 40000 reduced
#guard !lawful hakeRanges hakeRefs mixed 40000 atPoint
-- Art. 8(2): at 25 000 t the ceiling is 0.141 and a further measure is needed
#guard maxF hakeRanges hakeRefs noGround 25000 == 141
#guard lawful hakeRanges hakeRefs noGround 25000 withClosure
#guard !lawful hakeRanges hakeRefs noGround 25000 noMeasure
#guard !targetedFishingAllowed withClosure
-- Below Blim the ceiling is lower than above MSY Btrigger, with or without grounds
#guard maxF hakeRanges hakeRefs noGround 25000 < maxF hakeRanges hakeRefs noGround 46001
-- Art. 6: an Advisory Council recommendation to keep F at the point value below MSY Btrigger
-- cannot be followed
#guard !recommendationUsable hakeRanges hakeRefs noGround 40000 atPoint

-- Regimes (Art. 1(4), Art. 4(6), Art. 5)
#guard regime ⟨.listed, true, false, true⟩ == .fmsyRanges
#guard regime ⟨.listed, false, false, true⟩ == .bestAdvice
#guard regime ⟨.byCatch, false, true, false⟩ == .otherPlan
#guard regime ⟨.byCatch, false, false, false⟩ == .precautionary
#guard strictMsyDeadline .listed false && !strictMsyDeadline .byCatch false
-- C-330/22: Celtic Sea cod (Art. 1(1)(7)) below Blim, targeted fishery suspended in 2020
#guard !strictMsyDeadline .listed true

-- Areas (Arts. 1 and 2)
#guard region (.ices 7 (some 'e') false) == some .northWestern
#guard region (.ices 8 (some 'c') true) == some .southWestern
#guard region (.cecaf "34.1.2") == some .southWestern
#guard region (.ices 4 (some 'a') true) == none
#guard region (.cecaf "34.3.1") == none
#guard adjustmentAllowed (.ices 4 (some 'a') true)
#guard !adjustmentAllowed (.ices 12 (some 'b') true)
#guard applies false .targets && applies false .safeguardOpportunities
#guard !applies false .safeguardOther && !applies false .soleEffort
#guard (listedStocks.find? (·.point == 32)).map (·.species) == some .sole

-- Art. 10(3): Irish Sea, Celtic Sea and other units of point (23)
#guard nephropsAreaTac [4500, 3100, 1200, 900, 800, 2300, 600] 450 == 13850
#guard exchangeLawful true && !exchangeLawful false

-- Art. 12: Western Channel sole
#guard effortCovered .beamTrawl 80 && !effortCovered .beamTrawl 79
#guard effortCovered .staticNet 220 && !effortCovered .staticNet 221
#guard adjustedDays 180 300 255 == 153

-- Art. 13: landing obligation
#guard landingObligationApplies .commercial ⟨true, false⟩
#guard !landingObligationApplies .recreational ⟨true, false⟩
#guard !landingObligationApplies .commercial ⟨false, true⟩

-- Art. 14: authorisations
def irishTrawler : Authorisation := ⟨[.ices 7 (some 'a') false, .ices 7 (some 'g') false], true⟩
#guard mayFishIn irishTrawler (.ices 7 (some 'a') false)
#guard !mayFishIn irishTrawler (.ices 6 (some 'a') false)

-- Arts. 16 to 18 and 23: dates
#guard jointRecommendationsFor 2027 == ⟨2026, 7, 1⟩
#guard evaluationDue 1 == ⟨2029, 3, 27⟩
#guard jointRecommendationsAfter ⟨2024, 3, 27⟩ == ⟨2025, 3, 27⟩
#guard delegationEnd 1 == ⟨2029, 3, 26⟩
#guard oppositionDeadline 1 == ⟨2028, 12, 26⟩
#guard objectionEnd ⟨2026, 12, 31⟩ false == ⟨2027, 2, 28⟩

end EuLaw.Fisheries.WesternWaters.Tests
