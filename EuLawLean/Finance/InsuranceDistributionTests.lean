import EuLawLean.Finance.InsuranceDistribution

/-!
# Tests for the Insurance Distribution Directive module (Directive (EU) 2016/97, consolidated 9 October 2024)

Realistic cases: an electronics retailer selling extended warranties, a travel agency selling
cancellation cover, a bank selling payment protection insurance, the group policy seller of
C-633/20, registration and passport deadlines, training hours, professional indemnity cover and
financial capacity, pre-contractual disclosures, the IPID, the medium of information, and the
sale of unit-linked contracts with and without advice.
-/

namespace EuLaw.Finance.InsuranceDistribution.Tests

open EuLaw.Time EuLaw.Finance.InsuranceDistribution

/-! ## Dates (Arts. 40a to 45) -/

-- Published on 2 February 2016, in force on the twentieth day following: 22 February 2016.
#guard inForce == ⟨2016, 2, 22⟩
#guard applicationDate == ⟨2018, 10, 1⟩
-- The fourth EIOPA report (k = 3) was due on 23 February 2026.
#guard eiopaReportDeadline 3 == ⟨2026, 2, 23⟩
-- ESAP: not yet on 31 December 2029, from 10 January 2030.
#guard !esapApplies ⟨2029, 12, 31⟩
#guard esapApplies ⟨2030, 1, 10⟩

/-! ## Roles (Art. 2) -/

/-- Test fixture (Art. 2(1)(4)): an electronics retailer selling extended warranties. -/
def retailer : Person :=
  { insurer := false, creditOrInvestmentFirm := false, remunerated := true, distributes := true,
    principalActivityOther := true, onlyComplementary := true,
    lifeOrLiabilityNotComplementary := false, policyholder := false }

/-- Test fixture (Art. 2(1)(4)): a bank selling payment protection insurance with loans. -/
def bank : Person := { retailer with creditOrInvestmentFirm := true }

/-- Test fixture (Art. 2(1)(4)(c)): a car rental company also selling stand-alone liability
    cover. -/
def rentalWithLiability : Person := { retailer with lifeOrLiabilityNotComplementary := true }

/-- Test fixture (Art. 2(1)(3)): an insurance broker. -/
def broker : Person := { retailer with principalActivityOther := false, onlyComplementary := false }

/-- Test fixture (Art. 2(1)(6)): an insurance undertaking. -/
def insurer : Person := { retailer with insurer := true }

#guard retailer.role == .ancillaryIntermediary
#guard bank.role == .insuranceIntermediary
#guard rentalWithLiability.role == .insuranceIntermediary
#guard broker.role == .insuranceIntermediary
#guard insurer.role == .insuranceUndertaking
-- Without remuneration, the retailer is not a distributor.
#guard ({ retailer with remunerated := false }).role == .notDistributor
-- C-633/20: the seller of memberships of its group policy is an insurance intermediary.
#guard groupPolicySeller.role == .insuranceIntermediary

-- Art. 2(1)(1) and 2(2): a comparison site where no contract can be concluded is not
-- distribution; once the customer can conclude, it is.
#guard !(Activity.comparisonWebsite false).isDistribution
#guard (Activity.comparisonWebsite true).isDistribution
#guard !Activity.lossAdjusting.isDistribution
#guard !(Activity.productInformation false).isDistribution

/-! ## The ancillary exemption (Art. 1(3)) -/

/-- Test fixture (Art. 1(3)(a)(i)): a three-year extended warranty on a television, EUR 149 per
    year. -/
def warranty : AncillaryCase := ⟨.good, .breakdownLossDamage, eur 149, eur 149⟩

/-- Test fixture (Art. 1(3)(b)): a premium extended warranty at EUR 650 per year. -/
def dearWarranty : AncillaryCase := ⟨.good, .breakdownLossDamage, eur 650, eur 650⟩

/-- Test fixture (Art. 1(3)(c)): cancellation cover for a two-week trip in July 2026, EUR 45
    per person (EUR 45 for 14 days is about EUR 1 173 a year). -/
def tripCover : AncillaryCase :=
  ⟨.service ⟨2026, 7, 10⟩ ⟨2026, 7, 24⟩, .nonUse, proRataAnnual (eur 45) 14, eur 45⟩

