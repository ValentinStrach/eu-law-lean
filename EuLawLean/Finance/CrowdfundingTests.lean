import EuLawLean.Finance.Crowdfunding

/-!
# Tests for the Crowdfunding module (Regulation (EU) 2020/1503 with Delegated Regulation 2022/1988)

Realistic cases: a national platform during the transitional period, the EUR 5 000 000 threshold
for an SME combining platform loans and exempt public offers, the Art. 49 derogation, investor
categorisation under Annex II, the Art. 21(7) safeguards, the reflection period around weekends
and Christmas, the authorisation timetable around Easter, prudential safeguards, withdrawal,
cross-border passporting and the key investment information sheet.
-/

namespace EuLaw.Finance.Crowdfunding.Tests

open EuLaw.Time EuLaw.Finance.Crowdfunding

/-! ## Transitional period (Art. 48, Delegated Regulation 2022/1988) -/

-- A platform operating under national law, not yet authorised, on 1 June 2023: allowed only
-- thanks to the extension.
#guard transitionalPermitted none ⟨2023, 6, 1⟩
#guard !mayContinueUnderNationalLaw originalTransitionalEnd none ⟨2023, 6, 1⟩
-- Last day of the extended period, and the day after.
#guard transitionalPermitted none ⟨2023, 11, 10⟩
#guard !transitionalPermitted none ⟨2023, 11, 11⟩
-- Authorised on 15 March 2023: national law no longer applies from that day.
#guard transitionalPermitted (some ⟨2023, 3, 15⟩) ⟨2023, 3, 14⟩
#guard !transitionalPermitted (some ⟨2023, 3, 15⟩) ⟨2023, 3, 15⟩

/-! ## Scope threshold (Arts. 1(2)(c) and 49) -/

/-- Test fixture: loans of EUR 2 000 000 raised on a platform on 1 March 2026. -/
def platformLoan : Raise := ⟨⟨2026, 3, 1⟩, eur 2000000, .crowdfundingLoan⟩
/-- Test fixture: offer to the public of EUR 2 500 000 exempt under Art. 3(2) of 2017/1129. -/
def exemptOffer : Raise := ⟨⟨2026, 9, 1⟩, eur 2500000, .exemptPublicOffer⟩
/-- Test fixture: bond issue of EUR 10 000 000 with an approved prospectus. -/
def prospectusIssue : Raise := ⟨⟨2026, 6, 1⟩, eur 10000000, .other⟩
/-- Test fixture: platform loan exactly 12 months before the new offer. -/
def oldLoan : Raise := ⟨⟨2025, 12, 1⟩, eur 2000000, .crowdfundingLoan⟩

-- New offer of EUR 1 000 000 on 1 December 2026: 1 + 2 + 2.5 = EUR 5.5 million, out of scope.
#guard aggregate (eur 1000000) ⟨2026, 12, 1⟩ [platformLoan, exemptOffer] == eur 5500000
#guard !withinThreshold ⟨2026, 12, 1⟩ 0 (eur 1000000) [platformLoan, exemptOffer]
-- The prospectus issue is not counted.
#guard withinThreshold ⟨2026, 12, 1⟩ 0 (eur 1000000) [platformLoan, prospectusIssue]
-- A raise exactly 12 months earlier falls outside the window.
#guard aggregate (eur 1000000) ⟨2026, 12, 1⟩ [oldLoan, exemptOffer] == eur 3500000
-- Exactly EUR 5 000 000 is within scope.
#guard withinThreshold ⟨2026, 12, 1⟩ 0 (eur 2500000) [exemptOffer]
-- Art. 49: in 2022, in a Member State with a EUR 3 000 000 prospectus threshold, an offer of
-- EUR 4 000 000 is outside the Regulation; in 2024 it is within it.
#guard !withinThreshold ⟨2022, 6, 1⟩ (eur 3000000) (eur 4000000) []
#guard withinThreshold ⟨2024, 6, 1⟩ (eur 3000000) (eur 4000000) []
#guard effectiveThreshold ⟨2023, 11, 10⟩ (eur 3000000) == eur 3000000
#guard effectiveThreshold ⟨2023, 11, 11⟩ (eur 3000000) == threshold
-- Art. 1(2): a consumer project owner is outside the Regulation.
#guard !(ScopeFacts.applies ⟨true, false, true⟩)
#guard ScopeFacts.applies ⟨false, false, true⟩
-- Art. 46: the Prospectus exemption of Art. 1(4)(k) follows the threshold.
/-- Test fixture: an offer of EUR 1 000 000 after the platform loan, within the threshold. -/
def smallOfferWithin : Bool := withinThreshold ⟨2026, 12, 1⟩ 0 (eur 1000000) [platformLoan]
#guard (prospectusExemption true smallOfferWithin).applies
#guard !(prospectusExemption false true).applies
-- Art. 2(1)(a): a firm-commitment underwriting is not a crowdfunding service.
#guard isCrowdfundingService true .loanFacilitation
#guard !isCrowdfundingService true .other

