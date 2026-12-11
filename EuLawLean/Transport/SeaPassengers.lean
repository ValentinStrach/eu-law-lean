import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 1177/2010: passenger rights by sea and inland waterway

Source: Regulation (EU) No 1177/2010 of the European Parliament and of the Council of
24 November 2010 concerning the rights of passengers when travelling by sea and inland waterway
and amending Regulation (EC) No 2006/2004, OJ L 334, 17.12.2010, p. 1,
ELI <http://data.europa.eu/eli/reg/2010/1177/oj>, CELEX 32010R1177.

Version used: CELLAR lists one consolidated version, 02010R1177-20110106 (the date of entry into
force), but serves no English text for it (HTTP 404, December 2026). CELLAR metadata records no
act amending this Regulation, so the text in force is the original Official Journal text,
retrieved from CELLAR <http://publications.europa.eu/resource/celex/32010R1177> on
11 December 2026. CELLAR records Regulation (EU) 2017/2394 as implicitly repealing it: that is
the CPC Regulation, whose Art. 41 repeals Regulation (EC) No 2006/2004 with effect from
17 January 2020 and whose Annex (point 18) lists Regulation 1177/2010. Only Art. 30, which added
this Regulation to the Annex of 2006/2004, is thereby spent; the rest remains in force.

## Modelled

* Art. 2: scope (port of embarkation, Union carrier, cruises) and the exclusions of Art. 2(2)
  (12 passengers, crew of three, 500 metres, excursions, unpropelled and historic ships); the
  expired option of Art. 2(3) and the national exemption of Art. 2(4).
* Art. 3(e): definition of Union carrier, which makes the Art. 2(1)(b) proviso redundant.
* Art. 4(2): non-discriminatory tariffs. Art. 6: no waiver.
* Arts. 7 and 8: right to transport of disabled persons and persons with reduced mobility, the
  permitted grounds of refusal, the free accompanying person, the Annex I options after a denied
  embarkation, and the five working days for written reasons (Art. 8(5)).
* Art. 11: notification at least 48 hours before, presentation at most 60 minutes before, and the
  fallback duty of reasonable efforts. Art. 13(1): the 100 000 passenger threshold.
  Art. 15: compensation for mobility equipment.
* Art. 16(1): information within 30 minutes after scheduled departure.
* Art. 17: refreshments beyond 90 minutes, accommodation capped at EUR 80 per night for at most
  three nights.
* Art. 18: re-routing or reimbursement beyond 90 minutes; reimbursement within 7 days.
* Art. 19: compensation of 25 % or 50 % of the ticket price by scheduled journey band, the
  return-journey halving, the EUR 6 maximum cut-off, payment within one month.
* Art. 20: the exemption matrix (open tickets, prior information or passenger fault, weather,
  extraordinary circumstances), and Art. 2(1)(c) for cruise passengers.
* Art. 24: complaint within two months, acknowledgement within one month, final reply within two
  months. Arts. 26, 28, 29, 31: dates.

Not modelled: performing parties (Art. 5), accessibility and information duties (Arts. 9, 10, 12,
14, 22, 23, Annexes II to IV), further claims (Art. 21), enforcement bodies (Arts. 25, 27),
season-ticket arrangements (Art. 19(2)).

## Units

Times are minutes on a common clock (`Nat`), amounts in euro cents, rates in basis points.

## Assumptions

1. Art. 2(2)(d): "certified to carry up to 36 passengers" qualifies only the historical ships and
   their replicas; ships not propelled by mechanical means are excluded whatever their capacity.
2. Art. 3(e): a carrier offering a service to or from a port in a Member State is a Union carrier,
   so the Art. 2(1)(b) proviso is always met; it is derived, not a field
   (`unionCarrier_of_disembarkation`).
3. Art. 17(2): where the carrier uses the limit, each of the first three nights is capped at
   EUR 80 (per-night reading); nights beyond the third are not owed. The other reading (a total
   cap of EUR 80 times the nights, at most three) is `accommodationTotalReading`; the tests show
   that the two differ.
4. Art. 19(1) sets a minimum. `compensation` is that statutory minimum; a carrier may pay more.
   The percentage is applied to the price actually paid (Art. 19(3)), halved for a return journey
   (Art. 19(4)), rounded down to the cent, in a single division.
5. Art. 19(6): the carrier's cut-off is a parameter; amounts strictly below it are not paid; a
   valid cut-off is at most 600 cents.
6. Art. 2(3): the two years from 18 December 2012 end on 17 December 2014 included.
   Arts. 19(5) and 24(2): the month periods are computed with `Date.addMonths` (same date in the
   later month, or its last day), without the extension of Reg 1182/71 Art. 3(4), because these are
   time limits between private parties. Art. 8(5): working days follow Reg 1182/71 Art. 2(2), with
   the public holidays as a parameter, counted from the day after the request.
