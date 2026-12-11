import EuLawLean.Finance.SolvencyII

/-!
# Tests for the Solvency II module (Directive 2009/138/EC as amended by Directive (EU) 2025/2)

Realistic cases: the size exclusion before and after 30 January 2027, small and non-complex
undertakings, own-fund tiers and eligibility, the 99.5 % Value-at-Risk, the MCR corridor and
floors, recovery deadlines and withdrawal of authorisation.
-/

namespace EuLaw.Finance.SolvencyII.Tests

open EuLaw.Time EuLaw.Finance.SolvencyII

/-! ## Dates -/

#guard entryIntoForce2025_2 == ⟨2025, 1, 28⟩
#guard !reviewApplies ⟨2026, 12, 11⟩
#guard !reviewApplies ⟨2027, 1, 29⟩
#guard reviewApplies ⟨2027, 1, 30⟩
#guard sizeThresholds ⟨2026, 12, 11⟩ == thresholds2021
#guard sizeThresholds ⟨2027, 6, 1⟩ == thresholds2027

/-! ## Art. 300: revision of amounts -/

-- Illustrative HICP change of 6.1 % since 31 December 2015: it reproduces every amount of
-- Notice 2021/C 423/12 from the base amounts.
#guard baseAmounts.map (revisedAmount · 610) == [eur 5400000, eur 26600000, eur 600000, eur 2700000]
#guard baseFloors.map (revisedAmount · 610) == [eur 2700000, eur 4000000, eur 3900000, eur 1300000]
-- A change of 4.9 % since the previous revision: no revision.
#guard revise (eur 5000000) (eur 5400000) 1100 490 == eur 5400000
#guard revise (eur 5000000) (eur 5400000) 1100 510 == eur 5600000

/-! ## Art. 4: exclusion due to size -/

-- A small local mutual: EUR 4 million of premiums, EUR 20 million of provisions, no group, no
-- liability business, no reinsurance.
def smallMutual : SizeFigures := ⟨eur 4000000, eur 20000000, 0, false, 0, 0⟩
#guard meetsSizeConditions (sizeThresholds ⟨2026, 12, 11⟩) smallMutual
#guard meetsSizeConditions (sizeThresholds ⟨2027, 6, 1⟩) smallMutual

-- EUR 10 million of premiums: inside Solvency II today, excluded from 30 January 2027.
def midsize : SizeFigures := ⟨eur 10000000, eur 40000000, 0, false, 0, 0⟩
#guard !meetsSizeConditions (sizeThresholds ⟨2026, 12, 11⟩) midsize
#guard meetsSizeConditions (sizeThresholds ⟨2027, 1, 30⟩) midsize
#guard exceedsAnyAmount thresholds2021 midsize
#guard !exceedsAnyAmount thresholds2027 midsize

-- The exact amounts are allowed ("does not exceed"); one cent more is not.
def atLimit : SizeFigures := ⟨eur 5400000, eur 26600000, eur 26600000, false, 0, 0⟩
#guard meetsSizeConditions thresholds2021 atLimit
def overByCent : SizeFigures := { atLimit with premium := eur 5400000 + 1 }
#guard !meetsSizeConditions thresholds2021 overByCent

-- Same small mutual but member of a group with EUR 60 million of provisions.
def inGroup : SizeFigures := { smallMutual with groupProvisions := eur 60000000 }
#guard !meetsSizeConditions thresholds2027 inGroup

-- Liability business that is not ancillary.
def liability : SizeFigures := { smallMutual with liabilityCreditSurety := true }
#guard !meetsSizeConditions thresholds2027 liability

-- Reinsurance accepted: EUR 300 000 of EUR 4 million premiums is 7.5 %: fine; EUR 500 000 is
-- 12.5 %: above 10 %.
def reinsSmall : SizeFigures := { smallMutual with reinsurancePremium := eur 300000 }
def reinsLarge : SizeFigures := { smallMutual with reinsurancePremium := eur 500000 }
#guard meetsSizeConditions thresholds2021 reinsSmall
#guard !meetsSizeConditions thresholds2021 reinsLarge

-- Art. 4(2): three consecutive years of excess bring the undertaking in from the fourth year.
#guard appliesToExcluded false false false [true, true, true]
#guard !appliesToExcluded false false false [true, true, false]
#guard !appliesToExcluded false false false [true, false, true, true]
-- Cross-border activity or a reinsurance undertaking: never excluded.
#guard appliesToExcluded false true false []
#guard appliesToExcluded true false false []

-- Art. 4(4): cessation after verification of three clear years and a clear five-year outlook.
#guard ceasesToApply true false false false [false, false, false]
#guard !ceasesToApply false false false false [false, false, false]
#guard !ceasesToApply true true false false [false, false, false]
#guard !ceasesToApply true false false false [false, true, false]
#guard !ceasesToApply true false true false [false, false, false]

