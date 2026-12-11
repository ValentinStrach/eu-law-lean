import EuLawLean.Finance.SFTR

/-!
# Tests for the SFTR module (Regulation (EU) 2015/2365, consolidated 9 January 2024)

Realistic cases: the phase-in of reporting for a bank, a CCP, an insurer and a corporate, T+1
reporting around a weekend and Christmas, backloading of outstanding repos, the allocation of
reporting between a bank and corporates of various sizes, records, a trade repository
application, fund disclosures with the Annex maturity buckets, reuse of collateral and the
maximum fines.
-/

namespace EuLaw.Finance.SFTR.Tests

open EuLaw.Time EuLaw.Finance.SFTR

/-- Test fixture: illustrative entry into force of the delegated act under Art. 4(9) (an input,
    not a checked figure). -/
def rts : Date := ⟨2019, 4, 11⟩

/-- Test fixture (Art. 4(1)): Christmas Day 2026 as the only holiday. -/
def xmas : List Date := [⟨2026, 12, 25⟩]

/-! ## Entry into force and phase-in (Art. 33) -/

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2016, 1, 12⟩
-- A credit institution reports 12 months after the delegated act, a CCP 15, an insurer 18.
#guard reportingFrom rts (.financial .creditInstitution false) == ⟨2020, 4, 11⟩
#guard reportingFrom rts (.financial .ccp false) == ⟨2020, 7, 11⟩
#guard reportingFrom rts (.financial .insurance false) == ⟨2020, 10, 11⟩
#guard reportingFrom rts (.financial .iorp false) == ⟨2020, 10, 11⟩
-- A US broker-dealer operating as a third-country investment firm: same phase as a Union one.
#guard reportingFrom rts (.financial .investmentFirm true) == ⟨2020, 4, 11⟩
-- A corporate treasury: 21 months.
#guard reportingFrom rts .nonFinancial == ⟨2021, 1, 11⟩
-- Art. 14 for a fund launched in 2014, and for one launched in 2018.
#guard art14AppliesFrom true == ⟨2017, 7, 13⟩
#guard art14AppliesFrom false == ⟨2016, 1, 12⟩
#guard !esapRequired ⟨2029, 12, 31⟩ && esapRequired ⟨2030, 1, 10⟩

/-! ## Scope and exemptions (Art. 2) -/

-- A Frankfurt bank: in scope; a Singapore bank through its Paris branch: in scope.
#guard sftScope true false && sftScope false true
-- A New York fund reusing gilts pledged by a Dublin fund: caught for reuse only.
#guard reuseScope false false true && !sftScope false false
-- A repo with the Banque de France is not reported by the bank; one with the BIS is.
#guard !art4Applies true none true
#guard art4Applies true none false
#guard !art4Applies true (some .bis) false
#guard !art15Applies true (some .ukCentralBankOrDebtBody)
#guard art15Applies true none

/-! ## Transactions (Art. 3) -/

#guard Transaction.repo.isSFT && Transaction.marginLending.isSFT
#guard !Transaction.otherSecuredLoan.isSFT
#guard !Transaction.totalReturnSwap.isSFT && Transaction.totalReturnSwap.fundDisclosure
#guard !Use.liquidationOnDefault.isReuse && Use.rightOfUse.isReuse

/-! ## Reporting deadline (Art. 4(1)) -/

-- Repo concluded on Friday 11 December 2026: report by Monday 14 December.
#guard Date.ofDays (reportingDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 14⟩
-- Modification on Thursday 24 December 2026, Christmas a holiday: Monday 28 December.
#guard Date.ofDays (reportingDeadline xmas ⟨2026, 12, 24⟩) == ⟨2026, 12, 28⟩
-- Termination on Tuesday 15 December: Wednesday 16 December.
#guard Date.ofDays (reportingDeadline [] ⟨2026, 12, 15⟩) == ⟨2026, 12, 16⟩
#guard timely [] ⟨2026, 12, 11⟩ (Date.toDays ⟨2026, 12, 14⟩)
#guard !timely [] ⟨2026, 12, 11⟩ (Date.toDays ⟨2026, 12, 15⟩)
#guard recipient true == .tradeRepository && recipient false == .esma

/-! ## Backloading (Art. 4(1), second and third subparagraphs) -/

