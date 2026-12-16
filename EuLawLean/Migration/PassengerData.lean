import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2004/82/EC: obligation of carriers to communicate passenger data

Council Directive 2004/82/EC of 29 April 2004 on the obligation of carriers to communicate
passenger data, OJ L 261, 6.8.2004, p. 24, ELI <http://data.europa.eu/eli/dir/2004/82/oj>,
CELEX 32004L0082.

## Version used

The original text: the Directive has never been amended or consolidated. Art. 40 of
Regulation (EU) 2025/12 repeals it from the date of application of that Regulation (its
Art. 46, second paragraph), two years after the date on which the router starts operations as
determined by the Commission; that date is an input here.

## Checked figures and rules

* Art. 2(a): a carrier is a person whose occupation is to provide passenger transport by air.
* Art. 3(1): at the request of the border authorities, carriers transmit, by the end of
  check-in, data on the passengers they will carry to an authorised border crossing point
  through which they will enter the territory of a Member State.
* Art. 3(2): the nine items of data. Art. 3(3): transmission does not discharge the carrier's
  obligations under Art. 26 of the Schengen Convention, as supplemented by Directive 2001/51.
* Art. 4(1): sanctions on carriers which, as a result of fault, have not transmitted data or have
  transmitted incomplete or false data; either the maximum is at least EUR 5 000 or the minimum
  at least EUR 3 000, for each journey. Art. 4(2): other sanctions for very serious
  infringements.
* Art. 5: rights of defence and appeal.
* Art. 6(1): the authorities delete the data within 24 hours after transmission, after the
  passengers have entered, unless needed later for their statutory functions; carriers delete
  the data within 24 hours of the arrival of the means of transport.
* Art. 7(1): transposition by 5 September 2006; Art. 8: entry into force 30 days after
  publication (5 September 2004).

## Assumptions

* Amounts are whole euros, at their euro equivalent on the day of entry into force.
* Retention periods are counted in whole hours from the transmission or the arrival.
* Fault, dissuasiveness, very serious infringements and later needs of the authorities are
  Boolean inputs.

Not modelled: the objective (Art. 1), the other definitions (Art. 2(b) to (e)), the purpose of
the processing, the means of transmission, the temporary file and law enforcement use
(Art. 6(1), first, second and fifth subparagraphs), the information of passengers (Art. 6(2)),
references and communication of national law (Art. 7(1), second subparagraph, and (2)) and the
addressees (Art. 9).
-/

namespace EuLaw.Migration.PassengerData

open EuLaw.Time

/-! ## Dates (Arts. 7 and 8, and Regulation 2025/12) -/

/-- Publication in OJ L 261 of 6 August 2004. -/
def published : Date := ⟨2004, 8, 6⟩

/-- Art. 8: entry into force 30 days after publication (5 September 2004). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 30))

/-- Art. 7(1): the transposition deadline, 5 September 2006. -/
def transpositionDeadline : Date := ⟨2006, 9, 5⟩

/-- Art. 7(1): national measures adopted on `d` comply with the deadline. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Arts. 40 and 46 of Regulation (EU) 2025/12: the repeal takes effect two years after the
router starts operations on `routerStart`. -/
def repealDate (routerStart : Date) : Date := routerStart.addMonths 24

/-- The Directive is in force on `d`, given the date the router starts operations, if known. -/
def inForce (routerStart : Option Date) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) &&
    match routerStart with
    | some r => decide (d < repealDate r)
    | none => true

/-! ## Transmission (Arts. 2 and 3) -/

/-- Art. 2(a): the mode of passenger transport a person provides. -/
inductive Mode where
  /-- Transport by air. -/
  | air
  /-- Transport by sea. -/
  | sea
  /-- Transport by land. -/
  | land
  deriving DecidableEq, Repr

/-- Art. 2(a): only air transport operators are carriers. -/
def isCarrier : Mode → Bool
  | .air => true
  | _ => false

/-- Art. 3(1): a flight and the request of the border authorities. -/
structure Flight where
  /-- Art. 2(a): the operator's mode of transport. -/
  mode : Mode := .air
  /-- Art. 3(1): the passengers enter the territory of a Member State through an authorised
  border crossing point at arrival. -/
  entryAtBorderCrossingPoint : Bool
  /-- Art. 3(1): the border authorities requested the data. -/
  requested : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the carrier must transmit the passenger data, by the end of check-in. -/
def mustTransmit (f : Flight) : Bool :=
  isCarrier f.mode && f.entryAtBorderCrossingPoint && f.requested

