import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.RoadHaulage
import EuLawLean.Transport.RoadOperators
import EuLawLean.Social.DrivingTime

/-!
# Regulation (EC) No 1073/2009: access to the international market for coach and bus services

Source: Regulation (EC) No 1073/2009 of the European Parliament and of the Council of
21 October 2009 on common rules for access to the international market for coach and bus
services, and amending Regulation (EC) No 561/2006 (recast), OJ L 300, 14.11.2009, p. 88,
ELI <http://data.europa.eu/eli/reg/2009/1073/oj>, CELEX 32009R1073.

Version used: the consolidated text 02009R1073-20130701 (CELLAR, English), which includes
Commission Regulation (EU) No 611/2012 (Annex II, colour and paper of the licence) and Council
Regulation (EU) No 517/2013 (accession of Croatia). CELLAR records no later amending act, so this
is the text in force on 11 December 2026. Pending proposals were not checked against their text;
none is modelled.

Case law (operative parts read on CELLAR in this run):
* C-245/15, *Casa Noastră*, 2 March 2017: the carriage of workers between home and work organised
  by their employer, on a route not exceeding 50 km, falls within the derogation of Art. 3(a) of
  Regulation (EC) No 561/2006, read with Art. 2(3) of this Regulation. The grounds (paragraphs 43
  and 46) add that own-account operations and special regular services are not mutually
  exclusive, and that own-account operations may be special regular or occasional services, but
  not regular services open to all (`Service.wellFormed`, `art3aDerogation561`).
* C-482/23, *Commission v Denmark*, 16 October 2025: the action was dismissed. Member States may
  adopt measures of application clarifying "on a temporary basis" in Art. 2(7) and Art. 15(b)
  (paragraph 43); the Danish practice (cabotage in occasional services only within seven
  consecutive days in one calendar month, paragraph 10) was found proportionate (paragraph 55).
  This is a national parameter, not a Union limit (`withinNationalLimit`).
* CELLAR also links C-477/22 and C-338/09; they interpret Regulation 561/2006 and Art. 49 TFEU,
  not this Regulation, and are not relied on.

## Checked figures and rules

* Art. 1(1): vehicles suitable to carry more than nine persons including the driver; carriers
  established in a Member State, vehicles registered there. Art. 1(2): third-country carriage,
  the part in the State of picking up or setting down is covered only once the Union agreement is
  concluded (reusing `RoadHaulage.appliesToSegment`). Art. 1(4): cabotage under Chapter V.
* Art. 2(1): international carriage, points (a) to (d). Art. 2(2) to (5): regular, special
  regular, occasional services and own-account operations. Art. 2(7): cabotage operations, two
  indents (temporary national services; picking up and setting down in the course of a regular
  international service, provided that it is not its principal purpose).
* Art. 3(1): three conditions for carriers for hire or reward, point (b) reusing the four
  requirements of Regulation 1071/2009 (`RoadOperators.Requirements.met`). Art. 3(2): own-account.
* Art. 4: Community licence; one certified true copy per vehicle (Art. 4(2)); at least two of the
  six security features of Annex I; renewable periods of up to 10 years (Art. 4(4)); refusal or
  withdrawal when Art. 3(1) is not met (Art. 4(6)); appeal (Art. 4(7)).
* Art. 5: regular services subject to authorisation (Chapter III, or bilateral agreements for
  third countries); special regular services free of authorisation if covered by a contract
  between organiser and carrier; occasional services free, except parallel or temporary services
  comparable to existing regular services; empty journeys (Art. 5(4)); own-account operations
  subject to certificates (Art. 5(5)).
* Art. 6(2): validity of an authorisation at most 5 years. Art. 6(3): four particulars.
  Art. 6(6): three documents for additional vehicles.
* Art. 8(1), (2): agreement of the States of picking up or setting down; reply within 2 months of
  receipt of the request, silence is agreement; transit States only comment. Art. 8(3): decision
  within 4 months of submission. Art. 8(4): grounds (a) to (e); suspension or withdrawal of an
  existing service after 6 months' notice; lower prices or existing operators are not in
  themselves a ground. Art. 8(7): referral to the Commission within 2 months; Art. 8(8):
  Commission decision within 4 months, effect 30 days after notification.
* Art. 9: renewal and alteration; minor alterations by information only.
* Art. 10: lapse at the end of validity or 3 months after notice (1 month if demand has ceased);
  users informed 1 month in advance.
* Art. 12: journey form for occasional services, minimum content; contract as control document
  for special regular services under contract (Art. 12(6)).
* Art. 13: local excursions. Arts. 14 and 15: cabotage for (a) special regular services under
  contract, (b) occasional services, (c) regular services in the course of an international
  regular service, except urban or conurbation services, never independently.
* Art. 16: host-State rules (five matters, plus five for Art. 15(c) services); weights and
  dimensions capped by the host national limits (reusing `RoadHaulage.cabotageLimit`).
* Art. 17: cabotage journey forms; monthly statement for special regular services.
* Art. 18: tickets for regular services, except special regular services. Art. 19: powers.
* Art. 21: withdrawal of licences and authorisations. Art. 22(2) and Art. 23(1): communication
  within 6 weeks of the final decision (reusing `RoadHaulage.communicationDeadline`).
  Art. 23(2): host-State penalties for cabotage. Art. 24: register entries kept at least 2 years
  (reusing `RoadHaulage.registerRetentionEnd`).
* Art. 27: penalties notified by 4 December 2011. Art. 28: reports every 2 years; licence
  numbers by 31 January for 31 December of the previous year.
* Art. 29: Art. 8(6a) of Regulation 561/2006 as inserted: postponement for up to 12 consecutive
  24-hour periods, conditions (a) to (d), (c) and (d) after 1 January 2014.
* Art. 30: repeal of Regulations 684/92 and 12/98. Art. 31: entry into force on the 20th day
  after publication (4 December 2009); application from 4 December 2011, Art. 29 from
  4 June 2010.

Not modelled: mutual assistance (Art. 20), agreements between Member States (Art. 25), the
committee (Art. 26), the Commission formats (Arts. 5(3), 5(5), 6(4), 7(2), 12(5), 28(3)), the
correlation table (Annex III) and the licence model (Annex II).

## Units

Times are minutes; periods of the Regulation are computed with Regulation 1182/71.

## Assumptions

1. Art. 2: being an own-account operation (Art. 2(5)) and the type of service (Art. 2(2) to (4))
   are two separate attributes (C-245/15, paragraph 43). An own-account operation is never a
   regular service open to all (paragraph 46): `Service.wellFormed`.
2. Art. 2(4): a service that has no regular pattern and does not carry groups constituted on the
   initiative of the customer or the carrier is not classified (`classify` returns `none`).
3. Art. 5(1), third subparagraph: the bilateral regime covers regular and special regular services
   (not under contract) to or from a third country; occasional parallel services always follow
   Chapter III.
4. Art. 8(2): a reply received after the 2 months does not prevent the deemed agreement.
5. Art. 8(4), (7), (8) and Art. 10: periods expressed in months or weeks are computed with
   Regulation 1182/71 (end on a working day). The Commission decision of Art. 8(8) "takes effect
   30 days after the notification": no act has to be done by then, so it is a calendar date
   without roll-over (`commissionDecisionEffect`).
