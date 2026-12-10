import EuLawLean.AirPassenger.Reg261.Extraordinary
import EuLawLean.AirPassenger.Reg261.Downgrading

/-!
# Regulation (EC) No 261/2004: concrete cases for assistance and the Art. 5(3) defence

Distances are approximate great-circle distances. Prices are in euro cents.
-/

namespace EuLaw.AirPassenger.Reg261.AssistanceTests

open EuLaw.AirPassenger

/-- Paris to Rome, about 1100 km. -/
def parisRome : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 1100 }

/-- Paris to New York, about 5800 km, non-EU carrier. -/
def parisNewYork : Flight :=
  { departure := .memberState, arrival := .thirdCountry, euCarrier := false, distance := 5800 }

/-- A 6000 km flight from a Member State to a third country (e.g. Frankfurt to Dubai area). -/
def longHaul6000 : Flight :=
  { departure := .memberState, arrival := .thirdCountry, euCarrier := true, distance := 6000 }

/-- Paris to Saint-Denis (Reunion, a French overseas department), about 9350 km. -/
def parisReunion : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 9350 }

/-- New York to Paris on a non-EU carrier: outside Art. 3. -/
def newYorkParisNonEU : Flight :=
  { departure := .thirdCountry, arrival := .memberState, euCarrier := false, distance := 5800 }

def allOptions : List Article8Option := [.reimbursement, .reroutingEarliest, .reroutingLater]

/-! ## Paris to Rome cancelled the day before because of a bird strike

Notified one day ahead, rerouting the next day; the carrier took all reasonable measures. -/

def birdStrikeCancellation : Event := .cancellation 1 none true

#guard (assess parisRome birdStrikeCancellation (some .birdStrike) true).compensation == 0
#guard (assess parisRome birdStrikeCancellation (some .birdStrike) true).article8 == allOptions
#guard (assess parisRome birdStrikeCancellation (some .birdStrike) true).care ==
  ⟨true, true, true, true⟩
-- Pešková, point 3: without the reasonable measures, compensation is owed.
#guard (assess parisRome birdStrikeCancellation (some .birdStrike) false).compensation == 250
-- Same cancellation with a rerouting the same day: meals and calls, no hotel.
#guard (assess parisRome (.cancellation 1 none false) (some .birdStrike) true).care ==
  ⟨true, true, false, false⟩

/-! ## Paris to New York, 5 hours late -/

def nyFiveHours : Event := .delay (hours 5) (hours 5) false

#guard (assess parisNewYork nyFiveHours none true).article8 == [.reimbursement]
#guard (assess parisNewYork nyFiveHours none true).care == ⟨true, true, false, false⟩
#guard (assess parisNewYork nyFiveHours none true).compensation == 600
-- Four hours: meals (Art. 6(1)(c) threshold) but no reimbursement yet (Art. 6(1)(iii)).
#guard (care parisNewYork (.delay (hours 4) (hours 4) false)).meals
#guard article8Options parisNewYork (.delay (hours 4) (hours 4) false) == []
-- One minute under four hours: no care on a long-haul flight...
#guard care parisNewYork (.delay (hours 4 - 1) (hours 4 - 1) false) == Care.none
-- ...whereas two hours suffice on Paris-Rome (Art. 6(1)(a)).
#guard (care parisRome (.delay (hours 2) (hours 2) false)).meals
-- Overnight delay: hotel and transport (Art. 6(1)(ii)).
#guard (care parisNewYork (.delay (hours 10) (hours 10) true)).hotel
-- Outside the scope of Art. 3 nothing is owed.
#guard (assess newYorkParisNonEU nyFiveHours none false).care == Care.none
#guard (assess newYorkParisNonEU nyFiveHours none false).article8 == []

/-! ## Downgrading -/

/-- Business to economy on 6000 km, the flight's fare (2000 euros) shown on the ticket. -/
def ticket6000 : DowngradeTicket :=
  { fare := 200000, flightFare := some 200000, classDependentCharges := 0,
    flightDistance := 6000, totalDistance := 6000 }

