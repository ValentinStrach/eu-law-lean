import EuLawLean.Programmes.BrexitAdjustmentReserve

/-! Tests for Regulation (EU) 2021/1755 on the Brexit Adjustment Reserve. -/

namespace EuLaw.Programmes.BrexitAdjustmentReserve

open EuLaw.Time

-- Art. 4 and Annex I: the amounts.
#guard maxResourcesEur == 5470435000
#guard fishFactorEur + tradeFactorEur + maritimeFactorEur == maxResourcesEur
#guard instalments.length == 3
#guard (instalments.map Prod.snd).sum == prefinancingTotalEur
#guard remainder2025Eur == 1148686000

-- Art. 4(4): the coastal ring-fence.
#guard fishTriggerEur == 10000000
#guard coastalRequired 10000000 200000000 == 0
#guard coastalRequired 10000001 200000000 == 5000000
#guard coastalRequired 50000000 100000000 == 7000000
#guard coastalDeduction 100 0 == 50
#guard coastalDeduction 100 100 == 0

-- Art. 4a: the transfer.
#guard transferDeadline == ⟨2023, 3, 1⟩
#guard !(applicationRequired true)
#guard applicationRequired false

-- Arts. 5 to 7: measures and exclusions.
#guard measureCategories.length == 8
#guard technicalAssistanceBp == 250
#guard technicalAssistance 975000 == 25000
#guard !(supportable true false)
#guard !(supportable false true)
#guard supportable false false
#guard carryOverEnd == ⟨2026, 12, 31⟩

-- Arts. 9 to 12: instalments, applications and clearance.
#guard instalment2021Days == 30
#guard instalmentDue 2022 == ⟨2022, 4, 30⟩
#guard instalmentDue 2023 == ⟨2023, 4, 30⟩
#guard applicationOnTime ⟨2024, 9, 30⟩
#guard !(applicationOnTime ⟨2024, 10, 1⟩)
#guard recoverAmount false 4321749000 == 4321749000
#guard recoverAmount true 4321749000 == 0
#guard totalAccepted 975000 == 1000000
#guard additionalDue 1000000 500000 800000 == 300000
#guard additionalDue 1000000 500000 1000000 == 500000

-- Arts. 13 to 15.
#guard designationLimit == ⟨2021, 12, 10⟩
#guard !(notDoubleFunded true)
#guard notDoubleFunded false
#guard observationMonths == 2

-- Art. 17: reporting.
#guard stocktakeLimit == ⟨2024, 6, 30⟩
#guard evaluationLimit == ⟨2027, 6, 30⟩
#guard finalReportLimit == ⟨2028, 6, 30⟩

-- Arts. 3 and 18.
#guard referenceFrom == ⟨2020, 1, 1⟩
#guard referenceEnd == ⟨2023, 12, 31⟩
#guard entryDate == ⟨2021, 10, 9⟩

end EuLaw.Programmes.BrexitAdjustmentReserve
