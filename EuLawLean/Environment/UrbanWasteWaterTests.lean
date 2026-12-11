import EuLawLean.Environment.UrbanWasteWater

namespace EuLaw.Environment.UrbanWasteWater

open EuLaw.Time

-- Art. 2(6) and Art. 4(4): the maximum average weekly load decides; 900 kg BOD5 a day is 15 000 p.e.
#guard peOfWeeklyLoads [600000, 900000, 720000] == 15000
#guard peOfWeeklyLoads [900059] == 15000
#guard peOfWeeklyLoads [] == 0

-- Art. 3(1): collecting systems. 15 000 p.e. is in the 2005 class, 15 001 in the 2000 class.
#guard collectingDeadline .general 15001 false == some ⟨2000, 12, 31⟩
#guard collectingDeadline .general 15000 false == some ⟨2005, 12, 31⟩
#guard collectingDeadline .general 2000 false == some ⟨2005, 12, 31⟩
#guard collectingDeadline .general 1999 false == none
#guard collectingDeadline .general 10001 true == some ⟨1998, 12, 31⟩
#guard collectingDeadline .general 10000 true == some ⟨2005, 12, 31⟩
-- Art. 3(1a): Mayotte.
#guard collectingDeadline .mayotte 10001 true == some ⟨2020, 12, 31⟩
#guard collectingDeadline .mayotte 2001 false == some ⟨2027, 12, 31⟩
#guard collectingDeadline .mayotte 2000 false == none

-- Art. 4(1): secondary treatment; coastal discharges below 10 000 p.e. are under Art. 7.
#guard secondaryDeadline .general 20000 .coastal == some ⟨2000, 12, 31⟩
#guard secondaryDeadline .general 10000 .coastal == some ⟨2005, 12, 31⟩
#guard secondaryDeadline .general 9999 .coastal == none
#guard secondaryDeadline .general 2000 .freshwater == some ⟨2005, 12, 31⟩
#guard secondaryDeadline .general 1999 .estuary == none
#guard secondaryDeadline .mayotte 5000 .coastal == some ⟨2027, 12, 31⟩
#guard secondaryDeadline .mayotte 15001 .coastal == some ⟨2020, 12, 31⟩

-- Art. 5(2) and (2a): more stringent treatment in sensitive areas.
#guard moreStringentDeadline .general 10001 true == some ⟨1998, 12, 31⟩
#guard moreStringentDeadline .general 10000 true == none
#guard moreStringentDeadline .general 50000 false == none
#guard moreStringentDeadline .mayotte 50000 true == some ⟨2020, 12, 31⟩

-- Art. 7: appropriate treatment.
#guard appropriateDeadline .general 1999 .freshwater == some ⟨2005, 12, 31⟩
#guard appropriateDeadline .general 9999 .coastal == some ⟨2005, 12, 31⟩
#guard appropriateDeadline .general 10000 .coastal == none
#guard appropriateDeadline .general 2000 .estuary == none
#guard appropriateDeadline .mayotte 500 .freshwater == some ⟨2027, 12, 31⟩

-- `due`: obligations are due on the deadline itself.
#guard due (some ⟨2005, 12, 31⟩) ⟨2005, 12, 31⟩
#guard !due (some ⟨2005, 12, 31⟩) ⟨2005, 12, 30⟩
#guard !due none ⟨2026, 12, 11⟩

-- Art. 8(3): the longer period is capped at 31 December 2005.
#guard art8ExtendedDeadline ⟨2004, 6, 30⟩ == ⟨2004, 6, 30⟩
#guard art8ExtendedDeadline ⟨2008, 12, 31⟩ == ⟨2005, 12, 31⟩

-- Arts. 4 to 8: the required treatment.
private def town : Discharge := { pe := 40000, water := .freshwater }
#guard requiredTreatment .general town == .secondary
#guard requiredTreatment .general { town with area := .sensitive } == .moreStringent
-- Art. 5(4): the area-wide 75 % reduction disapplies the plant-level requirement.
#guard requiredTreatment .general
  { town with area := .sensitive, areaWideNutrientReduction := true } == .secondary
-- Art. 4(2): high mountain.
#guard requiredTreatment .general { town with highMountain := true } == .highMountain
-- Art. 6(2): less sensitive coastal waters, with and without the conditions.
private def resort : Discharge := { pe := 120000, water := .coastal, area := .lessSensitive }
#guard requiredTreatment .general { resort with art6Conditions := true } == .primary
#guard requiredTreatment .general resort == .secondary
-- Art. 8(5): above 150 000 p.e. only in exceptional circumstances.
#guard requiredTreatment .general { resort with pe := 200000, art6Conditions := true } == .secondary
#guard requiredTreatment .general
  { resort with pe := 200000, art6Conditions := true, art85Conditions := true } == .primary