/-- Test fixture (Art. 1(3)(b)): baggage cover for a 135-day world tour, EUR 400 per person. -/
def worldTour : AncillaryCase :=
  ⟨.service ⟨2026, 2, 1⟩ ⟨2026, 6, 15⟩, .baggageOrTravel, proRataAnnual (eur 400) 135, eur 400⟩

#guard warranty.conditionsMet
#guard exempt retailer warranty
#guard !exempt retailer dearWarranty
-- The short trip passes the EUR 200 per person test although its annualised premium is high.
#guard proRataAnnual (eur 45) 14 == 117321
#guard exempt retailer tripCover
-- The world tour lasts more than three months: the EUR 600 test applies and fails.
#guard !worldTour.complement.shortService
#guard !exempt retailer worldTour
-- Exactly three months (1 March to 1 June) is still short; one day more is not.
#guard (Supplied.service ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩).shortService
#guard !(Supplied.service ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩).shortService
-- A bank is never exempt, even for a cheap complementary product.
#guard !exempt bank warranty
-- Exempt: only the Art. 1(4) duties remain, and no registration is required.
#guard (residualDuties retailer warranty).length == 3
#guard !registrationRequired retailer warranty
#guard registrationRequired retailer dearWarranty
-- Risks outside the Union.
#guard !applies broker warranty false
#guard applies broker warranty true

/-! ## Registration and passports (Arts. 3, 4 and 6) -/

-- Complete application on 15 September 2026: decision by Tuesday 15 December 2026.
#guard Date.ofDays (registrationDeadline [] ⟨2026, 9, 15⟩) == ⟨2026, 12, 15⟩
-- Services notification received on 30 January 2026: one month ends on Saturday
-- 28 February 2026, moved to Monday 2 March.
#guard Date.ofDays (servicesForwardDeadline [] ⟨2026, 1, 30⟩) == ⟨2026, 3, 2⟩
-- Branch: host authority received the file on 2 November 2026; it has until Wednesday
-- 2 December. Without a communication, the branch may start on 3 December.
#guard Date.ofDays (hostRulesDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 12, 2⟩
#guard !branchMayStart [] ⟨2026, 11, 2⟩ false ⟨2026, 12, 2⟩
#guard branchMayStart [] ⟨2026, 11, 2⟩ false ⟨2026, 12, 3⟩
-- Change of particulars notified on 1 March for 1 April: timely; on 2 March: too late.
#guard changeNoticeTimely ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩
#guard !changeNoticeTimely ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩
-- Holdings: 12 % is reported for registration, 10 % only to customers.
#guard holdingReportedForRegistration 1200
#guard !holdingReportedForRegistration 1000 && holdingRevealedToCustomer 1000

/-! ## Professional requirements (Art. 10) -/

#guard cpdCompliant .intermediaryEmployee 15 false
#guard !cpdCompliant .intermediary 12 true
#guard cpdCompliant .ancillary 4 true
#guard (annexI .ibip).length == 12 && (annexI .nonLife).length == 8 && (annexI .life).length == 9

/-- Test fixture (Art. 10(4)): a broker insured for EUR 1 600 000 per claim and
    EUR 2 400 000 a year. -/
def brokerPii : Pii := ⟨eur 1600000, eur 2400000, false⟩

#guard piiCompliant .insuranceIntermediary 0 brokerPii
-- EUR 1 500 000 per claim no longer suffices after the 2024 indexation.
#guard !piiCompliant .insuranceIntermediary 0 ⟨eur 1500000, eur 2400000, false⟩
-- A tied agent covered by its insurer.
#guard piiCompliant .insuranceIntermediary 0 ⟨0, 0, true⟩
-- Ancillary intermediary with a national level of EUR 100 000.
#guard piiCompliant .ancillaryIntermediary (eur 100000) ⟨eur 150000, eur 150000, false⟩

-- Financial capacity: EUR 300 000 of premiums gives the minimum EUR 23 480; EUR 1 000 000
-- gives 4 %, EUR 40 000.
#guard financialCapacity (eur 300000) == eur 23480
#guard financialCapacity (eur 1000000) == eur 40000
#guard customerMoneyProtected [.segregatedAccounts]
#guard !customerMoneyProtected []

-- Indexation: the next review is due by 31 December 2027; amounts rounded up to EUR 10.
#guard reviewDeadline 2 == ⟨2027, 12, 31⟩
#guard draftStandardsDeadline 2 == ⟨2028, 6, 30⟩
#guard roundUpTen (eur 23471) == eur 23480
#guard indexedAmount (eur 1000000) 1050000 == eur 1050000

