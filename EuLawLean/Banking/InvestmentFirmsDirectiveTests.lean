import EuLawLean.Banking.InvestmentFirmsDirective

/-!
# Directive (EU) 2019/2034 (IFD): tests

Invented investment firms: a broker-dealer that deals on own account, a portfolio manager that
holds no client assets, a broker permitted to hold client money, an OTF operator, a large
trading firm near the EUR 5, 15 and 30 billion thresholds, and staff with variable
remuneration. Amounts are in cents (`eur`).
-/

namespace EuLaw.Banking.InvestmentFirmsDirectiveTests

open EuLaw.Time EuLaw.Banking.InvestmentFirmsDirective
open EuLaw.Banking.InvestmentFirms (eur Licence)
open EuLaw.Finance.MiFID (InvestmentService)

/-! ## Initial capital (Arts. 9 and 10) -/

def brokerDealer : Licence := { services := [.execution, .dealingOwnAccount] }
def underwriter : Licence := { services := [.underwritingFirmCommitment, .investmentAdvice] }
def portfolioManager : Licence := { services := [.portfolioManagement, .investmentAdvice] }
def clientMoneyBroker : Licence :=
  { services := [.receptionTransmission, .execution], holdsClientAssets := true }
def mtfOperator : Licence := { services := [.operationMTF] }
def otfDealing : Licence := { services := [.operationOTF], otfDealsOwnAccount := true }
def otfMatchedOnly : Licence := { services := [.operationOTF] }

-- Art. 9(1): dealing on own account or underwriting on a firm commitment basis.
#guard initialCapital brokerDealer == eur 750000
#guard initialCapital underwriter == eur 750000
-- Art. 9(2): limited services, no client money or securities.
#guard initialCapital portfolioManager == eur 75000
-- Art. 9(3): permitted to hold client money; MTF operator.
#guard initialCapital clientMoneyBroker == eur 150000
#guard initialCapital mtfOperator == eur 150000
-- Art. 9(4): OTF operator dealing on own account; otherwise Art. 9(3).
#guard initialCapital otfDealing == eur 750000
#guard initialCapital otfMatchedOnly == eur 150000
-- Art. 10: CRD Arts. 28 and 30 point to Art. 9(1); Arts. 29 and 31 to the firm's own level.
#guard crdReferenceAmount .art28 portfolioManager == eur 750000
#guard crdReferenceAmount .art29 portfolioManager == eur 75000
#guard crdReferenceAmount .art31 clientMoneyBroker == eur 150000
#guard referencesFrom == ⟨2021, 6, 26⟩

/-! ## CRR discretion and credit institution authorisation (Art. 5, Art. 62(6)) -/

def bigTrader : Art5Facts :=
  { dealsOrUnderwrites := true, avgConsolidatedAssets := eur 6000000000, clearingMember := true }
def bigTraderNoCriterion : Art5Facts := { bigTrader with clearingMember := false }
def smallTrader : Art5Facts := { bigTrader with avgConsolidatedAssets := eur 4000000000 }
def commodityDealer : Art5Facts := { bigTrader with excludedType := true }

-- Art. 5(1): EUR 6 billion and a clearing member: the CRR may be applied.
#guard mayApplyCRR bigTrader == true
-- Art. 5(1): the threshold alone is not enough.
#guard mayApplyCRR bigTraderNoCriterion == false
-- Art. 5(1): below EUR 5 billion.
#guard mayApplyCRR smallTrader == false
-- Art. 5(2): commodity and emission allowance dealers are excluded.
#guard mayApplyCRR commodityDealer == false
-- Art. 5(4): the decision lapses when the 12-month average falls to EUR 4,9 billion.
#guard decisionLapses (eur 4900000000) == true
#guard decisionLapses (eur 5000000000) == false

-- CRD Art. 8a(1)(a): EUR 31 billion individually.
#guard mustApplyAsCreditInstitution { crrPoint1b := true, avgTotalAssets := eur 31000000000 } == true
-- CRD Art. 8a(1)(b): EUR 20 billion, but EUR 32 billion in the group.
def groupFirm : Art8aFacts :=
  { crrPoint1b := true, avgTotalAssets := eur 20000000000, groupAssetsSmall := eur 32000000000 }
#guard mustApplyAsCreditInstitution groupFirm == true
#guard mustApplyAsCreditInstitution { groupFirm with groupAssetsSmall := eur 25000000000 } == false
-- CRD Art. 8a(1): only undertakings of CRR Art. 4(1)(1)(b).
#guard mustApplyAsCreditInstitution { groupFirm with crrPoint1b := false } == false
-- MiFID Art. 95a: notification of an applicant planning EUR 30 billion.
#guard art95aNotify (eur 30000000000) == true

