import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 181/2011: rights of passengers in bus and coach transport

## Sources

* Regulation (EU) No 181/2011 of the European Parliament and of the Council of 16 February 2011
  concerning the rights of passengers in bus and coach transport and amending Regulation (EC)
  No 2006/2004, OJ L 55, 28.2.2011, p. 1, CELEX 32011R0181,
  ELI <http://data.europa.eu/eli/reg/2011/181/oj>.
* Text used: the act as published (CELEX 32011R0181), retrieved from CELLAR on 11 December
  2026, <http://publications.europa.eu/resource/celex/32011R0181>. CELLAR lists one
  consolidated version, 02011R0181-20110320 (dated the day of entry into force), but serves no
  text for it (404 in English, French and German, as HTML, XHTML and PDF, on 11 December 2026),
  so the text as published was used. CELLAR lists no later consolidated version.
* Time limits in days and months are computed with Regulation (EEC, Euratom) No 1182/71
  (`EuLaw.Time.Reg1182_71`).

Units: distances in kilometres, durations and clock times in minutes, money in euro cents.

## Modelled

* Art. 2: scope by type of service (regular or occasional), place of boarding and alighting and
  scheduled distance (250 km), the reduced set of provisions for regular services under 250 km
  (Art. 2(2)) and for occasional services (Art. 2(3)), the exemptions of domestic regular
  services (Art. 2(4)) and of services operated largely outside the Union (Art. 2(5)) with their
  4-year limit renewable once; Art. 34: entry into force and application from 1 March 2013.
* Art. 3: the definitions of regular and occasional services, cancellation and delay, as the
  inputs of the model.
* Art. 4: tickets and non-discriminatory contract conditions and tariffs.
* Arts. 5 and 6: liability for performing parties; no waiver, more favourable terms allowed.
* Art. 7: the floors of any national maximum limit (EUR 220 000 per passenger, EUR 1 200 per
  item of luggage) and full replacement or repair cost for mobility equipment.
* Art. 8: assistance after an accident, accommodation capped at EUR 80 a night for 2 nights.
* Arts. 9 and 10: right to transport of disabled persons and persons with reduced mobility, the
  two grounds of refusal, the choice after a refused boarding, the free accompanying person and
  written reasons within 5 working days.
* Arts. 12 to 14: assistance at designated terminals and on board, free of charge, conditional on
  notification 36 hours ahead and presentation at the stipulated time (at most 60 minutes before
  departure) or 30 minutes before departure; reasonable efforts otherwise (Art. 14(4)).
* Art. 16: training duties and the driver-training exemption of at most 5 years from 1 March
  2013. Art. 17: compensation for wheelchairs and mobility equipment. Art. 18: exemptions of
  domestic services from Chapter III.
* Art. 19: continuation, re-routing or reimbursement for a cancellation, a delay of more than
  120 minutes or overbooking; 50 % compensation of the ticket price if the choice is not
  offered; payment within 1 month or 14 days. Art. 20(1): information within 30 minutes.
  Art. 21: snacks and meals, and accommodation of at most EUR 80 a night for 2 nights, for
  journeys of more than 3 hours delayed by more than 90 minutes. Art. 23: open tickets and
  severe weather.
* Art. 27: complaints within 3 months, acknowledgement within 1 month, final reply within
  3 months.
* Arts. 29, 31 and 32: the dates of the enforcement reports, of the notification of penalties
  and of the Commission report.

Not modelled: Art. 1 (subject matter); Art. 2(6) (information of the Commission, except the
report date), Art. 2(7) (technical requirements) and Art. 2(8) (package tours cancelled for
other reasons); Art. 14(2), (3) and (5) (seating needs, receipt of notifications, designated
point); Art. 16(1)(a) (training of assistance staff); Art. 17(3) (temporary replacement
equipment); Art. 19(3) (inoperable vehicle); the qualitative content of Arts. 11, 15, 20(2) to
(4), 22, 24 to 26, 28 and 30 (access conditions, information duties, further claims,
complaint mechanism, enforcement bodies), beyond the booleans and dates below; Annexes I and II
(content of assistance and training); Art. 33 (amendment of the Annex of Regulation
2006/2004).

## Assumptions

* A passenger journey is given by the service it uses; boarding and alighting points are given
  as booleans (in a Member State or not). For occasional services, Art. 2(3) speaks of the
  "initial" boarding and "final" alighting point: the same booleans are read that way.
* Art. 2(4) and 2(5): an exemption is granted from 1 March 2013 "for a period no longer than
  4 years, which may be renewed once". Read together, no such exemption can run beyond 1 March
  2021 (4 + 4 years from the date of application). An exemption granted with a later end date is
  treated as effective only until that limit.
* Art. 16(2): the driver-training exemption runs at most 5 years from 1 March 2013, so it ends
  on 1 March 2018 at the latest; a later end date is cut at that limit.
* Art. 18: an exemption of domestic regular services from Chapter III is "without prejudice to
  Art. 2(2)". It is read as unable to remove, for services shorter than 250 km, the provisions
  that Art. 2(2) makes applicable to them. For services of 250 km or more it may remove any
  Chapter III provision, provided the national protection is at least equivalent.
