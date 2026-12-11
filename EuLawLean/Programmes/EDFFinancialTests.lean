import EuLawLean.Programmes.EDFFinancial

/-!
# Financial regulation of the 11th EDF (Regulation 2018/1877): tests

Worked cases for `EDFFinancial.lean`. Dates checked against the calendar; amounts in cents. The
ECB rate, the keys and the amounts are illustrative inputs; no holiday list is used unless
stated.
-/

namespace EuLaw.Programmes.EDFFinancial.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Budget EuLaw.Programmes.EDFFinancial

/-! ## Arts. 58 and 59 -/

#guard entryIntoForce == ⟨2018, 12, 6⟩
#guard !repealed2015_323 ⟨2018, 12, 5⟩
#guard repealed2015_323 ⟨2018, 12, 6⟩

/-! ## Arts. 4, 7 and 8 -/

#guard principles.length == 6
#guard principles.contains .universality
#guard !mayRaiseLoans
#guard revenueCoversPayments 1000 900
#guard !revenueCoversPayments 900 1000
-- Art. 8(5): a Member State contribution agreed in euros is available on the estimate, but may
-- be paid out only once received; a gift is available only once received.
#guard resourcesAvailable .externalContribution false true
#guard !paymentAgainstRevenueAllowed false
#guard !resourcesAvailable .earmarked false true
#guard !donationAccepted false

/-! ## Arts. 16 to 18, 26 and 45 -/

#guard Role.accountingOfficer.holder == .commissionAccountingOfficer
#guard Role.internalAuditor.holder == .commissionInternalAuditor
#guard Role.investmentFacilityManager.holder == .eib
-- Art. 17(2): the Commission may stand in for a national authorising officer who fails to act,
-- in indirect management only.
#guard commissionMaySubstitute true true
#guard !commissionMaySubstitute false true
#guard !commissionLiableForInvestmentFacility

/-! ## Art. 19: the contribution for 2027 (year n = 2026) -/

#guard proposalDeadline 2026 .first == ⟨2026, 10, 15⟩
#guard firstCouncilDeadline 2026 == ⟨2026, 11, 15⟩
#guard firstPaymentDeadline 2026 == ⟨2027, 1, 21⟩
#guard proposalDeadline 2026 .second == ⟨2027, 6, 15⟩
#guard statementDeadline 2026 == ⟨2027, 6, 15⟩
#guard proposalDeadline 2026 .third == ⟨2027, 10, 10⟩
#guard proposalInTime 2026 .first ⟨2026, 10, 14⟩
#guard !proposalInTime 2026 .first ⟨2026, 10, 16⟩

-- Second instalment: proposal on Tuesday 15 June 2027, Council by Tuesday 6 July 2027; a
-- decision on 2 July 2027 gives a payment deadline of Friday 23 July 2027.
#guard Date.ofDays (councilDeadline [] 2026 .second ⟨2027, 6, 15⟩) == ⟨2027, 7, 6⟩
#guard Date.ofDays (paymentDeadline [] 2026 .second ⟨2027, 7, 2⟩) == ⟨2027, 7, 23⟩

-- Third instalment: a proposal on Saturday 9 October 2027 gives 30 October, a Saturday, so the
-- Council deadline moves to Monday 1 November 2027 (Art. 3(4) of Regulation 1182/71).
#guard Date.ofDays (councilDeadline [] 2026 .third ⟨2027, 10, 8⟩) == ⟨2027, 10, 29⟩
#guard Date.ofDays (councilDeadline [] 2026 .third ⟨2027, 10, 9⟩) == ⟨2027, 11, 1⟩
-- With 1 November as a holiday, the deadline moves to 2 November.
#guard Date.ofDays (councilDeadline [⟨2027, 11, 1⟩] 2026 .third ⟨2027, 10, 9⟩) == ⟨2027, 11, 2⟩

-- The first instalment's deadline is fixed whatever the date of the decision.
#guard Date.ofDays (paymentDeadline [] 2026 .first ⟨2026, 11, 10⟩) == ⟨2027, 1, 21⟩

