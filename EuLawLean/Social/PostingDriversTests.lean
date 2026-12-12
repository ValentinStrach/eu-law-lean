import EuLawLean.Social.PostingDrivers

/-! # Directive (EU) 2020/1057, Art. 1(2) to (8), Arts. 9 and 10 -/

namespace EuLaw.Social.PostingDrivers

open EuLaw.Time
open EuLaw.Social.PostingOfWorkers (Situation)

#guard entryIntoForce == ⟨2020, 8, 1⟩
#guard application == ⟨2022, 2, 2⟩
#guard !additionalAvailable ⟨2022, 2, 1⟩ true
#guard additionalAvailable ⟨2022, 2, 2⟩ false
#guard additionalAvailable ⟨2023, 8, 20⟩ false
#guard !additionalAvailable ⟨2023, 8, 21⟩ false
#guard additionalAvailable ⟨2023, 8, 21⟩ true

private def haul : Leg := ⟨.state .LT, .state .ES⟩
private def back : Leg := ⟨.state .ES, .state .LT⟩
private def first : Leg := ⟨.state .PL, .state .DE⟩
private def second : Leg := ⟨.state .DE, .state .FR⟩
private def reverseFirst : Leg := ⟨.state .FR, .state .DE⟩
private def reverseSecond : Leg := ⟨.state .DE, .state .PL⟩
private def domestic : Leg := ⟨.state .DE, .state .DE⟩
private def outward : FreightRun := {
  home := .LT, main := haul, previous := none
  route := [.state .LT, .state .PL, .state .DE, .state .FR, .state .ES]
  extras := [first, second], onDay := ⟨2026, 12, 1⟩, qualifyingSmart := true }
private def inbound : FreightRun := { outward with
  main := back, previous := some ⟨haul, []⟩, route := outward.route.reverse
  extras := [reverseFirst, reverseSecond] }

-- A German host sees transit for the main consignment and two separate contracts.
#guard goods .LT .ES haul false false == some .bilateralGoods
#guard goods .LT .DE haul false false == some .transit
#guard goods .LT .DE domestic false false == none
#guard goods .LT .DE domestic false true == some .cabotage
#guard goods .LT .DE first false false == some .crossTrade
#guard goods .LT .ES back true false == some .combinedRoadLeg
#guard goods .LT .DE second true false == some .crossTrade
#guard goods .LT .DE domestic true true == some .cabotage
#guard Leg.bilateral ⟨.state .LT, .third "GB"⟩ .LT
#guard Leg.bilateral ⟨.third "GB", .state .LT⟩ .LT
#guard !(Leg.bilateral ⟨.state .LT, .state .LT⟩ .LT)
#guard !(Leg.bilateral ⟨.state .PL, .third "GB"⟩ .LT)
#guard allowance .LT first none == 0
#guard allowance .LT haul (some ⟨haul, []⟩) == 1
#guard allowance .LT back none == 1
#guard allowance .LT back (some ⟨haul, []⟩) == 2
#guard allowance .LT back (some ⟨haul, [first]⟩) == 1
#guard allowance .LT back (some ⟨first, []⟩) == 1
#guard allowance .LT back (some ⟨back, []⟩) == 1
#guard outward.classify .DE 0 false == some .bilateralGoods
#guard outward.classify .DE 1 false == some .crossTrade
#guard outward.classify .DE 2 false == none
#guard outward.classify .PL 1 false == some .transit
#guard inbound.classify .DE 0 false == some .bilateralGoods
#guard inbound.classify .DE 1 false == some .bilateralGoods
#guard ({inbound with previous := some ⟨haul, [first]⟩}).classify .DE 1 false == some .crossTrade
#guard ({outward with extras := [domestic]}).classify .DE 0 true == some .cabotage
#guard ({outward with extras := [haul]}).classify .ES 0 false == none
#guard ({outward with route := [.state .LT, .state .ES]}).classify .DE 0 false == none
#guard ({outward with qualifyingSmart := false}).classify .DE 0 false == some .crossTrade
#guard ({outward with qualifyingSmart := false, onDay := ⟨2023, 8, 20⟩}).classify .DE 0 false ==
  some .bilateralGoods

-- Occasional international excursion and additional passenger stops on one leg.
#guard passengerBilateral .LT haul false && passengerBilateral .LT back false
#guard passengerBilateral .LT ⟨.state .LT, .state .LT⟩ true
#guard !passengerBilateral .LT ⟨.state .LT, .state .LT⟩ false
#guard !passengerBilateral .LT domestic true
#guard passengerExtras smartFrom true true true false 1 1
#guard passengerExtras application false true true false 0 1
#guard !passengerExtras smartFrom false true true false 1 1
#guard !passengerExtras smartFrom true true true true 1 0
#guard !passengerExtras smartFrom true true true false 2 0
#guard !passengerExtras smartFrom true true true false 1 2
#guard !passengerExtras smartFrom true true true false 0 0
#guard !passengerExtras smartFrom true false true false 1 1
#guard transit true false false false false
#guard !transit true false true false false
#guard !transit true false false true false

private def worker : Situation := {
  measure := .serviceContract, normalState := .LT, host := .DE
  start := ⟨2026, 12, 1⟩, lastDay := ⟨2026, 12, 5⟩, priorDays := 360, driver := some .crossTrade }

#guard posted worker .LT worker.start .crossTrade == some true
#guard posted worker .LT worker.start .cabotage == some true
#guard posted worker .LT worker.start .combinedRoadLeg == some false
#guard posted worker .LT worker.start .transit == some false
#guard posted worker .LT worker.start .bilateralPassengers == some false
#guard posted worker .LT ⟨2022, 2, 1⟩ .crossTrade == none
#guard posted worker .DE worker.start .crossTrade == none
#guard posted worker .CH worker.start .crossTrade == none
#guard posted {worker with measure := .intraGroup} .LT worker.start .cabotage == none
#guard posted {worker with employmentRelationship := false} .LT worker.start .cabotage == none
#guard (outward.classify .DE 0 false).bind (posted worker .LT worker.start) == some false
#guard (outward.classify .DE 1 false).bind (posted worker .LT worker.start) == some true
#guard endAtExit worker ⟨2026, 12, 3⟩ ==
  some {worker with lastDay := ⟨2026, 12, 3⟩}
#guard (endAtExit worker ⟨2026, 12, 3⟩).map (·.countedPrior) == some 0
#guard (endAtExit worker ⟨2026, 12, 3⟩).map (·.priorDays) == some 360
#guard (endAtExit worker ⟨2026, 12, 3⟩).map (·.lengthDays) == some 363
#guard (endAtExit worker ⟨2026, 12, 3⟩).map (·.withinOneMonth) == some false
#guard endAtExit worker ⟨2026, 12, 6⟩ == none
#guard endAtExit {worker with driver := some .cabotage} worker.lastDay == none
#guard endAtExit {worker with driver := some .transit} worker.lastDay == none

end EuLaw.Social.PostingDrivers
