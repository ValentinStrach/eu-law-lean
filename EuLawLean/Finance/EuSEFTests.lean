import EuLawLean.Finance.EuSEF

/-!
# Tests for the EuSEF module (Regulation (EU) No 346/2013, consolidated 9 January 2024)

Realistic cases: a small social impact fund manager and a large authorised AIFM, the 70 % and
30 % portfolio tests, work-integration social enterprises and a third-country undertaking,
eligible investors around the EUR 100 000 threshold, own funds of a growing manager, the
registration and change deadlines (including the Christmas holidays), pre-marketing and the
marketing passport.
-/

namespace EuLaw.Finance.EuSEF.Tests

open EuLaw.Time EuLaw.Finance.EuSEF

-- Member States numbered: 1 France, 2 Germany, 3 Netherlands, 4 Italy.

/-! ## Dates (Arts. 18a and 29) -/

#guard Institutions.OfficialJournal.entryIntoForce published none == ⟨2013, 5, 15⟩
#guard applies ⟨2013, 7, 22⟩ && !applies ⟨2013, 7, 21⟩
#guard esapApplies ⟨2028, 1, 10⟩ && !esapApplies ⟨2028, 1, 9⟩

/-! ## Scope (Art. 2) -/

/-- Test fixture (Art. 2(1)): a French impact fund manager with EUR 120 million. -/
def smallManager : Manager := ⟨eur 120000000, true, true, false, true, true⟩
/-- Test fixture (Art. 2(1)): the same manager grown to EUR 600 million, not authorised. -/
def grownManager : Manager := { smallManager with aum := eur 600000000 }
/-- Test fixture (Art. 2(2)): an authorised AIFM with EUR 2 billion. -/
def largeAIFM : Manager := ⟨eur 2000000000, true, false, true, true, true⟩
/-- Test fixture (Art. 2(1)(b)): a manager established outside the Union. -/
def nonEUManager : Manager := { smallManager with establishedInUnion := false }

#guard smallManager.regime == .registered
-- EUR 500 million exactly is still within the threshold of Art. 3(2)(b) AIFMD.
#guard ({ smallManager with aum := eur 500000000 } : Manager).regime == .registered
#guard grownManager.regime == .outside
#guard largeAIFM.regime == .authorised
#guard nonEUManager.regime == .outside
-- An authorised AIFM that does not intend to use the designation is outside.
#guard ({ largeAIFM with intendsDesignation := false } : Manager).regime == .outside

-- Art. 2(2): which provisions apply to the authorised AIFM.
#guard appliesToAuthorised .art18a && appliesToAuthorised (.art14_1 4)
#guard !appliesToAuthorised (.art14_1 3) && !appliesToAuthorised .art11
-- Art. 2(3) and Art. 3(1), second subparagraph.
#guard mayManageUCITS true true true && !mayManageUCITS false true true
#guard !mayRegisterAsExternal true

/-! ## Portfolio (Arts. 3(1)(b) and 5(1)) -/

/-- Test fixture (Art. 5(1)): EUR 10 million committed, EUR 0,5 million costs, EUR 0,5 million
    cash, 70 % qualifying and 30 % other assets. -/
def balanced : Portfolio := ⟨eur 10000000, eur 500000, eur 500000, eur 6300000, eur 2700000⟩
/-- Test fixture (Art. 5(1)): EUR 100 000 more in listed bonds. -/
def overweight : Portfolio := { balanced with nonQualifying := eur 2800000 }

#guard balanced.base == eur 9000000
#guard balanced.nonQualifyingOk && balanced.qualifyingTargetMet
#guard !overweight.nonQualifyingOk

/-! ## Qualifying portfolio undertakings (Art. 3(1)(d)) -/

/-- Test fixture (Art. 3(1)(d)): a French work-integration enterprise. -/
def workIntegration : Undertaking :=
  ⟨false, true, some .productionMethod, true, true, true, .memberState⟩
/-- Test fixture (Art. 3(1)(d)(v)): a third-country microfinance lender with tax agreements with
    France, Germany and the Netherlands. -/
