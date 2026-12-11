import EuLawLean.Time.Calendar
import EuLawLean.Social.DrivingTime
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1/2005: protection of animals during transport

Council Regulation (EC) No 1/2005 of 22 December 2004 on the protection of animals during
transport and related operations (OJ L 3, 5.1.2005, p. 1), ELI
<http://data.europa.eu/eli/reg/2005/1/oj>.

Version used: consolidated text `02005R0001-20191214`, retrieved from CELLAR. The only amending
act recorded by CELLAR is Regulation (EU) 2017/625 (Official Controls Regulation, M1). The
consolidated text shows, as M1 removals applying from 14 December 2019, Arts. 14, 15, 16, 21,
23, 24, 26 and 28, Art. 22(2) and Art. 27(1), and several definitions of Art. 2 replaced by
references to Regulation 2017/625 (the amending article of 2017/625 itself was not read). The checks on
journey logs and on transport (former Arts. 14 and 15) are therefore not part of this Regulation
any more and are not modelled here.

New Regulation: the Commission proposal COM(2023) 770 of 7 December 2023 (procedure
2023/0448(COD)) for a Regulation on the protection of animals during transport, repealing this
Regulation, was still a proposal at 11 December 2026: a CELLAR title search finds the proposal,
its impact assessment and the EESC opinion, but no adopted act. It is not modelled; this module
describes the law that applies on 11 December 2026.

Units: time in minutes, distances in metres, weights in grams.

## Checked figures and rules
* Art. 1(1): the Regulation applies to the transport of live vertebrate animals within the Union.
  Art. 1(5): it does not apply to transport not in connection with an economic activity, nor to
  transport directly to or from veterinary practices under veterinary advice. Art. 1(2): only
  Arts. 3 and 27 apply to (a) seasonal transhumance by farmers with their own agricultural
  vehicles and (b) transport by farmers of their own animals, in their own means of transport,
  for less than 50 km from their holding.
* Art. 2(m): a long journey exceeds 8 hours, counted from when the first animal is moved.
* Art. 3: no transport likely to cause injury or undue suffering; conditions (a) to (h).
* Art. 5(4): journey log (Annex II) for long journeys between Member States and with third
  countries of domestic Equidae other than registered Equidae and of bovine, ovine, caprine and
  porcine animals.
* Art. 6(1): a transporter needs an authorisation under Art. 10(1) or, for long journeys,
  Art. 11(1). Art. 6(5): drivers and attendants of road vehicles carrying domestic Equidae,
  bovine, ovine, caprine or porcine animals or poultry need a certificate of competence
  (Art. 17(2)). Art. 6(7): Art. 6(1), (2), (4) and (5) do not apply up to 65 km from the place
  of departure to the place of destination. Art. 6(6): an attendant must accompany the
  consignment unless the animals travel in secured, supplied containers or the driver acts as
  attendant. Art. 6(9): navigation system for long road journeys of livestock, from 1 January
  2007 for vehicles first in service, from 1 January 2009 for all.
* Art. 7(1): long road journeys only in means of transport approved under Art. 18(1).
  Art. 18(2): certificate of approval valid at most five years. Art. 18(4): Member States may
  derogate for journeys not exceeding 12 hours to reach the final place of destination.
* Art. 10(2): type 1 authorisation, valid at most five years, not valid for long journeys.
  Art. 11(1): type 2 (long journeys) requires Art. 10(1) plus certificates of competence,
  vehicle approvals, tracing procedures and contingency plans. Art. 11(3): valid at most five
  years, for all journeys including long journeys.
* Art. 17(2): certificate of competence granted under Annex IV (training and examination).
* Art. 37: in force on the 20th day after publication; applies from 5 January 2007; Art. 6(5)
  from 5 January 2008.
* Annex I, Chapter I (fitness): point 2(a) to (g): unable to move without pain; severe open wound
  or prolapse; pregnant females with 90 % or more of the expected gestation passed, or females
  having given birth in the previous week; new-born mammals with unhealed navel; pigs under three
  weeks, lambs under one week, calves under ten days, unless transported less than 100 km; dogs
  and cats under eight weeks unless with their mother; cervine animals in velvet. Point 3:
  slightly injured or ill animals, research programmes, veterinary supervision. Point 7: 2(c)
  and 2(d) do not apply to registered Equidae travelling to improve birth conditions or newborn
  foals with their registered mares, permanently accompanied by a dedicated attendant.
* Annex I, Chapter V, point 1: journey times of domestic Equidae (except registered Equidae)
  and bovine, ovine, caprine and porcine animals, except air transport: 8 hours (1.2),
  extendable with Chapter VI vehicles (1.3): (a) unweaned animals on a milk diet: 9 hours, rest
  of at least 1 hour, 9 hours; (b) pigs: 24 hours with continuous access to water; (c) domestic
  Equidae: 24 hours, liquid every 8 hours; (d) other animals: 14 hours, rest of at least
  1 hour, 14 hours (1.4). Then unloading and rest of at least 24 hours (1.5). Extension of up
  to two hours in the interests of the animals (1.8). Member States may impose a non-extendible
  8-hour limit for national slaughter transport (1.9).
* Annex I, Chapter VI, point 1.9: long journeys only for domestic Equidae older than four months
  (except registered Equidae), calves older than fourteen days and pigs heavier than 10 kg,
  unless accompanied by their mother; no long journeys for unbroken horses.

