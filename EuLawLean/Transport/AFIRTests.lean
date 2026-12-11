import EuLawLean.Transport.AFIR

/-!
# Regulation (EU) 2023/1804 (AFIR): concrete cases

Fleets, routes, pools, ports and airports are invented illustrations. Power in watts (`kW n`),
distances in km.
-/

namespace EuLaw.Transport.AFIRTests

open EuLaw.Time
open EuLaw.Transport.AFIR

/-! ## Dates (Arts. 25 and 26) -/

#guard entryIntoForce == ⟨2023, 10, 12⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == entryIntoForce
#guard applicationDate == ⟨2024, 4, 13⟩

/-! ## Definitions (Art. 2) -/

-- Art. 2(3)(a): a recharging station 2,5 km from the motorway exit is along the TEN-T network;
-- at 5 km it is not, but a hydrogen station at 5 km is (Art. 2(3)(b)).
#guard alongTenT .recharging false 2500
#guard !alongTenT .recharging false 5000
#guard alongTenT .hydrogen false 5000
#guard !alongTenT .hydrogen false 12000
-- Art. 2(30), (33): a van (N1) is light-duty, a coach (M3) heavy-duty.
#guard Category.N1.isLightDuty && !Category.N1.isHeavyDuty
#guard Category.M3.isHeavyDuty
-- Art. 2(31), (37): 22 kW is normal power, 50 kW high-power.
#guard !isHighPower (kW 22)
#guard isHighPower (kW 50)
-- Art. 2(48): a 2,3 kW household socket not meant for recharging is not a recharging point.
#guard !isRechargingPoint 2300 false
#guard isRechargingPoint 2300 true
#guard isRechargingPoint (kW 11) false

/-! ## Fleet-based target (Art. 3(1) to (3)) -/

-- 1 000 000 battery electric cars and 500 000 plug-in hybrids need 1,3 GW + 0,4 GW = 1,7 GW.
#guard fleetTargetW 1000000 500000 == 1700000000
#guard fleetTargetMet 2025 1000000 500000 1800000000
#guard !fleetTargetMet 2025 1000000 500000 1600000000
-- Art. 3(1): no target before the end of 2024.
#guard fleetTargetMet 2023 1000000 500000 0
-- Art. 3(2): 15 % battery electric share reached (150 000 of 1 000 000), not at 149 999.
#guard reductionRequestAdmissible 150000 1000000 true
#guard !reductionRequestAdmissible 149999 1000000 true
#guard !reductionRequestAdmissible 300000 1000000 false
-- Art. 3(3): request received on 15 March 2026, decision by 15 September 2026.
#guard commissionDecisionBy ⟨2026, 3, 15⟩ == ⟨2026, 9, 15⟩

/-! ## Pools and network targets (Arts. 3(4), (5) and 4(1), (2)) -/

def pool400 : Pool := ⟨kW 400, [kW 150, kW 50, kW 50]⟩
def pool600 : Pool := ⟨kW 600, [kW 300, kW 150, kW 75]⟩
def pool300 : Pool := ⟨kW 300, [kW 150, kW 75]⟩

-- Art. 3(4)(a): the 400 kW pool meets the 2025 core requirement, not the 2027 one.
#guard pool400.meets (ldvReq 400 1)
#guard !pool400.meets (ldvReq 600 2)
#guard pool600.meets (ldvReq 600 2)

-- A 150 km core motorway, one direction, pools at km 50 and 100.
def coreRoute : Route := ⟨150, [⟨50, .core, pool600⟩, ⟨100, .core, pool600⟩]⟩
#guard ldvCore2025.met [coreRoute]
#guard ldvCore2027.met [coreRoute]
-- With 400 kW pools the 2027 target fails.
def coreRoute400 : Route := ⟨150, [⟨50, .core, pool400⟩, ⟨100, .core, pool400⟩]⟩
#guard ldvCore2025.met [coreRoute400]
#guard !ldvCore2027.met [coreRoute400]
-- A 70 km gap (km 50 to 120) breaks the 60 km rule; Art. 3(9) allows 100 km below 3 000
-- light-duty vehicles a day if signposted.
def gapRoute : Route := ⟨170, [⟨50, .core, pool600⟩, ⟨120, .core, pool600⟩]⟩
#guard !ldvCore2027.met [gapRoute]
#guard ldvMaxGapKm 2500 true == 100
#guard ldvMaxGapKm 2500 false == 60
#guard ldvMaxGapKm 3000 true == 60
#guard ({ ldvCore2027 with maxGapKm := ldvMaxGapKm 2500 true } : Target).met [gapRoute]
-- A route with no pool at all fails a distance target.
#guard !ldvCore2025.met [⟨100, []⟩]
-- A pool on the comprehensive network does not count for the core target.
#guard !ldvCore2025.met [⟨150, [⟨50, .comprehensive, pool600⟩, ⟨100, .comprehensive, pool600⟩]⟩]