* Art. 7(2): a national maximum limit below the floor is overridden by the floor: the effective
  limit is the larger of the national limit and the floor. No national limit means full damage.
* Art. 19(1): "delayed in departure ... for more than 120 minutes" is strict: exactly 120
  minutes gives no right. The same for 90 minutes in Art. 21 and 3 hours of scheduled duration.
  The delay is the one the carrier "reasonably expects" (Art. 19(1)) or the actual one
  (Art. 19(4)); the model takes it as an input.
* Art. 19(2): the 50 % compensation is owed only where paragraph 1 applies, i.e. on departure
  from a terminal; Art. 19(4) (bus stops) refers to the rights of paragraph 1, not to
  paragraph 2. Overbooking is mentioned only in paragraph 1, so it gives no Art. 19 right at a
  bus stop. Half of an odd number of cents is rounded down.
* Art. 21 and Art. 8: the carrier "may limit" the accommodation cost; the amount it must bear is
  modelled as the cost of each of the first two nights, each capped at EUR 80. Transport to and
  from the accommodation is not included in the cap (Art. 21(b)).
* Art. 10(5): the 5 working days run from the day after the request, with Saturdays, Sundays and
  a list of public holidays excluded (Reg 1182/71 Art. 2(2)).
* Arts. 19(2), 19(5) and 27: periods are computed with Reg 1182/71 (`periodEnd`), including the
  roll-over to the next working day of Art. 3(4).
* Art. 14(1): times are clock times in minutes on a single scale; 36 hours are 2160 minutes.
* Art. 14(1) and (4): Art. 14(4) speaks only of a missing notification. A person notified in
  time who presents late at the designated point does not meet the conditions of Art. 14(1)
  either; the model gives such a person the same reasonable-efforts duty. The text is silent on
  this case.
-/

namespace EuLaw.Transport.BusPassengers

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 34) -/

/-- Art. 34: the Regulation applies from 1 March 2013. -/
def applicationDate : Date := ⟨2013, 3, 1⟩

/-- Art. 34: entry into force on the 20th day following publication (OJ L 55, 28.2.2011). -/
def entryIntoForce : Date := (⟨2011, 2, 28⟩ : Date).addDays 20

/-- Art. 2(4) and 2(5): latest possible end of an exemption, 4 years renewed once from the date
    of application (see Assumptions). -/
def exemptionLimit : Date := applicationDate.addMonths (12 * 8)

/-- Art. 16(2): latest end of the driver-training exemption, 5 years from 1 March 2013. -/
def trainingExemptionLimit : Date := (⟨2013, 3, 1⟩ : Date).addMonths (12 * 5)

/-- Art. 31: notification of the penalty rules to the Commission by 1 March 2013. -/
def penaltiesNotificationDate : Date := ⟨2013, 3, 1⟩

/-- Art. 32: Commission report by 2 March 2016. -/
def commissionReportDate : Date := ⟨2016, 3, 2⟩

/-- Arts. 2(6) and 18(2): Commission report on exemptions by 2 March 2018. -/
def exemptionsReportDate : Date := ⟨2018, 3, 2⟩

/-- Art. 29: the `n`-th enforcement report (from 0) is due on 1 June of 2015 + 2n. -/
def enforcementReportDue (n : Nat) : Date := ⟨2015 + 2 * n, 6, 1⟩

/-! ## Provisions and scope (Art. 2) -/

/-- The provisions whose application depends on the scope rules of Art. 2, at the granularity
    used by Art. 2. Arts. 1 to 3 and 29 to 34 are addressed to Member States or the Commission
    and are not listed. -/
inductive Provision where
  | art4_1 | art4_2 | art5 | art6 | art7 | art8
  | art9 | art10_1 | art10_2to5 | art11 | art12 | art13 | art14 | art15
  | art16_1a | art16_1b | art17_1_2 | art17_3 | art18
  | art19 | art20 | art21 | art22 | art23
  | art24 | art25 | art26 | art27 | art28
  deriving DecidableEq, Repr

namespace Provision

/-- All listed provisions. -/
def all : List Provision :=
  [art4_1, art4_2, art5, art6, art7, art8, art9, art10_1, art10_2to5, art11, art12, art13, art14,
   art15, art16_1a, art16_1b, art17_1_2, art17_3, art18, art19, art20, art21, art22, art23,
   art24, art25, art26, art27, art28]

/-- Art. 2(2) and 2(4): the core provisions that apply to regular services under 250 km and that
    no exemption under Art. 2(4) can remove: Art. 4(2), Art. 9, Art. 10(1), Art. 16(1)(b),
    Art. 16(2) (which only qualifies 16(1)(b)), Art. 17(1) and (2), Arts. 24 to 28. -/
def core : Provision → Bool
  | art4_2 | art9 | art10_1 | art16_1b | art17_1_2 | art24 | art25 | art26 | art27 | art28 => true
  | _ => false

/-- Chapter III (Arts. 9 to 18). -/
def chapterIII : Provision → Bool
  | art9 | art10_1 | art10_2to5 | art11 | art12 | art13 | art14 | art15
  | art16_1a | art16_1b | art17_1_2 | art17_3 | art18 => true
  | _ => false

