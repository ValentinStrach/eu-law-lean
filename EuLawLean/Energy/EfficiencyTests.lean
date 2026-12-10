import EuLawLean.Energy.Efficiency

/-!
# Energy efficiency and buildings: tests

Stylised Member States, enterprises and buildings (not real data). Baselines are in ktoe,
enterprise consumption in GJ, building indicators in kWh/(m2.y).
-/

namespace EuLaw.Energy.EfficiencyTests

open EuLaw.Time EuLaw.Energy.Efficiency EuLaw.Energy.Buildings

/-! ## EED Art. 4 and Annex I -/

#guard meetsUnionFinalTarget 763000
#guard !meetsUnionFinalTarget 763001
-- Early action above average is capped at 100 %, the others at 150 %.
#guard nationalTargetBp 200 200 200 200 == 1608
#guard nationalTargetBp 0 0 0 0 == 585
-- A wealthy, energy-intensive State with high potential: (100 + 140 + 120 + 130) / 4 = 122,5 %.
#guard nationalTargetBp 100 140 120 130 == 1433
-- Baseline 20 000 ktoe, Target 14,33 %, C_EU = 1: contribution 17 134 ktoe.
#guard formulaContribution 20000 1433 1000 == 17134
#guard withinTolerance (17134 * 1025 / 1000) 17134
#guard !withinTolerance 17600 17134
#guard commissionMayCorrect 17600 17134
#guard !commissionMayCorrect 17000 17134

/-! ## EED Art. 5 -/

-- 2021 baseline 1 000 GWh: ceiling 981 in 2022, 829 in 2030 (17,1 % less).
#guard linearCeiling 1000 2022 == 981
#guard linearCeiling 1000 2030 == 829
#guard !publicTargetBinding ⟨2027, 10, 11⟩
#guard publicTargetBinding ⟨2027, 10, 12⟩
#guard smallUnitExcluded 40000 2026
#guard !smallUnitExcluded 40000 2027
#guard smallUnitExcluded 4000 2029
#guard !smallUnitExcluded 4000 2030

/-! ## EED Art. 6 -/

def stock : List PublicBuilding :=
  [⟨1200, true, true, false⟩, ⟨800, true, true, false⟩, ⟨240, true, true, false⟩,
   ⟨5000, true, true, true⟩, ⟨3000, false, true, false⟩]

#guard baseArea stock == 2000
#guard meetsRenovationRate 2000 60
#guard !meetsRenovationRate 2000 59
#guard mayBankSurplus 2025 2028
#guard !mayBankSurplus 2025 2029
#guard mayBankSurplus 2027 2029

/-! ## EED Art. 8 -/

#guard savingsRate false 2021 == 80
#guard savingsRate false 2025 == 130
#guard savingsRate false 2026 == 150
#guard savingsRate false 2030 == 190
#guard savingsRate false 2035 == 190
#guard savingsRate true 2022 == 24
#guard savingsRate true 2029 == 45
-- Baseline 10 000 ktoe (average 2016-2018): 6 340 ktoe cumulative savings over 2021-2030.
#guard required2021to2030 false 10000 == 6340
#guard required2021to2030 true 2000 == 381
#guard optionsWithinCap false 1000 350
#guard !optionsWithinCap false 1000 351
#guard optionsWithinCap true 1000 250
#guard !optionsWithinCap true 1000 251
-- Shortfall of 500 added; surplus of 500 gives 50 off.
#guard nextRequirement 6340 5840 7000 == 7500
#guard nextRequirement 6340 6840 7000 == 6950
#guard povertyShare (some 80) 0 0 0 0 == 80
#guard povertyShare none 70 50 90 170 == 95
#guard periodEnd 2035 == 2040
#guard mayCountIn 2032 2035
#guard !mayCountIn 2032 2036

/-! ## EED Art. 11 -/

def bigPlant : Enterprise := ⟨(90000, 88000, 86000), false, false, false⟩
def midFirm : Enterprise := ⟨(12000, 9000, 11000), false, false, false⟩
def smallFirm : Enterprise := ⟨(10000, 10000, 10000), false, false, false⟩
def certifiedEnv : Enterprise := ⟨(90000, 88000, 86000), false, false, true⟩