-- Art. 3(4)(b)(i), 3(5): 50 % of the comprehensive network by the end of 2027.
-- Route A: pools at km 10, 60, 100, sections 50 + 40 = 90 km; route B: no pool.
def compA : Route := ⟨100, [⟨10, .comprehensive, pool300⟩, ⟨60, .comprehensive, pool300⟩,
  ⟨100, .comprehensive, pool300⟩]⟩
def compB : Route := ⟨100, []⟩
#guard coveredLength 60 [10, 60, 100] == 90
#guard !ldvComp2027.met [compA, compB]
-- Route B gets pools at km 0 and 50: 90 + 50 = 140 of 200 km, 70 %.
def compB' : Route := ⟨100, [⟨0, .comprehensive, pool300⟩, ⟨50, .comprehensive, pool300⟩]⟩
#guard ldvComp2027.met [compA, compB']
-- Art. 3(5)(b): a 70 km section between two pools is not counted.
#guard coveredLength 60 [0, 70, 100] == 30
-- Art. 3(4): due targets.
#guard (dueTargets ldvTargets ⟨2025, 12, 30⟩).length == 0
#guard (dueTargets ldvTargets ⟨2025, 12, 31⟩).length == 1
#guard (dueTargets ldvTargets ⟨2036, 1, 1⟩).length == 5
#guard targetsMet ldvTargets ⟨2026, 6, 1⟩ [coreRoute]

-- Art. 4(1)(b): a 1 400 kW pool with one 350 kW point counts on the comprehensive network,
-- not on the core network.
def hdvPool1400 : Pool := ⟨kW 1400, [kW 350, kW 350 - 1, kW 150]⟩
#guard hdv2027.counts ⟨10, .comprehensive, hdvPool1400⟩
#guard !hdv2027.counts ⟨10, .core, hdvPool1400⟩
#guard hdv2027.counts ⟨10, .core, ⟨kW 2800, [kW 400, kW 350]⟩⟩
-- Art. 4(1)(a), 4(2): 15 % of 1 000 km, sections up to 120 km.
def hdvRoute : Route := ⟨1000, [⟨0, .core, hdvPool1400⟩, ⟨110, .core, hdvPool1400⟩,
  ⟨300, .core, hdvPool1400⟩]⟩
#guard coveredLength 120 [0, 110, 300] == 110
#guard !hdv2025.met [hdvRoute]
def hdvRoute' : Route := ⟨1000, [⟨0, .core, hdvPool1400⟩, ⟨110, .core, hdvPool1400⟩,
  ⟨220, .core, hdvPool1400⟩]⟩
#guard hdv2025.met [hdvRoute']
-- Art. 4(1)(d): 100 km on the comprehensive network.
#guard hdvComp2030.met [⟨250, [⟨90, .comprehensive, ⟨kW 1500, [kW 350]⟩⟩,
  ⟨180, .comprehensive, ⟨kW 1500, [kW 350]⟩⟩]⟩]
#guard !hdvCore2030.met [⟨250, [⟨90, .core, ⟨kW 3600, [kW 350, kW 350]⟩⟩,
  ⟨180, .core, ⟨kW 3600, [kW 350, kW 350]⟩⟩]⟩]
-- Art. 4(6): 100 km on the core network below 800 heavy-duty vehicles a day.
#guard hdvCoreMaxGapKm 700 true == 100
#guard hdvCoreMaxGapKm 900 true == 60

/-! ## Derogations (Arts. 3(6) to (10) and 4(3) to (8)) -/