6. Art. 10: the authorisation lapses on the earlier of the end of validity and the end of the
   notice period.
7. Art. 15(c) and Art. 2(7), second indent: the cabotage leg of a regular service is lawful only if
   it is performed in the course of the international service and is not its principal purpose.
8. Art. 29 (Art. 8(6a)(c), (d) of Regulation 561/2006): "after 1 January 2014" is read strictly,
   so the conditions apply from 2 January 2014. The postponement counts 24-hour periods since the
   previous regular weekly rest; "at least 24 consecutive hours" in another State is counted in
   minutes. Art. 8(6a) was amended after its insertion; `Social.DrivingTime` models the text in
   force. This module models the paragraph as inserted, applicable from 4 June 2010.
-/

namespace EuLaw.Transport.CoachBus

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEnd periodEndDate lastDay_le_periodEnd)
open EuLaw.Institutions (MemberState)

/-! ## Art. 31 and Art. 27: dates -/

/-- Art. 31: publication in the Official Journal (OJ L 300, 14.11.2009). -/
def published : Date := ⟨2009, 11, 14⟩

/-- Art. 31, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 31, second paragraph: general date of application. -/
def applicationDate : Date := ⟨2011, 12, 4⟩

/-- Art. 31, second paragraph: Art. 29 applies from 4 June 2010. -/
def art29ApplicationDate : Date := ⟨2010, 6, 4⟩

/-- Art. 31: whether an article applies on day `d` (`isArt29` for Art. 29). -/
def applies (isArt29 : Bool) (d : Date) : Bool :=
  if isArt29 then decide (art29ApplicationDate ≤ d) else decide (applicationDate ≤ d)

/-- Art. 27: Member States notify their rules on penalties by 4 December 2011. -/
def penaltiesNotificationDue : Date := ⟨2011, 12, 4⟩

/-- Art. 30: CELEX numbers of the repealed Regulations (EEC) No 684/92 and (EC) No 12/98. -/
def repealed : List String := ["31992R0684", "31998R0012"]

/-! ## Art. 1: scope -/

/-- Art. 1(1): the minimum number of persons, driver included, that the vehicle must be suitable
    and intended to carry is more than this figure. -/
def minPersonsExclusive : Nat := 9

/-- Art. 1(1): a carriage by coach or bus. -/
structure Carriage where
  /-- The carrier is established in a Member State in accordance with its law. -/
  carrierEstablished : Bool
  /-- The vehicle is registered in that Member State. -/
  vehicleRegisteredThere : Bool
  /-- Persons the vehicle is suitable and intended to carry, driver included. -/
  personsInclDriver : Nat
  /-- The carriage is international (Art. 2(1)) or an empty movement in connection with it. -/
  international : Bool
  deriving Repr

/-- Art. 1(1): the Regulation applies. -/
def Carriage.inScope (c : Carriage) : Bool :=
  c.carrierEstablished && c.vehicleRegisteredThere && decide (minPersonsExclusive < c.personsInclDriver)
    && c.international

/-- Art. 1(2): the Regulation applies to the transit part of a journey to or from a third
    country, and to the part in the Member State of picking up or setting down only once the
    Union agreement with that third country is concluded (same rule as Regulation 1072/2009). -/
def appliesToSegment (s : RoadHaulage.Segment) (agreementConcluded : Bool) : Bool :=
  RoadHaulage.appliesToSegment s agreementConcluded

/-! ## Art. 2: definitions -/

/-- Art. 2(1): a journey of a vehicle (places as in Regulation 1072/2009). -/
structure Journey where
  /-- Point of departure. -/
  departure : RoadHaulage.Place
  /-- Point of arrival. -/
  arrival : RoadHaulage.Place
  /-- Point (b): passengers are picked up or set down in another Member State or a third
      country. -/
  pickUpOrSetDownElsewhere : Bool := false
  /-- Point (d): transit through the territory of one or more Member States. -/
  transitThroughMemberState : Bool := false
  deriving Repr

/-- Art. 2(1): international carriage, points (a) to (d). -/
def Journey.isInternational (j : Journey) : Bool :=
  match j.departure, j.arrival with
  | .member a, .member b => a != b || j.pickUpOrSetDownElsewhere
  | .member _, .third _ => true
  | .third _, .member _ => true
  | .third _, .third _ => j.transitThroughMemberState

/-- Art. 2(2) to (4): the types of service. -/
inductive ServiceType where
  /-- Art. 2(2): regular services, open to all. -/
  | regular
  /-- Art. 2(3): special regular services, for specified categories of passengers. -/
  | specialRegular
  /-- Art. 2(4): occasional services. -/
  | occasional
  deriving DecidableEq, Repr

/-- Art. 2(2) to (5): the facts that classify a service. -/
structure ServiceFacts where
  /-- Art. 2(2): carriage at specified intervals. -/
  specifiedIntervals : Bool
  /-- Art. 2(2): along specified routes. -/
  specifiedRoutes : Bool
  /-- Art. 2(2): picking up and setting down at predetermined stopping points. -/
  predeterminedStops : Bool
  /-- Art. 2(3): specified categories of passengers only, to the exclusion of others. -/
  specifiedCategoriesOnly : Bool
  /-- Art. 2(4): groups constituted on the initiative of the customer or the carrier. -/
  groupsOnInitiative : Bool
  deriving Repr

/-- Art. 2(2): the regular pattern (intervals, routes, predetermined stops). -/
def ServiceFacts.regularPattern (f : ServiceFacts) : Bool :=
  f.specifiedIntervals && f.specifiedRoutes && f.predeterminedStops

/-- Art. 2(2) to (4): the type of a service, or `none` if it is in no category
    (Assumption 2). -/
def classify (f : ServiceFacts) : Option ServiceType :=
  if f.regularPattern then
    if f.specifiedCategoriesOnly then some .specialRegular else some .regular
  else if f.groupsOnInitiative then some .occasional
  else none

/-- Art. 2(5): the facts of an own-account operation. -/
structure OwnAccount where
  /-- Non-commercial and non-profit-making purposes. -/
  nonCommercial : Bool
  /-- First indent: the transport activity is only ancillary. -/
  ancillary : Bool
  /-- Second indent: vehicles owned, bought on deferred terms or on long-term lease. -/
  ownVehicles : Bool
  /-- Second indent: driven by staff, the natural person, or personnel put at its disposal. -/
  ownDrivers : Bool
  deriving Repr

/-- Art. 2(5): an own-account transport operation. -/
def OwnAccount.qualifies (o : OwnAccount) : Bool :=
  o.nonCommercial && o.ancillary && o.ownVehicles && o.ownDrivers

/-- Art. 2(7): a cabotage operation, either indent. -/
inductive CabotageKind where
  /-- First indent: national service for hire or reward on a temporary basis in a host State. -/
  | temporaryNational
  /-- Second indent: picking up and setting down in the same State in the course of a regular
      international service. -/
  | withinRegularInternational
  deriving DecidableEq, Repr

