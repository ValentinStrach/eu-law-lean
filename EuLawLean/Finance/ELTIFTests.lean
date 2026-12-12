import EuLawLean.Finance.ELTIF

/-!
# Tests for the ELTIF module (Regulation (EU) 2015/760, consolidated 10 January 2024)

Realistic cases: authorisation deadlines, qualifying portfolio undertakings (a listed mid-cap,
a fintech, a bank, a third-country company), the 55 % minimum and the 20 % limits for a retail
infrastructure ELTIF, a professional-only private equity ELTIF and a feeder, borrowing, the
ramp-up date, redemptions and matching, disposal notice, retail sales and cancellation.
-/

namespace EuLaw.Finance.ELTIF.Tests

open EuLaw.Time EuLaw.Finance.ELTIF

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Dates and authorisation (Arts. 5 and 38) -/

-- Entry into force on 8 June 2015, application from 9 December 2015.
#guard inForce == ⟨2015, 6, 8⟩
#guard applies == ⟨2015, 12, 9⟩
-- ESAP accessibility (Art. 25a) does not apply yet on 11 December 2026.
#guard !esapApplies ⟨2026, 12, 11⟩
#guard esapApplies ⟨2030, 1, 10⟩
-- Complete application on Monday 2 March 2026: two months end on Saturday 2 May, moved to Monday.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Internally managed EU AIF: three months, Tuesday 2 June 2026.
#guard Date.ofDays (internalDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 6, 2⟩
-- Request received by the AIFM's authority on Monday 1 June 2026: answer by Monday 15 June.
#guard Date.ofDays (aifmAuthorityAnswer [] ⟨2026, 6, 1⟩) == ⟨2026, 6, 15⟩

/-- Test fixture (Art. 6): an externally managed EU AIF with everything approved. -/
def app : Application :=
  ⟨true, true, false, true, false, true, true, false, false⟩

#guard app.grantable
-- Legally prevented from marketing in its home Member State (Art. 6(4)).
#guard !({ app with preventedAtHome := true } : Application).grantable
-- A UCITS or non-EU fund cannot apply (Art. 3(2)).
#guard !({ app with euAif := false } : Application).grantable
-- Manager refused only on a listed ground (Art. 6(3)).
#guard !mayRefuseManager ⟨true, true, true, true⟩
#guard mayRefuseManager ⟨true, true, false, true⟩

/-! ## Qualifying portfolio undertakings (Art. 11) -/

/-- Test fixture (Art. 11): an unlisted German Mittelstand company. -/
def mittelstand : Undertaking := {}
/-- Test fixture (Art. 11(1)(b)): a listed mid-cap with EUR 1.2 billion capitalisation. -/
def midCap : Undertaking := { listed := true, marketCap := mio 1200 }
/-- Test fixture (Art. 11(1)(b)): a listed company with EUR 1.6 billion capitalisation. -/
def largeCap : Undertaking := { listed := true, marketCap := mio 1600 }
/-- Test fixture (Art. 11(1)(a)): a payment institution authorised on 1 June 2022. -/
def fintech : Undertaking := { financial := true, authorised := ⟨2022, 6, 1⟩ }
/-- Test fixture (Art. 11(1)(a)): a bank authorised in 2010. -/
def bank : Undertaking := { financial := true, authorised := ⟨2010, 3, 1⟩ }
/-- Test fixture (Art. 11(2)): a lender financing only real assets, authorised in 2010. -/
def infraLender : Undertaking :=
  { financial := true, authorised := ⟨2010, 3, 1⟩, financesOnlyQualifying := true }
/-- Test fixture (Art. 11(1)(c)): a company in an AML high-risk third country. -/
def highRisk : Undertaking := { thirdCountry := true, amlHighRisk := true }

#guard mittelstand.qualifying ⟨2026, 2, 1⟩
#guard midCap.qualifying ⟨2026, 2, 1⟩
#guard !largeCap.qualifying ⟨2026, 2, 1⟩
-- The fintech qualifies until its fifth anniversary, 1 June 2027.
#guard fintech.qualifying ⟨2026, 2, 1⟩
#guard !fintech.qualifying ⟨2027, 6, 1⟩
#guard !bank.qualifying ⟨2026, 2, 1⟩
#guard infraLender.qualifying ⟨2026, 2, 1⟩
#guard !highRisk.qualifying ⟨2026, 2, 1⟩
#guard ({ thirdCountry := true } : Undertaking).qualifying ⟨2026, 2, 1⟩