def quietRoad : Site := ⟨.light, 6000, false, true, true⟩
def busyRoad : Site := ⟨.light, 9000, false, true, true⟩
def quietHdv : Site := ⟨.heavy, 1500, false, true, false⟩
#guard PoolMode.sharedLowTraffic.allowed quietRoad
#guard !PoolMode.sharedLowTraffic.allowed busyRoad
#guard PoolMode.sharedBothDirections.allowed busyRoad
#guard PoolMode.reducedPower.allowed quietHdv
#guard !PoolMode.sharedLowTraffic.allowed quietHdv
-- Art. 3(6): a shared pool on a busy road needs 800 kW and two 150 kW points (Assumption 1).
#guard PoolMode.sharedBothDirections.requirement (ldvReq 400 1) == ⟨kW 800, 2, kW 150⟩
#guard PoolMode.sharedLowTraffic.requirement (ldvReq 400 1) == ldvReq 400 1
-- Art. 3(8): 400 kW reduced to 200 kW.
#guard (PoolMode.reducedPower.requirement (ldvReq 400 1)).totalW == kW 200
-- Art. 3(10): notified use of Art. 3(7) deems the distance met.
#guard distanceDeemedMet true false
#guard !distanceDeemedMet false false
-- Art. 4(8): Cyprus authorised on 15 January 2026, until 15 January 2030 at most.
#guard cyprusAuthorisationUntil ⟨2026, 1, 15⟩ == ⟨2030, 1, 15⟩

/-! ## Parking areas and urban nodes (Art. 4(1)(e) to (h)) -/

#guard sspaOk ⟨2027, 6, 1⟩ []
#guard sspaOk ⟨2028, 1, 1⟩ [kW 150, kW 100]
#guard !sspaOk ⟨2028, 1, 1⟩ [kW 150, kW 90]
#guard !sspaOk ⟨2031, 1, 1⟩ [kW 150, kW 100]
#guard sspaOk ⟨2031, 1, 1⟩ [kW 150, kW 150, kW 100, kW 100]
-- Art. 4(1)(g): 950 kW from stations of at least 150 kW; a 100 kW station does not count.
#guard urbanNodeHdvOk ⟨2026, 1, 1⟩ [kW 400, kW 400, kW 150]
#guard !urbanNodeHdvOk ⟨2026, 1, 1⟩ [kW 400, kW 400, kW 100]
#guard !urbanNodeHdvOk ⟨2031, 1, 1⟩ [kW 400, kW 400, kW 150]

/-! ## Recharging points (Art. 5) -/

def qrOnly : Payment := ⟨false, false, true⟩
def appOnly : Payment := ⟨false, false, false⟩
def contactless : Payment := ⟨false, true, false⟩
def acPoint : RechargingPoint :=
  ⟨kW 22, ⟨2025, 3, 1⟩, false, false, true, qrOnly, false, false, true, true, none⟩
def hpcNew : RechargingPoint :=
  ⟨kW 150, ⟨2025, 3, 1⟩, true, false, true, qrOnly, true, true, true, true, none⟩
def hpcOld : RechargingPoint :=
  ⟨kW 150, ⟨2022, 5, 1⟩, true, false, true, appOnly, true, true, true, false, none⟩
