import EuLawLean.Finance.MiFIR

/-!
# Tests for the MiFIR module (Regulation (EU) No 600/2014, consolidated 23 November 2025)

Realistic cases: the volume cap before and after Regulation (EU) 2024/791, the quarterly ESMA
publication and the suspension calendar, the share and derivatives trading obligations, T+1
transaction reporting around weekends and Christmas, the consolidated tape (selection windows,
authorisation deadlines, the SME exemption, revenue redistribution), the ban on payment for order
flow and product intervention.
-/

namespace EuLaw.Finance.MiFIR.Tests

open EuLaw.Time EuLaw.Finance.MiFIR

/-! ## Dates (Art. 55; Regulation (EU) 2024/791) -/

#guard inForce == ⟨2014, 7, 2⟩
#guard art37ApplicationDate == ⟨2020, 1, 3⟩
-- Art. 42(5): an action the day after publication of the notice is caught.
#guard ncaMeasureApplies 100 101 && !ncaMeasureApplies 100 99
#guard capRegime ⟨2017, 12, 31⟩ == .notApplicable
#guard capRegime ⟨2018, 1, 3⟩ == .doubleCap
#guard capRegime ⟨2024, 3, 27⟩ == .doubleCap
#guard capRegime ⟨2024, 3, 28⟩ == .interim
#guard capRegime ⟨2025, 9, 28⟩ == .interim
#guard capRegime ⟨2025, 9, 29⟩ == .singleCap
#guard capRegime ⟨2026, 12, 11⟩ == .singleCap

/-! ## Volume cap (Art. 5) -/

-- One share, Union volume 1 000 000 over 12 months.
/-- Test fixture (Art. 5(1)): 7,2 % under the reference price waiver. -/
def above : CapData := ⟨1000000, 72000, 0, 10000, 0⟩
/-- Test fixture (Art. 5(1)): exactly 7 % under the reference price waiver. -/
def exactlySeven : CapData := ⟨1000000, 70000, 0, 10000, 0⟩
/-- Test fixture (former Art. 5(1)(a)): a venue at 4,5 %, Union at 6 % plus 3 % negotiated. -/
def busyVenue : CapData := ⟨1000000, 60000, 30000, 45000, 0⟩

#guard suspended .singleCap above .referencePrice
#guard !suspended .singleCap exactlySeven .referencePrice
-- The negotiated trade waiver is never suspended under the single cap.
#guard !suspended .singleCap busyVenue .negotiatedSpread
-- Under the double cap the busy venue lost both waivers (4,5 % > 4 %; 9 % > 8 % Union-wide).
#guard suspended .doubleCap busyVenue .referencePrice
#guard suspended .doubleCap busyVenue .negotiatedSpread
-- Under the single cap: 6 % of reference price trading only, no suspension.
#guard !suspended .singleCap busyVenue .referencePrice
-- Large-in-scale orders were never capped.
#guard !suspended .doubleCap busyVenue .largeInScale
-- Art. 5(10): a delegated act lowering the cap to 5 % would catch the busy venue's instrument.
#guard suspendedWith 500 .singleCap busyVenue .referencePrice
-- Interim phase: no suspension.
#guard !suspended .interim above .referencePrice

-- Third quarter 2026 ends on Wednesday 30 September: ESMA publishes by Friday 9 October.
#guard quarterEnd 2026 3 == ⟨2026, 9, 30⟩
#guard Date.ofDays (esmaPublicationDeadline [] (quarterEnd 2026 3)) == ⟨2026, 10, 9⟩
-- Fourth quarter 2026: 1 January 2027 is a holiday, so publication by Tuesday 12 January.
#guard Date.ofDays (esmaPublicationDeadline [⟨2027, 1, 1⟩] (quarterEnd 2026 4)) == ⟨2027, 1, 12⟩
-- Publication on Friday 9 October 2026: the venue suspends by Tuesday 13 October.
#guard Date.ofDays (suspensionDecisionDeadline [] ⟨2026, 10, 9⟩) == ⟨2026, 10, 13⟩
-- Three months under the single cap, six under the former double cap.
#guard suspensionEnd .singleCap ⟨2026, 10, 13⟩ == ⟨2027, 1, 13⟩
#guard suspensionEnd .doubleCap ⟨2023, 10, 13⟩ == ⟨2024, 4, 13⟩
#guard capReportDue 0 == ⟨2027, 9, 29⟩

