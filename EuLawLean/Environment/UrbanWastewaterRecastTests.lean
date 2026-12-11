import EuLawLean.Environment.UrbanWastewaterRecast

/-! Tests for Directive (EU) 2024/3019 (urban wastewater treatment, recast), consolidated
02024L3019-20241212. -/

namespace EuLaw.Environment.UrbanWastewaterRecast

open EuLaw.Time
open EuLaw.Environment.UrbanWasteWater (Requirement Measurement Sample)

-- Arts. 33 and 34: dates.
#guard entryIntoForce == ⟨2025, 1, 1⟩
#guard transpositionDeadline == ⟨2027, 7, 31⟩
#guard laterApplication == ⟨2027, 8, 1⟩

-- Arts. 2(10) and 3(3): the heaviest week, 90 000 g BOD5 a day, gives 1 500 p.e.
#guard loadPe [60000, 90000, 72000] == 1500

-- Art. 3(2): derogations from the 2035 deadline.
#guard maxExtension .general 6000 7000 true == .none
#guard maxExtension .general 4000 7000 true == .eight
#guard maxExtension .general 6000 2000 true == .ten
#guard maxExtension .bgHrRo 4000 7000 true == .twelve
#guard maxExtension .bgHrRo 1000 1000 true == .fourteen
-- Without the programme of the fourth subparagraph no derogation applies.
#guard maxExtension .general 1000 1000 false == .none
#guard Extension.eight.permitted .general 1000 1000 true
#guard !Extension.twelve.permitted .general 1000 1000 true

-- Art. 3 and Art. 32(2): collecting systems.
#guard collectingDeadline .general .none 50000 == some transpositionDeadline
#guard collectingDeadline .general .none 1500 == some (dec31 2035)
#guard collectingDeadline .general .ten 1500 == some (dec31 2045)
#guard collectingDeadline .general .fourteen 1999 == some (dec31 2049)
#guard collectingDeadline .general .none 999 == none
#guard collectingDeadline .mayotte .none 5000 == some (dec31 2030)
#guard collectingDeadline .mayotte .none 1500 == some (dec31 2040)
#guard collectingDeadline .mayotte .ten 1500 == some (dec31 2045)

-- Art. 4: individual systems.
#guard individualSystemsAllowed false false true
#guard !individualSystemsAllowed false false false
#guard !individualDesignRulesApply ⟨2024, 12, 31⟩
#guard individualDesignRulesApply ⟨2025, 1, 1⟩
-- 2 % of the national load is not "more than 2 %".
#guard !individualJustificationNeeded 2000 100000
#guard individualJustificationNeeded 2001 100000

-- Art. 5: integrated management plans.
#guard firstRbmpUpdate == ⟨2027, 12, 22⟩
#guard art5ListDeadline [] firstRbmpUpdate == ⟨2028, 6, 22⟩
-- A plan update published earlier, on 15 September 2027, moves the list to 15 March 2028.
#guard art5ListDeadline [] ⟨2027, 9, 15⟩ == ⟨2028, 3, 15⟩
-- A late update does not move the list past 22 June 2028.
#guard art5ListDeadline [] ⟨2028, 3, 1⟩ == ⟨2028, 6, 22⟩
#guard iuwmpDeadline 100000 false == some (dec31 2033)
#guard iuwmpDeadline 40000 true == some (dec31 2039)
#guard iuwmpDeadline 40000 false == none
-- Storm water overflow of 3 % of the collected load meets point (b); 2 % does not.
#guard art5ListCondition false 3 100 false false
#guard !art5ListCondition false 2 100 false false

-- Art. 6: secondary treatment.
#guard secondaryDeadline .general .none {} 5000 == some transpositionDeadline
#guard secondaryDeadline .general .none {} 1200 == some (dec31 2035)
#guard secondaryDeadline .general .eight {} 1200 == some (dec31 2043)
#guard secondaryDeadline .general .none { coastalAppropriate2025 := true } 5000 == some (dec31 2037)
#guard secondaryDeadline .general .none { coastalAppropriate2025 := true } 1500 == some (dec31 2035)
#guard secondaryDeadline .general .none { lessSensitive2025 := true } 80000 == some (dec31 2037)
#guard secondaryDeadline .mayotte .none {} 5000 == some (dec31 2030)
#guard secondaryDeadline .mayotte .none {} 1500 == some (dec31 2040)
#guard secondaryDeadline .general .none {} 800 == none

