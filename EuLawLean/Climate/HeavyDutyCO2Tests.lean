import EuLawLean.Climate.HeavyDutyCO2

/-!
# Tests for Regulation (EU) 2019/1242 (CO2 standards for new heavy-duty vehicles)

The reference emissions, weights and fleets used here are hypothetical round figures, not values
published by the Commission. Emissions are in mg CO2/tkm, factors in basis points, money in cents.
-/

namespace EuLaw.Climate.HeavyDutyCO2.Tests

open EuLaw.Time
open EuLaw.Climate.HeavyDutyCO2

-- Art. 2(1): scope by vehicle category
#guard isHeavyDuty .N2 false && isHeavyDuty .O3 true && isHeavyDuty .M3 false
#guard !isHeavyDuty .N1 true && !isHeavyDuty .M1 false && !isHeavyDuty .O2 false
#guard isHeavyDutyMotor .N3 false && !isHeavyDutyMotor .O4 false

-- Art. 3(3): reporting periods run from 1 July to 30 June
#guard reportingYear ⟨2025, 3, 15⟩ == 2024
#guard reportingYear ⟨2025, 9, 1⟩ == 2025

-- Art. 2(2): new vehicles; registration outside the Union less than three months earlier ignored
def recentImport : Registration := ⟨⟨2025, 8, 1⟩, some ⟨2025, 6, 1⟩, false, none⟩
def oldImport : Registration := ⟨⟨2025, 8, 1⟩, some ⟨2025, 4, 1⟩, false, none⟩
def exportOnly : Registration := ⟨⟨2025, 8, 1⟩, none, true, some ⟨2025, 8, 20⟩⟩
def domestic : Registration := ⟨⟨2026, 2, 10⟩, none, false, none⟩
#guard isNew recentImport 2025
#guard !isNew oldImport 2025
#guard !isNew exportOnly 2025
#guard isNew domestic 2025 && !isNew domestic 2026

-- Art. 3(11), (12), (25): definitions
#guard isZeroEmission true false 2500 && !isZeroEmission true false 3500
#guard !isZeroEmission true true 1500 && isZeroEmission false true 99999
#guard isLowEmission false 25000 60000 && !isLowEmission false 30000 60000
#guard !isLowEmission true 0 60000
#guard isEHC .N3 3 400 60001 && !isEHC .N3 3 400 60000 && !isEHC .N2 3 400 70000

-- Art. 3a(4), (5): exemptions from the targets
def fireTruck : Exemptions := ⟨false, false, false, true, true, false, false⟩
def fireTruckNoFlag : Exemptions := ⟨false, false, false, true, false, false, false⟩
def armyNotReported : Exemptions := ⟨false, false, false, false, false, true, true⟩
def art2_3bOptIn : Exemptions := ⟨false, true, true, false, false, false, false⟩
def offRoad : Exemptions := ⟨true, false, false, false, false, false, false⟩
#guard !subjectToTargets fireTruck && subjectToTargets fireTruckNoFlag
#guard !subjectToTargets armyNotReported && subjectToTargets art2_3bOptIn
#guard !subjectToTargets offRoad

-- Art. 3a(1): fleet-wide reductions 15 / 45 / 65 / 90 %
#guard fleetReductionPct 2024 == 0 && fleetReductionPct 2029 == 15
#guard fleetReductionPct 2030 == 45 && fleetReductionPct 2039 == 65 && fleetReductionPct 2040 == 90

-- Annex I point 4.3.1: sub-group factors (43 % and 64 %, trailers 7,5 %, semi-trailers 10 %)
#guard reductionBp .regularHeavyLorry 2025 == 1500 && reductionBp .heavyLorry 2025 == 0
#guard reductionBp .coach 2030 == 4300 && reductionBp .coach 2035 == 6400
#guard reductionBp .trailer 2030 == 750 && reductionBp .semiTrailer 2045 == 1000
#guard reductionBp .vocational 2034 == 0 && reductionBp .vocational 2035 == 6400

-- Art. 3d(1), Annex I point 4.3.2: urban buses 90 % zero-emission from 2030, 100 % from 2035
#guard zevMBp 2029 == 0 && zevMBp 2030 == 9000 && zevMBp 2034 == 9000 && zevMBp 2035 == 10000

-- Annex I points 3.2, 4.3: sub-groups and reference periods
#guard classify "4-LH" == some .regularHeavyLorry && classify "31-LF" == some .urbanBus
#guard classify "11-EHC" == some .specialAxleLorry && classify "53v" == some .vocational
#guard classify "32-DD" == some .coach && classify "611V" == some .trailer
#guard classify "124V" == some .semiTrailer && classify "999" == none
#guard referenceYear "5-RD" == 2019 && referenceYear "12" == 2021
#guard referenceYear "11-EHC" == 2025 && referenceYear "32-C2" == 2025

-- Art. 6, Annex I point 4.1: one sub-group (4-UD to 10-LH) with rCO2 = 60 g/tkm
def soloFleet : List SubGroupData := [⟨.regularHeavyLorry, 1000000, 60000⟩]
#guard specificTarget 2025 soloFleet == 51000
#guard specificTarget 2030 soloFleet == 34200
#guard specificTarget 2035 soloFleet == 21600
#guard specificTarget 2040 soloFleet == 6000
-- two sub-groups (60 % and 40 % of share x MPW) in 2030
def mixedFleet : List SubGroupData :=
  [⟨.regularHeavyLorry, 600000, 60000⟩, ⟨.heavyLorry, 400000, 80000⟩]
