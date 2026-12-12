import EuLawLean.Economy.UkraineMFAPlus

/-!
# Macro-financial assistance + to Ukraine (Regulation (EU) 2022/2463): tests

Worked cases for `UkraineMFAPlus.lean`, checked against the original text 32022R2463. Amounts
in euro cents. The GNI weights, guarantee amounts, dates of the agreements and the disbursement
figures below are hypothetical.
-/

namespace EuLaw.Economy.UkraineMFAPlusTests

open EuLaw.Time EuLaw.Economy.UkraineMFAPlus

/-! ## Art. 21 and Art. 4: dates -/

-- Published 16 December 2022, in force the next day.
#guard inForce.key == 20221217
#guard periodStart.key == 20230101
#guard disbursementDeadline.key == 20240331

/-! ## Arts. 4(1), 5 and 6: availability and guarantees -/

-- Three Member States; A's agreement in force on 10 January 2023, B's on 1 March 2023,
-- C never signs.
def gA : Agreement := ⟨400, 720000000000, some ⟨2023, 1, 10⟩⟩
def gB : Agreement := ⟨600, 1080000000000, some ⟨2023, 3, 1⟩⟩
def gC : Agreement := ⟨100, 180000000000, none⟩
def two : List Agreement := [gA, gB]
def three : List Agreement := [gA, gB, gC]

-- Art. 5(1): EUR 18 billion of guarantees in total at most.
#guard guaranteesWithinCeiling two
#guard !guaranteesWithinCeiling three
#guard totalAmount two == loanCeiling

-- Art. 4(1), second subparagraph: progressive availability.
#guard availableOn two none ⟨2023, 1, 5⟩ == 0
#guard availableOn two none ⟨2023, 2, 1⟩ == 720000000000
#guard availableOn two none ⟨2023, 3, 1⟩ == 1800000000000
-- Never above EUR 18 billion even if more is guaranteed.
def big : Agreement := ⟨1000, 2500000000000, some ⟨2023, 1, 2⟩⟩
#guard availableOn [big] none ⟨2023, 2, 1⟩ == loanCeiling

-- Art. 4(1), third subparagraph: with a budget guarantee from 1 January 2023, full
-- availability without any agreement.
def budgetFrom : Option Date := some ⟨2023, 1, 1⟩
#guard availableOn [] budgetFrom ⟨2023, 1, 5⟩ == loanCeiling

-- Art. 4(1) with Art. 11: a release decided on 16 January 2023 and EUR 3 billion disbursed the
-- next day fit within the EUR 7.2 billion guaranteed by A.
#guard disbursementAllowed two none ⟨2023, 1, 16⟩ ⟨2023, 1, 17⟩ 0 300000000000
-- EUR 8 billion on 1 February 2023 exceeds what is guaranteed.
#guard !disbursementAllowed two none ⟨2023, 1, 16⟩ ⟨2023, 2, 1⟩ 0 800000000000
-- Decided in December 2023, disbursed on 31 March 2024: allowed; on 2 April 2024: too late.
#guard disbursementAllowed two none ⟨2023, 12, 15⟩ ⟨2024, 3, 31⟩ 1500000000000 300000000000
#guard !disbursementAllowed two none ⟨2023, 12, 15⟩ ⟨2024, 4, 2⟩ 1500000000000 300000000000
-- A release decided in 2024 is outside the period (assumption on Art. 4(1)).
#guard !disbursementAllowed two none ⟨2024, 1, 15⟩ ⟨2024, 1, 20⟩ 0 100000000
-- The total never goes above EUR 18 billion.
#guard !disbursementAllowed two none ⟨2023, 12, 15⟩ ⟨2024, 1, 10⟩ 1700000000000 200000000000

-- Art. 6(b): a call of EUR 100 million on 1 February 2023: only A's agreement is in force, so
-- the key is adjusted and A pays all of it.
#guard callShare two none ⟨2023, 2, 1⟩ 10000000000 gA 0 == 10000000000
#guard callShare two none ⟨2023, 2, 1⟩ 10000000000 gB 0 == 0
-- Once both are in force: 40 % and 60 %.
#guard callShare two none ⟨2023, 3, 2⟩ 10000000000 gA 0 == 4000000000
#guard callShare two none ⟨2023, 3, 2⟩ 10000000000 gB 0 == 6000000000
-- Art. 6(d), last sentence: A has EUR 7.19 billion already called; only EUR 10 million left.
#guard callShare two none ⟨2023, 3, 2⟩ 10000000000 gA 719000000000 == 1000000000
-- Art. 6(f): no call once the budget guarantee applies.
#guard callShare two budgetFrom ⟨2023, 3, 2⟩ 10000000000 gA 0 == 0
#guard !callable gA budgetFrom ⟨2023, 3, 2⟩
#guard callable gA none ⟨2023, 3, 2⟩
-- Art. 6(d): B fails to pay EUR 60 million; A is called for it, its key alone counting.
#guard additionalCall two none ⟨2023, 3, 2⟩ gB 6000000000 gA 4000000000 == 6000000000

