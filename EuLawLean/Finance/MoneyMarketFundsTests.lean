import EuLawLean.Finance.MoneyMarketFunds

/-!
# Tests for the Money Market Funds module (Regulation (EU) 2017/1131, consolidated 24.12.2024)

Realistic cases: dates of the Regulation, the forms of MMF, eligibility of commercial paper,
floating-rate notes, Treasury bills, ABCPs, deposits, derivatives, repos and reverse repos, the
diversification limits of a LVNAV and a VNAV fund, the portfolio rules of short-term and standard
funds, the LVNAV collar, liquidity fees, gates and suspensions, external support and reporting.
-/

namespace EuLaw.Finance.MoneyMarketFunds.Tests

open EuLaw.Time EuLaw.Finance.MoneyMarketFunds

/-! ## Dates (Arts. 5, 37, 44 and 47) -/

-- Entry into force on 20 July 2017, application from 21 July 2018.
#guard inForce == ⟨2017, 7, 20⟩
#guard !applies false ⟨2018, 7, 20⟩
#guard applies false ⟨2018, 7, 21⟩
#guard applies true ⟨2017, 7, 20⟩
-- AIF application complete on 2 March 2026: two months end on Saturday 2 May, moved to Monday.
#guard Date.ofDays (aifDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Request to the AIFM's authority on Tuesday 1 December 2026: answer by Tuesday 15 December.
#guard Date.ofDays (aifmResponseDeadline [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 15⟩
-- Third-quarter report: ESMA receives it by 30 October 2026.
#guard esmaTransmissionDeadline ⟨2026, 9, 30⟩ == ⟨2026, 10, 30⟩
-- Stress test on 15 January 2026: next by 15 July 2026; report kept until 15 January 2031.
#guard stressTestDue ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard stressReportKeptUntil ⟨2026, 1, 15⟩ == ⟨2031, 1, 15⟩
#guard creditReviewDue ⟨2026, 2, 28⟩ == ⟨2027, 2, 28⟩

/-! ## Forms and scope (Arts. 1 to 3, 6, 24(3) and 25(3)) -/

#guard Form.valid ⟨.lvnav, .shortTerm⟩
#guard Form.valid ⟨.vnav, .standard⟩
#guard !Form.valid ⟨.lvnav, .standard⟩
#guard !Form.valid ⟨.publicDebtCnav, .standard⟩

-- A UCITS cash fund with money market objectives calling itself "liquidity fund", unauthorised.
/-- Test fixture (Art. 6). -/
def shadowFund : Undertaking := ⟨true, true, true, false, false⟩
#guard shadowFund.inScope
#guard !shadowFund.art6Compliant
-- An authorised MMF may use the designation.
#guard ({ shadowFund with authorisedAsMMF := true, usesDesignation := true } : Undertaking).art6Compliant

-- Residual maturity of exactly 2 years is short-term; one day more is not.
#guard isShortTermAsset ⟨2026, 12, 11⟩ ⟨2028, 12, 11⟩
#guard !isShortTermAsset ⟨2026, 12, 11⟩ ⟨2028, 12, 12⟩
-- Public debt CNAV: 99,5 % in public debt, repos on it and cash.
#guard publicDebtShareOk 9950 10000
#guard !publicDebtShareOk 9949 10000

/-! ## Eligible assets (Arts. 9 to 16) -/

#guard AssetCategory.eligible .reverseRepo
#guard !AssetCategory.eligible .equity
#guard (Activity.shortSale .moneyMarketInstrument).prohibited
#guard !(Activity.shortSale .deposit).prohibited
#guard Activity.cashBorrowingOrLending.prohibited