#guard specificTarget 2030 mixedFleet == 38760
-- urban buses: (1 - zevM) x rCO2
def busFleet : List SubGroupData := [⟨.urbanBus, 1000000, 50000⟩]
#guard specificTarget 2030 busFleet == 5000 && specificTarget 2035 busFleet == 0

-- Art. 5, Annex I point 2.3.2: ZLEV factor (1 000 N vehicles)
#guard zlev2025Ppm 30000000 0 1000 == 990000
#guard zlev2025Ppm 50000000 0 1000 == 970000
#guard zlev2025Ppm 60000000 0 1000 == 970000
-- below 0,75 % of Vin the factor is 1, whatever Vout
#guard zlev2025Ppm 5000000 30 1000 == 1000000
-- Vout capped at 3,5 % of Vtotal: y = 1 % + 3,5 % = 4,5 %
#guard zlev2025Ppm 10000000 50 1000 == 975000
#guard zlevPpm 2030 60000000 0 1000 == 1000000
#guard applyZlev 50000 990000 == 49500

-- Art. 6a(1): transfers
#guard transferAllowed true true false 0 0
#guard !transferAllowed false true false 0 0
#guard transferAllowed true false true 25 500 && !transferAllowed true false true 26 500

-- Art. 6b: small-volume exemption
#guard smallVolumeExempt ⟨50, false, false, none, false⟩
#guard !smallVolumeExempt ⟨50, false, true, none, false⟩
#guard !smallVolumeExempt ⟨50, false, false, some 150, false⟩
#guard !smallVolumeExempt ⟨50, false, false, some 80, true⟩

-- Art. 7(1), Annex I points 5.2, 5.3: credits, debts, debt limit
#guard credit 34200 30000 100 == 420000 && credit 34200 36000 100 == 0
#guard debt 36000 34200 100 == 180000 && debt 30000 34200 100 == 0
#guard debtLimit 34200 100 == 171000
#guard creditTrajectory 2027 51000 45000 == 51000 && creditTrajectory 2031 51000 45000 == 45000
#guard creditsAcquired 2019 && !creditsAcquired 2040 && !debtsAcquired 2024 && debtsAcquired 2039
#guard clearingYear 2034 && !clearingYear 2035

-- Annex I point 5.1.1: trajectory factors
#guard retBp .regularHeavyLorry 2019 2022 == 9250
#guard retBp .regularHeavyLorry 2019 2027 == 7380
#guard retBp .heavyLorry 2021 2026 == 7611
#guard retBp .heavyLorry 2025 2020 == 10000
#guard retBp .urbanBus 2025 2032 == 600
#guard retBp .coach 2025 2040 == 1000
#guard trajectory .regularHeavyLorry 2019 2027 60000 == 44280

-- Art. 8(2): excess emissions tests
#guard hasExcess 2026 180000 171000 0 0 && !hasExcess 2026 170000 171000 0 0
#guard hasExcess 2029 1 171000 0 0 && !hasExcess 2029 0 171000 0 0
#guard hasExcess 2041 0 0 35000 34200 && !hasExcess 2041 999999 0 34200 34200
#guard !hasExcess 2024 999999 0 0 0

-- Annex I point 6 (simplified reading): net debts
def history : List YearRecord := [⟨2025, 0, 100000⟩, ⟨2026, 0, 80000⟩, ⟨2027, 50000, 0⟩]
#guard netDebt history 2027 == 130000
#guard netDebt history 2030 == 0
def earlyHistory : List YearRecord := [⟨2023, 40000, 0⟩, ⟨2025, 0, 100000⟩]
#guard netDebt earlyHistory 2025 == 60000 && netDebt earlyHistory 2026 == 100000

-- Art. 8(1): premium EUR 4 250 per g CO2/tkm; 0,8 g/tkm over target for 1 000 vehicles in 2041
#guard premiumCents 1000 == 425000
#guard annualExcess 35000 34200 1000 == 800000
#guard premiumCents (annualExcess 35000 34200 1000) == 340000000

-- Art. 3e(2), (3): procurement criteria and weighting
#guard criteriaValid [.spareParts, .environmental]
#guard !criteriaValid [.spareParts] && !criteriaValid [.environmental, .environmental]
#guard criteriaValid [.environmental, .spareParts, .thirdCountryOrigin]
#guard weightingValid 15 && weightingValid 40 && !weightingValid 41 && !weightingValid 10

-- Art. 9(2): deviations below 0,1 % need not be taken into account
#guard !deviationMustCount 100000 100050 && deviationMustCount 100000 100100
#guard deviationMustCount 100000 99900

-- Art. 13f(1): EUR 30 000 per vehicle
#guard maxFineCents 10 == 30000000
#guard fineWithinCap 30000000 10 && !fineWithinCap 30000001 10

-- Arts. 11, 15, 21: dates
#guard publicationDeadline 2025 == ⟨2027, 4, 30⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2019, 8, 14⟩

end EuLaw.Climate.HeavyDutyCO2.Tests