/-- Test fixture: the bank's date of application (Saturday 11 April 2020). -/
def app : Date := ⟨2020, 4, 11⟩
/-- Test fixture: a term repo concluded in January 2020, maturing at year end. -/
def longRepo : SFT := ⟨⟨2020, 1, 15⟩, some ⟨2020, 12, 31⟩, none⟩
/-- Test fixture: a term repo maturing at the end of June 2020. -/
def shortRepo : SFT := ⟨⟨2020, 1, 15⟩, some ⟨2020, 6, 30⟩, none⟩
/-- Test fixture: an open securities loan still running. -/
def openLoan : SFT := ⟨⟨2019, 11, 4⟩, none, none⟩
/-- Test fixture: an open securities loan recalled on 1 September 2020. -/
def recalledLoan : SFT := ⟨⟨2019, 11, 4⟩, none, some ⟨2020, 9, 1⟩⟩
/-- Test fixture: a repo terminated in March 2020. -/
def oldRepo : SFT := ⟨⟨2020, 1, 15⟩, some ⟨2020, 3, 16⟩, some ⟨2020, 3, 16⟩⟩
/-- Test fixture: a repo concluded after the date of application. -/
def newRepo : SFT := ⟨⟨2020, 5, 4⟩, some ⟨2020, 5, 5⟩, none⟩

#guard longRepo.reportable app
#guard !shortRepo.reportable app
#guard openLoan.reportable app
#guard !recalledLoan.reportable app
#guard !oldRepo.reportable app
#guard newRepo.reportable app
-- 190 days after 11 April 2020 is Sunday 18 October: deadline Monday 19 October.
#guard Date.ofDays (backloadingDeadline [] app) == ⟨2020, 10, 19⟩

/-! ## Who reports (Art. 4(3)) -/

/-- Test fixture: a family-owned manufacturer (EUR 20 m balance sheet, 30 m turnover, 100
    staff). -/
def smallCorp : EuLaw.Company.Accounting.Figures := ⟨20000000, 30000000, 100⟩
/-- Test fixture: a listed utility. -/
def largeCorp : EuLaw.Company.Accounting.Figures := ⟨100000000, 200000000, 1000⟩
/-- Test fixture: a corporate exceeding only the balance sheet criterion (2023 limits). -/
def oneCriterion : EuLaw.Company.Accounting.Figures := ⟨30000000, 40000000, 200⟩
/-- Test fixture: a corporate large under the 2013 limits but not under the 2023 ones. -/
def inflationCase : EuLaw.Company.Accounting.Figures := ⟨22000000, 45000000, 200⟩

#guard responsibleReporter .delegated2023 (.nfc smallCorp) true == .financialCounterparty
#guard responsibleReporter .delegated2023 (.nfc largeCorp) true == .itself
#guard responsibleReporter .delegated2023 (.nfc oneCriterion) true == .financialCounterparty
#guard responsibleReporter .original2013 (.nfc inflationCase) true == .itself
#guard responsibleReporter .delegated2023 (.nfc inflationCase) true == .financialCounterparty
-- Two corporates: each reports.
#guard responsibleReporter .delegated2023 (.nfc smallCorp) false == .itself
#guard responsibleReporter .delegated2023 (.ucits true) true == .managementCompany
#guard responsibleReporter .delegated2023 (.ucits false) true == .itself
#guard responsibleReporter .delegated2023 .aif true == .aifm
#guard responsibleReporter .delegated2023 .fc true == .itself

/-! ## Records, disclosure and equivalence (Arts. 4(4), 4(7), 21(2)) -/

#guard recordsUntil ⟨2026, 3, 31⟩ == ⟨2031, 3, 31⟩
#guard recordsUntil ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩
#guard !disclosureInfringes true true && disclosureInfringes true false
#guard deemedCompliant true true true && !deemedCompliant false true true

/-! ## Trade repositories (Arts. 5 to 8, 10, 19) -/

-- Application received Monday 2 February 2026: completeness by Monday 2 March.
#guard Date.ofDays (completenessDeadline [] ⟨2026, 2, 2⟩) == ⟨2026, 3, 2⟩
-- Notified complete on 2 March: decision by Monday 27 April.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 27⟩
-- Adopted on Monday 27 April: effective, and notified, by Monday 4 May.
#guard Date.ofDays (decisionEffective [] ⟨2026, 4, 27⟩) == ⟨2026, 5, 4⟩
#guard notificationDeadline [] ⟨2026, 4, 27⟩ == decisionEffective [] ⟨2026, 4, 27⟩
#guard Date.ofDays (recognitionCompletenessDeadline [] ⟨2026, 2, 2⟩) == ⟨2026, 3, 16⟩
#guard mustWithdraw false 6 false false && !mustWithdraw false 5 false false
#guard Authority.all.length == 14

/-! ## Fund disclosures (Arts. 13 and 14, Annex) -/

