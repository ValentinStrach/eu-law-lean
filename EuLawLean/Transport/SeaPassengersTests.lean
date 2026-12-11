import EuLawLean.Transport.SeaPassengers

/-!
# Regulation (EU) No 1177/2010: concrete cases

Routes and durations are realistic but approximate; carriers are hypothetical.
-/

namespace EuLaw.Transport.SeaPassengers.Tests

open EuLaw.Time
open EuLaw.Transport.SeaPassengers

/-- A large ro-pax ferry. -/
def ferry : Ship := { certifiedPassengers := 2000, operatingCrew := 60 }

/-- Helsinki to Tallinn, about 80 km, carrier established in a Member State. -/
def helsinkiTallinn : Service :=
  { kind := .passengerService, embarkation := .memberState, disembarkation := .memberState,
    carrierEstablishedInEU := true, ship := ferry, distanceMetres := 80000 }

/-- Dover to Calais, carrier established outside the Union. -/
def doverCalais : Service :=
  { kind := .passengerService, embarkation := .thirdCountry, disembarkation := .memberState,
    carrierEstablishedInEU := false, ship := ferry, distanceMetres := 40000 }

/-- Calais to Dover, the same carrier. -/
def calaisDover : Service :=
  { doverCalais with embarkation := .memberState, disembarkation := .thirdCountry }

/-- A Rhine cruise embarking in Basel (Switzerland). -/
def baselCruise : Service :=
  { kind := .cruise, embarkation := .thirdCountry, disembarkation := .memberState,
    carrierEstablishedInEU := true, ship := { certifiedPassengers := 180, operatingCrew := 40 },
    distanceMetres := 800000 }

/-- The same cruise embarking in Cologne. -/
def cologneCruise : Service := { baselCruise with embarkation := .memberState }

/-- A lake boat certified for 12 passengers. -/
def lakeBoat : Service :=
  { helsinkiTallinn with ship := { certifiedPassengers := 12, operatingCrew := 4 } }

/-- A river crossing of 300 metres. -/
def riverCrossing : Service := { helsinkiTallinn with distanceMetres := 300 }

/-- A ferry with an operating crew of three. -/
def smallCrew : Service :=
  { helsinkiTallinn with ship := { certifiedPassengers := 100, operatingCrew := 3 } }

/-- A historic paddle steamer certified for 30 passengers. -/
def steamer : Service :=
  { helsinkiTallinn with
    ship := { certifiedPassengers := 30, operatingCrew := 5, historic := true } }

/-- A historic steamer certified for 200 passengers: not excluded. -/
def bigSteamer : Service :=
  { helsinkiTallinn with
    ship := { certifiedPassengers := 200, operatingCrew := 8, historic := true } }

/-- A sailing ship without engine certified for 100 passengers. -/
def sailingShip : Service :=
  { helsinkiTallinn with
    ship := { certifiedPassengers := 100, operatingCrew := 10, mechanicallyPropelled := false } }

/-- A sightseeing tour. -/
def harbourTour : Service := { helsinkiTallinn with kind := .excursion }

/-- A small seagoing domestic ferry exempted by its Member State under Art. 2(3). -/
def islandFerry : Service := { helsinkiTallinn with art2_3Exempted := true }

/-- The same ferry, also operated under a public service contract exempted under Art. 2(4). -/
def pscIslandFerry : Service := { islandFerry with art2_4Exempted := true }

def day2026 : Date := ⟨2026, 12, 11⟩

-- Art. 2(1)(a), (b): both directions across the Channel are covered; the non-EU carrier is a
-- Union carrier under Art. 3(e) because it serves Calais.
#guard applies helsinkiTallinn day2026
#guard applies doverCalais day2026
#guard applies calaisDover day2026
#guard unionCarrier doverCalais
-- Art. 2(1)(c): cruises only from a port in a Member State.
#guard !applies baselCruise day2026
#guard applies cologneCruise day2026
-- Art. 2(2): exclusions.
#guard !applies lakeBoat day2026
#guard !applies riverCrossing day2026
#guard !applies smallCrew day2026
#guard !applies steamer day2026
#guard applies bigSteamer day2026
#guard !applies sailingShip day2026
#guard !applies harbourTour day2026
-- Art. 31: not before 18 December 2012.
#guard !applies helsinkiTallinn ⟨2012, 12, 17⟩
#guard applies helsinkiTallinn ⟨2012, 12, 18⟩
-- Art. 2(3): the exemption ran out on 18 December 2014.
#guard !applies islandFerry ⟨2014, 12, 17⟩
#guard applies islandFerry ⟨2014, 12, 18⟩
-- Art. 2(4): a public service exemption has no end date.
#guard !applies { helsinkiTallinn with art2_4Exempted := true } day2026
#guard !applies pscIslandFerry day2026

