import EuLawLean.Competition.VerticalAgreements

/-!
# Tests for Regulation 2022/720

A producer distributes through independent shops as well as its own retail channel.
Test the market and turnover inputs separately from the agreement and subsequent measures.
-/

namespace EuLaw.Competition.BlockExemptions.Vertical.Tests

open EuLaw.Time

/-! ## Art. 2(3) to (6). Dual distribution and exchanges of information -/

private def producer : Agreement :=
  { supplierShares := [2400], buyerShares := [1900], competitors := true,
    dualDistribution := true, nonReciprocal := true }

#guard producer.exempt
#guard !{ producer with ipPrimaryObject := true }.exempt
#guard !{ producer with ipUnrelatedOrRestricted := true }.exempt
#guard !{ producer with otherBER := true }.exempt

/- A stock report needed to replenish the contract products and an unnecessary report
   of future retail prices are assessed separately. The rest of the agreement survives. -/
#guard producer.dualExchangeCovered ⟨true, true⟩
#guard !producer.dualExchangeCovered ⟨true, false⟩
#guard !producer.dualExchangeCovered ⟨false, true⟩
#guard !producer.dualExchangeCovered ⟨false, false⟩
#guard !{ producer with nonReciprocal := false }.dualExchangeCovered ⟨true, true⟩
#guard !{ producer with hybridPlatform := true }.dualExchangeCovered ⟨true, true⟩
#guard !{ producer with restrictions := [.resalePrice .fixedOrMinimum] }.dualExchangeCovered
  ⟨true, true⟩

/-! ## Arts. 3 and 8. Histories ending with the preceding calendar year -/

private def year (sales : Nat) : MarketYear :=
  { values := some { direct := sales, totalMarket := 10000000 } }

private def atLimit := year 3000000
private def over := year 3000001

#guard atLimit.share .supplier == some 3000
#guard over.share .supplier == some 3001
#guard ({ direct := 20, totalMarket := 0 } : MarketData).basisPoints .buyer == none
#guard ({ direct := 31, totalMarket := 30 } : MarketData).basisPoints .buyer == none

private def fallback : MarketData := { direct := 21, totalMarket := 100 }
#guard ({ reliableEstimate := some fallback } : MarketYear).share .buyer == some 2100
#guard { over with reliableEstimate := some fallback }.share .buyer == some 3001
#guard ({ values := some { direct := 1, totalMarket := 0 },
          reliableEstimate := some fallback } : MarketYear).share .buyer == none

/- A supplier delivers 5 percent of the relevant market to its integrated shops.
   Joint activity of two whole units shared among three owners pushes it over 30 percent. -/
private def deliveries : MarketData :=
  { direct := 2500000, toIntegratedDistributorsForResale := 500000, totalMarket := 10000000 }
#guard { deliveries with joint := [⟨1, 0⟩] }.basisPoints .supplier == none
#guard deliveries.basisPoints .supplier == some 3000
#guard deliveries.basisPoints .buyer == some 2500
#guard { deliveries with joint := [⟨2, 2⟩] }.basisPoints .supplier == some 3001
#guard { deliveries with joint := [⟨400000, 1⟩, ⟨300000, 2⟩] }.basisPoints .supplier == some 3300
#guard marketHistory .buyer [] == none
#guard marketHistory .buyer [atLimit, {}] == none
#guard (producer.withMarketData [atLimit] [atLimit]).map (·.exempt) == some true
#guard (producer.withMarketData [over] [atLimit]).map (·.exempt) == some false
#guard (producer.withMarketData [atLimit] [over]).map (·.exempt) == some false

/- An intermediate shop group must meet both thresholds when buying and reselling. -/
#guard (producer.withMarketData [atLimit] [atLimit] [([atLimit], [over])]).map
  (·.exempt) == some false
#guard (producer.withMarketData [atLimit] [atLimit] [([over], [atLimit])]).map
  (·.exempt) == some false
#guard (producer.withMarketData [atLimit] [atLimit] [([atLimit], [])]).isNone

/- Exceeded in 2023 after qualifying in 2022. The two grace years are 2024 and 2025. -/
#guard (producer.withMarketData [atLimit, over] [atLimit]).map (·.exempt) == some true
#guard (producer.withMarketData [atLimit, over, over] [atLimit]).map (·.exempt) == some true
#guard (producer.withMarketData [atLimit, over, over, over] [atLimit]).map
  (·.exempt) == some false

/-! ## Art. 5. The ordinary term is available on supplier premises too. -/

#guard !(Obligation.nonCompete ⟨some 48, true, 36⟩).excluded
#guard !(Obligation.nonCompete ⟨some 60, true, 59⟩).excluded
#guard (Obligation.nonCompete ⟨some 61, true, 60⟩).excluded
#guard !(Obligation.nonCompete ⟨some 61, true, 61⟩).excluded
#guard (Obligation.nonCompete ⟨some 61, false, 120⟩).excluded
#guard (Obligation.nonCompete ⟨none, true, 120⟩).excluded

