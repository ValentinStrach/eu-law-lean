import EuLawLean.Agriculture.CMO.Intervention
import EuLawLean.Agriculture.CMO.MarketingStandards
import EuLawLean.Agriculture.CMO.Contracts
import EuLawLean.Agriculture.CMO.ExceptionalMeasures

/-!
# Tests: Common Market Organisation Regulation (EU) No 1308/2013

Concrete figures checked at build time. Prices in euro cents per tonne, fat in per mille,
alcohol in hundredths of % vol.
-/

namespace EuLaw.Agriculture.CMO.Tests

open EuLaw.Time

/-! ## Public intervention -/

section
open Intervention

-- Reference thresholds (Reg. 1370/2013, Art. 1a(1)).
#guard threshold .cereals == 10131                -- EUR 101.31/t
#guard threshold .butter == 246390                -- EUR 246.39 per 100 kg
#guard threshold .skimmedMilkPowder == 169800     -- EUR 169.80 per 100 kg
#guard threshold .beefCarcassR3 == 222400         -- EUR 2 224/t
#guard threshold (.lampanteOliveOil 2) == 152400  -- EUR 1 524/t
#guard threshold (.lampanteOliveOil 4) == 145060  -- minus 2 x EUR 36.70

-- Prices (Reg. 1370/2013, Art. 2(1)).
#guard fixedPrice .commonWheat == some 10131
#guard fixedPrice .butter == some 221751          -- 90 %: EUR 2 217.51/t
#guard fixedPrice .skimmedMilkPowder == some 169800
#guard fixedPrice .beefVeal == none               -- tender only
#guard tenderPriceLawful .beefVeal 189040         -- 85 %: EUR 1 890.40/t
#guard !tenderPriceLawful .beefVeal 189041
#guard !tenderPriceLawful .butter 221752

-- Periods (Art. 12, as amended by Reg. 2021/2117).
#guard inPeriod .commonWheat ⟨2026, 10, 1⟩
#guard inPeriod .commonWheat ⟨2027, 5, 31⟩
#guard !inPeriod .commonWheat ⟨2027, 6, 1⟩
#guard !inPeriod .commonWheat ⟨2026, 9, 30⟩
#guard inPeriod .butter ⟨2027, 2, 1⟩
#guard inPeriod .skimmedMilkPowder ⟨2027, 9, 30⟩
#guard !inPeriod .butter ⟨2027, 1, 31⟩
#guard !inPeriod .skimmedMilkPowder ⟨2027, 10, 1⟩
#guard inPeriod .maize ⟨2027, 7, 14⟩
#guard periodYear .commonWheat ⟨2027, 3, 1⟩ == 2026

-- Opening (Art. 13(1)).
#guard isOpen .butter ⟨2027, 3, 1⟩ false 0
#guard !isOpen .maize ⟨2027, 3, 1⟩ false 0
#guard isOpen .maize ⟨2027, 3, 1⟩ true 0
#guard beefOpeningCondition 189039
#guard !beefOpeningCondition 189040
#guard !isOpen .beefVeal ⟨2027, 3, 1⟩ true 200000

-- Quantities (Reg. 1370/2013, Art. 3).
#guard fixedPriceLimit .butter 2027 == 50000
#guard fixedPriceLimit .skimmedMilkPowder 2027 == 109000
#guard fixedPriceLimit .skimmedMilkPowder 2016 == 350000
#guard fixedPriceLimit .skimmedMilkPowder 2019 == 0
#guard fixedPriceLimit .commonWheat 2026 == 3000000
-- 100 000 t of SMP already bought at fixed price, 20 000 t offered: 9 000 t at fixed price.
#guard allocate .skimmedMilkPowder 2027 100000 20000 == ⟨9000, 11000⟩
#guard allocate .butter 2027 50000 500 == ⟨0, 500⟩
#guard allocate .barley 2027 0 1000 == ⟨0, 1000⟩

end

/-! ## Spreadable fats, milk names and wine -/

section
open MarketingStandards

def spread (milkOnly : Bool) (share fat : Nat) (water : Nat := 160) : Spread :=
  { exclusivelyMilk := milkOnly, milkFatShare := share, fat := fat, fatExclSalt := fat,
    dryMatter := fat + 10, solidAt20 := true, water := water, nonFatMilkSolids := 15 }

#guard (classify (spread true 1000 820)).map Denomination.name == some "butter"
#guard classify (spread true 1000 820 170) == none            -- water above 16 %
#guard (classify (spread true 1000 610)).map Denomination.name == some "three-quarter fat butter"
#guard (classify (spread true 1000 400)).map Denomination.name == some "half fat butter"
#guard (classify (spread true 1000 700)).map Denomination.name == some "dairy spread X %"
#guard (classify (spread false 0 800)).map Denomination.name == some "margarine"
#guard (classify (spread false 20 620)).map Denomination.name == some "three-quarter-fat margarine"
#guard (classify (spread false 20 621)).map Denomination.name == some "fat spread X %"
#guard (classify (spread false 500 390)).map Denomination.name == some "half-fat blend"
#guard (classify (spread false 500 899)).map Denomination.name == some "blend"
#guard classify (spread false 50 800) == none                 -- milk fat 5 % of fat: no group
#guard classify (spread false 500 900) == none                -- 90 %: concentrated product
#guard classify (spread false 500 99) == none                 -- below 10 %
#guard mayUseLight (spread false 0 600)
#guard !mayUseLight (spread true 1000 820)
#guard mayUseTraditional (spread true 1000 820) true
#guard mayUseVegetable (spread false 0 800) 20
#guard !mayUseVegetable (spread false 0 800) 21