#guard art13Disclosure .ucitsManagementCompany .halfYearly ⟨2026, 6, 30⟩ true
#guard !art13Disclosure .aifm .halfYearly ⟨2026, 6, 30⟩ true
#guard art13Disclosure .aifm .annual ⟨2026, 12, 31⟩ true
#guard !art13Disclosure .ucitsInvestmentCompany .annual ⟨2016, 12, 31⟩ true

/-- Test fixture: reporting date of an annual report. -/
def ref : Date := ⟨2026, 12, 11⟩

#guard maturityBucket ref (some ref) == .lessThanOneDay
#guard maturityBucket ref (some ⟨2026, 12, 14⟩) == .oneDayToOneWeek
#guard maturityBucket ref (some ⟨2026, 12, 18⟩) == .oneDayToOneWeek
#guard maturityBucket ref (some ⟨2026, 12, 19⟩) == .oneWeekToOneMonth
#guard maturityBucket ref (some ⟨2027, 1, 11⟩) == .oneWeekToOneMonth
#guard maturityBucket ref (some ⟨2027, 1, 12⟩) == .oneToThreeMonths
#guard maturityBucket ref (some ⟨2027, 6, 30⟩) == .threeMonthsToOneYear
#guard maturityBucket ref (some ⟨2028, 1, 3⟩) == .aboveOneYear
#guard maturityBucket ref none == .openMaturity

-- A 2015 UCITS prospectus of July 2017 listing all twelve Section B items: compliant.
#guard art14Compliant true ⟨2017, 7, 20⟩ true true SectionB.all
-- The same prospectus without the return-sharing policy: in breach.
#guard !art14Compliant true ⟨2017, 7, 20⟩ true true (SectionB.all.filter (· != .returnSharing))
-- In March 2017 Art. 14 did not yet apply to that fund.
#guard art14Compliant true ⟨2017, 3, 1⟩ true false []

/-! ## Reuse (Art. 15) -/

/-- Test fixture: a prime broker reusing a hedge fund's pledged collateral, properly. -/
def primeBroker : ReuseFacts :=
  ⟨.securityWithRightOfUse, true, true, true, true, true, false, false⟩
/-- Test fixture: the same without the written risk disclosure on default. -/
def noDefaultWarning : ReuseFacts := { primeBroker with informedOfDefault := false }
/-- Test fixture: a Union pair evidencing reuse by internal records only. -/
def booksOnly : ReuseFacts := { primeBroker with transferredFromAccount := false, otherEvidence := true }
/-- Test fixture: a third-country pair with a New York account, evidenced by other means. -/
def nyAccount : ReuseFacts := { booksOnly with thirdCountryAccount := true }

#guard reuseLawful ⟨2026, 12, 11⟩ primeBroker
#guard !reuseLawful ⟨2026, 12, 11⟩ noDefaultWarning
#guard !reuseLawful ⟨2026, 12, 11⟩ booksOnly
#guard reuseLawful ⟨2026, 12, 11⟩ nyAccount
-- Before 13 July 2016 Art. 15 did not apply.
#guard reuseLawful ⟨2016, 7, 12⟩ noDefaultWarning
#guard !reuseLawful ⟨2016, 7, 13⟩ noDefaultWarning

/-! ## Sanctions (Arts. 17, 22, 26, 27) -/

-- A bank with EUR 2 billion turnover failing to report: at least EUR 200 million.
#guard minimumMaximum .legal .art4 (eur 2000000000) 0 == eur 200000000
-- A small broker (EUR 20 million turnover) breaching Art. 15: EUR 15 million.
#guard minimumMaximum .legal .art15 (eur 20000000) 0 == eur 15000000
-- The same for Art. 4: EUR 5 million.
#guard minimumMaximum .legal .art4 (eur 20000000) 0 == eur 5000000
-- A trader who gained EUR 10 million: EUR 30 million.
#guard minimumMaximum .natural .art15 0 (eur 10000000) == eur 30000000
#guard minimumMaximum .natural .art4 0 0 == eur 5000000
#guard mayRelyOnCriminalLaw (some ⟨2010, 1, 1⟩) && !mayRelyOnCriminalLaw (some ⟨2018, 1, 13⟩)
#guard !mayRelyOnCriminalLaw none
#guard sftEnforceable true true && !compensationRight true
#guard mayRefuseCooperation true false && !mayRefuseCooperation false false
#guard publishedUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩
#guard appealForInaction ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false
#guard !appealForInaction ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false
#guard !appealForInaction ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ true

end EuLaw.Finance.SFTR.Tests
