import EuLawLean.Transport.PortReceptionFacilities
import EuLawLean.GDPR.Breach

/-!
# Directive (EU) 2019/883: concrete cases

Ships, ports, voyages, volumes and cost figures are invented illustrations. Times in minutes
(built with `GDPR.Breach.minuteOf`), money in cents, volumes in litres.
-/

namespace EuLaw.Transport.PortReceptionFacilitiesTests

open EuLaw.Time
open EuLaw.Transport.PortReceptionFacilities
open EuLaw.GDPR.Breach (minuteOf)

/-! ## Art. 2 and Art. 3: definitions and scope -/

-- Art. 2(8): an 8 m sailing yacht is a recreational craft; a 2 m dinghy and a charter yacht are not.
#guard isRecreationalCraft 8000 true false
#guard !isRecreationalCraft 2000 true false
#guard !isRecreationalCraft 12000 true true

-- Art. 3(1)(a): a container ship is in scope; a harbour tug (towage) and a frigate are not.
#guard Ship.inScope {}
#guard !Ship.inScope { operation := .portService .towage }
#guard !Ship.inScope { operation := .stateNonCommercial }

-- Art. 3(3): a land-locked Member State with no flag ships may derogate fully; one with flag
-- ships may derogate only from the port provisions.
#guard mayDerogateFully false false
#guard !mayDerogateFully false true
#guard mayDerogateForPorts false

-- Art. 2(13): a ferry calling every week is frequent; a three-week gap breaks the pattern.
def weeklyVisits : List Date := [⟨2027, 3, 1⟩, ⟨2027, 3, 8⟩, ⟨2027, 3, 15⟩, ⟨2027, 3, 22⟩]
def gappedVisits : List Date := [⟨2027, 3, 1⟩, ⟨2027, 3, 8⟩, ⟨2027, 3, 29⟩]
#guard frequentCalls weeklyVisits
#guard !frequentCalls gappedVisits
-- Exactly 14 days apart is still once a fortnight; a single visit shows no pattern.
#guard frequentCalls [⟨2027, 3, 1⟩, ⟨2027, 3, 15⟩]
#guard !frequentCalls [⟨2027, 3, 1⟩]

/-! ## Art. 4 and Art. 5: facilities and plans -/

-- Art. 4(2): facilities with deterrent fees are not adequate.
#guard Adequacy.adequate ⟨true, true, true, true⟩
#guard !Adequacy.adequate ⟨true, true, false, true⟩

-- Art. 5(2): a plan summary without the cost recovery system is incomplete.
#guard infoComplete [.location, .wasteList, .contacts, .procedures, .costRecovery]
#guard !infoComplete [.location, .wasteList, .contacts, .procedures]

-- Art. 5(4): a plan approved on 15 March 2022 must be re-approved by 15 March 2027.
#guard reapprovalDue [] ⟨2022, 3, 15⟩ = ⟨2027, 3, 15⟩
#guard reapprovalInTime [] ⟨2022, 3, 15⟩ ⟨2027, 3, 15⟩
#guard !reapprovalInTime [] ⟨2022, 3, 15⟩ ⟨2027, 3, 16⟩
-- Art. 5(4): a new LNG terminal triggers re-approval in 2024 already.
#guard reapprovalTriggered [] ⟨2022, 3, 15⟩ ⟨2024, 6, 1⟩ true
#guard !reapprovalTriggered [] ⟨2022, 3, 15⟩ ⟨2024, 6, 1⟩ false
#guard validationSuffices false

-- Art. 5(5): a small municipal marina with a few yachts may be exempted.
#guard smallPortExemptible true true true true true
#guard !smallPortExemptible true true false true true

/-! ## Art. 6: advance waste notification -/

-- Art. 6(1)(a): a container ship from Shanghai arriving in Rotterdam on 10 March 2027 at 06:00,
-- port known from the start: notify by 9 March 2027 at 06:00.
def longVoyage : Voyage :=
  ⟨minuteOf ⟨2027, 2, 5⟩ 18 0, minuteOf ⟨2027, 3, 10⟩ 6 0, minuteOf ⟨2027, 2, 1⟩ 9 0⟩
