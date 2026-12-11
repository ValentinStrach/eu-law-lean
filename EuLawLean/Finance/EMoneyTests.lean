import EuLawLean.Finance.EMoney

/-!
# Tests for the Electronic Money Directive module (Directive 2009/110/EC, consolidated
13 January 2018)

Realistic cases: a prepaid card, a gift card and a mobile-phone content payment against the
definition and the exclusions; the average outstanding electronic money window; the own funds of
small, medium and large institutions, with Art. 5(5) adjustments; a small issuer under the
Art. 9 waiver; safeguarding deadlines around Christmas; redemption and fees under Art. 11;
qualifying holdings; issuers and the transitional regimes.
-/

namespace EuLaw.Finance.EMoney.Tests

open EuLaw.Time EuLaw.Finance.EMoney

/-! ## Definition and exclusions (Arts. 1(4), 1(5) and 2(2)) -/

/-- Test fixture (Art. 2(2)): a general-purpose prepaid card. -/
def prepaidCard : Product := ⟨true, true, true, true, true, false⟩
/-- Test fixture (Art. 2(2), C-661/22): a payment account balance with a payment institution. -/
def accountBalance : Product := ⟨true, true, true, true, true, true⟩
/-- Test fixture (Art. 2(2)): a store voucher accepted only by the issuer. -/
def ownVoucher : Product := ⟨true, true, true, true, false, false⟩
/-- Test fixture (Art. 1(5)): a EUR 40 game bought on the phone bill, EUR 200 in the month. -/
def appPurchase : PaymentServices.ECPayment := ⟨.digitalContentOrVoice, 4000, 20000⟩
/-- Test fixture (Art. 1(5)): a EUR 60 purchase on the phone bill. -/
def bigAppPurchase : PaymentServices.ECPayment := ⟨.digitalContentOrVoice, 6000, 20000⟩

-- A prepaid card used in shops is electronic money.
#guard isEMoney prepaidCard ⟨none, none⟩
-- A mall gift card (limited network) is excluded by Art. 1(4).
#guard !isEMoney prepaidCard ⟨some .premisesOrLimitedNetwork, none⟩
-- A meal voucher regulated for social purposes in one Member State is excluded.
#guard !isEMoney prepaidCard ⟨some .socialOrTaxPurpose, none⟩
-- Value used for a EUR 40 app purchase on the phone bill is excluded by Art. 1(5).
#guard !isEMoney prepaidCard ⟨none, some appPurchase⟩
-- Above EUR 50 the exclusion does not apply.
#guard isEMoney prepaidCard ⟨none, some bigAppPurchase⟩
-- C-661/22: funds left on a payment account are not electronic money.
#guard !isEMoney accountBalance ⟨none, none⟩
-- Value accepted only by the issuer does not meet Art. 2(2).
#guard !isEMoney ownVoucher ⟨none, none⟩

/-! ## Average outstanding electronic money (Art. 2(4)) -/

#guard averageOutstanding [100, 200, 300] == 200
#guard averageOutstanding [] == 0
-- Calculated on 1 July 2026: window from 1 January to 30 June 2026, 181 days.
#guard windowStart 2026 7 == ⟨2026, 1, 1⟩
#guard windowDays 2026 7 == 181
-- Calculated on 1 March 2026: window from 1 September 2025 to 28 February 2026.
#guard windowStart 2026 3 == ⟨2025, 9, 1⟩
#guard windowDays 2026 3 == 181
-- Calculated on 1 March 2028 (leap year): 182 days.
#guard windowDays 2028 3 == 182

/-! ## Initial capital and own funds (Arts. 4 and 5) -/

#guard initialCapital == eur 350000
#guard initialCapitalMet (eur 350000)
#guard !initialCapitalMet (eur 349999)
-- Method D: 2 % rounded up to the cent.
#guard methodD (eur 20000000) == eur 400000
#guard methodD 12345 == 247
#guard methodD 1 == 1

/-- Test fixture (Art. 5): EUR 3 million outstanding, issuing only. -/
def small : OwnFundsCase := ⟨eur 3000000, 0, .none, false⟩
/-- Test fixture (Art. 5): EUR 20 million outstanding, issuing only. -/
def large : OwnFundsCase := ⟨eur 20000000, 0, .none, false⟩
/-- Test fixture (Art. 5(2)): EUR 20 million outstanding and EUR 50 000 for payment services. -/
def mixed : OwnFundsCase := ⟨eur 20000000, eur 50000, .none, false⟩
/-- Test fixture (Art. 5(5)): the large institution with 20 % more. -/
def largeUp : OwnFundsCase := ⟨eur 20000000, 0, .up 2000, false⟩
/-- Test fixture (Art. 5(5)): the large institution with 20 % less. -/
def largeDown : OwnFundsCase := ⟨eur 20000000, 0, .down 2000, false⟩
/-- Test fixture (Art. 5(7)): a group subsidiary under consolidated supervision. -/
def groupEmi : OwnFundsCase := ⟨eur 200000000, eur 100000, .none, true⟩

