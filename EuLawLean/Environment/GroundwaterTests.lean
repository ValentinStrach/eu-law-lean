import EuLawLean.Environment.Groundwater

/-! Tests for Directive 2006/118/EC (Groundwater Directive), consolidated 02006L0118-20260510. -/

namespace EuLaw.Environment.Groundwater

open EuLaw.Time

-- Arts. 12 and 13: dates.
#guard entryIntoForce == ⟨2007, 1, 16⟩
#guard transposedInTime ⟨2009, 1, 15⟩
#guard !transposedInTime ⟨2009, 1, 16⟩
#guard amendment2026InForce == ⟨2026, 5, 10⟩

-- Annex I: values in pg/l.
#guard Entry.standard 0 .nitrates == 50 * 1000 * ugPerL
#guard Entry.standard 0 .pesticides == ugPerL / 10
#guard Entry.standard 0 .sumOf4Pfas == 4400
#guard Entry.standard 0 .triAndTetrachloroethylene == 10 * ugPerL
#guard allEntries.length == 9
-- Entry 3.1 follows the parametric value of Directive 2020/2184 passed in.
#guard Entry.standard 100000 .sumOfPfas == 100000

-- Annex I by date: before 10 May 2026 the original Annex lists only nitrates and pesticides.
#guard annexIVersion ⟨2026, 5, 9⟩ == .original
#guard annexIVersion ⟨2026, 5, 10⟩ == .amended2026
#guard standardIn .original 0 .carbamazepine == none
#guard standardIn .amended2026 0 .carbamazepine == some 2500000
#guard applicableOn ⟨2020, 1, 1⟩ .nitrates
#guard !applicableOn ⟨2008, 12, 31⟩ .nitrates
#guard !applicableOn ⟨2026, 6, 1⟩ .carbamazepine
#guard !applicableOn ⟨2027, 12, 21⟩ .sumOf4Pfas
#guard applicableOn ⟨2027, 12, 22⟩ .sumOf4Pfas
#guard (allEntries.filter (applicableOn ⟨2028, 1, 1⟩)).length == 9
#guard (allEntries.filter (applicableOn ⟨2027, 1, 1⟩)).length == 2

-- Annex I entry 2: individual 0,1 µg/l, total 0,5 µg/l.
#guard pesticidesCompliant [100000, 100000, 100000, 100000, 100000]
#guard !pesticidesCompliant [100001]
#guard !pesticidesCompliant [90000, 90000, 90000, 90000, 90000, 90000]
#guard pesticidesCompliant []

-- Annex I entry 7: nrMs.
def nrmA : NrM := ⟨1000000, false, 900000⟩
def nrmB : NrM := ⟨5000000, true, 4000000⟩
def nrmC : NrM := ⟨6000000, true, 1000⟩
def nrmD : NrM := ⟨3000000, false, 1000⟩
#guard nrmA.validStandard && nrmB.validStandard
#guard !nrmC.validStandard
#guard !nrmD.validStandard
#guard nrmsCompliant [nrmA, nrmB]
-- Six metabolites at 0,9 µg/l under the default standard exceed the 5 µg/l total.
#guard !nrmsCompliant (List.replicate 6 nrmA)
-- Three at 4 µg/l in the upper category: 12 µg/l, within 12,5.
#guard nrmsCompliant (List.replicate 3 nrmB)
#guard !nrmsCompliant (List.replicate 4 nrmB)

-- Annex I chapeau: stricter threshold values.
#guard stricterThresholdRequired true false false false false
#guard stricterThresholdRequired false false true true false
#guard !stricterThresholdRequired false false false true false

-- Annex II Parts B and D.
#guard partBList.length == 12
#guard partDPharmaceutical false == some 2500000
#guard partDPharmaceutical true == none

-- Art. 3(1a): timetable.
#guard finalProgrammePlan == ⟨2033, 12, 22⟩
#guard newSubstancesGoodStatusBy == ⟨2039, 12, 22⟩
#guard newSubstancesExtendedDeadline 1 == ⟨2045, 12, 22⟩
#guard extensionAllowed 1 false
#guard !extensionAllowed 2 false
#guard extensionAllowed 2 true

-- Art. 3(1b): a threshold value set in 2024 takes effect with the period starting
-- 22 December 2027 and aims at good status by 22 December 2033.
#guard thresholdTakesEffect ⟨2024, 3, 1⟩ == ⟨2027, 12, 22⟩
#guard thresholdGoodStatusBy ⟨2024, 3, 1⟩ == ⟨2033, 12, 22⟩
#guard thresholdTakesEffect ⟨2027, 12, 21⟩ == ⟨2027, 12, 22⟩
#guard thresholdTakesEffect ⟨2027, 12, 22⟩ == ⟨2033, 12, 22⟩
#guard thresholdTakesEffect ⟨2005, 1, 1⟩ == ⟨2009, 12, 22⟩

