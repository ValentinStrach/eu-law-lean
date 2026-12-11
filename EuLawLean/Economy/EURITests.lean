import EuLawLean.Economy.EURI

/-!
# European Union Recovery Instrument (Regulation (EU) 2020/2094): tests

Worked cases for `EURI.lean`, checked against the OJ text 32020R2094 (never amended). Amounts of
the Regulation in EUR million at 2018 prices; current prices in euro cents. The provisioning
rate and the commitment figures below are hypothetical.
-/

namespace EuLaw.Economy.EURITests

open EuLaw.Time EuLaw.Economy.EURI

/-! ## Art. 2: amounts and allocation -/

#guard overallAmount == 750000
#guard Strand.cap .nonRepayable == 384400
#guard Strand.cap .loans == 360000
#guard Strand.cap .provisioning == 5600
#guard Envelope.cap .cohesion2014 == 47500
#guard Envelope.cap .recoveryResilience == 312500
#guard Envelope.cap .civilProtection == 1900
#guard Envelope.cap .researchInnovation == 5000
#guard Envelope.cap .climateTransition == 10000
#guard Envelope.cap .ruralDevelopment == 7500
#guard Envelope.financialInstrumentsNamed .researchInnovation
#guard !Envelope.financialInstrumentsNamed .civilProtection

-- The full allocation is lawful; the same with EUR 1 million more for civil protection is not.
#guard Allocation.full.withinCaps
#guard Allocation.full.total == 750000
def tooMuchRescEU : Allocation := { Allocation.full with civilProtection := 1901 }
#guard !tooMuchRescEU.withinCaps

-- An allocation that leaves EUR 100 000 million of loans unused is lawful.
def partialLoans : Allocation := { Allocation.full with loans := 260000 }
#guard partialLoans.withinCaps
#guard partialLoans.total == 650000

/-! ## Art. 2(1): current prices with the 2 % deflator -/

-- EUR 1 000 million at 2018 prices is EUR 1 061 208 000 at 2021 prices.
#guard currentPrices 1000 2018 == 100000000000
#guard currentPrices 1000 2021 == 106120800000

-- Rural development instalments, matching Art. 58a(1) of Regulation 2020/2220.
#guard currentPrices 2250 2021 == 238771800000
#guard currentPrices 5250 2022 == 568276884000
#guard instalmentsCurrent [(2021, 2250), (2022, 5250)] == 807048684000
#guard instalments2018 [(2021, 2250), (2022, 5250)] == 7500

/-! ## Art. 3(1) to (3): budgetary treatment -/

#guard Strand.treatment .nonRepayable == .externalAssignedRevenue
#guard Strand.treatment .provisioning == .externalAssignedRevenue
#guard Strand.treatment .loans == .loansToMemberStates

-- With the Own Resources Decision in force on a hypothetical 1 June 2021.
def ordInForce : Date := ⟨2021, 6, 1⟩
#guard !commitmentAppropriationsAvailable ordInForce ⟨2021, 5, 31⟩ .nonRepayable
#guard commitmentAppropriationsAvailable ordInForce ⟨2021, 6, 1⟩ .nonRepayable
#guard commitmentAppropriationsAvailable ordInForce ⟨2021, 6, 1⟩ .provisioning
#guard !commitmentAppropriationsAvailable ordInForce ⟨2021, 6, 1⟩ .loans

/-! ## Art. 3(4) to (6): commitment deadlines -/

#guard timely .legalCommitmentA ⟨2023, 12, 31⟩
#guard !timely .legalCommitmentA ⟨2024, 1, 1⟩
#guard timely .loanDecision ⟨2023, 12, 31⟩
#guard !timely .loanDecision ⟨2024, 1, 2⟩
#guard timely .guaranteedOperationApproval ⟨2023, 6, 30⟩
#guard !timely .provisioningNonRepayable ⟨2024, 3, 1⟩
#guard timely .technicalAssistance ⟨2030, 1, 1⟩

-- 60 % of point (a) by end 2022: EUR 230 640 million in 2018 prices suffices, one less does not.
#guard sixtyPercentMet 384400 230640
#guard !sixtyPercentMet 384400 230639

-- A compliant record (hypothetical figures, 2018 prices) and one missing the 2022 target.
def onTrack : CommitmentRecord := ⟨384400, 250000, 380000⟩
def lateStart : CommitmentRecord := ⟨384400, 200000, 384400⟩
#guard onTrack.compliant
#guard !lateStart.compliant

-- Art. 3(6): EUR 5 600 million of provisioning at a hypothetical 40 % rate covers
-- EUR 14 000 million of guarantees.
#guard guaranteeCapacity 5600 4000 == 14000
#guard guaranteeAllowed ⟨2023, 11, 15⟩ 13000 1000 14000
#guard !guaranteeAllowed ⟨2023, 11, 15⟩ 13500 1000 14000
#guard !guaranteeAllowed ⟨2024, 1, 15⟩ 0 1000 14000
#guard guaranteeSixtyMet 14000 8400
#guard !guaranteeSixtyMet 14000 8399

/-! ## Art. 3(8), (9): technical assistance and payments -/

#guard Step.costSource .technicalAssistance == .unionBudget
#guard Step.costSource .payment == .instrument

-- Payment on 31 December 2026 under a timely commitment: lawful.
#guard paymentLawful ⟨2026, 12, 31⟩ false true false false
-- Payment on 4 January 2027: lawful only to honour a definitive judgment, under compliant terms.
#guard !paymentLawful ⟨2027, 1, 4⟩ false true true false
#guard paymentLawful ⟨2027, 1, 4⟩ false true true true
#guard !paymentLawful ⟨2027, 1, 4⟩ false true false true
-- Payment under a commitment entered into in 2024: never lawful.
#guard !paymentLawful ⟨2025, 6, 1⟩ false false true true
-- Technical and administrative assistance: no deadline.
#guard paymentLawful ⟨2028, 1, 1⟩ true false false false

/-! ## Phases, Arts. 4 to 6 -/

#guard inForce == ⟨2020, 12, 23⟩
#guard phase ⟨2020, 12, 22⟩ == .notInForce
#guard phase ⟨2020, 12, 23⟩ == .commitments
#guard phase ⟨2023, 12, 31⟩ == .commitments
#guard phase ⟨2024, 1, 1⟩ == .paymentsOnly
#guard phase ⟨2026, 12, 11⟩ == .paymentsOnly
#guard phase ⟨2027, 1, 1⟩ == .closed
#guard reportDeadline == ⟨2022, 10, 31⟩
#guard !appliesTo true
#guard appliesTo false
#guard !isMemberStateForRegulation true true
#guard isMemberStateForRegulation true false

-- Art. 1(2): within purpose if either limb is met.
#guard withinPurpose true false
#guard withinPurpose false true
#guard !withinPurpose false false

end EuLaw.Economy.EURITests