def microfinance : Undertaking :=
  { workIntegration with route := some .financesSocialUndertakings,
                         location := .thirdCountry false [1, 2, 3] }

#guard workIntegration.qualifies 1 [1, 2]
#guard microfinance.qualifies 1 [2, 3]
-- Marketing also in Italy, with which there is no agreement, disqualifies it.
#guard !microfinance.qualifies 1 [2, 4]
#guard !({ microfinance with location := .thirdCountry true [1, 2, 3] } : Undertaking).qualifies 1 [2]
-- Admitted to an MTF when the fund invests.
#guard !({ workIntegration with listedAtInvestment := true } : Undertaking).qualifies 1 []
-- Profits paid out to shareholders rather than used for the social objective.
#guard !({ workIntegration with profitsPrimarilyForObjective := false } : Undertaking).qualifies 1 []

/-! ## Qualifying investments (Art. 3(1)(e)) -/

#guard Instrument.loan.qualifying true && Instrument.otherParticipation.qualifying true
#guard !(Instrument.parentEquity false).qualifying true
#guard !Instrument.other.qualifying true

/-! ## Leverage (Art. 5(2) and (3)) -/

/-- Test fixture (Art. 5(3)): bridge loan of EUR 1 million against EUR 4 million uncalled. -/
def bridge : Leverage := ⟨eur 10000000, eur 10000000, eur 4000000, eur 1000000⟩

#guard bridge.ok
#guard !({ bridge with borrowing := eur 5000000 } : Leverage).ok
#guard !({ bridge with exposure := eur 12000000 } : Leverage).ok

/-! ## Eligible investors (Art. 6) -/

#guard (⟨.professionalPerSe, 0, false, false⟩ : Investor).eligible
#guard (⟨.professionalOnRequest, eur 50000, false, false⟩ : Investor).eligible
#guard (⟨.retail, eur 100000, true, false⟩ : Investor).eligible
#guard !(⟨.retail, eur 100000 - 1, true, false⟩ : Investor).eligible
-- A portfolio manager of the manager invests EUR 5 000 in her own fund.
#guard (⟨.retail, eur 5000, false, true⟩ : Investor).eligible

/-! ## Own funds (Art. 11) -/

#guard additionalOwnFunds (eur 100000000) == 0
-- EUR 400 million: 0,02 % of 150 million = EUR 30 000.
#guard additionalOwnFunds (eur 400000000) == eur 30000
#guard capitalRequirement (eur 400000000) 0 == eur 80000
-- A EUR 20 000 guarantee replaces at most half of EUR 30 000.
#guard capitalRequirement (eur 400000000) (eur 20000) == eur 65000
-- Fixed overheads of EUR 600 000: one eighth is EUR 75 000.
#guard ownFundsOk (eur 80000) (eur 600000) (eur 400000000) 0
#guard !ownFundsOk (eur 80000) (eur 700000) (eur 400000000) 0
#guard !ownFundsOk (eur 49999) 0 (eur 100000000) 0

/-! ## Annual report and information (Arts. 13 and 14) -/

-- Financial year ending 31 December 2025: report by Tuesday 30 June 2026.
#guard Date.ofDays (annualReportDeadline [] ⟨2025, 12, 31⟩) == ⟨2026, 6, 30⟩
#guard (⟨true, true, true, true, true, true, true, false⟩ : AnnualReport).complete == false
#guard missingInfo .authorised [.socialImpactTargeted] == [.impactMethodology, .otherAssets]
#guard missingInfo .registered allInfo == []

/-! ## Registration (Arts. 15, 15a and 15b) -/

/-- Test fixture (Art. 15(1) and (2)): a complete application. -/
def app : Application := ⟨true, true, true, [1, 2], true, true⟩

#guard app.registrable
#guard !({ app with arrangementsDescribed := false } : Application).registrable
#guard (⟨true, true, app, [1]⟩ : FundApplication).registrable
#guard !(⟨true, false, app, [1]⟩ : FundApplication).registrable