-- Art. 6(4): less stringent treatment.
#guard lessStringentAllowed ⟨2030, 1, 1⟩ (.highMountain 1800) 5000 true true
#guard !lessStringentAllowed ⟨2030, 1, 1⟩ (.highMountain 1500) 5000 true true
#guard !lessStringentAllowed ⟨2046, 1, 1⟩ (.highMountain 1800) 5000 true true
#guard !lessStringentAllowed ⟨2030, 1, 1⟩ (.highMountain 1800) 5000 true false
#guard lessStringentAllowed ⟨2030, 1, 1⟩ (.deepMarine true) 100000 true true
#guard !lessStringentAllowed ⟨2030, 1, 1⟩ (.deepMarine true) 150000 true true
#guard lessStringentAllowed ⟨2030, 1, 1⟩ (.coldClimate 55) 1500 true true
#guard !lessStringentAllowed ⟨2030, 1, 1⟩ (.coldClimate 60) 1500 true true
#guard !lessStringentAllowed ⟨2030, 1, 1⟩ (.coldClimate 40) 2500 true true

-- Annex I, Table 1.
#guard table1 {} false .bod5 == some ⟨some 25000, 7000⟩
#guard table1 {} true .bod5 == some ⟨some 25000, 4000⟩
#guard table1 {} false .cod == some ⟨some 125000, 7500⟩
#guard table1 {} false .toc == some ⟨some 37000, 7500⟩
#guard table1 { tssApplied := false } false .tss == none
-- A sample with 30 mg/l BOD5 meets the requirement through an 85 % reduction.
def bodSample : Measurement := ⟨30000, 1000, 150⟩
#guard (Requirement.meets ⟨some 25000, 7000⟩ bodSample)
#guard !(Requirement.meets ⟨some 25000, 9000⟩ bodSample)
-- Twelve samples, one failing within the 100 % deviation: conforms (Table 4 allows 2).
def okSample : Sample := { measurement := ⟨20000, 1000, 100⟩ }
def badSample : Sample := { measurement := ⟨45000, 1000, 400⟩ }
def series12 : List Sample := badSample :: List.replicate 11 okSample
#guard table1Conforms {} false .bod5 series12
-- A failing sample of 60 mg/l exceeds the 100 % deviation (50 mg/l).
def worseSample : Sample := { measurement := ⟨60000, 1000, 400⟩ }
#guard !table1Conforms {} false .bod5 (worseSample :: List.replicate 11 okSample)
#guard lagooningTssOk 150000
#guard !lagooningTssOk 150001

-- Annex I, Table 4.
#guard maxFailingSamples 3 == 0
#guard maxFailingSamples 7 == 1
#guard maxFailingSamples 12 == 2
#guard maxFailingSamples 52 == 5
#guard maxFailingSamples 104 == 9
#guard maxFailingSamples 365 == 25

-- Annex I, Table 2.
#guard table2 50000 .phosphorus == ⟨some 700, 8750⟩
#guard table2 150000 .phosphorus == ⟨some 500, 9000⟩
#guard table2 50000 .nitrogen == ⟨some 10000, 8000⟩
#guard table2 150000 .nitrogen == ⟨some 8000, 8000⟩
#guard table2Applies 200000 (fun _ => false) .nitrogen
#guard !table2Applies 50000 (fun n => n == .phosphorus) .nitrogen
-- Annual means 0.6 mg/l phosphorus conform for a 50 000 p.e. plant but not for 150 000 p.e.
def pYear : List Measurement := [⟨600, 100, 20⟩, ⟨600, 100, 20⟩]
#guard table2Conforms 50000 .phosphorus pYear
#guard !table2Conforms 150000 .phosphorus pYear
-- Note 5: nitrogen samples at 4 degrees C are left out; at 10 degrees C only with the showings.
#guard !nitrogenSampleCounted false 40
#guard nitrogenSampleCounted false 100
#guard !nitrogenSampleCounted true 100
#guard nitrogenSampleCounted true 120