#guard !milkNameLawful "cheese" false false
#guard milkNameLawful "cheese" true false
#guard milkNameLawful "cheese" false true
#guard milkNameLawful "oat drink" false false

-- Wine (Annex VII, Part II).
#guard isWine .a false .none 850 1200
#guard !isWine .other false .none 850 1200
#guard isWine .other true .none 450 1200
#guard !isWine .other false .none 1400 1550
#guard isWine .other false .listedArea 1400 1550
#guard isLiqueurWine 1700 1800 1300
#guard !isLiqueurWine 1700 1700 1300

-- De-alcoholisation terms (Art. 119(1)(a)).
#guard term ⟨2027, 9, 18⟩ 900 40 == some .dealcoholised
#guard term ⟨2027, 9, 19⟩ 900 40 == some (.alcoholFree false)
#guard term ⟨2027, 9, 19⟩ 900 5 == some (.alcoholFree true)   -- "0,0 %"
#guard term ⟨2027, 9, 18⟩ 900 700 == some .partiallyDealcoholised
#guard term ⟨2027, 9, 19⟩ 900 700 == none                     -- the gap
#guard term ⟨2027, 9, 19⟩ 900 630 == some .reducedAlcohol     -- exactly 30 % below
#guard term ⟨2027, 9, 19⟩ 850 600 == none                     -- zone A: limit 5.95 %
#guard !producedByDealcRequired ⟨2027, 9, 18⟩
#guard producedByDealcRequired ⟨2027, 9, 19⟩

end

/-! ## Written contracts -/

section
open Contracts

def wheat (d : Date) : Delivery :=
  { date := d, sector := .other, seller := .farmer, buyer := .processor,
    purchaserSize := .medium, value := 25000, sellerRequests := true }

-- Old rules: no Member State decision, medium-sized purchaser: no contract even on request.
#guard !required {} (wheat ⟨2028, 8, 18⟩)
#guard required {} { wheat ⟨2028, 8, 18⟩ with purchaserSize := .large }
#guard required { compulsory := true } (wheat ⟨2028, 8, 18⟩)
-- New rules: contract required.
#guard required {} { wheat ⟨2028, 8, 19⟩ with sellerRequests := false }
-- Para. 6(b): a national limit of EUR 50 000 is capped at EUR 10 000.
#guard required { valueLimit := some 50000 } { wheat ⟨2028, 9, 1⟩ with sellerRequests := false }
#guard !required { valueLimit := some 50000 }
  { wheat ⟨2028, 9, 1⟩ with value := 9000, sellerRequests := false }
-- Para. 7: the farmer may still require a contract.
#guard required { valueLimit := some 50000 } { wheat ⟨2028, 9, 1⟩ with value := 9000 }
-- Para. 6(c): other sectors, payment within 3 working days for justified reasons.
def paidAfter (n : Nat) : Delivery :=
  { wheat ⟨2028, 9, 1⟩ with
    paymentDelay := some n, delayJustified := true, sellerRequests := false }

#guard !required { exemptImmediatePayment := true } (paidAfter 3)
#guard required { exemptImmediatePayment := true } (paidAfter 4)
-- Para. 5(a): cooperative member, even on request.
#guard !required {}
  { wheat ⟨2028, 9, 1⟩ with toOwnOrganisation := some .cooperative, statutesQualify := true }
-- Milk: collectors are covered by the new Art. 148, not by the new Art. 168.
#guard required {} { wheat ⟨2028, 9, 1⟩ with sector := .milk, buyer := .collector }
#guard !required {} { wheat ⟨2028, 9, 1⟩ with buyer := .collector }
-- Sugar is outside both articles.
#guard !required {} { wheat ⟨2028, 9, 1⟩ with sector := .sugar }
-- Revision clause for a nine-month minimum duration.
#guard revisionClauseRequired .milk 9
#guard !revisionClauseRequired .other 9
#guard revisionClauseRequired .other 13

end

/-! ## Exceptional measures -/

section
open ExceptionalMeasures

#guard art219Available ⟨true, true, true, false, false⟩
#guard !art219Available ⟨true, true, true, true, false⟩
#guard art221Available true false false
#guard !art221Available true false true
#guard art221DurationLawful 12
#guard !art221DurationLawful 13

def withdrawal : Agreement :=
  { parties := [.recognisedPO, .farmer], categories := [.withdrawalOrFreeDistribution],
    severeImbalance := true, undermineInternalMarket := false, strictlyStabilising := true,
    initialMonths := 6, extensionMonths := 6 }

#guard withdrawal.eligible && withdrawal.validityLawful
#guard !{ withdrawal with parties := [.farmer, .other] }.eligible
#guard !{ withdrawal with extensionMonths := 7 }.validityLawful

end

end EuLaw.Agriculture.CMO.Tests