/-! ## Art. 3 and Art. 4: freedom to provide services and Community licence -/

/-- Art. 3(1): a carrier for hire or reward. -/
structure HireCarrier where
  /-- Art. 3(1)(a): authorised in the Member State of establishment under national market-access
      rules. -/
  authorisedAtHome : Bool
  /-- Art. 3(1)(b): admission to the occupation (Regulation 1071/2009, Art. 3(1)). -/
  admission : RoadOperators.Requirements
  /-- Art. 3(1)(c): standards for drivers and vehicles (Directives 92/6, 96/53, 2003/59). -/
  driverVehicleStandards : Bool
  deriving Repr

/-- Art. 3(1): the three conditions of the freedom to provide services. -/
def HireCarrier.art3Met (c : HireCarrier) : Bool :=
  c.authorisedAtHome && c.admission.met && c.driverVehicleStandards

/-- Art. 3(2): an own-account carrier needs only national authorisation and the driver and
    vehicle standards. -/
def ownAccountCarrierOk (authorisedAtHome driverVehicleStandards : Bool) : Bool :=
  authorisedAtHome && driverVehicleStandards

/-- Art. 4(5), (6): a Community licence is issued or renewed if Art. 3(1) is met, otherwise
    refused by a reasoned decision. -/
def licenceIssued (c : HireCarrier) : Bool := c.art3Met

/-- Art. 21(1): the licence is withdrawn if Art. 3(1) is no longer met (point (a)) or inaccurate
    information was supplied (point (b)). -/
def licenceWithdrawn (c : HireCarrier) (inaccurateInformation : Bool) : Bool :=
  !c.art3Met || inaccurateInformation

/-- Art. 4(4): the licence is issued for renewable periods of up to 10 years (as in Art. 4(2) of
    Regulation 1072/2009). -/
def licencePeriodOk (years : Nat) : Bool := RoadHaulage.licencePeriodOk years

/-- Art. 4(2): one certified true copy per vehicle at the disposal of the holder. -/
def certifiedCopies (vehiclesAtDisposal : Nat) : Nat := RoadHaulage.certifiedCopies vehiclesAtDisposal

/-- Annex I: the security features of the Community licence. -/
inductive SecurityFeature where
  /-- A hologram. -/
  | hologram
  /-- Special fibres visible under UV light. -/
  | uvFibres
  /-- At least one microprint line. -/
  | microprint
  /-- Tactile characters, symbols or patterns. -/
  | tactile
  /-- Double numbering: serial number and issue number. -/
  | doubleNumbering
  /-- Security design background with guilloche patterns and rainbow printing. -/
  | guilloche
  deriving DecidableEq, Repr

/-- Annex I: the six features. -/
def allSecurityFeatures : List SecurityFeature :=
  [.hologram, .uvFibres, .microprint, .tactile, .doubleNumbering, .guilloche]

/-- Art. 4(2) and Annex I: the licence has at least two distinct security features. -/
def securityFeaturesOk (fs : List SecurityFeature) : Bool :=
  decide (2 ≤ (allSecurityFeatures.filter (fun f => fs.contains f)).length)

/-! ## Art. 5: access to the market -/

/-- Arts. 5 and 12: a service as operated. -/
structure Service where
  /-- Art. 2(2) to (4): type of service. -/
  type : ServiceType
  /-- Art. 2(5): an own-account operation. -/
  ownAccount : Bool := false
  /-- Art. 5(2), third subparagraph: covered by a contract between organiser and carrier. -/
  contract : Bool := false
  /-- Art. 5(1), fifth subparagraph, and Art. 5(3), second subparagraph: a parallel or
      temporary service comparable to existing regular services, serving the same public. -/
  parallelOrTemporary : Bool := false
  /-- Art. 5(1), third subparagraph: from a Member State to a third country or vice versa,
      with no Union agreement concluded. -/
  thirdCountryNoAgreement : Bool := false
  deriving Repr

/-- Art. 5(5) and C-245/15 (paragraph 46): an own-account operation is never a regular service
    open to all (Assumption 1). -/
def Service.wellFormed (s : Service) : Bool :=
  !(s.ownAccount && s.type == .regular)

/-- Art. 5: the access regime of a service. -/
inductive Regime where
  /-- Authorisation under Chapter III. -/
  | chapterIII
  /-- Art. 5(1), third subparagraph: authorisation under the bilateral agreement. -/
  | bilateral
  /-- Art. 5(5): own-account certificate. -/
  | certificate
  /-- No authorisation required. -/
  | free
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3) and (5): the access regime (Assumption 3). -/
def regime (s : Service) : Regime :=
  if s.ownAccount then .certificate
  else match s.type with
    | .regular => if s.thirdCountryNoAgreement then .bilateral else .chapterIII
    | .specialRegular =>
      if s.contract then .free
      else if s.thirdCountryNoAgreement then .bilateral else .chapterIII
    | .occasional => if s.parallelOrTemporary then .chapterIII else .free

/-- Art. 5(4): empty journeys in connection with special regular services under contract and
    with occasional services do not require authorisation. -/
def emptyJourneyFree (s : Service) : Bool :=
  !s.ownAccount && (match s.type with
    | .specialRegular => s.contract
    | .occasional => true
    | .regular => false)

/-- Art. 3(2) read with Art. 5(5): own-account services; C-245/15, ruling: a special regular
    service carrying workers between home and work, organised by their employer on a route of at
    most 50 km, is within the derogation of Art. 3(a) of Regulation 561/2006, whether or not it is
    an own-account operation. -/
def art3aDerogation561 (type : ServiceType) (routeKm : Nat) : Bool :=
  (type == .regular || type == .specialRegular) && decide (routeKm ≤ 50)

/-! ## Arts. 6 to 11: regular services subject to authorisation -/

/-- Art. 6(2): maximum period of validity of an authorisation, in years. -/
def maxAuthorisationYears : Nat := 5

/-- Art. 6(2): a validity of one to five years (shorter at the applicant's request or by mutual
    consent of the States concerned). -/
def authorisationPeriodOk (years : Nat) : Bool := 1 ≤ years && years ≤ maxAuthorisationYears

/-- Art. 6(2): last day of validity of an authorisation granted on `grant` for `years` years. -/
def authorisationExpiry (grant : Date) (years : Nat) : Date := grant.addMonths (12 * years)

/-- Art. 6(3): the particulars of an authorisation. -/
inductive Particular where
  /-- Point (a): type of service. -/
  | serviceType
  /-- Point (b): route, with point of departure and point of arrival. -/
  | route
  /-- Point (c): period of validity. -/
  | validity
  /-- Point (d): stops and timetable. -/
  | stopsAndTimetable
  deriving DecidableEq, Repr

/-- Art. 6(3): all four particulars. -/
def particulars : List Particular := [.serviceType, .route, .validity, .stopsAndTimetable]

/-- Art. 6(3): an authorisation specifies every particular. -/
def authorisationComplete (ps : List Particular) : Bool := particulars.all (fun p => ps.contains p)