#guard downgradeReimbursement longHaul6000 false .business .economy ticket6000 == 150000
-- Upgrade: nothing to reimburse, no supplement.
#guard downgradeReimbursement longHaul6000 false .economy .business ticket6000 == 0
#guard upgradeSupplement .economy .business == 0

/-- *Mennens*: a 12000 km return ticket for 3000 euros, flight price not shown, plus 100 euros of
    charges that depend on the class (counted) and taxes that do not (left out). -/
def mennensTicket : DowngradeTicket :=
  { fare := 300000, flightFare := none, classDependentCharges := 10000,
    flightDistance := 6000, totalDistance := 12000 }

#guard mennensTicket.price == 160000
#guard downgradeReimbursement longHaul6000 false .first .business mennensTicket == 120000

-- Paris-Reunion: intra-Community, but 75 % as a French overseas department flight.
#guard downgradePercent parisReunion true == 75
#guard downgradePercent parisReunion false == 50
-- Short haul: 30 %.
#guard downgradeReimbursement parisRome false .business .economy
  { ticket6000 with fare := 40000, flightFare := some 40000 } == 12000

/-! ## Reimbursement under Art. 8(1)(a) -/

/-- Outbound flown, return cancelled; the trip still makes sense: only the return is refunded. -/
def returnTrip (purpose : Bool) : Booking :=
  { legs := [⟨15000, true⟩, ⟨15000, false⟩], stillServesPurpose := purpose }

#guard refundAmount (returnTrip true) == 15000
#guard !returnFlightOwed (returnTrip true)
-- First leg of a connection flown, connection cancelled, journey pointless: all refunded,
-- with a return flight to the first point of departure.
#guard refundAmount (returnTrip false) == 30000
#guard returnFlightOwed (returnTrip false)
-- Art. 8(2): package traveller refunded under the package travel directive.
#guard !reimbursementUnderRegulation true true

/-! ## Other causes -/

-- Technical problem: compensation owed even with all reasonable measures (Wallentin-Hermann).
#guard (assess parisRome (.cancellation 1 none false) (some .technicalProblem) true).compensation
  == 250
-- Volcanic ash (McDonagh): no compensation, but full care including the hotel.
#guard (assess parisRome (.cancellation 0 none true) (some .volcanicAirspaceClosure) true)
  == { compensation := 0, article8 := allOptions, care := ⟨true, true, true, true⟩ }
-- Bird strike on the previous rotation (LE v TAP, point 2): only with a direct causal link.
#guard (assess parisRome (.delay (hours 4) (hours 4) false)
  (some (.previousRotation .birdStrike true)) true).compensation == 0
#guard (assess parisRome (.delay (hours 4) (hours 4) false)
  (some (.previousRotation .birdStrike false)) true).compensation == 250
-- Strikes: own staff (Airhelp v SAS) and wildcat (Krüsemann) are no defence.
#guard (assess parisRome (.cancellation 2 none false) (some .ownStaffUnionStrike) true).compensation
  == 250
#guard (assess parisRome (.cancellation 2 none false) (some .wildcatStrike) true).compensation
  == 250
-- Petrol on the runway: from another aircraft (Moens) yes, from the carrier's own aircraft no.
#guard (Cause.runwayFuelSpill false).isExtraordinary
#guard !(Cause.runwayFuelSpill true).isExtraordinary
-- Denied boarding: Art. 5(3) does not apply.
#guard (assess parisRome (.deniedBoarding false) (some .birdStrike) true).compensation == 250
-- Volunteers: Art. 8 only.
#guard assess parisRome .volunteered none false ==
  { compensation := 0, article8 := allOptions, care := Care.none }

#guard Cause.birdStrike.reference.ecli == "ECLI:EU:C:2017:342"

end EuLaw.AirPassenger.Reg261.AssistanceTests
