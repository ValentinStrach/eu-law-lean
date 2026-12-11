import EuLawLean.Banking.InvestmentFirms

/-!
# Regulation (EU) 2019/2033 (IFR): tests

Invented investment firms: an advisory boutique, a discretionary portfolio manager, a broker
holding client money, a proprietary trading firm and a two-firm group. Amounts are in cents
(`eur` converts euros). The holiday list for the Art. 44 deadline is empty (illustrative).
-/

namespace EuLaw.Banking.InvestmentFirmsTests

open EuLaw.Time EuLaw.Banking.InvestmentFirms

/-! ## Art. 1(2): CRR investment firms -/

def bigDealer : ScopeFacts := { dealsOrUnderwrites := true, consolidatedAssets := eur 20000000000 }
def groupDealer : ScopeFacts :=
  { dealsOrUnderwrites := true, consolidatedAssets := eur 10000000000,
    groupAssets := eur 16000000000 }
def smallDealer : ScopeFacts :=
  { dealsOrUnderwrites := true, consolidatedAssets := eur 10000000000,
    groupAssets := eur 12000000000 }
def commodityDealer : ScopeFacts := { bigDealer with excludedType := true }
def bigAdviser : ScopeFacts := { dealsOrUnderwrites := false, consolidatedAssets := eur 30000000000 }

-- Art. 1(2)(a): EUR 20 billion of assets and dealing on own account.
#guard appliesCRR bigDealer == true
-- Art. 1(2)(b): below EUR 15 billion alone, but EUR 16 billion in the group.
#guard appliesCRR groupDealer == true
#guard appliesCRR smallDealer == false
-- Art. 1(2)(c): a decision of the authority under IFD Art. 5.
#guard appliesCRR { smallDealer with art5Decision := true } == true
-- Art. 1(2): commodity dealers and firms without points (3) and (6) are not caught.
#guard appliesCRR commodityDealer == false
#guard appliesCRR bigAdviser == false

/-! ## Art. 12: small and non-interconnected investment firms -/

def boutique : SniFigures :=
  { aum := eur 800000000, cohCash := eur 20000000, balanceSheet := eur 15000000,
    revenueLastYear := eur 12000000, revenueYearBefore := eur 10000000 }
def bigManager : SniFigures := { boutique with aum := eur 1500000000 }
def broker : SniFigures := { boutique with cmh := eur 3000000 }
def revenueGrowth : SniFigures :=
  { boutique with revenueLastYear := eur 36000000, revenueYearBefore := eur 25000000 }

-- Art. 12(1): all nine conditions are met.
#guard isSni boutique == true
-- Art. 12(1)(a): AUM of EUR 1,5 billion.
#guard isSni bigManager == false
#guard holds bigManager .aum == false
-- Art. 12(1)(d): any client money held.
#guard isSni broker == false
-- Art. 12(1)(i): average revenue EUR 30,5 million; EUR 30 million exactly is not "less than".
#guard isSni revenueGrowth == false
#guard isSni { boutique with revenueLastYear := eur 30000000, revenueYearBefore := eur 30000000 } == false
#guard isSni { boutique with revenueLastYear := eur 35000000, revenueYearBefore := eur 24000000 } == true
-- Art. 12(1)(b): derivatives below EUR 1 billion a day but cash trades at EUR 100 million.
#guard isSni { boutique with cohDeriv := eur 900000000 } == true
#guard isSni { boutique with cohCash := eur 100000000 } == false
-- Art. 12(1)(h): balance sheet of EUR 100 million.
#guard isSni { boutique with balanceSheet := eur 100000000 } == false

-- Art. 12(3): a size breach ends the status after three months, an activity breach at once.
#guard breachOf boutique == none
#guard breachOf bigManager == some .sizeOnly
#guard breachOf broker == some .activity
#guard (ceasesOn ⟨2026, 3, 15⟩ .sizeOnly).key == 20260615
#guard (ceasesOn ⟨2026, 3, 15⟩ .activity).key == 20260315
-- Art. 12(4): six months after the conditions are met again, with no breach and a notification.
#guard (regainsOn ⟨2026, 1, 31⟩).key == 20260731
#guard regained ⟨2026, 1, 31⟩ ⟨2026, 8, 1⟩ false true == true
#guard regained ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ false true == false
#guard regained ⟨2026, 1, 31⟩ ⟨2026, 8, 1⟩ true true == false

