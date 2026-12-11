import EuLawLean.Aviation.ReducedMobility

/-!
# Regulation (EC) No 1107/2006: concrete cases

Airports, carriers and figures are hypothetical but realistic. Times are minutes from
1 December 2026 at 00:00 (one time scale); amounts in euro cents.
-/

namespace EuLaw.Aviation.ReducedMobility.Tests

open EuLaw.Time
open EuLaw.AirPassenger (Location Flight)
open EuLaw.Aviation.ReducedMobility

-- Art. 18: entry into force and application dates; Regulation 2026/2704 from 23 October 2027.
#guard inForce == ⟨2006, 8, 15⟩
#guard appliesOn .refusal ⟨2007, 7, 26⟩
#guard !appliesOn .airportAssistance ⟨2007, 7, 26⟩
#guard appliesOn .airportAssistance ⟨2008, 7, 26⟩
#guard !appliesOn .refusal ⟨2007, 7, 25⟩
#guard versionAt ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2027, 10, 22⟩ == .original
#guard versionAt ⟨2027, 10, 23⟩ == .amended2704

-- Art. 1(2) and (3): Lisbon to New York, Tunis to Paris on a Union carrier, Tunis to Paris on a
-- third-country carrier.
def lisbonNewYork : Flight := ⟨.memberState, .thirdCountry, true, 5400⟩
def tunisParisEU : Flight := ⟨.thirdCountry, .memberState, true, 1500⟩
def tunisParisOther : Flight := ⟨.thirdCountry, .memberState, false, 1500⟩
#guard inScope .airportAssistance lisbonNewYork .departure true
#guard !inScope .airportAssistance lisbonNewYork .arrival true
#guard inScope .refusal tunisParisEU .departure true
#guard inScope .carrierAssistance tunisParisEU .departure true
#guard !inScope .airportAssistance tunisParisEU .departure true
#guard !inScope .refusal tunisParisOther .departure true
#guard inScope .airportAssistance tunisParisOther .arrival true
-- Art. 2(l): a private non-commercial flight is outside the Regulation.
#guard !inScope .airportAssistance lisbonNewYork .departure false
-- Transit through Istanbul (third country) on the way to Tunis: Art. 7(5) does not reach it.
#guard !inScope .airportAssistance lisbonNewYork (.transit .thirdCountry) true

-- Art. 2(a): a passenger with a broken leg (temporary locomotor), an elderly passenger needing
-- help, and an elderly passenger who needs no adaptation.
#guard (Person.mk [.locomotor] true).isPRM
#guard (Person.mk [.age] true).isPRM
#guard !(Person.mk [.age] false).isPRM
#guard !(Person.mk [] true).isPRM

-- Art. 3(a): refusal of a booking for a blind passenger, no derogation: prohibited.
def blindBooking : Refusal := ⟨.reservation, true, false, false, false⟩
#guard prohibited blindBooking
-- Art. 4(1)(b): powered wheelchair user, 19-seat turboprop whose door is too narrow.
def turboprop : Refusal := ⟨.reservation, true, false, true, false⟩
#guard !prohibited turboprop
#guard mustProposeAlternative turboprop
-- Art. 3(b): denied embarkation without a valid ticket is not caught by Art. 3.
def noTicket : Refusal := ⟨.embarkation, true, false, false, false⟩
#guard !prohibited noTicket
def withTicket : Refusal := ⟨.embarkation, true, false, false, true⟩
#guard prohibited withTicket
-- Art. 4(1), third subparagraph: denied embarkation for safety reasons still unmet: only
-- reimbursement; once safety requirements are met: all three Art. 8 options.
def safetyDenial : Refusal := ⟨.embarkation, true, true, false, true⟩
#guard (remedies safetyDenial false).length == 1
#guard (remedies safetyDenial true).length == 3
#guard (remedies turboprop true).isEmpty

-- Art. 4(2): a tour operator may require a companion in 2026, not under the 2027 wording.
#guard mayRequireCompanion .original .tourOperator true
#guard !mayRequireCompanion .amended2704 .tourOperator true
#guard mayRequireCompanion .amended2704 .airCarrier true
#guard !mayRequireCompanion .original .airCarrier false
#guard companionOfChoiceFree .amended2704 true false
#guard !companionOfChoiceFree .original true false
-- Art. 4(2), second subparagraph (2027): change of companion exactly 48 hours before is free,
-- 47 hours 59 minutes before is not.
def dep : Nat := 20760
#guard companionChangeFree .amended2704 (dep - 2880) dep
#guard !companionChangeFree .amended2704 (dep - 2879) dep
#guard !companionChangeFree .original (dep - 5000) dep

-- Art. 4(4): request for written reasons on Friday 18 December 2026; Christmas Day and New Year's
-- Day are holidays: five working days end on Monday 28 December 2026.
def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
#guard writtenReasonsDeadline holidays ⟨2026, 12, 18⟩ == ⟨2026, 12, 28⟩
#guard writtenReasonsDeadline [] ⟨2026, 12, 18⟩ == ⟨2026, 12, 25⟩

