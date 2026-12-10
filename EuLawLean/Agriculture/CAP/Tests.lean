import EuLawLean.Agriculture.CAP.DirectPayments
import EuLawLean.Agriculture.CAP.Conditionality

/-!
# Tests: CAP Strategic Plans Regulation (EU) 2021/2115, direct payments and conditionality

Concrete cases checked at build time. The national choices (rates per hectare, tranches,
maximum hectares) are illustrative, not those of a particular CAP Strategic Plan.
-/

namespace EuLaw.Agriculture.CAP.Tests

open EuLaw.Agriculture.CAP.DirectPayments EuLaw.Agriculture.CAP.Conditionality

/-! ## Art. 17: a farm of 120 ha, EUR 150 000 of BISS, EUR 30 000 of labour costs -/

-- EUR 1 250 per hectare on 120 ha (12 000 ares).
#guard bissGross 1250 12000 == 150000

def capOnly : Scheme := { capping := true, degressivity := none, deductLabour := false }
def capLabour : Scheme := { capping := true, degressivity := none, deductLabour := true }
/-- Art. 17(2): 85 % on the amount above EUR 60 000. -/
def deg85 : Degressivity := { bounded := [], above := 85 }
/-- Tranches: 25 % from 60 000 to 75 000, 50 % from 75 000 to 90 000, 85 % above. -/
def tranches : Degressivity := { bounded := [(75000, 25), (90000, 50)], above := 85 }

-- Capping alone: EUR 100 000.
#guard capOnly.payment 150000 30000 == 100000
-- Capping after subtracting labour costs: the reduction is computed on 120 000 (20 000) and
-- taken off the full BISS: EUR 130 000.
#guard capLabour.reduction 150000 30000 == 20000
#guard capLabour.payment 150000 30000 == 130000
-- Degressivity 85 % above 60 000 with capping, no labour deduction: 60 000 + 15 % of 40 000.
#guard ({ capOnly with degressivity := some deg85 } : Scheme).payment 150000 30000 == 66000
-- With the labour deduction: 30 000 + 60 000 + 15 % of 40 000.
#guard ({ capLabour with degressivity := some deg85 } : Scheme).payment 150000 30000 == 96000
-- Three tranches, no capping, no labour deduction:
-- 60 000 + 75 % of 15 000 + 50 % of 15 000 + 15 % of 60 000 = 87 750.
#guard ({ capping := false, degressivity := some tranches, deductLabour := false } : Scheme).payment
  150000 30000 == 87750
-- With the labour deduction (base 120 000): 30 000 + 60 000 + 11 250 + 7 500 + 15 % of 30 000.
#guard ({ capping := false, degressivity := some tranches, deductLabour := true } : Scheme).payment
  150000 30000 == 113250
-- With capping as well (base capped at 100 000): 30 000 + 60 000 + 11 250 + 7 500 + 1 500.
#guard ({ capping := true, degressivity := some tranches, deductLabour := true } : Scheme).payment
  150000 30000 == 110250
-- Below EUR 60 000 nothing is reduced.
#guard ({ capOnly with degressivity := some tranches } : Scheme).payment 55000 0 == 55000
-- Labour costs above the BISS: the whole BISS is kept.
#guard ({ capLabour with degressivity := some deg85 } : Scheme).payment 150000 200000 == 150000

-- Art. 17(2): lawful and unlawful degressivity schemes.
#guard deg85.lawful && tranches.lawful
#guard !({ bounded := [], above := 90 } : Degressivity).lawful
#guard !({ bounded := [(75000, 50)], above := 25 } : Degressivity).lawful
#guard !({ bounded := [(50000, 10)], above := 20 } : Degressivity).lawful

/-! ## Art. 4 and Art. 18 -/

#guard activeFarmerThresholdLawful 5000 && !activeFarmerThresholdLawful 5001
#guard activeByThreshold 5000 4200 && !activeByThreshold 5000 6000
#guard youngFarmerAgeLimitLawful 40 && !youngFarmerAgeLimitLawful 41 &&
  !youngFarmerAgeLimitLawful 34