-- Art. 12(2): two managers with EUR 700 million each are SNIs alone but not as a group.
def managerA : SniFigures := { boutique with aum := eur 700000000 }
def managerB : SniFigures := { boutique with aum := eur 700000000, revenueLastYear := eur 5000000 }
#guard isSni managerA == true
#guard isSni managerB == true
#guard isSniInGroup managerA [managerA, managerB] == false
#guard isSniInGroup managerA [managerA] == true

/-! ## Arts. 11, 13 and 14: own funds requirement -/

-- Art. 13(1): fixed overheads of EUR 4 million less EUR 1 million of bonuses and tied agents.
def boutiqueOverheads : Overheads := { totalExpenses := eur 4000000, deductions := eur 1000000 }
#guard boutiqueOverheads.fixed == eur 3000000
#guard fixedOverheadsRequirement boutiqueOverheads.fixed == eur 750000
-- Art. 13(3): a start-up uses its projected overheads.
#guard ({ boutiqueOverheads with oneYearInBusiness := false, projected := eur 800000 } : Overheads).fixed == eur 800000
-- Art. 13(1): rounded up to the cent.
#guard fixedOverheadsRequirement 10 == 3

-- Art. 14 with IFD Art. 9.
def adviserLicence : Licence := { services := [.investmentAdvice, .portfolioManagement] }
def brokerLicence : Licence :=
  { services := [.receptionTransmission, .execution], holdsClientAssets := true }
def mtfLicence : Licence := { services := [.operationMTF] }
def dealerLicence : Licence := { services := [.execution, .dealingOwnAccount] }
def otfLicence : Licence := { services := [.operationOTF], otfDealsOwnAccount := true }
#guard permanentMinimumCapital adviserLicence == eur 75000
#guard permanentMinimumCapital brokerLicence == eur 150000
#guard permanentMinimumCapital mtfLicence == eur 150000
#guard permanentMinimumCapital dealerLicence == eur 750000
#guard permanentMinimumCapital otfLicence == eur 750000
#guard permanentMinimumCapital { otfLicence with otfDealsOwnAccount := false } == eur 150000

-- Art. 11(1), (2): the boutique (SNI) ignores its K-factor requirement.
def boutiqueComponents : Components :=
  { fixedOverheads := eur 750000, permanentMinimum := eur 75000, kFactor := eur 1000000 }
#guard ownFundsRequirement true boutiqueComponents == eur 750000
#guard ownFundsRequirement false boutiqueComponents == eur 1000000
-- Art. 9(1): own funds of EUR 800 000 (CET1 600 000, T2 200 000).
def boutiqueCapital : Prudential.Capital := { cet1 := eur 600000, t2 := eur 200000 }
#guard meetsOwnFunds boutiqueCapital (ownFundsRequirement true boutiqueComponents) == true
#guard meetsOwnFunds boutiqueCapital (ownFundsRequirement false boutiqueComponents) == false

/-! ## Arts. 15 to 33: K-factors -/

-- A portfolio manager with EUR 2 billion AUM, EUR 50 million client money on segregated
-- accounts, COH EUR 80 million cash and EUR 500 million derivatives a day.
def managerMetrics : KMetrics :=
  { aum := eur 2000000000, cmhSegregated := eur 50000000, cohCash := eur 80000000,
    cohDeriv := eur 500000000 }
#guard managerMetrics.kAum == eur 400000
#guard managerMetrics.kCmh == eur 200000
#guard managerMetrics.kCoh == eur 130000
#guard managerMetrics.requirement == eur 730000
-- Art. 15(2): the same client money on non-segregated accounts.
#guard ({ managerMetrics with cmhSegregated := 0, cmhNonSegregated := eur 50000000 } : KMetrics).kCmh == eur 250000
-- Art. 24: a proprietary trader with DTF EUR 300 million cash a day and K-NPR of EUR 2 million.
def traderMetrics : KMetrics := { dtfCash := eur 300000000, rtm := eur 2000000, kTcd := eur 144000 }
#guard traderMetrics.kDtf == eur 300000
#guard traderMetrics.requirement == eur 2444000

-- Art. 17(1): the three newest monthly values (a spike) are excluded.
def aumHistory : List Nat := [900, 900, 900, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100]
#guard aumAverage aumHistory == 100
-- Art. 20(1): COH averages months 4 to 6.
def cohMonths : List (List Nat) := [[50], [50], [50], [10, 20], [30], [40, 0], [99]]
#guard cohAverage cohMonths == 20
-- Art. 18(1): CMH averages months 4 to 9.
#guard cmhAverage [[5], [5], [5], [1], [2], [3], [4], [5], [6], [100]] == 3