/-! ## Information and conduct (Arts. 17 to 24) -/

-- A broker charging a fee: ten disclosures, including the amount of the fee.
#guard (requiredDisclosures .insuranceIntermediary false true).length == 10
#guard (requiredDisclosures .insuranceIntermediary false true).contains .feeAmount
#guard (requiredDisclosures .ancillaryIntermediary false false) ==
  [.identity, .complaints, .register, .remunerationNature]
#guard (requiredDisclosures .insuranceUndertaking false false).contains .employeeRemuneration
-- Large risks: none.
#guard requiredDisclosures .insuranceIntermediary true true == []
#guard remunerationBasis false true false == some .commission
#guard remunerationBasis true true false == some .combination
#guard namesRequired .tied && !namesRequired .fairAnalysis
#guard remunerationConflicts true true

-- Home insurance sold with advice: demands and needs, recommendation, information, IPID.
#guard preSaleSteps true true false ==
  [.demandsAndNeeds, .personalisedRecommendation, .productInformation, .ipid]
#guard ipidComplete "insurance product information document" ipidItems
#guard !ipidComplete "key information document" ipidItems
#guard !ipidComplete ipidTitle [.typeOfInsurance, .coverSummary]

/-- Test fixture (Art. 23): an online customer who gave an e-mail address and chose e-mail. -/
def onlineCustomer : MediumFacts := ⟨false, true, true, false, false, false, false⟩

#guard mediumAllowed .durableMedium onlineCustomer
#guard !mediumAllowed .website onlineCustomer
#guard mediumAllowed .website { onlineCustomer with consentedToWebsite := true, notified := true, accessible := true }
#guard paperCopyOnRequest .durableMedium && !paperCopyOnRequest .paper
#guard mustOfferSeparately .otherGoodOrService && !mustOfferSeparately .creditAgreement

/-! ## Insurance-based investment products (Arts. 26 to 30) -/

/-- Test fixture (Art. 2(1)(17)): a unit-linked life contract with a surrender value. -/
def unitLinked : Product := ⟨.other, true, true⟩

#guard unitLinked.isIbip
#guard chapterVIApplies .insuranceIntermediary unitLinked
#guard !chapterVIApplies .insuranceIntermediary ⟨.deathOrIncapacityOnly, false, false⟩

/-- Test fixture (Art. 30(3)): an online sale of a contract invested in two plain UCITS, at the
    customer's initiative, with the warning, in a Member State using the derogation. -/
def onlineUcits : IbipSale :=
  ⟨false, .mifidExposure [.ucits false, .ucits false] false, true, true, true, true⟩

#guard requiredAssessment onlineUcits == .none
-- The same with advice: suitability.
#guard requiredAssessment { onlineUcits with advice := true } == .suitability
-- Customer resident in a Member State without the derogation: appropriateness.
#guard requiredAssessment { onlineUcits with derogationUsed := false } == .appropriateness
-- A structured UCITS, or a structure hard to understand: appropriateness.
#guard requiredAssessment { onlineUcits with complexity := .mifidExposure [.ucits true] false } == .appropriateness
#guard requiredAssessment { onlineUcits with complexity := .mifidExposure [.ucits false] true } == .appropriateness
-- Sold on the distributor's initiative: appropriateness.
#guard requiredAssessment { onlineUcits with customerInitiative := false } == .appropriateness

#guard appropriatenessOutcome false true == .warnCannotDetermine
#guard appropriatenessOutcome true false == .warnNotAppropriate
#guard statementAfterConclusionAllowed true true true
#guard !statementAfterConclusionAllowed true true false
#guard conflictDisclosureRequired false

-- A third-party commission without detriment is permitted, unless the Member State bans it.
#guard inducementPermitted ⟨false, false, false, false⟩
#guard !inducementPermitted ⟨false, false, false, true⟩
#guard inducementPermitted ⟨true, false, false, true⟩
#guard !ibipInformationOwed true true && ibipInformationOwed true false

/-! ## Sanctions (Art. 33) -/

#guard (minimumMeasures .ibipConduct).length == 5
#guard minimumMeasures .unregistered == [.ceaseAndDesist, .withdrawal]
#guard legalPersonFixed == eur 5000000 && naturalPersonFixed == eur 700000

end EuLaw.Finance.InsuranceDistribution.Tests