/-- Art. 3(2): the items of data to transmit. -/
inductive DataItem where
  /-- The number and type of travel document used. -/
  | travelDocument
  /-- Nationality. -/
  | nationality
  /-- Full names. -/
  | fullNames
  /-- The date of birth. -/
  | dateOfBirth
  /-- The border crossing point of entry into the territory of the Member States. -/
  | borderCrossingPoint
  /-- The code of transport. -/
  | transportCode
  /-- The departure and arrival time of the transportation. -/
  | departureArrivalTime
  /-- The total number of passengers carried on that transport. -/
  | totalPassengers
  /-- The initial point of embarkation. -/
  | initialEmbarkation
  deriving DecidableEq, Repr

/-- Art. 3(2): every required item. -/
def required : List DataItem :=
  [.travelDocument, .nationality, .fullNames, .dateOfBirth, .borderCrossingPoint,
    .transportCode, .departureArrivalTime, .totalPassengers, .initialEmbarkation]

/-- Art. 3(2): nine items are required. -/
theorem nine_items : required.length = 9 := rfl

/-- Art. 3(2): a transmission containing `items` is complete. -/
def complete (items : List DataItem) : Bool := required.all (· ∈ items)

/-- Art. 3(3): after transmitting the data, the carrier still has its duties under Art. 26 of
the Schengen Convention and Directive 2001/51, whatever it transmitted. -/
def art26DutiesRemain (_transmitted : Bool) : Bool := true

/-! ## Sanctions and proceedings (Arts. 4 and 5) -/

/-- Art. 4(1): what the carrier did with a requested transmission. -/
inductive Outcome where
  /-- Complete and correct data transmitted. -/
  | correct
  /-- No data transmitted. -/
  | notTransmitted
  /-- Incomplete data transmitted. -/
  | incomplete
  /-- False data transmitted. -/
  | falseData
  deriving DecidableEq, Repr

/-- Art. 4(1): the carrier must be sanctioned for the journey. -/
def sanctionable (fault : Bool) : Outcome → Bool
  | .correct => false
  | _ => fault

/-- Art. 4(1): no sanction without fault. -/
theorem no_sanction_without_fault (o : Outcome) : sanctionable false o = false := by
  cases o <;> rfl

/-- Art. 4(1): a national scheme of sanctions per journey, in whole euros. -/
structure SanctionScheme where
  /-- Art. 4(1)(a): the maximum sanction for each journey, if the scheme sets one. -/
  maxPerJourney : Option Nat := none
  /-- Art. 4(1)(b): the minimum sanction for each journey, if the scheme sets one. -/
  minPerJourney : Option Nat := none
  /-- Art. 4(1): the sanctions are dissuasive, effective and proportionate. -/
  dissuasive : Bool := true
  deriving DecidableEq, Repr

/-- Whether an optional figure reaches a floor. -/
def reaches (x : Option Nat) (floor : Nat) : Bool :=
  match x with
  | some v => decide (floor ≤ v)
  | none => false

/-- Art. 4(1)(a) or (b): a maximum of at least EUR 5 000 or a minimum of at least EUR 3 000. -/
def SanctionScheme.compliant (s : SanctionScheme) : Bool :=
  s.dissuasive && (reaches s.maxPerJourney 5000 || reaches s.minPerJourney 3000)

/-- Art. 4(1): unlike Directive 2001/51, there is no lump sum alternative, so a scheme with only
a minimum of EUR 2 000 fails. -/
theorem low_minimum_fails : ({ minPerJourney := some 2000 } : SanctionScheme).compliant = false :=
  by decide

/-- Art. 4(2): immobilisation, seizure, confiscation or licence measures are allowed for very
serious infringements. -/
def otherSanctionsAllowed (verySerious : Bool) : Bool := verySerious

/-- Art. 5: penalty proceedings respect the carrier's rights of defence and appeal. -/
def proceedingsCompliant (defence appeal : Bool) : Bool := defence && appeal

/-! ## Deletion (Art. 6(1)) -/

/-- Art. 6(1), third subparagraph: the authorities may still hold the data `hours` after the
transmission. -/
def authorityMayHold (passengersEntered neededLater : Bool) (hours : Nat) : Bool :=
  !passengersEntered || neededLater || decide (hours ≤ 24)

/-- Art. 6(1), fourth subparagraph: the carrier may still hold the data `hours` after the
arrival of the means of transport. -/
def carrierMayHold (hours : Nat) : Bool := decide (hours ≤ 24)

/-- Art. 6(1): after 24 hours, the authorities hold the data only for a later statutory need. -/
theorem authority_deletes_after_a_day (h : Nat) (hh : 24 < h) :
    authorityMayHold true false h = false := by
  simp [authorityMayHold]
  omega

end EuLaw.Migration.PassengerData
