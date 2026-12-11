import EuLawLean.Finance.PEPP

/-!
# Tests for the PEPP module (Regulation (EU) 2019/1238, consolidated 9 January 2024)

Realistic cases: eligibility of a bank, a life insurer, a non-life insurer, an IORP, a robo
adviser and a UCITS management company; the registration timeline of a PEPP applied for in
November 2026; sub-accounts after a move from Germany to France; the 1 % cap of a Basic PEPP;
switching after five years and the 0,5 % closure fee; complaints over Christmas; product
intervention; fines.
-/

namespace EuLaw.Finance.PEPP.Tests

open EuLaw.Time EuLaw.Finance.PEPP

/-! ## Dates (Art. 74) -/

#guard inForce == ⟨2019, 8, 14⟩
#guard application == ⟨2022, 3, 22⟩
#guard subAccountDeadline == ⟨2025, 3, 22⟩
-- A hypothetical later publication of the delegated acts would shift the date of application.
#guard applicationAfter ⟨2021, 5, 31⟩ == ⟨2022, 5, 31⟩

/-! ## Eligible providers (Arts. 6(1) and 10) -/

-- Test fixtures: a bank, a direct life insurer, a non-life insurer, an IORP with ring-fencing,
-- an investment firm giving advice only, an investment firm managing portfolios, a UCITS
-- management company.
/-- Test fixture (Art. 6(1)(a)). -/
def bank : Undertaking := ⟨.creditInstitution, true, false, false, false, []⟩
/-- Test fixture (Art. 6(1)(b)). -/
def lifeInsurer : Undertaking := ⟨.insuranceUndertaking, true, true, false, false, []⟩
/-- Test fixture (Art. 6(1)(b)): non-life insurer. -/
def nonLifeInsurer : Undertaking := ⟨.insuranceUndertaking, true, false, false, false, []⟩
/-- Test fixture (Art. 6(1)(c)). -/
def iorp : Undertaking := ⟨.iorp, true, false, true, true, []⟩
/-- Test fixture (Art. 10(2)). -/
def roboAdviser : Undertaking := ⟨.investmentFirm, true, false, false, false, [.investmentAdvice]⟩
/-- Test fixture (Art. 6(1)(d)). -/
def wealthManager : Undertaking :=
  ⟨.investmentFirm, true, false, false, false, [.portfolioManagement, .investmentAdvice]⟩
/-- Test fixture (Art. 6(1)(e)). -/
def manCo : Undertaking := ⟨.ucits, true, false, false, false, []⟩

#guard bank.eligible && lifeInsurer.eligible && iorp.eligible && wealthManager.eligible
#guard !nonLifeInsurer.eligible
#guard !roboAdviser.eligible && mayDistributeThirdParty roboAdviser false
-- An IORP that has not ring-fenced its PEPP business is not eligible (Assumptions).
#guard !({ iorp with ringFenced := false } : Undertaking).eligible
-- Guarantees and depositaries.
#guard needsGuarantor .e && needsDepositary .e && !needsGuarantor .a && !needsDepositary .d
#guard usesArt15Procedure .c && usesArt15Procedure .f && !usesArt15Procedure .a

/-! ## Registration (Arts. 6 and 7) -/

-- Application received on Monday 2 November 2026: completeness check by Monday 23 November.
#guard Date.ofDays (completenessDeadline [] ⟨2026, 11, 2⟩) == ⟨2026, 11, 23⟩
-- Complete on 20 November 2026: three months end on Saturday 20 February 2027, moved to Monday.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 11, 20⟩) == ⟨2027, 2, 22⟩
-- Decision on Monday 1 March 2027: EIOPA informed by 8 March, PEPP registered by 15 March.
#guard Date.ofDays (communicationDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 3, 8⟩
#guard Date.ofDays (eiopaRegistrationDeadline [] ⟨2027, 3, 8⟩) == ⟨2027, 3, 15⟩
-- Provision allowed from the day of registration until deregistration.
#guard !mayProvide (some ⟨2027, 3, 15⟩) none ⟨2027, 3, 14⟩
#guard mayProvide (some ⟨2027, 3, 15⟩) none ⟨2027, 3, 15⟩
#guard !mayProvide (some ⟨2027, 3, 15⟩) (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩
-- Deregistration on renunciation; EIOPA's verification request only for points (b) and (c).
#guard (DeregistrationGrounds.mk true false false false).mustDeregister
#guard !(DeregistrationGrounds.mk true false false false).eiopaMayRequestVerification

/-! ## Cross-border and sub-accounts (Arts. 15, 18 to 21) -/