/-! ## Eligible assets and activities (Arts. 9 and 10) -/

-- A loan maturing after the end of life (31 December 2034) is not eligible.
#guard (Asset.loan true ⟨2033, 12, 31⟩).eligibleAsset false ⟨2034, 12, 31⟩
#guard !(Asset.loan true ⟨2035, 6, 30⟩).eligibleAsset false ⟨2034, 12, 31⟩
-- A target fund with 15 % in other funds: not eligible, except for a feeder ELTIF.
#guard !(Asset.fundUnits true 1500).eligibleAsset false ⟨2034, 12, 31⟩
#guard (Asset.fundUnits true 1500).eligibleAsset true ⟨2034, 12, 31⟩
-- Green bonds of a qualifying undertaking; STS securitisation of points (vii)/(viii).
#guard (Asset.greenBond true).eligibleAsset false ⟨2034, 12, 31⟩
#guard !(Asset.sts .pointsVII_VIII false).eligibleAsset false ⟨2034, 12, 31⟩
-- Government bonds (Art. 9(1)(b)) are permitted but are not eligible investment assets.
#guard Asset.ucitsAsset.permitted false ⟨2034, 12, 31⟩
#guard !Asset.other.permitted false ⟨2034, 12, 31⟩
-- Securities lending on 8 % of EUR 200 million of assets is allowed, 12 % is not.
#guard activitiesOk (mio 200) { lendingAffected := mio 16 }
#guard !activitiesOk (mio 200) { lendingAffected := mio 24 }
#guard !activitiesOk (mio 200) { commodityExposure := true }

/-! ## Portfolio composition (Art. 13) -/

/-- Test fixture (Art. 13): a retail infrastructure ELTIF, EUR 200 million of capital, exactly
    55 % eligible, the largest undertaking at exactly 20 %. -/
def infra : Portfolio :=
  { capital := mio 200, eligible := mio 110,
    perUndertaking := [mio 40, mio 30, mio 20],
    perRealAsset := [mio 20],
    perBody := [⟨mio 20, false⟩, ⟨mio 50, true⟩],
    sts := mio 10, perCounterparty := [mio 5] }

#guard infra.compliant .retail false
-- 54 % eligible fails, even for a professional-only ELTIF.
#guard !({ infra with eligible := mio 108 } : Portfolio).compliant .professionalOnly false
-- A single undertaking at 20.5 %: retail fails, professional-only passes.
#guard !({ infra with perUndertaking := [mio 41] } : Portfolio).compliant .retail false
#guard ({ infra with perUndertaking := [mio 41] } : Portfolio).compliant .professionalOnly false
-- Government bonds of one issuer above 10 %; covered bonds above 25 %.
#guard !({ infra with perBody := [⟨mio 21, false⟩] } : Portfolio).compliant .retail false
#guard !({ infra with perBody := [⟨mio 51, true⟩] } : Portfolio).compliant .retail false
-- STS securitisations above 20 %, counterparty above 10 %.
#guard !({ infra with sts := mio 41 } : Portfolio).compliant .retail false
#guard !({ infra with perCounterparty := [mio 21] } : Portfolio).compliant .retail false
-- A feeder with 90 % in its master: Art. 13(2)(c) does not apply.
#guard ({ infra with perFund := [mio 180] } : Portfolio).compliant .retail true
#guard !({ infra with perFund := [mio 180] } : Portfolio).compliant .retail false

/-! ## Concentration (Art. 15) -/

#guard unitsConcentrationOk .retail false 3000
#guard !unitsConcentrationOk .retail false 3500
#guard unitsConcentrationOk .retail true 9000
#guard unitsConcentrationOk .professionalOnly false 6000
#guard !liquidConcentrationOk .retail false

/-! ## Borrowing (Art. 16) -/

/-- Test fixture (Art. 16): end of life 31 December 2034. -/
def eol : Date := ⟨2034, 12, 31⟩
/-- Test fixture (Art. 16(1)): a bank loan of EUR 50 million maturing in 2032. -/
def loan50 : Loan := { amount := mio 50, maturity := ⟨2032, 6, 30⟩ }
/-- Test fixture (Art. 16(1)): a bank loan of EUR 60 million maturing in 2032. -/
def loan60 : Loan := { amount := mio 60, maturity := ⟨2032, 6, 30⟩ }
/-- Test fixture (Art. 16(1)): a subscription line of EUR 80 million covered by commitments. -/
def subLine : Loan := { amount := mio 80, coveredByCommitments := true, maturity := ⟨2036, 1, 1⟩ }

