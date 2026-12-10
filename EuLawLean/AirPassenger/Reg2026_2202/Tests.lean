import EuLawLean.AirPassenger.Reg2026_2202.Extraordinary
import EuLawLean.AirPassenger.Reg2026_2202.Care
import EuLawLean.AirPassenger.Reg2026_2202.Rerouting
import EuLawLean.AirPassenger.Reg2026_2202.Downgrading

/-!
# Regulation (EU) 2026/2202: concrete cases for care, rerouting, downgrading and extraordinary
circumstances

Distances are approximate great-circle distances. Clock times are minutes after midnight of the
day of scheduled departure.
-/

namespace EuLaw.AirPassenger.Reg2026_2202.Tests

open EuLaw.AirPassenger EuLaw.AirPassenger.Reg2026_2202

/-- Paris to Rome, about 1 100 km. -/
def parisRome : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 1100 }

/-- Paris to Athens, about 2 100 km. -/
def parisAthens : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 2100 }

/-- Frankfurt to New York, about 6 200 km, EU carrier. -/
def frankfurtNewYork : Flight :=
  { departure := .memberState, arrival := .thirdCountry, euCarrier := true, distance := 6200 }

/-- Paris to Saint-Denis (Reunion), about 9 350 km, a French outermost region. -/
def parisReunion : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 9350 }

/-! ## Extraordinary circumstances -/

/-- Volcanic ash cloud closing airspace: a natural disaster, unsafe for the flight. -/
def volcanicAsh : Defence :=
  { circumstance := ⟨.annex .naturalDisaster, true⟩, directCausalLink := true,
    allReasonableMeasures := true }

/-- Air traffic controllers' strike (Annex (3)(g)). -/
def atcStrike : Defence :=
  { circumstance := ⟨.annex (.serviceProviderStrike true), false⟩, directCausalLink := true,
    allReasonableMeasures := true }

/-- The carrier's own pilots strike over pay (Annex (3)(h) not met). -/
def pilotsPayStrike : Defence :=
  { circumstance := ⟨.annex (.carrierStrike false), false⟩, directCausalLink := true,
    allReasonableMeasures := true }

/-- A bird strike (Annex (3)(i): damage caused by animals). -/
def birdStrike : Defence :=
  { circumstance := ⟨.annex (.thirdPartyDamage false), true⟩, directCausalLink := true,
    allReasonableMeasures := true }

/-- An ordinary technical fault found at the pre-flight check: unlisted, inherent in the
    carrier's activity. -/
def technicalFault : Defence :=
  { circumstance := ⟨.other false true, true⟩, directCausalLink := true,
    allReasonableMeasures := true }

/-- Storm at the departure airport in the morning, but the cancelled flight was in the evening
    when the storm had passed: no direct causal link. -/
def morningStorm : Defence :=
  { circumstance := ⟨.annex .meteorological, true⟩, directCausalLink := false,
    allReasonableMeasures := true }

/-- Fog that the carrier could have avoided by swapping in a spare aircraft. -/
def fogNoMeasures : Defence :=
  { circumstance := ⟨.annex .meteorological, true⟩, directCausalLink := true,
    allReasonableMeasures := false }

#guard volcanicAsh.holds
#guard atcStrike.holds
#guard birdStrike.holds
#guard !pilotsPayStrike.holds
#guard !technicalFault.holds
#guard !morningStorm.holds
#guard !fogNoMeasures.holds
/-- A runway contaminated by the carrier's own fuel spill is not extraordinary (Annex (3)(j)). -/
example : isExtraordinary ⟨.annex (.contaminatedRunway true), true⟩ = false := by decide
/-- Rain that does not make the flight unsafe is not extraordinary (Annex (1)(c)). -/
example : isExtraordinary ⟨.annex .meteorological, false⟩ = false := by decide
#guard mustGiveReasons (.other true true)
#guard !mustGiveReasons (.annex .hiddenDefect)

-- Paris to Athens cancelled two days ahead, no rerouting offered.
example : compensationWithDefence parisAthens (.cancellation 2 none) (some pilotsPayStrike) = 400 := by
  decide
example : compensationWithDefence parisAthens (.cancellation 2 none) (some atcStrike) = 0 := by
  decide
example : compensationWithDefence parisAthens (.cancellation 2 none) (some morningStorm) = 400 := by
  decide
-- Bird strike, Paris to Rome arriving 4 hours late: no compensation.
example : compensationWithDefence parisRome (.delay 240) (some birdStrike) = 0 := by decide
-- Technical fault, Frankfurt to New York 3h30 late: 600 euros, or 300 with Art. 7(2).
example : compensationWithDefence frankfurtNewYork (.delay 210) (some technicalFault) = 600 := by
  decide
example : compensationWithDefence frankfurtNewYork (.delay 210) (some technicalFault)
    (reduced := true) = 300 := by decide
-- Denied boarding during an ATC strike: still 250 euros (Art. 6c concerns other disruptions).
example : compensationWithDefence parisRome .deniedBoarding (some atcStrike) = 250 := by decide

/-! ## Care -/

/-- Frankfurt to New York, five hours late at departure, technical fault. -/
def fiveHourDelay : CareCase := { trigger := .delay, waiting := 300 }

#guard care fiveHourDelay == ⟨2, 1, true, 0, false⟩

/- 90 minutes late: internet and calls, nothing to eat yet. -/
#guard care { trigger := .delay, waiting := 90 } == ⟨0, 0, true, 0, false⟩