-- Art. 19(6): EUR 3 billion ceiling, EUR 2.8 billion annual amount, instalments of 1, 1 and
-- 0.8 billion: lawful; a third instalment of 0.9 billion would exceed the annual amount.
/-- Art. 19(6): a lawful plan for 2027 (illustrative amounts). -/
def plan : YearPlan :=
  { ceiling := 300000000000, annual := 280000000000, first := 100000000000,
    second := 100000000000, third := 80000000000 }
/-- Art. 19(6): the same plan with instalments above the annual amount. -/
def planOver : YearPlan := { plan with third := 90000000000 }
#guard plan.lawful
#guard !planOver.lawful
#guard !ceilingChangeLawful 300 310 false
#guard ceilingChangeLawful 300 310 true
#guard revisionAllowed 280 250
#guard !revisionAllowed 280 280

-- Art. 19(1): a Member State with an illustrative key of 20.5798 % (in units of 0.0001 %) of an
-- instalment of EUR 1 billion.
#guard share 100000000000 205798 1000000 == 20579800000

-- Art. 19(7) and Arts. 20 and 21: destinations.
#guard (Split.total ⟨250000000000, 30000000000⟩) == 280000000000
#guard contributionDestination .commission == .commissionSpecialAccount
#guard contributionDestination .eib == .investmentFacility
#guard interestDestination .commission == .internalAgreementAccounts

/-! ## Art. 20 -/

-- Art. 20(1): a call of 600 draws 300 and 200 from the two earlier EDFs, then 100.
#guard allocate [300, 200, 1000] 600 == [300, 200, 100]
#guard allocate [300, 200, 1000] 250 == [250, 0, 0]
-- Art. 20(5): an instalment paid on 21 January 2027 compensates negative interest up to
-- 1 December 2026.
#guard negativeInterestCutoff ⟨2027, 1, 21⟩ == ⟨2026, 12, 1⟩
#guard negativeInterestCutoff ⟨2027, 7, 23⟩ == ⟨2027, 6, 1⟩

/-! ## Art. 21: late payment of the first 2027 instalment (due 21 January 2027) -/

#guard rateReferenceDay ⟨2027, 1, 21⟩ == ⟨2027, 1, 1⟩
#guard monthsOfDelay ⟨2027, 1, 21⟩ ⟨2027, 2, 20⟩ == 0
#guard monthsOfDelay ⟨2027, 1, 21⟩ ⟨2027, 2, 21⟩ == 1
#guard monthsOfDelay ⟨2027, 1, 21⟩ ⟨2028, 1, 21⟩ == 12
#guard contributionRate 215 1 == 440
-- EUR 10 million paid on 15 March 2027: 53 days at 4.40 %, EUR 63 890.41.
#guard contributionInterest (fun _ => 215) ⟨2027, 1, 21⟩ ⟨2027, 3, 15⟩ 1000000000 == 6389041
#guard contributionInterest (fun _ => 215) ⟨2027, 1, 21⟩ ⟨2027, 1, 21⟩ 1000000000 == 0

/-! ## Art. 24: commitment periods -/

#guard !commitmentAllowed false
-- A financing agreement with an ACP State concluded on 15 March 2023: three years end on
-- Sunday 15 March 2026, moved to Monday 16 March 2026; extended by 12 months (Art. 24(3)) to
-- Monday 15 March 2027.
/-- Art. 24(3): a financing agreement concluded on 15 March 2023, with a 12-month extension. -/
def fa : Window := { start := ⟨2023, 3, 15⟩, period := .threeYear, extensionMonths := 12 }
#guard Date.ofDays (fa.endDay [] false) == ⟨2026, 3, 16⟩
#guard Date.ofDays (fa.endDay [] (extensionAllowed .threeYear true false false)) == ⟨2027, 3, 15⟩
-- Art. 24(5): EUR 4 million committed, EUR 3.5 million contracted: EUR 0.5 million decommitted
-- after the end of the extended period, nothing before.
#guard decommitted [] fa true ⟨2027, 3, 16⟩ 400000000 350000000 == 50000000
#guard decommitted [] fa true ⟨2027, 3, 15⟩ 400000000 350000000 == 0
-- Art. 24(4): the two-year period needs indirect management and an accepted justification.
#guard !extensionAllowed .twoYear true false true
#guard extensionAllowed .twoYear false true true
#guard !twoYearRuleApplies false true false
#guard twoYearRuleApplies false false false