-- Art. 5(1)(c): a QR code is enough below 50 kW, not at 150 kW.
#guard adHocPaymentOk ⟨2025, 6, 1⟩ acPoint
#guard !adHocPaymentOk ⟨2025, 6, 1⟩ hpcNew
#guard adHocPaymentOk ⟨2025, 6, 1⟩ { hpcNew with payment := contactless }
-- Art. 5(1), third subparagraph: an old 150 kW TEN-T point needs a card reader or contactless
-- device from 1 January 2027; off the TEN-T network it does not.
#guard adHocPaymentOk ⟨2026, 12, 31⟩ hpcOld
#guard !adHocPaymentOk ⟨2027, 1, 1⟩ hpcOld
#guard adHocPaymentOk ⟨2027, 1, 1⟩ { hpcOld with alongTenT := false }
#guard !adHocPaymentOk ⟨2027, 1, 1⟩ { hpcOld with alongTenT := false, onSafeParking := true }
-- Art. 5(1), fifth subparagraph: free points.
#guard adHocPaymentOk ⟨2027, 1, 1⟩ { hpcOld with requiresPayment := false }
-- Art. 5(4): per kWh plus an occupancy fee per minute at 150 kW; no session fee.
#guard priceStructureOk hpcNew [.perKWh, .perMinute]
#guard !priceStructureOk hpcNew [.perKWh, .perSession]
#guard !priceStructureOk hpcNew [.perMinute]
#guard priceStructureOk hpcOld [.perKWh, .perSession]
-- Art. 5(4), third subparagraph: order kWh, minute, session, other below 50 kW.
#guard priceDisplayOk acPoint [.perKWh, .perMinute, .perSession]
#guard !priceDisplayOk acPoint [.perSession, .perKWh]
-- Art. 5(5): no cross-border e-roaming surcharge. Art. 5(2): opt-out from Plug and Charge.
#guard crossBorderSurchargeOk 0
#guard !crossBorderSurchargeOk 50
#guard !autoAuthenticationOk true false
-- Art. 5(8): built on 13 April 2024 itself is not "after"; built on 14 April 2024 is.
#guard !smartRequired { acPoint with deployed := ⟨2024, 4, 13⟩ }
#guard smartRequired { acPoint with deployed := ⟨2024, 4, 14⟩ }
#guard smartRequired { acPoint with deployed := ⟨2020, 1, 1⟩, renovated := some ⟨2024, 10, 15⟩ }
#guard !smartRequired { acPoint with deployed := ⟨2020, 1, 1⟩, renovated := some ⟨2024, 10, 14⟩ }
-- Art. 5(8): the old point without smart recharging is fine; Art. 5(10): a DC point without a
-- fixed cable fails from 14 April 2025.
#guard technicalOk ⟨2025, 4, 13⟩ { hpcOld with fixedCable := false }
#guard !technicalOk ⟨2025, 4, 14⟩ { hpcOld with fixedCable := false }
-- Art. 5(7): not digitally connected after 14 October 2024.
#guard technicalOk ⟨2024, 10, 13⟩ { hpcOld with digitallyConnected := false }
#guard !technicalOk ⟨2024, 10, 14⟩ { hpcOld with digitallyConnected := false }

/-! ## Hydrogen (Arts. 6 and 7) -/

#guard (⟨1000, 700, true⟩ : HydrogenStation).meetsCore false
#guard !(⟨600, 700, true⟩ : HydrogenStation).meetsCore false
#guard (⟨600, 700, true⟩ : HydrogenStation).meetsCore true
#guard !(⟨1000, 350, true⟩ : HydrogenStation).meetsCore false
#guard !(⟨1000, 700, false⟩ : HydrogenStation).meetsCore false
#guard h2ReductionAllowed 1500 false
#guard !h2ReductionAllowed 2500 false
-- Art. 6(1): 450 km core corridor, stations at km 180 and 370; a 250 km gap fails.
#guard h2CoreOk ⟨2031, 1, 1⟩ 450 [180, 370]
#guard !h2CoreOk ⟨2031, 1, 1⟩ 450 [150, 400]
#guard h2CoreOk ⟨2030, 12, 30⟩ 450 []
#guard !h2UrbanNodeOk ⟨2031, 1, 1⟩ 0
#guard h2UrbanNodeOk ⟨2031, 1, 1⟩ 1
-- Art. 7(1): old points from 14 October 2024, new points from deployment.
#guard h2PaymentFrom ⟨2023, 5, 1⟩ == ⟨2024, 10, 14⟩
#guard h2PaymentFrom ⟨2024, 6, 1⟩ == ⟨2024, 6, 1⟩
#guard h2PaymentOk ⟨2024, 10, 13⟩ ⟨2023, 5, 1⟩ appOnly
#guard !h2PaymentOk ⟨2024, 10, 14⟩ ⟨2023, 5, 1⟩ appOnly
#guard h2PaymentOk ⟨2024, 10, 14⟩ ⟨2023, 5, 1⟩ contactless

/-! ## Ports (Arts. 9 and 10) -/

-- Art. 9(1)(a): 301 container calls in three years is above 100 a year; 300 is not.
#guard portCovered .container 301
#guard !portCovered .container 300
#guard portCovered .roroPassengerOrHsc 121
#guard portCovered .otherPassenger 76
#guard !portCovered .otherPassenger 75
def served : PortCall := ⟨.container, 80000, false, true⟩
def notServed : PortCall := ⟨.container, 80000, false, false⟩
-- 9 of 10 calls served: 90 %. 8 of 10: not enough.
#guard sseCoverageOk .container (List.replicate 9 served ++ [notServed])
#guard !sseCoverageOk .container (List.replicate 8 served ++ List.replicate 2 notServed)
-- Art. 9(1): a ship of exactly 5 000 GT is not counted; Art. 9(2): excluded calls neither.
#guard sseCoverageOk .container (List.replicate 9 served ++
  [notServed, { notServed with grossTonnage := 5000 }, { notServed with excluded := true }])
