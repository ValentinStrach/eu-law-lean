import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.AirPassenger.Basic
import EuLawLean.AirPassenger.Reg261.Rerouting
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1107/2006: disabled persons and persons with reduced mobility in air travel

Source: Regulation (EC) No 1107/2006 of the European Parliament and of the Council of 5 July
2006 concerning the rights of disabled persons and persons with reduced mobility when travelling
by air, OJ L 204, 26.7.2006, p. 1, ELI <http://data.europa.eu/eli/reg/2006/1107/oj>,
CELEX 32006R1107.

Version used: the CELLAR consolidated version 02006R1107-20060815, the original text (no
amendment before 2026). CELLAR records one later amending act, Regulation (EU) 2026/2704 of
25 November 2026 on the enforcement of passenger rights (OJ L, 2026/2704, 10.12.2026), read in
full in this run: Article 2 of it amends this Regulation; it enters into force on 30 December
2026 (Art. 6 of 2026/2704: twentieth day following publication) and applies from 23 October
2027. Its changes are modelled as a second dated wording (`Version.amended2704`) where they touch
the rules modelled here: Art. 4(2) (accompanying person), Art. 9(1a) and (3) (quality standards
of air carriers), Art. 14(1) (competent enforcement body), Art. 15(2) and (3) and Art. 15a(4)
and (5) (complaint time limits), Art. 17a (evaluation date), Annexes I and II. Arts. 3, 6, 7,
8, 10, 12 and 18 are unchanged by it. Pending proposals were not checked against their text;
none is modelled. CELLAR links no judgment of the Court of Justice to this Regulation and none is
cited.

