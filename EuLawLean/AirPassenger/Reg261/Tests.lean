import EuLawLean.AirPassenger.Reg261

/-!
# Regulation (EC) No 261/2004: concrete cases

Distances are approximate great-circle distances.
-/

namespace EuLaw.AirPassenger.Reg261.Tests

open EuLaw.AirPassenger

/-- Paris to Rome, about 1100 km, EU carrier. -/
def parisRome : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 1100 }

/-- Paris to Athens, about 2100 km. -/
def parisAthens : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 2100 }

/-- Lisbon to Helsinki, about 3360 km. -/
def lisbonHelsinki : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 3360 }

/-- Paris to Saint-Denis (Reunion, an outermost region and part of the EU), about 9350 km. -/
def parisReunion : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 9350 }

/-- Paris to New York, about 5800 km, non-EU carrier. -/
def parisNewYork : Flight :=
  { departure := .memberState, arrival := .thirdCountry, euCarrier := false, distance := 5800 }

/-- New York to Paris on a non-EU carrier. -/
def newYorkParisNonEU : Flight :=
  { departure := .thirdCountry, arrival := .memberState, euCarrier := false, distance := 5800 }

/-- New York to Paris on an EU carrier. -/
def newYorkParisEU : Flight :=
  { newYorkParisNonEU with euCarrier := true }

-- Sturgeon threshold: three hours of arrival delay, not one minute less.
#guard compensation parisRome (.delay (hours 3)) == 250
#guard compensation parisRome (.delay (hours 3 - 1)) == 0

-- Long haul from a Member State: covered whatever the carrier.
#guard compensation parisNewYork (.delay (hours 4)) == 600

-- From a third country: only on a Community carrier.
#guard compensation newYorkParisNonEU (.delay (hours 4)) == 0
#guard compensation newYorkParisEU (.delay (hours 4)) == 600

-- Intra-Community flights above 1500 km are capped at 400, however long.
#guard compensation parisAthens (.delay (hours 3)) == 400
#guard compensation lisbonHelsinki (.delay (hours 3)) == 400
#guard compensation parisReunion (.delay (hours 3)) == 400

-- Art. 5(1)(c)(i): two weeks of notice.
#guard compensation parisRome (.cancellation 15 none) == 0
-- Art. 5(1)(c)(ii): 10 days of notice, rerouting 1h earlier and 3h later: exempt.
#guard compensation parisRome (.cancellation 10 (some (hours 1, hours 3))) == 0
-- Same notice, rerouting arriving 5h later: owed.
#guard compensation parisRome (.cancellation 10 (some (hours 1, hours 5))) == 250
-- Art. 5(1)(c)(iii): 3 days of notice and no rerouting: owed.
#guard compensation parisRome (.cancellation 3 none) == 250

-- Art. 5(3): extraordinary circumstances remove compensation for cancellation and delay...
#guard compensation parisRome (.cancellation 3 none) true == 0
#guard compensation parisRome (.delay (hours 5)) true == 0
-- ...but not for denied boarding.
#guard compensation parisRome .deniedBoarding true == 250

example : compensation parisNewYork .deniedBoarding = 600 := by decide

end EuLaw.AirPassenger.Reg261.Tests
