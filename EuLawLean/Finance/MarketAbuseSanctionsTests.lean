import EuLawLean.Finance.MarketAbuseSanctions

/-!
# Tests for the Criminal Sanctions for Market Abuse Directive module (Directive 2014/57/EU)

Realistic cases: a board member trading ahead of a profit warning, a tippee who only ought to
know, a recommendation passed on to a friend, a market sounding, a journalist, a pump and dump
scheme, benchmark manipulation, the scope of the Directive, attempt and aiding under Art. 6,
national maximum terms under Art. 7, liability of a company under Arts. 8 and 9, jurisdiction
under Art. 10 and the dates.
-/

namespace EuLaw.Finance.MarketAbuseSanctions.Tests

open EuLaw.Time EuLaw.Finance.MarketAbuseSanctions

/-! ## Dates and Member States (Arts. 12 to 15, recitals 29 to 31) -/

-- Published on 12 June 2014, in force on 2 July 2014.
#guard inForce == ⟨2014, 7, 2⟩
-- National measures apply from 3 July 2016, the MAR application date.
#guard !nationalMeasuresApply ⟨2016, 7, 2⟩
#guard nationalMeasuresApply ⟨2016, 7, 3⟩
#guard reportDue == ⟨2018, 7, 4⟩
-- Denmark is not bound; Ireland opted in.
#guard !bound .denmark
#guard bound .ireland
#guard bound .germany

/-! ## Fixtures -/

-- An unpublished profit warning of a listed company.
/-- Test fixture (Art. 2(4) with MAR Art. 7). -/
def profitWarning : MarketAbuse.Information :=
  ⟨.general, true, true, true, false, true, true, false, false⟩
-- The same warning after publication in accordance with MAR Art. 17 (C-229/24).
/-- Test fixture (Art. 2(4) with MAR Art. 7). -/
def publishedWarning : MarketAbuse.Information :=
  ⟨.general, true, true, true, true, true, true, false, false⟩
-- A vague rumour, not precise.
/-- Test fixture (Art. 2(4) with MAR Art. 7(2)). -/
def rumour : MarketAbuse.Information :=
  ⟨.general, false, false, false, false, true, true, false, false⟩

/-- Test fixture (Art. 3(3)(a)): a board member. -/
def boardMember : Insider := ⟨.memberOfBodies, true, true⟩
/-- Test fixture (Art. 3(3), second subparagraph): a tippee who knows. -/
def knowingTippee : Insider := ⟨.other, true, true⟩
/-- Test fixture (Art. 3(3), second subparagraph): a tippee who only ought to know. -/
def carelessTippee : Insider := ⟨.other, false, true⟩
/-- Test fixture (Art. 3(3)(c)): an investment banker. -/
def banker : Insider := ⟨.employment, true, true⟩

/-! ## Insider dealing (Art. 3) -/

/-- Test fixture (Art. 3(2)): the board member sells shares before the warning. -/
def boardSale : Dealing := ⟨boardMember, profitWarning, some .acquireDispose, [], false⟩
#guard boardSale.insiderDealing
#guard boardSale.toMAR.insiderDealing
-- Serious and intentional: must be criminalised; the floor of the maximum term is four years.
#guard mustCriminalise transposition (.deal boardSale) true true true
#guard !mustCriminalise transposition (.deal boardSale) true false true
#guard !mustCriminalise transposition (.deal boardSale) true true false
#guard minMaxImprisonment .principal (Conduct.deal boardSale).limb.offence == some 48

-- Selling after publication is no offence (Art. 2(4), C-229/24).
/-- Test fixture (Art. 3(2)). -/
def saleAfterPublication : Dealing :=
  ⟨boardMember, publishedWarning, some .acquireDispose, [], false⟩
#guard !saleAfterPublication.insiderDealing

-- Trading on a rumour is no insider dealing.
/-- Test fixture (Art. 3(2)). -/
def rumourTrade : Dealing := ⟨boardMember, rumour, some .acquireDispose, [], false⟩
#guard !rumourTrade.insiderDealing

-- Cancelling a sell order placed before the information arrived (Art. 3(4)).
/-- Test fixture (Art. 3(4)). -/
def cancelledOrder : Dealing := ⟨banker, profitWarning, some .cancelAmendOrder, [], false⟩
#guard cancelledOrder.insiderDealing

-- A market maker in the normal course of business (Art. 3(8), MAR Art. 9(2)(a)).
/-- Test fixture (Art. 3(8)). -/
def marketMaking : Dealing :=
  ⟨banker, profitWarning, some .acquireDispose, [.marketMaker true], false⟩
