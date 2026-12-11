import EuLawLean.Finance.EMIR

/-!
# Tests for the EMIR module (Regulation (EU) No 648/2012, consolidated 17 January 2025, with
Regulation 2024/2987 and Delegated Regulation 149/2013 as amended by 2026/2343)

Realistic cases: a pension fund with a large cleared swap book, a small asset manager, a
corporate hedging its FX exposure before and after 10 November 2026, the clearing obligation
between Union and third-country counterparties, the active account, T+1 reporting around
Christmas, confirmation and reconciliation of uncleared trades, CCP authorisation timelines, the
default waterfall and the tiering of third-country CCPs.
-/

namespace EuLaw.Finance.EMIR.Tests

open EuLaw.Time EuLaw.Finance.EMIR

/-! ## Dates and regimes (Art. 91; Regulation 2024/2987 Art. 2) -/

-- Before 10 November 2026 the former threshold tests apply; from that day the EMIR 3 tests.
#guard regimeAt ⟨2026, 11, 9⟩ == .legacy
#guard regimeAt ⟨2026, 11, 10⟩ == .emir3
#guard regimeAt ⟨2026, 12, 11⟩ == .emir3

/-! ## Thresholds (Delegated Regulation 149/2013 Arts. 11 and 11a) -/

-- Commodity threshold: 3 billion in 2021, 4 billion after 2022/2310.
#guard legacyThreshold ⟨2021, 6, 1⟩ .commodity == mio 3000
#guard legacyThreshold ⟨2025, 6, 1⟩ .commodity == mio 4000
-- New uncleared thresholds: 0,8 / 0,7 / 2,2 / 3 / 4 billion.
#guard unclearedThreshold .credit == mio 800
#guard unclearedThreshold .equity == mio 700
#guard unclearedThreshold .interestRate == mio 2200
-- Aggregate thresholds only for credit and interest rate.
#guard aggregateThreshold .equity == none
#guard aggregateThreshold .interestRate == some (mio 3000)
-- Counterexample to `uncleared_le_legacy` without its date hypothesis: in 2021 the commodity
-- threshold (3 billion) was below the new uncleared one (4 billion).
#guard legacyThreshold ⟨2021, 6, 1⟩ .commodity < unclearedThreshold .commodity

/-- Test fixture (Art. 4a(1)): twelve equal month-ends of `x` EUR million. -/
def flat (x : Nat) : List Nat := List.replicate 12 (mio x)

-- An average of exactly the threshold does not exceed it.
#guard !avgExceeds (flat 3000) (mio 3000)
#guard avgExceeds (flat 3001) (mio 3000)
-- A spike in December alone: eleven months at 2 billion and one at 14 billion average 3 billion.
#guard !avgExceeds (List.replicate 11 (mio 2000) ++ [mio 14000]) (mio 3000)

/-! ## Financial counterparties (Art. 4a) -/

/-- Test fixture (Art. 4a): a pension fund with EUR 50 billion of cleared interest rate swaps and
    EUR 1 billion uncleared. -/
def pensionFund : FCPositions :=
  ⟨true, fun b => if b == .interestRate then flat 1000 else flat 0,
    fun b => if b == .interestRate then flat 51000 else flat 0⟩

/-- Test fixture (Art. 4a): a small asset manager, EUR 500 million uncleared credit, 900 million
    aggregate. -/
def smallManager : FCPositions :=
  ⟨true, fun b => if b == .credit then flat 500 else flat 0,
    fun b => if b == .credit then flat 900 else flat 0⟩

/-- Test fixture (Art. 4a): a fund clearing EUR 10 billion of equity derivatives, 500 million
    uncleared. -/
def equityFund : FCPositions :=
  ⟨true, fun b => if b == .equity then flat 500 else flat 0,
    fun b => if b == .equity then flat 10500 else flat 0⟩

-- The pension fund is above through the aggregate interest rate threshold (EMIR 3) and was
-- already above under the former test.
#guard fcAbove ⟨2026, 12, 11⟩ pensionFund
#guard fcAbove ⟨2026, 10, 1⟩ pensionFund
-- The small manager is below both tests.
#guard !fcAbove ⟨2026, 12, 11⟩ smallManager
-- The equity fund was above under the former test (aggregate 10,5 billion > 1 billion) and is
-- below under EMIR 3 (no aggregate threshold for equity, uncleared 0,5 < 0,7 billion); it stays
-- subject until it demonstrates this to its authority (Art. 4a(2), `remainsSubject`).
#guard fcAbove ⟨2026, 10, 1⟩ equityFund
#guard !fcAbove ⟨2026, 12, 11⟩ equityFund
-- A financial counterparty that does not calculate is subject.
#guard fcAbove ⟨2026, 12, 11⟩ { smallManager with calculated := false }