/-- Art. 2(3): the provisions that do not apply to occasional services: Arts. 9 to 16,
    Art. 17(3), and Chapters IV (Arts. 19 to 23), V (Arts. 24 to 27) and VI (Art. 28). -/
def excludedForOccasional : Provision → Bool
  | art9 | art10_1 | art10_2to5 | art11 | art12 | art13 | art14 | art15
  | art16_1a | art16_1b | art17_3
  | art19 | art20 | art21 | art22 | art23
  | art24 | art25 | art26 | art27 | art28 => true
  | _ => false

end Provision

/-- Art. 3(a), (b): regular and occasional services. -/
inductive ServiceKind where
  | regular
  | occasional
  deriving DecidableEq, Repr

/-- A bus or coach service, as seen from one passenger's journey. -/
structure Service where
  kind : ServiceKind
  /-- Scheduled distance of the service (Art. 2(1)). -/
  scheduledDistance : Nat
  /-- The passenger's (initial) boarding point is in a Member State. -/
  boardingInMS : Bool
  /-- The passenger's (final) alighting point is in a Member State. -/
  alightingInMS : Bool
  /-- A domestic service (Arts. 2(4) and 18). -/
  domestic : Bool := false
  /-- A significant part of the service, with at least one scheduled stop, is operated outside
      the Union (Art. 2(5)). -/
  largelyOutsideUnion : Bool := false
  deriving Repr

/-- Exemptions granted by the Member State concerned. End dates are exclusive. -/
structure Exemptions where
  /-- Art. 2(4): exemption of domestic regular services, until this date. -/
  domesticUntil : Option Date := none
  /-- Art. 2(5): exemption of services operated largely outside the Union, until this date. -/
  outsideUnionUntil : Option Date := none
  /-- Art. 18(1): Chapter III provisions from which domestic regular services are exempted. -/
  chapterIII : List Provision := []
  /-- Art. 18(1): the national protection of disabled persons and persons with reduced mobility
      is at least the same as under the Regulation. -/
  nationalEquivalent : Bool := false
  /-- Art. 16(2): exemption from Art. 16(1)(b) for the training of drivers, until this date. -/
  driverTrainingUntil : Option Date := none
  deriving Repr

/-- No exemptions. -/
def Exemptions.none : Exemptions := {}

/-- An exemption with end date `endDate` is active on day `d` if `d` is before both its end and
    the legal limit (Assumptions). -/
def activeUntil (endDate : Option Date) (limit d : Date) : Bool :=
  match endDate with
  | none => false
  | some u => decide (d.toDays < u.toDays) && decide (d.toDays < limit.toDays)

/-- Art. 2(1): the full regime applies to regular services of 250 km or more with the boarding or
    the alighting point in a Member State. -/
def fullRegime (s : Service) : Bool :=
  s.kind == .regular && (s.boardingInMS || s.alightingInMS) && decide (250 ≤ s.scheduledDistance)

/-- Art. 2(1) to (3), before exemptions: whether provision `p` applies to the journey. -/
def baseApplies (s : Service) (p : Provision) : Bool :=
  (s.boardingInMS || s.alightingInMS) &&
  match s.kind with
  | .regular => decide (250 ≤ s.scheduledDistance) || p.core
  | .occasional => !p.excludedForOccasional

/-- Arts. 2, 16(2), 18 and 34: whether provision `p` applies to the journey on day `d`. -/
def applies (s : Service) (ex : Exemptions) (d : Date) (p : Provision) : Bool :=
  decide (applicationDate.toDays ≤ d.toDays) &&
  baseApplies s p &&
  -- Art. 2(4): domestic regular services, all but the core provisions.
  !(s.kind == .regular && s.domestic && !p.core &&
      activeUntil ex.domesticUntil exemptionLimit d) &&
  -- Art. 2(5): regular services operated largely outside the Union.
  !(s.kind == .regular && s.largelyOutsideUnion &&
      activeUntil ex.outsideUnionUntil exemptionLimit d) &&
  -- Art. 18: Chapter III, without prejudice to Art. 2(2).
  !(s.kind == .regular && s.domestic && ex.nationalEquivalent && p.chapterIII &&
      ex.chapterIII.contains p && !(decide (s.scheduledDistance < 250) && p.core))

/-- Art. 16(1)(b) and 16(2): drivers must be trained in disability awareness on day `d`. -/
def driverTrainingRequired (s : Service) (ex : Exemptions) (d : Date) : Bool :=
  applies s ex d .art16_1b && !activeUntil ex.driverTrainingUntil trainingExemptionLimit d

/-! ## Art. 4 to 6: tickets, non-discrimination, performing parties, no waiver -/

/-- How a tariff or contract condition is differentiated. -/
structure TariffBasis where
  /-- Directly or indirectly by the nationality of the final customer. -/
  byNationality : Bool := false
  /-- By the place of establishment of the carrier or ticket vendor within the Union. -/
  byEstablishment : Bool := false
  /-- A social tariff (Art. 4(2) "without prejudice to social tariffs"). -/
  socialTariff : Bool := false
  deriving Repr