-- Art. 4(2): a body with nitrate readings at three points.
def nitrateStd : Nat := Entry.standard 0 .nitrates
-- Point 1: mean 40 mg/l; point 2: mean 55 mg/l; point 3: exactly 50 mg/l.
def p1 : Reading := ⟨[38000000000, 42000000000], nitrateStd⟩
def p2 : Reading := ⟨[52000000000, 58000000000], nitrateStd⟩
def p3 : Reading := ⟨[50000000000, 50000000000], nitrateStd⟩
#guard !p1.exceeds
#guard p2.exceeds
#guard !p3.exceeds
-- A single sample above the standard does not exceed the annual mean.
#guard !(Reading.exceeds ⟨[60000000000, 30000000000], nitrateStd⟩)

def invOk : Investigation := ⟨true, true, true, true⟩
def invUses : Investigation := ⟨true, true, true, false⟩
def invDw : Investigation := ⟨true, true, false, true⟩

def bodyClean : Assessment := ⟨false, [p1, p3], false, none⟩
def bodyNoInv : Assessment := ⟨false, [p1, p2], false, none⟩
def bodyRouteC : Assessment := ⟨false, [p1, p2], false, some invOk⟩
def bodyUses : Assessment := ⟨false, [p1, p2], false, some invUses⟩
def bodyDwOther : Assessment := ⟨false, [p1, p2], false, some invDw⟩
def bodyDw : Assessment := ⟨false, [p1, p2], true, some invDw⟩

#guard bodyClean.good && !bodyClean.measuresArt4_5
#guard bodyNoInv.chemical == .poor
-- Good chemical status despite an exceedance (route (c)), with Art. 4(5) measures.
#guard bodyRouteC.chemical == .good && bodyRouteC.measuresArt4_5
#guard bodyUses.chemical == .poor
-- (c)(iii) binds only for Art. 7(1) bodies of Directive 2000/60/EC.
#guard bodyDwOther.good
#guard !bodyDw.good

-- C-535/18: the same exceedance at point 2 is a deterioration if the project caused it.
#guard deteriorationAtPoint nitrateStd 40000000000 55000000000
#guard deteriorationAtPoint nitrateStd 55000000000 56000000000
#guard !deteriorationAtPoint nitrateStd 56000000000 55000000000
#guard !deteriorationAtPoint nitrateStd 30000000000 45000000000

-- Annex IV Part B: 75 % of 50 mg/l is 37,5 mg/l.
#guard reachedStart nitrateStd 37500000000 defaultStartBp
#guard !reachedStart nitrateStd 37499999999 defaultStartBp
-- For an individual pesticide: 0,075 µg/l.
#guard reachedStart 100000 75000 defaultStartBp
#guard !reachedStart 100000 74999 defaultStartBp
#guard StartingPointCase.valid ⟨.default, false, false, false, false⟩
#guard StartingPointCase.valid ⟨.earlier 5000, true, false, false, false⟩
#guard !StartingPointCase.valid ⟨.earlier 5000, false, false, false, false⟩
#guard !StartingPointCase.valid ⟨.earlier 8000, true, false, false, false⟩
#guard StartingPointCase.valid ⟨.later 9000, false, false, true, true⟩
#guard !StartingPointCase.valid ⟨.later 9000, false, false, true, false⟩
#guard StartingPointCase.valid ⟨.detectionLimit 9000, false, true, false, false⟩

-- Annex IV Part B point 2: no change within the plan cycle.
#guard !startingPointMayChange ⟨2028, 3, 1⟩ ⟨2031, 3, 1⟩
#guard startingPointMayChange ⟨2028, 3, 1⟩ ⟨2034, 1, 1⟩

-- Art. 5: reversal of a trend at 80 % of the nitrate standard.
def trend : TrendCase := ⟨true, true, true⟩
#guard trend.mustReverse nitrateStd 40000000000 defaultStartBp
#guard !trend.mustReverse nitrateStd 35000000000 defaultStartBp
#guard !(TrendCase.mustReverse ⟨false, true, true⟩ nitrateStd 40000000000 defaultStartBp)

-- Annex IV Part A point 2(d): below the quantification limit, half the highest limit.
def series : List Measurement := [⟨0, true, 20000⟩, ⟨30000, false, 10000⟩, ⟨0, true, 10000⟩]
#guard trendSeries false series == [10000, 30000, 10000]
#guard trendSeries true series == [0, 30000, 0]