-- Complete on Monday 2 March 2026: two months end on Saturday 2 May, moved to Monday 4 May.
#guard Date.ofDays (registrationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Complete on 25 October 2025: 25 and 26 December are holidays, then a weekend: 29 December.
#guard Date.ofDays (registrationDeadline Reg1182_71.christmas2025 ⟨2025, 10, 25⟩) == ⟨2025, 12, 29⟩
#guard Date.ofDays (fundRegistrationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
#guard Date.ofDays (homeAnswerDeadline [] ⟨2026, 9, 14⟩) == ⟨2026, 10, 14⟩
-- Art. 15b: appeal for silence only after the deadline.
#guard !appealAvailable [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ .pending
#guard appealAvailable [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ .pending
#guard appealAvailable [] ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ .refused

-- Art. 15(6): change notified on Monday 14 September 2026.
#guard Date.ofDays (changeDeadline [] ⟨2026, 9, 14⟩ 0) == ⟨2026, 10, 14⟩
-- Extended by one month: Saturday 14 November, moved to Monday 16 November.
#guard Date.ofDays (changeDeadline [] ⟨2026, 9, 14⟩ 1) == ⟨2026, 11, 16⟩
#guard changeDeadline [] ⟨2026, 9, 14⟩ 3 == changeDeadline [] ⟨2026, 9, 14⟩ 1
#guard mayImplementChange [] ⟨2026, 9, 14⟩ 0 false ⟨2026, 10, 15⟩
#guard !mayImplementChange [] ⟨2026, 9, 14⟩ 0 false ⟨2026, 10, 14⟩
#guard !mayImplementChange [] ⟨2026, 9, 14⟩ 0 true ⟨2027, 1, 4⟩

/-! ## Marketing passport and measures (Arts. 16, 17, 19 and 22) -/

#guard notificationNeeded [1] [1, 2] 1 3
#guard notificationNeeded [1] [1, 2] 2 1
#guard !notificationNeeded [1] [1, 2] 1 2
#guard hostMayImpose true true .protectiveMeasure
#guard !hostMayImpose false true .protectiveMeasure
#guard !hostMayImpose true true .fee

/-- Test fixture (Art. 15(3)): a registered manager marketing a French fund. -/
def live : Status := ⟨.registered, true, false, true, none⟩

#guard live.mayMarket ⟨2026, 12, 11⟩
#guard !({ live with prohibitedOn := some ⟨2026, 12, 1⟩ } : Status).mayMarket ⟨2026, 12, 11⟩
#guard ({ live with prohibitedOn := some ⟨2026, 12, 12⟩ } : Status).mayMarket ⟨2026, 12, 11⟩
-- Art. 15a: an authorised AIFM's fund not yet registered.
#guard !(⟨.authorised, false, false, true, none⟩ : Status).mayMarket ⟨2026, 12, 11⟩
#guard (measuresAvailable (.investorInformation true)).length == 2
#guard measuresAvailable (.investorInformation false) == []

/-! ## Pre-marketing (Art. 4a) -/

#guard (⟨false, false, false, true, false, true⟩ : PreMarketing).allowed
#guard !(⟨false, false, false, true, false, false⟩ : PreMarketing).allowed
#guard !(⟨true, false, false, false, false, false⟩ : PreMarketing).allowed
-- Pre-marketing started on Thursday 15 January 2026: letter by Thursday 29 January.
#guard Date.ofDays (letterDeadline [] ⟨2026, 1, 15⟩) == ⟨2026, 1, 29⟩
-- Started 1 February 2026: professional subscriptions up to 1 August 2027 are marketing.
#guard deemedMarketing ⟨2026, 2, 1⟩ ⟨2027, 8, 1⟩ true
#guard !deemedMarketing ⟨2026, 2, 1⟩ ⟨2027, 8, 2⟩ true
#guard ThirdParty.tiedAgent.mayPreMarket && !ThirdParty.other.mayPreMarket

end EuLaw.Finance.EuSEF.Tests