## Case law
* C-424/13 Zuchtvieh-Export, judgment of 23 April 2015 (operative part read on CELLAR): under
  former Art. 14(1), for a long journey that starts in the Union and continues outside it, the
  organiser must submit a realistic journey log showing compliance with the Regulation also for
  the stages in third countries. Art. 14 has since been deleted by Regulation 2017/625; the
  module keeps the substantive point that the journey-time rules are assessed over the whole
  journey, including third-country stages (`journeyCompliant` ignores the `inUnion` flag).

## Interaction with driving times
Regulation (EC) No 561/2006 (`EuLaw.Social.DrivingTime`) applies to the driver at the same time.
A 14-hour leg for cattle exceeds the 10-hour extended daily driving limit, so it cannot be
driven by a single driver in one daily driving period.

## Assumptions
* Art. 1(2)(a): the flag `seasonalTranshumance` covers all its conditions (farmers, agricultural
  vehicles or means of transport belonging to them, geographical circumstances).
* Art. 1(2)(b) measures the distance from the holding, Art. 6(7) from the place of departure to
  the place of destination; both are inputs in metres.
* Art. 10(2), 11(3), 18(2): "valid for not more than five years from the date of issue" is read
  as an expiry date at most 60 calendar months after issue (`Date.addMonths`).
* Annex I, Chapter I, point 2(c): "given birth in the previous week" means fewer than 7 days
  before departure. Ages in point 2(e) and (f) are in completed days at departure, eight weeks
  being 56 days; "lambs" are ovine and "calves" bovine animals of the stated ages.
* Annex I, Chapter I, point 3 lifts only the injury and illness grounds of point 2(a) and (b).
  Point 3(d) (healed farming procedures) is read as not making the animal unfit at all.
* Annex I, Chapter V, point 1.2: without Chapter VI vehicles, the whole stage, stops included,
  must not exceed 8 hours. Point 1.4(b) and (c): the 24 hours are measured over the whole stage,
  stops included. Point 1.4(a) and (d): the travel legs are measured; the extension of point
  1.8 is applied to the last leg (proximity to the place of destination). Only road transport is
  modelled (rail and sea, points 1.6 and 1.7, are not).
* Annex I, Chapter VI, point 1.9: "older than four months" means departure after the date four
  calendar months after birth.
* C-424/13: the operative part concerns only former Art. 14(1) (the journey log checked before
  authorisation). Applying its point, that compliance is assessed over the whole journey
  including third-country stages, to the journey-time rules after Art. 14 was deleted is a
  reading of this module, not a holding of the Court.
* Annex I, Chapter V, point 1.4(a) and (d): the one-hour rest is due only "after" 9 or 14 hours
  of travel, so a stage whose total travel stays within one leg limit complies whatever its
  stops (for example a 45-minute driver break under Regulation 561/2006).

Not modelled: Arts. 4 (documentation), 8 and 9 (keepers, assembly centres), 12, 13 (issue of
authorisations), 19 and 20 (livestock vessels), 22, 25, 27, 29 to 36, Annex I Chapters II to IV
and VII (space allowances), the Annex II journey log content and Annex III specimens.
-/

namespace EuLaw.Agriculture.AnimalTransport

open EuLaw.Time

/-! ## Dates (Art. 37) -/

/-- Art. 37: date of publication in the Official Journal (OJ L 3, 5.1.2005). -/
def published : Date := ⟨2005, 1, 5⟩

/-- Art. 37, first paragraph: entry into force on the 20th day following publication,
25 January 2005 (computed with the Official Journal rules). -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2005, 1, 25⟩ := by
  decide

/-- Art. 37, second paragraph: the Regulation applies from 5 January 2007. -/
def applicationDate : Date := ⟨2007, 1, 5⟩

/-- Art. 37, third paragraph: Art. 6(5) (certificates of competence) applies from
5 January 2008. -/
def competenceDate : Date := ⟨2008, 1, 5⟩

/-- Art. 6(9) and Art. 11(2)(a): navigation systems for vehicles first in service from
1 January 2007. -/
def navigationNewDate : Date := ⟨2007, 1, 1⟩

/-- Art. 6(9) and Art. 11(2)(b): navigation systems for all road vehicles from 1 January 2009. -/
def navigationAllDate : Date := ⟨2009, 1, 1⟩

/-! ## Scope (Art. 1) -/

/-- Art. 1: the facts of a transport that decide the scope of the Regulation. -/
structure Transport where
  /-- Art. 1(5): transport in connection with an economic activity. -/
  economicActivity : Bool
  /-- Art. 1(5): transport directly to or from a veterinary practice under veterinary advice. -/
  toOrFromVeterinarian : Bool := false
  /-- Art. 1(2): transport carried out by a farmer. -/
  byFarmer : Bool := false
  /-- Art. 1(2)(b): the farmer's own animals. -/
  ownAnimals : Bool := false
  /-- Art. 1(2)(b): the farmer's own means of transport. -/
  ownMeans : Bool := false
  /-- Art. 1(2)(b): distance from the holding, in metres. -/
  distanceFromHolding : Nat
  /-- Art. 1(2)(a): seasonal transhumance called for by geographical circumstances, with the
  farmer's agricultural vehicles or means of transport. -/
  seasonalTranshumance : Bool := false
  deriving Repr, DecidableEq

