import EuLawLean.Finance.Securitisation

/-!
# Tests for the Securitisation Regulation module (Regulation (EU) 2017/2402, consolidated 9 April 2021)

Realistic cases: an RMBS with three tranches and its loss waterfall, an NPE securitisation, a
retail sale, the five retention options of Art. 6(3) on a EUR 1 billion pool, due diligence of a
pension fund, reporting and consultation deadlines, a resecuritisation for a winding-up, credit
impaired debtors, an STS auto ABS, a trade receivables ABCP programme, an STS synthetic SME
securitisation with collateral and termination rights, the ESMA notification and the maximum
fines.
-/

namespace EuLaw.Finance.Securitisation.Tests

open EuLaw.Time EuLaw.Finance.Securitisation

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Dates (Arts. 43 and 48) -/

-- Published 28 December 2017, in force 17 January 2018, applicable 1 January 2019.
#guard inForce == ⟨2018, 1, 17⟩
#guard applies ⟨2019, 1, 1⟩
#guard !applies ⟨2018, 12, 31⟩
-- Art. 43(5): a 2015 RMBS stays under the former due-diligence rules.
#guard legacyDueDiligence ⟨2015, 6, 1⟩ false
-- A 2009 deal is outside Art. 43(5) unless exposures were added after 2014.
#guard !legacyDueDiligence ⟨2009, 6, 1⟩ false
#guard legacyDueDiligence ⟨2009, 6, 1⟩ true
#guard !legacyDueDiligence ⟨2020, 6, 1⟩ true

/-! ## Definition and loss allocation (Art. 2) -/

-- RMBS: first loss EUR 50 million, mezzanine 100 million, senior 850 million.
/-- Test fixture (Art. 2(1)). -/
def rmbs : Scheme := ⟨[mio 50, mio 100, mio 850], true, true, false⟩
/-- Test fixture (Art. 2(1)(c)): a specialised lending (project finance) facility. -/
def projectFinance : Scheme := ⟨[mio 50, mio 100], true, true, true⟩
/-- Test fixture (Art. 2(1)): a single-tranche pass-through. -/
def passThrough : Scheme := ⟨[mio 1000], true, false, false⟩

#guard rmbs.isSecuritisation
#guard !projectFinance.isSecuritisation
#guard !passThrough.isSecuritisation
-- A loss of EUR 120 million wipes out the first loss tranche and hits the mezzanine.
#guard allocateLosses [mio 50, mio 100, mio 850] (mio 120) == [mio 50, mio 70, 0]
-- A loss of EUR 30 million stays in the first loss tranche.
#guard allocateLosses [mio 50, mio 100, mio 850] (mio 30) == [mio 30, 0, 0]
-- Art. 2(25): 92 % of NPEs is an NPE securitisation, 89 % is not.
#guard isNPESecuritisation (mio 920) (mio 1000)
#guard !isNPESecuritisation (mio 890) (mio 1000)
-- Art. 2(4) and Art. 8(4): a clean fully supported ABCP programme is not a resecuritisation.
#guard !isResecuritisation true true false false
#guard isResecuritisation true false false false
-- Art. 2(12): an AIFM outside the Union is not an institutional investor.
#guard InvestorKind.institutional .iorp
#guard !InvestorKind.institutional (.aifm false)

/-! ## Retail clients (Art. 3) -/

/-- Test fixture (Art. 3): portfolio EUR 400 000, EUR 20 000 already in securitisations,
    buying EUR 15 000. -/
def retailOk : RetailSale := ⟨true, true, true, eur 400000, eur 20000, eur 15000⟩
/-- Test fixture (Art. 3(2)): the same client buying EUR 5 000. -/
def retailSmallTicket : RetailSale := ⟨true, true, true, eur 400000, eur 20000, eur 5000⟩
/-- Test fixture (Art. 3(2)): a client with EUR 2 million, no cap. -/
def retailWealthy : RetailSale := ⟨true, true, true, eur 2000000, eur 500000, eur 300000⟩
/-- Test fixture (Art. 3(1)(c)): no report to the client. -/
def retailNoReport : RetailSale := ⟨true, true, false, eur 2000000, 0, eur 50000⟩