-- Art. 6(2): estuaries from 2 000 to 9 999 p.e.
#guard requiredTreatment .general
  { pe := 5000, water := .estuary, area := .lessSensitive, art6Conditions := true } == .primary
#guard requiredTreatment .general
  { pe := 10000, water := .estuary, area := .lessSensitive, art6Conditions := true } == .secondary
-- Art. 7: small agglomerations.
#guard requiredTreatment .general { pe := 800, water := .freshwater } == .appropriate
#guard requiredTreatment .general { pe := 8000, water := .coastal } == .appropriate

-- Annex I B, Table 1.
#guard table1 {} false 30000 .bod5 == some ⟨some 25000, 7000⟩
#guard table1 { bodMinReductionBp := 9000 } false 30000 .bod5 == some ⟨some 25000, 9000⟩
#guard table1 {} true 30000 .bod5 == some ⟨some 25000, 4000⟩
#guard table1 {} false 30000 .cod == some ⟨some 125000, 7500⟩
#guard table1 {} false 30000 .tss == some ⟨some 35000, 9000⟩
#guard table1 { tssApplied := false } false 30000 .tss == none
#guard table1 {} true 10001 .tss == some ⟨some 35000, 9000⟩
#guard table1 {} true 10000 .tss == some ⟨some 60000, 7000⟩
-- Art. 2(7): primary treatment.
#guard primaryRequirement .bod5 == some ⟨none, 2000⟩
#guard primaryRequirement .tss == some ⟨none, 5000⟩

-- Annex I B, Table 2.
#guard table2 {} 100000 .phosphorus == some ⟨some 2000, 8000⟩
#guard table2 {} 100001 .phosphorus == some ⟨some 1000, 8000⟩
#guard table2 {} 50000 .nitrogen == some ⟨some 15000, 7000⟩
#guard table2 { nitrogenMinReductionBp := 8000 } 250000 .nitrogen == some ⟨some 10000, 8000⟩
#guard table2 { phosphorusApplied := false } 250000 .phosphorus == none

-- Concentration or reduction: either suffices.
private def bod : Requirement := ⟨some 25000, 7000⟩
#guard bod.meets ⟨20000, 1000, 900⟩
#guard bod.meets ⟨40000, 1000, 300⟩
#guard bod.meets ⟨40000, 1000, 299⟩
#guard !bod.meets ⟨40000, 1000, 301⟩
#guard !bod.meets ⟨40000, 0, 0⟩
#guard !(Requirement.meets ⟨none, 2000⟩ ⟨1000, 100, 81⟩)
#guard Requirement.meets ⟨none, 2000⟩ ⟨1000, 100, 80⟩

-- Annex I D.4(a), Table 3: every row, at both ends.
private def table3Rows : List (Nat × Nat × Nat) :=
  [(4, 7, 1), (8, 16, 2), (17, 28, 3), (29, 40, 4), (41, 53, 5), (54, 67, 6), (68, 81, 7),
    (82, 95, 8), (96, 110, 9), (111, 125, 10), (126, 140, 11), (141, 155, 12), (156, 171, 13),
    (172, 187, 14), (188, 203, 15), (204, 219, 16), (220, 235, 17), (236, 251, 18),
    (252, 268, 19), (269, 284, 20), (285, 300, 21), (301, 317, 22), (318, 334, 23),
    (335, 350, 24), (351, 365, 25)]
#guard table3Rows.all (fun (lo, hi, k) => maxFailing lo == k && maxFailing hi == k)
#guard maxFailing 3 == 0
#guard maxFailing 12 == 2
#guard maxFailing 24 == 3

-- Annex I D.3: sampling frequency.
#guard minAnnualSamples 5000 (reducedRegime true true false) == 12
#guard minAnnualSamples 5000 (reducedRegime false true false) == 4
#guard minAnnualSamples 5000 (reducedRegime false true true) == 12
#guard minAnnualSamples 5000 (reducedRegime false false false) == 12
#guard minAnnualSamples 10000 true == 12
#guard minAnnualSamples 49999 false == 12
#guard minAnnualSamples 50000 false == 24
#guard minAnnualSamples 1500 false == 0

-- Annex I D.4 and D.5: a 12-sample year at a plant of 30 000 p.e. for BOD5.
private def good : Sample := ⟨⟨10000, 1000, 100⟩, true, false⟩
private def bad : Sample := ⟨⟨45000, 1000, 400⟩, true, false⟩
private def awful : Sample := ⟨⟨55000, 1000, 500⟩, true, false⟩
#guard conforms bod 100 (List.replicate 10 good ++ [bad, bad])
#guard !conforms bod 100 (List.replicate 9 good ++ [bad, bad, bad])
-- D.4(b): a failing sample above 50 mg/l (100 % over 25 mg/l) breaks conformity ...
#guard !conforms bod 100 (List.replicate 11 good ++ [awful])
-- ... unless it was not taken under normal operating conditions.
#guard conforms bod 100 (List.replicate 11 good ++ [{ awful with normalOperation := false }])
-- D.5: an unusual heavy-rain sample is disregarded.
#guard conforms bod 100
  (List.replicate 10 good ++ [bad, bad, { awful with unusualSituation := true }])
