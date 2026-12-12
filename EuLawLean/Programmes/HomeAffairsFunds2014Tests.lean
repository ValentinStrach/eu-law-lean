import EuLawLean.Programmes.HomeAffairsFunds2014

/-!
# Home affairs funds 2014-2020, general provisions: tests

Worked cases for `HomeAffairsFunds2014.lean` (Regulation (EU) No 514/2014, consolidated version
02014R0514-20220412, as amended by Regulations 2020/1543 and 2022/585). Amounts are in euro
cents; the programmes, projects and dates are illustrative.
-/

namespace EuLaw.Programmes.HomeAffairsFunds2014.Tests

open EuLaw.Time EuLaw.Programmes.HomeAffairsFunds2014

/-! ## Dates of the act (Arts. 58, 60, 61) -/

#guard entryIntoForce == ⟨2014, 5, 21⟩
#guard applicationDate == ⟨2014, 1, 1⟩
#guard delegationEnd == ⟨2021, 5, 21⟩
#guard delegationExtendedEnd == ⟨2024, 5, 21⟩
#guard objectionPeriodEnd ⟨2016, 3, 10⟩ false == ⟨2016, 5, 10⟩
#guard objectionPeriodEnd ⟨2016, 3, 10⟩ true == ⟨2016, 7, 10⟩
#guard reviewDeadline == ⟨2020, 6, 30⟩

/-! ## Scope and third countries (Arts. 2, 6, 7, 8) -/

#guard sharedManagement .nationalProgramme
#guard !sharedManagement .emergencyAssistance
#guard emergencyExpenditureInTime ⟨2014, 1, 1⟩
#guard !emergencyExpenditureInTime ⟨2013, 12, 31⟩

-- An NGO registered in Norway (Schengen associated) may apply; a third country only in a duly
-- justified case.
def facts : ApplicantFacts := ⟨false, true, true, false⟩
#guard mayApply .ngo facts
#guard !mayApply .thirdCountry facts
#guard mayApply .thirdCountry { facts with dulyJustified := true }
#guard !mayApply .unionAgency facts
#guard mayApply .internationalOrganisation facts

/-! ## Programming (Arts. 13, 14, 15) -/

-- Policy dialogue concluded on 20 June 2014; programme submitted on 15 September 2014.
#guard submissionDeadline ⟨2014, 6, 20⟩ == ⟨2014, 9, 20⟩
#guard observationsDeadline ⟨2014, 9, 15⟩ == ⟨2014, 12, 15⟩
#guard approvalDeadline ⟨2014, 9, 15⟩ == ⟨2015, 3, 15⟩
#guard approvalInTime ⟨2014, 9, 15⟩ ⟨2015, 3, 10⟩ true
#guard !approvalInTime ⟨2014, 9, 15⟩ ⟨2015, 3, 16⟩ true
#guard !approvalInTime ⟨2014, 9, 15⟩ ⟨2015, 3, 10⟩ false
#guard programmeComplete requiredElements
#guard !programmeComplete [.baseline, .strategy, .financingPlan]
#guard midTermReviewYear == 2018

/-! ## Co-financing (Arts. 7, 16) -/

-- A project of EUR 400 000 with a Union contribution of EUR 300 000 (75 %).
#guard withinRate .standard 30000000 40000000
#guard !withinRate .standard 30000100 40000000
#guard withinRate .specificAction 36000000 40000000
#guard !withinRate .exceptional 36000100 40000000
#guard withinRate .technicalAssistance 40000000 40000000
#guard withinRate .emergency 40000000 40000000

/-! ## Eligibility (Arts. 17 to 19) -/

def item : Expenditure := ⟨⟨2023, 11, 3⟩, ⟨2024, 6, 28⟩, false, true⟩
def late : Expenditure := ⟨⟨2024, 5, 3⟩, ⟨2024, 7, 1⟩, false, true⟩
def predesignation : Expenditure := ⟨⟨2014, 3, 1⟩, ⟨2014, 9, 1⟩, true, true⟩
def predesignation2015 : Expenditure := ⟨⟨2015, 1, 5⟩, ⟨2015, 2, 1⟩, true, true⟩
#guard eligibleInTime item
#guard !eligibleInTime late
#guard eligibleInTime predesignation
#guard !eligibleInTime { predesignation with systemsEssentiallySame := false }
#guard !eligibleInTime predesignation2015
#guard !eligibleInTime { item with incurred := ⟨2013, 12, 31⟩ }

#guard allowedForms true == [.actualCosts]
#guard (allowedForms false).length == 4
-- Direct costs EUR 200 000, of which staff EUR 80 000.
#guard indirectCap .upTo25OfDirect 20000000 8000000 == some 5000000
#guard indirectCap .upTo15OfStaff 20000000 8000000 == some 1200000
#guard indirectCap .unionPolicyRate 20000000 8000000 == none
-- Annual gross employment costs EUR 51 600: EUR 30 per hour.
#guard hourlyRate 5160000 == 3000
#guard draftBudgetAllowed 10000000
#guard !draftBudgetAllowed 10000001
-- Built land of EUR 60 000 in a project of EUR 500 000: EUR 50 000 eligible.
#guard eligibleAmount .builtLand 6000000 50000000 == 5000000
#guard eligibleAmount .undevelopedLand 6000000 50000000 == 0
#guard eligibleAmount (.vat true) 100000 50000000 == 0
#guard eligibleAmount (.vat false) 100000 50000000 == 100000
#guard eligibleAmount .interest 100000 50000000 == 0