7. Art. 18(3): the 7 days run from the passenger's choice of reimbursement.
   Art. 19(6): `compensation` does not check `validCutoff`; a cut-off above 600 cents is unlawful
   but would still withhold payment in the model, so the theorems assume a valid one where it
   matters (`compensation_paid_above_6`).
8. Art. 17(2) applies "in the case of a cancellation or a delay in departure"; the need for an
   overnight stay is a fact of the case (`overnightStayNeeded`), not derived from minutes. The
   provisos "provided they are available or can reasonably be supplied" (Art. 17(1)) and "where
   and when physically possible" (Art. 17(2)) are not modelled.
9. The Chapter III functions take the facts of the disruption; `owedCompensation` gates them by
   the scope rules of Art. 2.
-/

namespace EuLaw.Transport.SeaPassengers

open EuLaw.Time

/-- Hours to minutes. -/
def hours (h : Nat) : Nat := 60 * h

/-! ## Scope (Arts. 2 and 3) -/

/-- Where a port is (Art. 3(b): territory to which the TFEU applies). -/
inductive Location where
  | memberState
  | thirdCountry
  deriving DecidableEq, Repr

/-- The kind of transport. -/
inductive Kind where
  /-- Art. 3(f): commercial passenger transport operated according to a published timetable. -/
  | passengerService
  /-- Art. 3(t): pleasure or recreation with accommodation, more than two nights on board. -/
  | cruise
  /-- Art. 2(2)(c): excursion or sightseeing tour other than a cruise. -/
  | excursion
  deriving DecidableEq, Repr

/-- The ship, for the exclusions of Art. 2(2). -/
structure Ship where
  /-- Number of passengers the ship is certified to carry. -/
  certifiedPassengers : Nat
  /-- Crew responsible for the operation of the ship. -/
  operatingCrew : Nat
  mechanicallyPropelled : Bool := true
  /-- Original, or individual replica, of a historical passenger ship designed before 1965, built
      predominantly with the original materials. -/
  historic : Bool := false
  deriving DecidableEq, Repr

/-- A passenger service or cruise, for the scope rules. -/
structure Service where
  kind : Kind
  embarkation : Location
  disembarkation : Location
  /-- The carrier is established in the territory of a Member State (Art. 3(e), first limb). -/
  carrierEstablishedInEU : Bool
  ship : Ship
  /-- One-way distance of the overall passenger service, in metres. -/
  distanceMetres : Nat
  /-- Seagoing ship of less than 300 gross tons in domestic transport, exempted by the Member
      State under Art. 2(3). -/
  art2_3Exempted : Bool := false
  /-- Service under public service obligations, a public service contract or integrated services,
      exempted by the Member State under Art. 2(4). -/
  art2_4Exempted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(e): a Union carrier is a carrier established in a Member State or offering passenger
    services operated to or from the territory of a Member State. -/
def unionCarrier (s : Service) : Bool :=
  s.carrierEstablishedInEU || s.embarkation == .memberState || s.disembarkation == .memberState

/-- Art. 2(1): passengers on (a) passenger services embarking in a Member State, (b) passenger
    services from a third country to a Member State operated by a Union carrier, (c) cruises
    embarking in a Member State. -/
def covered (s : Service) : Bool :=
  match s.kind with
  | .passengerService =>
      s.embarkation == .memberState ||
      (s.embarkation == .thirdCountry && s.disembarkation == .memberState && unionCarrier s)
  | .cruise => s.embarkation == .memberState
  | .excursion => false

/-- Art. 2(2): excluded are (a) ships certified to carry up to 12 passengers, (b) ships whose
    operating crew is not more than three persons or services under 500 metres one way,
    (c) excursion and sightseeing tours other than cruises, (d) ships not propelled by mechanical
    means and historical ships or replicas certified to carry up to 36 passengers
    (Assumption 1). -/
def excluded (s : Service) : Bool :=
  s.ship.certifiedPassengers ≤ 12 ||
  s.ship.operatingCrew ≤ 3 || s.distanceMetres < 500 ||
  s.kind == .excursion ||
  !s.ship.mechanicallyPropelled || (s.ship.historic && s.ship.certifiedPassengers ≤ 36)

/-- Art. 31: the Regulation applies from 18 December 2012. -/
def applicationDate : Date := ⟨2012, 12, 18⟩

/-- Art. 2(3): the option for small seagoing domestic ships ran for 2 years from
    18 December 2012, so until 17 December 2014 included. -/
def art2_3End : Date := ⟨2014, 12, 18⟩

/-- Art. 2(3) and (4): whether a Member State exemption removes the service from the Regulation on
    date `d`. The Art. 2(3) option has expired; the Art. 2(4) option has no end date. -/
def memberStateExempt (s : Service) (d : Date) : Bool :=
  (s.art2_3Exempted && decide (d.toDays < art2_3End.toDays)) || s.art2_4Exempted

/-- Arts. 2 and 31: the Regulation applies to the passenger of service `s` on date `d`. -/
def applies (s : Service) (d : Date) : Bool :=
  decide (applicationDate.toDays ≤ d.toDays) && covered s && !excluded s &&
  !memberStateExempt s d

