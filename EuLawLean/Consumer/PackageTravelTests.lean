import EuLawLean.Consumer.PackageTravel

/-!
# Package Travel Directive: tests

Realistic bookings, price revisions, cancellations and COVID-19 refunds run through
`EuLaw.Consumer.PackageTravel`. Evaluative findings are stated as assumptions of each test.
-/

namespace EuLaw.Consumer.PackageTravelTests

open EuLaw.Time EuLaw.Consumer.PackageTravel

/-! ## Versions (Arts. 28 and 29, Directives 2025/2647 and 2026/1024) -/

#guard versionAt ⟨2018, 6, 30⟩ == .directive90_314
#guard versionAt ⟨2018, 7, 1⟩ == .original
#guard versionAt ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2028, 9, 20⟩ == .adrAmended
#guard versionAt ⟨2029, 3, 28⟩ == .adrAmended
#guard versionAt ⟨2029, 3, 29⟩ == .revised2026

/-! ## Scope (Art. 2(2)) -/

-- A 10-hour coach day trip with a museum ticket, no overnight stay: excluded.
def dayTrip : Context := ⟨10, false, false, false⟩
-- A 20-hour trip with a night in a hotel: in scope.
def shortOvernight : Context := ⟨20, true, false, false⟩
-- A school choir's yearly trip, not for profit, limited group: excluded.
def choir : Context := ⟨72, true, true, false⟩
-- A business trip booked under the employer's framework agreement: excluded.
def corporate : Context := ⟨48, true, false, true⟩

#guard !inScope dayTrip
#guard inScope shortOvernight
#guard !inScope choir
#guard !inScope corporate
#guard inScope ⟨24, false, false, false⟩

/-! ## Packages and linked travel arrangements (Art. 3) -/

def flight : Service := ⟨.carriage, 30000, false, false⟩
def hotel : Service := ⟨.accommodation, 70000, false, false⟩
def car : Service := ⟨.vehicleRental, 20000, false, false⟩

-- Flight and hotel at an inclusive price: package (Art. 3(2)(b)(ii)).
def flightHotel : Booking := { services := [flight, hotel], inclusivePrice := true }
#guard flightHotel.isPackage
#guard !flightHotel.isLTA

-- The same two services booked separately, with no link at all: neither.
def separate : Booking := { services := [flight, hotel] }
#guard !separate.isPackage
#guard !separate.isLTA

-- Click-through: the airline passes name, card and e-mail; hotel booked 3 hours later.
def clickHotel : Booking :=
  { services := [flight, hotel], clickThrough := some ⟨true, true, true, 3⟩ }
#guard clickHotel.isPackage
-- Same, but the hotel is booked 30 hours later: not a package (Art. 3(2)(b)(v)).
def clickLate : Booking :=
  { services := [flight, hotel], clickThrough := some ⟨true, true, true, 30⟩ }
#guard !clickLate.isPackage
-- Exactly 24 hours later still counts.
#guard ({ services := [flight, hotel], clickThrough := some ⟨true, true, true, 24⟩ } :
  Booking).isPackage
-- Only a link, no e-mail transmitted, hotel booked 5 hours later: a linked travel arrangement
-- under Art. 3(5)(b).
def linkOnly : Booking :=
  { services := [flight, hotel], clickThrough := some ⟨true, true, false, 5⟩,
    targetedLinkHours := some 5 }
#guard !linkOnly.isPackage
#guard linkOnly.isLTA
-- Separate selection and payment on one visit to a travel agency: LTA (Art. 3(5)(a)).
#guard ({ services := [flight, car], singleVisitSeparatePayment := true } : Booking).isLTA

-- Hotel (EUR 700) with a spa voucher of EUR 100 at a total price: the spa is under 25 % of
-- EUR 800 and not advertised as essential, so no package (Art. 3(2), second subparagraph, (a)).
def spa : Service := ⟨.otherTourist, 10000, false, false⟩
def hotelSpa : Booking := { services := [hotel, spa], inclusivePrice := true }
#guard !hotelSpa.isPackage
-- Hotel with a EUR 300 ski pass (30 % of EUR 1 000): significant proportion, package.
def skiPass : Service := ⟨.otherTourist, 30000, false, false⟩
#guard ({ services := [hotel, skiPass], inclusivePrice := true } : Booking).isPackage
-- Boundary of recital 18: EUR 300 hotel and EUR 100 concert ticket, exactly 25 %: package.
def smallHotel : Service := ⟨.accommodation, 30000, false, false⟩
def ticket : Service := ⟨.otherTourist, 10000, false, false⟩
#guard ({ services := [smallHotel, ticket], inclusivePrice := true } : Booking).isPackage
-- A cheap concert ticket advertised as the highlight of the trip: package.
def highlight : Service := ⟨.otherTourist, 5000, true, false⟩
#guard ({ services := [hotel, highlight], soldAsPackage := true } : Booking).isPackage
-- A ski pass bought at the hotel desk after arrival: no package (point (b)).
def skiPassLater : Service := ⟨.otherTourist, 30000, false, true⟩
#guard !({ services := [hotel, skiPassLater], singlePointOfSale := true } : Booking).isPackage
-- With two main services the tourist-service exception never applies.
#guard ({ services := [flight, hotel, skiPassLater], inclusivePrice := true } : Booking).isPackage