-- Art. 4(3): an applicant expected to exceed an amount within five years is in scope.
#guard appliesToApplicant thresholds2021 smallMutual false false true false
#guard !appliesToApplicant thresholds2021 smallMutual false false false false
#guard appliesToApplicant thresholds2021 smallMutual false false false true

/-! ## Arts. 29a to 29e: small and non-complex undertakings -/

-- A regional non-life insurer: EUR 80 million non-life premiums, combined ratio 94 %, no
-- foreign business, motor and property only.
def regional : SNCUFigures :=
  ⟨0, eur 120000000, 0, eur 80000000, 0, 0, eur 20000000, eur 200000000, 0, 9400, eur 5000000,
    true⟩
def plainStatus : SNCUStatus := ⟨false, false, false, false, false, 0⟩
#guard profile regional == some .nonLifeOriented
#guard meetsCriteria false regional
#guard eligibleSNCU plainStatus regional regional
#guard !classifiableSNCU ⟨2026, 12, 11⟩ plainStatus regional regional
#guard classifiableSNCU ⟨2027, 2, 1⟩ plainStatus regional regional

-- Combined ratio of 102 %: not small and non-complex.
def lossMaking : SNCUFigures := { regional with combinedRatioBp := 10200 }
#guard !meetsCriteria false lossMaking
#guard !eligibleSNCU plainStatus regional lossMaking

-- Non-life premiums above EUR 100 million.
def large : SNCUFigures := { regional with nonLifePremium := eur 120000000 }
#guard !meetsCriteria false large

-- Internal model users are never small and non-complex.
def withModel : SNCUStatus := { plainStatus with internalModel := true }
#guard !eligibleSNCU withModel regional regional

-- A small life insurer: life provisions EUR 600 million, interest rate risk 3 %.
def smallLife : SNCUFigures :=
  ⟨eur 600000000, 0, eur 50000000, 0, eur 18000000, 0, eur 60000000, eur 650000000, 0, 0, 0,
    true⟩
#guard profile smallLife == some .lifeOriented
#guard meetsCriteria false smallLife
-- Interest rate risk 6 %: fails.
def rateSensitive : SNCUFigures := { smallLife with interestRateRisk := eur 36000000 }
#guard !meetsCriteria false rateSensitive

-- Foreign business EUR 25 million out of EUR 50 million: above both thresholds.
def crossBorderLife : SNCUFigures := { smallLife with foreignPremium := eur 25000000 }
#guard !foreignPremiumOk crossBorderLife
-- Captives are not tested on foreign business.
#guard meetsCriteria true crossBorderLife

-- The gap: life provisions 10 % of the total, non-life premiums 30 % of the total.
def gapCase : SNCUFigures :=
  ⟨eur 10000000, eur 90000000, eur 70000000, eur 30000000, 0, 0, 0, eur 100000000, 0, 9000, 0,
    true⟩
#guard profile gapCase == none
#guard !meetsCriteria false gapCase

-- Art. 29b: four months for notifications received in the first six months, then two.
#guard oppositionMonths ⟨2027, 2, 1⟩ == 4
#guard oppositionMonths ⟨2027, 7, 30⟩ == 4
#guard oppositionMonths ⟨2027, 7, 31⟩ == 2
#guard oppositionPeriodEnd [] ⟨2027, 9, 15⟩ == ⟨2027, 11, 15⟩
#guard classificationDate [] ⟨2027, 9, 15⟩ (some ⟨2027, 10, 1⟩) == ⟨2027, 10, 1⟩
#guard classificationDate [] ⟨2027, 9, 15⟩ none == ⟨2027, 11, 15⟩
#guard ceasesSNCU 2 false
#guard !ceasesSNCU 1 false
#guard ceasesSNCU 0 true
#guard approvalMonths ⟨2027, 3, 1⟩ == 4
#guard approvalMonths ⟨2027, 8, 1⟩ == 2

/-! ## Own funds -/

#guard classifyItem true true true == .tier1
#guard classifyItem true false true == .tier2
#guard classifyItem true true false == .tier3
#guard classifyItem false true true == .tier2
#guard specificTier .surplusFunds == .tier1
#guard specificTier .shipownersCalls == .tier2

-- SCR EUR 100 million; Tier 1 EUR 70 million, Tier 2 EUR 40 million, Tier 3 EUR 20 million.
-- Tier 3 capped just below EUR 15 million, Tier 2 and 3 together at EUR 50 million.
def funds : OwnFunds := ⟨eur 70000000, eur 30000000, eur 10000000, eur 20000000⟩
#guard eligibleTier2 funds (eur 100000000) == eur 40000000
#guard eligibleTier3 funds (eur 100000000) == eur 10000000
#guard eligibleForSCR funds (eur 100000000) == eur 120000000
#guard coversSCR funds (eur 100000000)
-- Tier 1 of EUR 45 million cannot cover an SCR of EUR 100 million, whatever the rest.
def weakTier1 : OwnFunds := ⟨eur 45000000, eur 60000000, 0, eur 20000000⟩
#guard eligibleForSCR weakTier1 (eur 100000000) == eur 95000000
#guard !coversSCR weakTier1 (eur 100000000)
-- MCR EUR 35 million: basic Tier 2 capped at EUR 7 million, no ancillary, no Tier 3.
#guard eligibleForMCR funds (eur 35000000) == eur 77000000
#guard coversMCR funds (eur 35000000)
def thinTier1 : OwnFunds := ⟨eur 27000000, eur 30000000, 0, 0⟩
#guard !coversMCR thinTier1 (eur 35000000)

