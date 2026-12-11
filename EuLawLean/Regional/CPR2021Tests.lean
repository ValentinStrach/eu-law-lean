import EuLawLean.Regional.CPR2021

/-!
# Tests: Common Provisions Regulation (EU) 2021/1060

Programme facts below are illustrative (amounts in euros or in EUR million, as stated); the
figures of the Regulation (Arts. 90, 105, 109, 110, 112) are checked as written.
-/

namespace EuLaw.Regional.CPR2021.Tests

open EuLaw.Time EuLaw.Regional.CPR2021

/-! ## Entry into force and accounting years (Arts. 119, 2(29)) -/

#guard inForce = (⟨2021, 7, 1⟩ : Date)
#guard accountingYearOf ⟨2025, 8, 15⟩ = 2026
#guard accountingYearOf ⟨2026, 6, 30⟩ = 2026
#guard accountingYearOf ⟨2021, 9, 1⟩ = 2022
#guard (accountingYear periodStart 2022).1 = periodStart
#guard accountingYear periodStart 2027 = ((⟨2026, 7, 1⟩ : Date), (⟨2027, 6, 30⟩ : Date))

/-! ## Eligibility (Art. 63) -/

-- A programme submitted in December 2021: eligibility from 1 January 2021.
#guard eligibilityStart ⟨2021, 12, 15⟩ = periodStart
-- A programme submitted before 2021 would start on its submission date.
#guard eligibilityStart ⟨2020, 12, 1⟩ = (⟨2020, 12, 1⟩ : Date)
#guard expenditureEligible ⟨2022, 3, 1⟩ ⟨2021, 2, 1⟩ = true
#guard expenditureEligible ⟨2022, 3, 1⟩ ⟨2029, 12, 31⟩ = true
#guard expenditureEligible ⟨2022, 3, 1⟩ ⟨2030, 1, 2⟩ = false
-- Amendment after floods of 10 September 2024, request of 15 January 2025.
#guard amendmentEligibleFrom ⟨2025, 1, 15⟩ (.naturalDisaster ⟨2024, 9, 10⟩) = (⟨2024, 9, 10⟩ : Date)
#guard amendmentEligibleFrom ⟨2025, 1, 15⟩ .ordinary = (⟨2025, 1, 15⟩ : Date)
#guard amendmentEligibleFrom ⟨2025, 1, 15⟩ .solidarityActions = (⟨2024, 6, 11⟩ : Date)
#guard becomesEligibleByAmendment .erdf false = false
#guard becomesEligibleByAmendment .esfPlus false = true
#guard becomesEligibleByAmendment .amif false = false
#guard becomesEligibleByAmendment .emfaf true = true
#guard maySelect true .none = false
#guard maySelect true .outermostAdditional = true
#guard maySelect false .none = true

/-! ## Enabling conditions (Art. 15) -/

#guard Horizontal.applies .amif .stateAid = false
#guard Horizontal.applies .erdf .stateAid = true
#guard thematicApplies .jtf = false
#guard fulfilled [true, true, true, true, true, true, true] = true
#guard fulfilled [true, false, true] = false
#guard (Thematic.all.filter (fun t => t.po == 2)).length = 7
-- Received 15 March 2025: assessment by 15 June 2025.
#guard assessmentEnd ⟨2025, 3, 15⟩ = (⟨2025, 6, 15⟩ : Date).toDays

def lineOk : Line := ⟨1000000, [.fulfilled], false⟩
def lineContributing : Line := ⟨300000, [.notFulfilledAtApproval], true⟩
def lineBlocked : Line := ⟨500000, [.fulfilled, .notFulfilledAtApproval], false⟩
def lineLapsed : Line := ⟨200000, [.lapsed], true⟩
def application : List Line := [lineOk, lineContributing, lineBlocked, lineLapsed]