/-- Art. 4(2): a tariff is lawful if it is not differentiated by nationality or establishment,
    or if it is a social tariff. -/
def tariffLawful (t : TariffBasis) : Bool :=
  t.socialTariff || !(t.byNationality || t.byEstablishment)

/-- Art. 4(1): a ticket must be issued unless other documents give entitlement to transport;
    it may be electronic. -/
def ticketRequired (otherEntitlement : Bool) : Bool := !otherEntitlement

/-- Art. 5: the carrier, travel agent, tour operator or terminal managing body that entrusted an
    obligation (`entrusting`), and the performing carrier, ticket vendor or other person to whom
    it was entrusted (`performing`). -/
inductive LiableParty where
  | entrusting
  | performing
  deriving DecidableEq, Repr

/-- Art. 5(1): the party who entrusted an obligation stays liable for the performing party;
    Art. 5(2): the performing party is also bound by the entrusted obligation. -/
def liableParties (entrusted : Bool) : List LiableParty :=
  if entrusted then [.entrusting, .performing] else [.entrusting]

/-- Art. 6: an amount owed to the passenger after a contract term: limitations and waivers are
    void (Art. 6(1)), more favourable terms apply (Art. 6(2)). -/
def effectiveEntitlement (statutory contractual : Nat) : Nat := max statutory contractual

/-! ## Accidents (Arts. 7 and 8) -/

/-- Art. 7(2)(a): EUR 220 000 per passenger. -/
def passengerFloor : Nat := 22000000

/-- Art. 7(2)(b): EUR 1 200 per item of luggage. -/
def luggageItemFloor : Nat := 120000

/-- Art. 7(2): a national maximum limit (none = unlimited) is lawful if it is not below the
    floor. -/
def nationalCapLawful (floor : Nat) : Option Nat → Bool
  | none => true
  | some c => decide (floor ≤ c)

/-- Art. 7(2): the limit actually applicable, the national limit raised to the floor. -/
def effectiveCap (floor : Nat) : Option Nat → Option Nat
  | none => none
  | some c => some (max c floor)

/-- Compensation of `damage` under a cap (none = no cap). -/
def capped (damage : Nat) : Option Nat → Nat
  | none => damage
  | some c => min damage c

/-- Art. 7: compensation for one item of luggage, assessed at `damage` under national law. For
    wheelchairs, other mobility equipment and assistive devices it is always the replacement or
    repair cost (Art. 7(2)(b) second sentence, Art. 17(2)). -/
def luggageCompensation (damage : Nat) (nationalCap : Option Nat) (mobilityEquipment : Bool) :
    Nat :=
  if mobilityEquipment then damage else capped damage (effectiveCap luggageItemFloor nationalCap)

/-- Art. 7: compensation for death or personal injury of one passenger, assessed at `damage`. -/
def personalCompensation (damage : Nat) (nationalCap : Option Nat) : Nat :=
  capped damage (effectiveCap passengerFloor nationalCap)

/-- Arts. 8 and 21(b): EUR 80 a night. -/
def nightCap : Nat := 8000

/-- Arts. 8 and 21(b): maximum 2 nights. -/
def maxNights : Nat := 2

/-- Arts. 8 and 21(b): the accommodation cost the carrier must bear, given the cost of each
    night: the first two nights, each up to EUR 80. -/
def accommodationOwed (nights : List Nat) : Nat :=
  ((nights.take maxNights).map (fun c => min c nightCap)).foldr (· + ·) 0

/-! ## Disabled persons and persons with reduced mobility (Arts. 9 to 17) -/

/-- Art. 10(1): the only grounds on which a person may be refused on account of disability or
    reduced mobility. -/
structure RefusalGrounds where
  /-- Art. 10(1)(a): safety requirements of international, Union or national law, or health and
      safety requirements of the competent authorities. -/
  safety : Bool := false
  /-- Art. 10(1)(b): design of the vehicle or infrastructure makes carriage physically
      impossible in a safe and operationally feasible manner. -/
  designImpossible : Bool := false
  deriving Repr

/-- Arts. 9(1) and 10(1): a refusal on grounds of disability or reduced mobility is lawful only
    on an Art. 10(1) ground. -/
def refusalLawful (g : RefusalGrounds) : Bool := g.safety || g.designImpossible

/-- Art. 9(2): the surcharge on a reservation or ticket for a disabled person is zero. -/
def lawfulSurcharge : Nat := 0

/-- Art. 10(4): an accompanying person requested under that paragraph travels free of charge. -/
def companionFare : Nat := 0

/-- Art. 10(3): remedies after a refused boarding. -/
inductive BoardingRemedy where
  /-- Point (a): reimbursement, and where relevant a free return service. -/
  | reimbursement
  /-- Point (b): continuation or re-routing, except where not feasible. -/
  | continuation
  deriving DecidableEq, Repr

/-- Art. 10(3): the remedies offered to a person holding a reservation or ticket who is refused
    boarding on grounds of disability or reduced mobility. With the Art. 14(1)(a) notification,
    both (the choice); without it, reimbursement remains (last subparagraph). -/