/-! ## Art. 9. Retail association, euros and cents -/

private def normalYear : List Receipt :=
  [⟨4000000000, false⟩, ⟨1000000000, false⟩, ⟨2000000000, true⟩]
private def highYear : List Receipt := [⟨5500000000, false⟩]
private def oneCentMore : List Receipt := ⟨1, false⟩ :: highYear

#guard groupTurnover normalYear == 5000000000
#guard turnoverEuros normalYear == 50000000
#guard turnoverEuros [⟨1, false⟩, ⟨99, false⟩] == 1
#guard turnoverEuros oneCentMore == 55000001
#guard (associationFromLedgers true [[normalYear], [normalYear, highYear, highYear]]).map
  (·.ok) == some true
#guard (associationFromLedgers true [[normalYear], [highYear, highYear, highYear]]).map
  (·.ok) == some false
#guard (associationFromLedgers true [[normalYear], [normalYear, oneCentMore]]).map
  (·.ok) == some false
#guard (associationFromLedgers false [[normalYear]]).map (·.ok) == some false
#guard (associationFromLedgers true [[normalYear], []]).isNone
#guard (associationFromLedgers true []).isNone

/- A cent above the tolerated annual turnover prevents the association route even
   when buyer and seller both meet the share ceiling. -/
#guard (associationFromLedgers true [[normalYear], [normalYear, oneCentMore]]).map
  (fun retail => { producer with association := some retail, competitors := false }.exempt)
  == some false

/-! ## Arts. 6 and 7. A power to intervene and the effect of an intervention -/

private def today : Date := ⟨2026, 12, 12⟩
private def decision : Measures :=
  { incompatibleEffects := true, withdrawal := some .commission }

#guard !mayWithdraw false true .commission
#guard mayWithdraw true true .commission
#guard !mayWithdraw true false .commission
#guard !mayWithdraw true true (.national false)
#guard mayWithdraw true true (.national true)
#guard producer.protectedOn today { incompatibleEffects := true }
#guard !producer.protectedOn today decision
#guard producer.protectedOn today { decision with withdrawal := some (.national false) }
#guard !producer.protectedOn today { decision with withdrawal := some (.national true) }

private def regulation : NetworkMeasure :=
  { coverage := 5001, adopted := ⟨2026, 1, 15⟩, appliesFrom := ⟨2026, 7, 15⟩,
    matchesMarketAndRestraint := true }

#guard !{ regulation with coverage := 5000 }.applies today
#guard !{ regulation with appliesFrom := ⟨2026, 7, 14⟩ }.applies today
#guard !{ regulation with matchesMarketAndRestraint := false }.applies today
#guard producer.protectedOn ⟨2026, 7, 14⟩ { network := some regulation }
#guard !producer.protectedOn ⟨2026, 7, 15⟩ { network := some regulation }

/- Art. 5. A post-term ban of two years is excluded. It only leaves a protected
   remainder if the term can be severed. The direct-channel term is then retained. -/
private def tied : Agreement :=
  { producer with obligations := [.postTerm ⟨true, true, true, 24⟩, .narrowParity] }

#guard !tied.protectedOn today {}
#guard tied.protectedOn today {} true
#guard tied.exemptObligations == [.narrowParity]
#guard !tied.dualExchangeCovered ⟨true, true⟩
#guard tied.dualExchangeCovered ⟨true, true⟩ true
#guard !tied.protectedOn today decision true
#guard tied.transitionOnly ⟨2022, 6, 1⟩ true true
#guard !tied.transitionOnly ⟨2022, 6, 1⟩ true true true

/-! ## Arts. 10 and 11. Ordinary and transitional dates -/

/- Test the time window with assumed prior eligibility, without deciding the old regime. -/
private def oldOnly : Agreement := { producer with hybridPlatform := true }
#guard !oldOnly.transitionOnly ⟨2022, 5, 31⟩ true true
#guard oldOnly.transitionOnly ⟨2022, 6, 1⟩ true true
#guard oldOnly.transitionOnly ⟨2023, 5, 31⟩ true true
#guard !oldOnly.transitionOnly ⟨2023, 6, 1⟩ true true
#guard !oldOnly.transitionOnly ⟨2022, 6, 1⟩ false true
#guard !oldOnly.transitionOnly ⟨2022, 6, 1⟩ true false
#guard !producer.transitionOnly ⟨2022, 6, 1⟩ true true
#guard !producer.protectedOn ⟨2022, 5, 31⟩ {}
#guard producer.protectedOn ⟨2022, 6, 1⟩ {}
#guard producer.protectedOn ⟨2034, 5, 31⟩ {}
#guard !producer.protectedOn ⟨2034, 6, 1⟩ {}

end EuLaw.Competition.BlockExemptions.Vertical.Tests