-- Art. 20(2): an interest rate swap of EUR 10 million notional and five years to maturity.
def swap : Trade :=
  { amount := eur 10000000, derivative := true, interestRate := true, maturityMonths := 60 }
#guard swap.value == eur 5000000
def agencyEquity : Trade := { amount := eur 2000000 }
def ownNameEquity : Trade := { amount := eur 3000000, ownName := true }
def cancelled : Trade := { amount := eur 9000000, cancelledByClient := true }
def dayTrades : List Trade := [swap, agencyEquity, ownNameEquity, cancelled]
#guard dailyCoh false dayTrades == eur 2000000
#guard dailyCoh true dayTrades == eur 5000000
#guard dailyDtf false dayTrades == eur 3000000

-- Art. 23(2): third highest margin 30, times 1,3.
#guard kCmg [10, 50, 30, 40, 20] == 39
#guard kCmg [eur 1000000, eur 1200000, eur 800000] == eur 1040000

-- Art. 26: EUR 1 million EV with a corporate (CVA 1,5): 1,2 x 8 % x 1,5 = EUR 144 000.
#guard kTcd .other (eur 1000000) false == eur 144000
-- With a bank, a long settlement transaction (CVA 1): EUR 19 200.
#guard kTcd .institution (eur 1000000) true == eur 19200
#guard kTcd .publicSector (eur 1000000) false == eur 28800

/-! ## Art. 37: concentration risk -/

-- Own funds of EUR 10 million: 25 % for a corporate, 100 % (capped) for a bank.
#guard concentrationLimit (eur 10000000) false == eur 2500000
#guard concentrationLimit (eur 10000000) true == eur 10000000
-- Own funds of EUR 1 billion: 25 % exceeds EUR 150 million.
#guard concentrationLimit (eur 1000000000) true == eur 250000000
#guard exposureExcess (eur 4000000) (eur 10000000) false == eur 1500000

/-! ## Arts. 43 to 45: liquidity -/

-- Fixed overheads requirement EUR 1 million: one third, rounded up to the cent.
#guard minLiquidity (eur 1000000) == 33333334
def holdings : LiquidAssets :=
  { deposits := eur 300000, otherInstruments := eur 100000, clientAssets := eur 5000000 }
#guard holdings.counted (eur 1000000) false == eur 345000
#guard meetsLiquidity holdings false false dealerLicence (eur 1000000) 0 == true
-- Art. 45: EUR 2 million of client guarantees add EUR 32 000.
#guard liquidityRequirement false (eur 1000000) (eur 2000000) == 33333334 + eur 32000
#guard meetsLiquidity holdings false false dealerLicence (eur 1000000) (eur 2000000) == false
-- Art. 43(3): receivables of EUR 400 000 count at 50 %, capped at one ninth of FOR.
def withReceivables : LiquidAssets := { holdings with receivables := eur 400000 }
#guard receivablesEligible false adviserLicence == true
#guard receivablesEligible false dealerLicence == false
#guard receivablesEligible true dealerLicence == true
#guard withReceivables.counted (eur 1000000) true == eur 345000 + 11111111
#guard withReceivables.counted (eur 1000000) false == eur 345000
-- Art. 43(1)(b): Art. 15 assets capped at EUR 50 million.
#guard ({ art15Assets := eur 80000000 } : LiquidAssets).counted 0 false == eur 50000000
-- Art. 43(1) second subparagraph: an exempted SNI.
#guard liquidityRequirement (exempted true true) (eur 1000000) 0 == 0
#guard liquidityRequirement (exempted false true) (eur 1000000) 0 == 33333334
-- Art. 44(2): a reduction on 1 December 2026 is restored by Thursday 31 December 2026.
#guard (restoreBy [] ⟨2026, 12, 1⟩).key == 20261231

/-! ## Arts. 54, 57 and 66 -/

#guard reportingIntervalMonths true == 12
#guard reportingIntervalMonths false == 3
#guard inForce.key == 20191225
#guard transitionalAvailable ⟨2025, 1, 1⟩ == true
#guard transitionalAvailable ⟨2026, 6, 25⟩ == true
#guard transitionalAvailable ⟨2026, 12, 11⟩ == false
#guard liquidityApplies true ⟨2026, 1, 1⟩ == false
#guard liquidityApplies true ⟨2026, 12, 11⟩ == true
#guard liquidityApplies false ⟨2022, 1, 1⟩ == true
#guard floor57_4c 3 == eur 65000
#guard floor57_6 2 == eur 450000

end EuLaw.Banking.InvestmentFirmsTests
