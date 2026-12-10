import EuLawLean.Finance.Markets

/-!
# Tests for the chapter 10 markets module

Short selling (thresholds, deadlines, cover, exemptions, circuit breaker), CSDR (settlement
cycle, cash penalties, buy-in), ESRB voting and follow-up, SRF ex ante contributions and the
Pericles 2020 extension. Holiday calendar: TARGET2 closing days around Christmas 2026 and Easter
2027 (an input; trading venues have their own calendars).
-/

namespace EuLaw.Finance.Markets.Tests

open EuLaw.Time EuLaw.Finance.Markets

/-- TARGET2 closing days used in the tests. -/
def target : List Date :=
  [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩, ⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩]

/-! ## Short selling -/

section ShortSelling
open ShortSelling

-- A fund short 1.2 million shares, long 0.3 million, of an issuer with 500 million shares:
-- net 0.18 %, one notification threshold (0.1 %) reached, no publication.
#guard Position.netShort ⟨1200000, 300000⟩ == 900000
#guard level notifyScale 500000000 900000 == 1
#guard level publicScale 500000000 900000 == 0
-- Exactly 0.1 % reaches the first threshold; just below does not.
#guard level notifyScale 1000000 1000 == 1
#guard level notifyScale 1000000 999 == 0
-- 0.52 %: five notification thresholds, the first publication threshold.
#guard level notifyScale 1000000 5200 == 5
#guard level publicScale 1000000 5200 == 1
-- From 0.48 % to 0.52 %: notify and publish; from 0.52 % to 0.49 %: falls below 0.5 %, both.
#guard crossed notifyScale 1000000 4800 5200 && crossed publicScale 1000000 4800 5200
#guard crossed publicScale 1000000 5200 4900
-- From 0.12 % to 0.19 %: no threshold crossed.
#guard !crossed notifyScale 1000000 1200 1900
-- Original 0.2 % threshold before 31 January 2022: 0.15 % was not notifiable.
#guard notifyScaleAt ⟨2021, 6, 1⟩ == notifyScaleOriginal
#guard notifyScaleAt ⟨2026, 12, 10⟩ == notifyScale
#guard level notifyScaleOriginal 1000000 1500 == 0
#guard level notifyScale 1000000 1500 == 1

-- Sovereign debt: an issuer with EUR 300 billion outstanding, no liquid futures: 0.1 %, 0.05 %.
#guard sovereignScale 300 false == ⟨10, 5⟩
-- An issuer with EUR 2 500 billion (or a liquid futures market): 0.5 %, 0.25 %.
#guard sovereignScale 2500 false == ⟨50, 25⟩
#guard sovereignScale 300 true == ⟨50, 25⟩
-- Monetary amounts (EUR million): 0.1 % of EUR 300 000 million = 300; rounded up when not exact.
#guard sovereignAmount 10 300000 == 300
#guard sovereignAmount 10 300001 == 301
-- Net short EUR 460 million of EUR 300 000 million: 0.153 %: thresholds 0.1 and 0.15 reached.
#guard level (sovereignScale 300 false) 300000 460 == 2

-- Deadline: position on Thursday 24 December 2026; 25 and 26 December are closed, 27 is a
-- Sunday: due by 15.30 on Monday 28 December 2026.
#guard Date.ofDays (deadlineDay target (Date.toDays ⟨2026, 12, 24⟩)) == ⟨2026, 12, 28⟩
#guard timely target (Date.toDays ⟨2026, 12, 24⟩) (Date.toDays ⟨2026, 12, 28⟩) 930
#guard !timely target (Date.toDays ⟨2026, 12, 24⟩) (Date.toDays ⟨2026, 12, 28⟩) 931
#guard recordsUntil ⟨2026, 12, 10⟩ == ⟨2031, 12, 10⟩
#guard esapSubmissionRequired ⟨2026, 12, 10⟩
#guard !esapSubmissionRequired ⟨2026, 7, 9⟩

