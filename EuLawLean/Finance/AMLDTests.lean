import EuLawLean.Finance.AMLD

/-!
# Tests for the AMLD4 module (Directive (EU) 2015/849 as amended)

Realistic cases: status and dates, obliged entities, CDD triggers with linked operations,
electronic money, beneficial ownership, PEPs, enhanced due diligence, register access, retention
periods and sanctions.
-/

namespace EuLaw.Finance.AMLD.Tests

open EuLaw.Time EuLaw.Finance.AMLD

/-! ## Status -/

#guard inForce ⟨2026, 12, 10⟩
#guard !inForce ⟨2015, 6, 24⟩
#guard !inForce ⟨2027, 7, 10⟩
#guard regime ⟨2026, 12, 10⟩ false == .amld4
#guard regime ⟨2027, 7, 10⟩ false == .amlr
#guard regime ⟨2010, 1, 1⟩ false == .predecessor
#guard regime ⟨2026, 12, 10⟩ true == .noneApplicable
#guard amld6Transposition 74 == ⟨2025, 7, 10⟩
#guard amld6Transposition 12 == ⟨2026, 7, 10⟩
#guard amld6Transposition 18 == ⟨2029, 7, 10⟩
#guard amld6Transposition 40 == ⟨2027, 7, 10⟩

/-! ## Obliged entities -/

-- A jeweller paid EUR 12 000 in cash is an obliged entity; paid EUR 12 000 by card, it is not
-- (cash 0).
#guard isObliged ⟨2026, 12, 10⟩ (.goodsTrader 12000)
#guard !isObliged ⟨2026, 12, 10⟩ (.goodsTrader 0)
-- Letting agent, monthly rent EUR 12 000: obliged since AMLD5, not before 10 January 2020.
#guard isObliged ⟨2026, 12, 10⟩ (.estateAgentLetting 12000)
#guard !isObliged ⟨2019, 6, 1⟩ (.estateAgentLetting 12000)
#guard !isObliged ⟨2026, 12, 10⟩ (.estateAgentLetting 2500)
-- An auction house selling a painting for EUR 50 000.
#guard isObliged ⟨2026, 12, 10⟩ (.artTrader 50000)
-- Crypto: virtual currency exchanges 2020 to 2024, crypto-asset service providers from
-- 30 December 2024.
#guard isObliged ⟨2022, 1, 1⟩ .virtualCurrencyProvider
#guard !isObliged ⟨2025, 1, 1⟩ .virtualCurrencyProvider
#guard isObliged ⟨2025, 1, 1⟩ .cryptoAssetServiceProvider
#guard !isObliged ⟨2024, 12, 29⟩ .cryptoAssetServiceProvider
-- A lawyer only drafting a will is not obliged; acting in a real estate sale, it is.
#guard !isObliged ⟨2026, 12, 10⟩ (.legalProfessional false)
#guard isObliged ⟨2026, 12, 10⟩ (.legalProfessional true)
#guard !isObliged ⟨2026, 12, 10⟩ .football
#guard !gamblingExemptionPossible true true
#guard gamblingExemptionPossible false true

/-- A hotel exchanging currency for its guests: EUR 40 000 out of EUR 2 000 000 turnover (2 %),
    national cap EUR 50 000 and EUR 500 per transaction. -/
def hotelExchange : AncillaryActivity :=
  ⟨40000, 2000000, 50000, 500, true, false, true, false⟩

#guard ancillaryExemptionPermitted hotelExchange
-- At 6 % of turnover, the exemption is not available.
/-- The same hotel with EUR 120 000 of exchange business (6 %). -/
def bigHotelExchange : AncillaryActivity :=
  { hotelExchange with financialTurnover := 120000, nationalTurnoverCap := 200000 }

#guard !ancillaryExemptionPermitted bigHotelExchange
-- A per-transaction maximum of EUR 1 500 exceeds the EUR 1 000 ceiling.
#guard !ancillaryExemptionPermitted { hotelExchange with maxPerTransaction := 1500 }
#guard !ancillaryExemptionPermitted { hotelExchange with moneyRemittance := true }

/-! ## CDD triggers (Art. 11) -/