/-! ## Non-financial counterparties (Art. 10) -/

/-- Test fixture (Art. 10): a manufacturer with speculative FX positions of EUR 3,5 billion of its
    own, uncleared, and EUR 2,5 billion of group positions counted under the former test. -/
def manufacturer : NFCPositions :=
  ⟨true, fun b => if b == .fx then flat 2500 else flat 0,
    fun b => if b == .fx then flat 3500 else flat 0⟩

-- Former test: below (2,5 < 3 billion). EMIR 3 test: above in FX only.
#guard !nfcAbove ⟨2026, 10, 1⟩ manufacturer
#guard nfcAbove ⟨2026, 12, 11⟩ manufacturer
#guard nfcClass ⟨2026, 12, 11⟩ manufacturer .fx
#guard !nfcClass ⟨2026, 12, 11⟩ manufacturer .interestRate
-- Not calculating: subject in every class.
#guard nfcClass ⟨2026, 12, 11⟩ { manufacturer with calculated := false } .credit

/-! ## Onset and exit (Arts. 4a(1)-(2), 10(1)-(2)) -/

-- Notification on 15 January 2027: contracts of 15 May 2027 are not covered, those of 16 May are.
#guard !coveredAfterNotification ⟨2027, 1, 15⟩ ⟨2027, 5, 15⟩
#guard coveredAfterNotification ⟨2027, 1, 15⟩ ⟨2027, 5, 16⟩
-- Clearing arrangements: four months end on Saturday 15 May 2027, moved to Monday 17 May.
#guard Date.ofDays (arrangementsDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 5, 17⟩
-- Remaining subject until demonstration.
#guard remainsSubject true false
#guard !remainsSubject true true

/-! ## Intragroup (Arts. 3 and 4(2)) -/

/-- Test fixture (Art. 3): bank and its fully consolidated subsidiary, centralised risk. -/
def bankGroup : GroupLink := ⟨true, true, false, false, false⟩

#guard isIntragroup .fc .fc bankGroup
#guard isIntragroup .fc .nfc bankGroup
#guard isIntragroup .nfc .fc bankGroup
-- With a subsidiary in a listed third country (Art. 3(4)): no intragroup treatment.
#guard !isIntragroup .fc .fc { bankGroup with listedThirdCountry := true }
-- Two cooperative banks of the same central body (Art. 3(2)(c)), not consolidated.
#guard isIntragroup .fc .fc ⟨false, false, false, true, false⟩

-- Notified on 1 December 2026: usable from 31 December 2026.
#guard igUsableFrom ⟨2026, 12, 1⟩ == ⟨2026, 12, 31⟩
#guard !igClearingExempt .bothUnion true ⟨2026, 12, 1⟩ false none ⟨2026, 12, 20⟩
#guard igClearingExempt .bothUnion true ⟨2026, 12, 1⟩ false none ⟨2026, 12, 31⟩
#guard !igClearingExempt .bothUnion true ⟨2026, 12, 1⟩ true none ⟨2027, 2, 1⟩
-- Union and third-country entities: only once authorised.
#guard !igClearingExempt .unionAndThirdCountry true ⟨2026, 12, 1⟩ false none ⟨2027, 2, 1⟩
/-- Test fixture (Art. 4(2)(b)): authorisation granted on 18 December 2026. -/
def authorised : Option Date := some ⟨2026, 12, 18⟩

#guard igClearingExempt .unionAndThirdCountry true ⟨2026, 12, 1⟩ false authorised ⟨2027, 2, 1⟩

/-! ## The clearing obligation (Art. 4) -/

/-- Test fixture (Art. 2(8)): a Union bank above the thresholds. -/
def bank : Counterparty := ⟨.fc, true, false⟩
/-- Test fixture (Art. 2(9)): a corporate above the threshold in the class. -/
def corpAbove : Counterparty := ⟨.nfc, true, false⟩
/-- Test fixture (Art. 2(9)): a corporate below the threshold. -/
def corpBelow : Counterparty := ⟨.nfc, false, false⟩
/-- Test fixture (Art. 4(1)(a)(iv)): a US dealer that would be a financial counterparty above
    the thresholds. -/
def usDealer : Counterparty := ⟨.thirdCountry, true, false⟩
/-- Test fixture (Art. 4(1), second subparagraph): an exempted third-country pension plan. -/
def tcPension : Counterparty := ⟨.thirdCountry, true, true⟩

/-- Test fixture (Art. 4(1)): a euro interest rate swap entered into on 1 December 2026, class
    subject since 21 June 2016. -/
def eurSwap : Contract :=
  { classDeclared := true, effective := ⟨2016, 6, 21⟩, entered := ⟨2026, 12, 1⟩ }