def boardingRemedies (notified continuationFeasible : Bool) : List BoardingRemedy :=
  if notified then
    if continuationFeasible then [.reimbursement, .continuation] else [.reimbursement]
  else [.reimbursement]

/-- `n` working days after day number `start` (the day of the request does not count). -/
def addWorkingDays (hol : List Date) : Nat → Nat → Nat
  | start, 0 => start
  | start, n + 1 => addWorkingDays hol (nextWorkingDay hol (start + 1)) n

/-- Art. 10(5): written reasons, on request, within 5 working days of the request. -/
def writtenReasonsDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays (addWorkingDays hol request.toDays 5)

/-- Art. 14(1)(a): 36 hours, in minutes. -/
def notificationLead : Nat := 36 * 60

/-- Art. 14(1)(a): the need for assistance was notified at the latest 36 hours before the
    assistance is needed. -/
def notifiedInTime (notifiedAt neededAt : Nat) : Bool :=
  decide (notifiedAt + notificationLead ≤ neededAt)

/-- Art. 14(1)(b): latest time to present oneself at the designated point: the time stipulated
    by the carrier, at most 60 minutes before the published departure (a shorter period may be
    agreed), or, if none is stipulated, 30 minutes before departure. -/
def presentationDeadline (departure : Nat) (stipulatedLead : Option Nat) : Nat :=
  match stipulatedLead with
  | some l => departure - min l 60
  | none => departure - 30

/-- Art. 14(1) and (4): the level of the duty to assist. -/
inductive AssistanceDuty where
  /-- Arts. 13 and 14(1): assistance must be provided, free of charge. -/
  | guaranteed
  /-- Art. 14(4): every reasonable effort to enable boarding, changing or alighting. -/
  | reasonableEfforts
  deriving DecidableEq, Repr

/-- Arts. 12 to 14: the duty of assistance at a terminal designated under Art. 12 (or on board,
    `atDesignatedTerminal := true` for Art. 13(2)), given the timing of notification and
    presentation. Outside designated terminals no assistance duty arises (`none`). -/
def assistanceDuty (atDesignatedTerminal : Bool) (notifiedAt neededAt presentedAt departure : Nat)
    (stipulatedLead : Option Nat) : Option AssistanceDuty :=
  if !atDesignatedTerminal then none
  else if notifiedInTime notifiedAt neededAt &&
      decide (presentedAt ≤ presentationDeadline departure stipulatedLead) then some .guaranteed
  else some .reasonableEfforts

/-- Art. 17(2): compensation for a wheelchair or other mobility equipment lost or damaged by a
    carrier or terminal managing body: the replacement or repair cost, without cap. -/
def mobilityEquipmentCompensation (replacementOrRepair : Nat) : Nat := replacementOrRepair

/-! ## Cancellation and delay (Arts. 19 to 23) -/

/-- Art. 19(1) and (4): where the service departs from. -/
inductive DepartureFrom where
  | terminal
  | busStop
  deriving DecidableEq, Repr

/-- Art. 3(p), (q) and Art. 19(1): the disruption. -/
inductive Disruption where
  | onTime
  /-- Delay in departure, in minutes (Art. 3(q)). -/
  | delay (minutes : Nat)
  /-- Non-operation of a scheduled regular service (Art. 3(p)). -/
  | cancellation
  | overbooking
  deriving DecidableEq, Repr

/-- Art. 19(1) and (4): 120 minutes. -/
def rerouteThreshold : Nat := 120

/-- Art. 21: 90 minutes. -/
def assistanceThreshold : Nat := 90

/-- Art. 21: scheduled journey duration of more than 3 hours. -/
def longJourney : Nat := 180

/-- A disrupted journey on a regular service. -/
structure Journey where
  from_ : DepartureFrom
  disruption : Disruption
  /-- Scheduled duration of the journey (Art. 21). -/
  scheduledDuration : Nat
  ticketPrice : Nat
  /-- Open ticket with no specified departure time (Art. 23(1)). -/
  openTicket : Bool := false
  /-- Travel pass or season ticket (Art. 23(1)). -/
  travelPass : Bool := false
  /-- The carrier offered the choice of Art. 19(1). -/
  choiceOffered : Bool := true
  /-- Severe weather or a major natural disaster endangering safe operation (Art. 23(2)). -/
  severeWeather : Bool := false
  deriving Repr

/-- Art. 23(1): Arts. 19 and 21 do not apply to open tickets without a specified departure time,
    except travel passes and season tickets. -/
def Journey.excluded (j : Journey) : Bool := j.openTicket && !j.travelPass

/-- Art. 19(1) and (4): the disruption opens the rights to continuation, re-routing or
    reimbursement. -/
def Journey.triggersRerouting (j : Journey) : Bool :=
  match j.from_, j.disruption with
  | _, .cancellation => true
  | _, .delay m => decide (rerouteThreshold < m)
  | .terminal, .overbooking => true
  | .busStop, .overbooking => false
  | _, .onTime => false