/-! ## Waivers (Art. 4) -/

-- Midpoint 1 005 available: it is the reference price.
#guard referencePrice (some 1005) 1000 true == some 1005
-- No midpoint during continuous trading: no reference price; in the closing auction, the close.
#guard referencePrice none 1000 true == none
#guard referencePrice none 1000 false == some 1000
-- Notification on 1 February 2027 for a waiver taking effect on 1 June 2027: in time.
#guard waiverNotifiedInTime ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩
#guard !waiverNotifiedInTime ⟨2027, 2, 1⟩ ⟨2027, 5, 31⟩
-- ESMA opinion on a notification received on 15 January 2027: by Monday 15 March 2027.
#guard Date.ofDays (esmaOpinionDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 3, 15⟩

/-! ## Share trading obligation (Art. 23) -/

/-- Test fixture (Art. 23(1)): a German share traded OTC between two banks, contributing to
    price discovery. -/
def dePairOtc : ShareTrade := ⟨true, true, true, .otc, true, true, false⟩
/-- Test fixture (Art. 23(1)): the same trade through a systematic internaliser. -/
def dePairSi : ShareTrade := { dePairOtc with venue := .systematicInternaliser }
/-- Test fixture (Art. 23(1)(b)): a give-up trade between professionals, no price discovery. -/
def deGiveUp : ShareTrade := { dePairOtc with contributesToPriceDiscovery := false }
/-- Test fixture (Art. 23(1)(a)): an EEA-ISIN share traded in USD on a non-equivalent US venue. -/
def deInNewYork : ShareTrade := { dePairOtc with venue := .thirdCountry false true }
/-- Test fixture (Art. 23(1)): a Swiss-ISIN share also traded on a Union MTF, executed OTC. -/
def swissOtc : ShareTrade := ⟨false, true, false, .otc, true, true, false⟩

#guard !stoCompliant .review2024 dePairOtc
#guard stoCompliant .review2024 dePairSi
#guard stoCompliant .review2024 deGiveUp
#guard stoCompliant .review2024 deInNewYork
#guard stoCompliant .review2024 swissOtc
#guard !stoCompliant .original swissOtc
-- An OTF is not a permitted venue for shares.
#guard !stoCompliant .review2024 { dePairOtc with venue := .otf }
#guard stoVersion ⟨2024, 3, 27⟩ == .original
#guard stoVersion ⟨2026, 12, 11⟩ == .review2024
#guard !internalMatchingLawful true false

/-! ## Transaction reporting (Art. 26) -/

-- Executed on Friday 11 December 2026: report by the close of Monday 14 December.
#guard Date.ofDays (reportDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 14⟩
-- Executed on Saturday 12 December 2026: also Monday 14 December.
#guard Date.ofDays (reportDeadline [] ⟨2026, 12, 12⟩) == ⟨2026, 12, 14⟩
-- Executed on Thursday 24 December 2026 with Christmas Day a holiday: Monday 28 December.
#guard Date.ofDays (reportDeadline [⟨2026, 12, 25⟩] ⟨2026, 12, 24⟩) == ⟨2026, 12, 28⟩
#guard reportTimely [] ⟨2026, 12, 11⟩ (Date.toDays ⟨2026, 12, 14⟩)
#guard !reportTimely [] ⟨2026, 12, 11⟩ (Date.toDays ⟨2026, 12, 15⟩)
-- A listed share bought off venue is reportable; so is a CFD on it (Art. 26(2)(b)).
#guard reportable ⟨true, false, false, false, false⟩ false
#guard reportable ⟨false, true, false, false, false⟩ false
-- Late report through an ARM, the failure being the ARM's: the firm is not responsible.
#guard !firmResponsible .arm true
#guard firmResponsible .firm true

/-! ## Derivatives trading obligation (Art. 28) -/

/-- Test fixture (Art. 28(1)): a EUR interest rate swap of a declared class between two banks,
    concluded on an OTF. -/