/-! ## Sophisticated investors (Art. 2(1)(j), Annex II) -/

/-- Test fixture: a family holding company with EUR 150 000 own funds. -/
def holdingCo : LegalPersonFigures := ⟨eur 150000, eur 500000, eur 800000⟩
/-- Test fixture: a start-up below every criterion. -/
def startUp : LegalPersonFigures := ⟨eur 20000, eur 300000, eur 400000⟩
/-- Test fixture: an engineer earning EUR 70 000 who worked two years at a bank. -/
def engineer : NaturalPersonProfile := ⟨eur 70000, eur 30000, 24, 0, (0, 0, 0, 0)⟩
/-- Test fixture: a well-paid person with no experience and few trades. -/
def highEarner : NaturalPersonProfile := ⟨eur 90000, eur 50000, 0, 0, (2, 1, 0, 3)⟩
/-- Test fixture: an active trader with a portfolio of exactly EUR 100 000. -/
def trader : NaturalPersonProfile := ⟨eur 40000, eur 100000, 0, 0, (12, 9, 10, 11)⟩

#guard holdingCo.qualifies
#guard !startUp.qualifies
#guard engineer.qualifies
#guard !highEarner.qualifies
-- Portfolio "exceeds" EUR 100 000 is strict: only criterion (c) is met.
#guard trader.criteriaMet == 1
#guard !trader.qualifies
-- Section II: a complete request with criteria met must be approved, unless reasonable doubts.
#guard mustApprove ⟨true, true, true⟩ true false
#guard !mustApprove ⟨true, true, true⟩ true true
#guard !mustApprove ⟨true, false, true⟩ true false
-- Approval on 1 January 2025 is valid until 1 January 2027.
#guard (InvestorStatus.approved ⟨2025, 1, 1⟩).sophisticated ⟨2027, 1, 1⟩
#guard !(InvestorStatus.approved ⟨2025, 1, 1⟩).sophisticated ⟨2027, 1, 2⟩
-- Section III: a bank with proof of professional status.
/-- Test fixture: a bank that gave proof of its professional status. -/
def bankWithProof : InvestorStatus := .professional (.regulated .creditInstitution) true
/-- Test fixture: the same bank without proof. -/
def bankNoProof : InvestorStatus := .professional (.regulated .creditInstitution) false
#guard bankWithProof.sophisticated ⟨2026, 12, 11⟩
#guard !bankNoProof.sophisticated ⟨2026, 12, 11⟩
#guard !InvestorStatus.retail.sophisticated ⟨2026, 12, 11⟩

/-! ## Investment safeguards (Art. 21) -/

