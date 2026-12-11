import EuLawLean.Transport.FuelEUMaritime

/-!
# Regulation (EU) 2023/1805 (FuelEU Maritime): concrete cases

Ships, ports, fuels and emission factors are invented illustrations; the factors are round
figures, not the Annex II defaults. Intensities in µgCO2e/MJ, energy in MJ, amounts in cents.
-/

namespace EuLaw.Transport.FuelEUMaritime.Tests

open EuLaw.Time EuLaw.Transport.FuelEUMaritime

/-! ## Dates (Art. 32) -/

#guard entryIntoForceDate == ⟨2023, 10, 12⟩
#guard monitoringPlanDate < applicationDate

/-! ## Scope (Arts. 2 and 3) -/

-- Art. 2(1): a 15 000 GT containership is covered; the threshold of 5 000 GT is strict.
#guard (Ship.mk 15000 .containership true).inScope
#guard !(Ship.mk 5000 .otherCargo true).inScope
#guard (Ship.mk 5001 .otherCargo true).inScope
-- Art. 2(7): a 10 000 GT naval auxiliary and a research ship without commercial transport.
#guard !(Ship.mk 10000 (.excluded .navalAuxiliary) true).inScope
#guard !(Ship.mk 10000 .otherCargo false).inScope

-- Art. 3(10): a bunkering-only stop is not a port call; a listed hub is not a port call for a
-- containership but is one for a bulk carrier.
#guard !isPortCall .otherCargo .servicing
#guard !isPortCall .containership .transhipmentHub
#guard isPortCall .otherCargo .transhipmentHub
#guard isPortCall .passenger .cargoOrPassengers

-- Art. 2(2): a hub 35 nm from a Member State port with 90 % transhipment is listed; at 65 %
-- exactly, or 300 nm away, or with equivalent measures, it is not.
#guard (HubData.mk 9000 true 35 false).listed
#guard !(HubData.mk 6500 true 35 false).listed
#guard !(HubData.mk 9000 true 300 false).listed
#guard !(HubData.mk 9000 true 35 true).listed

-- Art. 2(1): Rotterdam to Hamburg counts fully, Rotterdam to Shanghai half, Lisbon to Funchal
-- (outermost region) half, Shanghai to Singapore not at all.
#guard voyageShare .memberState .memberState == 100
#guard voyageShare .memberState .thirdCountry == 50
#guard voyageShare .memberState .outermost == 50
#guard voyageShare .thirdCountry .thirdCountry == 0
#guard berthShare .outermost == 100

-- Art. 2(1): a year of a liner service: 1 million MJ at berth in Antwerp, 40 million MJ
-- Antwerp-Shanghai, 10 million MJ Shanghai-Singapore, 5 million MJ Antwerp-Hamburg.
def linerYear : List Leg :=
  [.berth .memberState 1000000 false, .voyage .memberState .thirdCountry 40000000 false,
   .voyage .thirdCountry .thirdCountry 10000000 false, .voyage .memberState .memberState 5000000 false]
#guard energyInScope linerYear == 26000000
-- Art. 2(3): an exempted island route drops out.
#guard energyInScope [.voyage .memberState .memberState 5000000 true] == 0

-- Art. 2(3): island with 150 000 residents, ferry: exemption possible in 2027, not in 2030,
-- never for a cruise ship, never for an island of 250 000.
#guard (Exemption.smallIsland 150000 false).applies ⟨2027, 6, 1⟩
#guard !(Exemption.smallIsland 150000 false).applies ⟨2030, 1, 1⟩
#guard !(Exemption.smallIsland 150000 true).applies ⟨2027, 6, 1⟩
#guard !(Exemption.smallIsland 250000 false).applies ⟨2027, 6, 1⟩
-- Art. 2(6): a public service ferry operating since 2019, but not one starting in 2024.
#guard (Exemption.publicServiceIsland ⟨2019, 3, 1⟩).applies ⟨2026, 1, 1⟩
#guard !(Exemption.publicServiceIsland ⟨2024, 3, 1⟩).applies ⟨2026, 1, 1⟩
#guard !(Exemption.noLandBorder true).applies ⟨2026, 1, 1⟩

/-! ## Limits (Art. 4) -/

#guard limitMicro 2024 == referenceMicro
#guard limitMicro 2025 == 89336800
#guard limitMicro 2029 == 89336800
#guard limitMicro 2030 == 85690400
#guard limitMicro 2035 == 77941800
#guard limitMicro 2040 == 62900400
#guard limitMicro 2045 == 34640800
#guard limitMicro 2050 == 18232000

/-! ## GHG intensity (Annex I) -/