-- Art. 7: tertiary treatment.
#guard sensitiveListDeadline none == dec31 2027
#guard sensitiveListDeadline (some 1) == dec31 2039
#guard art7_4Available 5000 true
#guard !art7_4Available 4999 true
#guard tertiaryDeadline 200000 false false == some (dec31 2039)
#guard tertiaryDeadline 200000 true true == some (dec31 2039)
#guard tertiaryDeadline 50000 true false == some (dec31 2045)
#guard tertiaryDeadline 50000 true true == some (dec31 2053)
#guard tertiaryDeadline 50000 false false == none
#guard tertiaryDeadline 9999 true false == none
#guard nitrogenDeadline 50000 true false true == some (dec31 2050)
#guard nitrogenDeadline 50000 true false false == some (dec31 2045)
-- Art. 7(10): an area listed on 31 December 2033 gives until 31 December 2040.
#guard tertiaryAfterInclusion [] (dec31 2033) == dec31 2040

-- Arts. 7(11) and 8(7): rounding. 30 % of 15 plants is 4.5, rounded down to 4.
#guard roundedCount 3000 15 == 4
-- 30 % of 17 is 5.1, rounded to 5; 70 % of 17 is 11.9, rounded to 12.
#guard roundedCount 3000 17 == 5
#guard roundedCount 7000 17 == 12
-- 20 % of 13 agglomerations is 2.6, rounded to 3.
#guard roundedCount 2000 13 == 3

-- Milestones: 17 plants of 150 000 p.e. and above.
#guard requiredCount art7_1Schedule 17 (dec31 2032) == 0
#guard requiredCount art7_1Schedule 17 (dec31 2033) == 5
#guard requiredCount art7_1Schedule 17 ⟨2035, 6, 1⟩ == 5
#guard requiredCount art7_1Schedule 17 (dec31 2036) == 12
#guard requiredCount art7_1Schedule 17 (dec31 2039) == 17
#guard requiredCount (art7_3Schedule false) 40 (dec31 2039) == 24
#guard requiredCount (art7_3Schedule true) 40 (dec31 2045) == 24
#guard requiredCount art8_1Schedule 17 (dec31 2039) == 10
#guard requiredCount art8_4Schedule 40 (dec31 2036) == 12

-- Art. 8: quaternary treatment.
#guard riskListDeadline none == dec31 2030
#guard riskListDeadline (some 0) == dec31 2033
#guard riskListDeadline (some 2) == dec31 2045
#guard quaternaryDeadline 150000 false == some (dec31 2045)
#guard quaternaryDeadline 20000 true == some (dec31 2045)
#guard quaternaryDeadline 20000 false == none
#guard dilutionBelow10 90 10
#guard !dilutionBelow10 100 10
#guard mandatoryAreaListed .bathing false
#guard !mandatoryAreaListed .aquaculture true
-- Art. 8(5): inclusion in 2036 gives seven years; inclusion in 2040 is capped at 2045.
#guard quaternaryAfterInclusion [] (dec31 2036) == dec31 2043
#guard quaternaryAfterInclusion [] (dec31 2040) == dec31 2045

-- Annex I, Table 3: four category 1 and two category 2 substances.
def removals : List Removal :=
  [⟨.carbamazepine, 8500⟩, ⟨.diclofenac, 8200⟩, ⟨.metoprolol, 9000⟩, ⟨.venlafaxine, 7600⟩,
    ⟨.benzotriazole, 8000⟩, ⟨.candesartan, 7400⟩]