-- Notification received on Monday 12 October 2026: transmission by Monday 26 October.
#guard Date.ofDays (transmissionDeadline [] ⟨2026, 10, 12⟩) == ⟨2026, 10, 26⟩
-- Host silent after transmission on 26 October: the sub-account may be opened from
-- 10 November, not on 9 November.
#guard !mayStart [] ⟨2026, 10, 26⟩ none ⟨2026, 11, 9⟩
#guard mayStart [] ⟨2026, 10, 26⟩ none ⟨2026, 11, 10⟩
#guard mayStart [] ⟨2026, 10, 26⟩ (some ⟨2026, 10, 28⟩) ⟨2026, 10, 28⟩
#guard changeNoticeTimely ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ && !changeNoticeTimely ⟨2027, 1, 16⟩ ⟨2027, 2, 15⟩
-- Member States numbered: 6 Germany, 10 France. A provider offering Germany and France in 2026.
#guard meetsArt18_3 [6, 10] ⟨2026, 12, 11⟩ && !meetsArt18_3 [6] ⟨2026, 12, 11⟩

/-- Test fixture (Art. 19): a German saver with EUR 40 000. -/
def germanSaver : Account := ⟨[⟨6, 4000000⟩]⟩

#guard (germanSaver.openSubAccount 10).subAccounts.length == 2
#guard (germanSaver.openSubAccount 10).total == 4000000
#guard (germanSaver.openSubAccount 6).subAccounts.length == 1
#guard contributionTarget (germanSaver.openSubAccount 10) == some 10
#guard breakdownRequired (germanSaver.openSubAccount 10) && !breakdownRequired germanSaver

/-! ## KID and Benefit Statement (Arts. 26 to 38) -/

/-- Test fixture (Art. 28): a compliant KID for the Basic PEPP. -/
def basicKid : Kid := ⟨requiredSequence, true, false, true, true⟩

#guard basicKid.compliant
#guard !({ basicKid with marketingCrossRefs := true } : Kid).compliant
#guard !({ basicKid with elements := requiredSequence.reverse } : Kid).compliant
#guard kidTitle == "PEPP Key Information Document"
-- German KID distributed in Austria and marketed in German: fine; marketing in French in
-- Belgium without a French KID: not.
#guard kidLanguageOk [.de] [.de] [] [.de]
#guard !kidLanguageOk [.nl] [.nl, .fr, .de] [] [.fr]
#guard pastPerformanceYears 4 == 4 && pastPerformanceYears 15 == 10
#guard kidReviewTimely ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ && !kidReviewTimely ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩
#guard benefitStatementTimely ⟨2026, 1, 31⟩ ⟨2027, 1, 31⟩
-- EUR 60 costs on EUR 2 400 of contributions: 2,5 %.
#guard costsBpOfContributions (eur 60) (eur 2400) == 250
-- Decumulation from 1 July 2030: the information on 1 May 2030 is timely, on 2 May it is not.
#guard preRetirementInfoTimely ⟨2030, 5, 1⟩ ⟨2030, 7, 1⟩ && !preRetirementInfoTimely ⟨2030, 5, 2⟩ ⟨2030, 7, 1⟩

/-! ## Investment options and the Basic PEPP (Arts. 42 to 45) -/

/-- Test fixture (Art. 45): a life-cycling Basic PEPP. -/
def basicLife : InvestmentOption := ⟨true, .lifeCycling⟩
/-- Test fixture (Art. 42): a guaranteed alternative option. -/
def guaranteed : InvestmentOption := ⟨false, .capitalGuarantee⟩

#guard optionsOk [basicLife, guaranteed, ⟨false, .reserves⟩]
#guard !optionsOk [guaranteed, ⟨false, .reserves⟩]
#guard !optionsOk [basicLife, basicLife]
#guard !optionsOk [basicLife, ⟨false, .none⟩]
#guard optionsOk [basicLife, guaranteed, guaranteed, guaranteed, guaranteed, guaranteed]
#guard !optionsOk [basicLife, guaranteed, guaranteed, guaranteed, guaranteed, guaranteed, guaranteed]
#guard writtenExplanationRequired basicLife && !writtenExplanationRequired ⟨true, .capitalGuarantee⟩
-- Basic PEPP with EUR 50 000 accumulated: at most EUR 500 of costs and fees a year.
#guard maxBasicCosts (eur 50000) == eur 500
#guard basicCostsOk (eur 50000) (eur 480) && !basicCostsOk (eur 50000) (eur 520)
#guard costCapApplies basicLife && !costCapApplies guaranteed
-- Contract concluded on 1 June 2022: option change from 1 June 2027.
#guard !mayChangeOption ⟨2022, 6, 1⟩ none ⟨2027, 5, 31⟩ false
#guard mayChangeOption ⟨2022, 6, 1⟩ none ⟨2027, 6, 1⟩ false
#guard !mayChangeOption ⟨2022, 6, 1⟩ (some ⟨2027, 6, 1⟩) ⟨2030, 1, 1⟩ false