-- Three linked cash deposits of EUR 6 000 at a bureau de change: EUR 18 000 in total.
#guard cddRequired { occasional := some (.general [6000, 6000, 6000]) }
#guard !cddRequired { occasional := some (.general [6000, 6000]) }
-- Smurfing below every threshold is still caught when there is suspicion.
#guard cddRequired { occasional := some (.general [900, 900]), suspicion := true }
-- A wire transfer of EUR 1 200 by a money remitter.
#guard cddRequired { occasional := some (.transferOfFunds 1200) }
#guard !cddRequired { occasional := some (.transferOfFunds 1000) }
-- A casino customer collects winnings of EUR 1 500 and EUR 800 in one evening (linked).
#guard cddRequired { occasional := some (.gambling [1500, 800]) }
-- A car dealer paid EUR 9 500 in cash.
#guard !cddRequired { occasional := some (.goodsCash [9500]) }
#guard cddRequired { newRelationship := true }
#guard cddRequired { doubtsOnIdentification := true }
-- Under the AMLR, the EUR 12 000 occasional transaction triggers CDD.
#guard amlrTriggers (.general [12000])
#guard !occasionalTriggers (.general [12000])
#guard amlrCashPaymentAllowed 10000 none
#guard !amlrCashPaymentAllowed 10001 none
-- France keeps a EUR 1 000 limit for residents (Art. 80(3)).
#guard !amlrCashPaymentAllowed 1500 (some 1000)

/-! ## Electronic money (Art. 12) -/

/-- A non-reloadable gift card holding EUR 100, usable only for purchases. -/
def giftCard : EMoneyProduct := ⟨false, 0, false, 100, true, false, true⟩

#guard eMoneyDerogation true giftCard (.purchase 40) false
#guard eMoneyDerogation true giftCard (.remotePayment 50) false
#guard !eMoneyDerogation true giftCard (.remotePayment 60) false
#guard !eMoneyDerogation true giftCard (.cashRedemption 80) false
#guard !eMoneyDerogation false giftCard (.purchase 40) false
#guard !eMoneyDerogation true giftCard (.purchase 40) true
-- The pre-AMLD5 amount of EUR 250 is no longer allowed.
#guard !eMoneyDerogation true { giftCard with maxStored := 250 } (.purchase 40) false
-- Reloadable card with a monthly limit of EUR 150, domestic only.
/-- A reloadable card with a monthly limit of EUR 150, usable only domestically. -/
def reloadableCard : EMoneyProduct :=
  { giftCard with reloadable := true, monthlyLimit := 150, domesticOnly := true }

#guard eMoneyDerogation true reloadableCard (.purchase 40) false
#guard !eMoneyDerogation true { reloadableCard with domesticOnly := false } (.purchase 40) false
#guard !acceptThirdCountryPrepaid ⟨2026, 12, 10⟩ false false
#guard acceptThirdCountryPrepaid ⟨2026, 12, 10⟩ true false
#guard !acceptThirdCountryPrepaid ⟨2026, 12, 10⟩ true true

/-! ## Beneficial ownership (Art. 3(6)) -/

-- 26 shares out of 100: beneficial owner; 25 out of 100: not.
#guard indicatesOwnership 26 100
#guard !indicatesOwnership 25 100
-- A national 10 % threshold catches the 25 % holder.
#guard indicatesOwnershipNational 10 25 100

/-- Alice (1) holds 15 directly and 15 through a company she controls; Bob (2) holds 20;
    Carol (3) holds 50. -/
def holdings : List Holding := [⟨1, 15⟩, ⟨1, 15⟩, ⟨2, 20⟩, ⟨3, 50⟩]

#guard holdingOf holdings 1 == 30
#guard identifyBO holdings 100 [1, 2, 3] [] false false == .owners [1, 3]
-- Dispersed shareholding (four holders of 25 %): the senior managing official.
#guard identifyBO [⟨1, 25⟩, ⟨2, 25⟩, ⟨3, 25⟩, ⟨4, 25⟩] 100 [1, 2, 3, 4] [] false false ==
  .seniorManagingOfficials
-- Control through other means (a veto right) makes person 5 a beneficial owner.
#guard identifyBO [⟨1, 25⟩, ⟨2, 25⟩, ⟨3, 25⟩, ⟨4, 25⟩] 100 [1, 2, 3, 4] [5] false false ==
  .owners [5]