/-! ## Art. 25: payments -/

#guard edfCategory true .other == .report
#guard edfCategory true .complexReport == .complexReport
#guard edfCategory false .other == .other
-- A request registered on 1 March 2027: 60 days (30 April 2027) under Art. 25(2), 30 days
-- (31 March 2027) under Art. 116(1)(c) FR alone.
#guard Date.ofDays (paymentTimeLimit [] true .other ⟨2027, 3, 1⟩) == ⟨2027, 4, 30⟩
#guard Date.ofDays (paymentTimeLimit [] false .other ⟨2027, 3, 1⟩) == ⟨2027, 3, 31⟩
#guard chargeSplit 700 1000 == (700, 300)
#guard chargeSplit 1500 1000 == (1000, 0)

/-! ## Arts. 38, 39, 41, 44, 46, 47, 51 and 52: accounts for 2025 -/

#guard financialImplementationReportDeadline 2025 == ⟨2026, 3, 15⟩
#guard provisionalAccountsDeadline 2025 == ⟨2026, 3, 31⟩
#guard courtObservationsDeadline 2025 == ⟨2026, 6, 15⟩
#guard finalAccountsDeadline 2025 == ⟨2026, 7, 31⟩
#guard publicationDeadline 2025 == ⟨2026, 11, 15⟩
#guard eibDraftDeadline 2025 == ⟨2026, 2, 28⟩
#guard eibFinalDeadline 2025 == ⟨2026, 6, 30⟩

-- Discharge for 2025: a Parliament decision of 6 May 2027 on a qualified-majority Council
-- recommendation of 17 February 2027 is regular and in time; one of 20 May 2027 is late and
-- the reasons must be given to the Commission.
/-- Art. 44: a regular discharge for 2025. -/
def d2025 : Discharge :=
  { year := 2025, councilRecommendation := some ⟨2027, 2, 17⟩, qualifiedMajority := true,
    parliamentDecision := ⟨2027, 5, 6⟩ }
/-- Art. 44 with Art. 266 FR: a late discharge for 2025. -/
def d2025late : Discharge := { d2025 with parliamentDecision := ⟨2027, 5, 20⟩ }
/-- Art. 44 with Art. 266 FR: a discharge without a Council recommendation. -/
def d2025noRec : Discharge := { d2025 with councilRecommendation := none }
#guard d2025.procedural && d2025.inTime
#guard !d2025late.inTime && d2025late.reasonsDue
#guard !d2025noRec.procedural
#guard Manager.commission.dischargeRoute == .parliament
#guard Manager.eib.dischargeRoute == .eibThirdPartyMandate
#guard recordsKeptUntil ⟨2027, 5, 6⟩ == ⟨2032, 5, 6⟩
#guard eibEstimatesInTime 2026 ⟨2026, 8, 31⟩
#guard !eibEstimatesInTime 2026 ⟨2026, 9, 1⟩
#guard !proceedsForObligations ⟨2030, 12, 31⟩
#guard proceedsForObligations ⟨2031, 1, 1⟩

/-! ## Arts. 55 to 57 -/

#guard balancesReduceContributions false
#guard !balancesReduceContributions true
#guard reductionFor 50000000 1 4 == 12500000
#guard regulationApplies .tenth false
#guard !regulationApplies .tenth true
#guard regulationApplies .eleventh true
-- Art. 57: an Internal Agreement in force on 1 March 2015 (between 1 October 2014 and
-- 30 September 2015): first contributions under Arts. 19 to 22 for 2016; one in force on
-- 1 October 2015: for 2017.
#guard firstContributionYear ⟨2015, 3, 1⟩ == 2016
#guard firstContributionYear ⟨2015, 10, 1⟩ == 2017
#guard firstContributionYear ⟨2015, 9, 30⟩ == 2016

end EuLaw.Programmes.EDFFinancial.Tests
