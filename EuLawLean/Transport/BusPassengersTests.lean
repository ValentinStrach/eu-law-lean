import EuLawLean.Transport.BusPassengers

/-!
# Regulation (EU) No 181/2011: concrete cases

Distances are approximate road distances. Prices and times are illustrative. The exemptions
below are hypothetical: they do not describe the exemptions actually granted by any Member
State.
-/

namespace EuLaw.Transport.BusPassengers.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-- 11 December 2026. -/
def today : Date := ⟨2026, 12, 11⟩

/-- Paris to Lyon, regular coach service, about 465 km. -/
def parisLyon : Service :=
  { kind := .regular, scheduledDistance := 465, boardingInMS := true, alightingInMS := true,
    domestic := true }

/-- Brussels to Amsterdam, regular coach service, about 210 km. -/
def brusselsAmsterdam : Service :=
  { kind := .regular, scheduledDistance := 210, boardingInMS := true, alightingInMS := true }

/-- Belgrade to Vienna, about 610 km: boarding outside the Union, alighting in Austria. -/
def belgradeVienna : Service :=
  { kind := .regular, scheduledDistance := 610, boardingInMS := false, alightingInMS := true,
    largelyOutsideUnion := true }

/-- Istanbul to Tbilisi: neither point in a Member State. -/
def istanbulTbilisi : Service :=
  { kind := .regular, scheduledDistance := 1700, boardingInMS := false, alightingInMS := false }

/-- A school trip by coach from Munich to Prague, an occasional service. -/
def schoolTrip : Service :=
  { kind := .occasional, scheduledDistance := 380, boardingInMS := true, alightingInMS := true }

/-! ## Scope (Art. 2) -/

-- Art. 2(1): the full regime for a long regular service.
#guard fullRegime parisLyon
#guard applies parisLyon .none today .art19
#guard applies parisLyon .none today .art21
-- Art. 2(1): a boarding point outside the Union is enough if the alighting point is inside.
#guard applies belgradeVienna .none today .art19
-- Art. 2(1): no point in a Member State, no rights.
#guard !applies istanbulTbilisi .none today .art7
-- Art. 2(2): under 250 km only the core provisions.
#guard applies brusselsAmsterdam .none today .art9
#guard applies brusselsAmsterdam .none today .art27
#guard applies brusselsAmsterdam .none today .art4_2
#guard !applies brusselsAmsterdam .none today .art19
#guard !applies brusselsAmsterdam .none today .art7
#guard !applies brusselsAmsterdam .none today .art14
-- Art. 2(3): occasional services: accidents and luggage yes, delays and Chapter III no.
#guard applies schoolTrip .none today .art7
#guard applies schoolTrip .none today .art8
#guard applies schoolTrip .none today .art17_1_2
#guard !applies schoolTrip .none today .art9
#guard !applies schoolTrip .none today .art17_3
#guard !applies schoolTrip .none today .art19
#guard !applies schoolTrip .none today .art27
-- Art. 34: nothing applied before 1 March 2013.
#guard !applies parisLyon .none ⟨2013, 2, 28⟩ .art19
#guard applies parisLyon .none ⟨2013, 3, 1⟩ .art19
#guard entryIntoForce = ⟨2011, 3, 20⟩

/-! ## Exemptions (Arts. 2(4), 2(5), 16(2), 18) -/

/-- A domestic exemption granted for 4 years and renewed once, to 1 March 2021. -/
def renewed : Exemptions := { domesticUntil := some ⟨2021, 3, 1⟩ }

/-- A domestic exemption purportedly granted to 2023, beyond the legal limit. -/
def tooLong : Exemptions := { domesticUntil := some ⟨2023, 3, 1⟩ }

