import EuLawLean.Finance.DLTPilot

/-!
# Tests for the DLT Pilot Regime module (Regulation (EU) 2022/858)

Realistic cases: a tokenised share and bond platform checking the Art. 3 limits, a regulator
lowering the thresholds, the monthly average of Art. 3(4), the three bands of the aggregate,
exemption requests by an investment firm, a market operator and a CSD, the T+2 ceiling of
Art. 5(7) around Christmas and against the CSDR T+1 cycle of 2027, the permission timetable,
validity, withdrawal and the dates of Art. 19.
-/

namespace EuLaw.Finance.DLTPilot.Tests

open EuLaw.Time EuLaw.Finance.DLTPilot

/-! ## Art. 3(1): eligible instruments -/

-- A tokenised share of a EUR 499 million company is eligible; at EUR 500 million it is not.
#guard eligible statutory (.share (mio 499))
#guard !eligible statutory (.share (mio 500))
-- A plain bond of EUR 999 million is eligible; EUR 1 billion is not.
#guard eligible statutory (.debt (mio 999) none false)
#guard !eligible statutory (.debt (mio 1000) none false)
-- A EUR 1.5 billion corporate bond of a company worth EUR 200 million at issuance escapes the limit.
#guard eligible statutory (.debt (mio 1500) (some (mio 200)) false)
-- One cent more of market capitalisation and the issue-size limit applies again.
#guard !eligible statutory (.debt (mio 1500) (some (mio 200 + 1)) false)
-- A small structured note embedding a derivative is never eligible.
#guard !eligible statutory (.debt (mio 50) (some (mio 100)) true)
-- Units of a covered fund with EUR 300 million of assets; an uncovered fund is excluded.
#guard eligible statutory (.fundUnit true (mio 300))
#guard !eligible statutory (.fundUnit false (mio 300))
#guard !eligible statutory (.fundUnit true (mio 500))
-- Derivatives are outside Art. 3(1).
#guard !eligible statutory .other

/-! ## Art. 3(6): lower thresholds -/

/-- Test fixture (Art. 3(6)): an authority lowers every threshold by half. -/
def halved : Thresholds := ⟨mio 250, mio 500, mio 250, mio 3000⟩

#guard halved.lowerOnly
#guard !({ statutory with aggregate := mio 7000 } : Thresholds).lowerOnly
-- The transition threshold falls commensurately to EUR 4.5 billion.
#guard halved.transition == mio 4500
#guard statutory.transition == mio 9000
-- A EUR 400 million issuer is eligible under the Regulation but not on this platform.
#guard eligible statutory (.share (mio 400)) && !eligible halved (.share (mio 400))

/-! ## Art. 3(4): monthly average -/

/-- Test fixture (Art. 3(4)): 1 000 000 tokenised shares closing at EUR 98, 100 and 102. -/
def shareLine : Line := ⟨[9800, 10000, 10200], 1000000⟩
/-- Test fixture (Art. 3(4)): 20 000 bond tokens at EUR 5 000. -/
def bondLine : Line := ⟨[500000, 500000], 20000⟩

#guard shareLine.value == mio 100
#guard monthlyAverage [shareLine, bondLine] == mio 200
#guard monthlyAverage [] == 0

/-! ## Art. 3(2) and (3): the aggregate -/

-- EUR 5.5 billion plus a EUR 400 million issue stays below EUR 6 billion.
#guard mayAdmit statutory (mio 5500) (mio 400)
-- A EUR 500 million issue would reach EUR 6 billion: refused.
#guard !mayAdmit statutory (mio 5500) (mio 500)
-- Bands: EUR 5 billion admitting, EUR 7 billion frozen, EUR 9 billion transition.
#guard band statutory (mio 5000) == .admitting
#guard band statutory (mio 7000) == .frozen
#guard band statutory (mio 9000) == .transition
#guard band statutory (mio 9000 - 1) == .frozen
#guard mustActivate statutory (mio 9000) && !mustActivate statutory (mio 8999)
-- On the halved platform the transition starts at EUR 4.5 billion.
#guard band halved (mio 4500) == .transition