/-- Art. 19(1), (4) and Art. 23(1): the passenger has the choice between continuation or
    re-routing and reimbursement. `inScope` is whether Art. 19 applies (`applies … .art19`). -/
def reroutingRight (inScope : Bool) (j : Journey) : Bool :=
  inScope && !j.excluded && j.triggersRerouting

/-- Art. 19(2): 50 % of the ticket price if the carrier, on departure from a terminal, failed to
    offer the choice; in addition to reimbursement. -/
def compensation (inScope : Bool) (j : Journey) : Nat :=
  if reroutingRight inScope j && j.from_ == .terminal && !j.choiceOffered then j.ticketPrice / 2
  else 0

/-- Art. 19(2): the compensation is paid within 1 month after the request. -/
def compensationDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.months 1)

/-- Art. 19(5): reimbursement within 14 days after the offer or the request. -/
def reimbursementDeadline (hol : List Date) (offerOrRequest : Date) : Date :=
  periodEndDate hol offerOrRequest (.days 14)

/-- Art. 19(5): the reimbursement: the price of the parts not made, plus the parts made if the
    journey no longer serves any purpose. -/
def reimbursementAmount (unusedPart usedPart : Nat) (noLongerServesPurpose : Bool) : Nat :=
  if noLongerServesPurpose then unusedPart + usedPart else unusedPart

/-- Art. 19(5): for a travel pass or season ticket, the proportional part of its full cost
    (rounded down to the cent). -/
def passReimbursement (passCost affectedTrips totalTrips : Nat) : Nat :=
  passCost * affectedTrips / totalTrips

/-- Art. 20(1): latest time to inform passengers departing from a terminal: 30 minutes after the
    scheduled departure time. -/
def informationDeadline (scheduledDeparture : Nat) : Nat := scheduledDeparture + 30

/-- Art. 21: departure from a terminal, cancellation or a delay of more than 90 minutes, and a
    scheduled duration of more than 3 hours. -/
def Journey.triggersAssistance (j : Journey) : Bool :=
  j.from_ == .terminal && decide (longJourney < j.scheduledDuration) &&
  match j.disruption with
  | .cancellation => true
  | .delay m => decide (assistanceThreshold < m)
  | _ => false

/-- Art. 21(a): snacks, meals or refreshments. -/
def mealsOwed (inScope : Bool) (j : Journey) : Bool :=
  inScope && !j.excluded && j.triggersAssistance

/-- Art. 21(b) and Art. 23(2): accommodation, where a stay of 1 or more nights is necessary,
    unless the carrier proves severe weather or a major natural disaster. Returns the amount the
    carrier must bear for the given nightly costs. -/
def accommodation (inScope : Bool) (j : Journey) (nights : List Nat) : Nat :=
  if mealsOwed inScope j && !j.severeWeather then accommodationOwed nights else 0

/-! ## Complaints (Art. 27) -/

/-- Art. 27: complaint to the carrier within 3 months from the day the service was performed or
    should have been performed. -/
def complaintDeadline (hol : List Date) (serviceDay : Date) : Date :=
  periodEndDate hol serviceDay (.months 3)

/-- Art. 27: notice that the complaint is substantiated, rejected or still being considered,
    within 1 month of receipt. -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 1)

/-- Art. 27: final reply within 3 months from receipt. -/
def finalReplyDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 3)

/-! ## Theorems -/

/-- Art. 19: no right to continuation, re-routing or reimbursement for a delay of 120 minutes or
    less. -/
theorem no_rerouting_le_120 (inScope : Bool) (j : Journey) (m : Nat)
    (hd : j.disruption = .delay m) (hm : m ≤ 120) : reroutingRight inScope j = false := by
  unfold reroutingRight Journey.triggersRerouting
  rw [hd]
  have : decide (rerouteThreshold < m) = false := decide_eq_false (by
    unfold rerouteThreshold; omega)
  cases j.from_ <;> simp [this]

/-- Art. 19(2): no compensation either for a delay of 120 minutes or less. -/
theorem no_compensation_le_120 (inScope : Bool) (j : Journey) (m : Nat)
    (hd : j.disruption = .delay m) (hm : m ≤ 120) : compensation inScope j = 0 := by
  unfold compensation
  rw [no_rerouting_le_120 inScope j m hd hm]
  simp

/-- Art. 19(1): a delay of more than 120 minutes on departure from a terminal, in scope and not
    on an open ticket, always opens the choice. -/
theorem rerouting_gt_120 (j : Journey) (m : Nat) (hd : j.disruption = .delay m)
    (hm : 120 < m) (hx : j.excluded = false) : reroutingRight true j = true := by
  unfold reroutingRight Journey.triggersRerouting
  rw [hd, hx]
  have : decide (rerouteThreshold < m) = true := decide_eq_true (by unfold rerouteThreshold; omega)
  cases j.from_ <;> simp [this]

/-- Art. 19(2): the compensation is never more than half the ticket price. -/
theorem compensation_le_half (inScope : Bool) (j : Journey) :
    compensation inScope j ≤ j.ticketPrice / 2 := by
  unfold compensation
  split <;> omega