/-- Test fixture: commercial paper issued 1 June 2026, maturing 1 May 2027 (334 days). -/
def cp : MMI := ⟨true, ⟨2026, 6, 1⟩, ⟨2027, 5, 1⟩, none, true, false⟩
/-- Test fixture: floating-rate note maturing 11 June 2028, next reset 11 March 2027. -/
def frn : MMI := ⟨true, ⟨2025, 12, 11⟩, ⟨2028, 6, 11⟩, some ⟨2027, 3, 11⟩, true, false⟩
/-- Test fixture: the same note at a fixed rate. -/
def fixedNote : MMI := { frn with nextReset := none }
/-- Test fixture: a German Treasury bill without internal assessment (Art. 10(3)). -/
def bubill : MMI := ⟨true, ⟨2026, 9, 16⟩, ⟨2027, 3, 17⟩, none, false, true⟩
/-- Test fixture: a corporate bill without favourable assessment. -/
def unratedCp : MMI := { cp with favourableAssessment := false }

#guard cp.eligible .shortTerm ⟨2026, 12, 11⟩
#guard !frn.eligible .shortTerm ⟨2026, 12, 11⟩
#guard frn.eligible .standard ⟨2026, 12, 11⟩
#guard !fixedNote.eligible .standard ⟨2026, 12, 11⟩
#guard bubill.eligible .shortTerm ⟨2026, 12, 11⟩
#guard !unratedCp.eligible .standard ⟨2026, 12, 11⟩

/-- Test fixture: an STS ABCP of 270 days. -/
def stsAbcp : Securitisation :=
  ⟨.sts, true, true, true, ⟨2026, 10, 1⟩, ⟨2027, 6, 28⟩, none, false, 0⟩
/-- Test fixture: an amortising STS auto-loan securitisation with a WAL of 20 months. -/
def autoAbs : Securitisation :=
  ⟨.sts, true, true, true, ⟨2025, 1, 15⟩, ⟨2030, 1, 15⟩, none, true, 610⟩
/-- Test fixture: an ABCP of a programme that is not fully supported. -/
def weakAbcp : Securitisation := { stsAbcp with kind := .abcp, programmeOk := false }

#guard stsAbcp.eligible .shortTerm ⟨2026, 12, 11⟩
#guard autoAbs.eligible .shortTerm ⟨2026, 12, 11⟩
#guard !({ autoAbs with walDays := 800 } : Securitisation).eligible .standard ⟨2026, 12, 11⟩
#guard !weakAbcp.eligible .shortTerm ⟨2026, 12, 11⟩

-- Deposits: 12 months is the limit.
#guard (Deposit.mk true ⟨2027, 12, 11⟩ true).eligible ⟨2026, 12, 11⟩
#guard !(Deposit.mk true ⟨2027, 12, 12⟩ true).eligible ⟨2026, 12, 11⟩

-- An OTC interest rate swap hedging fixed-rate paper, and an equity swap.
#guard (Derivative.mk .interestRate true true true true).eligible
#guard !(Derivative.mk .equity true true true true).eligible
#guard !(Derivative.mk .currency false false false false).eligible

-- Repos: seven working days, two days' notice; cash caps 10 % and 15 %.
#guard (Repo.mk 7 true true true 2).eligible
#guard !(Repo.mk 8 true true true 2).eligible
#guard repoCashOk 100 150 1000
#guard !repoCashOk 101 0 1000

/-- Test fixture: overnight reverse repo of 100 against 102 of corporate paper of one issuer. -/
def rr : ReverseRepo := ⟨1, 100, 102, true, false, false, [(102, false)], true, true⟩
-- NAV 1 000: 10,2 % per issuer is fine; on a NAV of 600 the 15 % cap is breached.
#guard rr.eligible 1000
#guard !rr.eligible 600
-- Government collateral (Art. 17(7)) is exempt from the 15 % cap.
#guard ({ rr with collateralByIssuer := [(102, true)] } : ReverseRepo).eligible 600
#guard !({ rr with collateralValue := 99 } : ReverseRepo).eligible 1000