#guard retailOk.allowed
#guard !retailSmallTicket.allowed
#guard retailWealthy.allowed
#guard !retailNoReport.allowed

/-! ## SSPEs (Art. 4) -/

/-- Test fixture (Art. 4): a third country with an OECD information agreement, on no list. -/
def cooperative : ThirdCountry := ⟨false, false, true⟩
/-- Test fixture (Art. 4(aa)): a third country on Annex I of the EU tax list. -/
def annexICountry : ThirdCountry := ⟨false, true, true⟩

#guard sspeLocationAllowed none
#guard sspeLocationAllowed (some cooperative)
#guard !sspeLocationAllowed (some annexICountry)
#guard investorTaxNotification ⟨2022, 1, 10⟩ true
#guard !investorTaxNotification ⟨2021, 4, 9⟩ true

/-! ## Risk retention (Art. 6) on a EUR 1 billion pool -/

-- (a) Vertical slice: 5 % of each tranche.
/-- Test fixture (Art. 6(3)(a)). -/
def vertical : Retention := .verticalSlice [(mio 800, mio 40), (mio 150, eur 7500000), (mio 50, eur 2500000)]
/-- Test fixture (Art. 6(3)(a)): the mezzanine slice is 4.9 %. -/
def verticalShort : Retention := .verticalSlice [(mio 800, mio 40), (mio 150, eur 7350000), (mio 50, eur 2500000)]
#guard vertical.qualifies
#guard !verticalShort.qualifies
-- (b) Seller's share in a credit card master trust, revolving only.
/-- Test fixture (Art. 6(3)(b)). -/
def sellersShareCards : Retention := .sellersShare true [(mio 600, mio 30), (mio 400, mio 20)]
#guard sellersShareCards.qualifies
#guard !(Retention.sellersShare false [(mio 600, mio 30), (mio 400, mio 20)]).qualifies
-- (c) Random selection: EUR 25 million out of 2 000 loans; with 80 loans it fails.
#guard (Retention.randomSelection (mio 500) (mio 25) 2000 true).qualifies
#guard !(Retention.randomSelection (mio 500) (mio 25) 80 true).qualifies
-- (d) First loss tranche of EUR 30 million topped up with EUR 20 million of mezzanine.
#guard (Retention.firstLossTranche (mio 1000) (mio 30) (mio 20) true true).qualifies
#guard !(Retention.firstLossTranche (mio 1000) (mio 30) 0 true false).qualifies
-- A first loss tranche of 6 % needs no top-up.
#guard (Retention.firstLossTranche (mio 1000) (mio 60) 0 true false).qualifies
-- (e) First loss exposure of 5 % of every loan.
#guard (Retention.firstLossExposure [(mio 2, eur 100000), (mio 3, eur 150000)]).qualifies
#guard !(Retention.firstLossExposure [(mio 2, eur 100000), (mio 3, eur 140000)]).qualifies
-- Art. 6(3a): NPE pool EUR 1 billion bought at 40 %, plus EUR 50 million performing.
#guard npeBase (mio 1000) (mio 600) (mio 50) == mio 450
#guard (Retention.verticalSlice [(npeBase (mio 1000) (mio 600) (mio 50), eur 22500000)]).qualifies
-- Art. 6(2): a 7-year deal is measured over 4 years.
#guard selectionHorizonYears 7 == 4

