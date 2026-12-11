import EuLawLean.Transport.MaritimeSingleWindow

/-!
# Regulation (EU) 2019/1239: concrete cases

Ships, IMO numbers, data element numbers, location codes and dates are invented illustrations.
-/

namespace EuLaw.Transport.MaritimeSingleWindow.Tests

open EuLaw.Time EuLaw.Transport.MaritimeSingleWindow

/-! ## Dates (Arts. 25 and 26) -/

#guard entryIntoForceDate == ⟨2019, 8, 14⟩
#guard applicationDate == ⟨2025, 8, 15⟩
-- Art. 25: Directive 2010/65 applies on 14 August 2025, this Regulation from the next day.
#guard dir2010_65Applies ⟨2025, 8, 14⟩
#guard !regulationApplies ⟨2025, 8, 14⟩
#guard !dir2010_65Applies ⟨2025, 8, 15⟩
#guard regulationApplies ⟨2025, 8, 15⟩
#guard construeReference "32010L0065" == "32019R1239"
#guard construeReference "32002L0059" == "32002L0059"

/-! ## Annex -/

#guard Obligation.temporaryStorage.code == "A7.3"
#guard Obligation.wasteReceipt.code == "A4.2"
#guard Obligation.fal5CrewList.code == "B5"
#guard (Obligation.national 3).code == "C"
#guard Obligation.healthDeclaration.part == .international
#guard Obligation.expandedInspection.part == .unionActs
#guard Obligation.expandedInspection.unionSource == some "Directive 2009/16/EC, Art. 9(1)"
#guard Obligation.exitSummary.isCustoms
#guard !Obligation.borderChecks.isCustoms
#guard Obligation.fal7DangerousGoods.unionSource == none

/-! ## Scope (Arts. 1 and 2) -/

-- A container ship calling at Rotterdam on 1 March 2026, subject to A1 and FAL 1 to FAL 5.
def containerShip : Ship :=
  ⟨true, [.portNotification, .fal1GeneralDeclaration, .fal2Cargo, .fal5CrewList]⟩
def rotterdamCall : PortCall := ⟨true, true⟩
#guard covered containerShip rotterdamCall ⟨2026, 3, 1⟩
-- Art. 26(2): the same call in July 2025 falls under Directive 2010/65.
#guard !covered containerShip rotterdamCall ⟨2025, 7, 1⟩
-- Art. 2(2): an inland barge is not a ship.
#guard !covered ⟨false, [.portNotification]⟩ rotterdamCall ⟨2026, 3, 1⟩
-- Art. 2(2): a seagoing craft subject to no Annex obligation is not a ship.
#guard !covered ⟨true, []⟩ rotterdamCall ⟨2026, 3, 1⟩
-- Art. 2(6): a call in a non-Union port is not a port call.
#guard !covered containerShip ⟨true, false⟩ ⟨2026, 3, 1⟩
-- Art. 2(15): a towage company provides port services.
#guard isPortServiceProvider [.towage]
#guard !isPortServiceProvider []

/-! ## Customs functionalities (Art. 26(3)) -/

#guard effectiveFrom .portNotification none == some applicationDate
#guard effectiveFrom .temporaryStorage none == none
#guard effectiveFrom .temporaryStorage (some ⟨2026, 6, 1⟩) == some ⟨2026, 6, 1⟩
-- Assumption 7: systems operational before application, effective from 15 August 2025.
#guard effectiveFrom .exitNotification (some ⟨2024, 6, 3⟩) == some applicationDate
#guard !reportableOn .customsArrival (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩
#guard reportableOn .customsArrival (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩
#guard reportableOn .fal6PassengerList none ⟨2025, 8, 15⟩

/-! ## Data set (Arts. 3 and 4) -/

-- Art. 3(3): a request of 31 January 2026 is decided by 30 April 2026.
#guard requestDecisionDeadline ⟨2026, 1, 31⟩ == ⟨2026, 4, 30⟩
#guard !newNationalObligationLawful true true false
#guard newNationalObligationLawful true true true
-- Art. 4(3): two amendments eleven months apart need a justification.
#guard !amendmentFrequencyOk (some ⟨2025, 3, 1⟩) ⟨2026, 2, 1⟩ false
#guard amendmentFrequencyOk (some ⟨2025, 3, 1⟩) ⟨2026, 2, 1⟩ true
#guard amendmentFrequencyOk (some ⟨2025, 3, 1⟩) ⟨2026, 3, 1⟩ false
#guard amendmentFrequencyOk none ⟨2026, 3, 1⟩ false