-- Cover: located shares may be sold short; naked short sales may not, unless market making
-- or stabilisation.
#guard shareShortSalePermitted .locate []
#guard !shareShortSalePermitted .none [.primaryDealer]
#guard shareShortSalePermitted .none [.marketMaking]
#guard shareShortSalePermitted .none [.thirdCountryVenue]
-- Sovereign debt: naked sale hedging a correlated long position is allowed.
#guard sovereignShortSalePermitted .none true false []
#guard !sovereignShortSalePermitted .none false false []
#guard sovereignShortSalePermitted .none false false [.primaryDealer]
-- Sovereign CDS: covered when hedging; naked CDS prohibited unless suspended.
#guard cdsPermitted true false false []
#guard !cdsPermitted false false false []
#guard cdsPermitted false false true []
-- Market maker notified 40 days before first use; 20 days is too late.
#guard exemptionUsable .marketMaking (some 100) (some 140) false
#guard !exemptionUsable .marketMaking (some 100) (some 120) false
#guard !exemptionUsable .marketMaking (some 100) (some 140) true
#guard exemptionUsable .stabilisation none none false

-- Suspensions: sovereign 6 + 6 + 6 months valid; 7 months initial is not.
#guard sovereignSuspension.valid [6, 6, 6]
#guard !sovereignSuspension.valid [7]
#guard cdsSuspension.valid [12, 6]
#guard !cdsSuspension.valid [12, 7]

-- Emergency short selling ban by the relevant authority, 24 hours' notice, 3 months: lawful.
#guard Proposal.lawful
  { measure := .shortSaleBan, seriousThreat := true, necessaryAndProportionate := true,
    relevantAuthority := true, noticeHours := 24, months := 3 }
-- The same for 4 months, or without consent of the relevant authority: not lawful.
#guard !Proposal.lawful
  { measure := .shortSaleBan, seriousThreat := true, necessaryAndProportionate := true,
    relevantAuthority := true, noticeHours := 24, months := 4 }
#guard !Proposal.lawful
  { measure := .shortSaleBan, seriousThreat := true, necessaryAndProportionate := true,
    relevantAuthority := false, noticeHours := 48, months := 3 }
-- Overnight notice is acceptable only in exceptional circumstances.
#guard Proposal.lawful
  { measure := .cdsRestriction, seriousThreat := true, necessaryAndProportionate := true,
    relevantAuthority := true, noticeHours := 6, exceptional := true, months := 1 }
-- Art. 18 transparency for shares already covered by Art. 5: not available.
#guard !Proposal.lawful
  { measure := .transparency, seriousThreat := true, necessaryAndProportionate := true,
    relevantAuthority := true, alreadyTransparent := true, noticeHours := 24, months := 3 }

-- Circuit breaker: an illiquid share priced at EUR 2 falling 25 %; a penny share falling 25 %.
#guard significantFall .illiquidShare 200 150
#guard !significantFall .pennyShare 40 30
-- Sovereign bond yield from 3.00 % to 3.21 % (+7 %); money-market price -1.5 %.
#guard significantFall .sovereignBond 300 321
#guard !significantFall .sovereignBond 300 320
#guard significantFall .moneyMarket 10000 9850
-- Fall on Thursday 24 December 2026: ban until Monday 28; extended, until Wednesday 30.
#guard Date.ofDays (restrictionEnd target (Date.toDays ⟨2026, 12, 24⟩) false) == ⟨2026, 12, 28⟩
#guard Date.ofDays (restrictionEnd target (Date.toDays ⟨2026, 12, 24⟩) true) == ⟨2026, 12, 30⟩
#guard furtherFall .liquidShare 100 95
#guard !furtherFall .liquidShare 100 96

-- ESMA: cross-border threat, national measures inadequate, ESRB consulted.
#guard esmaMayIntervene true true true true 24 false
#guard !esmaMayIntervene true false true true 24 false
#guard prevailing (some 1) (some 2) == some 1