/-! ## Non-discrimination and no waiver (Arts. 4 and 6) -/

/-- Art. 4(2): the tariffs quoted to customers of different nationalities (or by ticket vendors
    established in different Member States) for the same contract must be the same, without
    prejudice to social tariffs. -/
def tariffsNonDiscriminatory (socialTariff : Bool) (quotes : List Nat) : Bool :=
  socialTariff || quotes.all (· == quotes.headD 0)

/-- Art. 6: rights under the Regulation cannot be waived or limited by a clause in the transport
    contract, so a contractual cap leaves the statutory amount unchanged. -/
def owedDespiteClause (statutory : Nat) (_contractualCap : Option Nat) : Nat := statutory

/-! ## Disabled persons and persons with reduced mobility (Chapter II) -/

/-- Grounds on which a reservation, ticket or embarkation may be refused. -/
inductive RefusalGround where
  /-- Disability or reduced mobility as such (Art. 7(1)). -/
  | disabilityAsSuch
  /-- Applicable safety requirements (Art. 8(1)(a)). -/
  | safetyRequirements
  /-- Design of the ship or port infrastructure makes safe or feasible carriage impossible
      (Art. 8(1)(b)). -/
  | designImpossible
  deriving DecidableEq, Repr

/-- Arts. 7(1) and 8(1): a refusal is permitted only on the grounds of Art. 8(1). -/
def refusalPermitted : RefusalGround → Bool
  | .disabilityAsSuch => false
  | .safetyRequirements => true
  | .designImpossible => true

/-- Art. 7(2): reservations and tickets at no additional cost. Art. 8(4): on passenger services
    an accompanying person required by the carrier is carried free of charge; on cruises the
    Regulation does not say so and the ordinary fare is due. -/
def accompanyingPersonFare (k : Kind) (fare : Nat) : Nat :=
  if k == .passengerService then 0 else fare

/-- Annex I, point 1: the options offered after a denied embarkation under Art. 8(3). -/
inductive AnnexIOption where
  /-- Reimbursement within 7 days, with a return service where relevant (point 1(a)). -/
  | reimbursement
  /-- Re-routing at the earliest opportunity (point 1(b)). -/
  | reroutingEarliest
  /-- Re-routing at a later date at the passenger's convenience (point 1(c)). -/
  | reroutingLater
  deriving DecidableEq, Repr

/-- Art. 8(3): a person who holds a reservation or ticket and has complied with Art. 11(2) but is
    denied embarkation is offered the Annex I options; the re-routing options are conditional on
    all safety requirements being met. -/
def annexIOptions (compliedWith11_2 safetyMet : Bool) : List AnnexIOption :=
  if !compliedWith11_2 then []
  else if safetyMet then [.reimbursement, .reroutingEarliest, .reroutingLater]
  else [.reimbursement]

