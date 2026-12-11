import EuLawLean.Programmes.DefenceFund

/-!
# European Defence Fund: tests

Worked cases for `DefenceFund.lean` (Regulation (EU) 2021/697, consolidated version
02021R0697-20251223, with Regulation 2026/2382 applied). Amounts are in euro cents, rates in
basis points; the companies are illustrative.
-/

namespace EuLaw.Programmes.DefenceFund.Tests

open EuLaw.Time EuLaw.Programmes.DefenceFund

/-! ## Versions and period (Arts. 1, 35 to 37) -/

#guard versionAt ⟨2021, 6, 1⟩ == .original
#guard versionAt ⟨2024, 2, 29⟩ == .original
#guard versionAt ⟨2024, 3, 1⟩ == .step2024
#guard versionAt ⟨2025, 12, 22⟩ == .step2024
#guard versionAt ⟨2025, 12, 23⟩ == .ukraine2025
#guard versionAt ⟨2026, 11, 22⟩ == .ukraine2025
#guard versionAt ⟨2026, 12, 11⟩ == .readiness2026
#guard inPeriod ⟨2021, 1, 1⟩ && inPeriod ⟨2027, 12, 31⟩ && !inPeriod ⟨2028, 1, 1⟩
#guard edidpRepealed ⟨2021, 1, 1⟩ && !edidpRepealed ⟨2020, 12, 31⟩
#guard regimeOf true == .edidpOrPadr && regimeOf false == .fund
-- Art. 36(3): a 2029 appropriation only if needed for actions not completed.
#guard appropriationAllowed 2029 true && !appropriationAllowed 2029 false

/-! ## Budget (Art. 4) -/

-- The envelope in force today: EUR 9 453 million; it was EUR 7 953 million before STEP.
#guard envelope (versionAt ⟨2026, 12, 11⟩) == 945300000000
#guard envelope (versionAt ⟨2023, 1, 1⟩) == 795300000000
#guard researchAmount .original == 265100000000 && developmentAmount .original == 530200000000
-- EUR 500 million for disruptive technologies is within 4 % to 8 %; EUR 800 million is not.
#guard disruptiveOk .readiness2026 50000000000
#guard !disruptiveOk .readiness2026 80000000000
-- EUR 350 million met the 4 % floor before STEP (318,12 million) but not after (378,12).
#guard disruptiveOk .original 35000000000 && !disruptiveOk .step2024 35000000000
-- Art. 4(2): moving 20 % of the research line (EUR 630,2 million) to development is the maximum.
#guard reallocationOk .readiness2026 .research 63020000000
#guard !reallocationOk .readiness2026 .research 63020000001
#guard reallocated .readiness2026 .research 63020000000 == (252080000000, 693220000000)
#guard stepEarmark .original == 0 && stepEarmark .ukraine2025 == 150000000000
#guard annualInstalmentsProvided .readiness2026 && !annualInstalmentsProvided .ukraine2025

/-! ## Eligible entities (Arts. 2, 5, 9) -/

def frA : Entity where
  name := "Avions FR"
  established := .memberState .france
  executiveManagement := .memberState .france
  controlGroup := 1
def frB : Entity where
  name := "Optique FR"
  established := .memberState .france
  executiveManagement := .memberState .france
  controlGroup := 8
def deB : Entity where
  name := "Werke DE"
  established := .memberState .germany
  executiveManagement := .memberState .germany
  controlGroup := 2
def itC : Entity where
  name := "Sistemi IT"
  established := .memberState .italy
  executiveManagement := .memberState .italy
  controlGroup := 3
-- A German subsidiary of Avions FR.
def deSub : Entity where
  name := "Avions DE GmbH"
  established := .memberState .germany
  executiveManagement := .memberState .germany
  controlGroup := 1
-- An Italian subsidiary of Avions FR.
def itSub : Entity where
  name := "Avions IT Srl"
  established := .memberState .italy
  executiveManagement := .memberState .italy
  controlGroup := 1
def noE : Entity where
  name := "Norsk Forsvar AS"
  established := .third .norway
  executiveManagement := .third .norway
  controlGroup := 4
def uaS : Entity where
  name := "Kyiv Drones"
  established := .third .ukraine
  executiveManagement := .third .ukraine
  controlGroup := 5
def chE : Entity where
  name := "Swiss Optics AG"
  established := .third .switzerland
  executiveManagement := .third .switzerland
  controlGroup := 9
-- Established in the Netherlands, controlled from a non-associated third country.
def nlUs : Entity where
  name := "NL Radar BV"
  established := .memberState .netherlands
  executiveManagement := .memberState .netherlands
  controlledByNonAssociated := true
  controlGroup := 6