#guard mustClear eurSwap bank corpAbove
#guard !mustClear eurSwap bank corpBelow
#guard mustClear eurSwap bank usDealer
#guard !mustClear eurSwap bank tcPension
-- Two third-country dealers: only with a direct, substantial and foreseeable effect in the Union.
#guard !mustClear eurSwap usDealer usDealer
#guard mustClear { eurSwap with euEffect := true } usDealer usDealer
-- Exemptions: intragroup, post-trade risk reduction, covered bond hedge.
#guard !mustClear { eurSwap with intragroupExempt := true } bank bank
#guard !mustClear { eurSwap with ptrr := true } bank bank
#guard !mustClear { eurSwap with coveredBondOrSTS := true } bank bank
-- Pension scheme solvency hedge: exempt on 1 June 2023, cleared from 19 June 2023.
#guard !mustClear { eurSwap with psaSolvencyHedge := true, entered := ⟨2023, 6, 1⟩ } bank bank
#guard mustClear { eurSwap with psaSolvencyHedge := true, entered := ⟨2023, 6, 19⟩ } bank bank
-- A class not yet in effect.
#guard !mustClear { eurSwap with effective := ⟨2027, 1, 1⟩ } bank bank

/-! ## Active account (Arts. 7a, 7b) -/

/-- Test fixture (Art. 7a): a bank clearing EUR 40 billion of euro swaps, 60 % in the Union. -/
def aaBank : ActiveAccountFacts := ⟨true, true, 6000, mio 40000⟩

#guard activeAccountRequired aaBank
#guard !operationalExempt aaBank
#guard operationalExempt { aaBank with shareAtUnionCCPbp := 8500 }
#guard representativenessApplies aaBank
#guard !representativenessApplies { aaBank with notionalOutstanding := mio 5999 }
-- Five trades per subcategory, or one where the five-trade total exceeds half of all trades.
#guard tradesPerSubcategory 60 200 == 5
#guard tradesPerSubcategory 60 100 == 1
-- Reference periods: six months below 100 billion, one month above, gap at exactly 100 billion.
#guard minReferencePeriodMonths (mio 40000) == some 6
#guard minReferencePeriodMonths (mio 150000) == some 1
#guard minReferencePeriodMonths (mio 100000) == none
-- Subject on 10 November 2026: account within six months, by Monday 10 May 2027.
#guard Date.ofDays (activeAccountDeadline [] ⟨2026, 11, 10⟩) == ⟨2027, 5, 10⟩
-- Average daily turnover EUR 10 million: penalty at most EUR 300 000 a day.
#guard maxDailyPenalty (mio 10) == eur 300000

/-! ## Reporting (Art. 9) -/

-- Trade on Friday 11 December 2026: report by Monday 14 December.
#guard Date.ofDays (reportingDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 14⟩
-- Trade on Thursday 24 December 2026, Christmas a holiday: report by Monday 28 December.
#guard Date.ofDays (reportingDeadline [⟨2026, 12, 25⟩] ⟨2026, 12, 24⟩) == ⟨2026, 12, 28⟩
#guard reportable ⟨2014, 2, 12⟩ false
#guard !reportable ⟨2013, 5, 1⟩ false
#guard reportable ⟨2013, 5, 1⟩ true
#guard recordsUntil ⟨2027, 3, 31⟩ == ⟨2032, 3, 31⟩
-- Small corporate facing a Union bank: the bank reports for both, unless the corporate opts in.
#guard reporterFor .nfcBelow true false false false == .fcForBoth
#guard reporterFor .nfcBelow true false true false == .itself
#guard reporterFor .nfcBelow false true false true == .noUnionReport
#guard reporterFor .ucits true false false false == .ucitsManager
#guard reporterFor .aif true false false false == .aifm
#guard igReportingExempt true true true false false
#guard !igReportingExempt true true true true false

/-! ## Risk mitigation (Art. 11; Delegated Regulation 149/2013 Arts. 12 to 15) -/

