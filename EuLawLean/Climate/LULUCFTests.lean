import EuLawLean.Climate.LULUCF

/-!
# Tests for Regulation (EU) 2018/841 (LULUCF)

Annex figures are those of the Regulation. The Member State inventories below are illustrative
round figures (loosely based on Annex IIa for France), not reported inventory data or the
values of the Art. 4(5) implementing acts.
-/

namespace EuLaw.Climate.LULUCFTests

open EuLaw.Time
open EuLaw.Climate.LULUCF
open EuLaw.Climate.EffortSharing (MemberState addition)

-- Art. 2(1): land accounting categories.
#guard classify .cropland .forest == some .afforested
#guard classify .forest .settlement == some .deforested
#guard classify .forest .forest == some .managedForest
#guard classify .grassland .cropland == some .managedCropland
#guard classify .cropland .grassland == some .managedGrassland
#guard classify .cropland .wetland == some .managedCropland
#guard classify .grassland .settlement == some .managedGrassland
#guard classify .settlement .wetland == some .managedWetland
#guard classify .wetland .other == some .managedWetland
#guard classify .other .settlement == none

-- Art. 2(1)(f): managed wetland only if notified by 31 December 2020.
#guard inScope2125 (some ⟨2020, 12, 15⟩) .managedWetland == true
#guard inScope2125 (some ⟨2021, 1, 10⟩) .managedWetland == false
#guard inScope2125 none .managedWetland == false
#guard inScope2125 none .managedCropland == true

-- Art. 5(3), 6(2): 20 years, or 30 for justified afforestation.
#guard stillConverted 25 true true == true
#guard stillConverted 25 true false == false
#guard stillConverted 19 false false == true

-- Art. 4(2), (3) and Annex IIa.
#guard annexIIaC .FR == -6693 && annexIIaC .MT == -2 && annexIIaC .DE == -3751
#guard annexIIaD .SE == -47321 && annexIIaB .SE == -43366
#guard unionTarget == -310000000
#guard annexIIaB .BG + annexIIaC .BG == -9717 && annexIIaD .BG == -9718

-- Annex III and Annex VII.
#guard baseYear .HU == .period 1985 1987 && baseYear .RO == .year 1989
#guard maxCompensation .FR == 61500 && maxCompensation .HU == 900
#guard halfCompensation .FI == 22050000 && halfCompensation .CY == 15000

-- Art. 7: managed cropland against five times the base average.
#guard managed (-12000000) (-2000000) == -2000000
#guard managed 6000000 1000000 == 1000000

-- Art. 8(2): credit of 25 Mt, cap 12.25 Mt (3.5 % x 5 of 70 Mt), 3 Mt exempt: 15.25 Mt.
#guard forestCap 70000000 == 12250000
#guard creditAccounted 25000000 3000000 12250000 == 15250000
#guard accountForest (-25000000) 3000000 12250000 == -15250000
-- Counterexample to "more removals, larger credit": once the cap binds, 30 Mt and 25 Mt of
-- credit are accounted for identically.
#guard accountForest (-30000000) 3000000 12250000 == accountForest (-25000000) 3000000 12250000
-- Art. 8(1): a debit is not capped.
#guard accountForest 25000000 3000000 12250000 == 25000000

-- A Member State for 2021-2025 (tonnes).
def acc : Accounts2125 :=
  { afforested := -8000000, deforested := 11000000,
    cropland := -12000000, croplandBase := -2000000,
    grassland := 6000000, grasslandBase := 1000000,
    wetlandIncluded := false, wetland := 4000000, wetlandBase := 0,
    forest := -100000000, frl := -25000000,
    baseYearEmissions := 70000000, exemptRemovals := 3000000,
    disturbance := 0, background := 0, applyArt10 := false, subsequentRemovals := 0 }

#guard forestRaw acc == 25000000
#guard forestAccounted acc == 25000000
#guard mflDebit acc == 25000000
-- -8 + 11 - 2 + 1 + 25 = 27 Mt debit.
#guard netAccounted acc == 27000000

-- Art. 10: 10 Mt of disturbance emissions above a 4 Mt background, 2 Mt of later removals.
def accND : Accounts2125 :=
  { acc with
    disturbance := 14000000
    background := 4000000
    applyArt10 := true
    subsequentRemovals := 2000000 }

#guard art10Adjustment accND == -8000000
#guard netAccounted accND == 19000000

-- Art. 4(1), 12 and 13: compliance with flexibilities.
def noFlex : Flex2125 := { deletedAEAs := 0, received := 0, transferred := 0, mfl := 0, additional := 0 }
def flexUsed : Flex2125 := { noFlex with deletedAEAs := 5000000, received := 2000000, mfl := 20000000 }

#guard compliant2125 acc noFlex == false
#guard position2125 acc flexUsed == 0
#guard compliant2125 acc flexUsed == true

-- Art. 13(3): Finland's 50 % of Annex VII (22.05 Mt) caps the compensation.
def claimFI : MflClaim := { debit := 25000000, excess := 27000000, strategy := true, monitoringOk := true }
#guard mflCompensation .FI true claimFI == 22050000
#guard mflCompensation .FI false claimFI == 0
#guard mflCompensation .FI true { claimFI with monitoringOk := false } == 0
#guard mflCompensation .DK true claimFI == 50000

-- Art. 13(2)(b): Union debit or not.
#guard unionNoDebit [27000000, -40000000, 5000000] == true
#guard unionNoDebit [27000000, -20000000] == false