def nlUsG : Entity := { nlUs with guaranteesApproved := true }
-- Established in the Netherlands, executive management in a non-associated third country.
def nlMgmt : Entity where
  name := "NL Sensors BV"
  established := .memberState .netherlands
  executiveManagement := .third (.other "US")
  controlGroup := 7

#guard eligible .original frA && eligible .original noE
-- Ukraine is associated from 23 December 2025 only (Art. 5 as replaced by 2025/2653).
#guard !eligible .step2024 uaS && eligible .ukraine2025 uaS
-- Switzerland is in EFTA but not in the EEA.
#guard !eligible .readiness2026 chE
-- Art. 9(4): control from outside needs approved guarantees.
#guard !eligible .readiness2026 nlUs && eligible .readiness2026 nlUsG
-- Art. 2(24): management outside makes it a non-associated third-country entity.
#guard !eligible .readiness2026 nlMgmt && nlMgmt.nonAssociated .readiness2026
-- Art. 9(8): a second-tier subcontractor with 10 % of the costs is involved; with 9,9 % not.
#guard subcontractorInvolved false 100 1000 false && !subcontractorInvolved false 99 1000 false
-- Art. 9(6) as replaced by 2026/2382: Ukraine testing costs from 1 January 2025.
#guard costEligible ⟨2026, 12, 11⟩ ⟨2025, 3, 1⟩ .ukraineTesting true
#guard !costEligible ⟨2026, 12, 11⟩ ⟨2024, 12, 31⟩ .ukraineTesting true
#guard !costEligible ⟨2026, 11, 1⟩ ⟨2025, 3, 1⟩ .ukraineTesting true
#guard !costEligible ⟨2026, 12, 11⟩ ⟨2025, 3, 1⟩ .cooperationOutside true

/-! ## Consortium (Art. 10(4), (5)) -/

#guard consortiumOk .readiness2026 false [.design] [frA, deB, itC]
-- Three countries, but Avions FR and its German subsidiary are not independent: only two
-- independent entities, which would satisfy a "two" reading but not Art. 10(4).
#guard !consortiumOk .readiness2026 false [.design] [frA, deSub, itC]
-- Three independent entities in only two countries, plus an Italian subsidiary for the third
-- country: lawful.
#guard consortiumOk .readiness2026 false [.design] [frA, frB, deB, itSub]
-- Three independent entities all in France: no.
def frC : Entity := { frB with name := "Naval FR", controlGroup := 10 }
#guard !consortiumOk .readiness2026 false [.design] [frA, frB, frC]
-- Norway counts as a country; Ukraine only since 2025/2653.
#guard consortiumOk .original false [.prototype] [frA, deB, noE]
#guard !consortiumOk .step2024 false [.prototype] [frA, deB, uaS]
#guard consortiumOk .ukraine2025 false [.prototype] [frA, deB, uaS]
-- Art. 10(5): disruptive technologies and studies need no consortium.
#guard consortiumOk .readiness2026 true [.knowledge] [frA]
#guard consortiumOk .readiness2026 false [.studies] [frA]
#guard !consortiumOk .readiness2026 false [.studies, .design] [frA]
-- An action without any activity of Art. 10(3) gets no exemption.
#guard !consortiumOk .readiness2026 false [] [frA]
-- Art. 10(6): lethal autonomous weapons without meaningful human control are excluded, but not
-- defensive countermeasures.
#guard !notExcluded false true false false && notExcluded false true false true

/-! ## Funding rates (Art. 13, Art. 8a(3)) -/

-- A EUR 100 million PESCO prototype: 5 % domestic SMEs, 10 % cross-border SMEs, 15 % mid-caps.
def proto : Shares where
  total := 10000000000
  smeDomestic := 500000000
  smeCrossBorder := 1000000000
  midCap := 1500000000
  pesco := true