-- Small institution: Method D gives EUR 60 000, the Art. 4 floor of EUR 350 000 applies.
#guard small.para2Amount == eur 60000
#guard small.requirement == eur 350000
-- Large institution: 2 % of EUR 20 million is EUR 400 000.
#guard large.requirement == eur 400000
-- Payment services added: EUR 450 000.
#guard mixed.requirement == eur 450000
-- Authority requires 20 % more: EUR 480 000.
#guard largeUp.requirement == eur 480000
-- Authority permits 20 % less: EUR 320 000, but never below EUR 350 000.
#guard largeDown.para2to5Amount == eur 320000
#guard largeDown.requirement == eur 350000
-- Art. 5(7): only the floor remains.
#guard groupEmi.requirement == eur 350000
-- Compliance check.
#guard large.complies (eur 400000)
#guard !large.complies (eur 399999)
#guard (Adjustment.up 2000).valid && !(Adjustment.down 2500).valid
-- The authorised and waived regimes.
#guard requiredOwnFunds .authorised small == some (eur 350000)
#guard requiredOwnFunds (.registeredArt9 true) small == none

/-! ## Optional exemptions (Art. 9) -/

/-- Test fixture (Art. 9): EUR 4 million outstanding, national limit EUR 6 million. -/
def fintech : SmallIssuer := ⟨eur 4000000, eur 6000000, false, true⟩
/-- Test fixture (Art. 9): same issuer where the national limit is EUR 3 million. -/
def fintechLowLimit : SmallIssuer := ⟨eur 4000000, eur 3000000, false, true⟩
/-- Test fixture (Art. 9): EUR 5.5 million outstanding. -/
def grown : SmallIssuer := ⟨eur 5500000, eur 10000000, false, true⟩
/-- Test fixture (Art. 9(1)(b)): a manager convicted of fraud. -/
def convicted : SmallIssuer := ⟨eur 1000000, eur 5000000, true, true⟩

-- The national limit of EUR 6 million is capped at EUR 5 million; EUR 4 million is eligible.
#guard fintech.limit == eur 5000000
#guard fintech.eligible
#guard !fintechLowLimit.eligible
#guard !grown.eligible
#guard !convicted.eligible
-- Conditions lapsed on Monday 2 March 2026: authorisation to be sought by Wednesday 1 April.
#guard Date.ofDays (seekAuthorisationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 1⟩
-- Lapsed on 1 May 2026: day 30 is Sunday 31 May, moved to Monday 1 June.
#guard Date.ofDays (seekAuthorisationDeadline [] ⟨2026, 5, 1⟩) == ⟨2026, 6, 1⟩
-- Applied on 1 June: not prohibited; no application by 2 June: prohibited.
#guard !art9ProhibitedFromIssuing [] ⟨2026, 5, 1⟩ (some (Date.toDays ⟨2026, 6, 1⟩)) (Date.toDays ⟨2026, 6, 10⟩)
#guard art9ProhibitedFromIssuing [] ⟨2026, 5, 1⟩ none (Date.toDays ⟨2026, 6, 2⟩)

/-! ## Safeguarding (Art. 7) -/

-- Card top-up on Friday 4 December 2026, never credited earlier: Friday 11 December.
#guard Date.ofDays (safeguardDeadline [] ⟨2026, 12, 4⟩ (Date.toDays ⟨2027, 1, 31⟩)) == ⟨2026, 12, 11⟩
-- Credited on Tuesday 8 December: safeguarded that day.
#guard Date.ofDays (safeguardDeadline [] ⟨2026, 12, 4⟩ (Date.toDays ⟨2026, 12, 8⟩)) == ⟨2026, 12, 8⟩
-- Issued Monday 21 December 2026, Christmas a holiday: Tuesday 29 December.
#guard Date.ofDays (safeguardDeadline [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩] ⟨2026, 12, 21⟩ (Date.toDays ⟨2027, 2, 1⟩)) == ⟨2026, 12, 29⟩
-- Secure, low-risk assets.
#guard (Asset.table1 160 false).secureLowRisk false
#guard !(Asset.table1 800 false).secureLowRisk false
#guard !(Asset.table1 0 true).secureLowRisk false
#guard Asset.ucitsSolelyEligible.secureLowRisk false
#guard !Asset.ucitsSolelyEligible.secureLowRisk true
#guard methodAllowed none .insuranceOrGuarantee
#guard !methodAllowed (some .segregation) .insuranceOrGuarantee

/-! ## Issuance and redemption (Art. 11) -/

#guard issueAtPar (eur 50) == eur 50

/-- Test fixture (Art. 11): open-ended card contract terminated on 31 January 2026, fee stated. -/
def card : Contract := ⟨none, some ⟨2026, 1, 31⟩, true, true, false, false⟩
/-- Test fixture (Art. 11(4)(b)): a fixed-term contract to 31 December 2027, ended early by the
    holder on 30 June 2026. -/