-- Units of other MMFs: 5 % per fund, 17,5 % in total.
#guard mmfUnitsLimitsOk false [50, 50, 50, 25] 1000
#guard !mmfUnitsLimitsOk false [50, 50, 50, 50] 1000
#guard !mmfUnitsLimitsOk false [60] 1000
#guard mmfUnitsLimitsOk true [200] 1000
#guard feeDisclosureRequired [50, 50] 1000
#guard !feeDisclosureRequired [50, 49] 1000
/-- Test fixture: a standard MMF as target. -/
def stdTarget : TargetMMF := ⟨1000, false, true, false, .standard⟩
#guard stdTarget.eligible .standard
#guard !stdTarget.eligible .shortTerm

/-! ## Diversification and concentration (Arts. 17 and 18) -/

/-- Helper for the tests: a body with instruments by issue, deposits and OTC exposure. -/
def body (issues : List Nat) (dep otc : Nat) : Body := ⟨issues, dep, otc, 0, 0, 0, false⟩

/-- Test fixture: a bank, 5 % paper, 8 % deposits, 1 % swaps: 14 % combined. -/
def bankA : Body := body [50] 80 10
/-- Test fixture: a bank, 16 % combined. -/
def bankB : Body := body [40] 100 20
/-- Test fixture: France, six issues, 55 % in total. -/
def france : Body := { body [100, 100, 100, 100, 100, 50] 0 0 with publicIssuer := true }

/-- Test fixture: ordinary derogations, STS regime in force. -/
def noDerog : Derogations := ⟨false, false, false, true⟩
/-- Test fixture: Art. 17(7) authorisation. -/
def govDerog : Derogations := { noDerog with publicDebtAuthorised := true }

#guard bankA.ok .lvnav noDerog 1000
#guard !bankB.ok .lvnav noDerog 1000
#guard bankB.ok .lvnav { noDerog with financialMarketInsufficient := true } 1000
#guard !france.ok .lvnav noDerog 1000
#guard france.ok .lvnav govDerog 1000
-- Five issues only: the derogation of Art. 17(7) is not available.
#guard !({ france with issues := [110, 110, 110, 110, 110] } : Body).ok .lvnav govDerog 1000

/-- Test fixture: a LVNAV fund of 1 000 with a bank, France and 10 % securitisations. -/
def lvnavPf : Portfolio := ⟨.lvnav, 1000, [bankA, france], 100, 50, [150]⟩
#guard lvnavPf.diversified govDerog
#guard !({ lvnavPf with nonSts := 160, securitisations := 160 } : Portfolio).diversified govDerog
-- Before the STS regime the aggregate cap is 15 %.
/-- Test fixture: 16 % securitisations, all STS. -/
def stsPf : Portfolio := { lvnavPf with securitisations := 160, nonSts := 0 }
/-- Test fixture: derogations before the delegated act of Art. 11(4). -/
def preSts : Derogations := { govDerog with stsRegime := false }
#guard stsPf.diversified govDerog
#guard !stsPf.diversified preSts

/-- Helper for the tests: a corporate issuer holding of 9 %. -/
def corp9 : Body := body [90] 0 0
-- A VNAV fund may hold 9 % per issuer, but five such issuers exceed the 40 % bucket.
#guard ({ lvnavPf with type := .vnav, bodies := [corp9, corp9, corp9, corp9] } : Portfolio).diversified noDerog
#guard !({ lvnavPf with type := .vnav, bodies := [corp9, corp9, corp9, corp9, corp9] } : Portfolio).diversified noDerog
-- The same 9 % issuer is too much for a LVNAV fund.
#guard !corp9.ok .lvnav noDerog 1000
-- Covered bonds: 10 % per issuer.
#guard ({ body [] 0 0 with coveredBonds := 100 } : Body).ok .lvnav noDerog 1000
#guard !({ body [] 0 0 with coveredBonds := 110 } : Body).ok .lvnav noDerog 1000
-- Concentration: at most 10 % of an issuer's paper.
#guard concentrationOk 10 100 false
#guard !concentrationOk 11 100 false
#guard concentrationOk 50 100 true