-- Art. 4(2): same price for all nationalities, unless a social tariff.
#guard tariffsNonDiscriminatory false [3500, 3500, 3500]
#guard !tariffsNonDiscriminatory false [3500, 4200]
#guard tariffsNonDiscriminatory true [3500, 1500]

-- Art. 6: a clause capping compensation at EUR 5 does not reduce EUR 20 owed.
#guard owedDespiteClause 2000 (some 500) == 2000

-- Arts. 7 and 8: refusals.
#guard !refusalPermitted .disabilityAsSuch
#guard refusalPermitted .safetyRequirements
#guard accompanyingPersonFare .passengerService 5000 == 0
#guard accompanyingPersonFare .cruise 150000 == 150000
#guard annexIOptions true true == [.reimbursement, .reroutingEarliest, .reroutingLater]
#guard annexIOptions true false == [.reimbursement]
#guard annexIOptions false true == []

-- Art. 8(5): request on Thursday 10 December 2026, reasons due by Thursday 17 December.
#guard Date.ofDays (writtenReasonsDeadline [] ⟨2026, 12, 10⟩) == ⟨2026, 12, 17⟩
-- With Christmas and Boxing Day as holidays, a request on 22 December 2026 is answered by
-- 30 December (23, 24, 28, 29, 30).
#guard Date.ofDays (writtenReasonsDeadline [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 22⟩)
  == ⟨2026, 12, 30⟩

-- Art. 11(1)(a): 48 hours, or a shorter agreed period.
#guard notifiedInTime 0 (hours 48) none
#guard !notifiedInTime 0 (hours 47) none
#guard notifiedInTime 0 (hours 24) (some (hours 24))
-- A longer agreed period cannot be imposed on the passenger.
#guard notifiedInTime 0 (hours 48) (some (hours 72))
-- Art. 11(1)(b): embarkation 10:00 (600), departure 10:30 (630).
#guard latestPresentation (some 480) 600 630 none == 540
#guard latestPresentation (some 570) 600 630 none == 570
#guard latestPresentation none 600 630 none == 570
#guard latestPresentation none 600 630 (some 30) == 600
#guard assistanceDuty true 540 540 == .owed
#guard assistanceDuty true 560 540 == .reasonableEfforts
#guard assistanceDuty false 500 540 == .reasonableEfforts

-- Art. 13(1).
#guard !qualityStandardsRequired 100000
#guard qualityStandardsRequired 100001

-- Art. 15: a wheelchair worth EUR 3000 damaged in a collision, repairable for EUR 400.
#guard equipmentLiability false true false false
#guard !equipmentLiability false true true false
#guard !equipmentLiability true true false true
#guard equipmentCompensation 300000 (some 40000) == 40000
#guard equipmentCompensation 300000 none == 300000

-- Art. 16(1): departure scheduled 18:00 (1080): information by 18:30.
#guard informationDeadline 1080 == 1110
#guard connectionInformation {}
#guard !connectionInformation { kind := .cruise }

-- Art. 17(1): refreshments from 91 minutes of expected delay.
#guard !refreshments { expectedDepartureDelay := 90 }
#guard refreshments { expectedDepartureDelay := 91 }
#guard refreshments { cancelled := true, weather := true }
#guard refreshments { kind := .cruise, cancelled := true }
#guard !refreshments { cancelled := true, informedBeforePurchase := true }
#guard !refreshments { cancelled := true, openTicket := true }
#guard refreshments { cancelled := true, openTicket := true, travelPass := true }

-- Art. 17(2): accommodation.
#guard accommodation { cancelled := true, overnightStayNeeded := true }
#guard !accommodation { cancelled := true }
#guard !accommodation { cancelled := true, overnightStayNeeded := true, weather := true }
#guard accommodation { cancelled := true, overnightStayNeeded := true, extraordinary := true }
#guard !accommodation { cancelled := true, overnightStayNeeded := true, passengerFault := true }
-- Five nights at EUR 120: the carrier pays three nights at EUR 80.
#guard accommodationDue true [12000, 12000, 12000, 12000, 12000] == 24000
#guard accommodationDue false [12000, 12000] == 24000
#guard accommodationDue true [6000, 9000] == 14000
#guard accommodationTotalReading [6000, 9000] == 15000

