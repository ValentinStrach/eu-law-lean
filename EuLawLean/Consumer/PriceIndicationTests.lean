import EuLawLean.Consumer.PriceIndication

/-!
# Price Indication Directive 98/6/EC: tests

Realistic shelf labels, advertisements and price reduction announcements run through
`EuLaw.Consumer.PriceIndication`, with the facts of C-476/14, C-543/21, C-62/25 and C-330/23 Aldi
Süd. Where a judgment does not give the full price history, the missing spells are stated as
assumptions of the test.
-/

namespace EuLaw.Consumer.PriceIndicationTests

open EuLaw.Time EuLaw.Consumer.PriceIndication

/-! ## Dates (Arts. 6a, 8(3), 9, 11(1), 12 and 13) -/

#guard entryIntoForce == ⟨1998, 3, 18⟩
#guard reviewReportDeadline == ⟨2003, 3, 18⟩
#guard reexaminationDeadline ⟨2004, 1, 29⟩ == ⟨2007, 1, 29⟩
#guard oldDirectivesApply ⟨2000, 3, 17⟩
#guard !oldDirectivesApply ⟨2000, 3, 18⟩
#guard !applies ⟨2000, 3, 17⟩
#guard applies ⟨2000, 3, 18⟩
#guard !art6aApplies ⟨2022, 5, 27⟩
#guard art6aApplies ⟨2022, 5, 28⟩
#guard art6aApplies ⟨2026, 12, 11⟩

/-! ## Scope (Art. 1, Art. 2(d) and (e)) -/

#guard inScope {}
#guard !inScope { outsideTrade := false }
#guard !inScope { traderForTrade := false }

/-! ## Selling price (Art. 2(a)) -/

-- A bottle of wine: 8.40 net, 19 % VAT 1.60, excise 0.25.
def wine : PriceItems := { net := 840, vat := 160, otherTaxes := 25 }
#guard sellingPrice wine == 1025

-- C-543/21: a crate of 20 bottles of water with a 3.10 deposit; the deposit stays out.
def crate : PriceItems := { net := 420, vat := 29, deposit := 310 }
#guard sellingPrice crate == 449

-- C-476/14: a car at 24 990.00 with 790.00 of transfer costs payable by the buyer.
def car : PriceItems := { net := 2100000, vat := 399000, compulsoryCharges := 79000 }
#guard sellingPrice car == 2578000

-- C-62/25: a 2.95 processing fee charged only on orders below 25.00, clearly indicated, the
-- minimum not making it unavoidable: outside the selling price.
def lawfulFee : ProcessingFee := ⟨295, true, true, true, false⟩
def onlineOrder : PriceItems := { net := 1000, vat := 190, processingFee := some lawfulFee }
#guard sellingPrice onlineOrder == 1190
-- The same fee where the minimum is set so high that it is always paid: included.
def unavoidableFee : ProcessingFee := ⟨295, true, true, true, true⟩
#guard sellingPrice { onlineOrder with processingFee := some unavoidableFee } == 1485
-- A fee that is not indicated clearly: included.
def hiddenFee : ProcessingFee := ⟨295, true, true, false, false⟩
#guard sellingPrice { onlineOrder with processingFee := some hiddenFee } == 1485

/-! ## Unit price (Art. 2(b), Art. 3(1), Art. 4(2)) -/

-- Coffee, 500 g at 6.49: 12.98 per kilogram.
#guard unitPrice 649 ⟨500, 1000⟩ == 1298
-- Cereal, 750 g at 2.99: 3.98 per kilogram (rounded down).
#guard unitPrice 299 ⟨750, 1000⟩ == 398
-- Sugar, 1 kg at 1.19: identical to the selling price.
#guard unitPrice 119 ⟨1000, 1000⟩ == 119
-- Spices sold per 100 g where that unit is customary: 40 g at 1.80 is 4.50 per 100 g.
#guard unitPrice 180 ⟨40, 100⟩ == 450
-- Olives: net 350 g, drained 200 g, both required; the drained weight suffices.
#guard basisAcceptable true .netDrained
#guard !basisAcceptable false .netDrained
#guard unitPrice 249 ⟨200, 1000⟩ == 1245