/-- The `n`-th working day after day number `start` (Reg 1182/71 Art. 2(2); Assumption 6). -/
def addWorkingDays (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | n + 1 => Reg1182_71.nextWorkingDay hol (addWorkingDays hol start n + 1)

/-- Art. 8(5): reasons for a refusal or for requiring an accompanying person are given in writing,
    on request, no later than five working days after the request (day number). -/
def writtenReasonsDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 5

/-- Art. 11(1)(a): 48 hours of notice, unless a shorter period is agreed. -/
def notificationPeriod (agreed : Option Nat) : Nat :=
  match agreed with
  | none => hours 48
  | some a => min a (hours 48)

/-- Art. 11(1)(a): the need for assistance was notified in time. -/
def notifiedInTime (notifiedAt neededAt : Nat) (agreed : Option Nat) : Bool :=
  notifiedAt + notificationPeriod agreed ≤ neededAt

/-- Art. 11(1)(b): the latest time at which the person must present himself. (i) The carrier may
    stipulate a time in writing, but not more than 60 minutes before the published embarkation
    time, so an earlier stipulation counts as 60 minutes before. (ii) Otherwise, 60 minutes before
    the published departure time, unless a shorter period is agreed. -/
def latestPresentation (stipulated : Option Nat) (embarkation departure : Nat)
    (agreed : Option Nat) : Nat :=
  match stipulated with
  | some t => max t (embarkation - 60)
  | none => departure - min 60 (agreed.getD 60)

/-- The duty of the carrier and terminal operator to assist. -/
inductive AssistanceDuty where
  /-- Art. 11(1): assistance as set out in Art. 10 is owed. -/
  | owed
  /-- Art. 11(4): all reasonable efforts only. -/
  | reasonableEfforts
  deriving DecidableEq, Repr

/-- Art. 11(1) and (4): assistance is owed when notified and presented in time; otherwise only
    reasonable efforts. -/
def assistanceDuty (notifiedOk : Bool) (arrivedAt latest : Nat) : AssistanceDuty :=
  if notifiedOk && decide (arrivedAt ≤ latest) then .owed else .reasonableEfforts

/-- Art. 13(1): quality standards are required of terminal operators and carriers with more than
    100 000 commercial passenger movements in the previous calendar year. -/
def qualityStandardsRequired (movementsPreviousYear : Nat) : Bool :=
  movementsPreviousYear > 100000

/-- Art. 15(1) and (3): liability for lost or damaged mobility equipment, for fault or neglect;
    fault is presumed for a shipping incident (Art. 3(u)) unless the carrier rebuts it; not where
    Art. 4 of Regulation (EC) No 392/2009 applies. -/
def equipmentLiability (fault shippingIncident presumptionRebutted reg392Applies : Bool) : Bool :=
  !reg392Applies && (fault || (shippingIncident && !presumptionRebutted))

/-- Art. 15(2): replacement value or, where applicable, the cost of repair. -/
def equipmentCompensation (replacementValue : Nat) (repairCost : Option Nat) : Nat :=
  repairCost.getD replacementValue

/-! ## Interrupted travel (Chapter III) -/

/-- The facts of a cancellation or delay. -/
structure Facts where
  kind : Kind := .passengerService
  /-- Departure from a port terminal (Art. 3(k)) rather than a port without a terminal. -/
  fromPortTerminal : Bool := true
  cancelled : Bool := false
  /-- Delay in departure the carrier reasonably expects (Arts. 17(1), 18(1)). -/
  expectedDepartureDelay : Nat := 0
  /-- Actual delay in departure (Art. 18(2)). -/
  departureDelay : Nat := 0
  /-- A stay of one or more nights, or longer than intended, becomes necessary (Art. 17(2)). -/
  overnightStayNeeded : Bool := false
  /-- Open ticket without a specified time of departure (Art. 20(1)). -/
  openTicket : Bool := false
  /-- Travel pass or season ticket (Art. 20(1)). -/
  travelPass : Bool := false
  /-- Informed of the cancellation or delay before buying the ticket (Art. 20(2)). -/
  informedBeforePurchase : Bool := false
  /-- Cancellation or delay caused by the passenger's fault (Art. 20(2)). -/
  passengerFault : Bool := false
  /-- Weather conditions endangering the safe operation of the ship, proved by the carrier
      (Art. 20(3), (4)). -/
  weather : Bool := false
  /-- Other extraordinary circumstances hindering performance that could not have been avoided
      even if all reasonable measures had been taken, proved by the carrier (Art. 20(4)). -/
  extraordinary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1): Arts. 17, 18 and 19 do not apply to open tickets without a departure time, except
    for travel passes and season tickets; by Art. 2(1)(c), Art. 20(1) does not apply to cruise
    passengers. -/
def openTicketExempt (f : Facts) : Bool :=
  f.kind != .cruise && f.openTicket && !f.travelPass

/-- Art. 20(2): prior information or passenger fault removes Arts. 17 and 19. -/
def priorKnowledgeExempt (f : Facts) : Bool :=
  f.informedBeforePurchase || f.passengerFault

/-- Art. 16(1): passengers are informed of a cancellation or delay no later than 30 minutes after
    the scheduled time of departure. -/
def informationDeadline (scheduledDeparture : Nat) : Nat := scheduledDeparture + 30

/-- Art. 16(2): reasonable efforts to inform of alternative connections; not for cruise
    passengers (Art. 2(1)(c)). -/
def connectionInformation (f : Facts) : Bool := f.kind != .cruise

/-- Art. 17(1): free snacks, meals or refreshments when a cancellation or a delay of more than
    90 minutes is expected, for passengers departing from port terminals; subject to Art. 20(1)
    and (2). -/
def refreshments (f : Facts) : Bool :=
  f.fromPortTerminal && (f.cancelled || f.expectedDepartureDelay > 90) &&
  !openTicketExempt f && !priorKnowledgeExempt f

/-- Art. 17(2): free accommodation and transport to it, where an overnight stay becomes
    necessary after a cancellation or delay in departure; subject to Art. 20(1), (2) and (3)
    (weather only). -/
def accommodation (f : Facts) : Bool :=
  f.fromPortTerminal && (f.cancelled || f.expectedDepartureDelay > 0 || f.departureDelay > 0) &&
  f.overnightStayNeeded && !openTicketExempt f && !priorKnowledgeExempt f && !f.weather

/-- Art. 17(2): EUR 80 per night. -/
def nightCap : Nat := 8000

/-- Art. 17(2): at most three nights. -/
def maxNights : Nat := 3

/-- Art. 17(2): the cost of accommodation ashore the carrier must bear, given the cost of each
    night (transport to and from the terminal is not included). If the carrier uses the limit,
    per-night reading (Assumption 3). -/
def accommodationDue (limit : Bool) (nights : List Nat) : Nat :=
  if limit then ((nights.take maxNights).map (fun c => min c nightCap)).sum else nights.sum