-- Total suspended solids may deviate by 150 %: 87.5 mg/l is the limit for 35 mg/l.
#guard withinDeviation ⟨some 35000, 9000⟩ (maxDeviationPct .tss) ⟨87500, 1, 1⟩
#guard !withinDeviation ⟨some 35000, 9000⟩ (maxDeviationPct .tss) ⟨87501, 1, 1⟩

-- Annex I D.4(c): Table 2 annual means (phosphorus, 2 mg/l).
private def pReq : Requirement := ⟨some 2000, 8000⟩
#guard annualMeanConforms pReq [⟨1500, 100, 30⟩, ⟨2500, 100, 30⟩]
#guard !annualMeanConforms pReq [⟨2500, 100, 30⟩, ⟨2500, 100, 30⟩]
#guard annualMeanConforms pReq [⟨2500, 100, 20⟩, ⟨2500, 100, 20⟩]
#guard !annualMeanConforms pReq []
-- Table 2, footnote 3: daily nitrogen averages.
#guard nitrogenDailyConforms true [(18000, true), (25000, false)]
#guard !nitrogenDailyConforms true [(21000, true)]
#guard !nitrogenDailyConforms false [(5000, true)]

-- Art. 11 and Annex I C.
private def allAims : AnnexICPretreatment := ⟨true, true, true, true, true⟩
#guard art11Compliant ⟨1993, 6, 1⟩ false allAims
#guard !art11Compliant ⟨1994, 1, 1⟩ false allAims
#guard art11Compliant ⟨1994, 1, 1⟩ true allAims
#guard !art11Compliant ⟨1994, 1, 1⟩ true { allAims with sludgeSafelyDisposable := false }

-- Art. 13: a brewery of 6 000 p.e. discharging directly.
#guard art13Applies (some .breweries) true false 6000
#guard !art13Applies (some .breweries) true true 6000
#guard !art13Applies (some .breweries) true false 3999
#guard !art13Applies none true false 6000
#guard !art13Compliant ⟨2001, 1, 1⟩ (some .breweries) true false 6000 false
#guard art13Compliant ⟨2000, 12, 30⟩ (some .breweries) true false 6000 false

-- Art. 12(3): Annex I B conditions in authorisations.
#guard art12ConditionsRequired 5000 .estuary
#guard !art12ConditionsRequired 5000 .coastal
#guard art12ConditionsRequired 10000 .coastal

-- Art. 14: sludge to surface waters.
#guard sludgeToSurfaceWatersLawful ⟨1998, 12, 30⟩ true
#guard !sludgeToSurfaceWatersLawful ⟨1998, 12, 30⟩ false
#guard !sludgeToSurfaceWatersLawful ⟨1998, 12, 31⟩ true

-- Arts. 5(6), 5(7) and 15(4) with Regulation 1182/71.
#guard nextAreaReviewDue [] ⟨2021, 3, 15⟩ == ⟨2025, 3, 17⟩
#guard reclassificationDeadline [] ⟨2020, 6, 15⟩ == ⟨2027, 6, 15⟩
#guard monitoringInfoDeadline [] ⟨2026, 3, 10⟩ == ⟨2026, 9, 10⟩

-- Arts. 17 and 19.
#guard programmeDeadline .mayotte == ⟨2014, 6, 30⟩
#guard programmeInfoDeadline .general == ⟨1994, 6, 30⟩
#guard transpositionDeadline == ⟨1993, 6, 30⟩

-- Directive 2024/3019, Arts. 32 and 34.
#guard recastEntryIntoForce == ⟨2025, 1, 1⟩
#guard governing ⟨2026, 12, 11⟩ == .dir91_271
#guard governing ⟨2027, 7, 31⟩ == .dir91_271
#guard governing ⟨2027, 8, 1⟩ == .dir2024_3019
#guard oldProvisionApplies ⟨2026, 12, 11⟩ none
#guard !oldProvisionApplies ⟨2027, 8, 1⟩ none
#guard oldProvisionApplies ⟨2037, 12, 30⟩ (some .art6LessSensitive)
#guard !oldProvisionApplies ⟨2037, 12, 31⟩ (some .art6LessSensitive)
#guard oldProvisionApplies ⟨2030, 12, 30⟩ (some .mayotteFirstIndents)
#guard !oldProvisionApplies ⟨2028, 1, 2⟩ (some .art17)
#guard oldProvisionApplies ⟨2045, 6, 1⟩ (some (.art5Until ⟨2045, 12, 31⟩))
#guard !oldProvisionApplies ⟨2045, 6, 1⟩ (some (.art5Until ⟨2046, 12, 31⟩))

end EuLaw.Environment.UrbanWasteWater