/-! ## Which prices (Arts. 3, 5 and 6) -/

#guard required {} {} == [.sellingPrice, .unitPrice]
-- Art. 3(1), last sentence: a 1 kg bag.
#guard required { unitPriceIdentical := true } {} == [.sellingPrice]
-- Art. 3(3): loose apples.
#guard required { bulk := true } {} == [.unitPrice]
-- Art. 6: a kiosk under the national small-retail exemption; but not for bulk products.
#guard required {} { art6SmallRetail := true } == [.sellingPrice]
#guard required { bulk := true } { art6SmallRetail := true } == [.unitPrice]
-- Art. 5(1): a national waiver for a gift box; Art. 5(2): a non-food product on the list.
#guard required {} { art5Waiver := true } == [.sellingPrice]
#guard required { nonFood := true } { art5Waiver := true, onNonFoodList := true } ==
  [.sellingPrice, .unitPrice]
-- Art. 3(2): an auction, where the Member State used the option; and where it did not.
#guard required { auctionArtAntiques := true } { exemptAuctionsArt := true } == []
#guard required { auctionArtAntiques := true } {} == [.sellingPrice, .unitPrice]
#guard required { inService := true } { exemptServices := true } == []
-- Art. 3(4): an advertisement mentioning the price must show the unit price; one without a
-- price need not.
#guard required { medium := .advertisement } {} == [.unitPrice]
#guard required { medium := .advertisement, mentionsSellingPrice := false } {} == []
#guard required { medium := .advertisement } { art5Waiver := true } == []

/-! ## Presentation (Art. 4(1)) -/

def label : Display := ⟨true, true, true, 3⟩
#guard art4Compliant none label
#guard !art4Compliant (some 2) label
#guard !art4Compliant none { label with clearlyLegible := false }

/-! ## Prior price (Art. 6a) -/

-- A jacket at 200.00 since 1 January 2026, reduced to 150.00 (-25 %) on 1 March 2026.
def jacket : List PriceSpell := [⟨⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩, 20000⟩]
def jacketSale : Announcement :=
  { day := ⟨2026, 3, 1⟩, indicatedPrior := 20000, reducedPrice := 15000, percentBp := some 2500 }
#guard priorPrice {} {} jacket jacketSale == some 20000
#guard reductionBp 20000 15000 == 2500
#guard compliant {} {} jacket jacketSale
-- Overstating the reduction (-30 %) fails.
#guard !compliant {} {} jacket { jacketSale with percentBp := some 3000 }

/-- Art. 6a(2), Commission Notice 2021/C 526/02, section 2.1: the same retailer sells the
    same jacket for EUR 100 at its station shop and EUR 80 online before a general 25 % sale. -/
private def outletPrices : List PointOfSalePrice :=
  [⟨"station shop", ⟨⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩, 10000⟩⟩,
   ⟨"online shop", ⟨⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩, 8000⟩⟩]

private def shopSale : Announcement := { jacketSale with indicatedPrior := 10000, reducedPrice := 7500 }
private def onlineSale : Announcement := { jacketSale with indicatedPrior := 8000, reducedPrice := 6000 }

#guard compliantAt {} {} outletPrices "station shop" shopSale
#guard compliantAt {} {} outletPrices "online shop" onlineSale
-- Copying the station shop's label to the website overstates the reduction there.
#guard !compliantAt {} {} outletPrices "online shop" shopSale
-- Prices at both existing shops cannot establish a prior price for a new outlet.
#guard !compliantAt {} {} outletPrices "new outlet" onlineSale

-- Price yo-yo: 150.00 in February, raised to 200.00 for 3 days, then "reduced" to 150.00.
def yoyo : List PriceSpell :=
  [⟨⟨2026, 1, 1⟩, ⟨2026, 2, 26⟩, 15000⟩, ⟨⟨2026, 2, 26⟩, ⟨2026, 3, 1⟩, 20000⟩]