/-- Art. 1: how much of the Regulation applies. -/
inductive Applicability where
  /-- Art. 1(5): outside the scope. -/
  | none
  /-- Art. 1(2): only Arts. 3 and 27 apply. -/
  | onlyArts3And27
  /-- Art. 1(1): the whole Regulation applies. -/
  | full
  deriving Repr, DecidableEq

/-- Art. 1(2)(b): 50 km, in metres. -/
def farmerDistanceLimit : Nat := 50000

/-- Art. 1(1), (2) and (5): applicability of the Regulation to a transport. -/
def applicability (t : Transport) : Applicability :=
  if !t.economicActivity || t.toOrFromVeterinarian then .none
  else if (t.byFarmer && t.seasonalTranshumance) ||
      (t.byFarmer && t.ownAnimals && t.ownMeans && decide (t.distanceFromHolding < farmerDistanceLimit))
    then .onlyArts3And27
  else .full

/-- Art. 1(5): a non-economic transport is outside the scope. -/
theorem noneconomic_outside (t : Transport) (h : t.economicActivity = false) :
    applicability t = .none := by
  simp [applicability, h]

/-- Art. 1(2)(b): a farmer's own animals, own vehicle, under 50 km: only Arts. 3 and 27. -/
theorem farmer_short_only_art3 (t : Transport) (he : t.economicActivity = true)
    (hv : t.toOrFromVeterinarian = false) (hf : t.byFarmer = true) (ha : t.ownAnimals = true)
    (hm : t.ownMeans = true) (hd : t.distanceFromHolding < farmerDistanceLimit) :
    applicability t = .onlyArts3And27 := by
  simp [applicability, he, hv, hf, ha, hm, hd]

/-! ## Long journeys (Art. 2(m)) -/

/-- Art. 2(m): eight hours, in minutes. -/
def eightHours : Nat := 480

/-- Art. 2(m): a long journey exceeds 8 hours from when the first animal is moved. -/
def isLongJourney (minutes : Nat) : Bool := decide (eightHours < minutes)

/-! ## Species (Arts. 5(4), 6(5), Annex I) -/

/-- Art. 5(4), Art. 6(5) and Annex I: the species categories used by the Regulation. -/
inductive Species where
  /-- Domestic Equidae. -/
  | equine
  /-- Bovine animals. -/
  | bovine
  /-- Ovine animals. -/
  | ovine
  /-- Caprine animals. -/
  | caprine
  /-- Porcine animals. -/
  | porcine
  /-- Poultry (Art. 6(5)). -/
  | poultry
  /-- Domestic birds other than poultry and domestic rabbits (Annex I, Chapter V, point 2.1). -/
  | birdOrRabbit
  /-- Dogs (Annex I, Chapter I, point 2(f)). -/
  | dog
  /-- Cats (Annex I, Chapter I, point 2(f)). -/
  | cat
  /-- Cervine animals (Annex I, Chapter I, point 2(g)). -/
  | cervine
  /-- Any other vertebrate (Art. 2(a)). -/
  | other
  deriving Repr, DecidableEq

/-- Art. 5(4), Art. 7(3): domestic Equidae and bovine, ovine, caprine and porcine animals. -/
def Species.isLivestock : Species → Bool
  | .equine | .bovine | .ovine | .caprine | .porcine => true
  | _ => false

/-- Art. 6(5): species whose drivers and attendants need a certificate of competence. -/
def Species.needsCompetence (s : Species) : Bool :=
  s.isLivestock || s == .poultry

/-- Art. 5(4), Annex I, Chapter V, point 1.1: livestock other than registered Equidae. -/
def coveredLivestock (s : Species) (registeredEquid : Bool) : Bool :=
  s.isLivestock && !(s == .equine && registeredEquid)

/-! ## Journey log (Art. 5(4), Annex II) -/

/-- Art. 5(4): where the journey goes. -/
inductive Route where
  /-- Within one Member State. -/
  | domestic
  /-- Between Member States. -/
  | betweenMemberStates
  /-- With third countries. -/
  | thirdCountry
  deriving Repr, DecidableEq

/-- Art. 5(4) and Art. 8(2): a journey log under Annex II is needed for long journeys between
Member States or with third countries of covered livestock. -/
def journeyLogRequired (s : Species) (registeredEquid : Bool) (r : Route) (minutes : Nat) : Bool :=
  coveredLivestock s registeredEquid && r != .domestic && isLongJourney minutes

/-- Art. 5(4): no journey log for journeys within one Member State. -/
theorem journeyLog_not_domestic (s : Species) (reg : Bool) (m : Nat) :
    journeyLogRequired s reg .domestic m = false := by
  simp [journeyLogRequired]

/-! ## Transporter authorisations (Arts. 6(1), 6(7), 10, 11) -/

/-- Art. 6(7): 65 km, in metres. -/
def shortDistanceLimit : Nat := 65000

/-- Arts. 10 and 11: the two kinds of transporter authorisation. -/
inductive Authorisation where
  /-- Art. 10: type 1, not valid for long journeys (Art. 10(2)). -/
  | type1
  /-- Art. 11: type 2, valid for all journeys including long journeys (Art. 11(3)). -/
  | type2
  deriving Repr, DecidableEq

/-- Art. 10(2) and Art. 11(3): whether an authorisation covers a journey of the given length. -/
def Authorisation.covers : Authorisation → Nat → Bool
  | .type1, m => !isLongJourney m
  | .type2, _ => true

