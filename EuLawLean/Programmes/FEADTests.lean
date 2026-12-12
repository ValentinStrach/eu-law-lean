import EuLawLean.Programmes.FEAD

/-!
# Fund for European Aid to the Most Deprived: tests

Worked cases for `FEAD.lean` (Regulation (EU) No 223/2014, consolidated version
02014R0223-20240301, as amended up to Regulation (EU) 2024/795). Amounts are in euro cents; the
operations, programmes and amounts are illustrative.
-/

namespace EuLaw.Programmes.FEAD.Tests

open EuLaw.Time EuLaw.Programmes.FEAD

-- Dates (Arts. 1, 6a(2), 7(1), 64)

#guard entryIntoForce == ⟨2014, 3, 12⟩
#guard programmeDeadline == ⟨2014, 9, 12⟩
#guard inPeriod ⟨2014, 1, 1⟩
#guard inPeriod ⟨2020, 12, 31⟩
#guard !inPeriod ⟨2021, 1, 1⟩
#guard programmeEnd true == ⟨2022, 12, 31⟩

-- Resources (Art. 6, Annexes II and III)

#guard globalResources == 339568488000
#guard annexII.length == 7
#guard allocation .italy == 59500000000
#guard allocation .spain == 49990000000
#guard allocation .malta == minimumAllocation
#guard commissionTACeiling annualInstalment == 169784244
#guard instalmentCurrent 2011 == annualInstalment
#guard instalmentCurrent 2014 > annualInstalment
#guard instalmentCurrent 2020 > instalmentCurrent 2019

-- REACT-EU (Arts. 6a, 63a): EUR 10 million allocated for 2021

def react2021 : Nat := eur 10000000

#guard reactPrefinancing react2021 == eur 1100000
-- Poland-like case: 2 million arrivals, population 38 million (above 1 %)
#guard ukraineAffected 2000000 38000000
#guard reactExtraPrefinancing react2021 2000000 38000000 == eur 3400000
-- A Member State with 10 000 arrivals and 5 million inhabitants (0,2 %)
#guard reactExtraPrefinancing react2021 10000 5000000 == eur 400000
-- exactly 1 % is not "greater than 1 %"
#guard !ukraineAffected 50000 5000000
#guard !reactAvailable .unitedKingdom
#guard reactAvailable .france
#guard reactCommitmentYear 2022 && !reactCommitmentYear 2020

-- Co-financing (Arts. 6a(5), 20, 21)

#guard maxRate false == 85 && maxRate true == 100
#guard applicableRate 2021 85 true false == 100
#guard applicableRate 2022 85 true false == 100
#guard applicableRate 2023 85 true false == 85
#guard applicableRate 2019 85 false true == 95
#guard applicableRate 2019 95 false true == 100
#guard route100 2021 == some .approvedAmendment
#guard route100 2022 == some .notification
#guard route100 2024 == none

def req2021 : Request100 := ⟨2021, ⟨2021, 6, 15⟩, ⟨2021, 7, 20⟩⟩
def req2021Late : Request100 := ⟨2021, ⟨2021, 8, 1⟩, ⟨2021, 7, 20⟩⟩

#guard rate100Applies req2021
#guard !rate100Applies req2021Late
#guard art21Condition true .efsm && !art21Condition false .efsm
#guard art21Condition false .balanceOfPayments && art21Condition true .esm
#guard interimPayment (eur 1000000) 85 == eur 765000
#guard capped (eur 500) (eur 400) == eur 400

-- Eligibility (Art. 22)

#guard eligible .ordinary none ⟨2013, 12, 1⟩
#guard !eligible .ordinary none ⟨2013, 11, 30⟩
#guard !eligible .ordinary none ⟨2024, 1, 1⟩
-- amendment request submitted on 15 May 2020
#guard !eligible .ordinary (some ⟨2020, 5, 15⟩) ⟨2020, 3, 1⟩
#guard eligible .covidResponse (some ⟨2020, 5, 15⟩) ⟨2020, 3, 1⟩
#guard !eligible .covidResponse (some ⟨2020, 5, 15⟩) ⟨2020, 1, 31⟩
#guard eligible .ukraineMigration (some ⟨2022, 6, 1⟩) ⟨2022, 2, 24⟩
#guard maySelect false && !maySelect true
#guard flatRateActionsDeadline == ⟨2025, 7, 31⟩
#guard distributionAllowed 0 true true
#guard !distributionAllowed 0 true false
#guard !distributionAllowed 200 false false

-- Costs (Arts. 25, 26): EUR 1 million of food bought by a public body

def food : OpICosts :=
  { purchase := eur 1000000, interventionValue := 0, publicPurchase := true,
    actualTransport := none, donations := eur 20000, accompanying := true }

#guard transportStorage food == eur 10000
#guard adminFlat food == eur 50000
#guard accompanyingFlat food == eur 50000
#guard opIEligible food == eur 1130000
-- a EUR 100 000 correction of the purchase leaves the 5 % flat rates
#guard afterPurchaseCorrection food (eur 100000) == eur 1029000
#guard lumpSumAllowed (eur 100000) && !lumpSumAllowed (eur 100001)
#guard indirectCostsAllowed (eur 15000) (eur 100000)
#guard !indirectCostsAllowed (eur 15001) (eur 100000)
#guard !costItemEligible .secondHandGoods
#guard costItemEligible (.vat false) && !costItemEligible (.vat true)