-- Art. 13a: Finland, limited by historic deforestation (4 Mt); other States nothing.
def finClaim : FinlandClaim :=
  { beyondMfl := 8000000, historicDeforestation := 4000000, necessary := 6000000, strategy := true }
#guard additionalCompensation .FI true finClaim == 4000000
#guard additionalCompensation .SE true finClaim == 0
#guard additionalCompensation .FI true { finClaim with historicDeforestation := 9000000 } == 5000000
#guard cancelledFinland 4000000 == 1000000

-- Art. 12(2), (3): a 10 Mt surplus, 3 Mt used under Art. 7 ESR: 7 Mt transferable.
#guard surplus (-10000000) == 10000000 && surplus 3000000 == 0
#guard transferable true (-10000000) 3000000 == 7000000
#guard transferable false (-10000000) 3000000 == 0

-- Art. 13(4): unused compensation shared pro rata.
#guard unusedShares 10000000 [8000000, 4000000] == [6666666, 3333333]
#guard unusedShares 10000000 [5000000, 4000000] == [5000000, 4000000]

-- Arts. 4(3), 4(4): a Member State for 2026-2030 (France's column C, illustrative data).
def netFR : Nat → Int
  | 2026 => -26000000 | 2027 => -27000000 | 2028 => -28000000 | 2029 => -29000000
  | 2030 => -34500000 | _ => 0

-- Limit values on the linear trajectory from -20 Mt (2022) to -34.046 Mt (2030).
def limitsFR : Nat → Int
  | 2026 => -27023000 | 2027 => -28778750 | 2028 => -30534500 | 2029 => -32290250 | _ => 0

def invFR : Inventory2630 :=
  { net := netFR, avg1618in2032 := -27353000, avg1618in2025 := -27353000,
    avg2123in2025 := -20000000, avg2123in2032 := -20500000, limits := limitsFR }

#guard trajectoryEnd .FR invFR == -34046000
#guard 8 * limitsFR 2027 == trajectory8 (-20000000) (-34046000) 5
#guard budget invFR == -38626500
#guard 4 * budget invFR == 11 * (trajectoryEnd .FR invFR - invFR.avg2123in2025)
#guard budgetUse invFR == -28000000
#guard budgetGap invFR == 10626500
#guard targetGap .FR invFR == -454000

-- Flexibilities used against the budget (Art. 4(4)); none against the 2030 target.
def flexFR : Flex2630 := { deletedAEAs := 1000000, received := 0, transferred := 0, mechanism := 2000000 }
def noFlexTarget : Flex2630 := { deletedAEAs := 0, received := 0, transferred := 0, mechanism := 0 }

#guard targetMet .FR invFR noFlexTarget == true
#guard budgetMet invFR flexFR == false
-- Art. 13c: excess 7.6265 Mt, times 1.08, added to 2030: the target is then missed.
#guard budgetExcess invFR flexFR == 7626500
#guard addition 7626500 == 8236620
#guard targetGap .FR (withBudgetPenalty invFR flexFR) == 7782620
#guard targetMet .FR (withBudgetPenalty invFR flexFR) noFlexTarget == false

-- Art. 13b(3): 30 % of the unused surplus, at most 20 Mt.
#guard includedSurplus 100000000 true == 20000000
#guard includedSurplus 50000000 true == 15000000
#guard includedSurplus 50000000 false == 0
#guard unionCondition (-305000000) 100000000 true == true
#guard unionCondition (-305000000) 100000000 false == false
-- Strict: exactly -310 Mt does not satisfy condition (c).
#guard unionCondition (-310000000) 0 false == false
#guard unionCondition (-310000001) 0 false == true

-- Art. 13b(4): 50 % of Annex VII.
def mechClaim : MechanismClaim := { gap := 30000000, necpMeasures := true, exhausted12 := true }
#guard mechanismCompensation .FI true mechClaim == 22050000
#guard mechanismCompensation .FI false mechClaim == 0
#guard mechanismCompensation .FI true { mechClaim with exhausted12 := false } == 0

-- Art. 13b(6), (7): 50 Mt Union cap, pro rata.
def cc1 : ClimateClaim :=
  { exhausted := true, climateEvidence := true, organicSoilsEvidence := false,
    necpMeasures := true, demand := 40000000 }
def cc2 : ClimateClaim := { cc1 with climateEvidence := false, organicSoilsEvidence := true, demand := 20000000 }
def cc3 : ClimateClaim := { cc1 with climateEvidence := false }
#guard cc3.eligible == false
#guard climateShares 80000000 [cc1, cc2, cc3] == [33333333, 16666666, 0]
#guard climateShares 30000000 [cc1] == [30000000]

-- Dates.
#guard complianceReportDue .p2021to2025 == ⟨2027, 3, 15⟩
#guard complianceReportDue .p2026to2030 == ⟨2032, 3, 15⟩
#guard commissionReportYear .p2026to2030 == 2032
#guard unionReportFigure (-1500000000) (-280000000) == -100000000
#guard inForce == ⟨2018, 7, 9⟩
#guard delegationEnd == ⟨2023, 7, 9⟩
#guard objectionMonths true == 4
-- Art. 13d: plan within three months of a finding on Wednesday 20 October 2027.
#guard planDue [] ⟨2027, 10, 20⟩ == ⟨2028, 1, 20⟩
#guard opinionDue [] ⟨2028, 1, 20⟩ == ⟨2028, 5, 22⟩

end EuLaw.Climate.LULUCFTests
