import EuLawLean.Tax.Exemptions

/-!
# Tax exemptions for individuals: worked examples

1. A family flying back from New York with shopping, cigarettes and spirits (Directive 2007/74).
2. A driver from Switzerland with a jerrycan and a teenager on board (Directive 2007/74).
3. A birthday parcel from Canada with coffee and cigarettes (Directive 2006/79).
4. A researcher moving from Japan to Germany with furniture and a car (Directive 2009/132).
5. A couple moving from Belgium to Austria with a car (Directive 2009/55).
6. A Dutch resident driving her car in Belgium (Directive 83/182).
-/

namespace EuLaw.Tax.Exemptions.Tests

open EuLaw.Time
open EuLaw.Tax.Exemptions

/-! ## 1. Air travellers (Directive 2007/74) -/

namespace T1
open Travellers

/-- A Member State using the under-15 option at EUR 150 and the lower tobacco limits for non-air
    travellers only. -/
def ms : Options := { under15 := some 15000, lowerTobacco := true, lowerOnlyNonAir := true }

def adult : Traveller := ⟨45, .air⟩
def child : Traveller := ⟨12, .air⟩
def teen : Traveller := ⟨16, .air⟩

/-- A EUR 400 watch and a EUR 25 medicine (medicine does not count, Art. 7(4)). -/
def shopping : List Item := [⟨40000, false, false⟩, ⟨2500, false, true⟩]

-- The adult air traveller: EUR 400 counts, within EUR 430.
#guard allExempt ms adult shopping = true
-- The same shopping by land would exceed EUR 300.
#guard allExempt ms ⟨45, .other⟩ shopping = false
-- A child's threshold is EUR 150: a EUR 200 game console is taxed in full (Art. 7(3)).
#guard threshold ms child = 15000
#guard allExempt ms child [⟨20000, false, false⟩] = false
-- Choosing which items to exempt: EUR 300 + EUR 200 > 430, but either alone fits.
#guard selectionOk ms adult [⟨30000, false, false⟩, ⟨20000, false, false⟩] [true, true] = false
#guard selectionOk ms adult [⟨30000, false, false⟩, ⟨20000, false, false⟩] [true, false] = true
-- Tobacco: 200 cigarettes by air (higher limits kept, Art. 8(2)).
#guard tobaccoExempt ms adult { cigarettes := 200 } = true
-- 200 cigarettes by car: only 40 allowed.
#guard tobaccoExempt ms ⟨45, .other⟩ { cigarettes := 200 } = false
#guard tobaccoExempt ms ⟨45, .other⟩ { cigarettes := 40 } = true
-- Mixed: 100 cigarettes and 125 g of tobacco = 50 % + 50 %.
#guard tobaccoExempt ms adult { cigarettes := 100, tobaccoGrams := 125 } = true
#guard tobaccoExempt ms adult { cigarettes := 100, tobaccoGrams := 126 } = false
-- Alcohol: 0.5 l of whisky and 1 l of port = 50 % + 50 %.
#guard spiritsExempt adult { spirits := 50, intermediateCl := 100 } = true
-- A 16-year-old gets no alcohol or tobacco allowance (Art. 10).
#guard wineExempt teen { stillWine := 75 } = false
#guard beerExempt adult { beer := 1600 } = true
-- De minimis (Art. 14): EUR 9.50 of tax may be waived.
#guard waived { deMinimis := true } 950 = true

end T1

/-! ## 2. Land traveller with fuel (Directive 2007/74 Art. 11) -/

-- 20 litres in a jerrycan: 10 litres taxable.
#guard Travellers.taxablePortableFuel 2000 = 1000
-- National conversion: a change of 4 % may be ignored, 6 % may not (Art. 15(3)).
#guard Travellers.mayKeep 10000 10400 = true
#guard Travellers.mayKeep 10000 10600 = false

/-! ## 3. Gift parcel (Directive 2006/79) -/

namespace T3
open SmallConsignments

def parcel : Consignment := { value := 4000 }