/-- Test fixture (Art. 6(1)): no agreement, the originator retains, not hedged. -/
def arrangementBank : RetentionArrangement := ⟨none, false, false, false, false, false, vertical⟩
/-- Test fixture (Art. 6(1)): the retained slice is hedged with a CDS. -/
def arrangementHedged : RetentionArrangement := ⟨none, false, false, true, false, false, vertical⟩
/-- Test fixture (Art. 6(1), fourth subparagraph): a servicer retains in an NPE deal. -/
def arrangementServicer : RetentionArrangement := ⟨some .servicer, false, false, false, true, true, vertical⟩
#guard arrangementBank.retainer == .originator
#guard arrangementBank.ok
#guard !arrangementHedged.ok
#guard arrangementServicer.ok
-- A sole-purpose vehicle cannot retain as originator.
#guard !(RetentionArrangement.ok ⟨none, true, false, false, false, false, vertical⟩)
-- Art. 6(5) and (6): exemptions.
#guard !retentionRequired (some .centralGovernmentOrBank) false
#guard !retentionRequired (some (.institution 20)) false
#guard retentionRequired (some (.institution 100)) false
#guard retentionRequired (some (.regionalLocalOrPSE false)) false
#guard !retentionRequired none true
#guard retentionRequired none false

/-! ## Due diligence (Art. 5) -/

/-- Test fixture (Art. 5): a pension fund buying an RMBS of a Union bank. -/
def pensionFundCheck : DueDiligence :=
  { location := .unionInstitution, creditGrantingSound := false, retention := vertical,
    retentionDisclosed := true, art7Information := true, npe := false, npeSelectionSound := false,
    riskAssessment := true, stsNotified := true, stsComplianceAssessed := true }
/-- Test fixture (Art. 5(1)(b) and (d)): a third-country originator retaining 4.9 %. -/
def thirdCountryCheck : DueDiligence :=
  { pensionFundCheck with
    location := .thirdCountry, creditGrantingSound := true, retention := verticalShort }
#guard pensionFundCheck.mayHold
#guard !thirdCountryCheck.mayHold
#guard !({ pensionFundCheck with location := .unionOther } : DueDiligence).mayHold
#guard responsibleParty true == .managingParty

/-! ## Reporting and records (Art. 7) -/

-- Interest paid on 20 January 2026: report by Friday 20 February 2026.
#guard Date.ofDays (reportDeadline [] ⟨2026, 1, 20⟩) == ⟨2026, 2, 20⟩
#guard reportingPeriodMonths true == 1
#guard reportingPeriodMonths false == 3
#guard recordsKeptUntil ⟨2030, 6, 15⟩ == ⟨2035, 6, 15⟩

/-! ## Resecuritisation (Art. 8) -/

-- A 2018 CDO squared is grandfathered.
#guard resecuritisationLawful true ⟨2018, 6, 1⟩ none false
-- A 2026 resecuritisation for a winding-up, with permission.
#guard resecuritisationLawful true ⟨2026, 3, 1⟩ (some .windingUp) true
#guard !resecuritisationLawful true ⟨2026, 3, 1⟩ (some .windingUp) false
#guard !resecuritisationLawful true ⟨2026, 3, 1⟩ none true
-- Consultation notified on Monday 2 November 2026: 60 days end on Friday 1 January 2027,
-- moved to Monday 4 January if 1 January is a holiday.
#guard Date.ofDays (consultationEnd [] ⟨2026, 11, 2⟩) == ⟨2027, 1, 1⟩
#guard Date.ofDays (consultationEnd [⟨2027, 1, 1⟩] ⟨2026, 11, 2⟩) == ⟨2027, 1, 4⟩

/-! ## Credit granting (Art. 9) -/

#guard (CreditGranting.ok ⟨true, false, false, false, false, false, false⟩)
#guard !(CreditGranting.ok ⟨true, false, false, true, false, false, false⟩)
#guard !(CreditGranting.ok ⟨true, false, false, false, true, false, false⟩)

/-! ## Credit-impaired debtors (Art. 20(11)) -/

/-- Test fixture (Art. 20(11)): a clean borrower. -/
def clean : Debtor := ⟨false, none, none, false, false, false, false⟩
/-- Test fixture (Art. 20(11)(a)(i) and (ii)): restructured 18 months ago, no new arrears,
    disclosed. -/