/-! ## Art. 101: Value-at-Risk -/

-- 200 equally likely scenarios with losses 0, 1, ..., 199 (EUR million): at most one scenario
-- may exceed the 99.5 % VaR, at most 30 the 85 % one.
#guard valueAtRisk scrConfidenceBp (List.range 200) == 198
#guard valueAtRisk mcrConfidenceBp (List.range 200) == 169
#guard minimumRisks.length == 6

/-! ## Art. 129: MCR -/

-- SCR EUR 100 million, linear MCR EUR 30 million: inside the corridor.
#guard mcr (.nonLife false) (eur 100000000) (eur 30000000) == eur 30000000
-- Linear MCR EUR 20 million: raised to 25 % (EUR 25 million).
#guard mcr (.nonLife false) (eur 100000000) (eur 20000000) == eur 25000000
-- Linear MCR EUR 60 million: capped at 45 % (EUR 45 million).
#guard mcr .life (eur 100000000) (eur 60000000) == eur 45000000
-- Small life insurer, SCR EUR 6 million: the floor of EUR 4 million exceeds the cap.
#guard mcr .life (eur 6000000) (eur 1000000) == eur 4000000
#guard !corridorBinds (.nonLife false) (eur 100000000) (eur 30000000)
#guard corridorBinds .life (eur 100000000) (eur 60000000)
#guard !corridorBinds .life (eur 6000000) (eur 1000000)
#guard absoluteFloor (.nonLife true) == eur 4000000
#guard absoluteFloor .captiveReinsurance == eur 1300000
#guard absoluteFloor (.composite false) == eur 6700000

/-! ## Arts. 138 and 139: deadlines -/

-- Duty to inform: breach, or expected breach within three months.
#guard mustInform true none
#guard mustInform false (some 2)
#guard !mustInform false (some 5)
#guard exceptionalSituation true [.lowRates]
#guard !exceptionalSituation true []
#guard !extensionKept [true, false]
-- Breach observed on Tuesday 2 March 2027.
#guard mcrSchemeDeadline [] ⟨2027, 3, 2⟩ == ⟨2027, 4, 2⟩
#guard scrRecoveryPlanDeadline [] ⟨2027, 3, 2⟩ == ⟨2027, 5, 3⟩
#guard mcrComplianceDeadline [] ⟨2027, 3, 2⟩ == ⟨2027, 6, 2⟩
#guard scrComplianceDeadline [] ⟨2027, 3, 2⟩ ⟨false, 0⟩ == ⟨2027, 9, 2⟩
#guard scrComplianceDeadline [] ⟨2027, 3, 2⟩ ⟨true, 0⟩ == ⟨2027, 12, 2⟩
#guard scrRecoveryMonths ⟨true, 84⟩ == 93
#guard scrRecoveryMonths ⟨true, 120⟩ == 93
-- With Good Friday 26 March 2027 and Easter Monday 29 March 2027 as holidays, a breach on
-- 26 February 2027: the one-month period ends on 26 March and moves to Tuesday 30 March.
#guard mcrSchemeDeadline [⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩] ⟨2027, 2, 26⟩ == ⟨2027, 3, 30⟩
-- Art. 139: risk of a breach triggers a finance scheme only from 30 January 2027.
#guard !mcrSchemeRequired ⟨2026, 12, 11⟩ false true
#guard mcrSchemeRequired ⟨2027, 2, 1⟩ false true
#guard mcrAssetDuty ⟨2026, 12, 11⟩ true false == .may
#guard mcrAssetDuty ⟨2027, 5, 1⟩ true false == .mustConsider
#guard mcrAssetDuty ⟨2027, 5, 1⟩ true true == .none

/-! ## Art. 144: withdrawal -/

def dormant : WithdrawalFacts := ⟨14, false, 0, false, false, false, false, false, false⟩
#guard mayWithdraw dormant
#guard !mustWithdraw dormant
def lapsed : WithdrawalFacts := { dormant with lapseByLaw := true }
#guard !mayWithdraw lapsed
def failedScheme : WithdrawalFacts :=
  ⟨0, false, 0, false, false, false, true, false, true⟩
#guard mustWithdraw failedScheme
#guard withdrawalLawful failedScheme
#guard supervisedAfterWithdrawal ⟨2027, 3, 1⟩ false
#guard !supervisedAfterWithdrawal ⟨2026, 12, 11⟩ false

end EuLaw.Finance.SolvencyII.Tests