-- A heavy fuel oil with round factors (13,5 g WtT, 78 g TtW) and an e-methanol RFNBO
-- (1 g WtT, 2 g TtW).
def hfo : Fuel := ⟨980000000, 13500000, 78000000, false⟩
def eMethanol : Fuel := ⟨20000000, 1000000, 2000000, true⟩
#guard intensityMicro 2025 [⟨1000000000, 13500000, 78000000, false⟩] 0 0 == 91500000
-- Art. 5(1): the RFNBO counts double in 2025, not in 2034.
#guard intensityMicro 2025 [hfo, eMethanol] 0 0 == 87970588
#guard intensityMicro 2034 [hfo, eMethanol] 0 0 == 89730000
-- Annex I: with rotor sails giving PWind/PProp = 0,12, factor 0,97.
#guard windFactorBp 1200 == 9700
#guard intensityMicro 2034 [hfo, eMethanol] 0 1200 == 87038100
#guard windFactorBp 400 == 10000
#guard windFactorBp 2000 == 9500
-- Annex IV: OPS electricity adds to the energy, not to the emissions.
#guard totalEnergy [hfo, eMethanol] 5000000 == 1005000000

/-! ## Compliance balance and penalties (Annex IV, Art. 23) -/

-- A ship at 91,5 g using 1 000 million MJ in 2025: deficit of 2,1632 g/MJ.
def cb2025 : Int := balance (limitMicro 2025) 91500000 1000000000
#guard cb2025 == -2163200000000000
#guard isDeficit cb2025
-- Penalty: 2,1632e15 / (91,5e6 x 41 000) x 2 400 = EUR 1 383 894,44.
#guard penaltyOfBalance cb2025 91500000 == 138389444
-- Art. 23(2): second consecutive year times 1,1, third times 1,2.
#guard repeatPenalty 2 138389444 == 152228388
#guard repeatPenalty 3 138389444 == 166067332
-- A ship at 85 g in 2025 has a surplus and pays nothing.
#guard isSurplus (balance (limitMicro 2025) 85000000 1000000000)
#guard penaltyOfBalance (balance (limitMicro 2025) 85000000 1000000000) 85000000 == 0

-- Art. 5(3) and Annex IV: RFNBO 10 million MJ of 1 000 million MJ: balance -10 million MJ;
-- with a price difference of EUR 1 000 per tonne, penalty EUR 243 902,43.
#guard rfnboBalance 10000000 1000000000 == -10000000
#guard rfnboPenaltyCents (rfnboBalance 10000000 1000000000) 100000 == 24390243
#guard rfnboPenaltyCents (rfnboBalance 25000000 1000000000) 100000 == 0

-- Art. 5(3) to (5): 2031 share 0,5 %, early results 0,8 %: subtarget from 2034.
def lowUptake : RfnboMonitoring := ⟨50, 80, false⟩
#guard subtargetApplies lowUptake 2034
#guard !subtargetApplies lowUptake 2033
#guard !subtargetApplies ⟨120, 120, false⟩ 2034
#guard !subtargetApplies ⟨50, 250, false⟩ 2034
#guard !subtargetApplies ⟨50, 80, true⟩ 2034

/-! ## Banking and borrowing (Art. 20) -/

#guard borrowCap (limitMicro 2025) 1000000000 == 1786736000000000
-- The deficit of 2,1632e15 exceeds the cap: the ship may borrow 1,7e15 but not all of it.
#guard canBorrow cb2025 1700000000000000 (limitMicro 2025) 1000000000 false false
#guard !canBorrow cb2025 2163200000000000 (limitMicro 2025) 1000000000 false false
#guard !canBorrow cb2025 1700000000000000 (limitMicro 2025) 1000000000 true false
#guard !canBorrow cb2025 1700000000000000 (limitMicro 2025) 1000000000 false true
#guard repayment 1700000000000000 == 1870000000000000
-- Art. 20(4): no port call the following year: the avoided EUR 1 383 894,44 times 1,1.
#guard noCallPenalty 138389444 == 152228388
-- Art. 20(1): banking until the document is issued.
#guard canBank 5 false
#guard !canBank 5 true
#guard !canBank (-5) false

/-! ## Pooling (Art. 21) -/

-- A dual-fuel LNG ship with +3e14 pools with a ship at -1e14.
def lngShip : Member := ⟨9000001, 300000000000000, 200000000000000, true⟩
def oldShip : Member := ⟨9000002, -100000000000000, 0, true⟩
#guard poolTotal [lngShip, oldShip] == 200000000000000
#guard validPool [lngShip, oldShip]
-- Invalid: the deficit ship is made worse; the surplus ship ends in deficit; a lone ship.
def worsened : List Member :=
  [⟨9000001, 300000000000000, 400000000000000, true⟩, ⟨9000002, -100000000000000, -200000000000000, true⟩]
