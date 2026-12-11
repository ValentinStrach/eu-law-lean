import EuLawLean.Finance.MarketAbuse

/-!
# Tests for the Market Abuse Regulation module (Regulation (EU) No 596/2014 as amended)

Realistic cases: scope of a share listed on a regulated market and of a CFD, a profit warning as
inside information, a merger negotiation as a protracted process before and after
5 June 2026, a delay of disclosure, a market sounding, a buy-back day, a director's share
purchases across the EUR 20 000 threshold, the closed period before annual results, and fines.
-/

namespace EuLaw.Finance.MarketAbuse.Tests

open EuLaw.Time EuLaw.Finance.MarketAbuse

/-! ## Dates -/

#guard inForce == ⟨2014, 7, 2⟩
#guard applies ⟨2026, 12, 11⟩
#guard !applies ⟨2016, 7, 2⟩
#guard listingActInForce == ⟨2024, 12, 4⟩
#guard !listingActApplies ⟨2024, 12, 3⟩
#guard listingActApplies ⟨2024, 12, 4⟩
#guard !newArt17 ⟨2026, 6, 4⟩
#guard newArt17 ⟨2026, 6, 5⟩
#guard newArt17 ⟨2026, 12, 11⟩

/-! ## Scope (Art. 2) -/

def listedShare : Instrument := ⟨.transferableSecurity, true, false, false, false⟩
def otcCfd : Instrument := ⟨.cfd, false, false, false, true⟩
def unlistedBond : Instrument := ⟨.transferableSecurity, false, false, false, false⟩

#guard listedShare.inScope
#guard otcCfd.inScope
#guard !unlistedBond.inScope
-- A gas spot contract that affects a listed future: only manipulation is covered.
#guard covers .manipulation (.spotCommodity false true)
#guard !covers .insiderDealing (.spotCommodity false true)
-- A wholesale energy product (REMIT) is outside Art. 2(2)(a).
#guard !covers .manipulation (.spotCommodity true true)
#guard covers .manipulation .benchmark

/-! ## Inside information (Art. 7) -/

-- A profit warning not yet published.
def profitWarning : Information := ⟨.general, true, true, false, false, true, true, false, false⟩
#guard profitWarning.isInside
#guard !({ profitWarning with madePublic := true } : Information).isInside
#guard !({ profitWarning with reasonableInvestorWouldUse := false } : Information).isInside
-- Rumour without a realistic prospect (Geltl): not precise.
#guard !({ profitWarning with existsOrRealisticProspect := false } : Information).isInside
-- Direction of the price effect unknown (Lafonta): still inside information.
#guard ({ profitWarning with directionInferable := false } : Information).isInside
-- Commodity derivative information not expected to be disclosed on the market.
#guard !({ profitWarning with kind := .commodity } : Information).isInside
#guard ({ profitWarning with kind := .commodity, disclosureExpected := true } : Information).isInside
-- Physical operations of a small emitter: deemed not significant.
#guard !({ profitWarning with kind := .emission, smallEmitterPhysical := true } : Information).isInside

/-! ## Protracted process and disclosure (Arts. 7(2), 7(3), 17) -/

-- Merger negotiations: signing of heads of terms (intermediate step) and the final agreement.
def headsOfTerms : Step := ⟨profitWarning, false⟩
def mergerSigned : Step := ⟨profitWarning, true⟩

-- Before 5 June 2026 the intermediate step had to be disclosed (or delayed under Art. 17(4)).
#guard mustDisclose ⟨2026, 3, 1⟩ headsOfTerms true false
-- From 5 June 2026 only the final event, unless confidentiality is lost.
#guard !mustDisclose ⟨2026, 12, 11⟩ headsOfTerms true false
#guard mustDisclose ⟨2026, 12, 11⟩ headsOfTerms true true
#guard mustDisclose ⟨2026, 12, 11⟩ mergerSigned true false
-- Information not directly concerning the issuer: no Art. 17 duty.
#guard !mustDisclose ⟨2026, 12, 11⟩ mergerSigned false false

-- Delay of disclosure of a pending acquisition.
def delay : DelayFacts := ⟨true, true, true, true⟩
#guard canDelay ⟨2026, 12, 11⟩ delay
#guard !canDelay ⟨2026, 12, 11⟩ { delay with notInContrast := false }
#guard canDelay ⟨2026, 1, 15⟩ { delay with notInContrast := false }
#guard !canDelay ⟨2026, 1, 15⟩ { delay with notMisleading := false }
#guard !canDelay ⟨2026, 12, 11⟩ { delay with confidentialityEnsured := false }
#guard explanationOnlyOnRequest true false
#guard !explanationOnlyOnRequest false false
-- A bank seeking emergency liquidity assistance, with the authority's consent.
#guard ({ stabilityRisk := true, publicInterest := true, confidentialityEnsured := true,
          authorityConsent := true } : StabilityDelay).allowed