def fixedTerm : Contract := ⟨some ⟨2027, 12, 31⟩, some ⟨2026, 6, 30⟩, true, true, false, false⟩
/-- Test fixture (Art. 11(7)): a shop accepting electronic money. -/
def merchant : Contract := ⟨none, none, false, true, false, true⟩

-- Before termination: fee possible (a), whole or part.
#guard card.feeAllowed ⟨2025, 12, 1⟩
#guard card.scope ⟨2025, 12, 1⟩ == .wholeOrPart
-- Within the year after termination: no fee, total value.
#guard !card.feeAllowed ⟨2026, 6, 1⟩
#guard card.scope ⟨2026, 6, 1⟩ == .totalValue
-- On the anniversary, still within the year.
#guard !card.feeAllowed ⟨2027, 1, 31⟩
-- The next day, more than one year: fee possible (c).
#guard card.feeAllowed ⟨2027, 2, 1⟩
#guard card.scope ⟨2027, 2, 1⟩ == .atPar
-- Early termination of a fixed-term contract: fee possible within the year (b).
#guard fixedTerm.feeAllowed ⟨2026, 7, 15⟩
-- A non-consumer acceptor redeems as agreed.
#guard merchant.scope ⟨2026, 7, 15⟩ == .contractual
-- Art. 11(7): the fee agreed with the shop applies, whatever paragraph 4 says.
#guard merchant.feeAllowed ⟨2026, 7, 15⟩
#guard merchant.payout ⟨2026, 7, 15⟩ (eur 1000) 900 500 false == eur 1000 - 900
-- EUR 100 redeemed more than a year after termination, EUR 5 fee covering costs: EUR 95.
#guard card.payout ⟨2027, 3, 1⟩ (eur 100) 500 500 true == eur 95
-- A EUR 8 fee for EUR 5 of costs is unlawful: EUR 100.
#guard card.payout ⟨2027, 3, 1⟩ (eur 100) 800 500 true == eur 100
-- Within the year no fee may be deducted.
#guard card.payout ⟨2026, 6, 1⟩ (eur 100) 500 500 true == eur 100

/-! ## Interest (Art. 12) -/

#guard !Benefit.permitted .interest
#guard !Benefit.permitted (.other true)
#guard Benefit.permitted (.other false)

/-! ## Qualifying holdings (Art. 3(3)) -/

-- 15 % to 25 %: crosses 20 %.
#guard mustNotify 1500 2500 false false false
-- 21 % to 29 %: no threshold crossed.
#guard !mustNotify 2100 2900 false false false
-- 35 % down to 29 %: falls below 30 %.
#guard mustNotify 3500 2900 false false false
-- 40 % to exactly 50 %: reaches 50 %.
#guard mustNotify 4000 5000 false false false
-- Exactly 20 % to 25 %: the 20 % status does not change, no crossing (assumption).
#guard !mustNotify 2000 2500 false false false
-- 25 % down to exactly 20 %: no crossing; to 19.99 %: falls below.
#guard !mustNotify 2500 2000 false false false
#guard mustNotify 2500 1999 false false false
-- Waived for an institution with other business.
#guard !mustNotify 1500 2500 false false true

/-! ## Issuers, transitional regimes and dates (Arts. 1, 10, 18, 21 to 23) -/

#guard inForce == ⟨2009, 10, 30⟩
#guard directive2000_46Repealed ⟨2011, 4, 30⟩
#guard !directive2000_46Repealed ⟨2011, 4, 29⟩
#guard mayIssue .emi none ⟨2026, 12, 11⟩
#guard mayIssue .registeredArt9 none ⟨2026, 12, 11⟩
#guard !mayIssue .other none ⟨2026, 12, 11⟩
-- A central bank acting as monetary authority is not an electronic money issuer.
#guard !mayIssue (.centralBank true) none ⟨2026, 12, 11⟩
#guard mayIssue (.centralBank false) none ⟨2026, 12, 11⟩
-- An institution active since 2010 under Directive 2000/46 could continue until 30 October 2011.
#guard mayIssue .other (some (.art18_1, ⟨2010, 1, 1⟩)) ⟨2011, 6, 1⟩
#guard !mayIssue .other (some (.art18_1, ⟨2010, 1, 1⟩)) ⟨2011, 11, 1⟩
-- PSD2 transition: active since 2016, may continue until 13 July 2018.
#guard mayIssue .other (some (.art18_4, ⟨2016, 5, 1⟩)) ⟨2018, 7, 13⟩
#guard !mayIssue .other (some (.art18_4, ⟨2016, 5, 1⟩)) ⟨2018, 7, 14⟩
#guard Activity.permitted (.credit false) && !Activity.permitted (.credit true)

end EuLaw.Finance.EMoney.Tests