/-! ## Pre-contractual information (Art. 5) -/

#guard PreContractInfo.complete ⟨true, true, true, true, true, true, true, true, true⟩
#guard !PreContractInfo.complete ⟨true, true, true, true, true, true, true, true, false⟩

/-! ## Price revision (Arts. 10 and 11) -/

def clause : PriceClause := ⟨true, true, true⟩
def start : Date := ⟨2027, 8, 1⟩
-- Fuel surcharge of EUR 60 notified on 1 July 2027 for a 1 August start: allowed.
def fuelNotice : IncreaseNotice := ⟨.fuel, 6000, ⟨2027, 7, 1⟩, true⟩
#guard increaseAllowed clause start fuelNotice
-- Notified on 13 July 2027 (19 days before): too late.
#guard !increaseAllowed clause start { fuelNotice with notifiedOn := ⟨2027, 7, 13⟩ }
-- Notified on 12 July 2027 (20 days before): in time.
#guard increaseAllowed clause start { fuelNotice with notifiedOn := ⟨2027, 7, 12⟩ }
-- Increase because the hotel raised its rates: not a permitted cause.
#guard !increaseAllowed clause start { fuelNotice with cause := .other }
-- A clause that does not mention the reduction right: no increase.
#guard !increaseAllowed ⟨true, false, true⟩ start fuelNotice
-- EUR 1 000 package: EUR 90 increase (9 %) allows termination; EUR 80 (8 %) does not.
#guard mayTerminateWithoutFee 100000 { priceIncrease := 9000 }
#guard !mayTerminateWithoutFee 100000 { priceIncrease := 8000 }
#guard mayTerminateWithoutFee 100000 { significantChange := true }
-- Fuel became EUR 40 cheaper; EUR 5 administrative costs are deducted.
#guard decreaseRefund clause 4000 500 == 3500
#guard decreaseRefund ⟨false, false, false⟩ 4000 500 == 0
-- Art. 11(1): an insignificant change to the hotel's room floor, reserved and notified.
#guard minorChangeAllowed true true true
#guard !minorChangeAllowed true false true

/-! ## Termination (Art. 12) -/

-- EUR 1 500 package, standardised fee of 30 %: refund EUR 1 050 of EUR 1 500 paid.
#guard travellerRefund 150000 150000 false (.standardised 45000) == 105000
-- No standardised fee: savings EUR 400, resale EUR 600, so the fee is EUR 500.
#guard terminationFee 150000 (.actual 40000 60000) == 50000
-- Hurricane at the destination: full refund.
#guard travellerRefund 150000 150000 true (.standardised 45000) == 150000

-- Notice periods for too few participants, in hours.
#guard cancellationNoticeHours 24 == 48
#guard cancellationNoticeHours 47 == 48
#guard cancellationNoticeHours 48 == 168
#guard cancellationNoticeHours 144 == 168
#guard cancellationNoticeHours 145 == 480
#guard cancellationNoticeHours 336 == 480

-- 14-day tour, 8 of 15 enrolled, cancelled 21 days (504 h) before: allowed.
def tour : MinParticipants := ⟨8, 15, 336, 0, 504⟩
#guard tour.organiserMayCancel
-- Cancelled 10 days (240 h) before: too late for a trip over six days.
#guard !({ tour with noticeLeadHours := 240 }).organiserMayCancel
-- A four-day trip cancelled 10 days before: allowed.
#guard ({ tour with tripHours := 96, noticeLeadHours := 240 }).organiserMayCancel
-- The contract fixes 30 days (720 h): 21 days is too late.
#guard !({ tour with contractLeadHours := 720 }).organiserMayCancel
-- Enough participants: no cancellation on this ground.
#guard !({ tour with enrolled := 15 }).organiserMayCancel

-- Terminated Monday 7 June 2027: refund by Monday 21 June 2027.
#guard refundTimely [] ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩
#guard !refundTimely [] ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩
-- Terminated Friday 4 June 2027: day 14 is Friday 18 June, a working day.
#guard refundTimely [] ⟨2027, 6, 4⟩ ⟨2027, 6, 18⟩
-- Terminated Saturday 5 June 2027: day 14 is Saturday 19 June, so Monday 21 June (Reg. 1182/71).
#guard refundTimely [] ⟨2027, 6, 5⟩ ⟨2027, 6, 21⟩