-- Art. 5: points inside and outside the terminal, signed and with accessible information.
def inside : DesignatedPoint := ⟨true, true, true, true⟩
def carPark : DesignatedPoint := ⟨true, false, true, true⟩
#guard pointsCompliant [inside, carPark]
#guard !pointsCompliant [inside]
#guard !pointsCompliant [inside, { carPark with clearlySigned := false }]

-- Art. 6(2): notified three days ahead: transmit to the airports 36 hours before departure.
#guard transmissionLimit (dep - 3 * 1440) dep .departureAirport true == .atLatest (dep - 2160)
#guard transmissionLimit (dep - 3 * 1440) dep .operatingCarrier false == .asSoonAsPracticable
#guard transmissionLimit (dep - 3 * 1440) dep .operatingCarrier true == .atLatest (dep - 2160)
-- Art. 6(3): notified one day ahead: as soon as possible.
#guard transmissionLimit (dep - 1440) dep .departureAirport true == .asSoonAsPossible
def allRecipients : List Recipient := [.departureAirport, .arrivalAirport, .transitAirport, .operatingCarrier]
#guard recipients true false == allRecipients
#guard (recipients false true).length == 2
-- Art. 6(4)
#guard informDestination tunisParisEU
#guard !informDestination lisbonNewYork

-- Art. 7(1) and (4): boundary cases at the departure airport.
def atCheckIn (t : Nat) : Presentation := { checkInAt := some t }
def atPoint (t : Nat) : Presentation := { pointAt := some t }
-- Notified exactly 48 hours ahead, check-in exactly one hour ahead: guaranteed.
#guard departureDuty true (some (dep - 2880)) dep (atCheckIn (dep - 60)) == some .ensure
-- Notified 47 hours 59 minutes ahead: reasonable efforts only (Art. 7(3)).
#guard departureDuty true (some (dep - 2879)) dep (atCheckIn (dep - 60)) == some .reasonableEfforts
-- Check-in 59 minutes ahead, no stipulated time: Art. 7(4)(a)(ii) missed.
#guard departureDuty true (some (dep - 5000)) dep (atCheckIn (dep - 59)) == some .reasonableEfforts
-- Designated point exactly two hours ahead, no check-in presentation: guaranteed.
#guard departureDuty true (some (dep - 5000)) dep (atPoint (dep - 120)) == some .ensure
-- Designated point 1 hour 59 minutes ahead, no check-in presentation: missed.
#guard departureDuty true (some (dep - 5000)) dep (atPoint (dep - 119)) == some .reasonableEfforts
-- The carrier stipulated check-in 90 minutes ahead in writing; the person came 80 minutes ahead.
def stipulated : Presentation := { stipulatedCheckIn := some (dep - 90), checkInAt := some (dep - 80) }
#guard departureDuty true (some (dep - 5000)) dep stipulated == some .reasonableEfforts
#guard departureDuty true (some (dep - 5000)) dep { stipulated with checkInAt := some (dep - 95) } == some .ensure
-- No notification at all: reasonable efforts; no reservation: no Art. 7 duty.
#guard departureDuty true none dep (atCheckIn (dep - 180)) == some .reasonableEfforts
#guard departureDuty false (some (dep - 5000)) dep (atCheckIn (dep - 180)) == none

-- Arts. 1(2), 7(5), 7(6) and 18: arrival and transit at Union airports, and before 2008.
#guard airportDutyAt tunisParisOther .arrival true ⟨2026, 12, 15⟩ true none dep {} == some .ensure
#guard airportDutyAt lisbonNewYork (.transit .memberState) true ⟨2026, 12, 15⟩ true none dep {} == some .ensure
#guard airportDutyAt lisbonNewYork .departure true ⟨2008, 1, 10⟩ true (some 0) dep (atCheckIn 0) == none
#guard airportDutyAt lisbonNewYork .departure true ⟨2026, 12, 15⟩ true (some (dep - 2880)) dep (atPoint (dep - 120)) == some .ensure

-- Art. 7(1), second sentence: outward notified five days ahead; return ten days later with the
-- same carrier is covered, with another carrier it is not.
def ret : Nat := dep + 10 * 1440
#guard returnNotification (some (dep - 5 * 1440)) true none == some (dep - 5 * 1440)
#guard returnNotification (some (dep - 5 * 1440)) false none == none
#guard returnNotification (some (dep - 5 * 1440)) true (some (ret - 3000)) == some (dep - 5 * 1440)
#guard departureDuty true (returnNotification (some (dep - 5 * 1440)) true none) ret (atCheckIn (ret - 70)) == some .ensure

-- Art. 7(2): a guide dog notified under national rules; no national rule.
#guard assistanceDogAccommodated true true
#guard !assistanceDogAccommodated true false
#guard assistanceDogAccommodated false false