/-! ## Arts. 4 to 6: exemptions -/

#guard mayApply .mtf .investmentFirm && mayApply .mtf .marketOperator && !mayApply .mtf .csd
#guard mayApply .ss .csd && !mayApply .ss .investmentFirm
#guard mayApply .tss .investmentFirm && mayApply .tss .csd
#guard available .mtf .investmentFirm .txReporting
#guard !available .mtf .investmentFirm .bookEntry
#guard available .ss .csd .finality && !available .ss .csd .membership
#guard available .tss .marketOperator .cashSettlement && available .tss .csd .membership
-- Art. 6(1)(b): CSDR Art. 16 (authorisation) does not apply to a firm-run TSS; Art. 39 does.
#guard !csdrAppliesToFirmTss 16 && csdrAppliesToFirmTss 39
-- Art. 6(2)(b): MiFID II Art. 7 does not apply to a CSD-run TSS; Art. 18 does.
#guard !mifidAppliesToCsdTss 7 && mifidAppliesToCsdTss 18
#guard marApplies .mtf && marApplies .tss && !marApplies .ss

/-- Test fixture (Art. 4(2)): an experienced retail trader dealing on own account. -/
def trader : Member := ⟨true, true, false, false, false, false, true⟩
/-- Test fixture (Art. 4(2)(d)): the same person using high-frequency trading. -/
def hftTrader : Member := { trader with highFrequency := true }

#guard trader.admissible && !hftTrader.admissible

/-- Test fixture (Art. 4(2)): request by an investment firm for a DLT MTF. -/
def membershipRequest : Request := ⟨.membership [trader], true, true, false⟩
#guard membershipRequest.grantable [] .mtf .investmentFirm
-- Not limited to the DLT MTF (Art. 4(4)(b)): refused.
#guard !({ membershipRequest with limited := false } : Request).grantable [] .mtf .investmentFirm
-- A request including the HFT trader fails Art. 4(2)(d).
#guard !(Request.grantable [] .mtf .investmentFirm ⟨.membership [trader, hftTrader], true, true, false⟩)

/-- Test fixture (Art. 5(2)): book-entry exemption for a CSD with 1 000 000 tokens on the ledger. -/
def bookEntryCase : BookEntryCase := ⟨true, true, 1000000, 1000000, true, false⟩
#guard Request.grantable [] .ss .csd ⟨.bookEntry bookEntryCase, true, true, true⟩
-- Without compensatory measures (Art. 5(2)(b)): refused.
#guard !Request.grantable [] .ss .csd ⟨.bookEntry bookEntryCase, true, true, false⟩
-- A mismatch between the CSD's records and the ledger (Art. 5(2)(b)(ii)): refused.
#guard !Request.grantable [] .ss .csd ⟨.bookEntry { bookEntryCase with recordedByCsd := 999999 }, true, true, true⟩

-- Art. 5(8): delivery versus payment in e-money tokens only where central bank money is not
-- practical and available.
#guard Request.grantable [] .ss .csd ⟨.cashSettlement true .eMoneyToken false, true, true, false⟩
#guard !Request.grantable [] .ss .csd ⟨.cashSettlement true .eMoneyToken true, true, true, false⟩
#guard !Request.grantable [] .ss .csd ⟨.cashSettlement false .centralBankMoney true, true, true, false⟩
#guard titleIVDisapplied (mio 6000) && !titleIVDisapplied (mio 6000 + 1)
-- Art. 5(9): an exempted CSD must open its DLT SS to other operators unless prohibited.
#guard mustGiveAccess true false && !mustGiveAccess true true

/-! ## Art. 5(7)(a): settlement by the second business day -/

-- Trade on Friday 11 December 2026: ceiling Tuesday 15 December.
#guard finalityCeiling [] (Date.toDays ⟨2026, 12, 11⟩) == Date.toDays ⟨2026, 12, 15⟩
-- Trade on Wednesday 23 December 2026, with 25 December a holiday: ceiling Monday 28 December.
#guard finalityCeiling [⟨2026, 12, 25⟩] (Date.toDays ⟨2026, 12, 23⟩) == Date.toDays ⟨2026, 12, 28⟩