#guard sumAll application = 2000000
#guard sumReimbursable application = 1300000
#guard sumWithheld application = 700000
-- 85 % rate: 95 % of EUR 1 105 000.
#guard interimForApplication application 8500 = 1049750

/-! ## Pre-financing (Art. 90) -/

-- Programme adopted in 2022 (ERDF, Investment for jobs and growth).
#guard bpPaidIn 2022 2021 true = 0
#guard bpPaidIn 2022 2022 true = 150
#guard bpPaidIn 2022 2023 true = 100
#guard bpPaidIn 2022 2024 true = 50
-- Programme adopted in 2021.
#guard bpPaidIn 2021 2021 true = 50
#guard bpPaidIn 2021 2022 true = 100
-- An EMFAF programme gets no additional instalment.
#guard bpPaidIn 2022 2022 false = 100
-- EUR 2 billion of support, adopted 2022: EUR 30 million paid in 2022.
#guard preFinancingAmount 2022 2022 true 2000000000 = 30000000
#guard regularPreFinancingApplies .amif false = false
#guard regularPreFinancingApplies .erdf true = false
#guard clearedAnnually 2022 false = true
#guard clearedAnnually 2022 true = false
#guard clearedAnnually 2023 false = false

/-! ## Payment applications and interim payments (Arts. 91, 93) -/

#guard window ⟨2025, 1, 10⟩ = 0
#guard window ⟨2025, 2, 28⟩ = 0
#guard window ⟨2025, 3, 1⟩ = 1
#guard window ⟨2024, 2, 29⟩ = 1
#guard window ⟨2025, 12, 31⟩ = 5
#guard scheduleOk [⟨2025, 1, 10⟩, ⟨2025, 3, 15⟩, ⟨2025, 7, 20⟩, ⟨2025, 9, 15⟩, ⟨2025, 11, 20⟩, ⟨2025, 12, 15⟩] = true
#guard scheduleOk [⟨2025, 1, 10⟩, ⟨2025, 2, 20⟩] = false
-- One application per period from July 2025 to June 2026: the July one counts for the year
-- ended 30 June 2025, so no accounting year has more than six.
def julyToJune : List Date := [⟨2025, 7, 10⟩, ⟨2025, 9, 1⟩, ⟨2025, 11, 5⟩, ⟨2025, 12, 5⟩, ⟨2026, 2, 1⟩, ⟨2026, 4, 1⟩, ⟨2026, 6, 15⟩]
#guard scheduleOk julyToJune = true
#guard perYearOk julyToJune = true
#guard applicationYear ⟨2025, 7, 10⟩ = 2025
#guard applicationYear ⟨2025, 8, 1⟩ = 2026
#guard (julyToJune.filter (fun d => applicationYear d == 2026)).length = 6

def apps : List Date := [⟨2024, 11, 20⟩, ⟨2025, 5, 15⟩, ⟨2025, 7, 20⟩, ⟨2025, 10, 1⟩]
#guard finalApplication apps 2025 = some (⟨2025, 7, 20⟩ : Date)
#guard finalApplication apps 2024 = none

#guard advanceOk 400000 1000000 true = true
#guard advanceOk 400001 1000000 true = false
#guard advanceOk 100000 1000000 false = false
#guard advanceCoverDeadline ⟨2025, 3, 10⟩ = (⟨2028, 12, 31⟩ : Date)
#guard advanceCoverDeadline ⟨2027, 3, 10⟩ = (⟨2029, 12, 31⟩ : Date)

#guard atRate 1000000 8500 = 850000
#guard interimPayment 1000000 8500 = 807500
#guard interimPayment 1000000 4000 = 380000
#guard interimPaymentDue ⟨2026, 11, 2⟩ = (⟨2027, 1, 1⟩ : Date).toDays
#guard interimCapped 807500 500000 = 500000
#guard requestedCap 807500 700000 true = 700000
#guard requestedCap 807500 700000 false = 807500
#guard balanceCap 1000000 950000 990000 = 950000
#guard increasedRateBp 8500 true false = 9500
#guard increasedRateBp 9500 true false = 10000
#guard increasedRateBp 8500 true true = 8500
#guard increasedRateBp 8500 false false = 8500

