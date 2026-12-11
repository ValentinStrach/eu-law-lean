import EuLawLean.Finance.Transparency

/-!
# Tests for the Transparency Directive module (Directive 2004/109/EC, consolidated 9 January 2024)

Realistic cases: home Member State of a German share issuer, a US issuer and a bond issuer,
reporting deadlines for a calendar-year issuer, Art. 8 exemptions, major holdings notifications
of an asset manager (direct, attributed, trading book, market maker, derivatives), the trading-day
deadlines around Christmas and the maximum fines.
-/

namespace EuLaw.Finance.Transparency.Tests

open EuLaw.Time EuLaw.Finance.Transparency

/-! ## Home Member State (Art. 2(1)(i)) -/

-- Member States numbered: 1 Germany, 2 France, 3 Netherlands, 4 Ireland.
/-- Test fixture (Directive 2004/109/EC). -/
def germanAG : Issuer := ⟨true, 0, some 1, [1, 2]⟩
/-- Test fixture (Directive 2004/109/EC). -/
def usIssuer : Issuer := ⟨true, 0, none, [3, 4]⟩
/-- Test fixture (Directive 2004/109/EC). -/
def bondIssuer : Issuer := ⟨false, eur 100000, some 2, [3, 4]⟩
/-- Test fixture (Directive 2004/109/EC). -/
def retailBondIssuer : Issuer := ⟨false, eur 500, some 2, [3, 4]⟩

-- A German share issuer: Germany only, even if also listed in Paris.
#guard germanAG.eligibleHomes == [1]
#guard !germanAG.validChoice 2
-- A US issuer listed in Amsterdam and Dublin chooses between them.
#guard usIssuer.eligibleHomes == [3, 4]
#guard usIssuer.validChoice 4
#guard !usIssuer.validChoice 1
-- A French issuer of EUR 100 000 bonds listed in Amsterdam and Dublin: France or either market.
#guard bondIssuer.eligibleHomes == [2, 3, 4]
-- With EUR 500 bonds it falls under point (i): France only.
#guard retailBondIssuer.eligibleHomes == [2]

-- Three-year lock: choice of 15 March 2024 cannot be changed on 1 March 2027, can on 15 March 2027.
#guard !mayChangeChoiceII ⟨2024, 3, 15⟩ ⟨2027, 3, 1⟩ false false
#guard mayChangeChoiceII ⟨2024, 3, 15⟩ ⟨2027, 3, 15⟩ false false
-- Earlier if delisted from every regulated market in the Union.
#guard mayChangeChoiceII ⟨2024, 3, 15⟩ ⟨2025, 1, 10⟩ true false
-- Third-country issuer: change only after delisting in its home Member State.
#guard !mayChangeChoiceThirdCountry false true
#guard mayChangeChoiceThirdCountry true true

-- US issuer first admitted 10 February 2026: disclosure by 10 May 2026.
#guard disclosureDeadline ⟨2026, 2, 10⟩ == ⟨2026, 5, 10⟩
-- Issuer admitted in 2010 without disclosed choice: period ran from 27 November 2015.
#guard disclosureDeadline ⟨2010, 6, 1⟩ == ⟨2016, 2, 27⟩
-- Without disclosure, after 10 May 2026 both the Netherlands and Ireland are home Member States.
#guard homeStates usIssuer none ⟨2026, 2, 10⟩ ⟨2026, 6, 1⟩ == [3, 4]
#guard homeStates usIssuer none ⟨2026, 2, 10⟩ ⟨2026, 4, 1⟩ == []
-- A late choice of Ireland disclosed on 1 July 2026 ends the plurality.
#guard homeStates usIssuer (some (4, ⟨2026, 7, 1⟩)) ⟨2026, 2, 10⟩ ⟨2026, 8, 1⟩ == [4]
#guard homeStates germanAG none ⟨2026, 2, 10⟩ ⟨2026, 8, 1⟩ == [1]

/-! ## Periodic reports (Arts. 4, 5 and 8) -/