-- Raw increase 45 points (10 + 5 + 20 + 10), capped at 35: 55 %.
#guard rawBonusBp .original proto == 4500
#guard ordinaryRateBp .original .development .prototype proto == 5500
#guard ordinaryRateBp .original .development .prototype { total := 1 } == 2000
#guard ordinaryRateBp .original .research .prototype proto == 2000
-- Testing: 80 % plus 10 points for PESCO before 2026/2382; 100 % since.
#guard ordinaryRateBp .original .development .testing { total := 100, pesco := true } == 9000
#guard ordinaryRateBp .readiness2026 .research .testing { total := 100 } == 10000
-- Design and studies: up to 100 %, increases cannot exceed it.
#guard ordinaryRateBp .original .development .design proto == 10000
-- Domestic 8 %, cross-border 2 %: 5 + 4 points before, 8 + 4 points since 2026/2382.
#guard smeBonusBp .original { total := 100, smeDomestic := 8, smeCrossBorder := 2 } == 900
#guard smeBonusBp .readiness2026 { total := 100, smeDomestic := 8, smeCrossBorder := 2 } == 1200
-- Mid-caps: 14,99 % gives nothing, 15 % gives 10 points.
#guard midCapBonusBp { total := 10000, midCap := 1499 } == 0
#guard midCapBonusBp { total := 10000, midCap := 1500 } == 1000
-- One third to cross-border SMEs: 33,33 % rounded down, doubled.
#guard smeBonusBp .readiness2026 { total := 3, smeCrossBorder := 1 } == 6666
-- Art. 8a(3): transferred shared-management resources fund testing at 100 % since 2025/2653.
#guard rateBp .ukraine2025 .development .testing { total := 1 } true == 10000
#guard rateBp .step2024 .development .testing { total := 1 } true == 8000

/-! ## Financial capacity, costs, guarantee (Arts. 14 to 18) -/

#guard capacityVerified .original true 50000000 false false
-- Original: above EUR 500 000, a partner is not verified even with doubts.
#guard !capacityVerified .original false 50000000 true false
#guard capacityVerified .original false 40000000 true false
#guard !capacityVerified .original true 40000000 false false
-- 2026/2382: only the coordinator, whatever the amount; never with a State guarantee.
#guard !capacityVerified .readiness2026 false 40000000 true false
#guard capacityVerified .readiness2026 true 100 false false
#guard !capacityVerified .readiness2026 true 100000000 false true
#guard capacityCheckedOn "subsidiary" (some "parent") == "parent"
#guard capacityCheckedOn "subsidiary" none == "subsidiary"

-- EUR 1 million direct costs of which EUR 200 000 subcontracting: 25 % of EUR 800 000.
def costs : HorizonEurope.Costs := { direct := 100000000, subcontracting := 20000000 }
#guard flatIndirect costs == 20000000
#guard indirectCosts costs (some 30000000) true == 30000000
#guard indirectCosts costs (some 30000000) false == 20000000
#guard lumpSumAllowed 49 100 && !lumpSumAllowed 50 100
#guard mutualInsurance 100000000 10000000 500 == 5000000

/-! ## Development actions and results (Arts. 20, 21, 23) -/

#guard developmentEligible .prototype true 0 2 true
#guard !developmentEligible .prototype true 0 1 true
#guard !developmentEligible .design true 1 5 true
#guard !developmentEligible .knowledge false 2 2 true
#guard resultsOwner .research true == .union && resultsOwner .research false == .recipients
-- Final payment 1 December 2026: a transfer on 30 November 2029 is notified, on 2 December
-- 2029 not; before 2026/2382 every transfer was notified.
#guard developmentNotificationRequired ⟨2026, 12, 1⟩ ⟨2029, 11, 30⟩
#guard !developmentNotificationRequired ⟨2026, 12, 1⟩ ⟨2029, 12, 2⟩
#guard developmentNotificationRequired ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩

/-! ## Implementation, award and governance (Arts. 8, 8a, 12, 24, 29, 33) -/

#guard !indirectManagementAllowed .ukraine2025 true true true
#guard indirectManagementAllowed .ukraine2025 true true false
#guard indirectManagementAllowed .readiness2026 true true true
#guard transferBackAllowed .readiness2026 false true ⟨2027, 10, 1⟩
#guard !transferBackAllowed .readiness2026 false true ⟨2027, 9, 30⟩
#guard !transferBackAllowed .step2024 false true ⟨2027, 10, 1⟩
#guard cumulativeOk false && !cumulativeOk true
#guard mandatoryCriteria .readiness2026 == 2 && mandatoryCriteria .original == 6
#guard developmentExtraCriteria .original .development == 2
#guard developmentExtraCriteria .readiness2026 .development == 0
#guard !criteriaSelectionOk .readiness2026 [] && criteriaSelectionOk .readiness2026 [.threatExposure]
#guard workProgrammeOk .readiness2026 3 && !workProgrammeOk .ukraine2025 3
#guard isMidCap false 3000 && !isMidCap false 3001 && !isMidCap true 100
#guard objectionEnd ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionEnd ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩
#guard delegatedActInForce ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ false false false
#guard !delegatedActInForce ⟨2026, 1, 15⟩ ⟨2026, 3, 15⟩ false false false
#guard delegatedActInForce ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ false false true

end EuLaw.Programmes.DefenceFund.Tests