/-- Art. 17(2), other reading: a total cap of EUR 80 per night for at most three nights. -/
def accommodationTotalReading (nights : List Nat) : Nat :=
  min nights.sum (nightCap * min nights.length maxNights)

/-- Art. 18(1): immediate offer of re-routing or reimbursement at a port terminal when a
    cancellation or a delay of more than 90 minutes is expected; passenger services only
    (Art. 2(1)(c)); subject to Art. 20(1) only. -/
def reroutingOffer (f : Facts) : Bool :=
  f.kind == .passengerService && f.fromPortTerminal &&
  (f.cancelled || f.expectedDepartureDelay > 90) && !openTicketExempt f

/-- Art. 18(2): right to re-routing or reimbursement when a passenger service is cancelled or
    delayed in departure from a port for more than 90 minutes; subject to Art. 20(1) only. -/
def reroutingRight (f : Facts) : Bool :=
  f.kind == .passengerService && (f.cancelled || f.departureDelay > 90) && !openTicketExempt f

/-- Art. 18(3): reimbursement is paid within 7 days (Assumption 7). -/
def reimbursementDeadline (choice : Date) : Date := choice.addDays 7

/-- Art. 18(3): the full price of the parts not made, plus the parts made where the journey no
    longer serves any purpose. -/
def reimbursement (priceNotMade priceMade : Nat) (noPurpose : Bool) : Nat :=
  priceNotMade + if noPurpose then priceMade else 0

/-! ## Compensation for delay in arrival (Art. 19) -/

/-- Art. 19(1)(a) to (d): the scheduled journey bands. -/
inductive Band where
  /-- Up to 4 hours. -/
  | upTo4h
  /-- More than 4 hours, not exceeding 8 hours. -/
  | upTo8h
  /-- More than 8 hours, not exceeding 24 hours. -/
  | upTo24h
  /-- More than 24 hours. -/
  | over24h
  deriving DecidableEq, Repr

/-- Art. 19(1): the band of a scheduled journey of `scheduled` minutes. -/
def band (scheduled : Nat) : Band :=
  if scheduled ≤ 240 then .upTo4h
  else if scheduled ≤ 480 then .upTo8h
  else if scheduled ≤ 1440 then .upTo24h
  else .over24h

/-- Art. 19(1)(a) to (d): the delay giving 25 %: 1, 2, 3 or 6 hours. -/
def Band.threshold : Band → Nat
  | .upTo4h => 60
  | .upTo8h => 120
  | .upTo24h => 180
  | .over24h => 360

/-- Art. 19(1): the rate for a delay against a threshold: 25 % from a delay of at least the
    threshold, 50 % if the delay exceeds double the threshold. -/
def rateOf (threshold delay : Nat) : Nat :=
  if delay > 2 * threshold then 5000
  else if delay ≥ threshold then 2500
  else 0

/-- Art. 19(1): the minimum rate in basis points for a delay in arrival of `delay` minutes on a
    scheduled journey of `scheduled` minutes. -/
def rateBp (scheduled delay : Nat) : Nat := rateOf (band scheduled).threshold delay

/-- A claim for compensation. -/
structure Claim where
  /-- Art. 19(3): the price actually paid for the delayed passenger service. -/
  pricePaid : Nat
  /-- Art. 19(4): the ticket is for a return journey. -/
  returnJourney : Bool := false
  /-- Scheduled journey duration, in minutes. -/
  scheduled : Nat
  /-- Delay in arrival at the final destination, in minutes. -/
  arrivalDelay : Nat
  deriving DecidableEq, Repr

/-- Art. 19(1), (3), (4): the statutory minimum before the cut-off, rounded down to the cent; for a
    return journey, computed on half the price (Assumption 4). -/
def amount (c : Claim) : Nat :=
  c.pricePaid * rateBp c.scheduled c.arrivalDelay / (if c.returnJourney then 20000 else 10000)

/-- Art. 19 applies: not to cruise passengers (Art. 2(1)(c)), not under Art. 20(1), (2) or (4). -/
def compensationApplies (f : Facts) : Bool :=
  f.kind != .cruise && !openTicketExempt f && !priorKnowledgeExempt f &&
  !f.weather && !f.extraordinary

/-- Art. 19(6): the carrier's cut-off may not exceed EUR 6. -/
def validCutoff (cutoff : Nat) : Bool := cutoff ≤ 600

/-- Art. 19: the minimum compensation owed, given the carrier's cut-off (Assumption 5). -/
def compensation (f : Facts) (c : Claim) (cutoff : Nat := 0) : Nat :=
  if compensationApplies f && decide (cutoff ≤ amount c) then amount c else 0

/-- Arts. 2 and 19: compensation owed to the passenger of service `s` on date `d`; nothing when
    the Regulation does not apply. -/
def owedCompensation (s : Service) (d : Date) (f : Facts) (c : Claim) (cutoff : Nat := 0) : Nat :=
  if applies s d then compensation f c cutoff else 0