/-! ## Sanctions and publication (Arts. 13, 18, 20) -/

-- Art. 18(2)(d), (e): turnover EUR 80 million, profit EUR 5 million: EUR 10 million cap.
#guard maxFineLegalPerson (eur 80000000) (some (eur 5000000)) == eur 10000000
-- Art. 18(2)(d): profit not determinable: 10 % of turnover.
#guard maxFineLegalPerson (eur 80000000) none == eur 8000000
#guard maxFineNaturalPerson == eur 5000000
-- Art. 20(4): published on 1 March 2026, kept at least until 1 March 2031.
#guard publicationMinEnd ⟨2026, 3, 1⟩ == ⟨2031, 3, 1⟩
#guard publishAnonymously true false false == true
-- Art. 13(5): referral on 31 January 2026; EBA decides by 28 February 2026.
#guard ebaDecisionDue ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩

/-! ## SNIs and Section 2 (Arts. 24, 25, 29) -/

#guard icaapRequired false false == true
#guard icaapRequired true false == false
#guard icaapRequired true true == true
#guard section2Applies true == false
-- Art. 25(2): conditions met from 15 January 2026; Section 2 ceases on 15 July 2026.
#guard section2CeasesOn ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard section2Ceased ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false true == true
#guard section2Ceased ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ false true == false
#guard section2Ceased ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ false false == false
-- Art. 25(3), (4): assessment on 30 September 2026; comply by 30 September 2027; Art. 32 from
-- the 2027 financial year.
#guard section2ComplyBy ⟨2026, 9, 30⟩ == ⟨2027, 9, 30⟩
#guard art32FirstFinancialYear 2026 == 2027
-- Art. 29(3): SNIs keep points (a), (c), (d).
#guard art29Applies true .toClients == true
#guard art29Applies true .ccpConcentration == false
#guard art29Applies false .toMarket == true

/-! ## Remuneration (Arts. 28(4), 30 to 34) -/

def trader : Staff := { category := .other, totalRemuneration := eur 400000, materialImpact := true }
def backOffice : Staff :=
  { category := .other, totalRemuneration := eur 90000, materialImpact := true }
def cro : Staff :=
  { category := .controlFunction, totalRemuneration := eur 250000, materialImpact := true }

-- Art. 30(1): lowest senior management or risk taker remuneration EUR 300 000.
#guard identifiedStaff trader (eur 300000) == true
#guard identifiedStaff backOffice (eur 300000) == false
#guard identifiedStaff cro (eur 300000) == true
-- Art. 31(a): no variable remuneration to the board under extraordinary support.
#guard mayPayVariableToBoard true == false

-- Art. 32(1)(j), (l): EUR 200 000 variable, EUR 100 000 in shares, EUR 80 000 deferred 4 years.
def award : VariableAward :=
  { amount := eur 200000, inInstruments := eur 100000, deferred := eur 80000, deferralYears := 4 }
#guard meetsJ award == true
#guard meetsL award == true
-- Art. 32(1)(l): a particularly high amount needs 60 %.
#guard meetsL { award with particularlyHigh := true } == false
#guard meetsL { award with particularlyHigh := true, deferred := eur 120000 } == true
-- Art. 32(1)(l): two-year deferral is too short; six years too long.
#guard meetsL { award with deferralYears := 2 } == false
#guard meetsL { award with deferralYears := 6 } == false
-- Art. 32(1)(j): 45 % in instruments is not enough.
#guard meetsJ { award with inInstruments := eur 90000 } == false

-- Art. 32(4)(a): average assets over four years EUR 95 million: firm exempt.
#guard averageAssets [eur 90000000, eur 95000000, eur 98000000, eur 97000000] == eur 95000000
#guard firmExempt firmExemptionThreshold (eur 95000000) == true
#guard firmExempt firmExemptionThreshold (eur 100000000) == true
#guard firmExempt firmExemptionThreshold (eur 100000001) == false
-- Art. 32(4)(b): EUR 40 000 of EUR 200 000 exempt; EUR 60 000 not; EUR 50 000 of EUR 150 000 not.
#guard individualExempt (eur 40000) (eur 200000) == true
#guard individualExempt (eur 60000) (eur 300000) == false
#guard individualExempt (eur 50000) (eur 200000) == true
#guard compliesJL false true { award with inInstruments := 0, deferred := 0 } == true
#guard compliesJL false false { award with inInstruments := 0 } == false