-- In 2019 the exemption removed Art. 19 but not the core provisions.
#guard !applies parisLyon renewed ⟨2019, 6, 1⟩ .art19
#guard applies parisLyon renewed ⟨2019, 6, 1⟩ .art9
#guard applies parisLyon renewed ⟨2019, 6, 1⟩ .art27
-- From 1 March 2021 the exemption has expired, whatever its stated end.
#guard applies parisLyon renewed ⟨2021, 3, 1⟩ .art19
#guard applies parisLyon tooLong ⟨2022, 1, 1⟩ .art19
#guard applies parisLyon tooLong today .art21
-- Art. 2(5): a service largely outside the Union, exempted until 2021.
#guard !applies belgradeVienna { outsideUnionUntil := some ⟨2021, 3, 1⟩ } ⟨2020, 1, 1⟩ .art19
#guard applies belgradeVienna { outsideUnionUntil := some ⟨2021, 3, 1⟩ } today .art19
-- Art. 16(2): driver training was exemptible until 1 March 2018 at the latest.
#guard !driverTrainingRequired parisLyon { driverTrainingUntil := some ⟨2020, 1, 1⟩ } ⟨2017, 1, 1⟩
#guard driverTrainingRequired parisLyon { driverTrainingUntil := some ⟨2020, 1, 1⟩ } ⟨2018, 3, 1⟩
-- Art. 18: a Chapter III exemption needs equivalent national protection.
#guard applies parisLyon { chapterIII := [.art14] } today .art14
#guard !applies parisLyon { chapterIII := [.art14], nationalEquivalent := true } today .art14
-- Art. 18 never touches Chapter IV.
#guard applies parisLyon { chapterIII := [.art19], nationalEquivalent := true } today .art19

/-! ## Non-discrimination and no waiver (Arts. 4 and 6) -/

#guard tariffLawful {}
#guard !tariffLawful { byNationality := true }
#guard !tariffLawful { byEstablishment := true }
#guard tariffLawful { byNationality := true, socialTariff := true }
#guard ticketRequired false
#guard liableParties true = [.entrusting, .performing]
-- Art. 6: a contract capping the delay compensation at EUR 5 does not reduce EUR 20 owed.
#guard effectiveEntitlement 2000 500 = 2000
#guard effectiveEntitlement 2000 3000 = 3000

/-! ## Accidents (Arts. 7 and 8) -/

-- A suitcase worth EUR 1 800 under a national limit of EUR 1 000: the limit is raised to 1 200.
#guard !nationalCapLawful luggageItemFloor (some 100000)
#guard luggageCompensation 180000 (some 100000) false = 120000
-- Under a lawful national limit of EUR 2 000 the full EUR 1 800.
#guard luggageCompensation 180000 (some 200000) false = 180000
-- An electric wheelchair of EUR 9 500: always the replacement cost.
#guard luggageCompensation 950000 (some 120000) true = 950000
#guard mobilityEquipmentCompensation 950000 = 950000
-- Personal injury of EUR 300 000 under a national limit of EUR 150 000: EUR 220 000.
#guard personalCompensation 30000000 (some 15000000) = 22000000
#guard personalCompensation 30000000 none = 30000000
-- Art. 8: three nights at EUR 95 after an accident: EUR 160.
#guard accommodationOwed [9500, 9500, 9500] = 16000
#guard accommodationOwed [6000] = 6000

/-! ## Disabled persons and persons with reduced mobility (Arts. 9 to 17) -/

#guard !refusalLawful {}
#guard refusalLawful { designImpossible := true }
#guard boardingRemedies true true = [.reimbursement, .continuation]
#guard boardingRemedies false true = [.reimbursement]
#guard companionFare = 0
-- Art. 10(5): written reasons requested on Thursday 10 December 2026: 5 working days end on
-- Thursday 17 December 2026.
#guard writtenReasonsDeadline [] ⟨2026, 12, 10⟩ = ⟨2026, 12, 17⟩
-- With Christmas holidays: requested on Wednesday 23 December 2026, Friday 25 and Saturday 26
-- not working days, deadline Thursday 31 December 2026.
#guard writtenReasonsDeadline [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 23⟩ = ⟨2026, 12, 31⟩

-- Art. 14: clock times in minutes from Monday 00:00. Departure Wednesday 10:00 = 3480.
-- Notified Monday 21:00 (1260): 37 hours ahead, in time; presented at 9:20 (3440).
#guard assistanceDuty true 1260 3480 3440 3480 none = some .guaranteed
-- Notified Tuesday 0:00 (1440): 34 hours ahead, too late: reasonable efforts only.
#guard assistanceDuty true 1440 3480 3440 3480 none = some .reasonableEfforts
-- Presented at 9:40 without a stipulated time: later than 30 minutes before.
#guard assistanceDuty true 1260 3480 3460 3480 none = some .reasonableEfforts
-- A carrier stipulating 90 minutes may only ask for 60: 9:00 is the latest time.
#guard presentationDeadline 3480 (some 90) = 3420
#guard presentationDeadline 3480 (some 15) = 3465
-- Not a designated terminal: no assistance duty.
#guard assistanceDuty false 1260 3480 3440 3480 none = none