/-- Art. 19(5): compensation is paid within 1 month after the request (Assumption 6). -/
def paymentDeadline (request : Date) : Date := request.addMonths 1

/-! ## Complaints (Art. 24) -/

/-- Art. 24(2): a complaint is submitted within 2 months from the date on which the service was
    performed or should have been performed. -/
def complaintDeadline (service : Date) : Date := service.addMonths 2

/-- Art. 24(2): within 1 month of receipt, notice that the complaint is substantiated, rejected or
    still being considered. -/
def acknowledgementDeadline (receipt : Date) : Date := receipt.addMonths 1

/-- Art. 24(2): the final reply within 2 months from receipt. -/
def finalReplyDeadline (receipt : Date) : Date := receipt.addMonths 2

/-- Art. 24(2): the complaint is in time. -/
def complaintInTime (service submitted : Date) : Bool :=
  decide (submitted.toDays ≤ (complaintDeadline service).toDays)

/-! ## Dates (Arts. 26, 28, 29, 31) -/

/-- Publication in OJ L 334 of 17 December 2010. -/
def publication : Date := ⟨2010, 12, 17⟩

/-- Art. 31: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 26: enforcement reports by 1 June 2015 and every 2 years thereafter (`k`-th report,
    from 0). -/
def enforcementReportDue (k : Nat) : Date := ⟨2015 + 2 * k, 6, 1⟩

/-- Art. 28: Member States notify their penalty rules by 18 December 2012. -/
def penaltiesNotification : Date := ⟨2012, 12, 18⟩

/-- Art. 29: Commission report by 19 December 2015. -/
def commissionReport : Date := ⟨2015, 12, 19⟩

/-! ## Theorems -/

/-- Art. 3(e): a carrier operating a service to a port in a Member State is a Union carrier, so the
    proviso of Art. 2(1)(b) adds nothing. -/
theorem unionCarrier_of_disembarkation (s : Service) (h : s.disembarkation = .memberState) :
    unionCarrier s = true := by
  simp [unionCarrier, h]

/-- Art. 2(1)(a), (b): every passenger service touching a port in a Member State is covered,
    whatever the carrier. -/
theorem covered_passengerService (s : Service) (hk : s.kind = .passengerService)
    (h : s.embarkation = .memberState ∨ s.disembarkation = .memberState) : covered s = true := by
  cases he : s.embarkation <;> cases hd : s.disembarkation <;>
    simp_all [covered, unionCarrier]

/-- Art. 2(2)(a): a ship certified for at most 12 passengers is never covered. -/
theorem not_applies_small_ship (s : Service) (d : Date) (h : s.ship.certifiedPassengers ≤ 12) :
    applies s d = false := by
  simp [applies, excluded, h]

/-- Art. 2(2)(b): a service under 500 metres is never covered. -/
theorem not_applies_short_route (s : Service) (d : Date) (h : s.distanceMetres < 500) :
    applies s d = false := by
  simp [applies, excluded, h]

/-- Art. 2(3): the option for small seagoing domestic ships no longer has effect from
    18 December 2014. -/
theorem art2_3_spent (s : Service) (d : Date) (hs : s.art2_4Exempted = false)
    (hd : art2_3End.toDays ≤ d.toDays) : memberStateExempt s d = false := by
  have : ¬ d.toDays < art2_3End.toDays := by omega
  simp [memberStateExempt, hs, this]

/-- Art. 7(1): disability or reduced mobility as such is never a lawful ground of refusal. -/
theorem refusal_disability_never_permitted :
    refusalPermitted .disabilityAsSuch = false := rfl

/-- Art. 11(1)(a): 48 hours of notice always suffices, whatever shorter period is agreed. -/
theorem notifiedInTime_48h (t : Nat) (agreed : Option Nat) :
    notifiedInTime t (t + hours 48) agreed = true := by
  cases agreed <;> simp [notifiedInTime, notificationPeriod, hours] <;> omega

/-- Art. 11(1)(b)(i): the carrier can never require presentation more than 60 minutes before the
    published embarkation time. -/
theorem latestPresentation_stipulated (t e d : Nat) (agreed : Option Nat) :
    e - 60 ≤ latestPresentation (some t) e d agreed := by
  simp [latestPresentation]
  omega

/-- Art. 11(1)(b)(ii): without a stipulated time, the passenger never has to be there more than
    60 minutes before departure. -/
theorem latestPresentation_default (e d : Nat) (agreed : Option Nat) :
    d - 60 ≤ latestPresentation none e d agreed := by
  simp [latestPresentation]
  omega

private theorem sum_map_min_le (l : List Nat) (cap : Nat) :
    (l.map (fun c => min c cap)).sum ≤ cap * l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have := Nat.min_le_right x cap
    rw [Nat.mul_succ]
    omega

/-- Art. 17(2): when the carrier uses the limit, it never owes more than EUR 240 for
    accommodation ashore. -/