-- Art. 8: free for the passenger; EUR 1 200 000 of costs shared by a carrier with 3 million of
-- 12 million passengers: EUR 300 000.
#guard chargeToPassenger == 0
#guard chargeShare 120000000 3000000 12000000 == 30000000
#guard chargeShare 120000000 1 3 == 40000000
#guard chargeShare 100 1 3 == 33
#guard chargeShare 120000000 0 0 == 0

-- Art. 9(1): 150 000 movements is the threshold; Art. 9(1a) (2027): large carriers only.
#guard airportMustSetStandards 150000
#guard !airportMustSetStandards 149999
#guard carrierMustSetStandards .amended2704 false
#guard !carrierMustSetStandards .amended2704 true
#guard !carrierMustSetStandards .original false
#guard additionalChargeAllowed true true true true
#guard !additionalChargeAllowed true true true false
-- Art. 9(3) (2027): first five years from 30 December 2026.
#guard !commissionInformationDue ⟨2027, 6, 1⟩
#guard commissionInformationDue ⟨2028, 1, 1⟩
#guard commissionInformationDue ⟨2031, 12, 29⟩
#guard !commissionInformationDue ⟨2031, 12, 30⟩

-- Art. 10 and Annex II.
#guard carrierAssistanceDue (some (dep - 2880)) dep (atCheckIn (dep - 60)) true
#guard !carrierAssistanceDue (some (dep - 2880)) dep (atCheckIn (dep - 60)) false
#guard !carrierAssistanceDue none dep (atCheckIn (dep - 300)) true
#guard mobilityPiecesCarried 3 == 2
#guard mobilityPiecesCarried 1 == 1
#guard electricWheelchairWarned (dep - 2880) dep
#guard !electricWheelchairWarned (dep - 2000) dep
#guard (annexI .original).length == 18
#guard (annexI .amended2704).length == 19
#guard (annexII .original).length == 6
#guard (annexII .amended2704).length == 7
#guard !(annexI .original).contains .equipmentComplaintsProcedure
#guard (annexI (versionAt ⟨2028, 1, 1⟩)).contains .equipmentComplaintsProcedure

-- Art. 11 and Art. 12.
#guard trainingCompliant true true true
#guard !trainingCompliant true false true
#guard compensationOwed true .handledAtAirport
#guard compensationOwed true .onBoard
#guard !compensationOwed true .elsewhere
#guard !compensationOwed false .onBoard

-- Art. 13
#guard dutyAfterWaiver (some .ensure) true == some .ensure

-- Art. 14(1): Lisbon (State 1) to Paris (State 2); New York (none) to Paris.
#guard competentStates .original (some 1) (some 2) == [1, 2]
#guard competentStates .amended2704 (some 1) (some 2) == [1]
#guard competentStates .amended2704 none (some 2) == [2]
#guard competentStates .original (some 2) (some 2) == [2]
#guard competentStates .original (some 1) none == [1]

-- Art. 15 (2006): complaint sent to the Portuguese body about a French matter is forwarded.
#guard forwardTo 1 2 == some 2
#guard forwardTo 2 2 == none

-- Art. 15(2) (2027): flight on 15 January 2028: 15 January 2029 (a Monday); a compensation
-- request on 1 December 2028 extends it to 1 March 2029.
#guard Date.ofDays (complaintDeadline [] ⟨2028, 1, 15⟩ none) == ⟨2029, 1, 15⟩
#guard Date.ofDays (complaintDeadline [] ⟨2028, 1, 15⟩ (some ⟨2028, 12, 1⟩)) == ⟨2029, 3, 1⟩
#guard Date.ofDays (complaintDeadline [] ⟨2028, 1, 15⟩ (some ⟨2028, 6, 1⟩)) == ⟨2029, 1, 15⟩
-- Art. 15(3) (2027): complaint received on Monday 6 March 2028: acknowledgement by Wednesday
-- 15 March, reply by 6 April, final reply at the latest on 5 May.
#guard acknowledgementDeadline [] ⟨2028, 3, 6⟩ == ⟨2028, 3, 15⟩
#guard Date.ofDays (replyDeadline [] ⟨2028, 3, 6⟩) == ⟨2028, 4, 6⟩
#guard Date.ofDays (finalReplyLastDay ⟨2028, 3, 6⟩) == ⟨2028, 5, 5⟩
-- Art. 15a(4) and (5) (2027).
#guard Date.ofDays (escalationDeadline [] ⟨2028, 4, 3⟩) == ⟨2028, 7, 3⟩
#guard mayEscalateForSilence ⟨2028, 3, 6⟩ ⟨2028, 5, 8⟩ false
#guard !mayEscalateForSilence ⟨2028, 3, 6⟩ ⟨2028, 5, 6⟩ false
#guard !mayEscalateForSilence ⟨2028, 3, 6⟩ ⟨2028, 6, 1⟩ true
#guard bodyAcknowledgementDeadline ⟨2028, 7, 1⟩ == ⟨2028, 7, 15⟩

-- Arts. 17 and 17a.
#guard reportDue == ⟨2010, 1, 1⟩
#guard evaluationDue == ⟨2031, 12, 31⟩

end EuLaw.Aviation.ReducedMobility.Tests