-- EUR 40 parcel from a private person: qualifies.
#guard qualifies parcel = true
-- 500 g of coffee is exempt, 501 g loses the whole coffee exemption (Art. 3).
#guard productExempt {} parcel .coffee 500 [] = true
#guard productExempt {} parcel .coffee 501 [] = false
-- Coffee and coffee extract together: the alternatives exclude each other (assumption).
#guard productExempt {} parcel .coffee 250 [.coffeeExtract] = false
-- Coffee and cigarettes are on different lines.
#guard productExempt {} parcel .cigarettes 50 [.coffee] = true
-- A paid-for parcel is not a gift.
#guard qualifies { parcel with free := false } = false
-- A EUR 46 parcel is not a small consignment.
#guard qualifies { value := 4600 } = false

end T3

/-! ## 4. Moving from Japan to Germany (Directive 2009/132) -/

namespace T4
open FinalImportation

def move : Transfer :=
  { monthsOutside := 36, monthsOwned := 24, established := ⟨2026, 3, 1⟩,
    imported := ⟨2026, 9, 15⟩ }

#guard transferExempt move none = true
-- Wine in the removal: never exempt.
#guard transferExempt move (some .alcohol) = false
-- Imported 1 March 2027: outside the 12 months.
#guard transferExempt { move with imported := ⟨2027, 3, 1⟩ } none = false
-- Shipped before arrival with an undertaking (Art. 9), five months early.
#guard transferExempt { move with imported := ⟨2025, 10, 1⟩, undertaking := true } none = true
-- Selling the car in December 2026 without notice: VAT due (Art. 8).
#guard vatOnEarlyDisposal ⟨2026, 9, 15⟩ ⟨2026, 12, 1⟩ false = true
-- Low-value parcel of EUR 15 in 2020 versus 2026.
#guard negligibleValueExempt ⟨2020, 6, 1⟩ 2200 1500 false false false = true
#guard negligibleValueExempt ⟨2026, 6, 1⟩ 2200 1500 false false false = false
-- Wedding present of EUR 500 where the Member State allows up to EUR 1 000.
#guard presentExempt 100000 50000 = true
#guard presentExempt 0 50000 = false
#guard marriageWindow ⟨2026, 6, 20⟩ ⟨2026, 5, 1⟩ = true
#guard marriageWindow ⟨2026, 6, 20⟩ ⟨2026, 11, 1⟩ = false
-- Fuel: a coach from a third country with 600 l, Art. 85 option used.
#guard exemptFuel true true 600 0 = 200

end T4

/-! ## 5. Moving from Belgium to Austria (Directive 2009/55) -/

namespace T5
open PersonalProperty

def car : Property := { kind := .vehicle, monthsUsed := 8 }

#guard exempt {} .transfer car ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = true
-- A car used only 4 months: Austria may refuse.
#guard exempt {} .transfer { car with monthsUsed := 4 } ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = false
-- Introduced 13 months after the move.
#guard exempt {} .transfer car ⟨2026, 4, 1⟩ ⟨2027, 5, 1⟩ = false
-- Sold after 6 months without justification: breach of Art. 4.
#guard disposalBreach ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ false = true
-- A diplomat's tax-free car (Art. 151 VAT Directive) needs 12 months of use.
#guard requiredUse {} { car with art151 := true } = 12

end T5

/-! ## 6. Temporary importation (Directive 83/182) -/

namespace T6
open TemporaryImportation

def resident : Importer := { residesElsewhere := true }

def d (y m dd : Nat) : Nat := (Date.mk y m dd).toDays

/-- Two stays: 1 January to 1 April and 1 May to 1 July 2026: 5 months in 12. -/
def stays : List (Nat × Nat) := [(d 2026 1 1, d 2026 4 1), (d 2026 5 1, d 2026 7 1)]

#guard exempt .privateVehicle .privateUse resident stays = true
-- Adding a stay from 1 August to 1 October: 7 months within 12.
#guard exempt .privateVehicle .privateUse resident (stays ++ [(d 2026 8 1, d 2026 10 1)]) = false
-- A commercial intermediary may stay 7 months.
#guard exempt .privateVehicle .intermediary resident (stays ++ [(d 2026 8 1, d 2026 10 1)]) = true
-- A van carrying goods is a commercial vehicle.
#guard isCommercial 3 true false = true
-- A cross-border commuter has no time limit.
#guard exempt .privateVehicle .commuter resident [(d 2026 1 1, d 2026 12 31)] = true
-- Security refund deadline.
#guard securityRefundBy ⟨2026, 3, 10⟩ = ⟨2026, 5, 10⟩

end T6

end EuLaw.Tax.Exemptions.Tests