-- CCP buy-in: settlement due Monday 21 December 2026; the four business days are 22, 23, 24
-- and 28 December (25 and 26 closed, 27 a Sunday): buy-in from Tuesday 29.
#guard !buyInTriggered target (Date.toDays ⟨2026, 12, 21⟩) (Date.toDays ⟨2026, 12, 28⟩) false
#guard buyInTriggered target (Date.toDays ⟨2026, 12, 21⟩) (Date.toDays ⟨2026, 12, 29⟩) false
#guard !buyInTriggered target (Date.toDays ⟨2026, 12, 21⟩) (Date.toDays ⟨2026, 12, 29⟩) true

end ShortSelling

/-! ## CSDR -/

section CSDR
open CSDR

-- Book entry: a bond issued in 2010, held in 2024, not yet required; in 2025, required.
#guard !bookEntryRequired ⟨2010, 5, 1⟩ ⟨2024, 6, 1⟩
#guard bookEntryRequired ⟨2010, 5, 1⟩ ⟨2025, 1, 1⟩
#guard bookEntryRequired ⟨2023, 6, 1⟩ ⟨2024, 6, 1⟩

-- Settlement cycle: trade on Wednesday 23 December 2026: T+2 is Monday 28 December.
#guard Date.ofDays (latestISD target ⟨2026, 12, 23⟩) == ⟨2026, 12, 28⟩
-- Trade on Thursday 14 October 2027 (T+1): Friday 15 October.
#guard cycle ⟨2027, 10, 14⟩ == 1
#guard Date.ofDays (latestISD target ⟨2027, 10, 14⟩) == ⟨2027, 10, 15⟩
#guard Date.ofDays (latestISD target ⟨2027, 10, 8⟩) == ⟨2027, 10, 12⟩
-- A bilateral trade reported to a venue may settle later.
#guard isdCompliant target ⟨2026, 12, 23⟩ .bilateralReported (Date.toDays ⟨2027, 1, 15⟩)
#guard !isdCompliant target ⟨2026, 12, 23⟩ .onVenue (Date.toDays ⟨2026, 12, 29⟩)
-- A repo executed on a venue on 18 October 2027 is exempt.
#guard isdCompliant target ⟨2027, 10, 18⟩ .sft (Date.toDays ⟨2027, 11, 18⟩)

-- Cash penalties: EUR 10 million of liquid shares (in cents): 1 bp a day = EUR 1 000.
#guard securitiesPenalty .liquidShare 1000000000 == 100000
-- EUR 10 million of sovereign bonds: 0.1 bp = EUR 100 a day.
#guard securitiesPenalty .publicDebt 1000000000 == 10000
-- Lack of cash at a marginal lending rate of 2.40 %: EUR 10 million, EUR 657.53 a day.
#guard cashPenalty 240 1000000000 == 65753
#guard cashPenalty (-50) 1000000000 == 0
-- Intended settlement Wednesday 23 December 2026, settled Tuesday 29 December: fails on 23, 24,
-- 28 December: three business days.
#guard failDays target (Date.toDays ⟨2026, 12, 23⟩) (Date.toDays ⟨2026, 12, 29⟩) == 3
#guard totalPenalty .liquidShare [1000000000, 1000000000, 990000000] == 299000
-- Exclusions: a fail not attributable to the participants is penalised before 17 January 2026
-- and not after; insolvency always excludes.
#guard penaltyApplies ⟨2025, 6, 1⟩ { notAttributable := true }
#guard !penaltyApplies ⟨2026, 12, 10⟩ { notAttributable := true }
#guard !penaltyApplies ⟨2024, 6, 1⟩ { insolvency := true }
#guard penaltyApplies ⟨2026, 12, 10⟩ {}

-- Mandatory buy-in (were an implementing act adopted): extension periods.
#guard extensionPeriod false none none == 5
#guard extensionPeriod false (some 10) none == 7
#guard extensionPeriod true none none == 15
#guard extensionPeriod true none (some 10) == 10
#guard buyInExcluded {} true false false
#guard !buyInExcluded {} false false false
#guard implementingActPermitted true true true
#guard !implementingActPermitted false true true
#guard earliestApplication ⟨2027, 3, 1⟩ == ⟨2028, 3, 1⟩
#guard priceDifference 100 103 == 3
#guard Date.ofDays (paymentDue target (Date.toDays ⟨2026, 12, 23⟩)) == ⟨2026, 12, 28⟩