def restructuredOld : Debtor := ⟨false, none, some 18, false, true, false, false⟩
/-- Test fixture (Art. 20(11)(a)(i)): restructured 6 months ago. -/
def restructuredRecent : Debtor := ⟨false, none, some 6, false, true, false, false⟩
/-- Test fixture (Art. 20(11)(a)): insolvent two years before origination. -/
def insolvent : Debtor := ⟨false, some 24, none, false, false, false, false⟩
#guard !clean.excluded
#guard !restructuredOld.excluded
#guard restructuredRecent.excluded
#guard insolvent.excluded
#guard !({ insolvent with monthsSinceInsolvency := some 40 } : Debtor).excluded
#guard ({ clean with adverseRegistry := true } : Debtor).excluded

/-! ## STS auto ABS (Arts. 18 to 22) -/

/-- Test fixture (Art. 20): simplicity of a German auto loan ABS. -/
def autoSimplicity : SimplicityCriteria :=
  { trueSale := true, severeClawback := false, perfectionTriggers := true,
    repsAndWarranties := true, activePortfolioManagement := false, homogeneous := true,
    transferableSecurities := false, securitisationPositions := false,
    underwritingNoLessStringent := true, selfCertifiedResidential := false,
    debtors := [clean, restructuredOld], allPaidOnce := true, revolvingShortTerm := false,
    dependsOnAssetSale := false }
/-- Test fixture (Art. 21): standardisation, revolving for 12 months with all four triggers. -/
def autoStandardisation : StandardisationCriteria :=
  { arrangement := arrangementBank, hedgingDisclosed := true, nonHedgingDerivatives := false,
    complexRates := false, cashTrapping := false, sequentialAfterEnforcement := true,
    reversedSeniority := false, automaticLiquidation := false, nonSequential := true,
    revertsToSequential := true, revolving := true, triggers := requiredNonABCP,
    documentation := true, servicerExpertise := true }
/-- Test fixture (Art. 22): closing on 10 March 2026, final documents on 25 March. -/
def autoTransparency : TransparencyCriteria :=
  { historicalDataYears := 7, externalVerification := true, cashFlowModel := true,
    residentialOrAuto := true, environmentalInfo := true, closing := ⟨2026, 3, 10⟩,
    finalDocsDay := (⟨2026, 3, 25⟩ : Date).toDays }
/-- Test fixture (Art. 19). -/
def autoABS : NonABCP := ⟨true, false, autoSimplicity, autoStandardisation, autoTransparency⟩

#guard autoABS.isSTS []
-- Final documents one day late.
#guard !({ autoABS with transparency := { autoTransparency with finalDocsDay := (⟨2026, 3, 26⟩ : Date).toDays } } : NonABCP).isSTS []
-- Only four years of data.
#guard !({ autoABS with transparency := { autoTransparency with historicalDataYears := 4 } } : NonABCP).isSTS []
-- A recently restructured borrower in the pool.
#guard !({ autoABS with simplicity := { autoSimplicity with debtors := [clean, restructuredRecent] } } : NonABCP).isSTS []
-- Revolving without the value trigger of Art. 21(6)(c).
#guard !({ autoABS with standardisation := { autoStandardisation with triggers := [.creditDeterioration, .insolvencyEvent, .insufficientNewExposures] } } : NonABCP).isSTS []
-- A synthetic deal is not STS under Section 1.
#guard !({ autoABS with traditional := false } : NonABCP).isSTS []
#guard mayUseSTSDesignation true true true true
#guard !mayUseSTSDesignation true true false true

/-! ## STS ABCP (Arts. 23 to 26) -/