-- Net worth EUR 40 000: ability to bear loss EUR 4 000; 5 % is EUR 2 000.
#guard abilityToBearLoss (eur 40000) == eur 4000
#guard !largeInvestment (eur 1500) (eur 40000)
#guard !largeInvestment (eur 2000) (eur 40000)
#guard largeInvestment (eur 2500) (eur 40000)
-- Net worth EUR 10 000: the EUR 1 000 floor applies, one cent above triggers.
#guard !largeInvestment (eur 1000) (eur 10000)
#guard largeInvestment (eur 1000 + 1) (eur 10000)
-- A large investment needs all three safeguards; a sophisticated investor needs none.
#guard !mayAcceptOffer false (eur 2500) (eur 40000) ⟨true, true, false⟩
#guard mayAcceptOffer false (eur 2500) (eur 40000) ⟨true, true, true⟩
#guard mayAcceptOffer true (eur 2500) (eur 40000) ⟨false, false, false⟩
-- Entry test: no information given, warning acknowledged, simulation done: full access.
#guard EntryAssessment.fullAccess ⟨false, false, true, true, true⟩
#guard !EntryAssessment.fullAccess ⟨false, false, false, true, true⟩
#guard !EntryAssessment.fullAccess ⟨true, true, false, false, false⟩
-- Reviews: simulation yearly, assessment every two years.
#guard simulationReviewDue ⟨2026, 2, 28⟩ == ⟨2027, 2, 28⟩
#guard assessmentReviewDue ⟨2026, 2, 28⟩ == ⟨2028, 2, 28⟩

/-! ## Reflection period (Art. 22) -/

-- Offer to invest on Thursday 3 December 2026: four days end on Monday 7 December.
#guard Date.ofDays (reflectionEnd [] ⟨2026, 12, 3⟩) == ⟨2026, 12, 7⟩
-- Offer on Tuesday 1 December 2026: the fourth day is Saturday 5 December; under Reg 1182/71
-- the end moves to Monday 7 December.
#guard Date.ofDays (reflectionLastCalendarDay ⟨2026, 12, 1⟩) == ⟨2026, 12, 5⟩
#guard Date.ofDays (reflectionEnd [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 7⟩
#guard mayRevoke false .offerToInvest [] ⟨2026, 12, 1⟩ ⟨2026, 12, 7⟩
#guard !mayRevoke false .offerToInvest [] ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩
-- Christmas: offer on Tuesday 22 December 2026, fourth day Saturday 26 December, Monday
-- 28 December a holiday in this example: the period ends on Tuesday 29 December.
/-- Test fixture: holidays of the Christmas example. -/
def christmasHol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 28⟩]
#guard Date.ofDays (reflectionEnd christmasHol ⟨2026, 12, 22⟩) == ⟨2026, 12, 29⟩
-- Art. 22(7): loans picked under a portfolio mandate cannot be revoked; the mandate can.
#guard !mayRevoke false .loanUnderMandate [] ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩
#guard mayRevoke false .initialMandate [] ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩
#guard !mayRevoke true .offerToInvest [] ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩
#guard revocationPenalty .offerToInvest == 0
-- Art. 22(1): offer expiring 31 January 2027, target reached 15 January 2027.
#guard bindingUntil ⟨2027, 1, 31⟩ (some ⟨2027, 1, 15⟩) == ⟨2027, 1, 15⟩
#guard bindingUntil ⟨2027, 1, 31⟩ none == ⟨2027, 1, 31⟩

/-! ## Key investment information sheet (Arts. 23 and 24) -/

/-- Test fixture: a five-page sheet for a loan offer. -/
def loanSheet : KIIS := ⟨[.A, .B, .C, .G, .H], true, true, false, true, 5, 0, false, true⟩
/-- Test fixture: the same sheet without the disclaimer. -/
def noDisclaimer : KIIS := ⟨[.A, .B, .C, .G, .H], false, true, false, true, 5, 0, false, true⟩
/-- Test fixture: a GmbH share offer with two sides of Part F, not annexed. -/
def shareSheet : KIIS :=
  ⟨[.A, .B, .C, .D, .E, .F, .H], true, true, false, true, 6, 2, false, true⟩
/-- Test fixture: the same with Part F in an annex. -/
def shareSheetAnnexed : KIIS :=
  ⟨[.A, .B, .C, .D, .E, .F, .H], true, true, false, true, 6, 2, true, true⟩

