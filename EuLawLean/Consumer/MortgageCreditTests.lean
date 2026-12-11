import EuLawLean.Consumer.MortgageCredit

/-!
# Mortgage Credit Directive 2014/17/EU: tests

Realistic home loans, national reflection and withdrawal periods, APRC computations, a Swiss
franc loan and early repayment claims run through `EuLaw.Consumer.MortgageCredit`. Amounts in
cents, rates in basis points. Evaluative findings are stated as assumptions of each test.
-/

namespace EuLaw.Consumer.MortgageCreditTests

open EuLaw.Time EuLaw.Consumer.MortgageCredit

/-! ## Scope (Arts. 3, 4(23), 4(28) and 43(1)) -/

-- A home purchase loan secured by a mortgage, concluded in 2024.
def purchase : Credit :=
  { securedOnResidential := true, purposeLandOrBuilding := true, concluded := ⟨2024, 4, 15⟩ }

-- A loan to buy a building plot, not secured on residential property (Art. 3(1)(b)).
def plot : Credit :=
  { securedOnResidential := false, purposeLandOrBuilding := true, concluded := ⟨2025, 2, 3⟩ }

-- A car loan secured on the home (Art. 3(1)(a), purpose not to acquire property).
def carOnHome : Credit :=
  { securedOnResidential := true, purposeLandOrBuilding := false, concluded := ⟨2025, 6, 1⟩ }

-- An unsecured personal loan: outside Art. 3(1).
def personal : Credit :=
  { securedOnResidential := false, purposeLandOrBuilding := false, concluded := ⟨2025, 6, 1⟩ }

-- A mortgage concluded before 21 March 2016 (Art. 43(1)).
def oldMortgage : Credit := { purchase with concluded := ⟨2015, 9, 1⟩ }

-- A lifetime mortgage (equity release, Art. 3(2)(a)).
def lifetime : Credit := { purchase with equityRelease := true }

-- A buy-to-let mortgage (Art. 3(3)(b)), and a bridging loan (Art. 3(3)(d)).
def buyToLet : Credit := { purchase with rentalOnly := true }
def bridge : Credit := { purchase with bridgingLoan := true }

-- A free deferral of an existing debt, secured (point (f) does not exclude it) or not.
def deferralSecured : Credit := { carOnHome with freeDeferralOfDebt := true }
def deferralUnsecured : Credit := { plot with freeDeferralOfDebt := true }

-- A Member State using the buy-to-let and bridging options, and Art. 3(3)(a).
def ukStyle : Options := { excludeRental := true, excludeBridging := true }
def ccdOption : Options := { ccdInfoForSecuredNonPurchase := true }

#guard inScope {} purchase
#guard inScope {} plot
#guard inScope {} carOnHome
#guard !inScope {} personal
#guard !inScope {} oldMortgage
#guard inScope {} { purchase with concluded := ⟨2016, 3, 21⟩ }
#guard !inScope {} { purchase with concluded := ⟨2016, 3, 20⟩ }
#guard !inScope {} lifetime
#guard inScope {} buyToLet
#guard !inScope ukStyle buyToLet
#guard !inScope ukStyle bridge
#guard inScope ukStyle purchase
#guard inScope {} deferralSecured
#guard !inScope {} deferralUnsecured
#guard esisApplies {} carOnHome
#guard !esisApplies ccdOption carOnHome
#guard esisApplies ccdOption purchase

-- Art. 4(23): a six-month bridging loan, an open-ended one, an 18-month loan.
#guard isBridgingLoan (some 6) true
#guard isBridgingLoan none true
#guard !isBridgingLoan (some 18) true
#guard !isBridgingLoan (some 6) false

-- Art. 4(28): a Swiss franc loan to a consumer earning and living in euro; a euro loan to a
-- cross-border worker living in France and paid in Swiss francs.
#guard isForeignCurrencyLoan "CHF" "EUR" "EUR"
#guard isForeignCurrencyLoan "EUR" "CHF" "EUR"
#guard !isForeignCurrencyLoan "EUR" "EUR" "EUR"

/-! ## ESIS and the period for reflection or withdrawal (Art. 14) -/

#guard esisWithOffer false false
#guard !esisWithOffer true false
#guard esisWithOffer true true
#guard draftCopy true == .offer
#guard draftCopy false == .provide

-- A 14-day withdrawal period; a 10-day reflection period; a 30-day reflection period with
-- acceptance barred for the first 10 days; a combination of 4 + 3 days.
def withdrawal14 : NationalPeriod := ⟨0, 14, 0⟩
def reflection10 : NationalPeriod := ⟨10, 0, 0⟩
def reflection30Bar10 : NationalPeriod := ⟨30, 0, 10⟩
def combo : NationalPeriod := ⟨4, 3, 0⟩