/-! ## Portfolio rules (Arts. 24 and 25) -/

/-- Helper for the tests: an ordinary holding. -/
def hold (v wam wal : Nat) (d w : Bool) : Holding := ⟨v, wam, wal, wal, d, w, false, false⟩

/-- Test fixture: a short-term LVNAV portfolio: 15 % overnight, 20 % weekly, 65 % paper. -/
def lvHold : List Holding := [hold 150 1 1 true true, hold 200 5 5 false true, hold 650 80 150 false false]
#guard portfolioOk ⟨.lvnav, .shortTerm⟩ ⟨2026, 12, 11⟩ lvHold
-- WAM 53,15 days and WAL 98,65 days.
#guard wamOk 54 lvHold && !wamOk 53 lvHold
#guard walOk 99 lvHold && !walOk 98 lvHold

/-- Test fixture: only 25 % weekly maturing assets. -/
def thinHold : List Holding := [hold 150 1 1 true true, hold 100 5 5 false true, hold 750 70 140 false false]
#guard !portfolioOk ⟨.lvnav, .shortTerm⟩ ⟨2026, 12, 11⟩ thinHold
#guard portfolioOk ⟨.vnav, .shortTerm⟩ ⟨2026, 12, 11⟩ thinHold

/-- Test fixture: a Treasury bill of 150 days, highly liquid, counted under Art. 24(1)(g). -/
def tbill (res : Nat) : Holding := ⟨100, res, res, res, false, false, true, false⟩
#guard portfolioOk ⟨.lvnav, .shortTerm⟩ ⟨2026, 12, 11⟩
  [hold 150 1 1 true true, hold 100 5 5 false true, tbill 150, hold 650 50 120 false false]
#guard !portfolioOk ⟨.lvnav, .shortTerm⟩ ⟨2026, 12, 11⟩
  [hold 150 1 1 true true, hold 100 5 5 false true, tbill 200, hold 650 50 120 false false]

-- VNAV: paper redeemable within five working days counts as weekly up to 7,5 %.
/-- Test fixture: paper settled in five working days. -/
def fiveDay : Holding := { hold 200 30 30 false false with fiveDaySettle := true }
#guard weeklyOk .vnav [hold 100 1 1 true true, fiveDay, hold 700 30 30 false false]
#guard !weeklyOk .vnav [hold 50 1 1 true true, fiveDay, hold 750 30 30 false false]

-- Standard MMF on 11 December 2026: WAM 6 months = 182 days, WAL 12 months = 365 days.
#guard wamLimit .standard ⟨2026, 12, 11⟩ == 182
#guard walLimit .standard ⟨2026, 12, 11⟩ == 365
#guard portfolioOk ⟨.vnav, .standard⟩ ⟨2026, 12, 11⟩
  [hold 100 1 1 true true, hold 100 5 5 false true, hold 800 150 300 false false]
#guard !portfolioOk ⟨.vnav, .shortTerm⟩ ⟨2026, 12, 11⟩
  [hold 100 1 1 true true, hold 100 5 5 false true, hold 800 150 300 false false]

-- Acquisition restriction: at exactly 10 % daily, a LVNAV fund may only buy daily assets.
/-- Test fixture: 10 % daily, 30 % weekly. -/
def edge : List Holding := [hold 100 1 1 true true, hold 200 5 5 false true, hold 700 40 40 false false]
#guard !mayAcquire .lvnav edge (hold 100 40 40 false false)
#guard mayAcquire .lvnav edge (hold 100 1 1 true true)
/-- Test fixture: 20 % daily, 30 % weekly. -/
def edge2 : List Holding := [hold 200 1 1 true true, hold 100 5 5 false true, hold 700 40 40 false false]
#guard !mayAcquire .lvnav edge2 (hold 100 40 40 false false)
#guard mayAcquire .lvnav edge2 (hold 100 5 5 false true)