/-- Art. 6(6): documents on board an additional vehicle. -/
structure AdditionalVehicleDocs where
  /-- Point (a): copy of the authorisation. -/
  authorisationCopy : Bool
  /-- Point (b): copy of the contract with the provider of the vehicle, or equivalent. -/
  contractCopy : Bool
  /-- Point (c): certified true copy of the provider's Community licence. -/
  licenceCopy : Bool
  deriving Repr

/-- Art. 6(6): all three documents are carried. -/
def AdditionalVehicleDocs.ok (d : AdditionalVehicleDocs) : Bool :=
  d.authorisationCopy && d.contractCopy && d.licenceCopy

/-- Art. 8(1): the role of a Member State in the authorising procedure. -/
inductive StateRole where
  /-- Passengers are picked up or set down in its territory: its agreement is needed. -/
  | pickUpOrSetDown
  /-- Crossed without picking up or setting down: it may only comment (Art. 8(2)). -/
  | transitOnly
  deriving DecidableEq, Repr

/-- Art. 8(1): only States of picking up or setting down must agree. -/
def mustAgree (r : StateRole) : Bool := r == .pickUpOrSetDown

/-- Art. 8(2): the decision of a consulted State. -/
structure Reply where
  /-- Day the authorising authority receives it. -/
  receivedOn : Date
  /-- Agreement (`true`) or reasoned refusal. -/
  agrees : Bool
  deriving Repr

/-- Art. 8(2): the 2 months for a reply run from the receipt of the request for agreement. -/
def replyDeadline (hol : List Date) (requestReceived : Date) : Date :=
  periodEndDate hol requestReceived (.months 2)

/-- Art. 8(2): the position of a State of picking up or setting down once the 2 months have
    run: its reply if received in time, otherwise deemed agreement (Assumption 4). A transit State
    never blocks. -/
def position (hol : List Date) (role : StateRole) (requestReceived : Date) (r : Option Reply) :
    Bool :=
  if mustAgree role then
    match r with
    | some x => if x.receivedOn ≤ replyDeadline hol requestReceived then x.agrees else true
    | none => true
  else true

/-- Art. 8(3): the authorising authority decides within 4 months of submission. -/
def decisionDeadline (hol : List Date) (submission : Date) : Date :=
  periodEndDate hol submission (.months 4)

/-- Art. 8(4): the grounds for refusal, and two facts that are not grounds. -/
structure Grounds where
  /-- Point (a): no equipment directly available. -/
  noEquipment : Bool := false
  /-- Point (b): non-compliance with road transport law or serious infringements. -/
  nonCompliance : Bool := false
  /-- Point (c): renewal application where the conditions were not complied with. -/
  renewalConditionsBreached : Bool := false
  /-- Point (d): serious effect on the viability of a comparable service under public service
      contracts on the direct sections, after a detailed analysis. -/
  seriousEffectOnPSC : Bool := false
  /-- Point (e): principal purpose not to carry passengers between stops in different States. -/
  notPrincipallyInternational : Bool := false
  /-- Last subparagraph: lower prices than other road carriers. -/
  lowerPrices : Bool := false
  /-- Last subparagraph: the link is already operated by other road carriers. -/
  linkAlreadyOperated : Bool := false
  deriving Repr

/-- Art. 8(4), (5): refusal only on a listed ground; point (c) only for a renewal. -/
def Grounds.refuse (g : Grounds) (renewal : Bool) : Bool :=
  g.noEquipment || g.nonCompliance || (renewal && g.renewalConditionsBreached) ||
    g.seriousEffectOnPSC || g.notPrincipallyInternational

/-- Art. 8(6) and (7): outcome of the procedure. -/
inductive Outcome where
  /-- The authorisation is granted. -/
  | grant
  /-- The application is formally refused, with reasons. -/
  | refuse
  /-- No agreement: the matter may be referred to the Commission (Art. 8(7)). -/
  | referable
  deriving DecidableEq, Repr

/-- Art. 8(1), (4), (6), (7): outcome from the grounds found by the authorising authority and
    the positions of the States whose agreement is needed. -/
def outcome (g : Grounds) (renewal : Bool) (positions : List Bool) : Outcome :=
  if g.refuse renewal then .refuse
  else if positions.all id then .grant
  else .referable

/-- Art. 8(4), second subparagraph: earliest suspension or withdrawal of an existing service,
    6 months after notice to the carrier. -/
def suspensionEarliest (hol : List Date) (notice : Date) : Date :=
  periodEndDate hol notice (.months 6)

/-- Art. 8(4), second subparagraph: conditions for suspending or withdrawing an existing service
    (serious effect on a comparable public service contract, unforeseeable exceptional reasons,
    agreement of the Commission). -/
def suspensionAllowed (seriousEffect unforeseeable commissionAgrees : Bool) : Bool :=
  seriousEffect && unforeseeable && commissionAgrees

/-- Art. 8(7): referral to the Commission within 2 months of the communication of a negative
    decision. -/
def referralDeadline (hol : List Date) (negativeCommunicated : Date) : Date :=
  periodEndDate hol negativeCommunicated (.months 2)

/-- Art. 8(8): the Commission decides within 4 months of receipt of the communication. -/
def commissionDecisionDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 4)

/-- Art. 8(8): the Commission decision takes effect 30 days after notification (Assumption 5). -/
def commissionDecisionEffect (notification : Date) : Date := notification.addDays 30

/-- Art. 9: the procedure for a renewal or an alteration. -/
inductive AlterationProcedure where
  /-- First paragraph: Art. 8 applies mutatis mutandis. -/
  | fullArt8
  /-- Second paragraph: minor alteration, information of the other States only. -/
  | informOnly
  /-- Third paragraph: the States agreed that the authorising authority alone decides. -/
  | authorisingAlone
  deriving DecidableEq, Repr

/-- Art. 9: renewals follow Art. 8; minor alterations (intervals, fares, timetables) need only
    information; other alterations follow Art. 8 unless the States agreed otherwise. -/
def alterationProcedure (renewal minor statesAgreedAlone : Bool) : AlterationProcedure :=
  if renewal then .fullArt8
  else if minor then .informOnly
  else if statesAgreedAlone then .authorisingAlone
  else .fullArt8

/-- Art. 10(1), (2): notice period in months: 3, or 1 where demand has ceased. -/
def noticeMonths (demandCeased : Bool) : Nat := if demandCeased then 1 else 3

/-- Art. 10(1), (2): end of the notice period from the receipt of the holder's notice. -/
def noticeLapse (hol : List Date) (noticeReceived : Date) (demandCeased : Bool) : Date :=
  periodEndDate hol noticeReceived (.months (noticeMonths demandCeased))

/-- Art. 10(1): the authorisation lapses at the end of its validity or at the end of the notice
    period, whichever is earlier (Assumption 6). -/
def lapseDate (hol : List Date) (validityEnd : Date) (notice : Option Date) (demandCeased : Bool) :
    Date :=
  match notice with
  | none => validityEnd
  | some n =>
    if (noticeLapse hol n demandCeased).toDays ≤ validityEnd.toDays then noticeLapse hol n demandCeased
    else validityEnd

