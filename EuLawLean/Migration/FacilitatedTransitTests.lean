import EuLawLean.Migration.FacilitatedTransit

/-!
# Regulation (EC) No 693/2003 (FTD and FRTD): tests

Invented but realistic cases checked with `#guard`, mostly journeys between the Kaliningrad
region and mainland Russia through Lithuania: dates (Arts. 12 to 14), facilitated transit and
the two documents (Arts. 1 to 3), issuing conditions (Art. 4), application and issuing
(Arts. 5 and 6), fees (Art. 7), refusal and penalties (Arts. 8 and 9).
-/

namespace EuLaw.Migration.FacilitatedTransit.Tests

open EuLaw.Time EuLaw.Migration.FacilitatedTransit
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 12, 13 and 14) -/

#guard entryIntoForce == ⟨2003, 4, 18⟩
-- A decision to issue published on 1 July 2003 is in force that day.
#guard issueDecisionInForce ⟨2003, 7, 1⟩ == ⟨2003, 7, 1⟩
-- A decision to stop issuing published on 1 July 2003 takes effect on 31 July 2003.
#guard stopDecisionInForce ⟨2003, 7, 1⟩ == ⟨2003, 7, 31⟩
-- Published on 15 December: effect on 14 January of the next year.
#guard stopDecisionInForce ⟨2025, 12, 15⟩ == ⟨2026, 1, 14⟩
-- First decision published on 1 July 2003: report due by 1 July 2006.
#guard reportDeadline ⟨2003, 7, 1⟩ == ⟨2006, 7, 1⟩

/-! ## Facilitated transit (Art. 1(2)) -/

-- A Russian national travels by train from Kaliningrad to Moscow through Lithuania.
#guard ({} : Journey).isFacilitatedTransit
-- A Belarusian national going from Minsk to Kaliningrad: not between parts of his own country.
#guard !({ betweenPartsOfOwnCountry := false } : Journey).isFacilitatedTransit
-- Flying from Kaliningrad to Saint Petersburg: not by land.
#guard !({ byLand := false } : Journey).isFacilitatedTransit
-- Stopping a week in Vilnius on the way: not a direct transit.
#guard !({ direct := false } : Journey).isFacilitatedTransit
-- An EU citizen is not a third-country national.
#guard !({ thirdCountryNational := false } : Journey).isFacilitatedTransit

/-! ## The two documents (Arts. 2 and 3) -/

#guard transportAllowed .ftd .road && transportAllowed .ftd .rail
#guard transportAllowed .frtd .rail && !transportAllowed .frtd .road
#guard !transportAllowed .ftd .air && !transportAllowed .frtd .sea
-- A lorry driver crossing Lithuania ten times a year needs an FTD.
#guard entriesAllowed .ftd 10
-- An FRTD covers one trip out and back, not two.
#guard entriesAllowed .frtd 1 && !entriesAllowed .frtd 2

-- FTD valid from 1 July 2003: at most until 1 July 2006.
#guard latestExpiry .ftd ⟨2003, 7, 1⟩ == ⟨2006, 7, 1⟩
#guard validityOk .ftd ⟨2003, 7, 1⟩ ⟨2006, 7, 1⟩ &&
  !validityOk .ftd ⟨2003, 7, 1⟩ ⟨2006, 7, 2⟩
-- FRTD bought on 30 November: valid at most until 28 February (not a leap year).
#guard latestExpiry .frtd ⟨2025, 11, 30⟩ == ⟨2026, 2, 28⟩
#guard validityOk .frtd ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ &&
  !validityOk .frtd ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩
-- Expiry before the start is not a validity period.
#guard !validityOk .ftd ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩

-- The Kaliningrad to Moscow train crosses Lithuania in about four hours.
#guard transitOk .frtd 4
-- A seven-hour delay on the Lithuanian section exceeds the FRTD limit.
#guard !transitOk .frtd 7
-- By car through Lithuania with a night stop: 20 hours, within the FTD limit.
#guard transitOk .ftd 20 && !transitOk .ftd 25

/-! ## Issuing conditions (Art. 4) -/

-- A Kaliningrad resident visiting family in Pskov every month.
#guard eligible .ftd { frequentTravelReasons := true }
-- A one-off tourist trip: no FTD, but an FRTD.
#guard !eligible .ftd {} && eligible .frtd {}
-- An entry alert or an expired passport excludes both.
#guard !eligible .frtd { entryAlert := true } && !eligible .ftd { validDocument := false } &&
  !eligible .frtd { threat := true }
#guard priorConsultation .ftd && !priorConsultation .frtd

/-! ## Application and issuing (Arts. 5 and 6) -/

-- Only Lithuania issues the FTD: the application goes to its consulate in Kaliningrad.
#guard competentState [.lithuania] .lithuania == some .lithuania
-- Hypothetically, if Lithuania and Latvia both issued it, the first entry decides.
#guard competentState [.lithuania, .latvia] .latvia == some .latvia
#guard competentState [.lithuania, .latvia] .poland == none &&
  competentState [] .lithuania == none
-- The railway company may transmit FRTD data with the ticket purchase.
#guard thirdPartyTransmission .frtd && !thirdPartyTransmission .ftd

#guard placeOk .consulate && !placeOk .border
#guard frtdDecisionInTime 24 && !frtdDecisionInTime 25

-- Passport expiring 1 March 2030, FTD to 1 July 2029, affixed on 1 July 2026.
#guard mayAffix ⟨2026, 7, 1⟩ ⟨2030, 3, 1⟩ ⟨2029, 7, 1⟩
-- Passport expiring the same day as the FTD: not valid longer.
#guard !mayAffix ⟨2026, 7, 1⟩ ⟨2029, 7, 1⟩ ⟨2029, 7, 1⟩
-- Passport already expired.
#guard !mayAffix ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 1⟩

#guard support .none == .separateForm && support .all == .travelDocument &&
  support (.only [.lithuania]) == .travelDocument

-- FTD issued by Lithuania for a transit through Lithuania only.
#guard validFor .lithuania [.lithuania] .all .lithuania &&
  !validFor .lithuania [.lithuania] .all .poland
-- Road route through Lithuania and Latvia: valid for both.
#guard validFor .lithuania [.lithuania, .latvia] .all .latvia
-- Travel document valid only for Lithuania: the FTD is limited to it.
#guard !validFor .lithuania [.lithuania, .latvia] (.only [.lithuania]) .latvia

/-! ## Fees (Art. 7) -/

#guard feeCents .ftd == 500 && feeCents .frtd == 0

/-! ## Refusal and penalties (Arts. 8 and 9) -/

#guard mustCommunicateReasons true true && !mustCommunicateReasons true false &&
  !mustCommunicateReasons false true
-- A national law providing fines and revocation complies.
#guard penaltiesComply [.fine, .revocation]
-- Fines and application bans alone do not.
#guard !penaltiesComply [.fine, .applicationBan]
#guard penaltiesComply [.cancellation]

end EuLaw.Migration.FacilitatedTransit.Tests