-- Doubt about the persons identified: senior managing officials.
#guard identifyBO holdings 100 [1, 2, 3] [] false true == .seniorManagingOfficials
#guard identifyBO holdings 100 [1, 2, 3] [] true false == .owners []
#guard trustBO .protector
#guard !trustBO .other

/-! ## Politically exposed persons -/

#guard isProminent .deputyOrAssistantMinister
#guard !isProminent .middleRankingOfficial
#guard pepMeasuresApply .spouseOfChild
#guard !pepMeasuresApply .sibling
-- A minister leaving office on 31 March 2026: measures until at least 31 March 2027.
#guard pepMinimumEnd ⟨2026, 3, 31⟩ == ⟨2027, 3, 31⟩
#guard formerPepMeasures ⟨2026, 3, 31⟩ ⟨2026, 12, 10⟩ false
#guard !formerPepMeasures ⟨2025, 3, 31⟩ ⟨2026, 12, 10⟩ false
#guard formerPepMeasures ⟨2025, 3, 31⟩ ⟨2026, 12, 10⟩ true

/-! ## Enhanced due diligence -/

#guard eddRequired { highRiskThirdCountry := true }
#guard eddRequired { thirdCountryCorrespondent := true }
#guard !eddRequired {}
#guard !correspondentAllowed true false
#guard !correspondentAllowed false true
#guard correspondentAllowed false false
#guard !relianceAllowed true false true
#guard relianceAllowed true true true
#guard relianceAllowed false false false
#guard hrtcAdoptionDeadline ⟨2025, 6, 13⟩ == ⟨2025, 7, 13⟩
#guard objectionPeriodEnd ⟨2025, 6, 10⟩ true == ⟨2025, 8, 10⟩
#guard timingAllowed true true false .duringEstablishment
#guard !timingAllowed true false false .duringEstablishment
#guard onCddFailure false == ⟨true, true, true⟩
#guard onCddFailure true == ⟨false, false, false⟩

/-! ## Register access -/

#guard mayAccess false .legitimateInterest
#guard !mayAccess true .legitimateInterest
#guard mayAccess true (.obligedEntity true true)
#guard !mayAccess true (.obligedEntity true false)
#guard !mayAccess false (.obligedEntity false true)
#guard !mayAccess false .generalPublic
#guard minimumLegitimateInterestData .monthAndYearOfBirth
#guard !minimumLegitimateInterestData .fullDateOfBirth

/-! ## Retention periods -/

-- Relationship ended on 15 March 2021: records kept until 15 March 2026, or 2031 at most.
#guard retentionEnd ⟨2021, 3, 15⟩ 0 == ⟨2026, 3, 15⟩
#guard retentionEnd ⟨2021, 3, 15⟩ 5 == ⟨2031, 3, 15⟩
#guard retentionEnd ⟨2021, 3, 15⟩ 8 == ⟨2031, 3, 15⟩
#guard pendingProceedingsEnd true == ⟨2025, 6, 25⟩
#guard registerRetentionValid 5
#guard !registerRetentionValid 12
#guard publicationEnd ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩

/-! ## Sanctions -/

-- A bank with EUR 800 million turnover: the national maximum must reach EUR 80 million.
#guard minimumMaximum (.creditOrFinancialLegal 800000000) none == 80000000
-- A small payment institution with EUR 20 million turnover: EUR 5 million.
#guard minimumMaximum (.creditOrFinancialLegal 20000000) none == 5000000
-- An estate agent who earned EUR 1 500 000 from the breach: EUR 3 000 000.
#guard minimumMaximum .other (some 1500000) == 3000000
#guard minimumMaximum .other none == 1000000
#guard minimumMaximum .creditOrFinancialNatural (some 100000) == 5000000
-- A national maximum of EUR 5 million for banks is too low for a large bank.
#guard !nationalMaxCompliant 5000000 (.creditOrFinancialLegal 800000000) none
#guard nationalMaxCompliant 100000000 (.creditOrFinancialLegal 800000000) none
#guard art59Applies ⟨18, false, true, false⟩
#guard art59Applies ⟨33, true, false, false⟩
#guard !art59Applies ⟨30, true, false, false⟩

end EuLaw.Finance.AMLD.Tests