/-- Test fixture (Art. 5(7)(a)): settlement on 16 December of a trade of 11 December 2026. -/
def lateSettlement : FinalityCase := ⟨Date.toDays ⟨2026, 12, 11⟩, Date.toDays ⟨2026, 12, 16⟩, true, true⟩
#guard !Request.grantable [] .ss .csd ⟨.finality lateSettlement, true, true, true⟩
#guard Request.grantable [] .ss .csd ⟨.finality { lateSettlement with settleDay := Date.toDays ⟨2026, 12, 15⟩ }, true, true, true⟩
-- Trade on Friday 5 November 2027: CSDR T+1 gives Monday 8 November, the DLT ceiling Tuesday 9.
#guard Markets.CSDR.latestISD [] ⟨2027, 11, 5⟩ == Date.toDays ⟨2027, 11, 8⟩
#guard finalityCeiling [] (Date.toDays ⟨2027, 11, 5⟩) == Date.toDays ⟨2027, 11, 9⟩

/-! ## Arts. 8 to 10: the permission timetable -/

-- Application received Monday 2 March 2026: completeness by Monday 13 April (no holidays),
-- by Wednesday 15 April with Good Friday and Easter Monday.
#guard Date.ofDays (completenessDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 13⟩
#guard Date.ofDays (completenessDeadline [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩] ⟨2026, 3, 2⟩) == ⟨2026, 4, 15⟩
-- Complete on Monday 13 April 2026: 90 working days end on Monday 17 August 2026.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 4, 13⟩) == ⟨2026, 8, 17⟩
-- With a simultaneous MiFID II authorisation, up to six months more: 17 February 2027.
#guard Date.ofDays (latestDecision [] ⟨2026, 4, 13⟩ true mifidAuthorisationMonths) == ⟨2027, 2, 17⟩
-- ESMA receives the copy on Tuesday 14 April 2026: opinion by Thursday 14 May.
#guard Date.ofDays (opinionDeadline [] ⟨2026, 4, 14⟩) == ⟨2026, 5, 14⟩
#guard relevantAuthoritiesOpinion .ss && !relevantAuthoritiesOpinion .mtf

#guard (RefusalGrounds.mk false true false).mustRefuse
#guard !(RefusalGrounds.mk false false false).mustRefuse

/-! ## Validity, reports and withdrawal -/

/-- Test fixture (Art. 10(11)): a DLT TSS permission issued on 10 May 2023 for six years. -/
def tssPermission : Permission := ⟨.tss, .investmentFirm, ⟨2023, 5, 10⟩, 72, [.membership, .finality], statutory⟩

#guard tssPermission.wellFormed
#guard tssPermission.expiry == ⟨2029, 5, 10⟩
#guard tssPermission.validOn ⟨2029, 5, 10⟩ && !tssPermission.validOn ⟨2029, 5, 11⟩
-- Seven years is too long; a CSD cannot hold a DLT MTF permission.
#guard !({ tssPermission with months := 84 } : Permission).wellFormed
#guard !({ tssPermission with infra := .mtf, operator := .csd, exemptions := [] } : Permission).wellFormed
-- A permission of 29 February 2024 ends on 28 February 2030.
#guard (Date.addMonths ⟨2024, 2, 29⟩ 72) == ⟨2030, 2, 28⟩
-- Art. 7(10): takeover arrangements by 10 May 2028, or earlier if required.
#guard arrangementsDeadline ⟨2023, 5, 10⟩ none == ⟨2028, 5, 10⟩
#guard arrangementsDeadline ⟨2023, 5, 10⟩ (some ⟨2026, 1, 1⟩) == ⟨2026, 1, 1⟩
-- Art. 11(4): reports due 10 November 2023 and 10 May 2024.
#guard reportDue ⟨2023, 5, 10⟩ 0 == ⟨2023, 11, 10⟩ && reportDue ⟨2023, 5, 10⟩ 1 == ⟨2024, 5, 10⟩
-- Art. 11(1): a change planned for 1 September 2026 is notified by 1 May 2026.
#guard changeNoticeTimely ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩ && !changeNoticeTimely ⟨2026, 5, 2⟩ ⟨2026, 9, 1⟩