-- Calendar-year issuer, FY 2026: annual report by 30 April 2027, half-yearly by 30 September 2026.
#guard annualReportDeadline ⟨2026, 12, 31⟩ == ⟨2027, 4, 30⟩
#guard halfYearlyReportDeadline ⟨2026, 6, 30⟩ == ⟨2026, 9, 30⟩
-- Report published 28 April 2027 stays available until 28 April 2037.
#guard availableUntil ⟨2027, 4, 28⟩ == ⟨2037, 4, 28⟩
-- ESEF: FY starting 1 January 2020 is covered; with the national delay, only from 2021.
#guard esefRequired ⟨2020, 1, 1⟩ false
#guard !esefRequired ⟨2020, 1, 1⟩ true
#guard esefRequired ⟨2021, 1, 1⟩ true

/-- Test fixture (Directive 2004/109/EC). -/
def shareIssuer : PeriodicProfile := ⟨.other, false, 0, false, false, 0, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def wholesale : PeriodicProfile := ⟨.other, true, eur 100000, false, false, 0, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def legacy50k : PeriodicProfile := ⟨.other, true, eur 50000, true, false, 0, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def new50k : PeriodicProfile := ⟨.other, true, eur 50000, false, false, 0, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def bund : PeriodicProfile := ⟨.state, true, eur 1000, false, false, 0, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def smallBank : PeriodicProfile := ⟨.other, true, eur 1000, false, true, eur 80000000, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def bigBank : PeriodicProfile := ⟨.other, true, eur 1000, false, true, eur 150000000, false⟩
/-- Test fixture (Directive 2004/109/EC). -/
def optionsBoth : Art8Options := ⟨true, true⟩
/-- Test fixture (Directive 2004/109/EC). -/
def optionsNone : Art8Options := ⟨false, false⟩

#guard shareIssuer.annualRequired && shareIssuer.halfYearlyRequired optionsNone
#guard !wholesale.annualRequired
#guard !legacy50k.annualRequired
#guard new50k.annualRequired
#guard !bund.annualRequired
-- Art. 8(2): EUR 80 million of continuous debt: no half-yearly report where the option is taken.
#guard smallBank.annualRequired && !smallBank.halfYearlyRequired optionsBoth
#guard smallBank.halfYearlyRequired optionsNone
#guard bigBank.halfYearlyRequired optionsBoth

/-- Test fixture (Directive 2004/109/EC). -/
def fullReport : AnnualReport := ⟨true, true, true, true, true⟩
/-- Test fixture (Directive 2004/109/EC). -/
def noAssurance : AnnualReport := ⟨true, true, true, true, false⟩
#guard fullReport.complete true
#guard noAssurance.complete false
#guard !noAssurance.complete true

/-! ## Major holdings (Arts. 9, 10, 13 and 13a) -/

#guard (thresholds noOptions).length == 8
#guard strictlyIncreasing (thresholds ⟨true, true⟩)
-- Fund manager rising from 4.8 % to 5.2 %: notification.
#guard mustNotify (thresholds noOptions) ⟨480, 10000⟩ ⟨520, 10000⟩
-- Falling from 25.5 % to 24.9 %: notification.
#guard mustNotify (thresholds noOptions) ⟨2550, 10000⟩ ⟨2490, 10000⟩
-- From 11 % to 14 %: nothing.
#guard !mustNotify (thresholds noOptions) ⟨1100, 10000⟩ ⟨1400, 10000⟩
-- Exactly reaching 50 % counts.
#guard mustNotify (thresholds noOptions) ⟨4999, 10000⟩ ⟨5000, 10000⟩
-- Two-thirds option: 70 % to 68 % is notified, not under the default list.
#guard mustNotify (thresholds ⟨false, true⟩) ⟨70, 100⟩ ⟨66, 100⟩
#guard !mustNotify (thresholds noOptions) ⟨70, 100⟩ ⟨66, 100⟩

-- Asset manager: 300 000 direct, 150 000 by proxy and 100 000 via a subsidiary, of 10 million.
/-- Test fixture (Directive 2004/109/EC). -/
def manager : Holdings :=
  ⟨300000, [(.proxy, 150000), (.controlledUndertaking, 100000)], 50000, 400000, false, 20000⟩
