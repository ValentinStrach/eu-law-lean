import EuLawLean.Energy.REMITReporting

/-!
# Tests: REMIT data reporting, Implementing Regulation (EU) 2026/256

Worked cases for the application dates (Art. 17), the classification of transactions
(Arts. 3 to 5), registration and records (Arts. 4(10), 4(11), 5(2), 5(3)), deadlines (Arts. 4
and 10), channels (Arts. 8 and 9), exposure reports (Art. 6), the Annex tables (Art. 7),
fundamental data (Arts. 11 and 12) and the transition from Regulation 1348/2014 (Art. 16).
Holidays are empty unless stated.
-/

namespace EuLaw.Energy.REMITReportingTests

open EuLaw.Time EuLaw.Energy.REMITReporting

/-! ## Art. 17: application dates -/

#guard entryIntoForce == ⟨2026, 4, 29⟩
#guard applicationDate (.at 5 1) == ⟨2026, 4, 29⟩
#guard applicationDate (.at 6 1) == ⟨2027, 1, 1⟩
#guard applicationDate (.at 3 0) == ⟨2027, 10, 29⟩
#guard applicationDate .annex == ⟨2027, 10, 29⟩
#guard applicationDate (.at 4 2) == ⟨2027, 10, 29⟩
#guard applicationDate (.at 4 4) == ⟨2028, 4, 29⟩
#guard applicationDate (.at 13 2) == ⟨2028, 4, 29⟩
#guard applicationDate (.at 13 1) == ⟨2026, 4, 29⟩
#guard applicationDate (.at 4 8) == ⟨2028, 7, 1⟩
#guard applicationDate (.at 4 9) == ⟨2026, 4, 29⟩
#guard guidanceDeadline (.at 6 1) == some ⟨2026, 10, 29⟩
#guard guidanceDeadline (.at 4 8) == some ⟨2027, 10, 29⟩
#guard guidanceDeadline (.at 12 9) == some ⟨2027, 4, 29⟩
#guard guidanceDeadline .annex == none
#guard guidanceDeadline (.at 13 2) == none
#guard applies (.at 3 0) ⟨2027, 10, 28⟩ == false
#guard applies (.at 3 0) ⟨2027, 10, 29⟩ == true

/-! ## Arts. 3 to 5: classification -/

/-- A day-ahead power trade on an exchange (standard contract concluded on an OMP), Friday
    3 November 2028. -/
def dayAhead : Transaction :=
  { commodity := .electricity, type := .supply, standard := true, onOMP := true,
    date := ⟨2028, 11, 3⟩ }

/-- A bilateral non-standard gas supply contract concluded off-exchange. -/
def otcGas : Transaction :=
  { commodity := .naturalGas, type := .supply, date := ⟨2028, 3, 14⟩ }

/-- A steel plant supplied with electricity, one unit of 700 GWh/year, bilateral contract. -/
def steelPlant : Transaction :=
  { commodity := .electricity, type := .supply, consumptionUnit := some 700,
    plants := [⟨700, false⟩], date := ⟨2028, 3, 15⟩ }

/-- aFRR balancing services sold to a TSO in January 2029. -/
def afrr : Transaction :=
  { commodity := .electricity, type := .supply, category := .balancingService,
    date := ⟨2029, 1, 20⟩ }

/-- A two-year gas storage capacity booked at the SSO's primary auction. -/
def storage24 : Transaction :=
  { commodity := .naturalGas, type := .storage, durationMonths := 24, date := ⟨2028, 5, 10⟩ }

/-- A six-month gas storage contract. -/
def storage6 : Transaction := { storage24 with durationMonths := 6 }

/-- Hydrogen from a 40 MW electrolyser delivered to an industrial buyer. -/
def h2Small : Transaction :=
  { commodity := .hydrogen, type := .supply, producedByMW := some 40, date := ⟨2028, 9, 1⟩ }

/-- Hydrogen from a 60 MW electrolyser. -/
def h2Large : Transaction := { h2Small with producedByMW := some 60 }

/-- Hydrogen supplied to a 300 GWh/year unit of a customer whose plants exceed 600 GWh with a
    joint price influence. -/
def h2SmallUnit : Transaction :=
  { commodity := .hydrogen, type := .supply, consumptionUnit := some 300,
    plants := [⟨300, true⟩, ⟨500, true⟩], date := ⟨2028, 9, 1⟩ }

/-- An 8 MW wind farm selling its physical output bilaterally. -/
def smallWind : Transaction :=
  { commodity := .electricity, type := .supply, producedByMW := some 8, date := ⟨2028, 2, 1⟩ }

/-- A capacity mechanism auction award. -/
def capacity : Transaction :=
  { commodity := .electricity, type := .supply, category := .capacityMechanism,
    date := ⟨2028, 12, 5⟩ }