/-! ## Valuation, NAV and the LVNAV collar (Arts. 29 to 33) -/

#guard lvnavAmortisedCostOk 60 10005 10000
#guard !lvnavAmortisedCostOk 60 10011 10000
#guard !lvnavAmortisedCostOk 76 10000 10000
#guard methodPermitted .publicDebtCnav true false .amortisedCost
#guard !methodPermitted .lvnav true false .amortisedCost

-- EUR 1 000 123 456,78 of assets, 1 000 000 000 units: NAV 1,0001, constant NAV 1,00.
#guard navPerUnit 100012345678 0 1000000000 == 10001
#guard constantNavPerUnit 100012345678 0 1000000000 == 10000
#guard dealingPrice .lvnav 10000 10001 == 10000
-- NAV 0,9981: 19 basis points, still within the collar; NAV 0,9979: dealing at the NAV.
#guard dealingPrice .lvnav 10000 9981 == 10000
#guard dealingPrice .lvnav 10000 9979 == 9979
#guard dealingPrice .publicDebtCnav 10000 9979 == 10000
#guard lvnavReportable 10000 10000 10000 9979
#guard !lvnavReportable 10000 10000 10000 9990

/-! ## Liquidity fees, gates and suspensions (Art. 34) -/

/-- Test fixture: 25 % weekly assets and 12 % net redemptions. -/
def stressA : Liquidity := ⟨1000, 250, 120⟩
#guard triggerA stressA && !triggerB stressA
#guard boardDecisionOk stressA [.gate 1000 15]
#guard !boardDecisionOk stressA [.gate 1500 5]
#guard !boardDecisionOk stressA [.suspension 16]
#guard boardDecisionOk stressA [.noAction]
#guard !boardDecisionOk stressA []
-- Exactly 10 % net redemptions do not trigger point (a).
#guard !triggerA ⟨1000, 250, 100⟩

/-- Test fixture: 8 % weekly assets, no redemptions: point (b) applies without point (a). -/
def stressB : Liquidity := ⟨1000, 80, 0⟩
#guard triggerB stressB && !triggerA stressB
#guard !boardDecisionOk stressB [.noAction]
#guard boardDecisionOk stressB [.liquidityFee]
#guard !boardDecisionOk stressB [.gate 1000 5]
#guard boardDecisionOk stressB [.liquidityFee, .suspension 10]

/-- Helper for the tests: `n` consecutive suspended days from day number `start`. -/
def susp (start n : Nat) : List Nat := (List.range n).map (· + start)
/-- Test fixture: day number of 2 March 2026. -/
def d0 : Nat := (⟨2026, 3, 2⟩ : Date).toDays
-- Ten days, then six days 60 days later: 16 days within 90 days, the LVNAV status ends.
#guard ceasesConstantNav (susp d0 10 ++ susp (d0 + 60) 6)
#guard typeAfterSuspensions .lvnav (susp d0 10 ++ susp (d0 + 60) 6) == none
-- Six days 100 days later: no 90-day window holds more than 15 days.
#guard !ceasesConstantNav (susp d0 10 ++ susp (d0 + 100) 6)
#guard typeAfterSuspensions .vnav (susp d0 20) == some .vnav

/-! ## External support, marketing and reporting (Arts. 35 to 37) -/

#guard !noExternalSupport [⟨.sponsor, some .cashInjection, false⟩]
#guard !noExternalSupport [⟨.otherThirdParty, none, true⟩]
-- An ordinary subscription by a pension fund is not support.
#guard noExternalSupport [⟨.otherThirdParty, none, false⟩]
#guard Marketing.ok ⟨true, true, true, true, false⟩
#guard !Marketing.ok ⟨true, true, true, true, true⟩
#guard reportingIntervalMonths (eur 100000000) == 12
#guard reportingIntervalMonths (eur 100000000 + 1) == 3

end EuLaw.Finance.MoneyMarketFunds.Tests