-- Minimum area of 1 ha: a holding of 0.8 ha gets no direct payments, unless it receives
-- animal-related support and reaches the minimum amount.
#guard !meetsMinimum (.area 100) 80 300
#guard meetsMinimum (.area 100) 80 300 (animalOnly := true) (animalMinAmount := 200)

/-! ## Art. 28: small farmers -/

#guard smallFarmerPaymentLawful 2026 2500 && smallFarmerPaymentLawful 2026 3000
#guard !smallFarmerPaymentLawful 2026 3001
#guard !smallFarmerPaymentLawful 2025 2500 && smallFarmerPaymentLawful 2025 1250
-- Art. 28(4): EUR 1 000 below 2 ha, EUR 2 000 from 2 ha, EUR 3 000 from 5 ha.
#guard smallFarmerLumpSum [(0, 1000), (200, 2000), (500, 3000)] 350 == 2000
#guard smallFarmerLumpSum [(0, 1000), (200, 2000), (500, 3000)] 600 == 3000

/-! ## Art. 29 and Art. 98: redistributive support -/

-- EUR 150 per hectare on the first 52 ha: the 120 ha farm receives EUR 7 800.
#guard redistributivePayment 150 5200 12000 == 7800
#guard redistributivePayment 150 5200 3000 == 4500
-- National average: ceiling EUR 7 000 000 000 on 26 000 000 planned hectares (about EUR 269).
#guard redistributiveRateLawful 150 7000000000 26000000
#guard !redistributiveRateLawful 270 7000000000 26000000
#guard redistributiveReserveLawful 700000000 7000000000
#guard !redistributiveReserveLawful 699999999 7000000000

/-! ## Art. 30: young farmers -/

def yfScheme : YoungFarmerScheme := { ageLimit := 40, form := .inl (90, some 3400) }
def yf : YoungFarmer :=
  { ageAtFirstApplication := 32, firstClaimYear := 2024, newlySetUp := true, skills := true,
    entitledToBiss := true }

-- 50 ha, paid on 34 ha at EUR 90: EUR 3 060, from 2024 to 2028.
#guard youngFarmerPayment yfScheme yf 2026 5000 == 3060
#guard youngFarmerPayment yfScheme yf 2028 5000 == 3060
#guard youngFarmerPayment yfScheme yf 2029 5000 == 0
#guard youngFarmerPayment yfScheme yf 2023 5000 == 0
#guard youngFarmerPayment yfScheme { yf with ageAtFirstApplication := 41 } 2026 5000 == 0
#guard youngFarmerPayment yfScheme { yf with newlySetUp := false } 2026 5000 == 0
#guard youngFarmerPayment { yfScheme with form := .inr 4000 } yf 2026 5000 == 4000
-- An age limit of 45 is unlawful, so nobody qualifies under it.
#guard youngFarmerPayment { yfScheme with ageLimit := 45 } yf 2026 5000 == 0

/-! ## Conditionality: the 120 ha farm, EUR 150 000 of payments -/

def farm : Beneficiary := { eligibleAres := 12000, agriculturalAres := 12000 }
def gaec4 : Finding := { req := .gaec 4 }

#guard (Requirement.gaec 4).listed && (Requirement.smr 11).listed && !(Requirement.gaec 10).listed
#guard !exemptFromPenalties farm 2026
-- Negligence: as a general rule 3 %.
#guard penalty farm 2026 150000 [gaec4] == 4500
-- Decreased to 1 % (DR Art. 9(1)).
#guard penalty farm 2026 150000 [{ gaec4 with chosenRate := some 10 }] == 1500
-- Below 1 % is not lawful; with the area monitoring system, 0.5 % is the floor.
#guard !gaec4.rateLawful 5
#guard { gaec4 with byAreaMonitoring := true }.rateLawful 5
#guard penalty farm 2026 150000 [{ gaec4 with byAreaMonitoring := true, chosenRate := some 2 }]
  == 750
-- Grave: above 3 %, up to 10 %.
#guard penalty farm 2026 150000 [{ gaec4 with gravity := .grave, chosenRate := some 100 }]
  == 15000