#guard !({ stabilityRisk := true, publicInterest := true, confidentialityEnsured := true,
           authorityConsent := false } : StabilityDelay).allowed
#guard websiteUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩

/-! ## Insider dealing and disclosure (Arts. 8 to 11, 14) -/

def cfo : Insider := ⟨.employment, false⟩
def taxiDriver (knows : Bool) : Insider := ⟨.other, knows⟩
def cfoSale : Dealing := ⟨cfo, profitWarning, true, [], false⟩
#guard cfoSale.insiderDealing
-- A secondary insider is caught only if he knows or ought to know.
#guard !({ cfoSale with person := taxiDriver false } : Dealing).insiderDealing
#guard ({ cfoSale with person := taxiDriver true } : Dealing).insiderDealing
-- Art. 9(3): sale under a plan agreed before possession, in good faith.
#guard !({ cfoSale with legitimate := [.priorObligation true true] } : Dealing).insiderDealing
-- Art. 9(4): stake-building is not covered by the takeover defence.
#guard ({ cfoSale with legitimate := [.takeover true true] } : Dealing).insiderDealing
-- Art. 9(6): illegitimate reason.
#guard ({ cfoSale with legitimate := [.marketMaker true], illegitimateReason := true } : Dealing).insiderDealing
#guard (Conduct.recommend cfoSale).infringesArt14 ⟨2026, 12, 11⟩

-- A bank sounding investors before a placing.
def fullSounding : Sounding := ⟨true, true, true, true, true, true⟩
def tip : Disclosure := ⟨cfo, profitWarning, false, none, false⟩
#guard tip.unlawful ⟨2026, 12, 11⟩
#guard !({ tip with sounding := some fullSounding } : Disclosure).unlawful ⟨2026, 12, 11⟩
#guard ({ tip with sounding := some { fullSounding with consent := false } } : Disclosure).unlawful ⟨2026, 12, 11⟩
-- Art. 11(1a): bond terms negotiated with qualified investors, from 4 December 2024.
#guard !({ tip with qualifiedInvestorBond := true } : Disclosure).unlawful ⟨2026, 12, 11⟩
#guard ({ tip with qualifiedInvestorBond := true } : Disclosure).unlawful ⟨2024, 6, 1⟩
#guard soundingRecordsUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩

/-! ## Manipulation and safe harbour (Arts. 5, 12, 15) -/

def spoofing : Behaviour := ⟨true, false, false, false, false, false⟩
#guard spoofing.infringesArt15
#guard !({ spoofing with legitimateAndAcceptedPractice := true } : Behaviour).infringesArt15
#guard !({ spoofing with art5SafeHarbour := true } : Behaviour).infringesArt15

-- Buy-back day: average daily volume 400 000 shares, so at most 100 000 shares.
def buyBack : BuyBackDay := ⟨.reduceCapital, true, true, 100000, 400000, 5020, 5000, 5020⟩
#guard buyBack.safeHarbour
#guard !({ buyBack with purchased := 100001 } : BuyBackDay).safeHarbour
#guard !({ buyBack with price := 5030 } : BuyBackDay).safeHarbour
#guard !({ buyBack with purpose := .other } : BuyBackDay).safeHarbour
-- Stabilisation executed on Thursday 10 December 2026: report by Monday 21 December.
#guard Date.ofDays (stabilisationReportDue [] ⟨2026, 12, 10⟩) == ⟨2026, 12, 21⟩

/-! ## Insider lists (Art. 18) -/

#guard insiderListUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩
#guard mustList false false false
#guard !mustList true false false
#guard mustList true true false

/-! ## Managers' transactions (Art. 19) -/

#guard threshold ⟨2024, 6, 1⟩ none == eur 5000
#guard threshold ⟨2024, 6, 1⟩ (some (eur 20000)) == eur 20000
#guard threshold ⟨2024, 6, 1⟩ (some (eur 50000)) == eur 5000
#guard threshold ⟨2026, 12, 11⟩ none == eur 20000
#guard threshold ⟨2026, 12, 11⟩ (some (eur 50000)) == eur 50000
#guard threshold ⟨2026, 12, 11⟩ (some (eur 10000)) == eur 10000
#guard threshold ⟨2026, 12, 11⟩ (some (eur 30000)) == eur 20000

