import EuLawLean.Programmes.UkraineFacility

/-!
# Ukraine Facility: tests

Worked cases for `UkraineFacility.lean` (Regulation (EU) 2024/792, consolidated version
`02024R0792-20260227`, as amended by Regulation (EU) 2026/468). Amounts are in euro cents; the
dates, amounts and scenarios are illustrative.
-/

namespace EuLaw.Programmes.UkraineFacility.Tests

open EuLaw.Time EuLaw.Programmes.UkraineFacility

/-! ## Dates (Arts. 1, 12, 16, 25, 31, 40, 44) -/

#guard entryIntoForce == ⟨2024, 3, 1⟩
#guard inPeriod ⟨2024, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2023, 12, 31⟩
#guard bridgeEnd == ⟨2024, 6, 30⟩
#guard carryOverLimit 2026 == ⟨2027, 12, 31⟩
#guard measureStartOk ⟨2023, 1, 1⟩
#guard !measureStartOk ⟨2022, 12, 31⟩
#guard decide (⟨2026, 12, 11⟩ ≤ interimEvaluation)
#guard exceptionalPeriodEnd ⟨2025, 2, 1⟩ == ⟨2025, 4, 30⟩

/-! ## Pillars and budget (Arts. 1 and 6) -/

#guard pillars.length == 3
#guard Pillar.ukrainePlan.chapter == 3
#guard Pillar.accessionAssistance.chapter == 5
#guard Pillar.ukrainePlan.loansToUkraine
#guard !Pillar.investmentFramework.loansToUkraine
#guard Line.investment.pillar == some .investmentFramework
#guard Line.administrative.pillar == none
#guard indicative .investment == 697000000000
#guard reserveCap + loanCap == overallCap

-- Full use of both ceilings, with EUR 10 billion of Regulation 2026/467 loans on top.
def fullUse : Financing := ⟨reserveCap, loanCap, 1000000000000, 0⟩
#guard fullUse.withinCaps
#guard fullUse.totalLoans == 4300000000000

-- One euro too many in loans breaches Art. 6(2).
def tooManyLoans : Financing := ⟨0, loanCap + 100, 0, 0⟩
#guard !tooManyLoans.withinCaps

-- Administrative expenditure of EUR 400 million: only in exceptional circumstances.
#guard !adminShareOk false 40000000000 reserveCap
#guard adminShareOk true 40000000000 reserveCap

/-! ## Precondition and suspension (Art. 5) -/

def noMultiParty : Precondition := { Precondition.full with multiPartyParliament := false }
#guard Precondition.full.met
#guard !noMultiParty.met
#guard mustProposeSuspension noMultiParty false
#guard !mustProposeSuspension Precondition.full false
#guard mustProposeLifting Precondition.full true
#guard suspended [.suspend]
#guard !suspended [.suspend, .lift]
#guard suspended [.suspend, .lift, .suspend]
#guard !suspended []
#guard councilDeadline ⟨2025, 1, 31⟩ == ⟨2025, 2, 28⟩
#guard councilPaymentDeadline ⟨2025, 3, 10⟩ == ⟨2025, 3, 31⟩

/-! ## Eligibility (Arts. 9, 11, 42) -/

#guard fundingAllowed true false
#guard !fundingAllowed false false
#guard participantEligible .moldova false false
#guard !participantEligible .other false false
#guard participantEligible .other false true
#guard !participantEligible .memberState true false
#guard supplyOriginOk .other true
#guard !supplyOriginOk .other false
#guard reciprocalPeriodOk ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩
#guard !reciprocalPeriodOk ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩
#guard !mayAdopt true .noOpinion
#guard mayAdopt false .noOpinion

/-! ## Exceptional financing (Art. 13) -/

#guard exceptionalFinancingOk true true .full .loans ⟨2025, 2, 1⟩ ⟨2025, 4, 30⟩
#guard !exceptionalFinancingOk true true .full .loans ⟨2025, 2, 1⟩ ⟨2025, 5, 1⟩
#guard !exceptionalFinancingOk true true .full .supportLoan ⟨2025, 2, 1⟩ ⟨2025, 3, 1⟩
#guard !exceptionalFinancingOk true true noMultiParty .nonRepayable ⟨2025, 2, 1⟩ ⟨2025, 3, 1⟩

/-! ## Ukraine Plan (Arts. 16, 18, 19, 20) -/

#guard subnationalOk 110000000000 527000000000
#guard !subnationalOk 100000000000 527000000000
#guard criteria.length == 12
#guard positiveAssessment (fun _ => true)
#guard !positiveAssessment (fun c => c != .consultation)

def plan2024 : CIDProposal := ⟨527000000000, loanCap, 231000000000, ⟨2027, 12, 31⟩⟩
#guard plan2024.wellFormed 0

-- Pre-financing above 7 % of the loans.
def greedyPlan : CIDProposal := { plan2024 with preFinancing := 231000000100 }
#guard !greedyPlan.wellFormed 0

-- Final steps in 2028.
def latePlan : CIDProposal := { plan2024 with stepsTimeLimit := ⟨2028, 3, 31⟩ }
#guard !latePlan.wellFormed 0