#guard penalty farm 2026 150000 [{ gaec4 with gravity := .grave, chosenRate := some 120 }]
  == 15000
-- First reoccurrence: 10 %; second reoccurrence: intentional, at least 15 %.
#guard penalty farm 2026 150000 [{ gaec4 with priorFindings := 1 }] == 15000
#guard penalty farm 2026 150000 [{ gaec4 with priorFindings := 2 }] == 22500
-- Intentional: 15 %, up to 100 %.
#guard penalty farm 2026 150000 [{ gaec4 with intentional := true }] == 22500
#guard penalty farm 2026 150000 [{ gaec4 with intentional := true, chosenRate := some 500 }]
  == 75000
-- Insignificant consequences, force majeure: no penalty.
#guard penalty farm 2026 150000 [{ gaec4 with gravity := .insignificant }] == 0
#guard penalty farm 2026 150000 [{ gaec4 with excused := true }] == 0
-- Two negligent findings (GAEC 4 and SMR 2): 3 % + 3 %, capped at 5 %.
#guard penalty farm 2026 150000 [gaec4, { req := .smr 2 }] == 7500
-- One of them grave at 10 %: 13 %, capped at 10 %.
#guard penalty farm 2026 150000 [{ gaec4 with gravity := .grave, chosenRate := some 100 },
  { req := .smr 2 }] == 15000
-- A negligent and an intentional finding: 3 % + 15 %.
#guard penalty farm 2026 150000 [gaec4, { req := .smr 7, intentional := true }] == 27000

/-! ## Conditionality exemptions -/

def small8 : Beneficiary := { eligibleAres := 800, agriculturalAres := 800 }
def landManager8 : Beneficiary := { small8 with isFarmer := false }
def farm25 : Beneficiary := { eligibleAres := 2500, agriculturalAres := 2500 }

-- 8 ha: penalised in claim year 2023, exempt from 2024 (Regulation 2024/1468).
#guard penalty small8 2023 10000 [gaec4] == 300
#guard penalty small8 2024 10000 [gaec4] == 0
-- A land manager with 8 ha: exempt only from 2026 (Regulation 2025/2649).
#guard penalty landManager8 2025 10000 [gaec4] == 300
#guard penalty landManager8 2026 10000 [gaec4] == 0
-- Small farmer scheme (Art. 28), 15 ha: exempt from 2026.
#guard penalty { farm25 with smallFarmerScheme := true, eligibleAres := 1500 } 2026 3000
  [{ gaec4 with intentional := true }] == 0
-- GAEC 7 for a 25 ha farm: penalised in 2025, exempt from 2026; GAEC 4 still penalised.
#guard penalty farm25 2025 30000 [{ req := .gaec 7 }] == 900
#guard penalty farm25 2026 30000 [{ req := .gaec 7 }] == 0
#guard penalty farm25 2026 30000 [gaec4] == 900
-- Organic farm: GAEC 7 deemed complied with from the start, GAEC 4 from 2026; SMRs still apply.
#guard penalty { farm with organic := true } 2025 150000 [{ req := .gaec 7 }] == 0
#guard penalty { farm with organic := true } 2025 150000 [gaec4] == 4500
#guard penalty { farm with organic := true } 2026 150000 [gaec4] == 0
#guard penalty { farm with organic := true } 2026 150000 [{ req := .smr 2 }] == 4500
-- De minimis (Art. 84(2)(b)): 3 % of EUR 3 000 is EUR 90, not applied if the Member State so
-- decides.
#guard penalty farm25 2026 3000 [gaec4] == 90
#guard penalty farm25 2026 3000 [gaec4] (deMinimis := true) == 0

-- GAEC rules by claim year.
#guard gaec1MaxDecreasePercent 2025 == 5 && gaec1MaxDecreasePercent 2026 == 10
#guard gaec8NonProductiveShare 2023 false == some 4 && gaec8NonProductiveShare 2023 true == some 3
#guard gaec8NonProductiveShare 2024 false == none
#guard specificExemptionsAllowed (.gaec 6) && !specificExemptionsAllowed (.gaec 4)

end EuLaw.Agriculture.CAP.Tests