/-- Art. 19(2): offering the choice removes the compensation. -/
theorem compensation_zero_of_offered (inScope : Bool) (j : Journey) (h : j.choiceOffered = true) :
    compensation inScope j = 0 := by
  unfold compensation
  simp [h]

/-- Arts. 8 and 21(b): the accommodation cost borne is at most a sum of night caps. -/
theorem accommodationOwed_le_aux (l : List Nat) :
    ((l.map (fun c => min c nightCap)).foldr (· + ·) 0) ≤ l.length * nightCap := by
  induction l with
  | nil => simp
  | cons c t ih =>
    simp only [List.map_cons, List.foldr_cons, List.length_cons]
    have := Nat.min_le_right c nightCap
    rw [Nat.succ_mul]
    omega

/-- Arts. 8 and 21(b): the accommodation cost borne by the carrier is at most EUR 160
    (2 nights at EUR 80), whatever the number of nights and the hotel price. -/
theorem accommodationOwed_le (nights : List Nat) : accommodationOwed nights ≤ 16000 := by
  unfold accommodationOwed
  have h := accommodationOwed_le_aux (nights.take maxNights)
  have hl : (nights.take maxNights).length ≤ 2 := by
    simp [List.length_take, maxNights]; omega
  have : (nights.take maxNights).length * nightCap ≤ 2 * nightCap := Nat.mul_le_mul_right _ hl
  unfold nightCap at this h ⊢
  omega

/-- Art. 21(b): the same bound for the accommodation after a cancellation or delay. -/
theorem accommodation_le (inScope : Bool) (j : Journey) (nights : List Nat) :
    accommodation inScope j nights ≤ 16000 := by
  unfold accommodation
  split
  · exact accommodationOwed_le nights
  · omega

/-- Art. 21(b): a passenger whose hotel costs at most EUR 80 a night gets the first two nights
    paid in full. -/
theorem accommodationOwed_two_cheap (a b : Nat) (ha : a ≤ nightCap) (hb : b ≤ nightCap)
    (rest : List Nat) : accommodationOwed (a :: b :: rest) = a + b := by
  unfold accommodationOwed
  simp [maxNights, Nat.min_eq_left ha, Nat.min_eq_left hb]

/-- Counterexample: the rights of Art. 19 and Art. 21 do not share a threshold. A 100-minute
    delay from a terminal on a 4-hour journey gives meals (Art. 21) but no re-routing or
    reimbursement (Art. 19): "no delay rights at 120 minutes or less" holds only for Art. 19. -/
theorem meals_without_rerouting :
    let j : Journey := { from_ := .terminal, disruption := .delay 100, scheduledDuration := 240,
                         ticketPrice := 4000 }
    mealsOwed true j = true ∧ reroutingRight true j = false := by
  decide

/-- Art. 2(1) and (2): with no exemptions, the scope is monotone in the scheduled distance: a
    provision that applies to a regular service applies to any longer one. -/