-- Art. 18: re-routing or reimbursement.
#guard reroutingOffer { expectedDepartureDelay := 91 }
#guard !reroutingOffer { expectedDepartureDelay := 90 }
#guard !reroutingOffer { kind := .cruise, cancelled := true }
#guard reroutingRight { departureDelay := 120, weather := true, informedBeforePurchase := true }
#guard !reroutingRight { departureDelay := 120, openTicket := true }
#guard reimbursementDeadline ⟨2026, 12, 28⟩ == ⟨2027, 1, 4⟩
#guard reimbursement 4000 4000 true == 8000
#guard reimbursement 4000 4000 false == 4000

-- Art. 19: Piraeus to Heraklion, 9 hours scheduled (band up to 24 hours, threshold 3 hours),
-- ticket EUR 80.
def heraklion (delay : Nat) : Claim := { pricePaid := 8000, scheduled := 540, arrivalDelay := delay }

#guard band 540 == .upTo24h
#guard compensation {} (heraklion 179) == 0
#guard compensation {} (heraklion 180) == 2000
#guard compensation {} (heraklion 360) == 2000
#guard compensation {} (heraklion 361) == 4000
#guard compensation {} (heraklion 1000) == 4000
-- Bands: boundaries at 4, 8 and 24 hours.
#guard band 240 == .upTo4h && band 241 == .upTo8h
#guard band 480 == .upTo8h && band 481 == .upTo24h
#guard band 1440 == .upTo24h && band 1441 == .over24h
-- More than 24 hours: 6 hours gives 25 %, more than 12 hours 50 %.
#guard rateBp 1500 359 == 0 && rateBp 1500 360 == 2500 && rateBp 1500 721 == 5000
-- Art. 19(4): a return ticket of EUR 100 on a 2-hour crossing, outward leg 2 hours 1 minute
-- late: 50 % of EUR 50.
def returnCrossing : Claim :=
  { pricePaid := 10000, returnJourney := true, scheduled := 120, arrivalDelay := 121 }

#guard compensation {} returnCrossing == 2500
-- Art. 19(6): a carrier cut-off of EUR 6.
#guard validCutoff 600 && !validCutoff 601
#guard compensation {} { pricePaid := 2400, scheduled := 60, arrivalDelay := 60 } 600 == 600
#guard compensation {} { pricePaid := 2399, scheduled := 60, arrivalDelay := 60 } 600 == 0
-- Art. 20: exemptions.
#guard compensation { weather := true } (heraklion 400) == 0
#guard compensation { extraordinary := true } (heraklion 400) == 0
#guard compensation { informedBeforePurchase := true } (heraklion 400) == 0
#guard compensation { passengerFault := true } (heraklion 400) == 0
#guard compensation { openTicket := true } (heraklion 400) == 0
#guard compensation { openTicket := true, travelPass := true } (heraklion 400) == 4000
-- Art. 2: the Chapter III rights are gated by scope.
#guard owedCompensation helsinkiTallinn day2026 {} (heraklion 400) == 4000
#guard owedCompensation harbourTour day2026 {} (heraklion 400) == 0
#guard owedCompensation lakeBoat day2026 {} (heraklion 400) == 0
-- Art. 2(1)(c): no compensation for cruise passengers.
#guard compensation { kind := .cruise } (heraklion 1000) == 0
-- Art. 19(5): request on 31 January 2027, payment by 28 February 2027.
#guard paymentDeadline ⟨2027, 1, 31⟩ == ⟨2027, 2, 28⟩

-- Art. 24(2): service on 31 December 2026, complaint by 28 February 2027.
#guard complaintDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩
#guard complaintInTime ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩
#guard !complaintInTime ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩
#guard acknowledgementDeadline ⟨2027, 1, 15⟩ == ⟨2027, 2, 15⟩
#guard finalReplyDeadline ⟨2027, 1, 15⟩ == ⟨2027, 3, 15⟩

-- Arts. 26, 28, 29, 31: dates.
#guard entryIntoForce == ⟨2011, 1, 6⟩
#guard enforcementReportDue 0 == ⟨2015, 6, 1⟩
#guard enforcementReportDue 6 == ⟨2027, 6, 1⟩
#guard penaltiesNotification == applicationDate
#guard commissionReport == ⟨2015, 12, 19⟩

example : compensation {} (heraklion 361) = 4000 := by decide
example : applies doverCalais day2026 = true := by decide

end EuLaw.Transport.SeaPassengers.Tests