The module reuses `EuLaw.AirPassenger.Location`, `Flight` (with `euCarrier`, the operating
carrier being a Community carrier) and `hours`, the Art. 8 options of Regulation (EC) No 261/2004
(`EuLaw.AirPassenger.Reg261.Article8Option`) for Art. 4(1), third subparagraph, working days from
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`, the Regulation 1182/71 period end for the
2027 complaint time limits, and `entryIntoForce` of the Official Journal module. The
compensation itself under Art. 12 is governed by other law, in particular the Montreal
Convention and Regulation (EC) No 2027/97, modelled in `EuLaw.Aviation.CarrierLiability`.

## Checked figures and rules

* Art. 1(2): the Regulation applies on departure from, transit through or arrival at an airport
  in a Member State, for commercial passenger air services (Art. 2(l)). Art. 1(3): Arts. 3, 4
  and 10 also apply on departure from a third-country airport to a Member State airport on a
  Community carrier.
* Art. 2(a): disability or reduced mobility from a physical (sensory or locomotor, permanent or
  temporary) or intellectual disability, any other cause of disability, or age, whose situation
  needs the adaptation of the service.
* Art. 3: no refusal, on grounds of disability, of a reservation for a flight to or from a
  covered airport, nor of embarkation of a person with a valid ticket and reservation.
* Art. 4(1): derogations for safety requirements (a) or because the size of the aircraft or
  its doors makes embarkation or carriage physically impossible (b); reasonable efforts to
  propose an alternative after refusing a reservation; reimbursement or re-routing under
  Art. 8 of Regulation 261/2004 for a person denied embarkation and the accompanying person,
  re-routing and return flight only if all safety requirements are met. Art. 4(2): a companion
  may be required under the conditions of point (a); in the 2027 wording only by the air
  carrier, the companion of the person's choice travels free of charge where the carrier does
  not provide the assistance, and a change of companion is free up to 48 hours before the
  scheduled departure. Art. 4(4): reasons immediately; in writing, on request, within five
  working days of the request.
* Art. 6(2): a notification received at least 48 hours before the published departure is
  transmitted at least 36 hours before it to the managing bodies of the airports of departure,
  arrival and transit and to the operating carrier if the reservation was not made with it (as
  soon as practicable if its identity is not known). Art. 6(3): otherwise as soon as possible.
  Art. 6(4): after departure, the operating carrier informs the destination airport in a
  Member State.
* Art. 7(1): the managing body ensures the Annex I assistance if the need was notified at least
  48 hours before the published departure; the notification also covers a return flight
  contracted with the same carrier. Art. 7(2): assistance dogs subject to national notification
  rules. Art. 7(3): without notification, all reasonable efforts. Art. 7(4): presentation (a)
  for check-in at the time stipulated in advance and in writing or, if none, not later than one
  hour before the published departure, or (b) at a designated point at the stipulated time or,
  if none, not later than two hours before. Art. 7(5), (6): transit, transfer and arrival.
* Art. 8(1): no additional charge to the passenger. Art. 8(3), (4): a specific charge on
  airport users, shared in proportion to the passengers each carries to and from the airport.
* Art. 9(1): quality standards for every airport except those with annual traffic of less than
  150 000 commercial passenger movements; Art. 9(1a) (2027): every air carrier that is not a
  micro, small or medium-sized enterprise; Art. 9(3) (2027): information to the Commission
  during the first five years from 30 December 2026.
* Art. 10: the Annex II assistance by air carriers, free of charge, provided the conditions of
  Art. 7(1), (2) and (4) are met. Annex II: up to two pieces of mobility equipment in addition
  to medical equipment, electric wheelchairs subject to advance warning of 48 hours.
* Art. 12: compensation for mobility equipment lost or damaged while handled at the airport or
  on board, under international, Community and national law; Annex I: temporary replacement.
* Art. 13: obligations cannot be limited or waived.
* Art. 14(1): the enforcement body of the Member State of the departure or arrival airport; in
  the 2027 wording, the State of the departure airport, or of the arrival airport for a flight
  from a third country.
* Art. 15 (2027 wording): complaint within 12 months of the flight or three months after a
  compensation request, whichever is later; acknowledgement within seven working days; reply
  within one month, or a final reply in less than two months. Art. 15a(4), (5): to the
  complaint body within three months of a rejection, or after two months without reply;
  acknowledgement by the body within 14 calendar days.
* Art. 17: Commission report by 1 January 2010; Art. 17a (2027): evaluation by 31 December 2031.
* Art. 18: entry into force on the 20th day following publication (15 August 2006);
  application from 26 July 2008, Arts. 3 and 4 from 26 July 2007.

## Assumptions

1. Times are clock minutes on one scale (local times converted). "At least 48 hours before the
   published departure" is `notifiedAt + 48 h ≤ departure`, exact clock time. Regulation
   1182/71, Art. 3(1), whose hour rule (`GDPR.Breach.hourPeriodEnd`) counts forward from an
   event, is not applied to these periods counted back from a departure.
2. Art. 7(4): presenting oneself "at the time stipulated" is read as no later than that time;
   the text puts no cap on the time a carrier may stipulate, so none is modelled.
3. Art. 7(3) speaks only of the case where no notification is made in accordance with
   paragraph 1. A person who notified in time but presented late is read as receiving at least
   the same reasonable efforts (`departureDuty`), so that notifying never weakens the duty.
4. Art. 7(5) and (6) (transit, transfer, arrival) do not repeat the notification proviso; they
   are modelled literally as an unconditional duty to ensure the assistance.
5. Art. 7(1), second sentence: the return flight is covered by the earliest of the outward
   notification and any notification made for the return flight itself.
6. Art. 4(1), third subparagraph, applies to every denial of embarkation on grounds of
   disability, lawful or not; the return flight within the reimbursement option is not split
   out from `Article8Option.reimbursement`. The options are those of Art. 8(1) of Regulation
   261/2004 in its 2004 wording; Regulation 2026/2202 rewrites that Article from 23 October 2027
   (self-rerouting, refund periods, see `EuLaw.AirPassenger.Reg2026_2202`), which is not
   reflected here.
7. Art. 8(4): the share of an airport user is rounded down to the cent.
8. The 2027 time limits for acting (complaint, reply, escalation after a rejection) end under
   Regulation 1182/71 (`periodEnd`, with Art. 3(4) and (5)). The two-month marks of Art. 15(3)
   ("less than two months") and Art. 15a(4)(b) (no reply within two months) are plain calendar
   months (`Date.addMonths`), without the working-day extension: the final reply is due at the
   latest on the day before the two-month date.

Not modelled: Gibraltar (Art. 1(6), (7)), Art. 1(4), (5) (without prejudice and priority over
Directive 96/67), the remaining definitions of Art. 2, the content of the accessible
information duties (Art. 4(3), Annexes), Art. 7(7), Art. 8(2), (5), (6), Art. 9(2), (4) beyond
the charge conditions, the training content of Art. 11 (Boolean inputs), Art. 14(2), the
complaint procedure of the 2006 wording beyond its routing, penalties (Art. 16), and the
enforcement articles inserted by Regulation 2026/2704 (Arts. 14a, 14b, 15b) except the time
limits listed above.
-/

namespace EuLaw.Aviation.ReducedMobility

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.AirPassenger (Location Flight hours)

/-! ## Dates and versions (Art. 18; Regulation 2026/2704) -/

/-- Art. 18: publication in OJ L 204 of 26 July 2006, from which entry into force runs. -/
def published : Date := ⟨2006, 7, 26⟩

/-- Art. 18, first paragraph: entry into force, 15 August 2006. -/
def inForce : Date := ⟨2006, 8, 15⟩

/-- Art. 18, first paragraph: the 20th day following publication is 15 August 2006, the date of
    the consolidated version 02006R1107-20060815. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 18, second paragraph: Arts. 3 and 4 apply from 26 July 2007. -/
def earlyApplication : Date := ⟨2007, 7, 26⟩

/-- Art. 18, second paragraph: the other provisions apply from 26 July 2008. -/
def generalApplication : Date := ⟨2008, 7, 26⟩

/-- The provisions grouped by application date and scope rule (Art. 1(2), (3), Art. 18). -/
inductive Provision where
  /-- Arts. 3 and 4: refusal of carriage, derogations, information. -/
  | refusal
  /-- Art. 10 and Annex II: assistance by air carriers. -/
  | carrierAssistance
  /-- Arts. 5, 7, 8, 9 and Annex I: assistance under the responsibility of managing bodies. -/
  | airportAssistance
  /-- Arts. 6 and 11 to 16: transmission of information, training, compensation, enforcement. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18, second paragraph: the application date of each group. -/
def applicationDate : Provision → Date
  | .refusal => earlyApplication
  | .carrierAssistance => generalApplication
  | .airportAssistance => generalApplication
  | .other => generalApplication

/-- Art. 18, second paragraph: the provision applies on day `d`. -/
def appliesOn (p : Provision) (d : Date) : Bool := decide (applicationDate p ≤ d)

/-- Art. 18: no provision applies before 26 July 2007, and Arts. 3 and 4 apply first. -/
theorem applicationDate_ge (p : Provision) :
    earlyApplication ≤ applicationDate p := by
  cases p <;> decide

/-- Art. 6 of Regulation 2026/2704: its publication on 10 December 2026. -/
def amend2704Published : Date := ⟨2026, 12, 10⟩

/-- Art. 6 of Regulation 2026/2704: entry into force on 30 December 2026. -/
def amend2704InForce : Date := ⟨2026, 12, 30⟩

/-- Art. 6 of Regulation 2026/2704: the twentieth day following publication. -/
theorem amend2704_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amend2704Published none =
      amend2704InForce := by
  decide

/-- Art. 6 of Regulation 2026/2704: it applies from 23 October 2027. -/
def amend2704Applies : Date := ⟨2027, 10, 23⟩

/-- The wording of the Regulation in force (Art. 18; Art. 6 of Regulation 2026/2704). -/
inductive Version where
  /-- The 2006 text. -/
  | original
  /-- As amended by Article 2 of Regulation (EU) 2026/2704, from 23 October 2027. -/
  | amended2704
  deriving DecidableEq, Repr

/-- Art. 6 of Regulation 2026/2704: the wording applicable on day `d`. -/
def versionAt (d : Date) : Version :=
  if d < amend2704Applies then .original else .amended2704

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): the airport at which the passenger is, relative to the flight. -/
inductive Stop where
  /-- The airport of departure. -/
  | departure
  /-- The airport of arrival. -/
  | arrival
  /-- An airport of transit, located at `loc`. -/
  | transit (loc : Location)
  deriving DecidableEq, Repr

/-- Art. 1(2): where the airport of the stop is. -/
def Stop.location (f : Flight) : Stop → Location
  | .departure => f.departure
  | .arrival => f.arrival
  | .transit loc => loc

/-- Art. 1(2) and (3): the provision applies at stop `s` of flight `f`, a commercial passenger
    air service (Art. 2(l)) when `commercial` holds. Art. 1(3) extends Arts. 3, 4 and 10 to the
    third-country airport of departure of a flight to a Member State on a Community carrier. -/
def inScope (p : Provision) (f : Flight) (s : Stop) (commercial : Bool) : Bool :=
  commercial &&
    (s.location f == .memberState ||
      ((p == .refusal || p == .carrierAssistance) && s == .departure &&
        f.departure == .thirdCountry && f.arrival == .memberState && f.euCarrier))

/-- Art. 1(3): the extension never reaches the managing body's duties (Arts. 5 to 9), which only
    bind airports in a Member State. -/
theorem airport_duties_only_in_union (f : Flight) (s : Stop) (c : Bool)
    (h : inScope .airportAssistance f s c = true) : s.location f = .memberState := by
  unfold inScope at h
  cases hl : s.location f <;> simp_all

/-- Art. 2(a): causes of disability or reduced mobility. -/
inductive Cause where
  /-- Physical disability, sensory (permanent or temporary). -/
  | sensory
  /-- Physical disability, locomotor (permanent or temporary). -/
  | locomotor
  /-- Intellectual disability or impairment. -/
  | intellectual
  /-- Any other cause of disability. -/
  | otherDisability
  /-- Age. -/
  | age
  deriving DecidableEq, Repr

/-- Art. 2(a): the person, with the causes reducing mobility when using transport. -/
structure Person where
  /-- The causes of reduced mobility, empty if none. -/
  causes : List Cause
  /-- The situation needs appropriate attention and adaptation of the service. -/
  needsAdaptation : Bool
  deriving Repr

/-- Art. 2(a): a disabled person or person with reduced mobility. -/
def Person.isPRM (p : Person) : Bool := !p.causes.isEmpty && p.needsAdaptation

/-! ## Refusal of carriage and derogations (Arts. 3 and 4) -/

/-- Art. 3(a) and (b): what is refused. -/
inductive RefusalKind where
  /-- Art. 3(a): accepting a reservation. -/
  | reservation
  /-- Art. 3(b): embarking the person. -/
  | embarkation
  deriving DecidableEq, Repr

/-- Arts. 3 and 4(1): the facts of a refusal. -/
structure Refusal where
  kind : RefusalKind
  /-- The refusal is on grounds of disability or reduced mobility. -/
  onGroundsOfDisability : Bool
  /-- Art. 4(1)(a): needed to meet safety requirements of international, Union or national law
      or of the authority that issued the air operator's certificate. -/
  safetyRequirement : Bool
  /-- Art. 4(1)(b): the size of the aircraft or its doors makes embarkation or carriage
      physically impossible. -/
  sizeMakesImpossible : Bool
  /-- Art. 3(b): the person has a valid ticket and reservation. -/
  validTicketAndReservation : Bool
  deriving Repr

/-- Art. 4(1)(a) or (b): a derogation applies. -/
def derogation (r : Refusal) : Bool := r.safetyRequirement || r.sizeMakesImpossible

/-- Art. 3: the refusal is prohibited (on grounds of disability, no Art. 4(1) derogation, and for
    embarkation a valid ticket and reservation). -/
def prohibited (r : Refusal) : Bool :=
  r.onGroundsOfDisability && !derogation r &&
    (r.kind == .reservation || r.validTicketAndReservation)

/-- Art. 4(1), second subparagraph: after refusing a reservation under point (a) or (b), the
    carrier, agent or tour operator must make reasonable efforts to propose an alternative. -/
def mustProposeAlternative (r : Refusal) : Bool :=
  r.kind == .reservation && r.onGroundsOfDisability && derogation r

/-- Art. 4(1), third subparagraph: the options of Art. 8 of Regulation 261/2004 offered to a
    person denied embarkation and to the accompanying person; re-routing only if all safety
    requirements are met (Assumption 6). -/
def embarkationRemedies (safetyMet : Bool) : List EuLaw.AirPassenger.Reg261.Article8Option :=
  if safetyMet then [.reimbursement, .reroutingEarliest, .reroutingLater] else [.reimbursement]

/-- Art. 4(1), third subparagraph: the remedies after a refusal (empty unless embarkation was
    denied on grounds of disability). -/
def remedies (r : Refusal) (safetyMet : Bool) : List EuLaw.AirPassenger.Reg261.Article8Option :=
  if r.kind == .embarkation && r.onGroundsOfDisability then embarkationRemedies safetyMet else []

/-- Art. 4(1), third subparagraph: reimbursement is always offered after a denied embarkation. -/
theorem reimbursement_always (r : Refusal) (s : Bool) (hk : r.kind = .embarkation)
    (hg : r.onGroundsOfDisability = true) :
    EuLaw.AirPassenger.Reg261.Article8Option.reimbursement ∈ remedies r s := by
  cases s <;> simp [remedies, embarkationRemedies, hk, hg]

/-- Art. 4(1): a derogation makes any refusal lawful under Art. 3. -/
theorem derogation_not_prohibited (r : Refusal) (h : derogation r = true) :
    prohibited r = false := by
  simp [prohibited, h]

/-- Art. 4(1) and (2): who exercises the derogation. -/
inductive Actor where
  | airCarrier
  | agent
  | tourOperator
  deriving DecidableEq, Repr

/-- Art. 4(2): a companion may be required under the conditions of Art. 4(1)(a); in the 2027
    wording only by the air carrier. -/
def mayRequireCompanion (v : Version) (who : Actor) (safetyRequirement : Bool) : Bool :=
  safetyRequirement && (v == .original || who == .airCarrier)

/-- Art. 4(2), first subparagraph, second sentence (2027 wording): where the carrier requires a
    companion but does not provide the assistance needed, the person travels with a companion
    of their choice, free of charge and seated next to them. -/
def companionOfChoiceFree (v : Version) (companionRequired carrierProvidesAssistance : Bool) :
    Bool :=
  v == .amended2704 && companionRequired && !carrierProvidesAssistance

/-- Art. 4(2), second subparagraph (2027 wording): 48 hours, in minutes. -/
def companionChangeLead : Nat := 48 * 60

/-- Art. 4(2), second subparagraph (2027 wording): a different companion may be designated
    without charge up to 48 hours before the scheduled departure. -/
def companionChangeFree (v : Version) (requestAt scheduledDeparture : Nat) : Bool :=
  v == .amended2704 && decide (requestAt + companionChangeLead ≤ scheduledDeparture)

/-- Art. 4(4): five working days for written reasons. -/
def writtenReasonsDays : Nat := 5

/-- Art. 4(4): reasons given in writing, on request, within five working days of the request
    (Regulation 1182/71, holidays `hol`). -/
def writtenReasonsDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays
    (EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays writtenReasonsDays)

/-- Art. 4(4): five working days are at least five calendar days. -/
theorem writtenReasons_after (hol : List Date) (request : Date) :
    request.toDays + 5 ≤ (writtenReasonsDeadline hol request).toDays := by
  unfold writtenReasonsDeadline
  rw [(Date.ofDays_spec _).2]
  exact EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 5

/-! ## Designated points (Art. 5) -/

/-- Art. 5: a point of arrival and departure, as designated by the managing body. -/
structure DesignatedPoint where
  /-- Art. 5(1): within the airport boundary or under the managing body's direct control. -/
  withinBoundaryOrControlled : Bool
  /-- Art. 5(1): inside the terminal (points exist both inside and outside). -/
  insideTerminal : Bool
  /-- Art. 5(2): clearly signed. -/
  clearlySigned : Bool
  /-- Art. 5(2): basic information about the airport in accessible formats. -/
  accessibleInformation : Bool
  deriving Repr

/-- Art. 5(1) and (2): the designated points of an airport comply: each meets the conditions and
    there is at least one inside and one outside the terminal buildings. -/
def pointsCompliant (ps : List DesignatedPoint) : Bool :=
  ps.all (fun p => p.withinBoundaryOrControlled && p.clearlySigned && p.accessibleInformation) &&
    ps.any (·.insideTerminal) && ps.any (fun p => !p.insideTerminal)

/-! ## Notification and transmission (Art. 6) -/

/-- Arts. 6(2) and 7(1): 48 hours, in minutes. -/
def notificationLead : Nat := 48 * 60

/-- Art. 6(2): 36 hours, in minutes. -/
def transmissionLead : Nat := 36 * 60

/-- Arts. 6(2) and 7(1): the need for assistance was notified at least 48 hours before the
    published departure time (Assumption 1). -/
def notifiedInTime (notifiedAt departure : Nat) : Bool :=
  decide (notifiedAt + notificationLead ≤ departure)

/-- Art. 6(2)(a) and (b): who receives the information. -/
inductive Recipient where
  | departureAirport
  | arrivalAirport
  | transitAirport
  /-- Art. 6(2)(b): the operating carrier, if the reservation was not made with it. -/
  | operatingCarrier
  deriving DecidableEq, Repr

/-- Art. 6(2): the recipients of the information. -/
def recipients (transits bookedWithOperatingCarrier : Bool) : List Recipient :=
  [.departureAirport, .arrivalAirport] ++ (if transits then [.transitAirport] else []) ++
    (if bookedWithOperatingCarrier then [] else [.operatingCarrier])

/-- Art. 6(2) and (3): the time limit for transmission. -/
inductive TransmissionLimit where
  /-- Art. 6(2): at the latest at this minute (36 hours before the published departure). -/
  | atLatest (t : Nat)
  /-- Art. 6(2)(b): as soon as practicable, the operating carrier being unknown. -/
  | asSoonAsPracticable
  /-- Art. 6(3): as soon as possible. -/
  | asSoonAsPossible
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): the time limit for transmitting a notification received at `notifiedAt`
    to recipient `r`. -/
def transmissionLimit (notifiedAt departure : Nat) (r : Recipient)
    (operatingCarrierKnown : Bool) : TransmissionLimit :=
  if notifiedInTime notifiedAt departure then
    if r == .operatingCarrier && !operatingCarrierKnown then .asSoonAsPracticable
    else .atLatest (departure - transmissionLead)
  else .asSoonAsPossible

/-- Art. 6(2): a notification in time leaves at least 12 hours to transmit it, and the
    transmission limit is exactly 36 hours before departure. -/
theorem transmission_window (n dep : Nat) (h : notifiedInTime n dep = true) :
    n + 12 * 60 ≤ dep - transmissionLead ∧ dep - transmissionLead + transmissionLead = dep := by
  have h' : n + notificationLead ≤ dep := of_decide_eq_true h
  simp only [notificationLead, transmissionLead] at h' ⊢
  omega

/-- Art. 6(2): the time limit for a managing body always falls after the notification and
    before the departure. -/
theorem transmission_ordered (n dep : Nat) (r : Recipient) (k : Bool) (t : Nat)
    (h : transmissionLimit n dep r k = .atLatest t) : n < t ∧ t < dep := by
  unfold transmissionLimit at h
  split at h
  · rename_i hn
    have hw := transmission_window n dep hn
    split at h
    · exact TransmissionLimit.noConfusion h
    · injection h with h
      rw [← h]
      simp only [transmissionLead] at hw ⊢
      omega
  · exact TransmissionLimit.noConfusion h

/-- Art. 6(4): after departure, the operating carrier informs the managing body of the
    destination airport if it is in a Member State. -/
def informDestination (f : Flight) : Bool := f.arrival == .memberState

/-! ## Assistance at airports (Art. 7) -/

/-- Art. 7(4): how and when the person presented themselves (Assumption 2). -/
structure Presentation where
  /-- Art. 7(4)(a)(i): check-in time stipulated in advance and in writing, if any. -/
  stipulatedCheckIn : Option Nat := none
  /-- Art. 7(4)(b)(i): time stipulated for the designated point, if any. -/
  stipulatedPoint : Option Nat := none
  /-- When the person presented for check-in, if at all. -/
  checkInAt : Option Nat := none
  /-- When the person arrived at a point designated under Art. 5, if at all. -/
  pointAt : Option Nat := none
  deriving Repr

/-- Art. 7(4)(a)(ii): one hour before the published departure for check-in. -/
def checkInLead : Nat := 60

/-- Art. 7(4)(b)(ii): two hours before the published departure at the designated point. -/
def pointLead : Nat := 2 * 60

/-- Arts. 4(2), 6(2), 7(1) and Annex II: the leads in minutes are the hours of the text
    (`EuLaw.AirPassenger.hours`). -/
theorem leads_in_hours :
    notificationLead = hours 48 ∧ transmissionLead = hours 36 ∧ companionChangeLead = hours 48 ∧
      checkInLead = hours 1 ∧ pointLead = hours 2 := by
  decide

/-- Art. 7(4): presence at time `at_` meets the stipulated time, or, when none was stipulated,
    is not later than `lead` before the published departure. -/
def onTimeFor (stipulated : Option Nat) (lead departure : Nat) (at_ : Option Nat) :
    Bool :=
  match at_, stipulated with
  | none, _ => false
  | some t, some s => decide (t ≤ s)
  | some t, none => decide (t + lead ≤ departure)

/-- Art. 7(4)(a): presentation for check-in in time. -/
def checkInOnTime (p : Presentation) (departure : Nat) : Bool :=
  onTimeFor p.stipulatedCheckIn checkInLead departure p.checkInAt

/-- Art. 7(4)(b): arrival at a designated point in time. -/
def pointOnTime (p : Presentation) (departure : Nat) : Bool :=
  onTimeFor p.stipulatedPoint pointLead departure p.pointAt

/-- Art. 7(4): either condition (a) or condition (b) is met. -/
def presentedOnTime (p : Presentation) (departure : Nat) : Bool :=
  checkInOnTime p departure || pointOnTime p departure

/-- Art. 7(1) and (3): the level of the managing body's duty. -/
inductive Duty where
  /-- Art. 7(1), (5), (6): responsible for ensuring the Annex I assistance. -/
  | ensure
  /-- Art. 7(3): all reasonable efforts to provide it. -/
  | reasonableEfforts
  deriving DecidableEq, Repr

/-- Art. 7(1), (3) and (4): the managing body's duty at the departure airport for a flight for
    which the person holds a reservation (`none` without a reservation; Assumption 3). -/
def departureDuty (holdsReservation : Bool) (notifiedAt : Option Nat) (departure : Nat)
    (p : Presentation) : Option Duty :=
  if !holdsReservation then none
  else
    match notifiedAt with
    | some n =>
      if notifiedInTime n departure && presentedOnTime p departure then some .ensure
      else some .reasonableEfforts
    | none => some .reasonableEfforts

/-- Art. 7(1), second sentence: the notification valid for a return flight, given the outward
    notification and any notification for the return flight itself (Assumption 5). -/
def returnNotification (outward : Option Nat) (sameCarrier : Bool) (own : Option Nat) :
    Option Nat :=
  if sameCarrier then
    match outward, own with
    | some a, some b => some (min a b)
    | some a, none => some a
    | none, o => o
  else own

/-- Art. 7(2): a recognised assistance dog is accommodated if no national rule requires
    notification, or the notification was made under it. -/
def assistanceDogAccommodated (nationalRulesExist notifiedUnderThem : Bool) : Bool :=
  !nationalRulesExist || notifiedUnderThem

/-- Arts. 1(2), 7 and 18: the managing body's duty at stop `s` on day `d` (Assumption 4 for
    transit and arrival). `none`: no duty under Art. 7. -/
def airportDutyAt (f : Flight) (s : Stop) (commercial : Bool) (d : Date)
    (holdsReservation : Bool) (notifiedAt : Option Nat) (departure : Nat)
    (p : Presentation) : Option Duty :=
  if !(appliesOn .airportAssistance d && inScope .airportAssistance f s commercial) then none
  else
    match s with
    | .departure => departureDuty holdsReservation notifiedAt departure p
    | .transit _ => if holdsReservation then some .ensure else none
    | .arrival => some .ensure

/-- Art. 7(1) and (4): characterisation of the guaranteed assistance at departure. -/
theorem departureDuty_ensure_iff (r : Bool) (n dep : Nat) (p : Presentation) :
    departureDuty r (some n) dep p = some .ensure ↔
      r = true ∧ n + notificationLead ≤ dep ∧ presentedOnTime p dep = true := by
  unfold departureDuty notifiedInTime
  cases r <;> by_cases h1 : n + notificationLead ≤ dep <;> cases h2 : presentedOnTime p dep <;>
    simp [h1]

/-- Art. 7(1) and (4), the main guarantee: at a departure airport in a Member State, from
    26 July 2008, a person holding a reservation who notified at least 48 hours before the
    published departure and presented on time is always entitled to the managing body's
    assistance. -/
theorem notified_on_time_ensured (f : Flight) (d : Date) (n dep : Nat) (p : Presentation)
    (hloc : f.departure = .memberState) (hd : generalApplication ≤ d)
    (hn : n + 48 * 60 ≤ dep) (hp : presentedOnTime p dep = true) :
    airportDutyAt f .departure true d true (some n) dep p = some .ensure := by
  have h2 : appliesOn .airportAssistance d = true := by
    show decide (generalApplication ≤ d) = true
    exact decide_eq_true hd
  have h3 : inScope .airportAssistance f .departure true = true := by
    simp [inScope, Stop.location, hloc]
  have h4 : departureDuty true (some n) dep p = some .ensure := by
    rw [departureDuty_ensure_iff]
    exact ⟨rfl, by simp only [notificationLead]; omega, hp⟩
  simp only [airportDutyAt, h2, h3, Bool.and_self, Bool.not_true]
  exact h4

/-- Art. 7(4)(a)(ii): with no stipulated time, check-in at least one hour before departure and
    notification at least 48 hours before guarantee assistance. -/
theorem checkIn_default_ensured (f : Flight) (d : Date) (n dep t : Nat)
    (hloc : f.departure = .memberState) (hd : generalApplication ≤ d)
    (hn : n + 48 * 60 ≤ dep) (ht : t + 60 ≤ dep) :
    airportDutyAt f .departure true d true (some n) dep { checkInAt := some t } = some .ensure := by
  apply notified_on_time_ensured f d n dep _ hloc hd hn
  have hc : checkInOnTime { checkInAt := some t } dep = true := by
    show decide (t + checkInLead ≤ dep) = true
    exact decide_eq_true (by unfold checkInLead; omega)
  simp [presentedOnTime, hc]

/-- Art. 7(4)(b)(ii): with no stipulated time, arrival at a designated point at least two hours
    before departure and notification at least 48 hours before guarantee assistance, even
    without presenting at check-in. -/
theorem point_default_ensured (f : Flight) (d : Date) (n dep t : Nat)
    (hloc : f.departure = .memberState) (hd : generalApplication ≤ d)
    (hn : n + 48 * 60 ≤ dep) (ht : t + 120 ≤ dep) :
    airportDutyAt f .departure true d true (some n) dep { pointAt := some t } = some .ensure := by
  apply notified_on_time_ensured f d n dep _ hloc hd hn
  have hq : pointOnTime { pointAt := some t } dep = true := by
    show decide (t + pointLead ≤ dep) = true
    exact decide_eq_true (by unfold pointLead; omega)
  simp [presentedOnTime, hq]

/-- Art. 7(1): notifying earlier never weakens the guarantee. -/
theorem earlier_notification_mono (r : Bool) (n n' dep : Nat) (p : Presentation)
    (h : n' ≤ n) (he : departureDuty r (some n) dep p = some .ensure) :
    departureDuty r (some n') dep p = some .ensure := by
  rw [departureDuty_ensure_iff] at *
  obtain ⟨a, b, c⟩ := he
  exact ⟨a, by omega, c⟩

/-- Art. 7(1) and (3): a person holding a reservation always receives at least reasonable
    efforts at departure, notified or not (Assumption 3). -/
theorem reservation_some_duty (n : Option Nat) (dep : Nat) (p : Presentation) :
    departureDuty true n dep p ≠ none := by
  unfold departureDuty
  cases n with
  | none => simp
  | some n => cases h : (notifiedInTime n dep && presentedOnTime p dep) <;> simp [h]

/-- Art. 7(1), counterexample: a notification 47 hours 59 minutes before departure does not
    trigger the guarantee, even with a timely presentation. -/
theorem late_notification_not_ensured :
    departureDuty true (some 0) (48 * 60 - 1) { checkInAt := some 0 } = some .reasonableEfforts := by
  decide

/-- Art. 7(1), second sentence: an outward notification in time also covers a later return
    flight with the same carrier. -/
theorem return_covered (a depOut depRet : Nat) (own : Option Nat)
    (hin : notifiedInTime a depOut = true) (hle : depOut ≤ depRet) :
    ∃ n, returnNotification (some a) true own = some n ∧ notifiedInTime n depRet = true := by
  simp only [notifiedInTime, decide_eq_true_eq] at hin
  cases own with
  | none =>
    refine ⟨a, rfl, ?_⟩
    simp only [notifiedInTime, decide_eq_true_eq]; omega
  | some b =>
    refine ⟨min a b, rfl, ?_⟩
    simp only [notifiedInTime, decide_eq_true_eq]; omega

/-! ## Responsibility, charges and quality standards (Arts. 8 and 9) -/

/-- Art. 8(1): the additional charge to the disabled person or person with reduced mobility for
    the Annex I assistance, in cents: none. -/
def chargeToPassenger : Nat := 0

/-- Art. 8(3) and (4): the share of the specific charge (total `cost` in cents) borne by an
    airport user carrying `carried` of the `allCarried` passengers to and from the airport
    (Assumption 7). -/
def chargeShare (cost carried allCarried : Nat) : Nat :=
  if allCarried = 0 then 0 else cost * carried / allCarried

/-- Art. 8(4): no airport user bears more than the whole cost. -/
theorem chargeShare_le (cost c all : Nat) (h : c ≤ all) : chargeShare cost c all ≤ cost := by
  unfold chargeShare
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm all cost]
    exact Nat.mul_le_mul (Nat.le_refl _) h

/-- Art. 8(4): the share grows with the number of passengers carried. -/
theorem chargeShare_mono (cost all : Nat) {a b : Nat} (h : a ≤ b) :
    chargeShare cost a all ≤ chargeShare cost b all := by
  unfold chargeShare
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul (Nat.le_refl _) h)

/-- Art. 8(4): two airport users together never pay more than the cost when they carry no more
    than all passengers. -/
theorem chargeShare_two_le (cost a b all : Nat) (h : a + b ≤ all) :
    chargeShare cost a all + chargeShare cost b all ≤ cost := by
  unfold chargeShare
  split
  · exact Nat.zero_le _
  · rename_i h0
    have hpos : 0 < all := Nat.pos_of_ne_zero h0
    have h1 : cost * a / all * all ≤ cost * a := Nat.div_mul_le_self _ _
    have h2 : cost * b / all * all ≤ cost * b := Nat.div_mul_le_self _ _
    have hs : (cost * a / all + cost * b / all) * all ≤ cost * all := by
      rw [Nat.add_mul]
      have : cost * a + cost * b ≤ cost * all := by
        rw [← Nat.mul_add]; exact Nat.mul_le_mul (Nat.le_refl _) h
      omega
    exact Nat.le_of_mul_le_mul_right hs hpos

/-- Art. 9(1): airports with fewer annual commercial passenger movements are exempt. -/
def qualityStandardsThreshold : Nat := 150000

/-- Art. 9(1): the managing body must set quality standards. -/
def airportMustSetStandards (annualMovements : Nat) : Bool :=
  decide (qualityStandardsThreshold ≤ annualMovements)

/-- Art. 9(1a) (2027 wording): an air carrier that is not a micro, small or medium-sized
    enterprise must set service quality standards. -/
def carrierMustSetStandards (v : Version) (sme : Bool) : Bool :=
  v == .amended2704 && !sme

/-- Art. 9(4) and (5): the additional charge on a carrier for a higher standard or additional
    services requires an agreement, and must be transparent, cost-related and set after
    consultation of the carrier. -/
def additionalChargeAllowed (agreed transparent costRelated consulted : Bool) : Bool :=
  agreed && transparent && costRelated && consulted

/-- Art. 9(3) (2027 wording): information on performance to the Commission on request during
    the first five years from 30 December 2026. -/
def commissionInformationDue (d : Date) : Bool :=
  versionAt d == .amended2704 && decide (d < amend2704InForce.addMonths 60)

/-! ## Assistance by air carriers (Art. 10, Annex II) -/

/-- Art. 10: the Annex II assistance is due free of charge if the conditions of Art. 7(1), (2)
    and (4) are met (`dogOk` from `assistanceDogAccommodated`). There is no fallback duty. -/
def carrierAssistanceDue (notifiedAt : Option Nat) (departure : Nat) (p : Presentation)
    (dogOk : Bool) : Bool :=
  match notifiedAt with
  | some n => notifiedInTime n departure && presentedOnTime p departure && dogOk
  | none => false

/-- Art. 10: when the carrier owes the Annex II assistance, the managing body owes the Annex I
    assistance at departure. -/
theorem carrier_implies_airport (n dep : Nat) (p : Presentation) (dog : Bool)
    (h : carrierAssistanceDue (some n) dep p dog = true) :
    departureDuty true (some n) dep p = some .ensure := by
  simp only [carrierAssistanceDue, notifiedInTime, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [departureDuty_ensure_iff]
  exact ⟨rfl, h.1.1, h.1.2⟩

/-- Art. 10, counterexample: without notification, the managing body still makes reasonable
    efforts (Art. 7(3)) but the carrier owes nothing under Art. 10. -/
theorem no_notification_asymmetry (dep : Nat) (p : Presentation) :
    departureDuty true none dep p = some .reasonableEfforts ∧
      carrierAssistanceDue none dep p true = false := by
  exact ⟨rfl, rfl⟩

/-- Annex II: pieces of mobility equipment carried in addition to medical equipment. -/
def maxMobilityPieces : Nat := 2

/-- Annex II: pieces of mobility equipment the carrier must transport. -/
def mobilityPiecesCarried (requested : Nat) : Nat := min requested maxMobilityPieces

/-- Annexes I and II: electric wheelchairs subject to advance warning of 48 hours. -/
def electricWheelchairWarned (warnedAt departure : Nat) : Bool :=
  decide (warnedAt + 48 * 60 ≤ departure)

/-- Annex I: the assistance under the responsibility of managing bodies. -/
inductive AirportService where
  | announceArrival
  | pointToCheckIn
  | checkInAndBaggage
  | checkInToAircraft
  | boarding
  | doorToSeat
  | storeBaggage
  | seatToDoor
  | disembarking
  | aircraftToBaggageHall
  | baggageHallToPoint
  | connectingFlights
  | toilet
  | companionMayAssist
  | mobilityEquipmentHandling
  | temporaryReplacement
  /-- Annex I as replaced by Regulation 2026/2704 only. -/
  | equipmentComplaintsProcedure
  | assistanceDogHandling
  | accessibleInformation
  deriving DecidableEq, Repr

/-- Annex I in each wording. -/
def annexI : Version → List AirportService
  | .original =>
    [.announceArrival, .pointToCheckIn, .checkInAndBaggage, .checkInToAircraft, .boarding,
     .doorToSeat, .storeBaggage, .seatToDoor, .disembarking, .aircraftToBaggageHall,
     .baggageHallToPoint, .connectingFlights, .toilet, .companionMayAssist,
     .mobilityEquipmentHandling, .temporaryReplacement, .assistanceDogHandling,
     .accessibleInformation]
  | .amended2704 =>
    [.announceArrival, .pointToCheckIn, .checkInAndBaggage, .checkInToAircraft, .boarding,
     .doorToSeat, .storeBaggage, .seatToDoor, .disembarking, .aircraftToBaggageHall,
     .baggageHallToPoint, .connectingFlights, .toilet, .companionMayAssist,
     .mobilityEquipmentHandling, .temporaryReplacement, .equipmentComplaintsProcedure,
     .assistanceDogHandling, .accessibleInformation]

/-- Annex II: the assistance by air carriers. -/
inductive CarrierService where
  | assistanceDogInCabin
  /-- Annex II as replaced by Regulation 2026/2704 only. -/
  | equipmentComplaintsProcedure
  | mobilityEquipment
  | essentialInformation
  | seating
  | toilet
  | companionSeat
  deriving DecidableEq, Repr

/-- Annex II in each wording. -/
def annexII : Version → List CarrierService
  | .original =>
    [.assistanceDogInCabin, .mobilityEquipment, .essentialInformation, .seating, .toilet,
     .companionSeat]
  | .amended2704 =>
    [.assistanceDogInCabin, .equipmentComplaintsProcedure, .mobilityEquipment,
     .essentialInformation, .seating, .toilet, .companionSeat]

/-- Annexes I and II: the 2027 wording keeps every item of the 2006 wording. -/
theorem annexes_extended :
    (∀ s ∈ annexI .original, s ∈ annexI .amended2704) ∧
      (∀ s ∈ annexII .original, s ∈ annexII .amended2704) := by
  decide

/-! ## Training, compensation, no waiver (Arts. 11 to 13) -/

/-- Art. 11(a) to (c): the training duties of carriers and managing bodies, as inputs. -/
def trainingCompliant (assistStaffKnowledge awarenessTraining recruitAndRefresher : Bool) :
    Bool :=
  assistStaffKnowledge && awarenessTraining && recruitAndRefresher

/-- Art. 12: where the equipment was when lost or damaged. -/
inductive EquipmentPhase where
  /-- Handled at the airport. -/
  | handledAtAirport
  /-- Transported on board the aircraft. -/
  | onBoard
  /-- Elsewhere (for instance before being handed over). -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 12: the owner of lost or damaged wheelchairs, mobility equipment or assistive devices
    is compensated (the amount follows international, Union and national law, see
    `EuLaw.Aviation.CarrierLiability`); Annex I: temporary replacement in the same cases. -/
def compensationOwed (lostOrDamaged : Bool) (phase : EquipmentPhase) : Bool :=
  lostOrDamaged && phase != .elsewhere

/-- Art. 13: a purported waiver or limitation by the passenger leaves the duty unchanged. -/
def dutyAfterWaiver (d : Option Duty) (_waiverSigned : Bool) : Option Duty := d

/-- Art. 13: obligations cannot be limited or waived. -/
theorem no_waiver (d : Option Duty) (w : Bool) : dutyAfterWaiver d w = d := rfl

/-! ## Enforcement and complaints (Arts. 14 and 15, and Art. 15a of the 2027 wording) -/

/-- Art. 14(1): the Member States (by number) whose enforcement body is responsible for a
    flight with departure State `dep` and arrival State `arr` (`none`: third country). 2006:
    departure or arrival in its territory; 2027: departure, or arrival from a third country. -/
def competentStates (v : Version) (dep arr : Option Nat) : List Nat :=
  match v with
  | .original =>
    match dep, arr with
    | some a, some b => if a = b then [a] else [a, b]
    | some a, none => [a]
    | none, some b => [b]
    | none, none => []
  | .amended2704 =>
    match dep, arr with
    | some a, _ => [a]
    | none, some b => [b]
    | none, none => []

/-- Art. 14(1) (2027 wording): at most one enforcement body is responsible for a flight. -/
theorem amended_single_body (dep arr : Option Nat) :
    (competentStates .amended2704 dep arr).length ≤ 1 := by
  cases dep <;> cases arr <;> simp [competentStates]

/-- Art. 14(1), counterexample: under the 2006 wording a flight between two Member States falls
    under two enforcement bodies. -/
theorem original_two_bodies : (competentStates .original (some 1) (some 2)).length = 2 := by
  decide

/-- Art. 15(1) and (2) (2006 wording): the complaint goes first to the managing body or the
    carrier, then, failing satisfaction, to an enforcement body. -/
inductive ComplaintStep where
  | airportOrCarrier
  | enforcementBody
  deriving DecidableEq, Repr

/-- Art. 15(2) and (3) (2006 wording): the body that receives the complaint forwards it when the
    matter is the responsibility of another Member State's body. -/
def forwardTo (receiving responsible : Nat) : Option Nat :=
  if receiving = responsible then none else some responsible

/-- Art. 15(2) (2027 wording): last day to complain to the carrier or managing body: 12 months
    from the flight date, or three months after a compensation request, whichever is later
    (Regulation 1182/71, Assumption 8). Day number. -/
def complaintDeadline (hol : List Date) (flightDate : Date) (compensationRequest : Option Date) :
    Nat :=
  match compensationRequest with
  | some r => max (periodEnd hol flightDate (.months 12)) (periodEnd hol r (.months 3))
  | none => periodEnd hol flightDate (.months 12)

/-- Art. 15(2) (2027 wording): "whichever is later" never shortens the 12 months. -/
theorem complaintDeadline_ge (hol : List Date) (flightDate : Date) (r : Option Date) :
    periodEnd hol flightDate (.months 12) ≤ complaintDeadline hol flightDate r := by
  cases r with
  | none => exact Nat.le_refl _
  | some r => exact Nat.le_max_left _ _

/-- Art. 15(3) (2027 wording): acknowledgement of receipt within seven working days. -/
def acknowledgementDeadline (hol : List Date) (received : Date) : Date :=
  Date.ofDays (EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 7)

/-- Art. 15(3) (2027 wording): a reasoned reply within one month (day number). -/
def replyDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 15(3) (2027 wording): in justified cases, the final reply within less than two months
    of receipt: the last day is the day before the two-month date (Assumption 8). -/
def finalReplyLastDay (received : Date) : Nat :=
  (received.addMonths 2).toDays - 1

/-- Art. 15a(4)(a) (2027 wording): complaint to the body within three months of being informed
    of the rejection (day number). -/
def escalationDeadline (hol : List Date) (informedOfRejection : Date) : Nat :=
  periodEnd hol informedOfRejection (.months 3)

/-- Art. 15a(4)(b) (2027 wording): without a reply within two months of the original complaint,
    the person may turn to the body. -/
def mayEscalateForSilence (complaint today : Date) (replied : Bool) : Bool :=
  !replied && decide ((complaint.addMonths 2).toDays < today.toDays)

/-- Art. 15a(5) (2027 wording): the body acknowledges receipt within 14 calendar days. -/
def bodyAcknowledgementDeadline (received : Date) : Date := received.addDays 14

/-! ## Reports (Arts. 17 and 17a) -/

/-- Art. 17: the Commission reports by 1 January 2010. -/
def reportDue : Date := ⟨2010, 1, 1⟩

/-- Art. 17a(1) (2027 wording): the evaluation of service quality standards by 31 December
    2031. -/
def evaluationDue : Date := ⟨2031, 12, 31⟩

end EuLaw.Aviation.ReducedMobility