#guard dailyValuation .fc false
#guard !dailyValuation .nfc false
-- Collateral: a bank's swap, a single stock option, a corporate within its four-month grace.
#guard collateralRequired .fc true ⟨2026, 1, 1⟩ .other false ⟨2026, 12, 1⟩
#guard !collateralRequired .fc true ⟨2026, 1, 1⟩ .singleStock false ⟨2026, 12, 1⟩
#guard !collateralRequired .nfc true ⟨2027, 1, 15⟩ .other false ⟨2027, 3, 1⟩
#guard collateralRequired .nfc true ⟨2027, 1, 15⟩ .other false ⟨2027, 6, 1⟩
#guard !collateralRequired .fc true ⟨2026, 1, 1⟩ .other true ⟨2026, 12, 1⟩
-- Initial margin model applied for on 4 January 2027: decision by 5 July (new) or 5 April
-- (change).
#guard Date.ofDays (imModelDecisionDeadline [] ⟨2027, 1, 4⟩ false) == ⟨2027, 7, 5⟩
#guard Date.ofDays (imModelDecisionDeadline [] ⟨2027, 1, 4⟩ true) == ⟨2027, 4, 5⟩
-- Intragroup collateral exemptions.
#guard igProcedure .sameMemberState == .byLaw
#guard igProcedure .nfcCrossBorder == .notification
#guard igCollateralExempt .sameMemberState true false false
#guard !igCollateralExempt .financialCrossBorder true true false
-- Confirmation of a trade executed on Thursday 10 December 2026.
#guard Date.ofDays (confirmationDeadline [] ⟨2026, 12, 10⟩ true false) == ⟨2026, 12, 11⟩
#guard Date.ofDays (confirmationDeadline [] ⟨2026, 12, 10⟩ false false) == ⟨2026, 12, 14⟩
#guard Date.ofDays (confirmationDeadline [] ⟨2026, 12, 10⟩ true true) == ⟨2026, 12, 14⟩
-- Reconciliation frequency.
#guard reconciliation true 600 == .daily
#guard reconciliation true 499 == .weekly
#guard reconciliation true 50 == .quarterly
#guard reconciliation false 150 == .quarterly
#guard reconciliation false 100 == .yearly
#guard compressionAnalysis 500
#guard disputeReportable (mio 20) 15
#guard !disputeReportable (mio 15) 30

/-! ## CCP authorisation (Arts. 16, 17) -/

#guard capitalSufficient (eur 7500000)
#guard !capitalSufficient (eur 7000000)

/-- Test fixture (Art. 17): stages of an application submitted on Monday 1 February 2027. -/
def app : Stages := stages [] ⟨2027, 2, 1⟩ false 0

#guard Date.ofDays app.ack == ⟨2027, 2, 3⟩
#guard Date.ofDays app.completeness == ⟨2027, 3, 3⟩
#guard Date.ofDays app.riskAssessment == ⟨2027, 6, 23⟩
#guard Date.ofDays app.opinions == ⟨2027, 7, 14⟩
#guard Date.ofDays app.decision == ⟨2027, 7, 28⟩
-- An extension with a 10-working-day extension of the risk assessment.
#guard Date.ofDays (stages [] ⟨2027, 2, 1⟩ true 10).decision == ⟨2027, 6, 2⟩

/-! ## Default fund and waterfall (Arts. 42, 43, 45) -/

/-- Test fixture (Art. 42(3)): stressed exposures 500, 300 and 250 million. -/
def exposures : TopExposures := ⟨mio 500, mio 300, mio 250⟩

#guard dfMinimum exposures == mio 550
#guard cover2 exposures == mio 800
#guard resourcesAdequate (mio 600) (mio 200) exposures
#guard !resourcesAdequate (mio 500) (mio 400) exposures

/-- Test fixture (Art. 45): defaulter margin 100, defaulter contribution 20, skin 10, others'
    contributions 400, other resources 50, others' margins 900 (EUR million). -/
def ccp : Resources := ⟨mio 100, mio 20, mio 10, mio 400, mio 50, mio 900⟩

-- A loss of 125 million: margin, contribution, then half the skin in the game.
#guard waterfall ccp (mio 125) == ⟨mio 100, mio 20, mio 5, 0, 0, 0⟩
-- A loss of 1 billion exhausts every usable layer (580 million), never others' margins.
#guard (waterfall ccp (mio 1000)).total == mio 580
#guard (waterfall ccp (mio 1000)).survivorsMargin == 0

/-! ## Third-country CCPs (Art. 25) -/

/-- Test fixture (Art. 25(2)): a non-systemic third-country CCP. -/
def smallTC : TCCCP := ⟨true, true, true, true, false, false, false, false⟩

#guard recognition smallTC == .tier1
#guard recognition { smallTC with systemicallyImportant := true } == .refused
/-- Test fixture (Art. 25(2b)): a systemic CCP meeting the Tier 2 conditions. -/
def bigTC : TCCCP := ⟨true, true, true, true, true, true, true, false⟩

#guard recognition bigTC == .tier2
#guard recognition { bigTC with substantialImportance := true } == .authorisationRequired
#guard recognition { smallTC with equivalence := false } == .refused
-- Application received 1 March 2027: completeness by 12 April; decision 180 working days later.
#guard Date.ofDays (completenessDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 4, 12⟩
#guard Date.ofDays (recognitionDecisionDeadline [] ⟨2027, 4, 12⟩) == ⟨2027, 12, 20⟩
#guard maxAdaptationMonths true == 30
#guard nextReview ⟨2027, 12, 20⟩ == ⟨2032, 12, 20⟩

end EuLaw.Finance.EMIR.Tests