-- Art. 5(7): EUR 50 million recovered, EUR 30 million of calls honoured.
#guard reimbursement 5000000000 3000000000 == 3000000000
-- Art. 5(2): a conditional guarantee is not valid.
#guard (GuaranteeTerms.valid ⟨true, true, true⟩)
#guard !(GuaranteeTerms.valid ⟨true, false, true⟩)

/-! ## Arts. 4(2), 4(3), 7 and 17: contributions and the interest rate subsidy -/

#guard mayFund .memberState .interestSubsidy
#guard mayFund .thirdParty .nonRepayable
#guard !mayFund .thirdParty .interestSubsidy
#guard assignedRevenuePoint .thirdParty == "Art. 21(2)(d) and (e)"
#guard keyBudgetYear 2024 == 2023
#guard subsidySupportYear 2027 false
#guard !subsidySupportYear 2028 false
#guard subsidySupportYear 2028 true
#guard !subsidySupportYear 2022 true
#guard !Objective.nonRepayableEligible .macroFinancialStability
#guard Objective.nonRepayableEligible .rehabilitation

-- Art. 7(1): contribution agreements of EUR 300 million (in force) and EUR 200 million (not).
def cA : Agreement := ⟨400, 30000000000, some ⟨2023, 2, 1⟩⟩
def cB : Agreement := ⟨600, 20000000000, none⟩
#guard subsidyResourcesOn [cA, cB] ⟨2023, 6, 1⟩ == 30000000000

-- Art. 17: interest EUR 30 million, administrative costs EUR 5 million, early repayment costs
-- EUR 9 million (never covered).
def costs : List (Cost × Nat) :=
  [(.interest, 3000000000), (.administrative, 500000000), (.earlyRepayment, 900000000)]
#guard unionCovers true 30000000000 costs == 3500000000
#guard unionCovers true 2000000000 costs == 2000000000
#guard unionCovers false 30000000000 costs == 0

/-! ## Arts. 8 to 15: release, suspension -/

def ok : Precondition := ⟨true, true, true⟩
def assess : ReleaseAssessment := ⟨true, ok, true, true, false⟩
def assessAll : ReleaseAssessment := ⟨true, ok, true, true, true⟩
def noRights : ReleaseAssessment := ⟨true, ⟨true, true, false⟩, true, true, true⟩

-- Maximum EUR 18 billion: first instalment of EUR 3 billion.
#guard mayRelease assess 1800000000000 0 300000000000
-- Last instalment reaching EUR 18 billion: needs all policy conditions (Art. 12(3)).
#guard !mayRelease assess 1800000000000 1500000000000 300000000000
#guard mayRelease assessAll 1800000000000 1500000000000 300000000000
-- Art. 8: no release without respect for human rights.
#guard !mayRelease noRights 1800000000000 0 300000000000
-- Art. 12(1): no release without a request.
#guard !mayRelease { assess with requestWithReport := false } 1800000000000 0 300000000000

-- Art. 11: an instalment of two tranches.
#guard (Instalment.amount ⟨[150000000000, 150000000000]⟩) == 300000000000
#guard !(Instalment.wellFormed ⟨[]⟩)

-- Art. 13.
#guard permitted true true .reduce
#guard !permitted true false .reduce
#guard !permitted false true .release
#guard permitted false false .suspend
#guard mustInformReasonsWithoutDelay false .cancel
#guard !mustInformReasonsWithoutDelay true .cancel

/-! ## Arts. 16 and 20 -/

-- Art. 16(2): a tranche disbursed on 17 January 2023 may run until 17 January 2058.
#guard maturityOk ⟨2023, 1, 17⟩ ⟨2058, 1, 17⟩
#guard !maturityOk ⟨2023, 1, 17⟩ ⟨2058, 1, 18⟩
-- Art. 16(3): no provisioning on EUR 18 billion.
#guard provisioning loanCeiling == 0
#guard !externalActionGuarantee
-- Art. 20(2): ex-post evaluation by 31 December 2025.
#guard (expostDeadline periodEnd).key == 20251231

end EuLaw.Economy.UkraineMFAPlusTests