-- NAV EUR 100 million: 50 % is the retail maximum, 60 % only for professionals.
#guard borrowingOk .retail (mio 100) eol true [loan50]
#guard !borrowingOk .retail (mio 100) eol true [loan60]
#guard borrowingOk .professionalOnly (mio 100) eol true [loan60]
-- A subscription line fully covered by commitments is not borrowing.
#guard borrowingOk .retail (mio 100) eol true [loan50, subLine]
-- A loan maturing after the end of life fails point (d).
#guard !borrowingOk .professionalOnly (mio 100) eol true [{ loan50 with maturity := ⟨2035, 6, 30⟩ }]
-- Before the date in the rules the cap does not yet apply.
#guard borrowingOk .retail (mio 100) eol false [loan60]
-- Marketing from 1 March 2025: the rules date may be at most 1 March 2028.
#guard borrowingStartValid ⟨2028, 3, 1⟩ ⟨2025, 3, 1⟩
#guard !borrowingStartValid ⟨2028, 3, 2⟩ ⟨2025, 3, 1⟩
-- Capital raising from 1 April 2027 suspends the cap for at most 12 months.
#guard !borrowingCapActive ⟨2026, 1, 1⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 4, 1⟩)
#guard borrowingCapActive ⟨2026, 1, 1⟩ ⟨2028, 4, 1⟩ (some ⟨2027, 4, 1⟩)

/-! ## Ramp-up (Art. 17) -/

-- Authorised 15 March 2024, eight-year life: half the life (15 March 2028) binds.
#guard Date.ofDays (rampUpLimit ⟨2024, 3, 15⟩ ⟨2032, 3, 15⟩) == ⟨2028, 3, 15⟩
-- Fifteen-year life: five years (15 March 2029) bind; with the extension, 15 March 2030.
#guard Date.ofDays (rampUpLimit ⟨2024, 3, 15⟩ ⟨2039, 3, 15⟩) == ⟨2029, 3, 15⟩
#guard Date.ofDays (rampUpLimitExtended ⟨2024, 3, 15⟩ ⟨2039, 3, 15⟩ true) == ⟨2030, 3, 15⟩
#guard rampUpDateValid ⟨2024, 3, 15⟩ ⟨2032, 3, 15⟩ ⟨2028, 1, 1⟩ false
#guard !rampUpDateValid ⟨2024, 3, 15⟩ ⟨2032, 3, 15⟩ ⟨2029, 1, 1⟩ false
-- Art. 13 applies from the rules date, not once disposal for redemption has started.
#guard art13Applies ⟨2028, 1, 1⟩ ⟨2028, 6, 1⟩ false none
#guard !art13Applies ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ false none
#guard !art13Applies ⟨2028, 1, 1⟩ ⟨2035, 6, 1⟩ true none
-- An undertaking listed above the cap since 1 July 2026 counts until 30 June 2029.
#guard stillCounts ⟨2026, 7, 1⟩ ⟨2029, 6, 30⟩
#guard !stillCounts ⟨2026, 7, 1⟩ ⟨2029, 7, 1⟩

/-! ## Redemption and matching (Arts. 18 and 19) -/

/-- Test fixture (Art. 18(2)): minimum holding period to 1 January 2027, redemptions capped at
    20 % of the liquid assets. -/
def policy : RedemptionPolicy := { minHoldingEnd := ⟨2027, 1, 1⟩, capBp := 2000 }

-- Closed-ended: no redemption on the last day of life, possible on the next day.
#guard !mayRedeem eol ⟨2028, 1, 1⟩ ⟨2034, 12, 31⟩ false none
#guard mayRedeem eol ⟨2028, 1, 1⟩ ⟨2035, 1, 1⟩ false none
-- Semi-open: after the holding period but before the ramp-up date, refused; then allowed.
#guard !mayRedeem eol ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ false (some policy)
#guard mayRedeem eol ⟨2028, 1, 1⟩ ⟨2028, 2, 1⟩ false (some policy)
-- Before the end of the holding period: refused, except for a feeder in its master.
#guard !mayRedeem eol ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ false (some policy)
#guard mayRedeem eol ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ true (some policy)
-- Liquid assets EUR 50 million: capacity 10 million; requests of 25 million are cut to 40 %.
#guard redemptionGranted policy (mio 50) (mio 5) (mio 25) == mio 2
#guard redemptionGranted policy (mio 50) (mio 5) (mio 8) == mio 5
-- Repayment in kind needs a written request.
#guard !(Repayment.inKind true false true).allowed
#guard (Repayment.inKind true true true).allowed
-- Matching: 10 million to exit, 4 million to enter; a 2.5 million exit is matched for 1 million.
#guard matchedFor (eur 2500000) (mio 10) (mio 4) == mio 1
#guard ({} : MatchingPolicy).ok
#guard !({ fees := false } : MatchingPolicy).ok

