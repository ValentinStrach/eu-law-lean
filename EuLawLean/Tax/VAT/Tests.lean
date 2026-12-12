import EuLawLean.Tax.VAT.Rates
import EuLawLean.Tax.VAT.PlaceOfSupply
import EuLawLean.Tax.VAT.SME

/-!
# VAT Directive 2006/112/EC: worked examples

1. An e-book seller established only in France selling e-books (electronically supplied services,
   Art. 58(1)(c) and Annex II point (3)) to consumers in Germany, EUR 8 000 vs EUR 12 000 a year,
   in twelve equal monthly sales and with no other Art. 59c(1)(b) supplies.
2. A consulting service from a Spanish business to an Italian business (Art. 44, Art. 196).
3. A small business in Austria with a turnover of EUR 60 000 (Arts. 284 and 288a, Austrian
   threshold EUR 55 000 with the 10 % tolerance).
-/

namespace EuLaw.Tax.VAT.Tests

open EuLaw.Tax.VAT

/-- The places of supply of a year's successive B2C electronic sales (amounts in euros), with the
    running total of Art. 59c(1)(c) carried from sale to sale. -/
def placesOverYear (s : Supplier) (res : MemberState) : List Nat → List MemberState
  | [] => []
  | a :: rest =>
      placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a ::
        placesOverYear { s with currentYearBefore := s.currentYearBefore + a } res rest

/-- A French e-book seller with the given cross-border total of the preceding year. -/
def ebookSeller (previous : Nat) (opted : Bool := false) : Supplier :=
  { establishedIn := .FR, previousYear := previous, opted := opted }

/-! ## 1. E-books from France to German consumers -/

-- EUR 8 000 a year (previous year also EUR 8 000): every sale is taxed in France (Art. 59c).
#guard placesOverYear (ebookSeller 8000) .DE (List.replicate 12 667) = List.replicate 12 .FR
-- With the Art. 59c(3) option (or OSS registration from 2027): every sale is taxed in Germany.
#guard placesOverYear (ebookSeller 8000 true) .DE (List.replicate 12 667) = List.replicate 12 .DE
-- EUR 12 000 a year, first year (previous year 0): the first ten sales of EUR 1 000 reach exactly
-- EUR 10 000, which does not exceed the threshold; the eleventh exceeds it and is taxed in Germany
-- (Art. 59c(2)), as is every later sale.
#guard placesOverYear (ebookSeller 0) .DE (List.replicate 12 1000) =
  List.replicate 10 .FR ++ List.replicate 2 .DE
-- The following year the previous-year total is EUR 12 000: taxed in Germany from the first euro.
#guard placesOverYear (ebookSeller 12000) .DE (List.replicate 12 1000) = List.replicate 12 .DE
-- A sale to a consumer in France stays French in every case.
#guard placesOverYear (ebookSeller 12000) .FR [1000] = [.FR]
-- Rates: e-books fall under Annex III point (6), which Art. 98(3) opens to electronic supplies; the
-- standard rates are 20 % in France and 19 % in Germany.
#guard electronicServiceReducedAllowed .p6
#guard standardRate2026 .FR = 200 && standardRate2026 .DE = 190
-- The same EUR 10 000 also counts intra-Community distance sales of goods (Art. 33(a)): a French
-- shop sending goods to Germany after EUR 9 500 of earlier cross-border sales.
#guard placeOfDistanceSale { establishedIn := .FR, currentYearBefore := 9500 } .FR .DE 400 = .FR
#guard placeOfDistanceSale { establishedIn := .FR, currentYearBefore := 9500 } .FR .DE 600 = .DE