-- Art. 6: inputs.
def exMonitored : ExemptionCase := ⟨.deMinimis, true, false, false, false⟩
def exUnmonitored : ExemptionCase := ⟨.deMinimis, false, false, false, false⟩
def exDredging : ExemptionCase := ⟨.surfaceWaterIntervention, true, true, false, false⟩
def exCost : ExemptionCase := ⟨.technicallyIncapable .disproportionateCost, true, false, false, false⟩
#guard exMonitored.available && exMonitored.inventoryRequired
#guard !exUnmonitored.available
#guard !exDredging.available
#guard exCost.available
#guard !(ExemptionCase.available ⟨.deMinimis, true, false, false, true⟩)
#guard !(InputCase.consistent ⟨.hazardous, false, none⟩)
#guard InputCase.consistent ⟨.hazardous, false, some exMonitored⟩
#guard InputCase.consistent ⟨.nonHazardousAtRisk, false, none⟩
#guard !(InputCase.consistent ⟨.nonHazardousAtRisk, true, none⟩)
#guard InputCase.consistent ⟨.other, true, none⟩

-- Art. 6a: watch list.
#guard watchListValid [1, 2, 3, 4, 5]
#guard !watchListValid [1, 2, 3, 4, 5, 6]
-- 100 000 km2: 2 + round(2,22) = 4; 112 500 km2: 2 + round(2,5) = 5; 10 000 km2: 2.
#guard minStations 100000 == 4
#guard minStations 112500 == 5
#guard minStations 10000 == 2
#guard minStations 0 == 2
#guard echaWatchListReport 0 == ⟨2028, 2, 1⟩
#guard watchListDeadline 0 == ⟨2028, 6, 1⟩
#guard watchListDeadline 1 == ⟨2031, 6, 1⟩
-- First list established on 1 June 2028: monitoring starts by 1 December 2028 (a Friday).
#guard monitoringStartDeadline [] ⟨2028, 6, 1⟩ == ⟨2028, 12, 1⟩
#guard mayKeepOnWatchList false 3 true false
#guard !mayKeepOnWatchList true 1 true false
#guard mayKeepOnWatchList true 1 true true
#guard mayKeepOnWatchList true 0 true false
#guard frequencyOk 1 && !frequencyOk 0

-- Arts. 4(2a), 7 and 8.
#guard metaboliteListDeadline == ⟨2028, 5, 11⟩
#guard metaboliteUpdateInTime ⟨2028, 5, 11⟩ ⟨2034, 5, 11⟩
#guard !metaboliteUpdateInTime ⟨2028, 5, 11⟩ ⟨2034, 5, 12⟩
#guard transitionalAuthorisation ⟨2010, 6, 1⟩
#guard !transitionalAuthorisation ⟨2014, 1, 1⟩
#guard reviewDeadline 0 == ⟨2032, 5, 11⟩
#guard reviewDeadline 1 == ⟨2038, 5, 11⟩
#guard echaReviewReport 0 == ⟨2030, 5, 11⟩

-- Art. 8a.
#guard delegationEnd 0 == ⟨2032, 5, 10⟩
#guard delegationEnd 1 == ⟨2038, 5, 10⟩
#guard delegationReportInTime 0 ⟨2031, 8, 10⟩
#guard !delegationReportInTime 0 ⟨2031, 8, 11⟩
#guard delegationExtended 0 none
#guard !delegationExtended 0 (some ⟨2032, 1, 15⟩)
#guard delegationExtended 0 (some ⟨2032, 3, 1⟩)
#guard revocationEffective ⟨2029, 3, 3⟩ none == ⟨2029, 3, 4⟩
#guard revocationEffective ⟨2029, 3, 3⟩ (some ⟨2029, 6, 1⟩) == ⟨2029, 6, 1⟩
-- Notified on 15 January 2030: two months end on Friday 15 March 2030, four on 15 May 2030.
#guard objectionPeriodEnd [] ⟨2030, 1, 15⟩ false == ⟨2030, 3, 15⟩
#guard objectionPeriodEnd [] ⟨2030, 1, 15⟩ true == ⟨2030, 5, 15⟩
#guard delegatedActEntersIntoForce false false
#guard !delegatedActEntersIntoForce true false

-- Art. 9(2).
#guard mayAdoptImplementingAct .positive
#guard !mayAdoptImplementingAct .noOpinion

-- Art. 2(6): baseline from 2007 and 2008 only.
def baseline : List (Date × Nat) := [(⟨2006, 5, 1⟩, 90), (⟨2007, 5, 1⟩, 10), (⟨2008, 5, 1⟩, 20)]
#guard baselineSamples baseline == [10, 20]
#guard baselineAbove baseline 14
#guard !baselineAbove baseline 15

end EuLaw.Environment.Groundwater