/-- Art. 6(1) and (7): the authorisation required, if any, by distance (metres, place of
departure to place of destination) and journey time (minutes). -/
def requiredAuthorisation (distance minutes : Nat) : Option Authorisation :=
  if distance ≤ shortDistanceLimit then none
  else if isLongJourney minutes then some .type2 else some .type1

/-- Art. 6(1): whether a transporter holding `held` may carry out the journey. -/
def authorisedFor (held : Option Authorisation) (distance minutes : Nat) : Bool :=
  match requiredAuthorisation distance minutes with
  | none => true
  | some _ =>
    match held with
    | none => false
    | some h => h.covers minutes

/-- Arts. 6(1), 10(2) and 11(3): beyond 65 km, a long journey needs a type 2 authorisation. -/
theorem long_needs_type2 (held : Option Authorisation) (d m : Nat)
    (hd : shortDistanceLimit < d) (hm : eightHours < m) (h : authorisedFor held d m = true) :
    held = some .type2 := by
  have h1 : ¬ d ≤ shortDistanceLimit := by omega
  have h2 : isLongJourney m = true := decide_eq_true hm
  cases held with
  | none => simp [authorisedFor, requiredAuthorisation, h1, h2] at h
  | some k =>
    cases k with
    | type1 => simp [authorisedFor, requiredAuthorisation, Authorisation.covers, h1, h2] at h
    | type2 => rfl

/-- Art. 11(3): a type 2 authorisation is valid for all journeys. -/
theorem type2_covers_all (d m : Nat) : authorisedFor (some .type2) d m = true := by
  unfold authorisedFor
  split <;> rfl

/-- Art. 6(7): up to 65 km no authorisation is needed. -/
theorem short_no_authorisation (d m : Nat) (h : d ≤ shortDistanceLimit) :
    authorisedFor none d m = true := by
  simp [authorisedFor, requiredAuthorisation, h]

/-! ## Five-year validity (Arts. 10(2), 11(3), 18(2), 19(2)) -/

/-- Arts. 10(2), 11(3), 18(2) and 19(2): authorisations and certificates of approval are valid
for not more than five years (60 months) from the date of issue. -/
def validityMonths : Nat := 60

/-- Arts. 10(2), 11(3), 18(2): an issued authorisation or certificate with its expiry date. -/
structure Issued where
  /-- Date of issue. -/
  issued : Date
  /-- Expiry date set by the competent authority (first day of invalidity). -/
  expires : Date
  deriving Repr, DecidableEq

/-- Arts. 10(2), 11(3), 18(2): the expiry is not later than five years after issue. -/
def Issued.lawful (i : Issued) : Bool :=
  decide (i.issued ≤ i.expires) && decide (i.expires ≤ i.issued.addMonths validityMonths)

/-- Arts. 10(2), 11(3), 18(2): a lawful authorisation is valid on `d` from issue until expiry. -/
def Issued.validOn (i : Issued) (d : Date) : Bool :=
  i.lawful && decide (i.issued ≤ d) && decide (d < i.expires)