theorem baseApplies_mono_distance (s : Service) (p : Provision) (k : Nat)
    (hs : s.scheduledDistance ≤ k) (h : baseApplies s p = true) :
    baseApplies { s with scheduledDistance := k } p = true := by
  unfold baseApplies at *
  cases hk : s.kind with
  | occasional => simpa [hk] using h
  | regular =>
    simp only [hk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, h.2.imp (fun h' => Nat.le_trans h' hs) id⟩

/-- The same for `applies` with no exemptions, at any date. -/
theorem applies_mono_distance (s : Service) (d : Date) (p : Provision) (k : Nat)
    (hs : s.scheduledDistance ≤ k) (h : applies s Exemptions.none d p = true) :
    applies { s with scheduledDistance := k } Exemptions.none d p = true := by
  unfold applies at *
  simp only [Exemptions.none, activeUntil, Bool.and_false, Bool.not_false, Bool.and_true,
    List.contains_nil, Bool.false_and, Bool.and_eq_true] at *
  exact ⟨h.1, baseApplies_mono_distance s p k hs h.2⟩

/-- Art. 2(2): the core provisions apply to every regular service with a point in a Member
    State, however short. -/
theorem core_applies_short (s : Service) (p : Provision) (hk : s.kind = .regular)
    (hp : p.core = true) (hb : (s.boardingInMS || s.alightingInMS) = true) :
    baseApplies s p = true := by
  unfold baseApplies
  simp [hk, hp, hb]

/-- Art. 2(2): Art. 19 does not apply to regular services under 250 km. -/
theorem art19_not_short (s : Service) (hk : s.kind = .regular) (hd : s.scheduledDistance < 250) :
    baseApplies s .art19 = false := by
  unfold baseApplies
  have : decide (250 ≤ s.scheduledDistance) = false := decide_eq_false (by omega)
  simp [hk, this, Provision.core]

/-- Art. 2(4) and (5): every exemption has expired by 1 March 2021, whatever end date the
    Member State set. -/
theorem exemptions_expired (endDate : Option Date) (d : Date)
    (hd : exemptionLimit.toDays ≤ d.toDays) : activeUntil endDate exemptionLimit d = false := by
  unfold activeUntil
  cases endDate with
  | none => rfl
  | some u =>
    have : decide (d.toDays < exemptionLimit.toDays) = false := decide_eq_false (by omega)
    simp [this]

/-- Art. 2(4) and (5): the limit is 1 March 2021. -/
theorem exemptionLimit_eq : exemptionLimit = ⟨2021, 3, 1⟩ := by decide

/-- Art. 16(2): the driver-training exemption ended on 1 March 2018 at the latest. -/
theorem trainingExemptionLimit_eq : trainingExemptionLimit = ⟨2018, 3, 1⟩ := by decide

/-- Art. 34: the Regulation entered into force on 20 March 2011. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2011, 3, 20⟩ := by decide

/-- Art. 18 and Art. 2(2): an exemption from Chapter III never removes a core provision from a
    service shorter than 250 km. -/
theorem art18_keeps_core_short (s : Service) (ex : Exemptions) (d : Date) (p : Provision)
    (hk : s.kind = .regular) (hd : s.scheduledDistance < 250) (hp : p.core = true)
    (h2 : s.domestic = false ∨ ex.domesticUntil = none)
    (h5 : s.largelyOutsideUnion = false ∨ ex.outsideUnionUntil = none)
    (hb : (s.boardingInMS || s.alightingInMS) = true)
    (ha : applicationDate.toDays ≤ d.toDays) : applies s ex d p = true := by
  unfold applies
  have hdist : decide (s.scheduledDistance < 250) = true := decide_eq_true hd
  have hb' := core_applies_short s p hk hp hb
  rcases h2 with h2 | h2 <;> rcases h5 with h5 | h5 <;>
    simp [hb', hk, hp, hdist, h2, h5, activeUntil, ha]

/-- Counterexample: with an Art. 18 exemption the scope is not monotone in distance. A domestic
    service of 200 km keeps Art. 9 (Art. 2(2)), the same service at 300 km loses it. -/
theorem art18_not_monotone :
    let ex : Exemptions := { chapterIII := [.art9], nationalEquivalent := true }
    let s : Service := { kind := .regular, scheduledDistance := 200, boardingInMS := true,
                         alightingInMS := true, domestic := true }
    applies s ex ⟨2026, 12, 11⟩ .art9 = true ∧
    applies { s with scheduledDistance := 300 } ex ⟨2026, 12, 11⟩ .art9 = false := by
  decide

/-- Counterexample: occasional services are not in scope of Chapter IV, even for long trips. -/
theorem occasional_no_art19 (s : Service) (hk : s.kind = .occasional) :
    baseApplies s .art19 = false := by
  unfold baseApplies
  simp [hk, Provision.excludedForOccasional]

/-- Art. 7(2): whatever the national limit, an ordinary item of luggage receives at least the
    lesser of its damage and EUR 1 200. -/
theorem luggage_floor (damage : Nat) (cap : Option Nat) :
    min damage luggageItemFloor ≤ luggageCompensation damage cap false := by
  unfold luggageCompensation
  cases cap with
  | none => simp [effectiveCap, capped]; omega
  | some c => simp [effectiveCap, capped]; omega

/-- Art. 7(2): the same for death or personal injury, EUR 220 000. -/
theorem personal_floor (damage : Nat) (cap : Option Nat) :
    min damage passengerFloor ≤ personalCompensation damage cap := by
  unfold personalCompensation
  cases cap with
  | none => simp [effectiveCap, capped]; omega
  | some c => simp [effectiveCap, capped]; omega

/-- Art. 7(2)(b): mobility equipment is compensated in full, above any cap. -/
theorem mobility_full (damage : Nat) (cap : Option Nat) :
    luggageCompensation damage cap true = damage := by
  simp [luggageCompensation]

/-- Art. 6: a contract term can never reduce a statutory entitlement. -/
theorem no_waiver (statutory contractual : Nat) :
    statutory ≤ effectiveEntitlement statutory contractual := Nat.le_max_left _ _

/-- Art. 10(3): reimbursement is always among the remedies, notified or not. -/
theorem reimbursement_always (n f : Bool) : BoardingRemedy.reimbursement ∈ boardingRemedies n f := by
  cases n <;> cases f <;> simp [boardingRemedies]

/-- Art. 14(1)(b): the latest presentation time is never more than 60 minutes before departure
    (for departures at least 60 minutes after the origin of the clock). -/
theorem presentation_at_most_60 (dep : Nat) (l : Option Nat) (h : 60 ≤ dep) :
    dep - 60 ≤ presentationDeadline dep l := by
  unfold presentationDeadline
  cases l with
  | none => simp; omega
  | some l => simp; omega

/-- Art. 9(1), 10(1): a refusal without an Art. 10(1) ground is unlawful. -/
theorem refusal_needs_ground : refusalLawful {} = false := rfl

/-- Art. 27: the complaint deadline does not fall before the service day. -/
theorem complaintDeadline_after (hol : List Date) (d : Date) (hd : d.Valid) :
    d.toDays ≤ (complaintDeadline hol d).toDays := by
  unfold complaintDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Nat.le_trans (Date.toDays_le_addMonths hd 3) (lastDay_le_periodEnd hol d (.months 3))

end EuLaw.Transport.BusPassengers