-- Art. 4(4): exceptional data elements asked from 10 January 2026.
def storm : ExceptionalRequest := { start := ⟨2026, 1, 10⟩ }
#guard storm.mayAsk ⟨2026, 4, 9⟩
#guard !storm.mayAsk ⟨2026, 4, 10⟩
#guard !storm.mayAsk ⟨2026, 1, 9⟩
-- Two further periods: until 9 October 2026.
def stormExtended : ExceptionalRequest := { start := ⟨2026, 1, 10⟩, extensions := 2 }
#guard stormExtended.mayAsk ⟨2026, 10, 9⟩
#guard !stormExtended.mayAsk ⟨2026, 10, 10⟩
-- A third extension is not available.
def stormThree : ExceptionalRequest := { start := ⟨2026, 1, 10⟩, extensions := 3 }
#guard !stormThree.mayAsk ⟨2026, 2, 1⟩
-- Inclusion request on 9 September 2026: in time; on 15 September 2026: late.
def stormTimely : ExceptionalRequest where
  start := ⟨2026, 1, 10⟩
  extensions := 2
  inclusionRequest := some ⟨2026, 9, 9⟩
  decision := some ⟨2026, 12, 1⟩
  positive := true
  implemented := some ⟨2027, 3, 1⟩
#guard stormTimely.requestInTime
#guard stormTimely.mayAsk ⟨2026, 11, 30⟩
#guard stormTimely.mayAsk ⟨2027, 2, 28⟩
#guard !stormTimely.mayAsk ⟨2027, 3, 1⟩
def stormRefused : ExceptionalRequest := { stormTimely with positive := false }
#guard stormRefused.mayAsk ⟨2026, 11, 30⟩
#guard !stormRefused.mayAsk ⟨2026, 12, 2⟩
def stormLate : ExceptionalRequest := { stormExtended with inclusionRequest := some ⟨2026, 9, 15⟩ }
#guard !stormLate.requestInTime
#guard !stormLate.mayAsk ⟨2026, 10, 20⟩
-- Pending decision after a timely request: the Member State may keep asking.
def stormPending : ExceptionalRequest := { stormExtended with inclusionRequest := some ⟨2026, 9, 1⟩ }
#guard stormPending.mayAsk ⟨2027, 1, 15⟩

/-! ## Maritime National Single Window (Art. 5) -/

#guard mustEstablishWindow true
#guard !mustEstablishWindow false
-- Art. 5(3)(d): helpdesk from 15 August 2025 to 14 August 2026.
#guard helpdeskRequired ⟨2025, 8, 15⟩
#guard helpdeskRequired ⟨2026, 8, 14⟩
#guard !helpdeskRequired ⟨2026, 8, 15⟩
#guard !helpdeskRequired ⟨2025, 8, 14⟩

def windowNoHelpdesk : Window :=
  ⟨true, true, true, true, false, true, true, true, true⟩
#guard !windowNoHelpdesk.compliant ⟨2025, 9, 1⟩
#guard windowNoHelpdesk.compliant ⟨2026, 9, 1⟩
def windowNoAddress : Window := { windowNoHelpdesk with helpdesk := true, uniformAddress := false }
#guard !windowNoAddress.compliant ⟨2026, 9, 1⟩

-- Art. 5(6): data set elements 1 to 10; the Member State requires 1, 2 and 3.
def dataSet : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
#guard mustAccept dataSet [1, 2, 3] [1, 2, 3]
#guard mustAccept dataSet [1, 2, 3] [1, 2, 3, 7]
#guard !mustAccept dataSet [1, 2, 3] [1, 2]
#guard !mustAccept dataSet [1, 2, 3] [1, 2, 3, 99]
#guard toProcess [1, 2, 3] [1, 2, 3, 7] == [1, 2, 3]

-- Art. 5(5): nationally pre-defined subset {1, 4} shared with the mooring company.
#guard sharedWithPortServices [1, 4] [1, 2, 3, 4] true == [1, 4]
#guard sharedWithPortServices [1, 4] [1, 2, 3, 4] false == []

-- Art. 5(7): storage until 31 December 2026, then deletion.
#guard mayStore ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩
#guard !mayStore ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩
-- Art. 5(8): times of a ship with sensitive cargo are not published.
#guard mustPublishTimes false
#guard !mustPublishTimes true

/-! ## Channels (Art. 7) -/