#guard notificationDeadline longVoyage = minuteOf ⟨2027, 3, 9⟩ 6 0
#guard notifiedInTime longVoyage (minuteOf ⟨2027, 3, 9⟩ 5 59)
#guard !notifiedInTime longVoyage (minuteOf ⟨2027, 3, 9⟩ 6 1)

-- Art. 6(1)(b): a tanker learns its discharge port 14 hours before arrival: notify at once.
def diverted : Voyage :=
  ⟨minuteOf ⟨2027, 3, 1⟩ 12 0, minuteOf ⟨2027, 3, 11⟩ 10 0, minuteOf ⟨2027, 3, 10⟩ 20 0⟩
#guard notificationDeadline diverted = minuteOf ⟨2027, 3, 10⟩ 20 0

-- Art. 6(1)(c): a six-hour ro-ro crossing: notify at the latest on departure at 08:00.
def crossing : Voyage :=
  ⟨minuteOf ⟨2027, 3, 1⟩ 8 0, minuteOf ⟨2027, 3, 1⟩ 14 0, minuteOf ⟨2027, 2, 20⟩ 10 0⟩
#guard notificationDeadline crossing = minuteOf ⟨2027, 3, 1⟩ 8 0
#guard !notifiedInTime crossing (minuteOf ⟨2027, 3, 1⟩ 9 0)

-- Art. 6(1), Art. 9(1): an exempted ferry and a ship outside Directive 2002/59/EC need not notify.
#guard notificationRequired {} false false
#guard !notificationRequired {} true false
#guard !notificationRequired { inVTMIS := false } false false
#guard !notificationRequired {} false true

/-! ## Art. 7: delivery -/

-- Art. 7(4)(a): a bulk carrier at berth with enough storage and a known next port may sail on.
def bulkCarrier : Call := { sufficientStorage := true }
#guard !bulkCarrier.mustDeliverAll
-- Art. 7(5)(b): the same ship sailing "for orders" (next port unknown) must deliver.
#guard Call.mustDeliverAll { bulkCarrier with nextPortKnown := false }
-- Art. 7(5)(a): next port without established adequate facilities.
#guard Call.mustDeliverAll { bulkCarrier with nextPortAdequate := false }
-- Art. 7(1): insufficient storage at berth.
#guard Call.mustDeliverAll { sufficientStorage := false }

-- Art. 7(4)(c): twelve hours at anchorage for bunkering, even with full tanks, no delivery.
def anchorShort : Call := { kind := .anchorage (12 * 60) false, sufficientStorage := false }
#guard !anchorShort.mustDeliverAll
-- Thirty hours at anchorage in fair weather: delivery is due.
#guard Call.mustDeliverAll { anchorShort with kind := .anchorage (30 * 60) false }
-- Thirty hours sheltering from a storm: no delivery.
#guard !Call.mustDeliverAll { anchorShort with kind := .anchorage (30 * 60) true }
-- Art. 3(1): if the anchorage is excluded, Art. 7 does not apply at all.
#guard !Call.mustDeliverAll { anchorShort with kind := .anchorage (30 * 60) false, anchorageExcluded := true }

-- Art. 9(5): an exempted ferry with full tanks may not sail on; with space it may.
#guard Call.mustDeliverAll { exempted := true, sufficientStorage := false }
#guard !Call.mustDeliverAll { exempted := true, sufficientStorage := true, nextPortKnown := false }

-- Art. 7(2): receipt required, except at a notified remote unmanned port.
#guard receiptRequired false
#guard !receiptRequired true
-- Art. 7(3): a receipt of 10 May 2025 stays on board until at least 10 May 2027 (a Monday).
#guard receiptRetentionEnd [] ⟨2025, 5, 10⟩ = ⟨2027, 5, 10⟩

/-! ## Art. 8: fees -/