-- Sanctions: a CSD with EUR 1 billion turnover: at least EUR 100 million maximum.
#guard minimumMaximum true 1000000000 0 == 100000000
#guard minimumMaximum true 50000000 0 == 20000000
#guard minimumMaximum false 0 4000000 == 8000000

end CSDR

/-! ## ESRB -/

section ESRB
open ESRB

-- Full board of 37: all present, 30 for and 7 against a recommendation: adopted.
#guard adopted .recommendation ⟨37, 37, 30, 7, false, false⟩
-- 24 for, 13 against (64.9 %): not two-thirds.
#guard !adopted .recommendation ⟨37, 37, 24, 13, false, false⟩
-- 25 to 12: two-thirds reached.
#guard adopted .recommendation ⟨37, 37, 25, 12, false, false⟩
-- Tie at 30 present, 15 to 15, the Chair voting in favour: an ordinary decision passes.
#guard adopted .ordinary ⟨37, 30, 15, 15, true, false⟩
#guard !adopted .ordinary ⟨37, 30, 15, 15, false, false⟩
-- Reconvened meeting with 13 present: quorum of one third for a recommendation, not for
-- publication.
#guard adopted .recommendation ⟨37, 13, 12, 1, false, true⟩
#guard !adopted .makePublic ⟨37, 13, 12, 1, false, true⟩
#guard extraordinaryRequest 37 13
#guard !extraordinaryRequest 37 12
#guard !eligibleMember false true
#guard alternateAllowed 3
#guard !enoughMeetings 3
-- Follow-up: unjustified inaction on a published recommendation.
#guard esrbInforms .inactionNotJustified
#guard parliamentMayInvite .noResponse true
#guard !parliamentMayInvite .acted true
#guard !Recommendation.wellFormed ⟨.memberState, none⟩
#guard Recommendation.wellFormed ⟨.srb, some ⟨2027, 6, 30⟩⟩

end ESRB

/-! ## SRF ex ante contributions -/

section SRF
open SRF

-- 2016: 60 % BRRD method (EUR 100 000) and 40 % SRMR method (EUR 200 000): EUR 140 000.
#guard contribution 2016 100000 200000 0 == 140000
-- 2019 (year 4): 26.67 % and 73.33 %: EUR 173 330, minus EUR 10 000 already paid nationally.
#guard contribution 2019 100000 200000 10000 == 163330
#guard contribution 2023 100000 200000 0 == 200000
#guard contribution 2025 100000 200000 0 == 200000
#guard initialYear 2015 == none
#guard nationalShare 3 == 3333
-- Irrevocable payment commitments: 15 % of EUR 1 million is the floor; 30 % ceiling overall.
#guard ipcAllocationValid 1000000 150000
#guard !ipcAllocationValid 1000000 149999
#guard ipcTotalValid 3000 10000
#guard !ipcTotalValid 3001 10000
#guard evenIpcShare 5000 10000 == 6000
#guard ipcOutcome true false false == .collateralSeized
#guard ipcOutcome false false true == .cancelledCollateralReturned
-- Small institutions: EUR 120 million base, total assets EUR 800 million: lump sum EUR 7 000.
#guard smallLumpSum 800000000 120000000 == some 7000
-- Total assets EUR 2 billion, base EUR 450 million: EUR 50 000 plus the risk-based part.
#guard midSizeContribution 2000000000 450000000 12000 == some 62000
#guard midSizeContribution 4000000000 450000000 12000 == none

end SRF

/-! ## Pericles 2020 -/

section Pericles
open Pericles

#guard governs ⟨2019, 3, 1⟩ ⟨2020, 6, 1⟩ false
-- An action started in 2020 and still open in 2026 continues under the old rules.
#guard governs ⟨2020, 9, 1⟩ ⟨2026, 12, 10⟩ false
#guard !governs ⟨2020, 9, 1⟩ ⟨2026, 12, 10⟩ true
#guard maxGrant 100000 false == 75000
#guard maxGrant 100000 true == 90000
#guard envelope == 7344000

end Pericles

end EuLaw.Finance.Markets.Tests