/-! ## Repayment (Art. 88) -/

#guard repaymentDue ⟨2026, 11, 15⟩ = (⟨2027, 1, 31⟩ : Date)
-- Leap year: order issued 10 December 2027, due 29 February 2028.
#guard repaymentDue ⟨2027, 12, 10⟩ = (⟨2028, 2, 29⟩ : Date)
#guard repaymentDue ⟨2026, 1, 31⟩ = (⟨2026, 3, 31⟩ : Date)
-- Hypothetical ECB rate of 2,15 %: 3,65 % late interest; 30 days on EUR 1 million.
#guard lateRateBp 215 = 365
#guard lateRateBp (-200) = 0
#guard daysLate ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = 30
#guard daysLate ⟨2027, 1, 31⟩ ⟨2027, 1, 20⟩ = 0
#guard lateInterest 1000000 215 ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = 3000

/-! ## Interruption, accounts (Arts. 96, 98, 99, 43) -/

#guard interruptionMaxEnd ⟨2026, 3, 10⟩ false = (⟨2026, 9, 10⟩ : Date)
#guard interruptionMaxEnd ⟨2026, 3, 10⟩ true = (⟨2026, 12, 10⟩ : Date)
#guard assuranceDeadline 2026 = (⟨2027, 2, 15⟩ : Date)
#guard examinationDeadline 2026 = (⟨2027, 5, 31⟩ : Date)

/-! ## Decommitment (Arts. 105 to 107) -/

#guard decommitDeadline 2021 = some (⟨2024, 12, 31⟩ : Date)
#guard decommitDeadline 2024 = some (⟨2027, 12, 31⟩ : Date)
#guard decommitDeadline 2027 = none

-- Commitments in EUR million.
def commitments : List (Nat × Nat) := [(2021, 100), (2022, 120), (2023, 130), (2027, 90)]
#guard dueBy commitments 2023 = 0
#guard dueBy commitments 2024 = 100
#guard dueBy commitments 2025 = 220
#guard dueBy commitments 2030 = 350
-- End 2024: 80 covered by pre-financing and applications, 5 excepted: 15 decommitted.
#guard decommittedAt commitments 2024 80 (exceptedAmount 3 2) = 15
#guard decommittedAt commitments 2024 100 0 = 0
#guard decommittedAt commitments 2025 200 10 = 10
#guard closureDecommitment 40 (some ⟨2031, 2, 10⟩) (some ⟨2031, 2, 15⟩) = 0
#guard closureDecommitment 40 (some ⟨2031, 2, 10⟩) (some ⟨2031, 2, 16⟩) = 40
#guard closureDecommitment 40 none (some ⟨2031, 1, 10⟩) = 40
#guard exceptionInfoDeadline 2024 = (⟨2025, 1, 31⟩ : Date)
#guard financingPlanDeadline 2024 = (⟨2025, 6, 30⟩ : Date)
#guard decisionDeadline 2024 = (⟨2025, 10, 31⟩ : Date)
#guard agreementEnd ⟨2025, 2, 20⟩ = (⟨2025, 4, 20⟩ : Date).toDays
#guard reduceByFund 90 [60, 30] = [60, 30]
#guard reduceByFund 100 [2, 1] = [66, 33]

/-! ## Regions and resources (Arts. 108 to 111) -/