/-- Art. 10(4): users are informed of the withdrawal at least 1 month in advance. -/
def usersInformedInTime (informed withdrawal : Date) : Bool := informed.addMonths 1 ≤ withdrawal

/-- Art. 11(2): information displayed to users. -/
inductive UserInfo where
  /-- The route. -/
  | route
  /-- The bus stops. -/
  | stops
  /-- The timetable. -/
  | timetable
  /-- The fares. -/
  | fares
  /-- The conditions of carriage. -/
  | conditions
  deriving DecidableEq, Repr

/-- Art. 11(2): all five items. -/
def userInfo : List UserInfo := [.route, .stops, .timetable, .fares, .conditions]

/-- Art. 11(1): the duty of continuity, regularity and capacity binds until expiry, save force
    majeure. -/
def continuityDue (beforeExpiry forceMajeure : Bool) : Bool := beforeExpiry && !forceMajeure

/-! ## Arts. 12 and 13: occasional services -/

/-- Arts. 5(5), 12 and 19(1): the control document carried on the vehicle. -/
inductive ControlDocument where
  /-- The authorisation (Art. 19(1)). -/
  | authorisation
  /-- The journey form (Art. 12(1)). -/
  | journeyForm
  /-- The contract or a certified true copy (Art. 12(6)). -/
  | contract
  /-- The own-account certificate (Art. 5(5)). -/
  | certificate
  deriving DecidableEq, Repr

/-- Arts. 5(5), 12(1), 12(6) and 19(1): the control document of a service. -/
def controlDocument (s : Service) : ControlDocument :=
  if s.ownAccount then .certificate
  else match s.type with
    | .regular => .authorisation
    | .specialRegular => if s.contract then .contract else .authorisation
    | .occasional => if s.parallelOrTemporary then .authorisation else .journeyForm

/-- Arts. 12(3) and 17(2): a journey form as filled out. -/
structure JourneyForm where
  /-- Art. 12(3)(a): type of service. -/
  serviceType : Bool
  /-- Art. 12(3)(b): main itinerary. -/
  mainItinerary : Bool
  /-- Art. 12(3)(c): the carriers involved. -/
  carriers : List String
  /-- Art. 17(2)(a): points of departure and arrival. -/
  departureArrival : Bool := false
  /-- Art. 17(2)(b): date of departure and date on which the service ends. -/
  dates : Bool := false
  deriving Repr

/-- Art. 12(3): the minimum content. -/
def JourneyForm.art12Complete (j : JourneyForm) : Bool :=
  j.serviceType && j.mainItinerary && !j.carriers.isEmpty

/-- Art. 17(2): content of a journey form for an occasional cabotage operation. -/
def JourneyForm.art17Complete (j : JourneyForm) : Bool :=
  j.art12Complete && j.departureArrival && j.dates

/-- Art. 13: a local excursion. -/
structure LocalExcursion where
  /-- Within the framework of an international occasional service. -/
  withinInternationalOccasional : Bool
  /-- In a Member State other than that of establishment. -/
  otherMemberState : Bool
  /-- Passengers are non-resident and were carried by the same carrier on the international
      service. -/
  sameNonResidentPassengers : Bool
  /-- Same vehicle, or another vehicle of the same carrier or group of carriers. -/
  sameCarrierOrGroupVehicle : Bool
  deriving Repr

/-- Art. 13: the conditions of a local excursion. -/
def LocalExcursion.ok (e : LocalExcursion) : Bool :=
  e.withinInternationalOccasional && e.otherMemberState && e.sameNonResidentPassengers &&
    e.sameCarrierOrGroupVehicle

/-! ## Chapter V: cabotage (Arts. 14 to 17) -/

/-- Arts. 14 and 15: a cabotage operation. -/
structure CabotageOp where
  /-- Art. 14: road passenger transport for hire or reward. -/
  forHireOrReward : Bool := true
  /-- Art. 14: holder of a Community licence. -/
  communityLicence : Bool := true
  /-- Art. 2(6), Art. 15(c): carrier not resident in the host Member State. -/
  nonResident : Bool := true
  /-- Type of the national service. -/
  type : ServiceType
  /-- Art. 15(a): special regular service covered by an organiser-carrier contract. -/
  contract : Bool := false
  /-- Art. 15(c): performed in the course of a regular international service. -/
  inCourseOfInternational : Bool := false
  /-- Art. 15(c): service meeting the needs of an urban centre or conurbation, or between it and
      the surrounding areas. -/
  urbanOrConurbation : Bool := false
  /-- Art. 2(7), second indent: the cabotage leg is the principal purpose of the service. -/
  principalPurpose : Bool := false
  deriving Repr

/-- Arts. 14 and 15: the cabotage operation is authorised (Assumption 7). -/
def cabotageAuthorised (c : CabotageOp) : Bool :=
  c.forHireOrReward && c.communityLicence && c.nonResident &&
    match c.type with
    | .specialRegular => c.contract
    | .occasional => true
    | .regular => c.inCourseOfInternational && !c.urbanOrConurbation && !c.principalPurpose

/-- Art. 2(7), first indent, and C-482/23 (paragraph 43): an optional national measure limiting
    occasional cabotage to a window of consecutive days within a calendar month; `days` are the
    days of the month on which operations take place. `none`: no national measure. -/
def withinNationalLimit (limit : Option Nat) (days : List Nat) : Bool :=
  match limit with
  | none => true
  | some n => days.all (fun d => days.all (fun e => decide (e - d + 1 ≤ n)))

/-- C-482/23 (paragraph 10): the Danish practice, seven consecutive days in one calendar month,
    which the Court did not find contrary to Art. 15(b). A national value, not a Union rule. -/
def danishPracticeDays : Nat := 7

/-- Art. 16(1): matters governed by host-State law in cabotage. -/
inductive HostMatter where
  /-- Point (a): conditions of the transport contract. -/
  | transportContract
  /-- Point (b): weights and dimensions. -/
  | weightsDimensions
  /-- Point (c): carriage of schoolchildren, children and persons with reduced mobility. -/
  | passengerCategories
  /-- Point (d): driving time and rest periods. -/
  | drivingRest
  /-- Point (e): VAT on transport services. -/
  | vat
  /-- Art. 16(2): authorisations (Art. 15(c) services only). -/
  | authorisations
  /-- Art. 16(2): tendering procedures. -/
  | tendering
  /-- Art. 16(2): routes to be operated. -/
  | routes
  /-- Art. 16(2): regularity, continuity and frequency. -/
  | regularity
  /-- Art. 16(2): itineraries. -/
  | itineraries
  deriving DecidableEq, Repr

/-- Art. 16(1), (2): matters under host-State law; the second list only for Art. 15(c)
    services. -/
def hostMatters (type : ServiceType) : List HostMatter :=
  [.transportContract, .weightsDimensions, .passengerCategories, .drivingRest, .vat] ++
    (if type == .regular then [.authorisations, .tendering, .routes, .regularity, .itineraries]
     else [])

/-- Art. 16(1), second subparagraph: weights and dimensions may exceed those of the State of
    establishment but never the host national limits or the technical characteristics (same rule
    as Art. 9(1) of Regulation 1072/2009). -/