/-- Test fixture (Art. 24): trade receivables, 4 months WAL, 9 months residual maturity. -/
def tradeReceivables : ABCPTransaction :=
  { core := true, debtors := [clean], allPaidOnce := true, revolvingShortTerm := true,
    dependsOnAssetSale := false, assetClass := .tradeOrShortTermReceivables, walMonths := 4,
    maxResidualMonths := 9, mortgageLoans := false, historicalDataYears := 3, revolving := true,
    triggers := requiredABCP, amount := mio 970 }
/-- Test fixture (Art. 24(15)): auto leases, 30 months WAL, 70 months residual maturity. -/
def autoLeases : ABCPTransaction :=
  { tradeReceivables with
    assetClass := .autoOrEquipmentLeases, walMonths := 30,
    maxResidualMonths := 70, historicalDataYears := 5, amount := mio 30 }
#guard tradeReceivables.isSTS
#guard autoLeases.isSTS
-- Consumer loans with an 18-month WAL fail the one-year limit.
#guard !({ tradeReceivables with assetClass := .other, walMonths := 18, historicalDataYears := 5 } : ABCPTransaction).isSTS
-- Trade receivables data of 3 years suffice, other assets need 5.
#guard !({ tradeReceivables with assetClass := .other } : ABCPTransaction).isSTS

/-- Test fixture (Art. 25): the sponsoring bank. -/
def bankSponsor : Sponsor := ⟨true, true, true, true, sellersShareCards⟩
/-- Test fixture (Art. 26(1)): EUR 30 million of auto leases temporarily in breach of
    Art. 24(10). -/
def leasesInBreach : ABCPTransaction := { autoLeases with allPaidOnce := false, revolvingShortTerm := false }
/-- Test fixture (Art. 26). -/
def programme : ABCPProgramme :=
  { sponsor := bankSponsor, transactions := [tradeReceivables, leasesInBreach], walMonths := 6,
    resecuritisation := false, secondLayer := false, discretionaryMaturityClauses := false,
    hedgingDisclosed := true, documentation := true, servicerExpertise := true }
-- 3 % in breach: still STS.
#guard nonCompliantAmount programme.transactions == mio 30
#guard programme.isSTS
-- 6 % in breach: not STS.
#guard !({ programme with transactions := [{ tradeReceivables with amount := mio 940 }, { leasesInBreach with amount := mio 60 }] } : ABCPProgramme).isSTS
-- Programme WAL of 30 months.
#guard !({ programme with walMonths := 30 } : ABCPProgramme).isSTS

/-! ## STS on-balance-sheet SME securitisation (Arts. 26a to 26e) -/

/-- Test fixture (Art. 26e(10)(a)): Bunds maturing on 15 March, next payment on 20 March. -/
def bunds : Collateral := .zeroRwDebt ⟨2026, 1, 20⟩ ⟨2026, 3, 15⟩ ⟨2026, 3, 20⟩ true true
#guard bunds.eligible
-- Maturing after the next payment date.
#guard !(Collateral.zeroRwDebt ⟨2026, 1, 20⟩ ⟨2026, 3, 25⟩ ⟨2026, 3, 20⟩ true true).eligible
#guard (Collateral.originatorCash 2 true false).eligible
#guard !(Collateral.originatorCash 2 false false).eligible
#guard (Collateral.originatorCash 3 true true).eligible
#guard !(Collateral.thirdPartyCash 4).eligible

/-- Test fixture (Art. 26e(3)): premiums contingent on the performing amount. -/
def premiums : Premiums := ⟨true, false, false, false, false⟩
/-- Test fixture (Art. 26e(7)): IRB bank committing EUR 4 million a year, EL EUR 5 million. -/
def ses : ExcessSpread := ⟨true, true, mio 4, mio 5, true⟩
/-- Test fixture (Arts. 26b to 26e): an SME loan portfolio protected by a credit linked note. -/
def smeSynthetic : OnBalanceSheet :=
  { originatorAuthorisedInUnion := true, coreBusiness := true, onBalanceSheet := true,
    furtherHedging := false, crmArt249 := true, assetCriteria := true, debtors := [clean],
    allPaidOnce := true, paymentException := false, arrangement := arrangementBank,
    nonSequential := true, triggers := ⟨true, 1, 1⟩, revolving := true,
    revolvingTriggers := requiredOnBalanceSheet, standardisationOther := true,
    historicalDataYears := 5, externalVerification := true, cashFlowModel := true,
    closing := ⟨2026, 3, 10⟩, finalDocsDay := (⟨2026, 3, 20⟩ : Date).toDays,
    protection := .collateralised true .originatorCLN, extensionMonths := 24,
    premiums := premiums, verificationAgent := true, excessSpread := some ses }