/-! ## Issue, disposal, distribution (Arts. 20 to 22) -/

#guard !issueAllowed 98 100 false
#guard issueAllowed 98 100 true
#guard issueAllowed 101 100 false
-- End of life 31 December 2034: the authority must be informed by 31 December 2033.
#guard disposalNoticeInTime ⟨2033, 12, 31⟩ eol
#guard !disposalNoticeInTime ⟨2034, 1, 2⟩ eol
#guard distributable (mio 12) (mio 5) == mio 7

/-! ## Marketing (Arts. 23, 27, 29 to 31) -/

/-- Test fixture (Art. 23): full set of documents. -/
def docs : Documents := ⟨true, true, true, true⟩

#guard mayMarket .retail true true true false docs
#guard !mayMarket .retail true true true false { docs with kid := false }
#guard mayMarket .professionalOnly true true false false { docs with kid := false }
#guard !mayMarket .professionalOnly true true true false docs
#guard !mayMarket .retail true false true false docs
#guard RetailSetup.ok .retail ⟨true, true, false⟩
#guard !RetailSetup.ok .retail ⟨true, true, true⟩
-- Reuse of EUR 10 million against 10.5 million of collateral.
#guard Reuse.allowed ⟨true, true, true, mio 105 / 10, mio 10, eur 500000⟩
#guard !Reuse.allowed ⟨true, true, true, mio 10, mio 10, 0⟩

/-- Test fixture (Art. 30(1)): an online sale without advice, the ELTIF unsuitable. -/
def online : RetailSale :=
  { suitabilityAssessed := true, statementProvided := true, advice := false, suitable := false }

#guard !online.allowed false false
#guard ({ online with expressConsent := true } : RetailSale).allowed false false
-- Advised and unsuitable: no consent route.
#guard !({ online with advice := true, expressConsent := true } : RetailSale).allowed false false
-- A 12-year ELTIF needs the life alert; matching needs its alert.
#guard longLife ⟨2024, 3, 15⟩ ⟨2036, 3, 15⟩
#guard !longLife ⟨2024, 3, 15⟩ ⟨2034, 3, 15⟩
#guard !({ online with suitable := true } : RetailSale).allowed true false
#guard ({ online with suitable := true, lifeAlert := true } : RetailSale).allowed true false
#guard !({ online with suitable := true } : RetailSale).allowed false true
/-- Test fixture (Art. 30(3)): a portfolio manager of the ELTIF manager, no assessment. -/
def insiderSale : RetailSale :=
  { insider := true, suitabilityAssessed := false, statementProvided := false, advice := false,
    suitable := false }

-- The insider is exempt from paragraphs 1 and 2 (Art. 30(3)).
#guard insiderSale.allowed true true

/-- Test fixture (Reg 1182/71): Christmas 2026. -/
def xmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩]

-- Signed on Wednesday 9 December 2026: cancellation until Wednesday 23 December.
#guard Date.ofDays (cancellationEnd xmas2026 ⟨2026, 12, 9⟩) == ⟨2026, 12, 23⟩
-- Signed on Friday 11 December 2026: the period ends on Christmas Day, moved to Monday 28.
#guard Date.ofDays (cancellationEnd xmas2026 ⟨2026, 12, 11⟩) == ⟨2026, 12, 28⟩
#guard mayCancel xmas2026 ⟨2026, 11, 30⟩ ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩
#guard !mayCancel xmas2026 ⟨2026, 11, 30⟩ ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩
-- Within the subscription period, cancellation is possible whatever the signature date.
#guard mayCancel xmas2026 ⟨2027, 3, 31⟩ ⟨2026, 12, 11⟩ ⟨2027, 2, 1⟩

end EuLaw.Finance.ELTIF.Tests