#guard countedVotes manager 10000000 == 550000
-- With a trading book above 5 % (600 000), the trading book counts too.
/-- Test fixture (Directive 2004/109/EC). -/
def managerBigBook : Holdings := { manager with tradingBook := 600000 }
#guard countedVotes managerBigBook 10000000 == 1150000
-- A trading book used to vote always counts.
/-- Test fixture (Directive 2004/109/EC). -/
def managerVoting : Holdings := { manager with tradingBookUsed := true }
#guard countedVotes managerVoting 10000000 == 950000

-- Market maker: crossing 5 % is exempt, crossing 10 % is not.
#guard !mustNotify (thresholdsFor (thresholds noOptions) true) ⟨450, 10000⟩ ⟨550, 10000⟩
#guard mustNotify (thresholdsFor (thresholds noOptions) false) ⟨450, 10000⟩ ⟨550, 10000⟩

-- Derivatives: a call option on 200 000 shares and a cash-settled swap on 300 000 with delta 0.5.
/-- Test fixture (Directive 2004/109/EC). -/
def callOption : Instrument := ⟨200000, .physical, 0, true⟩
/-- Test fixture (Directive 2004/109/EC). -/
def cfd : Instrument := ⟨300000, .cashOnly, 5000, true⟩
/-- Test fixture (Directive 2004/109/EC). -/
def shortPut : Instrument := ⟨1000000, .cashOnly, 8000, false⟩
#guard instrumentVotes [callOption, cfd] == 350000
#guard instrumentVotes [callOption, cfd, shortPut] == 350000

-- Shares 3 % and instruments rising from 1 % to 2.5 %: only the aggregate crosses 5 %.
#guard notifications (thresholds noOptions) ⟨300, 100, 10000⟩ ⟨300, 250, 10000⟩ == [.aggregate]

/-! ## Trading-day deadlines (Arts. 12 and 14) -/

-- Learnt on Monday 7 December 2026: notify by Friday 11 December.
#guard Date.ofDays (holderDeadline [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 11⟩
-- Notification received Friday 11 December: issuer publishes by Wednesday 16 December.
#guard Date.ofDays (issuerDeadline [] (holderDeadline [] ⟨2026, 12, 7⟩)) == ⟨2026, 12, 16⟩
-- Christmas: learnt Wednesday 23 December 2026, holidays 24, 25 and 31 December and 1 January.
/-- Test fixture (Directive 2004/109/EC). -/
def xmas : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (holderDeadline xmas ⟨2026, 12, 23⟩) == ⟨2027, 1, 4⟩
#guard Date.ofDays (issuerDeadline xmas (holderDeadline xmas ⟨2026, 12, 23⟩)) == ⟨2027, 1, 7⟩
-- Own shares: buy-back crossing 5 % on Thursday 10 December 2026: disclose by Wednesday 16.
#guard Date.ofDays (ownSharesDeadline [] ⟨2026, 12, 10⟩) == ⟨2026, 12, 16⟩
#guard mustNotify ownShareThresholds ⟨490, 10000⟩ ⟨510, 10000⟩
-- Total voting rights changed on 14 February 2028: disclosed as at 29 February 2028.
#guard totalVotingRightsDate ⟨2028, 2, 14⟩ == ⟨2028, 2, 29⟩

/-! ## Sanctions (Arts. 28a and 28b) -/

-- Mid-cap with EUR 50 million turnover: EUR 10 million cap.
#guard legalMax (eur 50000000) none == eur 10000000
-- Group with EUR 2 billion consolidated turnover: EUR 100 million.
#guard legalMax (eur 2000000000) none == eur 100000000
-- Profit of EUR 80 million from a concealed stake: EUR 160 million.
#guard legalMax (eur 2000000000) (some (eur 80000000)) == eur 160000000
-- Natural person: EUR 2 million, or twice a EUR 3 million gain.
#guard naturalMax none == eur 2000000
#guard naturalMax (some (eur 3000000)) == eur 6000000
#guard Breach.majorHolding.votingSuspensionAvailable
#guard !Breach.periodicOrIssuer.votingSuspensionAvailable

end EuLaw.Finance.Transparency.Tests