def irsOnOtf : DerivTrade := ⟨true, true, true, false, false, false, .otf⟩

#guard dtoCompliant irsOnOtf
#guard !dtoCompliant { irsOnOtf with venue := .otc }
-- A non-financial counterparty below the clearing thresholds: no trading obligation.
#guard dtoCompliant { irsOnOtf with venue := .otc, cp2Clearing := false }
-- Portfolio compression (Art. 31(1)): outside the obligation.
#guard dtoCompliant { irsOnOtf with venue := .otc, postTradeRiskReduction := true }
-- A US venue with an equivalence decision and reciprocity is eligible.
#guard dtoCompliant { irsOnOtf with venue := .thirdCountry true true }
#guard !dtoCompliant { irsOnOtf with venue := .thirdCountry true false }

/-! ## Consolidated tape (Arts. 22a, 27d, 27da, 27db, 27e, 27h) -/

#guard sharesInitiationOk ⟨2025, 1, 3⟩ ⟨2025, 6, 13⟩
#guard !sharesInitiationOk ⟨2025, 1, 3⟩ ⟨2025, 7, 10⟩
#guard otcInitiationOk ⟨2025, 6, 13⟩ ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩
#guard !otcInitiationOk ⟨2025, 6, 13⟩ ⟨2026, 10, 1⟩ ⟨2027, 2, 1⟩
#guard consolidatesPreTrade .sharesEtfs && !consolidatesPreTrade .bonds
-- Application received on Monday 1 February 2027: completeness by Monday 1 March 2027.
#guard Date.ofDays (completenessDeadline [] ⟨2027, 2, 1⟩) == ⟨2027, 3, 1⟩
-- Complete on 1 March 2027: CTP decision by 1 June 2027, APA or ARM by 1 September 2027.
#guard Date.ofDays (authorisationDeadline [] true ⟨2027, 3, 1⟩) == ⟨2027, 6, 1⟩
#guard Date.ofDays (authorisationDeadline [] false ⟨2027, 3, 1⟩) == ⟨2027, 9, 1⟩
-- Decision adopted on Tuesday 1 June 2027: notified by Tuesday 8 June.
#guard Date.ofDays (notificationDeadline [] ⟨2027, 6, 1⟩) == ⟨2027, 6, 8⟩
#guard Date.ofDays (selectionDeadline [] ⟨2025, 6, 13⟩) == ⟨2025, 12, 15⟩
#guard !ctpWithdrawalEffective true false
#guard dormancyGround false 13 false 0
#guard !dormancyGround true 30 false 5
#guard freeAccess .academic && !freeAccess .other

-- Union share trading of 1 000 000 per year.
/-- Test fixture (Art. 22a(2)): an SME growth market with 0,5 %, outside any group. -/
def smeGm : SmallOperator := ⟨true, 5000, false, 0, 0⟩
/-- Test fixture (Art. 22a(2)(b)): a small exchange in a large group, 90 % of its own listings. -/
def groupHome : SmallOperator := ⟨true, 8000, true, 900, 1000⟩
/-- Test fixture (Art. 22a(2)(b)): the same with 60 % of its own listings. -/
def groupMinor : SmallOperator := ⟨true, 8000, true, 600, 1000⟩

#guard ctpTransmissionExempt 1000000 smeGm
#guard ctpTransmissionExempt 1000000 groupHome
#guard !ctpTransmissionExempt 1000000 groupMinor
#guard !ctpTransmissionExempt 1000000 { smeGm with shareVolume := 20000 }
-- Opting in on Monday 1 February 2027: transmission within 30 working days, by 15 March 2027.
#guard Date.ofDays (optInStartDeadline [] ⟨2027, 2, 1⟩) == ⟨2027, 3, 15⟩

/-- Test fixture (Art. 27h(8)): weights 3 > 2 > 1. -/
def w321 : Weights := ⟨3, 2, 1⟩
/-- Test fixture (Art. 27h(6)): a small regulated market listing since 2019. -/
def smallRm : Contributor := ⟨true, true, 8000, true, 3000, 6000⟩
/-- Test fixture (Art. 27h(6)): a large exchange with 5 000 of volume in recent listings. -/
def bigRm : Contributor := ⟨true, true, 200000, true, 5000, 150000⟩
/-- Test fixture (Art. 27h(6)): an APA. -/
def apa : Contributor := ⟨false, false, 50000, false, 0, 0⟩