#guard withdrawal14.valid && withdrawal14.kind == .withdrawal
#guard reflection10.valid && reflection10.kind == .reflection
#guard reflection30Bar10.valid
#guard combo.valid && combo.kind == .combined
-- Too short, a bar longer than 10 days, a bar covering the whole reflection period.
#guard !(NationalPeriod.valid ⟨6, 0, 0⟩)
#guard !(NationalPeriod.valid ⟨30, 0, 11⟩)
#guard !(NationalPeriod.valid ⟨10, 0, 10⟩)
#guard (NationalPeriod.mk 0 0 0).kind == .none

-- Binding offer received on Friday 4 December 2026, 10-day reflection period: the 10th day is
-- Monday 14 December, a working day, so the offer binds until then.
def offerDay : Date := ⟨2026, 12, 4⟩
#guard Date.ofDays (reflectionEnd [] reflection10 offerDay) == ⟨2026, 12, 14⟩
#guard mayAccept [] reflection10 offerDay ⟨2026, 12, 4⟩
#guard mayAccept [] reflection10 offerDay ⟨2026, 12, 14⟩
#guard !mayAccept [] reflection10 offerDay ⟨2026, 12, 15⟩

-- 30-day period with a 10-day bar: acceptance from 15 December 2026; the 30th day is Sunday
-- 3 January 2027, so the period runs to Monday 4 January (Reg. 1182/71, Art. 3(4)).
#guard !mayAccept [] reflection30Bar10 offerDay ⟨2026, 12, 14⟩
#guard mayAccept [] reflection30Bar10 offerDay ⟨2026, 12, 15⟩
#guard Date.ofDays (reflectionEnd [] reflection30Bar10 offerDay) == ⟨2027, 1, 4⟩
#guard mayAccept [] reflection30Bar10 offerDay ⟨2027, 1, 4⟩

-- Withdrawal: agreement concluded on Thursday 17 December 2026, 14 days: the 14th day is
-- Thursday 31 December; with 31 December 2026 a public holiday, the period ends on Monday
-- 4 January 2027 (1 January also a holiday, then the weekend).
def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (withdrawalEnd [] withdrawal14 ⟨2026, 12, 17⟩) == ⟨2026, 12, 31⟩
#guard Date.ofDays (withdrawalEnd holidays withdrawal14 ⟨2026, 12, 17⟩) == ⟨2027, 1, 4⟩

/-! ## APRC (Art. 17 and Annex I) -/

-- EUR 200 000 over 25 years, monthly annuity of EUR 948.43 at a nominal 3 % (0.25 % a month).
def mortgage (fee : Nat) : Schedule :=
  { perYear := 12, drawdowns := [⟨0, 20000000⟩],
    payments := ⟨0, fee⟩ :: (List.range 300).map (fun i => ⟨i + 1, 94843⟩) }

-- Without charges the APRC is 3.0 % ((1.0025)^12 - 1 = 3.04 %); with a EUR 2 000 arrangement
-- fee paid at conclusion (Annex I, part II (h)(ii)) it rises to 3.1 %.
#guard aprcOf (mortgage 0) == some 30
#guard aprcOf (mortgage 200000) == some 31
-- The bisection brackets a sign change of the present balance (remark (e)).
#guard (bisect (mortgage 200000) gridDen 64 gridDen (2 * gridDen)) == (1002576, 1002577)
#guard 0 ≤ balance (mortgage 200000) 1002576 gridDen
#guard balance (mortgage 200000) 1002577 gridDen ≤ 0

-- The two-year annual example at exactly 4 %, and a one-year bullet loan at 10 %, computed
-- with annual and with monthly periods.
#guard aprcOf annualExample == some 40
#guard satisfies annualExample 10400 10000
#guard !satisfies annualExample 10410 10000
#guard aprcOf { perYear := 1, drawdowns := [⟨0, 100000⟩], payments := [⟨1, 110000⟩] } == some 100
#guard aprcOf { perYear := 12, drawdowns := [⟨0, 100000⟩], payments := [⟨12, 110000⟩] } == some 100
-- A credit with no cost: the equation holds at 0 %.
def interestFree : Schedule :=
  { perYear := 12, drawdowns := [⟨0, 120000⟩], payments := (List.range 12).map (fun i => ⟨i + 1, 10000⟩) }
#guard satisfies interestFree gridDen gridDen
#guard aprcOf interestFree == some 0

