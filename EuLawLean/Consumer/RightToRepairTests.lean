import EuLawLean.Consumer.RightToRepair
import EuLawLean.Environment.Batteries

/-!
# Directive (EU) 2024/1799: consumer repair requests and form acceptance
-/

namespace EuLaw.Consumer.RightToRepairTests

open EuLaw.Time EuLaw.Consumer.RightToRepair

-- Arts. 21 to 23: the sales-guarantee amendments do not cover a sale concluded in 2024.
-- An out-of-guarantee repair of the same good may nevertheless be requested in 2026.
#guard entryIntoForce == ⟨2024, 7, 30⟩
#guard applicationDate == ⟨2026, 7, 31⟩
#guard !({ concludedOn := ⟨2024, 7, 1⟩, deliveredOn := ⟨2024, 7, 2⟩ } :
  Dir2019_771.Contract).amended

private def dishwasher : ConsumerRepair :=
  { consumerPurchaseOfGoods := true, placedOnUnionMarket := true, defectOutsideSellerLiability := true,
    product := .householdDishwashers }

-- Art. 1(2), (3), Art. 2(9): scope of the consumer repair rules.
#guard !dishwasher.inScopeOn ⟨2026, 7, 30⟩
#guard dishwasher.inScopeOn ⟨2026, 7, 31⟩
#guard !({ dishwasher with defectOutsideSellerLiability := false }).inScopeOn ⟨2026, 12, 12⟩
#guard !({ dishwasher with consumerPurchaseOfGoods := false }).inScopeOn ⟨2026, 12, 12⟩
#guard !({ dishwasher with waterGasOrElectricity := true }).inScopeOn ⟨2026, 12, 12⟩

-- Art. 4(1) to (3): no form was offered. If a form is offered the form itself must be free.
#guard formDeliveryCompliant false 0 false false false
#guard formDeliveryCompliant true 0 true true true
#guard !formDeliveryCompliant true 500 true true true
#guard !formDeliveryCompliant true 0 true true false
-- The consumer was told beforehand that a necessary diagnostic service costs EUR 25.
#guard diagnosticChargeAllowed true true 2500 2500
#guard !diagnosticChargeAllowed true true 2500 2501
#guard !diagnosticChargeAllowed true false 2500 2500
#guard !diagnosticChargeAllowed false true 2500 2500

-- Art. 4(4)(e): a maximum may accompany a calculation method when the price cannot
-- reasonably be calculated in advance.
private def quoted : RepairTerms :=
  { price := .calculated "EUR 40 per hour plus parts" 13500,
    otherConditions := "Service completed within ten days. Collection at the shop." }

#guard quoted.price.permitted false
#guard !quoted.price.permitted true
#guard !(RepairPrice.calculated "" 13500).permitted false
#guard (RepairPrice.fixed 9000).permitted true

-- Art. 4(5): a form given on Friday 4 September. Day 30 is Sunday 4 October, so its
-- statutory period expires on Monday 5 October in the absence of public holidays.
private def septemberForm : RepairForm := { providedOn := ⟨2026, 9, 4⟩, terms := quoted }
private def desk : ConsumerRepair := { dishwasher with product := .other }

-- Art. 1(3): the desk is outside Annex II but can be the subject of a binding Art. 4 form.
#guard septemberForm.bindingTerms [] desk ⟨2026, 9, 3⟩ == none
#guard septemberForm.bindingTerms [] desk ⟨2026, 9, 4⟩ == some quoted
#guard septemberForm.bindingTerms [] desk ⟨2026, 10, 5⟩ == some quoted
#guard septemberForm.bindingTerms [] desk ⟨2026, 10, 6⟩ == none
#guard ({ septemberForm with longerAgreedEnd := some ⟨2026, 9, 25⟩ }).bindingTerms [] desk
  ⟨2026, 10, 5⟩ == some quoted
#guard ({ septemberForm with longerAgreedEnd := some ⟨2026, 10, 9⟩ }).bindingTerms [] desk
  ⟨2026, 10, 9⟩ == some quoted

private def request : RepairRequest :=
  { onDate := ⟨2026, 12, 12⟩, consumerRequestsRepair := true,
    coveredByApplicableRequirement := true, repairPossible := true }