def strictPolicy : ChannelPolicy := {}
def outagePolicy : ChannelPolicy := { systemFailure := true, usesAlternative := true }
#guard mayUse strictPolicy .gui
#guard mayUse strictPolicy (.dataServiceProvider true)
#guard !mayUse strictPolicy (.dataServiceProvider false)
#guard !mayUse strictPolicy .other
#guard mayUse { allowsOther := true } .other
#guard !mayUse strictPolicy .alternative
#guard mayUse outagePolicy .alternative
#guard Channel.other.voluntary
#guard !Channel.hrim.voluntary

/-! ## Once-only principle (Art. 8) -/

#guard !onceOnlyRespected (fun _ => false) [1, 2, 1]
#guard onceOnlyRespected (fun e => e == 1) [1, 2, 1]
#guard onceOnlyRespected (fun _ => false) [1, 2, 3]
-- Departure from Antwerp, next call Hamburg: element 2 is customs information.
#guard availableAtArrival [1, 2, 3, 4] [1, 2, 5] [2] false false == [1]
#guard availableAtArrival [1, 2, 3, 4] [1, 2, 5] [2] false true == [1, 2]
-- A call at a non-Union port on the voyage breaks the reuse.
#guard availableAtArrival [1, 2, 3, 4] [1, 2, 5] [2] true true == []
#guard stillToProvide [1, 2, 3] [1] == [2, 3]

/-! ## Ship database (Arts. 8(2) and 14) -/

def bulker : ShipRecord := ⟨9123456, "Nordic Star", [.statistics]⟩
def bulkerRenamed : ShipRecord := ⟨9123456, "Baltic Star", [.statistics]⟩
def tanker : ShipRecord := ⟨9654321, "Aegean Spirit", []⟩
def db1 : List ShipRecord := recordShip (recordShip [] bulker) tanker
#guard lookupShip db1 9123456 == some bulker
#guard lookupShip db1 1111111 == none
#guard exemptionRecorded db1 9123456 .statistics
#guard !exemptionRecorded db1 9654321 .statistics
-- A later record replaces the earlier one.
#guard lookupShip (recordShip db1 bulkerRenamed) 9123456 == some bulkerRenamed
#guard (recordShip db1 bulkerRenamed).length == 2

/-! ## Common services (Arts. 12 to 17) -/

#guard mayAccess true (fun (n : Nat) => n == 1) 1
#guard !mayAccess true (fun (n : Nat) => n == 1) 2
#guard !mayAccess false (fun (_ : Nat) => true) 1
#guard !addressingServiceMayBeDeveloped false
-- Art. 15: location codes checked against the reference list.
#guard notInReference ["NLRTM", "DEHAM"] ["NLRTM", "XXABC"] == ["XXABC"]
-- Art. 16(4): UN numbers checked against the hazmat database.
#guard notInReference [1203, 1993] [1203, 2794] == [2794]
#guard notInReference [1203, 1993] [1993] == []
-- Art. 17(1): names of ill persons are not stored.
def mdh : HealthDeclaration := ⟨9123456, 2, ["A. Crew", "B. Crew"]⟩
#guard mdh.stored == ⟨9123456, 2, []⟩

/-! ## Implementing and delegated acts (Arts. 19, 22, 23) -/

#guard ImplementingAct.art6_1.firstDeadline == some ⟨2021, 8, 15⟩
#guard ImplementingAct.art13_2.firstDeadline == some ⟨2024, 8, 15⟩
#guard ImplementingAct.art8_5.firstDeadline == none
#guard delegationPeriodEnd 0 == ⟨2023, 8, 14⟩
#guard delegationReportDeadline 1 == ⟨2026, 11, 14⟩
#guard oppositionDeadline 1 == ⟨2027, 5, 14⟩
-- Art. 23(6): notified on 10 March 2026.
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false false ⟨2026, 5, 10⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false false ⟨2026, 5, 11⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ true false false ⟨2026, 5, 11⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ true false false ⟨2026, 7, 11⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false true ⟨2026, 3, 20⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false true true ⟨2026, 9, 1⟩
-- Art. 19: plan adopted 1 February 2026 covers until 1 August 2027, revised by 1 February 2027.
#guard mipHorizonEnd ⟨2026, 2, 1⟩ == ⟨2027, 8, 1⟩
#guard mipRevisionDue ⟨2026, 2, 1⟩ == ⟨2027, 2, 1⟩
-- Art. 22: a report without the Art. 7 indicator is incomplete.
#guard reportComplete [.hrimUse, .guiUse, .otherMeansUse]
#guard !reportComplete [.hrimUse, .guiUse]
#guard reviewDeadline == ⟨2027, 8, 15⟩

end EuLaw.Transport.MaritimeSingleWindow.Tests