-- Art. 32(5): raising the threshold to EUR 250 million for a mid-size firm.
def midFirm : RaiseCriteria :=
  { amongThreeLargest := false, fullRecoveryPlanning := false, tradingBook := eur 120000000,
    derivativeBusiness := eur 60000000, appropriate := true }
#guard applicableThreshold midFirm (eur 250000000) == eur 250000000
-- Art. 32(5)(e): EUR 350 million exceeds the ceiling; the EUR 100 million default applies.
#guard applicableThreshold midFirm (eur 350000000) == eur 100000000
-- Art. 32(5)(c): trading book of EUR 160 million.
#guard applicableThreshold { midFirm with tradingBook := eur 160000000 } (eur 250000000) == eur 100000000
-- Art. 32(6): lowering to EUR 50 million.
#guard applicableThreshold midFirm (eur 50000000) == eur 50000000

-- Art. 32(3): EUR 100 000 deferred over four years, vesting 25 000 a year: pro rata.
#guard proRataOk (eur 100000) 4 [eur 25000, eur 50000, eur 75000, eur 100000] == true
#guard proRataOk (eur 100000) 4 [eur 25000, eur 60000, eur 75000, eur 100000] == false
-- Art. 32(3): pension benefits held from 1 April 2026 for five years.
#guard pensionRetentionEnd ⟨2026, 4, 1⟩ == ⟨2031, 4, 1⟩
-- Arts. 28(4) and 33(1): committees for a non-exempt firm.
#guard riskCommitteeRequired false == true
#guard remunerationCommitteeRequired true == false
-- Art. 34(4): EUR 2,4 million falls in the EUR 2 to 3 million bracket.
#guard payBracket (eur 2400000) == some 2
#guard payBracket (eur 999999) == none
#guard payBracket (eur 1000000) == some 1

/-! ## Supervisory review (Arts. 37 to 42) -/

#guard nextModelReviewDue ⟨2025, 5, 20⟩ == ⟨2028, 5, 20⟩
-- Art. 38(b): breach expected on 1 June 2027, assessed on 1 September 2026.
#guard earlyMeasuresRequired false (some ⟨2027, 6, 1⟩) ⟨2026, 9, 1⟩ == true
#guard earlyMeasuresRequired false (some ⟨2027, 12, 1⟩) ⟨2026, 9, 1⟩ == false
#guard restorationPlanDue ⟨2026, 2, 10⟩ == ⟨2027, 2, 10⟩

-- Art. 40: D EUR 10 million, capital considered adequate EUR 13 million: P2R EUR 3 million.
#guard groundA (eur 13000000) (eur 10000000) == true
#guard p2rLevel (eur 13000000) (eur 10000000) == eur 3000000
#guard p2rLevel (eur 9000000) (eur 10000000) == 0
#guard mayImposeP2R [.uncoveredRisk] false false == true
#guard mayImposeP2R [.governance] true false == false
#guard mayImposeP2R [.governance] true true == true

def firmCapital : EuLaw.Banking.Prudential.Capital :=
  { cet1 := eur 11000000, at1 := eur 1500000, t2 := eur 1000000 }
def p2rSlice : EuLaw.Banking.Prudential.Capital :=
  { cet1 := eur 1800000, at1 := eur 600000, t2 := eur 600000 }
def p2rSliceThin : EuLaw.Banking.Prudential.Capital :=
  { cet1 := eur 1200000, at1 := eur 1200000, t2 := eur 600000 }
-- Art. 40(4)(a), (b): EUR 2,4 million Tier 1 (75 %), EUR 1,8 million CET1 (75 % of that).
#guard meetsP2RComposition p2rSlice (eur 3000000) == true
-- Art. 40(4)(b): EUR 1,2 million CET1 is below 9/16 of EUR 3 million.
#guard meetsP2RComposition p2rSliceThin (eur 3000000) == false
-- Art. 40(4)(c): EUR 10,5 million left for D of EUR 10 million.
#guard meetsWithP2R firmCapital p2rSlice (eur 10000000) (eur 3000000) == true
#guard meetsWithP2R firmCapital p2rSlice (eur 11000000) (eur 3000000) == false

#guard mayGiveGuidance true == false
#guard mayImposeSpecificLiquidity true true false == true
#guard specificLiquidityLevel (eur 5000000) (eur 4000000) == eur 1000000

/-! ## Dates (Arts. 44a, 67, 68) -/

#guard inForce == ⟨2019, 12, 25⟩
#guard measuresApply ⟨2021, 6, 25⟩ == false
#guard measuresApply ⟨2021, 6, 26⟩ == true
#guard decide (crd8a3ApplyBy < application)
#guard decide (esapCollectionBodyBy < esapFrom)

end EuLaw.Banking.InvestmentFirmsDirectiveTests