/-- A cross-zonal electricity capacity right bought at the TSO's auction (standard). -/
def ftr : Transaction :=
  { commodity := .electricity, type := .transportation, standard := true, onOMP := true,
    date := ⟨2028, 6, 1⟩ }

#guard dayAhead.regime == .continuous
#guard otcGas.regime == .continuous
#guard steelPlant.regime == .semiannual
#guard { steelPlant with onOMP := true }.regime == .continuous
#guard afrr.regime == .monthlyBalancing
#guard { afrr with commodity := .naturalGas }.regime == .onRequest .gasBalancing
#guard storage24.regime == .monthlyGasStorage 5
#guard { storage24 with primaryAllocation := false }.regime == .monthlyGasStorage 6
#guard { storage6 with derivative := true }.regime == .monthlyGasStorage 7
#guard storage6.regime == .onRequest .gasStorage
#guard h2Small.regime == .exemptHydrogen .smallFacility
#guard h2Large.regime == .annualHydrogen
#guard h2SmallUnit.regime == .exemptHydrogen .smallConsumptionUnit
#guard smallWind.regime == .onRequest .smallElectricity
#guard { smallWind with onOMP := true }.regime == .continuous
#guard { smallWind with producedByMW := some 11 }.regime == .continuous
#guard capacity.regime == .annualCapacity
#guard ftr.regime == .continuous
-- A gas field of 20 MW selling off-exchange: request only (Art. 5(1)(c)); 21 MW: continuous.
#guard ({ otcGas with producedByMW := some 20 }).regime == .onRequest .smallGas
#guard ({ otcGas with producedByMW := some 21 }).regime == .continuous
-- Hydrogen before 5 February 2025 is outside REMIT.
#guard ({ h2Large with date := ⟨2025, 2, 4⟩ }).regime == .notReportable
-- Storage of electricity before REMIT II (7 May 2024) is outside REMIT.
#guard ({ dayAhead with type := .storage, date := ⟨2024, 5, 6⟩ }).regime == .notReportable

/-! ## Duties over time -/

#guard dayAhead.dutyOn ⟨2028, 11, 3⟩ == true
#guard { dayAhead with date := ⟨2027, 6, 1⟩ }.dutyOn ⟨2027, 6, 1⟩ == false
#guard steelPlant.dutyOn ⟨2027, 11, 2⟩ == true
#guard afrr.dutyOn ⟨2028, 4, 28⟩ == false
#guard afrr.dutyOn ⟨2028, 4, 29⟩ == true
#guard h2Large.dutyOn ⟨2028, 6, 30⟩ == false
#guard h2Large.dutyOn ⟨2028, 7, 1⟩ == true
#guard smallWind.dutyOn ⟨2029, 1, 1⟩ == false

/-! ## Registration and records -/

#guard registrationRequired [h2Small, smallWind] == false
#guard registrationRequired [h2SmallUnit] == true
#guard registrationRequired [{ otcGas with intragroup := true }] == true
#guard recordsUntil steelPlant == some ⟨2033, 3, 15⟩
#guard recordsUntil h2Small == none
#guard recordsUntil dayAhead == none

/-! ## Deadlines -/

-- Art. 10(1): two working days: Friday 3 November 2028 to Tuesday 7 November.
#guard continuousDeadline [] dayAhead dayAhead.date == some (Date.toDays ⟨2028, 11, 7⟩)
-- Art. 10(3): ten working days for a non-standard contract.
#guard continuousDeadline [] { dayAhead with standard := false } dayAhead.date ==
  some (Date.toDays ⟨2028, 11, 17⟩)
-- Art. 10(6): LNG market data, as close to real time as possible.
#guard continuousDeadline [] { otcGas with category := .lngMarketData } otcGas.date == none
#guard steelPlant.regime.periodicDeadline steelPlant.date == some ⟨2028, 7, 31⟩
#guard steelPlant.regime.periodicDeadline ⟨2028, 9, 15⟩ == some ⟨2029, 1, 31⟩
#guard afrr.regime.periodicDeadline afrr.date == some ⟨2029, 3, 31⟩
#guard storage24.regime.periodicDeadline storage24.date == some ⟨2028, 6, 30⟩
#guard capacity.regime.periodicDeadline capacity.date == some ⟨2029, 1, 31⟩
#guard h2Large.regime.periodicDeadline h2Large.date == some ⟨2029, 1, 31⟩
-- Balancing transactions of December are due by the end of February (leap year 2028).
#guard afrr.regime.periodicDeadline ⟨2027, 12, 10⟩ == some ⟨2028, 2, 29⟩

/-! ## Channels -/