-- A director buys EUR 8 000 in March, sells EUR 7 000 in June and buys EUR 6 000 in December
-- 2026: gross total EUR 21 000, so the December purchase is notifiable; no netting.
def directorTxs : List Tx := [⟨⟨2026, 3, 10⟩, eur 8000⟩, ⟨⟨2026, 6, 15⟩, eur 7000⟩]
#guard notifiable (threshold ⟨2026, 12, 11⟩ none) directorTxs ⟨⟨2026, 12, 11⟩, eur 6000⟩
#guard !notifiable (threshold ⟨2026, 12, 11⟩ none) directorTxs ⟨⟨2026, 12, 11⟩, eur 4000⟩
-- A competent authority that raised the threshold to EUR 50 000: not notifiable.
#guard !notifiable (threshold ⟨2026, 12, 11⟩ (some (eur 50000))) directorTxs ⟨⟨2026, 12, 11⟩, eur 6000⟩
-- New calendar year: the total restarts.
#guard !notifiable (eur 20000) (directorTxs ++ [⟨⟨2026, 12, 11⟩, eur 6000⟩]) ⟨⟨2027, 1, 5⟩, eur 6000⟩

-- Exposure exemption (Art. 19(1a)).
#guard linkedExempt 1500 false
#guard !linkedExempt 2500 false
#guard linkedExempt 2500 true

-- Transaction on Friday 11 December 2026: notify by Wednesday 16 December; published by the
-- issuer two business days after receipt on that day: Friday 18 December.
#guard Date.ofDays (notificationDue [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 16⟩
#guard Date.ofDays (publicationDue [] ⟨2026, 12, 16⟩) == ⟨2026, 12, 18⟩
-- Christmas holidays push the deadline: transaction on Tuesday 22 December 2026.
def xmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (notificationDue xmas2026 ⟨2026, 12, 22⟩) == ⟨2026, 12, 28⟩

-- Closed period before annual results announced on 26 February 2027.
def results : Date := ⟨2027, 2, 26⟩
#guard inClosedPeriod results ⟨2027, 2, 25⟩
#guard inClosedPeriod results ⟨2027, 1, 27⟩
#guard !inClosedPeriod results ⟨2027, 1, 26⟩
#guard !inClosedPeriod results ⟨2027, 2, 26⟩
#guard !mayTrade ⟨2027, 2, 10⟩ results true .none
#guard mayTrade ⟨2027, 2, 10⟩ results false .none
#guard mayTrade ⟨2027, 2, 10⟩ results true (.exceptional true)
#guard !mayTrade ⟨2027, 2, 10⟩ results true (.exceptional false)
#guard mayTrade ⟨2027, 2, 10⟩ results true .passive
#guard !mayTrade ⟨2024, 2, 10⟩ ⟨2024, 2, 26⟩ true .passive
#guard mayTrade ⟨2027, 1, 10⟩ results true .none

/-! ## Fines (Art. 30) -/

#guard naturalMax .art14_15 == eur 5000000
#guard naturalMax .art17 == eur 1000000
#guard naturalMax .art18_19 == eur 500000
-- A listed group with EUR 2 billion turnover: 15 % = EUR 300 million.
def bigGroup : LegalFacts := ⟨eur 2000000000, false, false⟩
#guard legalMax ⟨2026, 12, 11⟩ .art14_15 bigGroup == eur 300000000
#guard legalMax ⟨2026, 12, 11⟩ .art17 bigGroup == eur 40000000
#guard legalMax ⟨2026, 12, 11⟩ .art18_19 bigGroup == eur 16000000
-- Before the amendment, Arts. 18 and 19 carried a flat EUR 1 000 000.
#guard legalMax ⟨2026, 1, 1⟩ .art18_19 bigGroup == eur 1000000
-- A small issuer (EUR 20 million turnover): Art. 17 fallback of EUR 2 500 000, SME EUR 1 000 000.
def smallIssuer : LegalFacts := ⟨eur 20000000, true, false⟩
#guard legalMax ⟨2026, 12, 11⟩ .art17 smallIssuer == eur 2500000
#guard legalMax ⟨2026, 12, 11⟩ .art17 { smallIssuer with smeAlternative := true } == eur 1000000
#guard legalMax ⟨2026, 12, 11⟩ .art17 { smallIssuer with disproportionatelyLow := false } == eur 400000
#guard legalMax ⟨2026, 12, 11⟩ .art14_15 smallIssuer == eur 15000000
-- Three times a profit of EUR 4 000 000 exceeds the EUR 5 000 000 floor.
#guard requiredMaximum (naturalMax .art14_15) (eur 4000000) == eur 12000000

end EuLaw.Finance.MarketAbuse.Tests