def cabotageWeightLimit (hostNational technical : Nat) : Nat :=
  RoadHaulage.cabotageLimit hostNational technical

/-- Art. 17: control document of a cabotage operation (`none` for Art. 15(c) services, which
    carry the authorisation of the international service under Art. 19(1)). -/
def cabotageDocument (c : CabotageOp) : Option ControlDocument :=
  match c.type with
  | .occasional => some .journeyForm
  | .specialRegular => some .contract
  | .regular => none

/-- Art. 17(4), second subparagraph: special regular cabotage also needs a journey form as a
    monthly statement. -/
def monthlyStatementNeeded (c : CabotageOp) : Bool := c.type == .specialRegular

/-! ## Chapter VI: controls and penalties (Arts. 18 to 24) -/

/-- Art. 18(1): tickets are issued for regular services, excluding special regular services. -/
def ticketRequired (t : ServiceType) : Bool := t == .regular

/-- Art. 18(1): ticket content. -/
structure Ticket where
  /-- Point (a): points of departure and arrival (and return journey where appropriate). -/
  points : Bool
  /-- Point (b): period of validity. -/
  validity : Bool
  /-- Point (c): fare. -/
  fare : Bool
  deriving Repr

/-- Art. 18(1): the ticket indicates all three items. -/
def Ticket.ok (t : Ticket) : Bool := t.points && t.validity && t.fare

/-- Art. 19(2): powers of authorised inspecting officers. -/
inductive InspectionPower where
  /-- Point (a): check the books and documentation. -/
  | checkBooks
  /-- Point (b): copies or extracts on the premises. -/
  | copies
  /-- Point (c): access to premises, sites and vehicles. -/
  | access
  /-- Point (d): production of information in books, documents or databases. -/
  | information
  deriving DecidableEq, Repr

/-- Art. 19(2): the four powers. -/
def inspectionPowers : List InspectionPower := [.checkBooks, .copies, .access, .information]

/-- Art. 21(2): the authorising authority withdraws an authorisation whose conditions are no
    longer fulfilled. -/
def authorisationWithdrawn (conditionsFulfilled : Bool) : Bool := !conditionsFulfilled

/-- Art. 22(1): administrative penalties of the Member State of establishment. -/
inductive EstablishmentPenalty where
  /-- A warning, if provided for by national law. -/
  | warning
  /-- Point (a): withdrawal of some or all certified true copies (temporary or permanent). -/
  | withdrawCopies (temporary : Bool)
  /-- Point (b): withdrawal of the Community licence (temporary or permanent). -/
  | withdrawLicence (temporary : Bool)
  deriving DecidableEq, Repr

/-- Art. 22(1): action by the State of establishment follows a serious infringement; a warning
    needs a basis in national law. -/
def establishmentPenaltyAllowed (seriousInfringement warningInNationalLaw : Bool) :
    EstablishmentPenalty → Bool
  | .warning => seriousInfringement && warningInNationalLaw
  | .withdrawCopies _ => seriousInfringement
  | .withdrawLicence _ => seriousInfringement

/-- Art. 22(2) and Art. 23(1): communication at the latest within 6 weeks of the final
    decision. -/
def communicationDeadline (hol : List Date) (finalDecision : Date) : Date :=
  RoadHaulage.communicationDeadline hol finalDecision

/-- Art. 23(2): penalties of the host Member State on a non-resident carrier in cabotage. -/
inductive HostPenalty where
  /-- A warning. -/
  | warning
  /-- A temporary ban on cabotage operations in that State. -/
  | temporaryCabotageBan
  /-- Another non-discriminatory penalty. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 23(2): only on the occasion of a cabotage operation; the temporary ban only for a
    serious infringement. -/
def hostPenaltyAllowed (duringCabotage serious : Bool) : HostPenalty → Bool
  | .temporaryCabotageBan => duringCabotage && serious
  | _ => duringCabotage

/-- Art. 24: register entries on a withdrawal of the licence remain at least 2 years from the
    end of a temporary withdrawal or from a permanent withdrawal (as Art. 14 of Regulation
    1072/2009). -/
def registerRetentionEnd (withdrawnOn : Date) (w : RoadHaulage.Withdrawal) : Date :=
  RoadHaulage.registerRetentionEnd withdrawnOn w

/-! ## Art. 28: reporting -/

/-- Art. 28(1), (2): reports every 2 years. -/
def reportingIntervalYears : Nat := 2

/-- Art. 28(4): number of licences and copies as at 31 December of year `y - 1`, reported by
    31 January of year `y`. -/