#guard categoryOf 7000 = .lessDeveloped
#guard categoryOf 7500 = .transition
#guard categoryOf 10000 = .transition
#guard categoryOf 10001 = .moreDeveloped
#guard cohesionFundEligible 8999 = true
#guard cohesionFundEligible 9000 = false
#guard listValid ⟨2027, 12, 31⟩ = true
#guard listValid ⟨2028, 1, 1⟩ = false
#guard flexibilityAmount 3000 3100 = 3050
#guard commitmentYear 2027 = true
#guard commitmentYear 2028 = false
-- Art. 14(1) and Art. 26(1): EUR 1 billion initial allocation.
#guard investEUOk 1000000000 20000000 30000000 = true
#guard investEUOk 1000000000 25000000 0 = false
#guard transfersOk 1000000000 30000000 20000000 50000000 200000000 false = true
#guard transfersOk 1000000000 30000000 30000000 0 0 false = false
#guard transfersOk 1000000000 0 0 0 250000000 false = false
#guard transfersOk 1000000000 0 0 0 250000000 true = true
#guard transferAllowed .erdf .jtf = false
#guard transferAllowed .erdf .esfPlus = true
#guard transferYearOk 2025 2026 = true
#guard transferYearOk 2025 2025 = false
#guard repowerEUOk 1000000000 75000000 = true
#guard repowerEUOk 1000000000 75000001 = false
#guard categoryTransferOk 50 1000 true true false = true
#guard categoryTransferOk 60 1000 true true false = false
#guard categoryTransferOk 150 1000 true true true = true
#guard categoryTransferOk 900 1000 false false false = true
#guard interregTransferOk 40 60 10 = true
#guard interregTransferOk 40 60 20 = false
#guard interregTransferOk 30 70 1 = false

/-! ## Co-financing (Art. 112) -/

#guard basisAmount .total 1000 800 = 1000
#guard basisAmount .publicContribution 1000 800 = 800
#guard maxRateBp (.igj .lessDeveloped) false = 8500
#guard maxRateBp (.igj (rateCategory .transition false true false)) false = 7000
#guard maxRateBp (.igj (rateCategory .transition false false false)) false = 6000
#guard maxRateBp (.igj (rateCategory .moreDeveloped false false true)) false = 5000
#guard maxRateBp (.igj (rateCategory .moreDeveloped false false false)) false = 4000
#guard maxRateBp (.igj (rateCategory .moreDeveloped true false false)) false = 8500
#guard maxRateBp (.igj .cohesionFund) false = 8500
#guard maxRateBp (.jtf .transition) false = 7000
#guard maxRateBp (.jtf .moreDeveloped) false = 5000
#guard maxRateBp .interreg false = 8000
#guard maxRateBp .interreg true = 9000
#guard maxRateBp (.igj .moreDeveloped) true = 5000
#guard maxRateBp .commissionTA false = 10000
#guard tcnRateBp 2024 6000 = 10000
#guard tcnRateBp 2025 6000 = 6000
#guard tcnCapOk 50 1000 = true
#guard tcnCapOk 51 1000 = false
#guard tcnReimbursement 1000 30 100 = 1000
#guard tcnReimbursement 1000 15 100 = 500

/-! ## Delegation, review, phased operations (Arts. 114, 116, 118, 118a) -/

#guard delegatedObjectionEnd ⟨2026, 3, 1⟩ false = (⟨2026, 5, 1⟩ : Date).toDays
#guard delegatedObjectionEnd ⟨2026, 3, 1⟩ true = (⟨2026, 7, 1⟩ : Date).toDays
#guard reviewDeadline = (⟨2027, 12, 31⟩ : Date)
#guard (PhasedOperation.mk true 12000000 true true true).selectable = true
#guard (PhasedOperation.mk true 5000000 true true true).selectable = false
#guard (EarlyOperation.mk 1500000 ⟨2022, 6, 28⟩ true true true true false).directSupport = true
#guard (EarlyOperation.mk 1500000 ⟨2022, 6, 29⟩ true true true true false).deemedEligible = false
#guard (EarlyOperation.mk 1500000 ⟨2022, 3, 1⟩ true true true true true).deemedEligible = false

end EuLaw.Regional.CPR2021.Tests