/- Denied boarding at the gate: a refreshment at once (Art. 4(4)). -/
#guard care { trigger := .deniedBoarding, waiting := 0 } == ⟨1, 0, true, 0, false⟩

/- Stranded overnight: meals fall due at 3, 8, 13, 18 and 23 hours, but at most three in the
    first 24 hours; once the second day starts, the two withheld meals are due as well. -/
#guard mealsRaw 1380 == 5
#guard mealsDue 1380 == 3
#guard mealsDue 1560 == 5
#guard refreshmentsDue false 1560 == 13

/- The boarding call comes while the carrier is about to hand out meal vouchers: it may decline
    (Art. 9(1), second subparagraph). -/
#guard (care { trigger := .delay, waiting := 200, wouldFurtherDelay := true }).meals == 0

/-- Volcanic ash, Lisbon, six nights stranded. -/
def ashLisbon : CareCase :=
  { trigger := .cancellation, waiting := 6 * 1440, nightsNeeded := 6, defence := some volcanicAsh }

#guard (care ashLisbon).hotelNights == 3
#guard (care ashLisbon).hotelTransport
/- The same with an infant (Art. 11(3)(b) and 11(10)): all six nights. -/
#guard (care { ashLisbon with specificNeeds := true }).hotelNights == 6
/- Morning storm, no causal link: no cap. -/
#guard (care { ashLisbon with defence := some morningStorm }).hotelNights == 6
/- The passenger asked for a refund while still in Lisbon (Art. 9(7)): nothing more. -/
#guard care { ashLisbon with optedOut := true } == ⟨0, 0, false, 0, false⟩

/-! ## Reimbursement and rerouting -/

#guard options .cancellation == [.reimbursement, .rerouteEarliest, .rerouteLater]
#guard options (.delay 299) == []
#guard options (.delay 300) == [.reimbursement]
#guard options (.missedConnection 300) == [.rerouteEarliest]
#guard options (.missedConnection 301) == [.reimbursement, .rerouteEarliest]

/-- Cancelled 10:00 flight; at 08:00 the passenger asks to continue; the carrier offers nothing. -/
def cancelledMorning : SelfRerouteCase :=
  { cancellation := true, scheduledDeparture := 600, choiceTime := 480, offerTime := none }

-- The three hours run from 10:00 (cancellation): self-rerouting from 13:00.
#guard !maySelfReroute cancelledMorning 720
#guard maySelfReroute cancelledMorning 780
-- For a delay, from the choice: from 11:00.
#guard maySelfReroute { cancelledMorning with cancellation := false } 660
-- An offer at 12:45 is in time: no self-rerouting.
#guard !maySelfReroute { cancelledMorning with offerTime := some 765 } 900
-- An offer at 13:30 is late: the passenger may book their own flight.
#guard maySelfReroute { cancelledMorning with offerTime := some 810 } 900
/- A 120 euro ticket; the passenger buys a 650 euro last-minute ticket: 480 euros back. -/
#guard selfRerouteReimbursement 650 120 == 480
#guard selfRerouteReimbursement 300 120 == 300

-- Reimbursement deadlines (Regulation 1182/71, no public holidays given).
-- Choice on Monday 6 December 2027: 7 days end on Monday 13 December 2027.
#guard reimbursementDeadline [] ⟨2027, 12, 6⟩ .cancellation false == ⟨2027, 12, 13⟩
-- Contingency plan active: 30 days, Wednesday 5 January 2028.
#guard reimbursementDeadline [] ⟨2027, 12, 6⟩ .cancellation true == ⟨2028, 1, 5⟩
-- Denied boarding: seven days, even with a contingency plan.
#guard reimbursementDeadline [] ⟨2027, 12, 6⟩ .deniedBoarding true == ⟨2027, 12, 13⟩
-- Self-rerouting expenses claimed on Friday 10 December 2027: 14 days end on Friday 24 December.
#guard selfRerouteDeadline [] ⟨2027, 12, 10⟩ false == ⟨2027, 12, 24⟩
-- With 24 December as a holiday, the next working day is Monday 27 December.
#guard selfRerouteDeadline [⟨2027, 12, 24⟩] ⟨2027, 12, 10⟩ false == ⟨2027, 12, 27⟩

/-! ## Downgrading -/

/- Business to economy, Frankfurt to New York: 3 000 euro ticket with 400 euros of taxes that do
    not depend on the class. 75 % of 2 600 euros. -/
#guard downgradeReimbursement
  { flight := frankfurtNewYork, price := 3000, classIndependentTaxes := 400 : Downgrade } == 1950
/- Paris to Rome, 249 euro flight price: 30 %, 74.70 euros, rounded up to 75. -/
#guard downgradeReimbursement { flight := parisRome, price := 249 } == 75
/- Paris to Athens: 50 %. -/
#guard downgradeReimbursement { flight := parisAthens, price := 500 } == 250
/- Paris to Reunion: 75 % (Art. 10(2)(c) names French outermost regions). -/
#guard downgradePercent { flight := parisReunion, frenchOutermost := true, price := 1000 } == 75
/- Art. 10(3): a 900 euro ticket for 2 100 + 1 100 km; the downgraded 1 100 km leg is priced at
    309 euros. -/
#guard proratedPrice 900 1100 3200 == 309
#guard downgradeDays == 14

end EuLaw.AirPassenger.Reg2026_2202.Tests