-- Art. 8(2)(c): 2 m3 of old fishing gear with 5 m3 of storage capacity: no direct fee.
#guard !directFeeAllowed (.garbage .fishingGear) 2000 5000
-- Above the declared maximum storage capacity, a direct fee may be charged.
#guard directFeeAllowed (.garbage .fishingGear) 6000 5000
-- Passively fished waste and plastics follow the same regime; oily sludge does not.
#guard !directFeeAllowed .passivelyFished 800 5000
#guard !directFeeAllowed (.garbage .plastics) 3000 5000
#guard directFeeAllowed (.oil false) 1000 5000
-- Annex V cargo residues are outside the no-direct-fee regime.
#guard directFeeAllowed (.garbage .cargoResiduesNonHME) 1000 5000

-- Art. 8(1): cargo residues are not fee-funded; Art. 8(2)(f): scrubber residues stay out of the
-- indirect fee but are fee-funded.
#guard !(Waste.oil true).feeFunded
#guard Waste.exhaustGasCleaning.feeFunded
#guard !Waste.exhaustGasCleaning.inIndirectFee
#guard Waste.sewage.inIndirectFee

-- Art. 8(2)(b): EUR 200 000 indirect costs and EUR 1 000 000 direct costs last year: the indirect
-- fee must raise at least EUR 500 000.
def portCosts : CostRecovery := ⟨20000000, 100000000, 50000000⟩
#guard portCosts.minIndirect = 50000000
#guard portCosts.sufficient
#guard !CostRecovery.sufficient { portCosts with indirectFeeRevenue := 49999999 }
-- Art. 8(3): of EUR 1 300 000 total costs, EUR 800 000 is charged by delivery.
#guard portCosts.directRemainder 130000000 = 80000000

-- Art. 8(4), (5).
#guard differentiationAllowed .outsideHours
#guard !differentiationAllowed .other
#guard reductionDue true false
#guard !reductionDue false false
#guard fishedWasteReportDate 0 = ⟨2022, 12, 31⟩
#guard fishedWasteReportDate 2 = ⟨2026, 12, 31⟩

/-! ## Art. 9: exemption for scheduled traffic -/

def ferryRequest : ExemptionRequest :=
  { scheduled := true, regular := true, visits := weeklyVisits, contractAndReceipts := true,
    notifiedToAllPorts := true, acceptedByDeliveryPort := true, deliveryPortAdequate := true,
    noNegativeImpact := true }
#guard ferryRequest.eligible
#guard !ExemptionRequest.eligible { ferryRequest with visits := gappedVisits }
#guard !ExemptionRequest.eligible { ferryRequest with notifiedToAllPorts := false }
#guard exemptedFrom .fee
#guard !exemptedFrom .inspection

/-! ## Art. 11: inspections -/

-- 2 000, 2 100 and 2 200 individual ships: average 2 100, so at least 315 inspections.
#guard minInspections 2000 2100 2200 = 315
#guard inspectionCommitmentMet 315 2000 2100 2200
#guard !inspectionCommitmentMet 314 2000 2100 2200
-- A non-integer average: 100, 100, 101 ships, 15 % of 100,33 is 15,05, so 16 inspections.
#guard minInspections 100 100 101 = 16
-- Art. 11(4).
#guard !mayLeave false false
#guard mayLeave false true

/-! ## Final provisions -/

#guard inForce = ⟨2019, 6, 27⟩
#guard repealDate = ⟨2019, 6, 27⟩
#guard delegationEnd = ⟨2024, 6, 27⟩
-- Art. 18(4): adopted 1 March for a tacit acceptance on 1 July: in time; on 15 April: too late.
#guard delegatedActInTime ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩
#guard !delegatedActInTime ⟨2027, 4, 15⟩ ⟨2027, 7, 1⟩
-- Art. 19(6): notified 15 January 2026, objection until 16 March 2026 (15 March is a Sunday),
-- or 15 May 2026 if extended.
#guard objectionEnd [] ⟨2026, 1, 15⟩ false = ⟨2026, 3, 16⟩
#guard objectionEnd [] ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩

end EuLaw.Transport.PortReceptionFacilitiesTests