#guard loanSheet.compliant .loan
#guard !noDisclaimer.compliant .loan
#guard !loanSheet.compliant .securities
#guard !shareSheet.compliant .admittedInstruments
#guard shareSheetAnnexed.compliant .admittedInstruments
#guard shareSheet.compliant .securities
#guard priipsKidSatisfied loanSheet .loan
#guard platformKIISCompliant [.H, .I] true 6
#guard !platformKIISCompliant [.H] true 4
-- Languages numbered: 1 German, 2 French, 3 English.
#guard languageOk [3] [1, 3]
#guard !languageOk [2] [1]
#guard mustAdviseToRefrain true false
-- Ex ante notification on Monday 30 November 2026: available from Wednesday 9 December.
#guard exAnteNotificationInTime [] ⟨2026, 11, 30⟩ ⟨2026, 12, 9⟩
#guard !exAnteNotificationInTime [] ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩
-- Art. 23(12): suspended on 1 December 2026, not corrected: cancelled from 1 January 2027.
#guard offerStatus ⟨2026, 12, 1⟩ none ⟨2026, 12, 31⟩ == .suspended
#guard offerStatus ⟨2026, 12, 1⟩ none ⟨2027, 1, 1⟩ == .cancelled
#guard offerStatus ⟨2026, 12, 1⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 15⟩ == .active
#guard offerStatus ⟨2026, 12, 1⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 5⟩ == .suspended

/-! ## Prudential requirements (Art. 11) -/

/-- Test fixture: a mid-sized equity platform. -/
def equityPlatform : Overheads :=
  ⟨eur 600000, eur 50000, 0, 0, 0, eur 30000, 0, eur 40000⟩
/-- Test fixture: a small platform. -/
def smallPlatform : Overheads := ⟨eur 70000, eur 10000, 0, 0, 0, 0, 0, 0⟩

#guard equityPlatform.fixed false == eur 520000
#guard equityPlatform.fixed true == eur 560000
#guard requiredSafeguards (equityPlatform.fixed false) == eur 130000
#guard requiredSafeguards (equityPlatform.fixed true) == eur 140000
-- The small platform: a quarter of EUR 60 000 is EUR 15 000, so the floor of EUR 25 000.
#guard requiredSafeguards (smallPlatform.fixed false) == eur 25000
-- CET1 of EUR 100 000 plus insurance cover of EUR 30 000.
#guard safeguardsSufficient (equityPlatform.fixed false) (safeguardAmount (eur 100000) (eur 30000))
#guard !safeguardsSufficient (equityPlatform.fixed false) (eur 130000 - 1)
#guard !art11Applies true false
#guard art11Applies false false
#guard mayUseEstimates 8 false
#guard !mayUseEstimates 14 false
-- A one-year policy with 90 days' notice from an authorised third-party insurer.
#guard InsurancePolicy.qualifies ⟨12, 90, true, true, true, true⟩ true
#guard !InsurancePolicy.qualifies ⟨12, 60, true, true, true, true⟩ true
#guard InsurancePolicy.qualifies ⟨24, 90, true, true, true, false⟩ false

/-! ## Authorisation (Arts. 12 and 41) -/

/-- Test fixture: Easter 2026 (Good Friday and Easter Monday). -/
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]

-- Application received on Monday 2 March 2026: completeness by Monday 6 April without holidays,
-- Wednesday 8 April with Easter.
#guard Date.ofDays (completenessDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 6⟩
#guard Date.ofDays (completenessDeadline easter2026 ⟨2026, 3, 2⟩) == ⟨2026, 4, 8⟩
-- Complete on 8 April 2026: decision by Wednesday 8 July 2026; complete on 31 August: by
-- Monday 30 November.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 4, 8⟩) == ⟨2026, 7, 8⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 8, 31⟩) == ⟨2026, 11, 30⟩
-- Decision on Friday 10 July 2026: notified by Wednesday 15 July.
#guard Date.ofDays (notificationDeadline [] ⟨2026, 7, 10⟩) == ⟨2026, 7, 15⟩
-- Art. 41: no decision on a complete application of 8 April 2026.
#guard !silenceAppealAvailable ⟨2026, 4, 8⟩ ⟨2026, 10, 8⟩ false
#guard silenceAppealAvailable ⟨2026, 4, 8⟩ ⟨2026, 10, 9⟩ false
#guard !silenceAppealAvailable ⟨2026, 4, 8⟩ ⟨2026, 10, 9⟩ true
-- Art. 12(2) and (14): an investment firm already holding most documents.
#guard applicationComplete requiredItems []
#guard !applicationComplete (requiredItems.filter (· != .investmentLimits)) []
/-- Test fixture: items new to an investment firm applying for authorisation. -/
def newItems : List AppItem := [.programme, .kiisVerification, .investmentLimits, .conflictRules]
/-- Test fixture: items the investment firm already submitted under Directive 2014/65/EU. -/
def heldItems : List AppItem := requiredItems.filter (fun i => !(newItems.contains i))
#guard applicationComplete newItems heldItems
#guard !applicationComplete [] heldItems
#guard requiredItems.length == 18
#guard mayRefuseReview false ⟨2026, 5, 1⟩ ⟨2026, 5, 4⟩
#guard !mayRefuseReview true ⟨2026, 5, 1⟩ ⟨2026, 5, 4⟩
#guard GroupLinks.consultationRequired ⟨false, true, false⟩