theorem accommodationDue_le (nights : List Nat) : accommodationDue true nights ≤ 24000 := by
  have h1 := sum_map_min_le (nights.take 3) 8000
  have h2 : (nights.take 3).length ≤ 3 := by
    simp only [List.length_take]
    exact Nat.min_le_left _ _
  have h3 : 8000 * (nights.take 3).length ≤ 8000 * 3 := Nat.mul_le_mul_left _ h2
  show ((nights.take 3).map (fun c => min c 8000)).sum ≤ 24000
  omega

/-- Art. 20(3): weather removes accommodation but never the refreshments of Art. 17(1). -/
theorem refreshments_ignore_weather (f : Facts) :
    refreshments { f with weather := true } = refreshments f := by
  simp [refreshments, openTicketExempt, priorKnowledgeExempt]

/-- Art. 20(2) to (4): prior information, passenger fault, weather and extraordinary circumstances
    never remove re-routing or reimbursement (Art. 18). -/
theorem reroutingRight_ignores_exemptions (f : Facts) (a b c d : Bool) :
    reroutingRight
        { f with informedBeforePurchase := a, passengerFault := b, weather := c, extraordinary := d }
      = reroutingRight f := by
  simp [reroutingRight, openTicketExempt]

/-- Art. 20(3): extraordinary circumstances other than weather do not remove accommodation. -/
theorem accommodation_ignores_extraordinary (f : Facts) :
    accommodation { f with extraordinary := true } = accommodation f := by
  simp [accommodation, openTicketExempt, priorKnowledgeExempt]

/-- Art. 18(1), (2): a delay of exactly 90 minutes gives no right to re-routing or
    reimbursement ("more than 90 minutes"). -/
theorem reroutingRight_90 (f : Facts) (hc : f.cancelled = false) (hd : f.departureDelay = 90) :
    reroutingRight f = false := by
  simp [reroutingRight, hc, hd]

/-- Art. 19(1): the rate is 0, 25 % or 50 %. -/
theorem rateOf_values (t d : Nat) : rateOf t d = 0 ∨ rateOf t d = 2500 ∨ rateOf t d = 5000 := by
  unfold rateOf
  split
  · simp
  · split <;> simp

/-- Art. 19(1): the statutory minimum rate never exceeds 50 %. -/
theorem rateBp_le (s d : Nat) : rateBp s d ≤ 5000 := by
  rcases rateOf_values (band s).threshold d with h | h | h <;> simp [rateBp, h]

/-- Art. 19(1), (3), (4): the statutory minimum compensation never exceeds half the price paid. -/
theorem compensation_le_half (f : Facts) (c : Claim) (cutoff : Nat) :
    compensation f c cutoff ≤ c.pricePaid / 2 := by
  have h1 : c.pricePaid * rateBp c.scheduled c.arrivalDelay ≤ c.pricePaid * 5000 :=
    Nat.mul_le_mul_left _ (rateBp_le _ _)
  have hA : amount c ≤ c.pricePaid / 2 := by
    unfold amount
    generalize c.pricePaid * rateBp c.scheduled c.arrivalDelay = x at h1 ⊢
    cases c.returnJourney <;> simp <;> omega
  unfold compensation
  split
  · exact hA
  · exact Nat.zero_le _

/-- Art. 19(1): for a fixed threshold, more delay never gives a lower rate. -/
theorem rateOf_mono (t : Nat) {d1 d2 : Nat} (h : d1 ≤ d2) : rateOf t d1 ≤ rateOf t d2 := by
  unfold rateOf
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 19(1): within the same band of scheduled duration, more delay never gives a lower
    rate. -/
theorem rateBp_mono_delay {s1 s2 d1 d2 : Nat} (hb : band s1 = band s2) (h : d1 ≤ d2) :
    rateBp s1 d1 ≤ rateBp s2 d2 := by
  unfold rateBp
  rw [hb]
  exact rateOf_mono _ h

/-- Art. 19(1): with all else fixed, more delay in arrival never gives less compensation, also
    with the carrier's cut-off. -/
theorem compensation_mono_delay (f : Facts) (c : Claim) (cutoff : Nat) {d : Nat}
    (h : c.arrivalDelay ≤ d) :
    compensation f c cutoff ≤ compensation f { c with arrivalDelay := d } cutoff := by
  have hr : rateBp c.scheduled c.arrivalDelay ≤ rateBp c.scheduled d :=
    rateBp_mono_delay rfl h
  have hm : amount c ≤ amount { c with arrivalDelay := d } := by
    unfold amount
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hr)
  unfold compensation
  generalize amount c = A at hm ⊢
  generalize amount { c with arrivalDelay := d } = B at hm ⊢
  cases compensationApplies f
  · simp
  · by_cases h1 : cutoff ≤ A <;> by_cases h2 : cutoff ≤ B <;> simp [h1, h2] <;> omega