/-! ## Commission audits (Art. 31(2)) -/

-- Notice on Monday 2 March 2020; twelve working days later is Wednesday 18 March 2020.
#guard auditNoticeOk [] ⟨2020, 3, 2⟩ ⟨2020, 3, 18⟩ false
#guard !auditNoticeOk [] ⟨2020, 3, 2⟩ ⟨2020, 3, 17⟩ false
#guard auditNoticeOk [] ⟨2020, 3, 2⟩ ⟨2020, 3, 3⟩ true

/-! ## Commitments and payments (Arts. 32 to 36) -/

#guard commitmentInTime 2016 ⟨2016, 4, 30⟩
#guard !commitmentInTime 2016 ⟨2016, 5, 1⟩
#guard postPayment [100, 200, 300] 250 == [0, 50, 300]
#guard postPayment [100, 200, 300] 50 == [50, 200, 300]

-- A national programme with a Union contribution of EUR 100 million.
def contribution : Nat := 10000000000
#guard initialPrefinancing contribution == 400000000
#guard annualPrefinancing contribution 2015 == 300000000
#guard annualPrefinancing contribution 2016 == 500000000
#guard annualPrefinancing contribution 2022 == 500000000
#guard annualPrefinancing contribution 2023 == 0
#guard ceiling contribution == 9500000000
-- Initial pre-financing EUR 4 million and balances of EUR 90 million already paid: only
-- EUR 1 million of a EUR 3 million request fits under the ceiling.
#guard payableBalance contribution 400000000 9000000000 300000000 == 100000000
#guard payableBalance contribution 400000000 8000000000 300000000 == 300000000
#guard initialPrefinancingDue ⟨2014, 12, 15⟩ == ⟨2015, 4, 15⟩
#guard initialPrefinancingDue ⟨2015, 3, 2⟩ == ⟨2015, 5, 1⟩
#guard prefinancingReimbursable ⟨2015, 3, 1⟩ none
#guard !prefinancingReimbursable ⟨2015, 3, 1⟩ (some ⟨2016, 2, 15⟩)
#guard prefinancingReimbursable ⟨2015, 3, 1⟩ (some ⟨2018, 3, 2⟩)

/-! ## Financial year, accounts and clearance (Arts. 38, 39, 44, 45) -/

#guard financialYearOf ⟨2016, 10, 15⟩ == 2016
#guard financialYearOf ⟨2016, 10, 16⟩ == 2017
#guard financialYearOf ⟨2017, 1, 10⟩ == 2017
#guard fyStart 2017 == ⟨2016, 10, 16⟩
#guard accountsDeadline 2017 false == ⟨2018, 2, 15⟩
#guard accountsDeadline 2017 true == ⟨2018, 3, 1⟩
#guard clearanceDeadline 2017 == ⟨2018, 5, 31⟩
#guard accountsDeadline 2023 true == ⟨2024, 3, 1⟩
#guard accountsDeadline 2024 false == ⟨2024, 12, 31⟩
#guard accountsDeadline 2024 true == ⟨2024, 12, 31⟩
#guard annualBalanceDue ⟨2018, 5, 30⟩ == ⟨2018, 11, 30⟩

/-! ## Closure (Art. 40) -/

#guard closureDocsDeadline == ⟨2024, 12, 31⟩
#guard financialYearOf lastAccountsStart == 2024
-- Final accounts cleared on 31 May 2025, final report accepted on 15 August 2025.
#guard finalBalanceDue ⟨2025, 5, 31⟩ ⟨2025, 8, 15⟩ == ⟨2025, 9, 15⟩
#guard finalBalanceDue ⟨2025, 5, 31⟩ ⟨2025, 6, 15⟩ == ⟨2025, 8, 31⟩
#guard residualDecommitDeadline ⟨2025, 9, 1⟩ == ⟨2026, 3, 1⟩

/-! ## Interruption and suspension (Arts. 41, 42) -/

#guard interruptionMaxEnd ⟨2019, 3, 31⟩ false == ⟨2019, 9, 30⟩
#guard interruptionMaxEnd ⟨2019, 3, 31⟩ true == ⟨2019, 12, 31⟩
def susp : SuspensionFacts := ⟨true, false, false, true, false⟩
#guard maySuspend susp
#guard !maySuspend { susp with heard := false }
#guard !maySuspend { susp with measuresTaken := true }
#guard !maySuspend { susp with seriousDeficiency := false }

/-! ## Corrections and repayment (Arts. 46, 47, 49) -/