#guard emsRequired bigPlant && auditRequired bigPlant
#guard !emsRequired midFirm && auditRequired midFirm
-- Exactly 10 TJ on average is not "higher than 10 TJ".
#guard !auditRequired smallFirm
#guard !emsRequired certifiedEnv && !auditRequired certifiedEnv
#guard nextAuditDue firstAuditDeadline == ⟨2030, 10, 11⟩
#guard firstAuditDeadline < emsDeadline

/-! ## EED Art. 12 and dates -/

#guard dataCentreReports 500 false
#guard !dataCentreReports 499 false
#guard !dataCentreReports 2000 true
#guard dataCentreReportDate 2027 == some ⟨2027, 5, 15⟩
#guard dataCentreReportDate 2023 == none
#guard Efficiency.transpositionDeadline.weekday == .saturday

/-! ## EPBD Art. 7 -/

#guard zebRequired true 2028 2027 false
#guard !zebRequired true 2028 2027 true
#guard !zebRequired false 2029 2029 false
#guard zebRequired false 2030 2030 true
#guard gwpRequired 1500 2028
#guard !gwpRequired 900 2029
#guard gwpRequired 100 2030

/-! ## EPBD Art. 9 -/

-- A non-residential stock of 25 buildings with indicators 100, 110, ..., 340.
def nrStock : List Nat := (List.range 25).map (100 + 10 * ·)

-- 4 of 25 (16 %) above 300; 6 of 25 (24 %) above 280, 7 (28 %) above 270.
#guard validThreshold nrStock 16 300
#guard !validThreshold nrStock 16 290
#guard shareAbovePct nrStock 300 == 16
#guard validThreshold nrStock 26 280
#guard !validThreshold nrStock 26 270
#guard nrCompliant 300 280 310 2029
#guard !nrCompliant 300 280 310 2030
#guard nrCompliant 300 280 290 2032
#guard !nrCompliant 300 280 290 2033
-- Residential: 2020 average 200 kWh/(m2.y).
#guard meetsMilestone 200 168 2030 20
#guard !meetsMilestone 200 169 2030 20
#guard meetsMilestone 200 158 2035 21
#guard !meetsMilestone 200 160 2035 21
#guard worstPerformingShareOk 40 22
#guard !worstPerformingShareOk 40 21
#guard mepsExemptable none none (some 45)
#guard !mepsExemptable (some 3) (some 6) (some 50)

/-! ## EPBD Art. 10 -/

#guard solarDeadlineYear .newPublicOrNonResidential 300 == some 2026
#guard solarDeadlineYear .newPublicOrNonResidential 250 == none
#guard solarDeadlineYear .existingPublic 2500 == some 2027
#guard solarDeadlineYear .existingPublic 1000 == some 2028
#guard solarDeadlineYear .existingPublic 400 == some 2030
#guard solarDeadlineYear .existingPublic 250 == none
#guard solarDeadlineYear .existingNonResidentialRenovated 600 == some 2027
#guard solarDeadlineYear .newResidential 80 == some 2029

/-! ## EPBD Arts. 11, 14, 17, 19, 23 -/

#guard zebThresholdOk 90 100
#guard !zebThresholdOk 91 100
#guard aPlusEligible 72 90 80 70
#guard !aPlusEligible 73 90 80 70
#guard nonResidentialNewOrRenovated 5 false == (0, 0)
#guard nonResidentialNewOrRenovated 12 false == (2, 6)
#guard nonResidentialNewOrRenovated 12 true == (6, 6)
#guard nonResidentialNewOrRenovated 13 false == (2, 7)
#guard existingNonResidentialPoints 20 == 0
#guard existingNonResidentialPoints 45 == 4
#guard residential 4 3 true == (1, 2, 6)
#guard residential 3 3 true == (0, 0, 0)
#guard !fossilBoilerIncentiveAllowed 2025 false
#guard fossilBoilerIncentiveAllowed 2026 true
#guard EPCClass.belowC .d && !EPCClass.belowC .c
#guard !EPCClass.needsRecommendations .a && EPCClass.needsRecommendations .b
#guard renovationAdviceDate ⟨2026, 6, 15⟩ 10 == ⟨2031, 6, 15⟩
#guard renovationAdviceDate ⟨2026, 6, 15⟩ 3 == ⟨2029, 6, 15⟩
#guard !validityOk 11
#guard inspectionInterval 70 == none
#guard inspectionInterval 71 == some 5
#guard inspectionInterval 291 == some 3
#guard Buildings.transpositionDeadline.weekday == .friday

end EuLaw.Energy.EfficiencyTests