#guard w321.valid && !(Weights.valid ⟨2, 2, 1⟩)
-- Small venue: 3 x 8 000 + 2 x 8 000 + 1 x 6 000.
#guard redistribution w321 1000000 smallRm == 46000
-- Large venue: 2 x 5 000 + 1 x 150 000.
#guard redistribution w321 1000000 bigRm == 160000
#guard redistribution w321 1000000 apa == 0

/-! ## Payment for order flow (Art. 39a) -/

/-- Test fixture (Art. 39a(1)): a payment from a market maker to a retail broker. -/
def mmPayment : Benefit := ⟨true, true, false⟩
/-- Test fixture (Art. 39a(2)): a Member State that notified ESMA on 20 September 2024. -/
def notifiedState : PfofExemption := ⟨true, some ⟨2024, 9, 20⟩⟩
/-- Test fixture (Art. 39a(2)): a Member State that notified ESMA late, on 1 October 2024. -/
def lateState : PfofExemption := ⟨true, some ⟨2024, 10, 1⟩⟩
/-- Test fixture (MiFID II, Art. 4(1)(11)): a retail client. -/
def retailClient : MiFID.ClientFacts := ⟨false, false, false⟩

#guard pfofProhibited retailClient mmPayment none false ⟨2026, 9, 1⟩
#guard !pfofProhibited retailClient mmPayment (some notifiedState) true ⟨2026, 5, 1⟩
#guard pfofProhibited retailClient mmPayment (some notifiedState) true ⟨2026, 7, 1⟩
#guard pfofProhibited retailClient mmPayment (some lateState) true ⟨2026, 5, 1⟩
-- Clients domiciled elsewhere are not covered by the exemption.
#guard pfofProhibited retailClient mmPayment (some notifiedState) false ⟨2026, 5, 1⟩
-- Exchange fee rebate passed in full to the client: allowed.
#guard !pfofProhibited retailClient ⟨true, true, true⟩ none false ⟨2026, 9, 1⟩
-- Professional client on request: protected; per se professional: not.
#guard pfofProtected ⟨false, false, true⟩
#guard !pfofProtected ⟨true, false, false⟩
-- Before 28 March 2024 the ban was not in force.
#guard !pfofProhibited retailClient mmPayment none false ⟨2024, 1, 15⟩

/-! ## Product intervention (Arts. 40 to 42) -/

/-- Test fixture (Art. 40(2), (3)): an ESMA measure on contracts for difference. -/
def cfdMeasure : EsaConditions := ⟨true, true, true, true, true, false, false, true⟩

#guard esaMayIntervene .esma cfdMeasure
#guard !esaMayIntervene .esma { cfdMeasure with agricultural := true }
#guard esaMayIntervene .eba { cfdMeasure with agricultural := true }
#guard !competentFor .esma .structuredDeposit && competentFor .nca .structuredDeposit
#guard reviewIntervalMonths 1 true == 6
#guard reviewIntervalMonths 2 true == 12
#guard applicableMeasures (some 100) (some 50) == [.esma]

/-- Test fixture (Art. 42(2)): a national ban on binary options. -/
def binaryBan : NcaConditions := ⟨true, true, true, true, true, false, false⟩

#guard ncaConditionsMet binaryBan
#guard ncaNoticeInTime ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩
#guard !ncaNoticeInTime ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩
-- Urgent action: notice at hour 10, effect at hour 34, three months from 1 March 2027.
#guard urgentLawful binaryBan ⟨10, 34, true, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩⟩
#guard !urgentLawful binaryBan ⟨10, 30, true, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩⟩
#guard !urgentLawful binaryBan ⟨10, 34, true, ⟨2027, 3, 1⟩, ⟨2027, 6, 2⟩⟩
#guard mustRevoke { binaryBan with concern := false }

end EuLaw.Finance.MiFIR.Tests