-- Arts. 32, 33(a), 35, 314(a) and 319: a French dealer bought a used camera from a
-- private owner. The dealer sends it to a German consumer for EUR 400. EUR 12 000 of
-- qualifying ordinary sales in the preceding year already exceeded the EUR 10 000 limit.
private def cameraDealer : Supplier := { establishedIn := .FR, previousYear := 12000 }
#guard placeOfDistanceSale cameraDealer .FR .DE 400 .dealerMargin == .FR
#guard placeOfDistanceSale cameraDealer .FR .DE 400 .normal == .DE
-- The Art. 59c destination option matters to an ordinary sale below the threshold; it
-- cannot move the same camera sale under the dealer margin scheme across the border.
private def optingDealer : Supplier := { establishedIn := .FR, opted := true }
#guard placeOfDistanceSale optingDealer .FR .DE 400 .normal == .DE
#guard placeOfDistanceSale optingDealer .FR .DE 400 .dealerMargin == .FR
-- A dispatch by the dealer from Belgian stock is taxed in Belgium under Art. 35.
#guard placeOfDistanceSale cameraDealer .BE .DE 400 .dealerMargin == .BE
-- The qualifying public-auction regime applies to an antique from a private principal;
-- holding an auction by itself supplies no departure-State exception under ordinary VAT.
#guard placeOfDistanceSale cameraDealer .FR .DE 15000 .publicAuctionMargin == .FR
#guard placeOfDistanceSale cameraDealer .FR .DE 15000 .normal == .DE
-- A Danish dealer actually applies the transitional arrangements to a qualifying used
-- vehicle. The check concerns the resale's place; it does not calculate the taxable amount.
#guard placeOfDistanceSale { establishedIn := .DK } .DK .SE 20000 .transitionalUsedTransport == .DK
-- Exactly EUR 10 000 still qualifies under ordinary VAT; one more euro crosses the threshold.
private def justBelow : Supplier := { establishedIn := .FR, currentYearBefore := 9600 }
#guard placeOfDistanceSale justBelow .FR .DE 400 .normal == .FR
#guard placeOfDistanceSale justBelow .FR .DE 401 .normal == .DE
#guard placeOfDistanceSale justBelow .FR .DE 401 .dealerMargin == .FR

/-! ## 2. B2B consulting from Spain to Italy -/

/-- A Spanish consultancy (its threshold data are irrelevant for B2B services). -/
def spanishConsultant : Supplier := { establishedIn := .ES, previousYear := 2000000 }

-- Art. 44: supplied in Italy; Art. 196: the Italian customer accounts for the VAT.
#guard placeOfService spanishConsultant (.taxable .IT) .general 50000 = .IT
#guard reverseCharge spanishConsultant (.taxable .IT)
-- Had the customer been an Italian consumer, Art. 45 would put the supply in Spain.
#guard placeOfService spanishConsultant (.nonTaxable .IT) .general 50000 = .ES
#guard !reverseCharge spanishConsultant (.taxable .ES)

/-! ## 3. Austrian small business with EUR 60 000 turnover -/

open EuLaw.Tax.VAT.SME in
-- Previous year EUR 50 000: exempt this year, since EUR 60 000 exceeds EUR 55 000 by less than
-- 10 % (ceiling EUR 60 500).
#guard domesticExempt austria [50000] 60000
open EuLaw.Tax.VAT.SME in
-- The next year, having exceeded EUR 55 000, the business is no longer exempt (Art. 288a(1)).
#guard !domesticExempt austria [60000] 0
open EuLaw.Tax.VAT.SME in
-- Under a Member State that ends the exemption at once (Art. 288a(1), fourth subparagraph), the
-- business would lose it on the supply that crosses EUR 55 000.
#guard !domesticExempt { austria with tolerance := .none } [50000] 60000
open EuLaw.Tax.VAT.SME in
-- A German business with EUR 60 000 Union turnover selling EUR 20 000 in Austria may use the
-- Austrian exemption after notification (Art. 284(2)).
#guard crossBorderExempt austria [15000] 20000 55000 60000 true

/-- The worked e-book example as a theorem: twelve monthly sales of EUR 1 000 from a fresh start. -/
theorem ebook_12000 :
    placesOverYear (ebookSeller 0) .DE (List.replicate 12 1000) =
      List.replicate 10 .FR ++ List.replicate 2 .DE := by decide

end EuLaw.Tax.VAT.Tests