/-! ## Withdrawal and cross-border services (Arts. 17 and 18) -/

/-- Test fixture: a provider authorised on 1 February 2025 that never started. -/
def dormant : ProviderFacts :=
  ⟨⟨2025, 2, 1⟩, none, false, 0, false, false, false, false, false, none⟩
/-- Test fixture: a provider whose payment partner lost its licence on 1 October 2026. -/
def lostLicence : ProviderFacts :=
  ⟨⟨2023, 5, 1⟩, some ⟨2023, 6, 1⟩, false, 0, true, false, false, false, false,
    some ⟨2026, 10, 1⟩⟩
/-- Test fixture: idle for ten months but still administering loans. -/
def idleAdministering : ProviderFacts :=
  ⟨⟨2023, 5, 1⟩, some ⟨2023, 6, 1⟩, false, 10, true, false, false, false, false, none⟩

#guard !dormant.mayWithdraw ⟨2026, 8, 1⟩
#guard dormant.mayWithdraw ⟨2026, 8, 2⟩
#guard !lostLicence.mayWithdraw ⟨2026, 11, 10⟩
#guard lostLicence.mayWithdraw ⟨2026, 11, 11⟩
#guard !idleAdministering.mayWithdraw ⟨2026, 12, 11⟩
-- Passport notified on Monday 2 November 2026.
#guard Date.ofDays (spocDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 11, 16⟩
#guard mayStartFrom ⟨2026, 11, 2⟩ (some ⟨2026, 11, 10⟩) == ⟨2026, 11, 10⟩
#guard mayStartFrom ⟨2026, 11, 2⟩ none == ⟨2026, 11, 17⟩
#guard mayStartFrom ⟨2026, 11, 2⟩ (some ⟨2026, 11, 20⟩) == ⟨2026, 11, 17⟩

/-! ## Organisation, records and penalties -/

#guard Mandate.valid ⟨true, true, false, false⟩
#guard !Mandate.valid ⟨false, false, true, false⟩
#guard OwnerLink.barred ⟨2000, false, false⟩
#guard !OwnerLink.barred ⟨1999, false, false⟩
#guard Depositary.allowed .centralBank
#guard !Depositary.allowed .other
#guard spvCompliant 1
#guard !spvCompliant 2
#guard loanRecordsUntil ⟨2027, 3, 31⟩ == ⟨2030, 3, 31⟩
#guard recordsUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩
#guard withdrawalPublishedUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩
-- Financial year ending 31 December 2026: outcome statement by Friday 30 April 2027.
#guard Date.ofDays (outcomeStatementDeadline [] ⟨2026, 12, 31⟩) == ⟨2027, 4, 30⟩
#guard minimumMaximumFine none == eur 500000
#guard minimumMaximumFine (some (eur 400000)) == eur 800000
#guard minimumMaximumFine (some (eur 100000)) == eur 500000
#guard turnoverCap (eur 20000000) == eur 1000000
#guard 22 ∈ sanctionableArticles
#guard !(14 ∈ sanctionableArticles)
-- Art. 50(1) with a hypothetical later transposition date, and with an earlier one.
#guard art47ApplicationDate ⟨2021, 12, 17⟩ == ⟨2021, 12, 17⟩
#guard art47ApplicationDate ⟨2021, 7, 1⟩ == applicationDate

end EuLaw.Finance.Crowdfunding.Tests