#guard !marketMaking.insiderDealing
-- An illegitimate reason defeats the defence (MAR Art. 9(6)).
/-- Test fixture (Art. 3(8)). -/
def abusiveMarketMaking : Dealing :=
  ⟨banker, profitWarning, some .acquireDispose, [.marketMaker true], true⟩
#guard abusiveMarketMaking.insiderDealing

-- A tippee who only ought to know: MAR infringement, but no criminal offence.
/-- Test fixture (Art. 3(3)). -/
def carelessTrade : Dealing := ⟨carelessTippee, profitWarning, some .acquireDispose, [], false⟩
#guard !carelessTrade.insiderDealing
#guard carelessTrade.toMAR.insiderDealing
/-- Test fixture (Art. 3(3)). -/
def knowingTrade : Dealing := ⟨knowingTippee, profitWarning, some .acquireDispose, [], false⟩
#guard knowingTrade.insiderDealing

-- The board member tells a friend to sell (Art. 3(6)); the friend sells knowing why (Art. 3(7)).
/-- Test fixture (Art. 3(6)). -/
def tip : Recommendation := ⟨boardMember, profitWarning, true⟩
#guard tip.made
#guard (RecommendationUse.mk tip true true).insiderDealing
#guard !(RecommendationUse.mk tip true false).insiderDealing

/-! ## Unlawful disclosure (Art. 4) -/

/-- Test fixture (MAR Art. 11(4)): a sounding meeting all conditions. -/
def goodSounding : MarketAbuse.Sounding := ⟨true, true, true, true, true, true⟩
/-- Test fixture (MAR Art. 11(4)): a sounding without the record. -/
def sloppySounding : MarketAbuse.Sounding := ⟨true, true, true, true, false, false⟩

-- The banker tells a golf partner about the warning.
/-- Test fixture (Art. 4(2)). -/
def golfTalk : Disclosure := ⟨banker, profitWarning, false, none, false, false⟩
#guard golfTalk.unlawful transposition
#guard golfTalk.toMAR.unlawful transposition
#guard minMaxImprisonment .principal (Conduct.disclose golfTalk).limb.offence == some 24
-- The banker informs the issuer's lawyers in the normal exercise of duties.
#guard !(Disclosure.mk banker profitWarning true none false false).unlawful transposition
-- A compliant market sounding; a sounding without the records is not covered by Art. 11(4).
#guard !(Disclosure.mk banker profitWarning false (some goodSounding) false false).unlawful transposition
#guard (Disclosure.mk banker profitWarning false (some sloppySounding) false false).unlawful transposition
-- Bond terms negotiated with qualified investors: covered from 4 December 2024 (MAR Art. 11(1a)).
/-- Test fixture (Art. 4(2) with MAR Art. 11(1a)). -/
def bondTalk : Disclosure := ⟨banker, profitWarning, false, none, true, false⟩
#guard bondTalk.unlawful ⟨2024, 12, 3⟩
#guard !bondTalk.unlawful ⟨2024, 12, 4⟩
-- A journalist protected by the freedom of the press (Art. 4(5)).
#guard !(Disclosure.mk knowingTippee profitWarning false none false true).unlawful transposition
-- Onward disclosure of the tip by the friend, who knows its basis (Art. 4(4)).
#guard (OnwardDisclosure.mk tip true true false).unlawful
#guard !(OnwardDisclosure.mk tip true false false).unlawful

/-! ## Market manipulation (Art. 5) -/

-- Pump and dump: false rumours spread online, shares sold at a profit (Art. 5(2)(c)).
/-- Test fixture (Art. 5(2)(c)). -/
def pumpAndDump : Behaviour := ⟨false, false, false, true, true, false⟩
#guard pumpAndDump.manipulation
#guard (pumpAndDump.toMAR true).infringesArt15
-- The same messages without any advantage: MAR only.
/-- Test fixture (Art. 5(2)(c)). -/
def noProfitRumour : Behaviour := ⟨false, false, false, true, false, false⟩
#guard !noProfitRumour.manipulation
#guard (noProfitRumour.toMAR true).manipulation
-- Spoofing: orders giving false signals, no accepted market practice (Art. 5(2)(a)).
/-- Test fixture (Art. 5(2)(a)). -/
def spoofing : Behaviour := ⟨true, false, false, false, false, false⟩
#guard spoofing.manipulation
-- Liquidity contract under an accepted market practice with legitimate reasons.
#guard !(Behaviour.mk true true false false false false).manipulation
-- Submissions to an interbank rate (Art. 5(2)(d)), by a bank trader (recital 12).
/-- Test fixture (Art. 5(2)(d)). -/
def rateRigging : Behaviour := ⟨false, false, false, false, false, true⟩
#guard rateRigging.manipulation
/-- Test fixture (recital 12). -/
def traderGravity : Gravity := ⟨false, false, false, false, false, false, true, false, false⟩
#guard traderGravity.indicatesSerious .manipulation
#guard !traderGravity.indicatesSerious .insiderDealing
#guard minMaxImprisonment .principal (Conduct.manipulate rateRigging).limb.offence == some 48