#guard priorPrice {} {} yoyo jacketSale == some 15000
#guard !compliant {} {} yoyo jacketSale
-- A Member State choosing 60 days (Art. 6a(2), "not shorter than 30 days") sees the same.
#guard priorPrice { period := 60 } {} yoyo jacketSale == some 15000

-- Art. 6a(4): a product launched 10 days before at 200.00, after a 7-day pre-launch at 180.00;
-- a Member State using a 5-day period for new products.
def launch : List PriceSpell :=
  [⟨⟨2026, 2, 12⟩, ⟨2026, 2, 19⟩, 18000⟩, ⟨⟨2026, 2, 19⟩, ⟨2026, 3, 1⟩, 20000⟩]
def newProduct : Product := { daysOnMarket := 10 }
#guard referencePeriod { newProductPeriod := some 5 } newProduct == 5
#guard priorPrice { newProductPeriod := some 5 } newProduct launch jacketSale == some 20000
#guard priorPrice {} newProduct launch jacketSale == some 18000
#guard ({ newProductPeriod := some 5 } : Art6aOptions).valid
#guard !({ period := 14 } : Art6aOptions).valid
-- Art. 6a(3): strawberries, with a 7-day period for perishable goods.
#guard referencePeriod { perishablePeriod := some 7 } { perishable := true } == 7
#guard referencePeriod { perishablePeriod := some 7 } {} == 30

-- Art. 6a(5): the progressive reduction of the module (10.00, then 9.00, then 8.00).
#guard priorPrice { progressiveRule := true } {} progressiveHistory progressiveStep == some 1000
#guard priorPrice {} {} progressiveHistory progressiveStep == some 900
#guard compliant { progressiveRule := true } {} progressiveHistory progressiveStep
#guard !compliant {} {} progressiveHistory progressiveStep

/-! ## C-330/23 Aldi Süd: brochure of 17 to 22 October 2022 -/

-- Assumption on the history: 1.69 until 30 September 2022, then the "last selling price, lowest
-- price in the last 30 days" stated in the brochure until the start of the offer.
def bananas : List PriceSpell :=
  [⟨⟨2022, 8, 1⟩, ⟨2022, 10, 1⟩, 169⟩, ⟨⟨2022, 10, 1⟩, ⟨2022, 10, 17⟩, 129⟩]
def pineapples : List PriceSpell :=
  [⟨⟨2022, 8, 1⟩, ⟨2022, 10, 1⟩, 169⟩, ⟨⟨2022, 10, 1⟩, ⟨2022, 10, 17⟩, 139⟩]
-- Bananas: 1.69 struck through, 1.29 announced with a percentage (-23 %).
def bananaAd : Announcement :=
  { day := ⟨2022, 10, 17⟩, indicatedPrior := 169, reducedPrice := 129, percentBp := some 2300 }
-- Pineapples: 1.69 struck through, 1.49 as a "price highlight".
def pineappleAd : Announcement := { day := ⟨2022, 10, 17⟩, indicatedPrior := 169, reducedPrice := 149 }
#guard priorPrice {} {} bananas bananaAd == some 129
#guard priorPrice {} {} pineapples pineappleAd == some 139
#guard !compliant {} {} bananas bananaAd
#guard !compliant {} {} pineapples pineappleAd
-- Para. 27: even indicating the right prior price, the reduced price may not equal or exceed it.
#guard !compliant {} {} bananas { bananaAd with indicatedPrior := 129, percentBp := none }
#guard !compliant {} {} pineapples { pineappleAd with indicatedPrior := 139 }
-- A lawful version: bananas at 0.99 against the prior price 1.29 (-23 %).
#guard compliant {} {} bananas { bananaAd with indicatedPrior := 129, reducedPrice := 99 }

/-! ## Penalties (Art. 8) -/

#guard criteria.length == 6
#guard nationalMeasuresAdequate true true true true
#guard !nationalMeasuresAdequate true true false true
#guard moreFavourableAllowed true true

end EuLaw.Consumer.PriceIndicationTests