-- C-407/21: a voucher offered in March 2020 is not a refund, crisis legislation or not.
#guard !refundCompliant [] ⟨2020, 3, 16⟩ ⟨2020, 3, 20⟩ .voucher true
#guard refundCompliant [] ⟨2020, 3, 16⟩ ⟨2020, 3, 20⟩ .money true
#guard !refundCompliant [] ⟨2020, 3, 16⟩ ⟨2020, 6, 30⟩ .money true

/-! ## Lack of conformity (Arts. 13 and 14) -/

#guard mustRemedy false false
#guard !mustRemedy true false
#guard mayTerminateForNonConformity true false
-- Five necessary nights, with no longer Union period or applicable exception: three nights.
#guard accommodationNights 5 0 false == 3
-- Where Union passenger law applicable to the return gives four nights: four nights.
#guard accommodationNights 5 4 false == 4
-- A qualifying traveller's needs must be notified at least 48 hours before the start.
-- This includes the person accompanying a traveller with reduced mobility.
#guard accommodationNights 5 0
  (AccommodationTraveller.unaccompaniedMinor.notifiedException (some 48)) == 5
#guard accommodationNights 5 0
  (AccommodationTraveller.companionOfPersonWithReducedMobility.notifiedException (some 48)) == 5
#guard accommodationNights 5 0
  (AccommodationTraveller.companionOfPersonWithReducedMobility.notifiedException (some 47)) == 3
#guard !AccommodationTraveller.pregnant.notifiedException none
#guard !AccommodationTraveller.ordinary.notifiedException (some 72)

-- Seven necessary nights awaiting rerouting after volcanic ash closes the airspace.
-- Even if the airline could not have avoided the disruption, original Reg. 261/2004
-- imposes the full duty of care (McDonagh), so the organiser owes all seven nights.
private def ashReturn : CancelledReturnFlight := {
  scheduledDeparture := ⟨2026, 12, 12⟩, necessaryNights := 7,
  carrierDefence := some {
    circumstance := ⟨.annex .naturalDisaster, true⟩,
    directCausalLink := true, allReasonableMeasures := true } }
#guard ashReturn.accommodationDue == 7
#guard ({ ashReturn with necessaryNights := 0 }).accommodationDue == 0
#guard ({ ashReturn with scheduledDeparture := ⟨2027, 10, 22⟩ }).accommodationDue == 7

-- The same facts on the first day of amended Art. 9(6) permit a three-night cap.
private def revisedReturn := { ashReturn with scheduledDeparture := ⟨2027, 10, 23⟩ }
#guard revisedReturn.accommodationDue == 3
#guard ({ revisedReturn with carrierDefence := none }).accommodationDue == 7
-- Two independent protections: an infant under amended air law, and a companion of
-- a person with reduced mobility whose particular needs were notified to the organiser.
#guard ({ revisedReturn with specificAirPassengerNeeds := true }).accommodationDue == 7
#guard ({ revisedReturn with
    traveller := .companionOfPersonWithReducedMobility, noticeHoursBeforePackage := some 48 }).accommodationDue == 7
#guard ({ revisedReturn with
    traveller := .companionOfPersonWithReducedMobility, noticeHoursBeforePackage := some 47 }).accommodationDue == 3

-- C-396/21: pool and beach closed by COVID-19 rules on Gran Canaria, services worth EUR 300.
#guard priceReduction false 30000 == 30000
#guard compensation 50000 150000 (some .unavoidableExtraordinary) none false false == 0
#guard priceReduction true 30000 == 0
-- Contractual cap of three times the price (EUR 3 000 on a EUR 1 000 package).
#guard compensation 500000 100000 none (some 300000) false false == 300000
-- The same cap does not apply to personal injury.
#guard compensation 500000 100000 none (some 300000) true false == 500000
-- A cap of only twice the price is invalid.
#guard compensation 500000 100000 none (some 200000) false false == 500000

-- Art. 14(5): a flight cancelled under Reg. 261/2004 (2 000 km, intra-EU): EUR 400 under the
-- Regulation deducted from EUR 500 under the Directive.
def flight2000 : EuLaw.AirPassenger.Flight := ⟨.memberState, .memberState, true, 2000⟩
#guard reg261Cents flight2000 (.cancellation 3 none) false == 40000
#guard afterDeduction 50000 (reg261Cents flight2000 (.cancellation 3 none) false) == 10000
#guard limitationValid 2
#guard !limitationValid 1

/-! ## Insolvency protection (Arts. 17 and 19) -/

-- EUR 1 200 paid, flight included, repatriation estimated at EUR 300.
#guard securitySufficient 150000 120000 30000 true
#guard !securitySufficient 130000 120000 30000 true
#guard securitySufficient 130000 120000 30000 false
#guard !(LTATrader.packageRightsApply ⟨true, true⟩)
#guard LTATrader.packageRightsApply ⟨true, false⟩
#guard LTATrader.packageRightsApply ⟨false, true⟩

end EuLaw.Consumer.PackageTravelTests