def licenceReportDue (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 28(4): the reference date of the report due in year `y`. -/
def licenceReportReference (y : Nat) : Date := ⟨y - 1, 12, 31⟩

/-! ## Art. 29: Art. 8(6a) of Regulation 561/2006 as inserted -/

/-- Art. 29 (Art. 8(6a)): at most 12 consecutive 24-hour periods. -/
def maxPostponedPeriods : Nat := 12

/-- Art. 29 (Art. 8(6a)(a)): minutes the service must last in another State. -/
def minMinutesAbroad : Nat := 24 * 60

/-- Art. 29 (Art. 8(6a)(d)): reduced driving period, in minutes, when driving at night without
    multi-manning. -/
def nightDrivingPeriod : Nat := 180

/-- Art. 29 (Art. 8(6a)(c), (d)): first day of application of the conditions "after 1 January
    2014" (Assumption 8). -/
def techConditionsFrom : Date := ⟨2014, 1, 2⟩

/-- Art. 29 (Art. 8(6a)(b)): the weekly rests after the derogation. -/
inductive RestsAfter where
  /-- Point (b)(i): two regular weekly rest periods. -/
  | twoRegular
  /-- Point (b)(ii): one regular and one reduced weekly rest of `reducedMinutes`, compensated
      en bloc before the end of the third week following the end of the derogation. -/
  | regularAndReduced (reducedMinutes : Nat) (compensatedInTime : Bool)
  deriving DecidableEq, Repr

/-- Art. 29 (Art. 8(6a)(b)): the reduced rest is at least 24 hours and compensated in time. -/
def RestsAfter.ok : RestsAfter → Bool
  | .twoRegular => true
  | .regularAndReduced m c => decide (Social.DrivingTime.reducedWeeklyRest ≤ m) && c

/-- Art. 29 (Art. 8(6a)): a driver's use of the 12-day derogation. -/
structure TwelveDayCase where
  /-- Day on which the derogation is used. -/
  date : Date
  /-- A single occasional service of international carriage of passengers. -/
  singleOccasionalInternational : Bool
  /-- Point (a): consecutive minutes of the service in a State other than the one of start. -/
  minutesAbroad : Nat
  /-- 24-hour periods since the previous regular weekly rest before the weekly rest. -/
  postponedPeriods : Nat
  /-- Point (b): rests after the derogation. -/
  after : RestsAfter
  /-- Point (c): recording equipment under Annex IB to Regulation 3821/85. -/
  annexIBTachograph : Bool
  /-- Point (d): driving between 22.00 and 06.00. -/
  nightDriving : Bool
  /-- Point (d): the vehicle is multi-manned. -/
  multiManned : Bool
  /-- Point (d): longest driving period (Art. 7 of Regulation 561/2006), minutes. -/
  drivingPeriodMinutes : Nat
  deriving Repr

/-- Art. 29 (Art. 8(6a)(c), (d)): the conditions in force from 2 January 2014. -/
def TwelveDayCase.techOk (c : TwelveDayCase) : Bool :=
  if techConditionsFrom ≤ c.date then
    c.annexIBTachograph &&
      (!c.nightDriving || c.multiManned || decide (c.drivingPeriodMinutes ≤ nightDrivingPeriod))
  else true

/-- Art. 29 and Art. 31: the derogation of Art. 8(6a) is lawfully used. -/
def TwelveDayCase.ok (c : TwelveDayCase) : Bool :=
  decide (art29ApplicationDate ≤ c.date) && c.singleOccasionalInternational &&
    decide (minMinutesAbroad ≤ c.minutesAbroad) && decide (c.postponedPeriods ≤ maxPostponedPeriods)
    && c.after.ok && c.techOk

/-! ## Theorems -/

/-- Art. 31: entry into force on 4 December 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 12, 4⟩ := by decide

/-- Art. 31: Art. 29 applied before the rest of the Regulation. -/
theorem art29_first : art29ApplicationDate < applicationDate := by decide

/-- Art. 1(1): a vehicle for nine persons including the driver is out of scope. -/
theorem nine_seats_out (c : Carriage) (h : c.personsInclDriver ≤ 9) : c.inScope = false := by
  unfold Carriage.inScope minPersonsExclusive
  have : ¬ 9 < c.personsInclDriver := by omega
  simp [this]

/-- Art. 2(1)(a): carriage between two different Member States is international. -/
theorem between_states_international (a b : MemberState) (h : a ≠ b) (p t : Bool) :
    ({ departure := .member a, arrival := .member b, pickUpOrSetDownElsewhere := p,
       transitThroughMemberState := t } : Journey).isInternational = true := by
  simp [Journey.isInternational, h]

/-- Art. 2(2), (3): a service with the regular pattern is regular or special regular, never
    occasional, even if groups are constituted on someone's initiative. -/
theorem regular_not_occasional (f : ServiceFacts) (h : f.regularPattern = true) :
    classify f ≠ some .occasional := by
  simp only [classify, h, ↓reduceIte]
  split <;> simp

/-- Art. 2(4): without the regular pattern, a group service is occasional. -/
theorem occasional_of_groups (f : ServiceFacts) (h1 : f.regularPattern = false)
    (h2 : f.groupsOnInitiative = true) : classify f = some .occasional := by
  simp [classify, h1, h2]

/-- Art. 4(5), (6) and Art. 21(1)(a): an issued licence is withdrawn as soon as one Art. 3(1)
    condition fails, whatever the other facts. -/
theorem withdrawn_of_not_issued (c : HireCarrier) (h : licenceIssued c = false) (i : Bool) :
    licenceWithdrawn c i = true := by
  simp [licenceWithdrawn, licenceIssued] at *
  simp [h]

/-- Art. 3(1)(b): failing good repute under Regulation 1071/2009 bars the Community licence. -/
theorem no_licence_without_repute (c : HireCarrier) (h : c.admission.goodRepute = false) :
    licenceIssued c = false := by
  simp [licenceIssued, HireCarrier.art3Met, RoadOperators.Requirements.met, h]

/-- Art. 6(2) and Art. 4(4): an authorisation (5 years) is shorter than a licence (10 years). -/
theorem authorisation_shorter_than_licence :
    maxAuthorisationYears < RoadHaulage.maxLicenceYears := by decide

/-- Annex I: two features suffice; one does not. -/
theorem two_features_ok : securityFeaturesOk [.hologram, .uvFibres] = true ∧
    securityFeaturesOk [.hologram, .hologram] = false := by decide

/-- Art. 5(5): own-account operations need a certificate, never an authorisation. -/
theorem ownAccount_certificate (s : Service) (h : s.ownAccount = true) :
    regime s = .certificate := by simp [regime, h]

/-- Art. 5(3): an occasional service that is not a parallel or temporary service needs no
    authorisation. -/
theorem occasional_free (s : Service) (h1 : s.ownAccount = false) (h2 : s.type = .occasional)
    (h3 : s.parallelOrTemporary = false) : regime s = .free := by
  simp [regime, h1, h2, h3]

/-- Art. 5(2): a special regular service under contract needs no authorisation. -/
theorem specialRegular_contract_free (s : Service) (h1 : s.ownAccount = false)
    (h2 : s.type = .specialRegular) (h3 : s.contract = true) : regime s = .free := by
  simp [regime, h1, h2, h3]

/-- Art. 5(1), Art. 19(1): a service under Chapter III carries the authorisation. -/
theorem chapterIII_authorisation (s : Service) (hr : regime s = .chapterIII) :
    controlDocument s = .authorisation := by
  obtain ⟨t, oa, c, p, tc⟩ := s
  revert hr
  cases t <;> cases oa <;> cases c <;> cases p <;> cases tc <;> decide

/-- Arts. 5 and 12: a service free of authorisation carries a journey form or a contract. -/
theorem free_journeyForm_or_contract (s : Service) (hr : regime s = .free) :
    controlDocument s = .journeyForm ∨ controlDocument s = .contract := by
  obtain ⟨t, oa, c, p, tc⟩ := s
  revert hr
  cases t <;> cases oa <;> cases c <;> cases p <;> cases tc <;> decide

/-- Art. 8(1), (2): a transit State cannot block the authorisation. -/
theorem transit_never_blocks (hol : List Date) (d : Date) (r : Option Reply) :
    position hol .transitOnly d r = true := by
  simp [position, mustAgree]

/-- Art. 8(2): silence is agreement. -/
theorem silence_is_agreement (hol : List Date) (role : StateRole) (d : Date) :
    position hol role d none = true := by
  unfold position; split <;> rfl

/-- Art. 8(2): a State blocks only by a refusal received within the 2 months. -/
theorem blocks_only_in_time (hol : List Date) (d : Date) (x : Reply)
    (h : position hol .pickUpOrSetDown d (some x) = false) :
    x.receivedOn ≤ replyDeadline hol d ∧ x.agrees = false := by
  by_cases hc : x.receivedOn ≤ replyDeadline hol d
  · refine ⟨hc, ?_⟩
    simpa [position, mustAgree, hc] using h
  · simp [position, mustAgree, hc] at h

/-- Art. 8(4), last subparagraph: lower prices and existing operators do not change the
    outcome. -/
theorem prices_irrelevant (g : Grounds) (r : Bool) (ps : List Bool) (a b : Bool) :
    outcome { g with lowerPrices := a, linkAlreadyOperated := b } r ps = outcome g r ps := rfl

/-- Art. 8(4)(d): a serious effect on a comparable public service contract is enough to
    refuse. -/
theorem refuse_of_psc (g : Grounds) (r : Bool) (ps : List Bool) (h : g.seriousEffectOnPSC = true) :
    outcome g r ps = .refuse := by
  simp [outcome, Grounds.refuse, h]

/-- Art. 8(4)(c): the renewal ground does not apply to a first application. -/
theorem renewal_ground_only_on_renewal :
    outcome { renewalConditionsBreached := true } false [true] = .grant := by decide

/-- Art. 8(1), (6): with no ground and every needed State agreeing, the authorisation is
    granted. -/
theorem grant_of_agreement (g : Grounds) (r : Bool) (ps : List Bool) (hg : g.refuse r = false)
    (hp : ps.all id = true) : outcome g r ps = .grant := by
  simp [outcome, hg, hp]

/-- Art. 8(8): the Commission decision takes effect after notification. -/
theorem commission_effect_after (n : Date) :
    n.toDays + 30 = (commissionDecisionEffect n).toDays := by
  unfold commissionDecisionEffect Date.addDays
  rw [(Date.ofDays_spec _).2]

/-- Art. 10(1): the authorisation never lapses after the end of its validity. -/
theorem lapse_le_validity (hol : List Date) (v : Date) (n : Option Date) (dc : Bool) :
    (lapseDate hol v n dc).toDays ≤ v.toDays := by
  unfold lapseDate
  split
  · exact Nat.le_refl _
  · split
    · assumption
    · exact Nat.le_refl _

/-- Art. 10(2): where demand has ceased the notice period is shorter. -/
theorem notice_shorter_if_demand_ceased : noticeMonths true < noticeMonths false := by decide

/-- Art. 9: a minor alteration never requires the full procedure, unless it is a renewal. -/
theorem minor_inform_only (a : Bool) : alterationProcedure false true a = .informOnly := rfl

/-- Art. 17(2) and Art. 12(3): a cabotage journey form has the content of Art. 12. -/
theorem art17_implies_art12 (j : JourneyForm) (h : j.art17Complete = true) :
    j.art12Complete = true := by
  simp only [JourneyForm.art17Complete, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 14: no cabotage without a Community licence. -/
theorem cabotage_needs_licence (c : CabotageOp) (h : c.communityLicence = false) :
    cabotageAuthorised c = false := by
  simp [cabotageAuthorised, h]

/-- Art. 15(c): urban or conurbation services are never open to regular cabotage. -/
theorem urban_regular_excluded (c : CabotageOp) (ht : c.type = .regular)
    (hu : c.urbanOrConurbation = true) : cabotageAuthorised c = false := by
  simp [cabotageAuthorised, ht, hu]

/-- Art. 15(c): regular cabotage is never performed independently of the international
    service. -/
theorem regular_not_independent (c : CabotageOp) (ht : c.type = .regular)
    (hi : c.inCourseOfInternational = false) : cabotageAuthorised c = false := by
  simp [cabotageAuthorised, ht, hi]

/-- Art. 15(b): occasional cabotage by a licensed non-resident carrier for hire or reward is
    authorised (non-vacuity). -/
theorem occasional_cabotage_ok :
    cabotageAuthorised { type := .occasional } = true := by decide

/-- Art. 2(7) and C-482/23: without a national measure every pattern of days is allowed. -/
theorem withinNationalLimit_none (days : List Nat) : withinNationalLimit none days = true := rfl

/-- C-482/23: a longer national window allows at least what a shorter one allows. -/
theorem withinNationalLimit_mono {n m : Nat} (days : List Nat) (hnm : n ≤ m)
    (h : withinNationalLimit (some n) days = true) : withinNationalLimit (some m) days = true := by
  simp only [withinNationalLimit, List.all_eq_true, decide_eq_true_eq] at *
  intro d hd e he
  have := h d hd e he
  omega

/-- Art. 16(1), second subparagraph: the cabotage weight never exceeds the host national
    limit. -/
theorem cabotageWeight_le_host (h t : Nat) : cabotageWeightLimit h t ≤ h :=
  RoadHaulage.cabotageLimit_le_host h t

/-- Art. 16(2): host rules on authorisations apply only to Art. 15(c) services. -/
theorem authorisations_only_regular :
    HostMatter.authorisations ∉ hostMatters .occasional ∧
      HostMatter.authorisations ∈ hostMatters .regular := by decide

/-- Art. 18(1): no ticket duty for special regular services. -/
theorem no_ticket_special : ticketRequired .specialRegular = false := rfl

/-- Art. 23(2): no temporary cabotage ban without a serious infringement. -/
theorem no_ban_without_serious (d : Bool) :
    hostPenaltyAllowed d false .temporaryCabotageBan = false := by
  cases d <;> rfl

/-- Art. 22(2): the communication is due at least 42 days after the final decision. -/
theorem communication_after (hol : List Date) (d : Date) :
    d.toDays + 42 ≤ (communicationDeadline hol d).toDays :=
  RoadHaulage.communicationDeadline_ge hol d

/-- Art. 29: the 12 periods equal the deadline used in `Social.DrivingTime` for Art. 8(6a). -/
theorem twelve_periods_eq_drivingTime :
    maxPostponedPeriods * 1440 = Social.DrivingTime.twelveDayDeadline := by decide

/-- Art. 29: a lawful use of the derogation postpones the weekly rest by at most 12 days of
    minutes. -/
theorem twelveDay_bound (c : TwelveDayCase) (h : c.ok = true) :
    c.postponedPeriods * 1440 ≤ Social.DrivingTime.twelveDayDeadline := by
  simp only [TwelveDayCase.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := h.1.1.2
  unfold maxPostponedPeriods at h1
  unfold Social.DrivingTime.twelveDayDeadline
  omega

/-- Art. 29 (Art. 8(6a)(b)(ii)): a reduced rest under 24 hours defeats the derogation. -/
theorem short_reduced_rest_fails (c : TwelveDayCase) (m : Nat) (b : Bool) (hm : m < 1440)
    (h : c.after = .regularAndReduced m b) : c.ok = false := by
  have : c.after.ok = false := by
    rw [h]
    simp only [RestsAfter.ok, Social.DrivingTime.reducedWeeklyRest]
    have : ¬ 1440 ≤ m := by omega
    simp [this]
  simp [TwelveDayCase.ok, this]

/-- Art. 29 (Art. 8(6a)(c)): counterexample to "the tachograph is always required": in 2013 the
    derogation could be used without Annex IB equipment, in 2014 not. -/
theorem tachograph_from_2014 :
    ({ date := ⟨2013, 6, 1⟩, singleOccasionalInternational := true, minutesAbroad := 1440,
       postponedPeriods := 12, after := .twoRegular, annexIBTachograph := false,
       nightDriving := true, multiManned := false, drivingPeriodMinutes := 270 } :
       TwelveDayCase).ok = true ∧
    ({ date := ⟨2014, 6, 1⟩, singleOccasionalInternational := true, minutesAbroad := 1440,
       postponedPeriods := 12, after := .twoRegular, annexIBTachograph := false,
       nightDriving := true, multiManned := false, drivingPeriodMinutes := 270 } :
       TwelveDayCase).ok = false := by decide

end EuLaw.Transport.CoachBus