#guard table3Conforms false removals
-- Same average, but three of each category: the ratio fails.
def removalsBadRatio : List Removal :=
  [⟨.carbamazepine, 8500⟩, ⟨.diclofenac, 8200⟩, ⟨.metoprolol, 9000⟩, ⟨.irbesartan, 7600⟩,
    ⟨.benzotriazole, 8000⟩, ⟨.candesartan, 7400⟩]
#guard !table3Conforms false removalsBadRatio
-- Average removal of 79 % fails.
def removalsLow : List Removal :=
  [⟨.carbamazepine, 7900⟩, ⟨.diclofenac, 7900⟩, ⟨.metoprolol, 7900⟩, ⟨.venlafaxine, 7900⟩,
    ⟨.benzotriazole, 7900⟩, ⟨.candesartan, 7900⟩]
#guard !table3Conforms false removalsLow
-- Designated substances only when fewer than six can be measured.
def removalsDesignated : List Removal :=
  [⟨.carbamazepine, 8500⟩, ⟨.diclofenac, 8200⟩, ⟨.metoprolol, 9000⟩, ⟨.designated, 8000⟩,
    ⟨.benzotriazole, 8000⟩, ⟨.designated, 8000⟩]
#guard table3Conforms true removalsDesignated
#guard !table3Conforms false removalsDesignated
#guard removalBp 1000 150 == 8500
#guard removalBp 0 0 == 0

-- Annex I, Part C, point 3: sampling.
#guard minAnnualSamples 999 == 0
#guard minAnnualSamples 1000 == 12
#guard minAnnualSamples 10000 == 24
#guard minAnnualSamples 50000 == 52
#guard minAnnualSamples 150000 == 104
#guard minAnnualMicropollutantSamples 9999 == 0
#guard minAnnualMicropollutantSamples 10000 == 12
#guard minAnnualMicropollutantSamples 200000 == 24

-- Art. 9: extended producer responsibility.
#guard eprDeadline == ⟨2028, 12, 31⟩
def pharma : Producer := ⟨.medicinalHuman, 25000, false⟩
def smallCosmetics : Producer := ⟨.cosmetic, 800, false⟩
def greenCosmetics : Producer := ⟨.cosmetic, 5000, true⟩
def detergent : Producer := ⟨.other, 50000, false⟩
#guard pharma.responsible
#guard !smallCosmetics.responsible
#guard !greenCosmetics.responsible
#guard !detergent.responsible
-- EUR 10 million of Art. 8 costs, EUR 50 000 of data costs, EUR 20 000 of other costs.
#guard minProducerCoverCents 1000000000 5000000 2000000 == 807000000
#guard minProducerCoverCents 1 0 0 == 1
#guard contributionCents 1000000 30 100 == 300000

-- Art. 11: energy.
#guard firstAuditDeadline 120000 == some (dec31 2028)
#guard firstAuditDeadline 20000 == some (dec31 2032)
#guard firstAuditDeadline 9000 == none
#guard auditDeadline 120000 2 == some (dec31 2036)
#guard energyTargetBp (dec31 2035) == 4000
#guard energyTargetBp ⟨2038, 6, 30⟩ == 4000
#guard energyObjectiveMet (dec31 2030) {} 20 100 0
#guard !energyObjectiveMet (dec31 2030) {} 19 100 50
-- 2040: 65 % own generation plus 5 points of purchases meet 70 % with Art. 11(4).
#guard energyObjectiveMet (dec31 2040) { art11_4 := true } 65 100 10
#guard !energyObjectiveMet (dec31 2040) { art11_4 := true } 64 100 10
#guard !energyObjectiveMet (dec31 2040) {} 65 100 10
-- 2045: purchases count up to 35 % with Art. 11(3).
#guard !energyObjectiveMet (dec31 2045) { art11_3 := true } 64 100 40

-- Art. 16: biodegradable non-domestic wastewater.
#guard art16Applies (some .breweries) 5000 false true
#guard !art16Applies (some .breweries) 3999 false true
#guard !art16Applies (some .breweries) 5000 true true
#guard !art16Applies (some .breweries) 5000 false false
#guard !art16Applies none 5000 false true

end EuLaw.Environment.UrbanWastewaterRecast