/-- Arts. 10(2), 11(3), 18(2): no authorisation or certificate is valid five years or more after
its issue. -/
theorem validOn_within_five_years (i : Issued) (d : Date) (h : i.validOn d = true) :
    d < i.issued.addMonths validityMonths := by
  simp only [Issued.validOn, Issued.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.lt_of_lt_of_le h.2 h.1.1.2

/-! ## Certificates of competence and vehicles (Arts. 6(5), 6(9), 7, 17, 18) -/

/-- Arts. 6(5), 6(7), 17(2) and 37: a driver or attendant of a road vehicle needs a certificate
of competence. -/
def competenceRequired (s : Species) (roadVehicle : Bool) (distance : Nat) (d : Date) : Bool :=
  s.needsCompetence && roadVehicle && decide (shortDistanceLimit < distance) &&
    decide (competenceDate ≤ d)

/-- Art. 37: before 5 January 2008 no certificate of competence was required. -/
theorem no_competence_before_2008 (s : Species) (r : Bool) (dist : Nat) (d : Date)
    (h : d < competenceDate) : competenceRequired s r dist d = false := by
  have : ¬ competenceDate ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [competenceRequired, this]

/-- Art. 18(4): 12 hours, in minutes. -/
def derogationLimit : Nat := 720

/-- Art. 7(1) and Art. 18(4): a road vehicle for a long journey must hold a certificate of
approval, unless the Member State uses the derogation for journeys of at most 12 hours. -/
def vehicleApprovalRequired (road : Bool) (minutes : Nat) (nationalDerogation : Bool) : Bool :=
  road && isLongJourney minutes && !(nationalDerogation && decide (minutes ≤ derogationLimit))

/-- Art. 6(9), Art. 11(2) and Annex I, Chapter VI, point 4.1: a road vehicle on a long journey of
covered livestock must use a navigation system (vehicles first in service from 1 January 2007,
all vehicles from 1 January 2009). -/
def navigationRequired (s : Species) (registeredEquid : Bool) (minutes : Nat)
    (firstInService d : Date) : Bool :=
  coveredLivestock s registeredEquid && isLongJourney minutes &&
    (decide (navigationAllDate ≤ d) ||
      (decide (navigationNewDate ≤ firstInService) && decide (navigationNewDate ≤ d)))

/-- Art. 6(6): an attendant must accompany the consignment unless the animals travel in
secured, ventilated and supplied containers (a) or the driver acts as attendant (b). -/
def attendantRequired (securedContainers driverIsAttendant : Bool) : Bool :=
  !(securedContainers || driverIsAttendant)

/-! ## General conditions (Art. 3) -/

/-- Art. 3: the general conditions of transport, as Boolean findings. -/
structure GeneralConditions where
  /-- Art. 3, first paragraph: no transport likely to cause injury or undue suffering. -/
  noLikelyInjury : Bool
  /-- Art. 3(a): arrangements made in advance to minimise journey length. -/
  arrangements : Bool
  /-- Art. 3(b): the animals are fit (see `fitForTransport`). -/
  fit : Bool
  /-- Art. 3(c) and (d): means of transport and facilities adequate. -/
  equipment : Bool
  /-- Art. 3(e): personnel trained or competent, no violence. -/
  personnel : Bool
  /-- Art. 3(f): no delay, welfare checked. -/
  noDelay : Bool
  /-- Art. 3(g): sufficient floor area and height. -/
  space : Bool
  /-- Art. 3(h): water, feed and rest at suitable intervals. -/
  waterFeedRest : Bool
  deriving Repr, DecidableEq

/-- Art. 3: all general conditions are met. -/
def GeneralConditions.met (g : GeneralConditions) : Bool :=
  g.noLikelyInjury && g.arrangements && g.fit && g.equipment && g.personnel && g.noDelay &&
    g.space && g.waterFeedRest

/-! ## Fitness for transport (Annex I, Chapter I) -/

/-- Annex I, Chapter I: the facts about one animal that decide its fitness. -/
structure Animal where
  /-- Species. -/
  species : Species
  /-- Registered Equidae (Art. 2(u)). -/
  registeredEquid : Bool := false
  /-- Date of birth. -/
  born : Date
  /-- Point 2(a): unable to move independently without pain or to walk unassisted. -/
  unableToMove : Bool := false
  /-- Point 2(b): severe open wound or prolapse. -/
  severeWound : Bool := false
  /-- Point 2(c): expected gestation period in days (0 if not pregnant). -/
  expectedGestation : Nat := 0
  /-- Point 2(c): days of gestation already passed. -/
  gestationElapsed : Nat := 0
  /-- Point 2(c): days since the female gave birth, if she did. -/
  daysSinceBirthGiven : Option Nat := none
  /-- Point 2(d): new-born mammal whose navel has not completely healed. -/
  navelUnhealed : Bool := false
  /-- Points 2(f) and Chapter VI 1.9: accompanied by its mother. -/
  withMother : Bool := false
  /-- Point 2(g): cervine animal in velvet. -/
  inVelvet : Bool := false
  /-- Point 3(a): slightly injured or ill, transport causing no additional suffering. -/
  slightlyIll : Bool := false
  /-- Point 3(b): transported for research where the illness is part of the programme. -/
  research : Bool := false
  /-- Point 3(c): under veterinary supervision for or after treatment or diagnosis. -/
  veterinarySupervision : Bool := false
  /-- Point 7: permanently accompanied by a dedicated attendant. -/
  dedicatedAttendant : Bool := false
  /-- Point 7: journey to improve birth conditions, or newborn foal with its registered mare. -/
  birthPurpose : Bool := false
  /-- Chapter VI 1.9: weight in grams (for pigs). -/
  weightGrams : Nat := 0
  /-- Chapter VI 1.9: unbroken Equidae (Art. 2(y)). -/
  unbroken : Bool := false
  deriving Repr, DecidableEq

/-- Annex I, Chapter I, point 2(c): 90 % or more of the expected gestation has passed. -/
def lateGestation (elapsed expected : Nat) : Bool :=
  decide (0 < expected) && decide (9 * expected ≤ 10 * elapsed)

/-- Annex I, Chapter I, point 2(c): the late-gestation ground is monotone in elapsed days. -/
theorem lateGestation_mono {e e' x : Nat} (h : lateGestation e x = true) (he : e ≤ e') :
    lateGestation e' x = true := by
  simp only [lateGestation, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Annex I, Chapter I, point 2(c): the female gave birth fewer than 7 days ago. -/
def gaveBirthLastWeek (a : Animal) : Bool :=
  match a.daysSinceBirthGiven with
  | some k => decide (k < 7)
  | none => false

/-- Annex I, Chapter I: age in completed days at departure. -/
def ageDays (a : Animal) (departure : Date) : Nat := departure.toDays - a.born.toDays

/-- Annex I, Chapter I, point 2(e): 100 km, in metres. -/
def youngDistanceLimit : Nat := 100000

/-- Annex I, Chapter I, point 2(e): pigs under three weeks, lambs under one week and calves under
ten days, unless transported less than 100 km. -/
def tooYoungLivestock (a : Animal) (departure : Date) (distance : Nat) : Bool :=
  let age := ageDays a departure
  let young := match a.species with
    | .porcine => decide (age < 21)
    | .ovine => decide (age < 7)
    | .bovine => decide (age < 10)
    | _ => false
  young && !decide (distance < youngDistanceLimit)

/-- Annex I, Chapter I, point 2(f): dogs and cats under eight weeks, unless with their mother. -/
def tooYoungPet (a : Animal) (departure : Date) : Bool :=
  (a.species == .dog || a.species == .cat) && decide (ageDays a departure < 56) && !a.withMother

/-- Annex I, Chapter I, point 2(a) and (b): injury grounds. -/
def injuryGround (a : Animal) : Bool := a.unableToMove || a.severeWound

/-- Annex I, Chapter I, point 3(a) to (c): exceptions for sick or injured animals. -/
def injuryExcused (a : Animal) : Bool := a.slightlyIll || a.research || a.veterinarySupervision

/-- Annex I, Chapter I, point 2(c) and (d): birth-related grounds. -/
def birthGround (a : Animal) : Bool :=
  lateGestation a.gestationElapsed a.expectedGestation || gaveBirthLastWeek a || a.navelUnhealed

/-- Annex I, Chapter I, point 7: registered Equidae exception to point 2(c) and (d). -/
def equidException (a : Animal) : Bool :=
  a.species == .equine && a.registeredEquid && a.dedicatedAttendant && a.birthPurpose

/-- Annex I, Chapter I, points 1 to 3 and 7, and Art. 3(b): the animal is fit for the intended
journey (`distance` in metres from the place of departure to the place of destination). -/
def fitForTransport (a : Animal) (departure : Date) (distance : Nat) : Bool :=
  !(injuryGround a && !injuryExcused a) &&
  !(birthGround a && !equidException a) &&
  !tooYoungLivestock a departure distance &&
  !tooYoungPet a departure &&
  !(a.species == .cervine && a.inVelvet)

/-- Annex I, Chapter I, point 2(c): a female in the last 10 % of gestation is unfit, unless the
registered Equidae exception of point 7 applies. -/
theorem lateGestation_unfit (a : Animal) (dep : Date) (dist : Nat)
    (h : lateGestation a.gestationElapsed a.expectedGestation = true)
    (hx : equidException a = false) : fitForTransport a dep dist = false := by
  simp [fitForTransport, birthGround, h, hx]

/-- Annex I, Chapter I, point 2(d): a new-born mammal with an unhealed navel is unfit, unless the
registered Equidae exception of point 7 applies. -/
theorem navel_unfit (a : Animal) (dep : Date) (dist : Nat) (h : a.navelUnhealed = true)
    (hx : equidException a = false) : fitForTransport a dep dist = false := by
  simp [fitForTransport, birthGround, h, hx]

/-- Annex I, Chapter I, point 2(e): the young-animal ground never applies under 100 km. -/
theorem young_ok_under_100km (a : Animal) (dep : Date) (dist : Nat)
    (h : dist < youngDistanceLimit) : tooYoungLivestock a dep dist = false := by
  simp [tooYoungLivestock, h]

/-! ## Journey times (Annex I, Chapter V, point 1) -/

/-- Annex I, Chapter V, point 1.4: the four categories of the journey-time schedule. -/
inductive Category where
  /-- Point 1.4(a): unweaned calves, lambs, kids, foals and piglets on a milk diet. -/
  | unweaned
  /-- Point 1.4(b): pigs. -/
  | pigs
  /-- Point 1.4(c): domestic Equidae. -/
  | equidae
  /-- Point 1.4(d): all other animals of point 1.1 (cattle, sheep, goats). -/
  | ruminants
  deriving Repr, DecidableEq

/-- Annex I, Chapter V, point 1.1: the category of an animal, or `none` if section 1 does not
apply (other species, registered Equidae). -/
def categoryOf (s : Species) (registeredEquid unweaned : Bool) : Option Category :=
  if !coveredLivestock s registeredEquid then none
  else if unweaned then some .unweaned
  else match s with
    | .porcine => some .pigs
    | .equine => some .equidae
    | _ => some .ruminants

/-- Annex I, Chapter V, point 1.2: basic maximum journey time, 8 hours. -/
def basicLimit : Nat := 480

/-- Annex I, Chapter V, point 1.4: the maximum length of one leg (or, for pigs and Equidae, of
the whole stage) with a Chapter VI vehicle. -/
def legLimit : Category → Nat
  | .unweaned => 540
  | .pigs => 1440
  | .equidae => 1440
  | .ruminants => 840

/-- Annex I, Chapter V, point 1.4(a) and (d): minimum rest between the two legs, 1 hour. -/
def minMidRest : Nat := 60

/-- Annex I, Chapter V, point 1.5: rest after the journey time, at least 24 hours. -/
def longRest : Nat := 1440

/-- Annex I, Chapter V, point 1.8: extension of at most two hours. -/
def maxExtension : Nat := 120

/-- Annex I, Chapter V, point 1.4(c): Equidae given liquid every 8 hours. -/
def equidWateringInterval : Nat := 480

/-- Annex I, Chapter V, point 1: one stage of a road journey, between two 24-hour rests. -/
structure Stage where
  /-- Point 1.4: category of the animals. -/
  category : Category
  /-- Point 1.3: the vehicle meets Chapter VI. -/
  improvedVehicle : Bool
  /-- First leg of travel, minutes. -/
  firstLeg : Nat
  /-- Rest between the legs, minutes. -/
  midRest : Nat := 0
  /-- Second leg of travel, minutes (0 if none). -/
  secondLeg : Nat := 0
  /-- Point 1.8: extension used, minutes. -/
  extension : Nat := 0
  /-- Point 1.4(b) and (c): continuous access to water (pigs), liquid every 8 hours (Equidae). -/
  waterOk : Bool := true
  /-- Point 1.9: the Member State's non-extendible 8-hour limit for national slaughter transport
  applies. -/
  nationalSlaughterCap : Bool := false
  /-- C-424/13: whether the stage takes place in the Union (not used by the rules). -/
  inUnion : Bool := true
  deriving Repr, DecidableEq

/-- Annex I, Chapter V, point 1: total travel time of a stage, minutes. -/
def Stage.travel (s : Stage) : Nat := s.firstLeg + s.secondLeg

/-- Annex I, Chapter V, points 1.2 to 1.4, 1.8 and 1.9: the stage complies with the journey-time
rules. -/
def Stage.compliant (s : Stage) : Bool :=
  if s.improvedVehicle && !s.nationalSlaughterCap then
    decide (s.extension ≤ maxExtension) &&
    match s.category with
    | .pigs | .equidae =>
      decide (s.firstLeg + s.midRest + s.secondLeg ≤ legLimit s.category + s.extension) &&
        s.waterOk
    | .unweaned | .ruminants =>
      decide (s.firstLeg + s.secondLeg ≤ legLimit s.category + s.extension) ||
      (decide (s.firstLeg ≤ legLimit s.category) && decide (minMidRest ≤ s.midRest) &&
        decide (s.secondLeg ≤ legLimit s.category + s.extension))
  else decide (s.firstLeg + s.midRest + s.secondLeg ≤ basicLimit)

/-- Annex I, Chapter V, point 1.4: the maximum travel time of one stage per category, the
two-hour extension of point 1.8 included. -/
def maxTravel : Category → Nat
  | .unweaned => 540 + 540 + 120
  | .pigs => 1440 + 120
  | .equidae => 1440 + 120
  | .ruminants => 840 + 840 + 120

/-- Annex I, Chapter V, points 1.2 to 1.8: a compliant stage never exceeds the maximum travel
time of its category. -/
theorem travel_le_maxTravel (s : Stage) (h : s.compliant = true) :
    s.travel ≤ maxTravel s.category := by
  unfold Stage.compliant at h
  unfold Stage.travel
  split at h
  · rw [Bool.and_eq_true] at h
    obtain ⟨he, h⟩ := h
    have he' : s.extension ≤ 120 := of_decide_eq_true he
    cases hc : s.category <;> rw [hc] at h <;> simp only [maxTravel, legLimit] at h ⊢
    · rw [Bool.or_eq_true] at h
      rcases h with h | h
      · have := of_decide_eq_true h; omega
      · rw [Bool.and_eq_true, Bool.and_eq_true] at h
        have := of_decide_eq_true h.1.1; have := of_decide_eq_true h.2; omega
    · rw [Bool.and_eq_true] at h; have := of_decide_eq_true h.1; omega
    · rw [Bool.and_eq_true] at h; have := of_decide_eq_true h.1; omega
    · rw [Bool.or_eq_true] at h
      rcases h with h | h
      · have := of_decide_eq_true h; omega
      · rw [Bool.and_eq_true, Bool.and_eq_true] at h
        have := of_decide_eq_true h.1.1; have := of_decide_eq_true h.2; omega
  · have := of_decide_eq_true h
    simp only [basicLimit] at this
    cases s.category <;> simp only [maxTravel] <;> omega

/-- Annex I, Chapter V, point 1.2: without a Chapter VI vehicle no stage exceeds 8 hours. -/
theorem basic_le_eight_hours (s : Stage) (hv : s.improvedVehicle = false)
    (h : s.compliant = true) : s.travel ≤ basicLimit := by
  simp only [Stage.compliant, hv, Bool.false_and, Bool.false_eq_true, ite_false,
    decide_eq_true_eq] at h
  simp only [Stage.travel]
  omega

/-- Annex I, Chapter V, point 1.4(d): the 14 + 1 + 14 hours schedule for cattle, sheep and
goats complies. -/
theorem ruminant_schedule :
    (Stage.mk .ruminants true 840 60 840 0 true false true).compliant = true := by decide

/-- Annex I, Chapter V, point 1.4(a): the 9 + 1 + 9 hours schedule for unweaned animals
complies. -/
theorem unweaned_schedule :
    (Stage.mk .unweaned true 540 60 540 0 true false true).compliant = true := by decide

/-- Annex I, Chapter V, point 1.4(b): pigs may travel 24 hours with continuous water. -/
theorem pig_schedule :
    (Stage.mk .pigs true 1440 0 0 0 true false true).compliant = true := by decide

/-- Annex I, Chapter V, point 1.4(c): domestic Equidae may travel 24 hours, given liquid every
8 hours. -/
theorem equid_schedule :
    (Stage.mk .equidae true 1440 0 0 0 true false true).compliant = true := by decide

/-- Annex I, Chapter V, point 1.4(d): 9 hours of cattle travel split by a 45-minute driver break
comply: the one-hour rest is only due after 14 hours. -/
theorem ruminant_short_split :
    (Stage.mk .ruminants true 270 45 270 0 true false true).compliant = true := by decide

/-- Annex I, Chapter V, point 1.4(b): counterexample, 24 hours for pigs without water fails. -/
theorem pig_without_water :
    (Stage.mk .pigs true 1440 0 0 0 false false true).compliant = false := by decide

/-- Annex I, Chapter V, point 1.4(d): counterexample, the same 28 hours of travel without the
one-hour rest fails. -/
theorem ruminant_needs_rest :
    (Stage.mk .ruminants true 840 0 840 0 true false true).compliant = false := by decide

/-- Annex I, Chapter V, point 1.2: counterexample, 9 hours in a vehicle not meeting Chapter VI
fails even for pigs. -/
theorem basic_vehicle_nine_hours :
    (Stage.mk .pigs false 540 0 0 0 true false true).compliant = false := by decide

/-- Annex I, Chapter V, point 1.9: counterexample, the national slaughter cap stops a 14-hour
cattle leg even with a Chapter VI vehicle. -/
theorem national_cap_blocks :
    (Stage.mk .ruminants true 840 0 0 0 true true true).compliant = false := by decide

/-- Annex I, Chapter V, point 1.8: the two-hour extension lets a 16-hour last leg pass for
cattle, a 16.5-hour one still fails. -/
theorem extension_two_hours :
    (Stage.mk .ruminants true 840 60 960 120 true false true).compliant = true ∧
    (Stage.mk .ruminants true 840 60 990 120 true false true).compliant = false := by decide

/-- Annex I, Chapter V, points 1.4 and 1.5: a whole journey: each stage complies and each stage
but the last is followed by a rest of at least 24 hours (the list `rests`). Following C-424/13,
stages outside the Union count like the others. -/
def journeyCompliant (stages : List Stage) (rests : List Nat) : Bool :=
  stages.all Stage.compliant && rests.all (fun r => decide (longRest ≤ r)) &&
    rests.length + 1 == stages.length

/-- Annex I, Chapter V and C-424/13: every stage of a compliant journey complies, including
stages in third countries. -/
theorem journey_stage_compliant {stages : List Stage} {rests : List Nat}
    (h : journeyCompliant stages rests = true) {s : Stage} (hs : s ∈ stages) :
    s.compliant = true := by
  simp only [journeyCompliant, Bool.and_eq_true, List.all_eq_true] at h
  exact h.1.1 s hs

/-- Annex I, Chapter V, point 1.5: every rest between stages of a compliant journey lasts at
least 24 hours. -/
theorem journey_rest_24h {stages : List Stage} {rests : List Nat}
    (h : journeyCompliant stages rests = true) {r : Nat} (hr : r ∈ rests) : longRest ≤ r := by
  simp only [journeyCompliant, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact h.1.2 r hr

/-! ## Minimum criteria for long journeys (Annex I, Chapter VI, point 1.9) -/

/-- Annex I, Chapter VI, point 1.9: 10 kg, in grams. -/
def minPigWeight : Nat := 10000

/-- Annex I, Chapter VI, point 1.9: the animal may undertake a long journey (unaccompanied
Equidae older than four months unless registered, calves older than fourteen days, pigs heavier
than 10 kg; no unbroken horses). -/
def longJourneyAllowed (a : Animal) (departure : Date) : Bool :=
  !(a.species == .equine && a.unbroken) &&
  (a.withMother ||
    match a.species with
    | .equine => a.registeredEquid || decide (a.born.addMonths 4 < departure)
    | .bovine => decide (14 < ageDays a departure)
    | .porcine => decide (minPigWeight < a.weightGrams)
    | _ => true)

/-- Annex I, Chapter VI, point 1.9: unbroken horses never undertake long journeys. -/
theorem unbroken_no_long (a : Animal) (d : Date) (hs : a.species = .equine)
    (hu : a.unbroken = true) : longJourneyAllowed a d = false := by
  simp [longJourneyAllowed, hs, hu]

/-! ## Interaction with Regulation (EC) No 561/2006 -/

/-- Annex I, Chapter V, point 1.4(d) and Art. 6(1) of Regulation 561/2006: a 14-hour cattle leg
exceeds the extended daily driving limit of 10 hours, so one driver cannot drive it within one
daily driving time. -/
theorem ruminant_leg_exceeds_daily_driving :
    EuLaw.Social.DrivingTime.extendedDailyDrivingLimit < legLimit .ruminants := by decide

/-- Annex I, Chapter V, points 1.2 and 1.4(a), and Art. 7 of Regulation 561/2006: even the basic
8-hour journey exceeds the 4.5-hour driving period, so the driver's 45-minute break falls within
it; the 9-hour leg for unweaned animals equals the 9-hour daily driving limit. -/
theorem driver_break_within_basic :
    EuLaw.Social.DrivingTime.drivingPeriodLimit < basicLimit ∧
    legLimit .unweaned = EuLaw.Social.DrivingTime.dailyDrivingLimit := by decide

/-! ## Non-vacuity -/

/-- Annex I, Chapters I, V and VI, Arts. 6(1) and 11: a witness of a lawful long journey: a
healthy two-year-old bullock, a type 2 transporter, a 14 + 1 + 14 hours stage. -/
theorem lawful_long_journey_witness :
    let a : Animal := { species := .bovine, born := ⟨2024, 10, 1⟩ }
    let dep : Date := ⟨2026, 12, 1⟩
    fitForTransport a dep 1500000 = true ∧ longJourneyAllowed a dep = true ∧
    authorisedFor (some .type2) 1500000 1740 = true ∧
    journeyLogRequired .bovine false .betweenMemberStates 1740 = true ∧
    (Stage.mk .ruminants true 840 60 840 0 true false true).compliant = true := by
  decide

end EuLaw.Agriculture.AnimalTransport