/-- Test fixture (Art. 3): a lawful admission at EUR 5.5 billion, share of a EUR 450 million issuer. -/
def okAdmission : Admission := ⟨.share (mio 450), mio 5500, mio 100⟩
/-- Test fixture (Art. 3(2)): an admission taking the aggregate exactly to EUR 6 billion. -/
def capReach : Admission := ⟨.share (mio 450), mio 5900, mio 100⟩
/-- Test fixture (Art. 3(2)): an admission taking the aggregate one cent above EUR 6 billion. -/
def capBreach : Admission := ⟨.share (mio 450), mio 5900, mio 100 + 1⟩

-- Prices rise to EUR 9.5 billion and the strategy is activated: no withdrawal.
#guard !(Conduct.mustWithdraw statutory ⟨false, false, [okAdmission], mio 9500, true, false⟩)
-- Not activated above EUR 9 billion: ground (e).
#guard Conduct.mustWithdraw statutory ⟨false, false, [okAdmission], mio 9500, false, false⟩
-- Reaching EUR 6 billion breaches Art. 3(2) but is not ground (d); exceeding it is.
#guard !capReach.lawful statutory
#guard !(Conduct.mustWithdraw statutory ⟨false, false, [capReach], mio 6000, false, false⟩)
#guard Conduct.mustWithdraw statutory ⟨false, false, [capBreach], mio 6000, false, false⟩
-- A share of a EUR 600 million issuer: ground (c).
#guard Conduct.mustWithdraw statutory ⟨false, false, [⟨.share (mio 600), mio 100, mio 10⟩], mio 110, false, false⟩

/-! ## Art. 7: liability and takeovers -/

-- Tokens worth EUR 2 million lost in a hack: liability capped at their market value.
#guard liability (eur 2500000) (eur 2000000) false == eur 2000000
#guard liability (eur 2500000) (eur 2000000) true == 0
#guard takeoverDuties .mtf .investmentFirm true false == [.mtfOperator]
#guard takeoverDuties .mtf .investmentFirm false false == []
#guard takeoverDuties .tss .csd false true == [.mtfOperator]
#guard denialLawful .systemicRisk && !denialLawful .lossOfMarketShare
-- A request received on 15 January 2027 is answered by 15 April 2027.
#guard Date.ofDays (takeoverAnswerDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 4, 15⟩

/-! ## Arts. 12, 14, 15, 18 and 19 -/

#guard marketOperatorState (some "LU") "DE" == "LU" && marketOperatorState none "DE" == "DE"
#guard esmaReportDue == ⟨2026, 3, 24⟩ && firstInterimReport == ⟨2024, 3, 24⟩
#guard extensionWithinLimit 3 && !extensionWithinLimit 4
-- A Member State with a twelve-month procedure that notified on 15 January 2023.
#guard transpositionDeadline 12 (some ⟨2023, 1, 15⟩) == ⟨2023, 9, 23⟩
#guard transpositionDeadline 8 (some ⟨2023, 1, 15⟩) == ⟨2023, 3, 23⟩
#guard transpositionDeadline 12 (some ⟨2023, 3, 24⟩) == ⟨2023, 3, 23⟩
#guard inForce == ⟨2022, 6, 22⟩
#guard applicable .art16 ⟨2021, 7, 4⟩ && !applicable .general ⟨2023, 3, 22⟩ && applicable .general ⟨2023, 3, 23⟩
#guard applicable .esmaTemplates ⟨2022, 6, 22⟩ && !applicable .art17 ⟨2022, 6, 21⟩

end EuLaw.Finance.DLTPilot.Tests