/-- Art. 19(1): below the threshold of the band, nothing is owed. -/
theorem compensation_below_threshold (f : Facts) (c : Claim) (cutoff : Nat)
    (h : c.arrivalDelay < (band c.scheduled).threshold) : compensation f c cutoff = 0 := by
  have hr : rateBp c.scheduled c.arrivalDelay = 0 := by
    unfold rateBp rateOf
    split
    · omega
    · split
      · omega
      · rfl
  simp [compensation, amount, hr]

/-- Art. 19(1): a longer scheduled journey never has a lower threshold. -/
theorem threshold_mono {s1 s2 : Nat} (h : s1 ≤ s2) :
    (band s1).threshold ≤ (band s2).threshold := by
  unfold band
  repeat (first | (simp only [Band.threshold]; omega) | split)

/-- Art. 19(1): with the same delay, a longer scheduled journey never gives a higher rate. -/
theorem rateBp_antitone_scheduled {s1 s2 : Nat} (d : Nat) (h : s1 ≤ s2) :
    rateBp s2 d ≤ rateBp s1 d := by
  have := threshold_mono h
  unfold rateBp rateOf
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 19(6): with a valid cut-off, every statutory amount of at least EUR 6 is paid. -/
theorem compensation_paid_above_6 (f : Facts) (c : Claim) (cutoff : Nat)
    (hv : validCutoff cutoff = true) (ha : compensationApplies f = true) (h : 600 ≤ amount c) :
    compensation f c cutoff = amount c := by
  simp [validCutoff] at hv
  have : cutoff ≤ amount c := by omega
  simp [compensation, ha, this]

/-- Art. 2: a passenger outside the scope of the Regulation is owed nothing under Art. 19. -/
theorem owedCompensation_out_of_scope (s : Service) (d : Date) (f : Facts) (c : Claim)
    (cutoff : Nat) (h : applies s d = false) : owedCompensation s d f c cutoff = 0 := by
  simp [owedCompensation, h]

/-- Art. 2(1)(c): cruise passengers are never owed compensation under Art. 19. -/
theorem compensation_cruise (f : Facts) (c : Claim) (cutoff : Nat) (h : f.kind = .cruise) :
    compensation f c cutoff = 0 := by
  simp [compensation, compensationApplies, h]

/-- Art. 20(4): weather or extraordinary circumstances remove compensation. -/
theorem compensation_weather (f : Facts) (c : Claim) (cutoff : Nat) (h : f.weather = true) :
    compensation f c cutoff = 0 := by
  simp [compensation, compensationApplies, h]

/-- Art. 31: the Regulation entered into force on 6 January 2011. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2011, 1, 6⟩ := by decide

/-! ## Counterexamples -/

/-- Art. 19(1): compensation does not follow the relative delay. A 4-hour journey arriving
    1 hour late (25 % of the journey time) gives 25 %, but a journey of 4 hours and 1 minute
    arriving 1 hour 59 minutes late (almost 50 %) gives nothing, because it falls in the next
    band. -/
theorem relative_delay_counterexample : rateBp 240 60 = 2500 ∧ rateBp 241 119 = 0 := by decide

/-- Art. 19(1): 25 % applies from "at least" the threshold, but 50 % only when the delay
    "exceeds" double the threshold: a delay of exactly double gives 25 %. -/
theorem exactly_double_gives_quarter : rateBp 240 120 = 2500 ∧ rateBp 240 121 = 5000 := by
  decide

/-- Art. 19(6): a delay above the threshold does not always give a payment. With a ticket of
    EUR 20 and the maximum cut-off of EUR 6, the 25 % (EUR 5) is not paid. -/
theorem cutoff_counterexample :
    amount { pricePaid := 2000, scheduled := 60, arrivalDelay := 60 } = 500 ∧
    compensation {} { pricePaid := 2000, scheduled := 60, arrivalDelay := 60 } 600 = 0 := by
  decide

/-- Art. 20(3) and (4): weather and other extraordinary circumstances do not have the same
    effect: both remove compensation, but only weather removes accommodation. -/
theorem weather_vs_extraordinary :
    accommodation { cancelled := true, overnightStayNeeded := true, weather := true } = false ∧
    accommodation { cancelled := true, overnightStayNeeded := true, extraordinary := true }
      = true := by
  decide

/-- Art. 17(2): the per-night and the total reading of the cap differ when one night costs more
    than EUR 80 and another less (Assumption 3). -/
theorem accommodation_readings_differ :
    accommodationDue true [10000, 5000, 5000] = 18000 ∧
    accommodationTotalReading [10000, 5000, 5000] = 20000 := by
  decide

/-- Arts. 17(1) and 18(2): a passenger departing from a port without a terminal has the right to
    re-routing or reimbursement but no right to refreshments. -/
theorem port_without_terminal :
    reroutingRight { fromPortTerminal := false, departureDelay := 120 } = true ∧
    refreshments { fromPortTerminal := false, expectedDepartureDelay := 120 } = false := by
  decide

end EuLaw.Transport.SeaPassengers