/-! ## Switching (Arts. 52 to 54) -/

#guard !maySwitch ⟨2022, 6, 1⟩ none ⟨2026, 12, 11⟩ false false
#guard maySwitch ⟨2022, 6, 1⟩ none ⟨2026, 12, 11⟩ false true
#guard maySwitch ⟨2022, 6, 1⟩ none ⟨2027, 6, 1⟩ false false
#guard !switchingObligatory true true && switchingObligatory true false
#guard inKindAllowed true true && !inKindAllowed true false
-- Request on Monday 1 February 2027: earliest payment date at the latest on 1 March 2027.
#guard Date.ofDays (latestEarliestPaymentDay [] ⟨2027, 2, 1⟩) == ⟨2027, 3, 1⟩
#guard paymentDateOk ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ && !paymentDateOk ⟨2027, 2, 15⟩ ⟨2027, 2, 28⟩

/-- Test fixture (Art. 54(3)): no national choice. -/
def noChoice : SwitchFeeRules := ⟨none, none⟩
/-- Test fixture (Art. 54(3)): a Member State lowering the cap to 0,2 %. -/
def lowCap : SwitchFeeRules := ⟨some 20, none⟩

-- EUR 30 000 transferred, actual costs EUR 200: at most EUR 150 (0,5 %).
#guard maxClosureFee noChoice false false (eur 200) (eur 30000) == eur 150
-- Actual costs EUR 100: at most EUR 100.
#guard maxClosureFee noChoice false false (eur 100) (eur 30000) == eur 100
-- Member State cap of 0,2 %: EUR 60.
#guard maxClosureFee lowCap false false (eur 200) (eur 30000) == eur 60
-- Switch because no sub-account is available: free of charge.
#guard maxClosureFee noChoice false true (eur 200) (eur 30000) == 0

/-! ## Complaints (Art. 50(3)) -/

/-- Test fixture (Art. 50(3)): holidays at Christmas 2026. -/
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- Complaint on Monday 21 December 2026: reply by 13 January 2027, final reply by 10 February.
#guard Date.ofDays (complaintReplyDeadline xmas ⟨2026, 12, 21⟩) == ⟨2027, 1, 13⟩
#guard Date.ofDays (complaintReplyDeadline [] ⟨2026, 12, 21⟩) == ⟨2027, 1, 11⟩
#guard Date.ofDays (complaintFinalDeadline xmas ⟨2026, 12, 21⟩) == ⟨2027, 2, 10⟩

/-! ## Decumulation (Arts. 58 to 60) -/

#guard formsOk [.annuity, .drawdown] && !formsOk []
#guard mayModifyOutPayment [.annuity, .lumpSum] .atStart && !mayModifyOutPayment [.annuity] .atStart
#guard lumpSumLimitApplies ⟨10, 0⟩ [10] && !lumpSumLimitApplies ⟨6, 0⟩ [10]
#guard recommendationOnFormRequired true [.annuity, .lumpSum] && !recommendationOnFormRequired false [.annuity, .lumpSum]

/-! ## Product intervention (Arts. 63 and 65) -/

/-- Test fixture (Art. 63(2)): a measure notified on 1 March 2027, effective 1 April 2027. -/
def ordinaryBan : NationalMeasure :=
  ⟨true, true, true, true, ⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩, false, none⟩
/-- Test fixture (Art. 63(3)): an urgent provisional measure. -/
def urgentBan : NationalMeasure :=
  ⟨true, true, true, true, ⟨2027, 3, 10⟩, ⟨2027, 3, 11⟩, true, some ⟨2027, 6, 11⟩⟩

#guard ordinaryBan.lawful
#guard !({ ordinaryBan with effective := ⟨2027, 3, 31⟩ } : NationalMeasure).lawful
#guard urgentBan.lawful
#guard !({ urgentBan with provisionalEnd := some ⟨2027, 6, 12⟩ } : NationalMeasure).lawful
#guard !({ ordinaryBan with consulted := false } : NationalMeasure).lawful
#guard eiopaMeasureInForce ⟨2027, 1, 15⟩ ⟨2027, 4, 14⟩ && !eiopaMeasureInForce ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩
#guard prevailing (some 1) (some 2) == some 1 && prevailing none (some 2) == some 2

/-! ## Penalties (Art. 67(3)) -/

#guard minMaxFineLegal 0 == eur 5000000
#guard minMaxFineLegal (eur 4000000) == eur 8000000
#guard minMaxFineNatural (eur 100000) == eur 700000
#guard turnoverCeiling (eur 200000000) == eur 20000000
#guard publicationKeptUntil ⟨2027, 2, 28⟩ == ⟨2032, 2, 28⟩

end EuLaw.Finance.PEPP.Tests