#guard sseMaritimeOk ⟨2029, 12, 30⟩ .container 400 false []
#guard !sseMaritimeOk ⟨2030, 1, 1⟩ .container 400 false [notServed]
#guard sseMaritimeOk ⟨2030, 1, 1⟩ .container 400 true [notServed]
#guard sseMaritimeOk ⟨2030, 1, 1⟩ .container 250 false [notServed]
-- Art. 10: core inland port without installation fails in 2025; comprehensive only in 2030.
#guard !inlandSseOk ⟨2025, 1, 1⟩ .core 0
#guard inlandSseOk ⟨2025, 1, 1⟩ .comprehensive 0
#guard !inlandSseOk ⟨2030, 1, 1⟩ .comprehensive 0

/-! ## Airports (Art. 12) -/

def contactStand : Stand := ⟨.contact, true, false, false, none⟩
def remoteStand : Stand := ⟨.remote, true, false, false, none⟩
#guard !standRequiresSupply ⟨2024, 12, 30⟩ 50000 false contactStand
#guard standRequiresSupply ⟨2024, 12, 31⟩ 50000 false contactStand
#guard !standRequiresSupply ⟨2029, 6, 1⟩ 50000 false remoteStand
#guard standRequiresSupply ⟨2030, 1, 1⟩ 50000 false remoteStand
-- Art. 12(2): a regional airport with 27 000 movements in three years may exempt remote stands.
#guard !standRequiresSupply ⟨2030, 1, 1⟩ 27000 true remoteStand
#guard standRequiresSupply ⟨2030, 1, 1⟩ 31000 true remoteStand
-- Art. 12(3): a stand dedicated to 2 t business aircraft is excluded, one for 6 t is not.
#guard !standRequiresSupply ⟨2030, 1, 1⟩ 50000 false { contactStand with generalAviationMtowKg := some 2000 }
#guard standRequiresSupply ⟨2030, 1, 1⟩ 50000 false { contactStand with generalAviationMtowKg := some 6000 }
#guard !standRequiresSupply ⟨2030, 1, 1⟩ 50000 false { contactStand with military := true }
#guard !standRequiresSupply ⟨2030, 1, 1⟩ 50000 false { contactStand with commercialAirTransport := false }

/-! ## Frameworks, reporting, review, data, delegation (Arts. 14 to 24) -/

#guard recommendationsBy ⟨2024, 12, 20⟩ == ⟨2025, 6, 20⟩
#guard progressReportBy 0 == ⟨2027, 12, 31⟩
#guard progressReportBy 1 == ⟨2029, 12, 31⟩
#guard flexibilityAssessmentBy 1 == ⟨2027, 6, 30⟩
#guard yearlyReportBy 2024 == none
#guard yearlyReportBy 2026 == some ⟨2026, 3, 31⟩
#guard yearlyReportReferenceDate 2026 == ⟨2025, 12, 31⟩
#guard correctiveMeasuresBy ⟨2026, 5, 10⟩ == ⟨2026, 8, 10⟩
#guard responseBy ⟨2028, 3, 1⟩ == ⟨2028, 9, 1⟩
#guard reviewBy 1 == ⟨2031, 12, 31⟩
-- Art. 19(4): a fuel at 1,5 % and 1,2 % of sales in two Member States; one only is not enough.
#guard labellingActRequired [150, 120, 40]
#guard !labellingActRequired [150, 40]
#guard labellingAtPointsBy ⟨2026, 2, 10⟩ == ⟨2028, 2, 10⟩
-- Art. 20(2): data types.
#guard DataInfra.recharging.staticItems == 34
#guard DataInfra.hydrogen.staticItems == 29
#guard DataInfra.hydrogen.dynamicItems == 4
#guard DataInfra.recharging.dynamicItems == 3
-- Art. 22: second delegation period ends on 13 April 2034; extended objection period.
#guard delegationPeriodEnd 1 == ⟨2034, 4, 13⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 8, 10⟩

end EuLaw.Transport.AFIRTests