/-! ## Scope (Art. 1) -/

/-- Test fixture (Art. 1(2)(a)): a listed share. -/
def listedShare : MarketAbuse.Instrument := ⟨.transferableSecurity, true, false, false, false⟩
#guard inScope .insiderDealing (.instrument listedShare) []
-- A buy-back under MAR Art. 5 is outside the Directive (Art. 1(3)(a)).
#guard !inScope .manipulation (.instrument listedShare) [.buyBack]
-- Benchmarks and spot commodity contracts: only Art. 5 (Art. 1(4)).
#guard inScope .manipulation .benchmark []
#guard !inScope .unlawfulDisclosure .benchmark []
#guard inScope .manipulation (.spotCommodity false true) []
#guard !inScope .manipulation (.spotCommodity true true) []
#guard !inScope .insiderDealing (.spotCommodity false true) []
-- Emission allowance auctions (Art. 1(2), second subparagraph).
#guard inScope .insiderDealing .auctionedProduct []

/-! ## Inciting, aiding and abetting, attempt (Art. 6) -/

#guard punishable .attempt .dealing
#guard punishable .attempt .manipulation
#guard !punishable .attempt .disclosure
#guard !punishable .attempt .recommending
#guard punishable .incitingAidingAbetting .disclosure
#guard !punishable .incitingAidingAbetting .usingRecommendation
-- No figure in Art. 7(2) and (3) for an attempt: any national maximum meets them.
#guard minMaxImprisonment .attempt .insiderDealing == none
#guard compliesArt7 .attempt .insiderDealing 12

/-! ## National penalties (Art. 7) -/

-- Member State A: five years for all three offences.
#guard (NationalPenalties.mk 60 60 60).complies
-- Member State B: four years, four years, two years: exactly the floors.
#guard (NationalPenalties.mk 48 24 48).complies
-- Member State C: three years for insider dealing: too low.
#guard !(NationalPenalties.mk 36 36 48).complies
-- Member State D: one year for unlawful disclosure: too low.
#guard !(NationalPenalties.mk 48 12 48).complies

/-! ## Legal persons (Arts. 8 and 9) -/

/-- Test fixture (Art. 8(1)(b)): the CEO. -/
def ceo : LeadingPosition := ⟨false, true, false⟩
/-- Test fixture: a person without a leading position. -/
def clerk : LeadingPosition := ⟨false, false, false⟩

-- The CEO manipulates the share price for the company's benefit (Art. 8(1)).
#guard (Attribution.mk true true ceo false clerk false).liable
-- A trader under the CEO's authority, made possible by lack of supervision (Art. 8(2)).
#guard (Attribution.mk true true clerk true ceo true).liable
-- The same trader, acting for personal gain only: no liability of the company.
#guard !(Attribution.mk true false clerk true ceo true).liable
-- A trader whose supervisor was a mere clerk: no liability.
#guard !(Attribution.mk true true clerk true clerk true).liable
-- The CEO stays prosecutable (Art. 8(3)).
#guard naturalPersonProsecutable .perpetrator true
-- Fines are mandatory; the other sanctions are optional (Art. 9).
#guard compliesArt9 [.fine, .exclusionFromAid, .judicialSupervision]
#guard !compliesArt9 [.disqualification, .windingUp]
#guard Sanction.fine.mandatory
#guard !Sanction.closure.mandatory

/-! ## Jurisdiction (Art. 10) -/

-- Orders placed from Paris on a Frankfurt venue: in part in each territory.
#guard (Connection.mk true false false false false).mandatory
-- A national acting abroad where the conduct is an offence too.
#guard (Connection.mk false true true false false).mandatory
-- A habitual resident acting abroad: optional, notified to the Commission (Art. 10(2)(a)).
#guard (Connection.mk false false true true false).optional
#guard (Connection.mk false false true true false).informCommission
#guard !(Connection.mk false false true true false).mandatory

end EuLaw.Finance.MarketAbuseSanctions.Tests