-- COVID-19 suspension and cessation (Arts. 26b, 26c)

def susp : Suspension := ⟨⟨2020, 3, 16⟩, true, true, true, true⟩
def suspEarly : Suspension := ⟨⟨2020, 1, 31⟩, true, true, true, true⟩

#guard suspensionEligible susp
#guard !suspensionEligible suspEarly
#guard cessationEligible ⟨2020, 4, 1⟩ true true
#guard !cessationEligible ⟨2020, 4, 1⟩ false true

-- Technical assistance (Art. 27(4)) and Art. 7(4)

#guard msTACeiling (eur 100000000) (eur 10000000) == eur 5500000
#guard accompanyingRequired false && !accompanyingRequired true

-- Programmes and reports (Arts. 8, 9, 13, 17, 18)

#guard observationsDue ⟨2014, 6, 30⟩ == ⟨2014, 9, 30⟩
#guard approvalDue ⟨2014, 6, 30⟩ == ⟨2014, 12, 30⟩
#guard amendmentApprovalDue ⟨2020, 10, 31⟩ == ⟨2021, 2, 28⟩
#guard modificationNoticeDue ⟨2022, 3, 10⟩ == ⟨2022, 4, 10⟩
#guard modificationDateValid ⟨2022, 3, 10⟩ ⟨2022, 3, 10⟩
#guard !modificationDateValid ⟨2022, 3, 10⟩ ⟨2022, 3, 1⟩
#guard annualReportDue 2018 == some ⟨2019, 6, 30⟩
#guard annualReportDue 2019 == some ⟨2020, 9, 30⟩
#guard annualReportDue 2022 == some ⟨2023, 6, 30⟩
#guard annualReportDue 2023 == none
#guard reportDeemedAccepted ⟨2021, 6, 30⟩ ⟨2021, 9, 1⟩ none
#guard !reportDeemedAccepted ⟨2021, 6, 30⟩ ⟨2021, 9, 1⟩ (some ⟨2021, 8, 15⟩)
#guard closureDocumentsDue == ⟨2026, 2, 15⟩
#guard expostEvaluationDue == ⟨2024, 12, 31⟩

-- Controls (Arts. 30, 31, 34, 51, 58)

#guard mustNotify (eur 10001) .other
#guard !mustNotify (eur 10000) .other
#guard !mustNotify (eur 50000) .voluntaryDisclosure
#guard mayWaiveRecovery (eur 250) && !mayWaiveRecovery (eur 251)
#guard auditAuthorityMayShareBody true (eur 250000000)
#guard !auditAuthorityMayShareBody false (eur 1000000)
#guard nonStatisticalSampleOk 5 100 10 100
#guard !nonStatisticalSampleOk 4 100 10 100
#guard limitedAuditAllowed true (eur 35000000) && !limitedAuditAllowed true (eur 35000001)
#guard documentsAvailableUntil ⟨2026, 2, 15⟩ (eur 500000) false == ⟨2029, 12, 31⟩
#guard documentsAvailableUntil ⟨2026, 2, 15⟩ (eur 2000000) false == ⟨2028, 12, 31⟩
#guard documentsAvailableUntil ⟨2026, 2, 15⟩ (eur 500000) true == ⟨2028, 12, 31⟩
#guard auditLimit (eur 150000) == .onceOverall
#guard auditLimit (eur 150001) == .oncePerYear

-- Payments (Arts. 42, 44 to 46, 50, 52)

#guard beneficiaryPaymentDue ⟨2023, 1, 2⟩ == ⟨2023, 4, 2⟩
#guard prefinancing (eur 100000000) == eur 11000000
#guard prefinancingReimbursable ⟨2015, 1, 15⟩ ⟨2017, 2, 1⟩ none
#guard !prefinancingReimbursable ⟨2015, 1, 15⟩ ⟨2017, 2, 1⟩ (some ⟨2016, 12, 1⟩)
#guard finalInterimDeadline 2023 == ⟨2023, 7, 31⟩
#guard finalInterimDeadline 2024 == ⟨2025, 7, 31⟩
#guard interimPaymentDue ⟨2025, 7, 31⟩ == ⟨2025, 9, 29⟩
#guard paid2025 (eur 3000000) 0 (eur 200000000) == eur 2000000
#guard interruptionMaxEnd ⟨2024, 1, 15⟩ true == ⟨2024, 10, 15⟩
#guard examinationDeadline 2023 == ⟨2024, 5, 31⟩
#guard finalBalanceDue ⟨2026, 9, 30⟩ ⟨2026, 11, 15⟩ == ⟨2026, 12, 30⟩

-- Decommitment (Arts. 6a(3), 59 to 61)

#guard decommitDeadline 2017 == some ⟨2020, 12, 31⟩
#guard decommitDeadline 2021 == none
#guard decommitted (eur 1000) (eur 700) (eur 100) == eur 200
#guard closureDecommitment (eur 300) false == eur 300
#guard closureDecommitment (eur 300) true == 0
#guard exceptionRequests 0 == 1 && exceptionRequests 3 == 3
#guard decommitProcedure 2022 == (⟨2023, 1, 31⟩, ⟨2023, 6, 30⟩, ⟨2023, 9, 30⟩)

end EuLaw.Programmes.FEAD.Tests