#guard smeSynthetic.isSTS []
-- A 30-month workout extension.
#guard !({ smeSynthetic with extensionMonths := 30 } : OnBalanceSheet).isSTS []
-- Upfront premium outside a counter-guaranteed national scheme.
#guard !({ smeSynthetic with premiums := { premiums with upfront := true } } : OnBalanceSheet).isSTS []
#guard ({ smeSynthetic with premiums := { premiums with upfront := true, nationalSchemeCounterGuaranteed := true } } : OnBalanceSheet).isSTS []
-- Excess spread above the one-year expected loss.
#guard !({ smeSynthetic with excessSpread := some { ses with committedPerYear := mio 6 } } : OnBalanceSheet).isSTS []
-- Only one forward-looking trigger missing.
#guard !({ smeSynthetic with triggers := ⟨true, 1, 0⟩ } : OnBalanceSheet).isSTS []
-- Retention by a sponsor.
#guard !({ smeSynthetic with arrangement := { arrangementBank with agreed := some .sponsor } } : OnBalanceSheet).isSTS []
-- Credit event on 15 June 2026: interim payment by Tuesday 15 December 2026.
#guard Date.ofDays (interimPaymentDeadline [] ⟨2026, 6, 15⟩) == ⟨2026, 12, 15⟩
#guard interimPaymentMin (mio 3) (mio 4) == mio 4
-- Downgrade on 1 April 2026: nine months end on Friday 1 January 2027 (no holiday given).
#guard Date.ofDays (collateralTransferDeadline [] ⟨2026, 4, 1⟩) == ⟨2027, 1, 1⟩
-- Time call after 36 months with a 30-month WAL; not after 24.
#guard (OriginatorTermination.timeCall 36 30).permitted
#guard !(OriginatorTermination.timeCall 24 30).permitted
#guard !(OriginatorTermination.investorNotEligible false).permitted
#guard !OriginatorTermination.other.permitted
#guard InvestorTermination.permitted .premiumNotPaid
#guard !InvestorTermination.permitted .other
#guard legacyOnBalanceSheet ⟨2020, 12, 1⟩

/-! ## Notification (Art. 27) -/

#guard notifier .nonABCP == .originatorAndSponsorJointly
#guard notifier .abcpTransaction == .sponsorOnly
#guard notifier .onBalanceSheet == .originatorOnly
#guard needsCreditGrantingConfirmation .unionOther
#guard !needsCreditGrantingConfirmation .unionInstitution

/-! ## Sanctions (Art. 32) -/

-- A bank with EUR 200 million turnover: 10 % = EUR 20 million.
#guard maxPecuniary .legal (mio 200) 0 == mio 20
-- A small originator with EUR 20 million turnover: EUR 5 million.
#guard maxPecuniary .legal (mio 20) 0 == mio 5
-- A benefit of EUR 15 million: EUR 30 million.
#guard maxPecuniary .legal (mio 20) (mio 15) == mio 30
#guard maxPecuniary .natural 0 0 == mio 5
#guard Measure.available .misleadingNotification .stsNotificationBan
#guard !Measure.available .retention .stsNotificationBan
#guard Measure.available .thirdPartyChanges .authorisationWithdrawal
#guard !Measure.available .transparency .authorisationWithdrawal
#guard Infringement.article .retention == "Art. 6"

end EuLaw.Finance.Securitisation.Tests