-- Loans above EUR 33 billion are possible only with Regulation 2026/467 amounts.
def biggerPlan : CIDProposal := { plan2024 with loans := 4000000000000 }
#guard !biggerPlan.wellFormed 0
#guard biggerPlan.wellFormed 700000000000

#guard mayProposeAmendment true true
#guard !mayProposeAmendment true false

/-! ## Loans, subsidy and pre-financing (Arts. 22 to 24) -/

#guard loanMaturityOk false ⟨2024, 3, 20⟩ ⟨2059, 3, 20⟩
#guard !loanMaturityOk false ⟨2024, 3, 20⟩ ⟨2059, 3, 21⟩
#guard loanMaturityOk true ⟨2026, 4, 1⟩ ⟨2070, 1, 1⟩
#guard subsidyEligible .funding false
#guard !subsidyEligible .earlyRepayment false
#guard !subsidyEligible .liquidity true
#guard subsidyAward 50000000000 30000000000 == 30000000000
#guard maxPreFinancing loanCap == 231000000000
#guard preFinancingPayable true true true .full 231000000000 loanCap
#guard !preFinancingPayable true false true .full 100 loanCap
#guard !preFinancingPayable true true true .full 100 0

/-! ## Bridge financing (Art. 25) -/

-- Framework Agreement signed in time, Plan adopted later: bridge financing is possible.
#guard bridgeTriggered (some ⟨2024, 2, 29⟩) (some ⟨2024, 4, 15⟩)
#guard bridgeTriggered (some ⟨2024, 2, 29⟩) none
#guard !bridgeTriggered (some ⟨2024, 2, 29⟩) (some ⟨2024, 3, 2⟩)
#guard bridgeOk none none ⟨2024, 3, 1⟩ .full true true 150000000000
#guard !bridgeOk none none ⟨2024, 3, 1⟩ .full true true 150000000001
#guard !bridgeOk none none ⟨2024, 7, 1⟩ .full true true 100000000000
#guard !bridgeOk none none ⟨2024, 3, 1⟩ .full true false 100000000000

/-! ## Payments (Art. 26) -/

#guard quarter ⟨2025, 3, 31⟩ == 1
#guard quarter ⟨2025, 4, 1⟩ == 2
#guard quarter ⟨2025, 12, 31⟩ == 4
#guard everyQuarter 2025 [⟨2025, 2, 10⟩, ⟨2025, 5, 12⟩, ⟨2025, 8, 11⟩, ⟨2025, 11, 10⟩]
-- Four requests in the first half of the year do not satisfy the quarterly rhythm.
#guard !everyQuarter 2025 [⟨2025, 1, 10⟩, ⟨2025, 2, 10⟩, ⟨2025, 4, 10⟩, ⟨2025, 5, 10⟩]
#guard Payment.witness.disbursable
#guard !({ Payment.witness with isSuspended := true }).disbursable
#guard !({ Payment.witness with reversed := true }).disbursable
#guard !({ Payment.witness with agreementsInForce := false }).disbursable
#guard ({ Payment.witness with councilDecision := false }).positive
#guard !mayNotifyNonCompliance ⟨2025, 6, 30⟩ ⟨2026, 6, 30⟩
#guard mayNotifyNonCompliance ⟨2025, 6, 30⟩ ⟨2026, 7, 1⟩
#guard observationsDeadline ⟨2026, 7, 1⟩ == ⟨2026, 9, 1⟩
-- Instalment of EUR 4 billion, 2 of 8 steps unmet: EUR 3 billion remain.
#guard reduced 400000000000 2 8 == 300000000000

/-! ## Transparency (Art. 27) -/

#guard publish 10000001 false
#guard !publish 10000000 false
#guard !publish 50000000 true

/-! ## Investment Framework and Guarantee (Arts. 28, 31, 32) -/

#guard smeShareOk 117000000000 guarantee
#guard !smeShareOk 116999999999 guarantee
#guard climateShareOk 20 100
#guard !climateShareOk 19 100
#guard eibDedicated == 195000000000
#guard dedicatedOnlyForEib ⟨2025, 12, 31⟩
#guard !dedicatedOnlyForEib ⟨2026, 1, 1⟩
#guard agreementTimely ⟨2027, 12, 31⟩
#guard !agreementTimely ⟨2028, 1, 1⟩
#guard contractDeadline ⟨2024, 12, 20⟩ == ⟨2027, 12, 20⟩
#guard guaranteeChangeOk 700000000000 7000 7000
#guard !guaranteeChangeOk 900000000000 7000 7000
#guard guaranteeChangeOk 900000000000 7000 6500

/-! ## Pillar III and governance (Arts. 34, 36, 37, 41) -/

#guard elmLoanCounts ⟨2022, 7, 16⟩
#guard !elmLoanCounts ⟨2022, 7, 15⟩
#guard auditBoardTimely ⟨2024, 7, 1⟩ ⟨2024, 8, 1⟩
#guard !auditBoardTimely ⟨2024, 8, 1⟩ ⟨2024, 8, 1⟩
#guard dialoguesOk [⟨2025, 1, 15⟩, ⟨2025, 5, 15⟩, ⟨2025, 9, 10⟩]
#guard !dialoguesOk [⟨2025, 1, 15⟩, ⟨2025, 5, 16⟩]
#guard objectionEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

end EuLaw.Programmes.UkraineFacility.Tests