#guard dayAhead.channel .none == .omp
#guard dayAhead.channel .none true == .tradeMatchingSystem
#guard otcGas.channel .none == .marketParticipant
#guard otcGas.channel .emir == .tradeRepository
#guard otcGas.channel .mifirARM == .approvedReportingMechanism
#guard reportComplete 2 2 == true
#guard reportComplete 2 1 == false
#guard throughRRM (.at 13 2) == false

/-! ## Exposure (Art. 6) -/

#guard firstReferencePeriod.due == ⟨2027, 10, 31⟩
#guard (⟨2027, 4⟩ : Quarter).due == ⟨2028, 1, 31⟩
#guard (⟨2027, 3⟩ : Quarter).horizonEnd == ⟨2029, 3, 31⟩
#guard (⟨2027, 2⟩ : Quarter).reported == false
#guard (⟨2027, 3⟩ : Quarter).reported == true
#guard (⟨2028, 1⟩ : Quarter).reported == true
#guard mustReportExposure false [400000, -400000] == true
#guard mustReportExposure false [100000, 100000, 100000, 100000, 100000] == false
#guard mustReportExposure false [100000, 100000, 100000, 100000, 100000, 100000] == true
#guard mustReportExposure true [5000000] == false

/-! ## Tables (Art. 7) -/

#guard dayAhead.table false false == some 1
#guard otcGas.table false false == some 2
#guard otcGas.table false true == some 1
#guard ftr.table false false == some 3
#guard { ftr with commodity := .naturalGas }.table false false == some 4
#guard dayAhead.table true false == some 5
#guard h2Large.table false false == none
#guard hydrogenReportComplete
  [.registrationCode, .timestamp, .priceQuantity, .deliveryPoint, .tradedContract] [] == true
#guard hydrogenReportComplete
  [.registrationCode, .timestamp, .priceQuantity, .deliveryPoint, .tradedContract]
  [.hydrogenType] == false

/-! ## Fundamental data (Arts. 11 and 12) -/

/-- Christmas holidays of the Agency in 2027 (illustrative). -/
def xmas : List Date := [⟨2027, 12, 24⟩, ⟨2027, 12, 27⟩]

-- Old Art. 9(9) (kept until 28 April 2028): following working day, over the holidays.
#guard fundamentalDeadline xmas .storagePerParticipant ⟨2027, 12, 23⟩ ==
  some (Date.toDays ⟨2027, 12, 28⟩)
-- Art. 12(9) from 29 April 2028: two working days (Monday 1 May 2028 to Wednesday 3 May).
#guard fundamentalDeadline [] .storagePerParticipant ⟨2028, 5, 1⟩ ==
  some (Date.toDays ⟨2028, 5, 3⟩)
#guard fundamentalDeadline [] .imbalanceSettlement ⟨2028, 5, 15⟩ ==
  some (Date.toDays ⟨2028, 8, 31⟩)
#guard fundamentalDeadline [] .lngPlanned ⟨2028, 6, 10⟩ == some (Date.toDays ⟨2028, 5, 31⟩)
#guard fundamentalDeadline [] .entsoeData ⟨2028, 6, 10⟩ == none
#guard Fundamental.reporter .lngCargo == .lngSystemOperator
#guard inDisaggregatedData 150 == true

/-! ## Transition (Art. 16) -/

#guard OldProvision.art3.appliesOn ⟨2027, 10, 28⟩ == true
#guard OldProvision.art3.appliesOn ⟨2027, 10, 29⟩ == false
#guard OldProvision.art9_9.appliesOn ⟨2028, 4, 28⟩ == true
#guard OldProvision.other.appliesOn ⟨2026, 4, 29⟩ == false
#guard rulesFor true (some ⟨2027, 11, 15⟩) == .new
#guard rulesFor true (some ⟨2027, 9, 15⟩) == .old
#guard rulesFor false none == .new
#guard insideInformationToAgency ⟨2028, 1, 1⟩ == .reportingPerson
#guard insideInformationToAgency ⟨2028, 4, 29⟩ == .iip
-- Art. 16(3): backloading ends 27 January 2028 (Art. 4(2)), 28 July 2028 (Art. 4(3) to (7))
-- and 29 September 2028 (Art. 4(8)).
#guard backloadingDeadline [] 2 == Date.toDays ⟨2028, 1, 27⟩
#guard backloadingDeadline [] 4 == Date.toDays ⟨2028, 7, 28⟩
#guard backloadingDeadline [] 8 == Date.toDays ⟨2028, 9, 29⟩
-- A balancing contract concluded in 2027 and outstanding on 29 April 2028 is backloaded.
#guard mustBackload { afrr with date := ⟨2027, 6, 1⟩ } true false == true
#guard mustBackload afrr true false == false
#guard mustBackload dayAhead true false == false

end EuLaw.Energy.REMITReportingTests