-- Art. 5(1) to (3): the actual requirement covers this dishwasher repair.
-- Annex II as consolidated on 31 July 2026, in order (including the heater amendment).
#guard ([.householdWashingMachinesAndWasherDryers, .householdDishwashers, .refrigeratingAppliances,
    .electronicDisplays, .weldingEquipment, .vacuumCleaners, .serversAndDataStorage,
    .mobilePhonesCordlessPhonesAndSlateTablets, .householdTumbleDryers,
    .goodsWithLightMeansOfTransportBatteries, .domesticLocalSpaceHeaters] : List ProductGroup).map
    ProductGroup.annexAct == ["32019R2023", "32019R2022", "32019R2019", "32019R2021", "32019R1784",
      "32013R0666", "32019R0424", "32023R1670", "32023R2533", "32023R1542", "32024R1103"].map some
#guard repairOutcome dishwasher request ⟨true, true, true⟩ == .repairRequired .manufacturer
#guard repairOutcome dishwasher request ⟨false, true, true⟩ == .repairRequired .authorisedRepresentative
#guard repairOutcome dishwasher request ⟨false, false, true⟩ == .repairRequired .importer
#guard repairOutcome dishwasher request ⟨false, false, false⟩ == .repairRequired .distributor
#guard repairOutcome desk request ⟨true, false, true⟩ == .outsideRepairDuty
-- An EU-marketed battery-operated household dishwasher connectable to mains through a
-- separately purchased AC/DC converter is excluded by Regulation 2019/2022, Art. 1(2)(b).
#guard repairOutcome dishwasher { request with coveredByApplicableRequirement := false }
  ⟨false, true, true⟩ == .outsideRepairDuty

-- Art. 5(1), recital 15 and Blue Guide 2.3: two units of the same model. In one case a
-- non-Union trader supplies the unit to the Union market. The other unit was marketed only
-- abroad, bought in person, then brought home for personal use. An EU manufacturer or representative
-- cannot supply the missing market connection for that unit. An EU repairer may still supply the
-- optional European Repair Information Form (Art. 4).
private def personalImport := { dishwasher with placedOnUnionMarket := false }
#guard repairOutcome dishwasher request ⟨false, true, false⟩ == .repairRequired .authorisedRepresentative
#guard repairOutcome personalImport request ⟨false, true, false⟩ == .outsideRepairDuty
#guard repairOutcome personalImport request ⟨true, false, false⟩ == .outsideRepairDuty
#guard septemberForm.bindingTerms [] personalImport ⟨2026, 9, 4⟩ == some quoted

-- Annex II point 10: an e-bike is listed, but the applicable requirement is a separate fact.
-- Assume a request concerning its LMT battery that otherwise falls within Art. 11(5) of
-- Regulation 2023/1542. That provision applies from 18 February 2027 under
-- [Art. 96(2)(a)](https://eur-lex.europa.eu/eli/reg/2023/1542/oj/eng#art_96).
private def eBike : ConsumerRepair := { dishwasher with product := .goodsWithLightMeansOfTransportBatteries }
private def batteryRequest (onDate : Date) : RepairRequest :=
  let applicableFrom := EuLaw.Environment.Batteries.appliesFrom .art11
  { request with onDate, coveredByApplicableRequirement := decide (applicableFrom ≤ onDate) }

#guard eBike.product.annexAct == some "32023R1542"
#guard repairOutcome eBike (batteryRequest ⟨2026, 12, 12⟩) ⟨true, false, false⟩ == .outsideRepairDuty
#guard repairOutcome eBike (batteryRequest ⟨2027, 2, 17⟩) ⟨true, false, false⟩ == .outsideRepairDuty
#guard repairOutcome eBike (batteryRequest ⟨2027, 2, 18⟩) ⟨true, false, false⟩ == .repairRequired .manufacturer

#guard repairOutcome dishwasher { request with consumerRequestsRepair := false }
  ⟨true, false, false⟩ == .outsideRepairDuty
#guard repairOutcome dishwasher { request with repairPossible := false }
  ⟨false, false, true⟩ == .refurbishedOfferOptional .importer
-- Art. 5(7): a previous independent repair alone leaves the manufacturer's obligation intact.
#guard repairOutcome dishwasher { request with previouslyRepairedByOthers := true }
  ⟨true, false, false⟩ == .repairRequired .manufacturer

-- Art. 5(2): a reasonably priced repair on time with no replacement loan. A free loan does
-- not excuse an unreasonable repair delay, and an unreasonable positive loan fee fails.
#guard repairPerformanceCompliant 9000 true true none false
#guard repairPerformanceCompliant 0 false true (some 0) false
#guard !repairPerformanceCompliant 9000 true false (some 0) false
#guard !repairPerformanceCompliant 0 false true (some 500) false

end EuLaw.Consumer.RightToRepairTests