#guard reallocatedToProgramme .national false
#guard !reallocatedToProgramme .commission false
#guard !reallocatedToProgramme .national true
def breach : Breach := ⟨true, false, true, false, false⟩
#guard correctionPossible breach
#guard !correctionPossible { breach with declared := false }
#guard !correctionPossible { breach with riskSelection := false }
-- Final payment on 10 May 2017; findings notified on 10 May 2020 (exactly 36 months) or a day later.
#guard !refusalBarred ⟨2017, 5, 10⟩ ⟨2020, 5, 10⟩
#guard refusalBarred ⟨2017, 5, 10⟩ ⟨2020, 5, 11⟩
#guard recoveryDueDate ⟨2019, 12, 5⟩ == ⟨2020, 2, 29⟩
#guard recoveryDueDate ⟨2021, 1, 31⟩ == ⟨2021, 3, 31⟩
#guard lateInterestBp 0 == 150
#guard lateDays ⟨2020, 2, 29⟩ ⟨2020, 3, 10⟩ == 10

/-! ## Decommitment (Arts. 50 to 52) -/

#guard decommitDeadline .y2014 2015 false == some ⟨2018, 2, 15⟩
#guard decommitDeadline .y2014 2016 true == some ⟨2019, 3, 1⟩
#guard decommitDeadline .y2014 2018 false == some ⟨2021, 2, 15⟩
#guard decommitDeadline .y2014 2014 false == none
#guard decommitDeadline .y2014 2019 false == none
#guard decommitDeadline .y2015 2015 false == none
#guard decommitDeadline .y2015 2016 false == some ⟨2019, 2, 15⟩

-- Commitments: EUR 12 million in 2014, EUR 10 million in each later year.
def commit (y : Nat) : Nat := if y = 2014 then 1200000000 else 1000000000
#guard spreadShare .y2014 commit == 200000000
#guard decommitBase .y2014 commit 2015 == 1200000000
#guard decommitBase .y2014 commit 2014 == 1200000000
#guard spreadShare .y2015 commit == 200000000
#guard decommitBase .y2015 commit 2015 == 1000000000
-- EUR 9 million covered, EUR 1 million suspended by legal proceedings: EUR 2 million lost.
#guard decommitAmount .y2014 commit 2015 900000000 100000000 == 200000000
#guard decommitAmount .y2014 commit 2015 1300000000 0 == 0
#guard decommitAmount .y2014 commit 2019 0 0 == 0
#guard additionalAllocationCommitYear 2018 == some 2019
#guard art50_5Deadline == ⟨2024, 12, 30⟩
#guard EuLaw.Time.Reg1182_71.periodEndDate [] eligibilityEnd (.months 6) == art50_5Deadline
#guard closureDecommitmentAlt 500000 (some ⟨2024, 12, 31⟩) == 0
#guard closureDecommitment 500000 (some ⟨2024, 12, 30⟩) == 0
#guard closureDecommitment 500000 (some ⟨2024, 12, 31⟩) == 500000
#guard closureDecommitment 500000 none == 500000
#guard exceptionRequests 0 == 1
#guard exceptionRequests 3 == 3
#guard decommitObservationsDeadline ⟨2018, 2, 20⟩ == ⟨2018, 4, 20⟩
#guard decommitLatest ⟨2018, 4, 20⟩ == ⟨2019, 1, 20⟩
#guard reducedContribution contribution 200000000 == 9800000000

/-! ## Reporting and evaluation (Arts. 54, 57) -/

#guard annualReportDeadline 2016 == some ⟨2016, 3, 31⟩
#guard annualReportDeadline 2023 == some ⟨2023, 3, 31⟩
#guard annualReportDeadline 2024 == none
#guard annualReportCovers 2016 == [2014, 2015]
#guard annualReportCovers 2020 == [2019]
-- Report received on Monday 30 March 2020: the 15 working days end on Monday 20 April 2020
-- (no holidays given).
#guard deemedAdmissible [] ⟨2020, 3, 30⟩ none
#guard !deemedAdmissible [] ⟨2020, 3, 30⟩ (some ⟨2020, 4, 20⟩)
#guard deemedAdmissible [] ⟨2020, 3, 30⟩ (some ⟨2020, 4, 21⟩)
-- With Easter Monday 13 April 2020 as a holiday, a notice on 21 April 2020 is in time.
#guard !deemedAdmissible [⟨2020, 4, 13⟩] ⟨2020, 3, 30⟩ (some ⟨2020, 4, 21⟩)
#guard deemedAccepted ⟨2020, 3, 30⟩ (some ⟨2020, 5, 31⟩)
#guard !deemedAccepted ⟨2020, 3, 30⟩ (some ⟨2020, 5, 30⟩)
#guard replyDeadline ⟨2020, 5, 30⟩ == ⟨2020, 8, 30⟩
#guard msExPostEvaluation == ⟨2024, 12, 31⟩
#guard commissionExPostEvaluation == ⟨2025, 6, 30⟩

/-! ## Committee (Art. 59) -/

#guard mayAdoptWithoutOpinion 14 4
#guard mayAdoptWithoutOpinion 47 6
#guard !mayAdoptWithoutOpinion 6 2
#guard !mayAdoptWithoutOpinion 27 5

end EuLaw.Programmes.HomeAffairsFunds2014.Tests