/-! ## Cancellation and delay (Arts. 19 to 23) -/

/-- Paris to Lyon, EUR 29, 6 hours 30, departing from a terminal. -/
def lyonTrip (d : Disruption) : Journey :=
  { from_ := .terminal, disruption := d, scheduledDuration := 390, ticketPrice := 2900 }

#guard !reroutingRight true (lyonTrip (.delay 120))
#guard reroutingRight true (lyonTrip (.delay 121))
#guard reroutingRight true (lyonTrip .cancellation)
#guard reroutingRight true (lyonTrip .overbooking)
-- Art. 19(4): overbooking at a bus stop is not covered.
#guard !reroutingRight true { lyonTrip .overbooking with from_ := .busStop }
#guard reroutingRight true { lyonTrip (.delay 150) with from_ := .busStop }
-- Art. 19(2): choice not offered, EUR 14.50 in addition to reimbursement.
#guard compensation true { lyonTrip (.delay 150) with choiceOffered := false } = 1450
#guard compensation true (lyonTrip (.delay 150)) = 0
-- Not from a bus stop.
#guard compensation true { lyonTrip (.delay 150) with from_ := .busStop, choiceOffered := false } = 0
-- Out of scope (Art. 2(2), Brussels to Amsterdam).
#guard compensation (applies brusselsAmsterdam .none today .art19)
  { lyonTrip .cancellation with choiceOffered := false } = 0
-- Art. 23(1): open ticket, no rights; season ticket, rights.
#guard !reroutingRight true { lyonTrip .cancellation with openTicket := true }
#guard reroutingRight true { lyonTrip .cancellation with openTicket := true, travelPass := true }

-- Art. 21: 100 minutes of delay on a 6 h 30 journey: meals, no re-routing.
#guard mealsOwed true (lyonTrip (.delay 100))
#guard !mealsOwed true (lyonTrip (.delay 90))
-- A 2 h 45 journey: no assistance under Art. 21.
#guard !mealsOwed true { lyonTrip .cancellation with scheduledDuration := 165 }
-- Overnight cancellation with two nights at EUR 110 and a third night: EUR 160.
#guard accommodation true (lyonTrip .cancellation) [11000, 11000, 11000] = 16000
-- One cheap night at EUR 65: in full.
#guard accommodation true (lyonTrip .cancellation) [6500] = 6500
-- Art. 23(2): severe snowstorm proved by the carrier: no accommodation, meals still owed.
#guard accommodation true { lyonTrip .cancellation with severeWeather := true } [11000] = 0
#guard mealsOwed true { lyonTrip .cancellation with severeWeather := true }

-- Art. 19(5): request on Friday 4 December 2026, reimbursement by Friday 18 December 2026.
#guard reimbursementDeadline [] ⟨2026, 12, 4⟩ = ⟨2026, 12, 18⟩
-- Art. 19(2): compensation requested on 11 December 2026, paid by Monday 11 January 2027.
#guard compensationDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 11⟩ = ⟨2027, 1, 11⟩
#guard reimbursementAmount 2900 0 false = 2900
#guard reimbursementAmount 1500 1400 true = 2900
-- Monthly pass of EUR 120 for 40 trips, 3 trips cancelled: EUR 9.
#guard passReimbursement 12000 3 40 = 900
-- Art. 20(1): departure 14:10 (850): information by 14:40.
#guard informationDeadline 850 = 880

/-! ## Complaints (Art. 27) -/

-- Service on 30 November 2026: complaint by 1 March 2027 (28 February is a Sunday).
#guard complaintDeadline [] ⟨2026, 11, 30⟩ = ⟨2027, 3, 1⟩
-- Complaint received on 31 January 2027: acknowledgement by 1 March 2027 (28 February is a
-- Sunday), final reply by 30 April 2027.
#guard acknowledgementDeadline [] ⟨2027, 1, 31⟩ = ⟨2027, 3, 1⟩
#guard finalReplyDeadline [] ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩

/-! ## Dates -/

#guard exemptionLimit = ⟨2021, 3, 1⟩
#guard trainingExemptionLimit = ⟨2018, 3, 1⟩
#guard enforcementReportDue 0 = ⟨2015, 6, 1⟩
#guard enforcementReportDue 6 = ⟨2027, 6, 1⟩

end EuLaw.Transport.BusPassengers.Tests