#guard !validPool worsened
#guard !validPool [⟨9000001, 300000000000000, -1, true⟩, ⟨9000002, -100000000000000, 200000000000001, true⟩]
#guard !validPool [lngShip]
-- Art. 21(1): the same ship in two pools.
#guard !noDoublePooling [[lngShip, oldShip], [oldShip, ⟨9000003, 5, 5, true⟩]]
#guard noDoublePooling [[lngShip, oldShip], [⟨9000003, 5, 5, true⟩, ⟨9000004, 5, 5, true⟩]]

/-! ## Zero emission at berth (Art. 6) and penalty (Art. 23(5)) -/

def boxAtAfirPort : BerthStay where
  kind := .containership
  afirPort := true
  quayHasOPS := true
  minutes := 370
#guard nonCompliant 2030 boxAtAfirPort false none
#guard !nonCompliant 2029 boxAtAfirPort false none
#guard !nonCompliant 2030 boxAtAfirPort true none
#guard !nonCompliant 2030 boxAtAfirPort false (some .gridRisk)
#guard !nonCompliant 2030 { boxAtAfirPort with minutes := 119 } false none
#guard !opsRequired 2030 { boxAtAfirPort with kind := .otherCargo }
-- Art. 6(2): a cruise ship in a non-AFIR port with OPS on the quay, from 2035.
def cruiseSmallPort : BerthStay where
  kind := .cruisePassenger
  afirPort := false
  quayHasOPS := true
  minutes := 600
#guard !opsRequired 2034 cruiseSmallPort
#guard opsRequired 2035 cruiseSmallPort
-- Art. 6(3): national decision applies 2030 to 2034.
#guard opsRequired 2032 { cruiseSmallPort with quayHasOPS := false, nationalDecision := true }
-- Art. 6(11): at anchorage only with a national decision.
#guard !opsRequired 2031 { boxAtAfirPort with atQuay := false }
#guard opsRequired 2031 { boxAtAfirPort with atQuay := false, anchorageDecision := true }

-- Art. 6(10): 35 calls allow 4 capped exceptions, 150 calls 10, 7 calls 1.
#guard cappedExceptionLimit 35 == 4
#guard cappedExceptionLimit 150 == 10
#guard cappedExceptionLimit 7 == 1
#guard OpsException.capped .gridRisk
#guard !OpsException.capped .emergency

-- Art. 8(3)(e): 40 000 kW of main engines give 10 000 kW by default.
#guard defaultPowerKW 40000 == 10000
-- Art. 23(5): 4 000 kW, 6 h 10 min rounded up to 7 h: EUR 42 000.
#guard opsPenaltyCents 4000 370 == 4200000
#guard opsPenaltyCents 4000 0 == 0

/-! ## Deadlines (Arts. 8, 15 to 26) -/

#guard reportDeadline 2025 == ⟨2026, 1, 31⟩
#guard verificationDeadline 2025 == ⟨2026, 3, 31⟩
#guard flexibilityDeadline 2025 == ⟨2026, 4, 30⟩
#guard deficitDate 2025 == ⟨2026, 6, 1⟩
#guard complianceDeadline 2025 == ⟨2026, 6, 30⟩
#guard reportDeadline 2025 < verificationDeadline 2025
#guard recordingDeadline 2025 < deficitDate 2025
#guard docValidUntil 2025 == ⟨2027, 6, 30⟩
-- Art. 26(1): notified 31 January 2027; one month ends on Sunday 28 February 2027, so the
-- application is in time on Monday 1 March 2027 (Reg 1182/71, Art. 3(4)).
#guard reviewDeadline [] ⟨2027, 1, 31⟩ == ⟨2027, 3, 1⟩
-- Art. 17(4): notified Wednesday 15 March 2028; 15 April 2028 is a Saturday: Monday 17 April.
#guard additionalCheckPayment [] ⟨2028, 3, 15⟩ == ⟨2028, 4, 17⟩
-- Art. 8(2): first call 15 October 2025, plan by Monday 15 December 2025.
#guard lateMonitoringPlan [] ⟨2025, 10, 15⟩ == ⟨2025, 12, 15⟩
#guard lateMonitoringPlan [] ⟨2024, 3, 1⟩ == ⟨2024, 8, 31⟩

/-! ## Document of compliance and enforcement (Arts. 22, 25) -/

#guard verifierIssues 0 0 true
#guard !verifierIssues (-1) 0 true
#guard !verifierIssues 10 1 true
#guard authorityIssues 138389444 138389444
#guard !authorityIssues 138389444 100000000
#guard enforcement 2 true false == .expulsion
#guard enforcement 2 false false == .none
#guard enforcement 3 false true == .flagDetention
#guard enforcement 1 true false == .none

end EuLaw.Transport.FuelEUMaritime.Tests