-- Annex I, part II.
#guard highestRate [250, 390, 310] == 390
#guard rateAfterFixedPeriod 280 350 == 350
#guard rateAfterFixedPeriod 420 350 == 420
#guard assumedCeiling false == 17000000
#guard assumedCeiling true == 150000
#guard assumedDurationMonths .overdraft == 3
#guard assumedDurationMonths .bridging == 12
#guard assumedDurationMonths .openEndedProperty == 240
#guard sharedEquityGrowth 200 (-50) == 200
#guard sharedEquityGrowth (-10) (-50) == 0

-- Art. 17(5) and (6): a variable rate uncapped loan needs the additional APRC and the warning;
-- a 5-year fixed loan with renegotiation needs neither under Art. 17(6).
#guard additionalAPRCRequired true false && aprcWarningRequired true false false
#guard !aprcWarningRequired true false true
#guard !additionalAPRCRequired true true

/-! ## Creditworthiness (Art. 18) -/

-- Thorough, documented, likely to repay.
def goodAssessment : Assessment := ⟨true, true, true, false, false⟩
-- Granted on the house value alone, for a purchase; and for a renovation.
def equityLed : Assessment := { goodAssessment with reliesOnPropertyValue := true }
def renovation : Assessment := { equityLed with constructOrRenovate := true }

#guard mayGrant goodAssessment
#guard !mayGrant equityLed
#guard mayGrant renovation
#guard !mayGrant { goodAssessment with likelyToMeetObligations := false }
#guard !mayCancelForIncorrectAssessment false
#guard mayCancelForIncorrectAssessment true
#guard reassessmentRequired true false
#guard !reassessmentRequired true true

/-! ## Foreign currency loans (Art. 23) and indexes (Art. 24) -/

-- CHF 300 000 outstanding; EUR per CHF 0.9200 at conclusion (scale 10 000). At 1.1000 the
-- euro value rose 19.6 %: no mandatory warning; at 1.1100 it rose 20.65 %: warning.
#guard !warningDueRates 30000000 9200 11000
#guard warningDueRates 30000000 9200 11100
-- A fall of more than 20 %.
#guard warningDueRates 30000000 9200 7300
#guard fxFrameworkAdequate true false
#guard !fxFrameworkAdequate false false
#guard alternativeCurrencyAllowed "EUR" "EUR" "EUR" true false "EUR"
#guard !alternativeCurrencyAllowed "PLN" "EUR" "EUR" true false "EUR"
#guard alternativeCurrencyAllowed "PLN" "EUR" "HUF" false true "HUF"
#guard conversionRate 10840 none == 10840
#guard conversionRate 10840 (some 10500) == 10500
#guard illustrationRequired none
#guard illustrationRequired (some 25)
#guard !illustrationRequired (some 15)

#guard Index.compliant ⟨true, true, true, true, true⟩
#guard !Index.compliant ⟨true, true, true, true, false⟩

/-! ## Early repayment (Art. 25) -/

-- EUR 150 000 outstanding, EUR 40 000 repaid, EUR 60 000 of interest and costs remaining.
#guard costReduction 6000000 4000000 15000000 == 1600000
#guard costReduction 6000000 15000000 15000000 == 6000000

-- Member State allowing compensation capped at EUR 3 000; a creditor claiming EUR 5 000 with a
-- loss of EUR 4 000 (reinvestment loss): EUR 3 000. Without a cap: EUR 4 000 (the loss).
def capped : CompensationRule := { allowed := true, cap := some 300000 }
def uncapped : CompensationRule := { allowed := true }
def firstFiveYears : CompensationRule := { allowed := true, periodMonths := some 60 }
#guard compensation capped true 30 500000 400000 == 300000
#guard compensation uncapped true 30 500000 400000 == 400000
#guard compensation uncapped true 30 200000 400000 == 200000
#guard compensation uncapped false 30 500000 400000 == 0
#guard compensation { allowed := false } true 30 500000 400000 == 0
#guard compensation firstFiveYears true 59 500000 400000 == 400000
#guard compensation firstFiveYears true 60 500000 400000 == 0

#guard mayRepayEarly true true true
#guard !mayRepayEarly true true false
#guard mayRepayEarly true false false
#guard mayRepayEarly false true false

/-! ## Arrears and foreclosure (Art. 28) -/

#guard defaultChargeAdmissible true 5000 5000
#guard !defaultChargeAdmissible true 6000 5000
#guard defaultChargeAdmissible false 6000 5000
#guard additionalCharge true 10000 25000 == 10000
#guard additionalCharge false 10000 25000 == 0
-- Debt EUR 180 000, property sold for EUR 150 000: EUR 30 000 remain, unless the parties agreed
-- that the security suffices.
#guard residualDebt 18000000 15000000 false == 3000000
#guard residualDebt 18000000 15000000 true == 0
#guard residualDebt 18000000 20000000 false == 0
#guard Forbearance.currencyConversion ∈ forbearanceList

end EuLaw.Consumer.MortgageCreditTests
