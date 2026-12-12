import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EC) No 1072/2009: access to the international road haulage market

Source: Regulation (EC) No 1072/2009 of the European Parliament and of the Council of
21 October 2009 on common rules for access to the international road haulage market (recast),
OJ L 300, 14.11.2009, p. 72, ELI <http://data.europa.eu/eli/reg/2009/1072/oj>, CELEX 32009R1072.

Version used: the consolidated version 02009R1072-20220221 (CELLAR, English text), which includes
Commission Regulation (EU) No 612/2012 (Annexes II and III), Council Regulation (EU) No 517/2013
(accession of Croatia) and Regulation (EU) 2020/1055 (Mobility Package: cabotage cooling-off,
evidence, enforcement, light commercial vehicles). CELLAR records no amending act after
Regulation 2020/1055, so this version is the text in force on 11 December 2026.

Case law: in its judgment of 4 October 2024 (Grand Chamber), Cases C-541/20 to C-555/20,
*Lithuania and Others v Parliament and Council*, the Court of Justice annulled only point 3 of
Art. 1 of Regulation 2020/1055, in so far as it inserted Art. 5(1)(b) into Regulation
(EC) No 1071/2009 (return of the vehicle to the operational centre), and dismissed the remainder
of the actions (operative part, points 2, 5, 7, 9, 11, 12 and 14, read on CELLAR). The actions in
Cases C-542/20, C-545/20, C-547/20, C-552/20 and C-554/20 sought annulment of point 4(a) of
Art. 2 of Regulation 2020/1055, which inserted the cooling-off period of Art. 8(2a) of this
Regulation; they were dismissed on that point, so Art. 8(2a) stands as modelled below.

## Checked figures and rules

* Art. 1(1), (4): international carriage for hire or reward; cabotage under Chapter III.
* Art. 1(2): carriage to or from a third country: the Regulation applies to the transit part;
  the part in the Member State of loading or unloading only once a Union agreement exists.
* Art. 1(5): no Community licence and no carriage authorisation for mail as a universal service,
  damaged or broken-down vehicles, vehicles of at most 3.5 t until 20 May 2022 and of at most
  2.5 t from 21 May 2022, own-account carriage meeting the five conditions of point (d) (with the
  replacement-vehicle proviso for point (d)(iv)), and medical emergency relief.
* Art. 2(2): the four kinds of international carriage; Art. 2(6): cabotage is national carriage.
* Arts. 3, 4(1), 4(2), 4(3), 4(4) second subparagraph: Community licence, renewable periods of up
  to 10 years, one certified true copy per vehicle, the remark "≤ 3,5 t".
* Art. 5(1), (2), (7): driver attestation for drivers who are neither nationals of a Member State
  nor long-term residents (Directive 2003/109/EC), valid for at most 5 years.
* Art. 6(2): yearly checks of at least 20 % of the valid driver attestations.
* Art. 7: refusal and withdrawal grounds.
* Art. 8(1): entitlement to cabotage. Art. 8(2): up to three cabotage operations with the same
  vehicle, the last unloading within 7 days from the last unloading of the incoming international
  carriage; in another Member State, one operation per Member State within 3 days of the unladen
  entry, still within the 7 days. Art. 8(2a): no cabotage with the same vehicle in the same Member
  State within four days following the end of its cabotage operation there.
* Art. 8(3): evidence of the incoming carriage and of each cabotage operation, the seven details
  (a) to (g), and the operations in the four days preceding the international carriage.
  Art. 8(4a): evidence presented or transmitted during the roadside check, electronically or not.
* Art. 8(5), (6): cabotage by hauliers carrying out the exempt carriage of Art. 1(5)(a) to (ca)
  under the conditions of Chapter III; unrestricted cabotage for Art. 1(5)(d) and (e).
* Art. 9(1): host Member State law for five matters; weights and dimensions capped by the host
  limits for national traffic and the technical characteristics.
* Art. 10: safeguard decision within one month, measures of at most 6 months renewable once,
  referral to the Council within 30 days and Council decision within 30 days of the first
  referral. Art. 10(7): combined transport legs, with a period of at least 7 days and a cooling-off
  period of at most 4 days, and a review at least every five years.
* Art. 10a(3): concerted roadside checks at least twice a year, by two or more Member States.
* Arts. 12(3) and 13(1): communication within 6 weeks of the final decision.
* Art. 14: register entries on withdrawals kept for 2 years.
* Art. 14b: delegation from 20 August 2020 for an indeterminate period; objection period of two
  months, extendable by two months.
* Art. 17: reporting dates (21 August 2022, 21 August 2023, 21 August 2024).
* Art. 19: entry into force on the 20th day following publication (4 December 2009); application
  from 4 December 2011, Arts. 8 and 9 from 14 May 2010.

Not modelled: security features and the models of Annexes I to III, the content of the national
electronic register (Art. 4(5)), mutual assistance (Art. 11), the content of penalties
(Arts. 12(1), (2), (4) to (6), 13(2), 14a, 16), national enforcement strategies (Art. 10a(1),
(2)), the bilateral agreements of Art. 1(3), the repeals and correlation table (Art. 18,
Annex IV), the rules in force before 21 February 2022.

## Units

Dates are `EuLaw.Time.Date`. Masses are in kilograms. For Art. 8 see the Commission's
[cabotage Q&A, questions 8 to 11 and 16](https://transport.ec.europa.eu/transport-modes/road/mobility-package-i/market-rules/rules-cabotage-applicable-21-february-2022_en).
The Q&A gives interpretive guidance.

## Assumptions

1. Art. 8(2) and (2a). The 7, 3 and 4 days start the day after the event. Apply the
   working-day endpoint and the minimum of two working days in Regulation 1182/71,
   Art. 3(1), (3) to (5). Under its Art. 2(1) we use the calendar of the place where
   the action is due. For a cabotage unloading in a different State, we read this as
   that State for both unloading limits. Q11 expressly illustrates the three-day case.
   The retrospective evidence test in Art. 8(3) counts the four preceding calendar
   days (Q16), without a forward rollover (Q11).
2. Art. 8(2), second subparagraph: an operation "in any Member State" other than the host Member
   State of the incoming carriage needs an unladen entry on or after the last unloading of that
   carriage, loading on or after that entry, unloading within 3 days of the entry, and no other
   operation of the same series in that Member State.
3. Art. 8(2a). The restriction follows the last unloading before leaving that State.
   Supply earlier series via `PriorCabotage`. Within one series, operations are in
   travel order and a change of State establishes a departure (Q10). A trip out and
   back with no recorded operation abroad cannot be inferred from this data. Adjacent
   operations in the same State are assumed to take place without an intervening exit.
4. Arts. 3 and 8(1) speak of drivers who are "nationals of a third country"; Art. 5(1) and (2)
   issue attestations only for drivers who are neither nationals of a Member State nor long-term
   residents. A long-term resident therefore needs no attestation.
5. Art. 1(5)(c) and (ca): the threshold is applied to the permissible laden mass given as input
   (that of the vehicle or, for a combination, of the combination).
6. Art. 4(2): the length of the licence period is a whole number of years, at least one.
7. Art. 10(7): a national combined-transport rule keeps the limit of three operations and the
   3-day rule and may only lengthen the 7-day period and shorten the 4-day period.
8. Art. 14: two years are 24 months (`Date.addMonths`).
-/

namespace EuLaw.Transport.RoadHaulage

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEnd periodEndDate lastDay_le_periodEnd)
open EuLaw.Institutions (MemberState)

/-! ## Art. 1: scope and exemptions -/

/-- Art. 1(5)(c) and (ca): first day on which the 2.5 t threshold applies (21 May 2022). -/
def lightVehicleSwitch : Date := ⟨2022, 5, 21⟩

/-- Art. 1(5)(c) and (ca): mass threshold in kilograms on day `d`: 3 500 kg until 20 May 2022,
    2 500 kg from 21 May 2022. -/
def lightVehicleThresholdKg (d : Date) : Nat :=
  if d.toDays < lightVehicleSwitch.toDays then 3500 else 2500

/-- Art. 1(5)(d): the conditions of own-account carriage. -/
structure OwnAccount where
  /-- (d)(i): goods owned, sold, bought, hired, produced, extracted, processed or repaired. -/
  goodsOfUndertaking : Bool
  /-- (d)(ii): carried to or from the undertaking, or moved for its own requirements. -/
  forOwnRequirements : Bool
  /-- (d)(iii): driven by personnel employed by or put at the disposal of the undertaking. -/
  ownPersonnel : Bool
  /-- (d)(iv): vehicles owned, bought on deferred terms or hired under Directive 2006/1/EC. -/
  vehicleOwnedOrHired : Bool
  /-- (d)(v): the carriage is no more than ancillary to the overall activities. -/
  ancillary : Bool
  /-- Art. 1(5), second subparagraph: replacement vehicle during a short breakdown. -/
  replacementDuringBreakdown : Bool

/-- Art. 1(5)(d): own-account carriage qualifies; point (d)(iv) does not apply to a replacement
    vehicle during a short breakdown. -/
def OwnAccount.qualifies (o : OwnAccount) : Bool :=
  o.goodsOfUndertaking && o.forOwnRequirements && o.ownPersonnel &&
    (o.vehicleOwnedOrHired || o.replacementDuringBreakdown) && o.ancillary

/-- Arts. 1(1) and 1(5): the purpose of a carriage. -/
inductive Purpose where
  /-- Art. 1(1): carriage for hire or reward. -/
  | hireOrReward
  /-- Art. 1(5)(a): carriage of mail as a universal service. -/
  | mail
  /-- Art. 1(5)(b): carriage of vehicles which have suffered damage or breakdown. -/
  | damagedVehicles
  /-- Art. 1(5)(d): own-account carriage. -/
  | ownAccount (o : OwnAccount)
  /-- Art. 1(5)(e): medical products and equipment for emergency relief. -/
  | medicalEmergency

/-- Art. 1(5)(a), (b), (d), (e): exemption by purpose. -/
def Purpose.exempt : Purpose → Bool
  | .hireOrReward => false
  | .mail => true
  | .damagedVehicles => true
  | .ownAccount o => o.qualifies
  | .medicalEmergency => true

/-- Art. 8(6): cabotage within the framework of Art. 1(5)(d) and (e) is unrestricted. -/
def Purpose.unrestrictedCabotage : Purpose → Bool
  | .ownAccount o => o.qualifies
  | .medicalEmergency => true
  | _ => false

/-- Art. 1(5): a carriage, by purpose and permissible laden mass of the vehicle. -/
structure Carriage where
  /-- Purpose of the carriage. -/
  purpose : Purpose
  /-- Permissible laden mass in kilograms (Art. 1(5)(c), (ca)). -/
  massKg : Nat

/-- Art. 1(5): the carriage (and the unladen journeys made in conjunction with it) needs no
    Community licence and is exempt from any carriage authorisation on day `d`. -/
def exempt (c : Carriage) (d : Date) : Bool :=
  decide (c.massKg ≤ lightVehicleThresholdKg d) || c.purpose.exempt

/-- Art. 1(2): the part of a journey between a Member State and a third country. -/
inductive Segment where
  /-- Territory of a Member State crossed in transit. -/
  | transit
  /-- Territory of the Member State of loading or unloading. -/
  | loadingOrUnloading

/-- Art. 1(2): the Regulation applies to the transit part, and to the part in the Member State
    of loading or unloading only once the Union agreement with the third country is concluded. -/
def appliesToSegment (s : Segment) (agreementConcluded : Bool) : Bool :=
  match s with
  | .transit => true
  | .loadingOrUnloading => agreementConcluded

/-! ## Art. 2: definitions -/

/-- Art. 2(2): a place of departure or arrival. -/
inductive Place where
  /-- A place in a Member State. -/
  | member (s : MemberState)
  /-- A place in a third country (identified by a number). -/
  | third (c : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(2): a journey of a vehicle. -/
structure Journey where
  /-- Point of departure. -/
  departure : Place
  /-- Point of arrival. -/
  arrival : Place
  /-- Laden or unladen. -/
  laden : Bool
  /-- Transit through the territory of a Member State (point (c)). -/
  transitThroughMemberState : Bool
  /-- For an unladen journey: made in conjunction with carriage under points (a) to (c). -/
  inConjunction : Bool

/-- Art. 2(2): international carriage, points (a) to (d). -/
def Journey.isInternational (j : Journey) : Bool :=
  if j.laden then
    match j.departure, j.arrival with
    | .member a, .member b => a != b
    | .member _, .third _ => true
    | .third _, .member _ => true
    | .third _, .third _ => j.transitThroughMemberState
  else j.inConjunction

/-- Art. 2(6): a laden journey with departure and arrival in the same Member State is national
    carriage, hence cabotage when carried out in a host Member State. -/
def Journey.isNational (j : Journey) : Bool :=
  j.laden &&
    match j.departure, j.arrival with
    | .member a, .member b => a == b
    | _, _ => false

/-! ## Arts. 3 to 7: Community licence and driver attestation -/

/-- Art. 5(1), (2): a driver. -/
structure Driver where
  /-- National of a Member State. -/
  memberStateNational : Bool
  /-- Long-term resident within the meaning of Directive 2003/109/EC. -/
  longTermResident : Bool

/-- Arts. 3, 5(1) and 5(2): a driver attestation is required for a driver who is neither a
    national of a Member State nor a long-term resident (Assumption 4). -/
def Driver.needsAttestation (d : Driver) : Bool :=
  !d.memberStateNational && !d.longTermResident

/-- Arts. 3 and 8(1): the documents carried for an operation. -/
structure Documents where
  /-- Certified true copy of a valid Community licence (Art. 4(6)). -/
  communityLicence : Bool
  /-- Driver attestation (Art. 5(6)). -/
  driverAttestation : Bool

/-- Art. 3: international carriage requires a Community licence and, for a driver who needs one,
    a driver attestation. -/
def mayCarryInternational (doc : Documents) (d : Driver) : Bool :=
  doc.communityLicence && (!d.needsAttestation || doc.driverAttestation)

/-- Art. 4(1): conditions for the issue of a Community licence. -/
structure LicenceApplicant where
  /-- (a): established in the issuing Member State. -/
  established : Bool
  /-- (b): entitled there to carry out international carriage of goods by road
      (Regulation 1071/2009). -/
  entitled : Bool
  /-- Art. 7(2)(b): incorrect information supplied. -/
  incorrectInformation : Bool

/-- Art. 4(1) and 7(1): the Community licence is issued (or renewed) if both conditions hold. -/
def licenceIssued (a : LicenceApplicant) : Bool := a.established && a.entitled

/-- Art. 7(2): the Community licence is withdrawn if the conditions are no longer satisfied or
    incorrect information was supplied. -/
def licenceWithdrawn (a : LicenceApplicant) : Bool :=
  !licenceIssued a || a.incorrectInformation

/-- Art. 4(2): maximum length in years of a period of validity of the Community licence. -/
def maxLicenceYears : Nat := 10

/-- Art. 4(2): a period of validity is acceptable if it is between one and ten years
    (Assumption 6). -/
def licencePeriodOk (years : Nat) : Bool := 1 ≤ years && years ≤ maxLicenceYears

/-- Art. 4(2): the last day of a licence issued on `issue` for `years` years. -/
def licenceExpiry (issue : Date) (years : Nat) : Date := issue.addMonths (12 * years)

/-- Art. 4(3): one certified true copy per vehicle at the disposal of the holder. -/
def certifiedCopies (vehiclesAtDisposal : Nat) : Nat := vehiclesAtDisposal

/-- Art. 4(4), second subparagraph: the remark "≤ 3,5 t" is written where the vehicle does not
    exceed 3.5 t and the lower financial requirements of Art. 7(1) of Regulation 1071/2009
    apply. -/
def lightRemark (massKg : Nat) (lowerFinancialRequirements : Bool) : Bool :=
  decide (massKg ≤ 3500) && lowerFinancialRequirements

/-- Art. 5(7): maximum validity of a driver attestation, in years. -/
def maxAttestationYears : Nat := 5

/-- Art. 5(7): the issuing Member State's period is acceptable if it is at most five years. -/
def attestationPeriodOk (years : Nat) : Bool := 1 ≤ years && years ≤ maxAttestationYears

/-- Art. 5(1): a driver attestation is issued to a licence holder who lawfully employs or uses
    the driver, for a driver who needs one. -/
def attestationIssued (licenceHolder lawfullyEmployedOrUsed : Bool) (d : Driver) : Bool :=
  licenceHolder && lawfullyEmployedOrUsed && d.needsAttestation

/-- Art. 6(2): the yearly checks cover at least 20 % of the valid driver attestations. -/
def attestationChecksSufficient (checked valid : Nat) : Bool := valid * 20 ≤ checked * 100

/-! ## Art. 8: cabotage -/

/-- Art. 8(2), (2a) and 10(7): the numerical limits on cabotage. -/
structure Limits where
  /-- Art. 8(2): maximum number of cabotage operations. -/
  maxOperations : Nat
  /-- Art. 8(2): days from the last unloading of the incoming international carriage. -/
  periodDays : Nat
  /-- Art. 8(2), second subparagraph: days from the unladen entry into another Member State. -/
  perStateDays : Nat
  /-- Art. 8(2a): cooling-off days. -/
  coolingOffDays : Nat

/-- Art. 8(2) and (2a): three operations, 7 days, 3 days, 4 days. -/
def standard : Limits := ⟨3, 7, 3, 4⟩

/-- Art. 10(7): a national rule for initial or final road legs of combined transport may
    lengthen the 7-day period and shorten the 4-day period (Assumption 7). -/
def Limits.validCombinedTransport (l : Limits) : Bool :=
  l.maxOperations == 3 && l.perStateDays == 3 && decide (7 ≤ l.periodDays) &&
    decide (l.coolingOffDays ≤ 4)

/-- Art. 8(2): one cabotage operation with the same vehicle. -/
structure CabotageOp where
  /-- Member State in which the operation is carried out. -/
  state : MemberState
  /-- Day of taking over (loading) of the goods. -/
  loading : Date
  /-- Day of delivery (unloading). -/
  unloading : Date
  /-- Art. 8(2), second subparagraph: day of the unladen entry into that Member State, for an
      operation outside the host Member State of the incoming carriage. -/
  unladenEntry : Option Date

/-- Art. 8(2): a series of cabotage operations following one incoming international carriage. -/
structure Episode where
  /-- Host Member State of the incoming international carriage. -/
  host : MemberState
  /-- Day of the last unloading in the host Member State of the incoming carriage. -/
  incomingUnloading : Date
  /-- The cabotage operations, with the same vehicle. -/
  ops : List CabotageOp

/-- Art. 8(2a): the end of an earlier cabotage operation of the same vehicle. -/
structure PriorCabotage where
  /-- Member State of that operation. -/
  state : MemberState
  /-- Day of its last unloading. -/
  endDate : Date

/-- Art. 8(2) and (2a), Regulation 1182/71 Art. 2(1). Public holidays in each State.
    The default empty calendar still observes Saturdays and Sundays. -/
abbrev Holidays := MemberState → List Date

/-- Art. 8(2), first subparagraph. Last day for unloading in the State whose
    holidays are supplied. The trigger remains the last incoming unloading. -/
def cabotageDeadline (lim : Limits) (e : Episode) (hol : List Date := []) : Nat :=
  periodEnd hol e.incomingUnloading (.days lim.periodDays)

/-- Art. 8(2), first subparagraph. Check the deadline where this unloading takes place. -/
def opWithinPeriod (lim : Limits) (e : Episode) (op : CabotageOp)
    (holidays : Holidays := fun _ => []) : Bool :=
  decide (e.incomingUnloading.toDays ≤ op.loading.toDays) &&
    decide (op.loading.toDays ≤ op.unloading.toDays) &&
    decide (op.unloading.toDays ≤ cabotageDeadline lim e (holidays op.state))

/-- Art. 8(2), second subparagraph. The period after unladen entry and the
    overall period apply cumulatively. -/
def opEntryRule (lim : Limits) (e : Episode) (op : CabotageOp)
    (holidays : Holidays := fun _ => []) : Bool :=
  if op.state = e.host then true
  else
    match op.unladenEntry with
    | none => false
    | some en =>
      decide (e.incomingUnloading.toDays ≤ en.toDays) &&
        decide (en.toDays ≤ op.loading.toDays) &&
        decide (op.unloading.toDays ≤ periodEnd (holidays op.state) en (.days lim.perStateDays)) &&
        e.ops.countP (fun o => decide (o.state = op.state)) == 1

/-- Art. 8(2a). Last restricted day in the State of the previous operation.
    A national limit of zero under Art. 10(7) disables the wait in respectsCoolingOff. -/
def coolingOffLastDay (lim : Limits) (p : PriorCabotage)
    (holidays : Holidays := fun _ => []) : Nat :=
  periodEnd (holidays p.state) p.endDate (.days lim.coolingOffDays)

/-- Art. 8(2a). Loading may resume after the end of the adjusted last day.
    A national rule with zero waiting days imposes no cooling-off restriction. -/
def respectsCoolingOff (lim : Limits) (prior : List PriorCabotage) (op : CabotageOp)
    (holidays : Holidays := fun _ => []) : Bool :=
  prior.all fun p =>
    decide (p.state ≠ op.state) || lim.coolingOffDays == 0 ||
      decide (coolingOffLastDay lim p holidays < op.loading.toDays)

/-- Art. 8(2a), Commission Q10. A change of State shows an exit even within one series.
    Pair the last unloading before each such exit with later operations back in that State.
    Consecutive operations without an intervening exit remain possible. -/
def returnsAfterExit : List CabotageOp → List (PriorCabotage × CabotageOp)
  | [] => []
  | a :: rest =>
    let returns := match rest with
      | [] => []
      | b :: later =>
        if a.state = b.state then []
        else (later.filter (fun op => op.state == a.state)).map
          (fun op => (⟨a.state, a.unloading⟩, op))
    returns ++ returnsAfterExit rest

/-- Art. 8(2) and (2a). Supply operations of this vehicle in chronological order.
    For an exit not visible as a change of State see Assumption 3. -/
def lawful (lim : Limits) (prior : List PriorCabotage) (e : Episode)
    (holidays : Holidays := fun _ => []) : Bool :=
  decide (e.ops.length ≤ lim.maxOperations) &&
    e.ops.all (fun op => opWithinPeriod lim e op holidays) &&
    e.ops.all (fun op => opEntryRule lim e op holidays) &&
    (e.ops.all (fun op => respectsCoolingOff lim prior op holidays) &&
      (returnsAfterExit e.ops).all (fun r => respectsCoolingOff lim [r.1] r.2 holidays))

/-- Art. 8(2a): the ends of the operations of a series, for the cooling-off check of the next
    series. -/
def Episode.priors (e : Episode) : List PriorCabotage :=
  e.ops.map fun op => ⟨op.state, op.unloading⟩

/-- Art. 8(1), (5), (6): the haulier's credentials. -/
structure Credentials where
  /-- Art. 8(1): holder of a Community licence. -/
  communityLicence : Bool
  /-- Art. 8(1): the driver holds a driver attestation if he needs one. -/
  driverAttestationIfNeeded : Bool
  /-- Art. 8(5): entitled in the Member State of establishment to carry out the carriage of
      Art. 1(5)(a) to (ca). -/
  entitledAtHome : Bool

/-- Art. 8(1), (5), (6): the cabotage operations may be carried out. -/
def cabotagePermitted (c : Carriage) (d : Date) (cr : Credentials) (lim : Limits)
    (prior : List PriorCabotage) (e : Episode) (holidays : Holidays := fun _ => []) : Bool :=
  if c.purpose.unrestrictedCabotage then true
  else if exempt c d then cr.entitledAtHome && lawful lim prior e holidays
  else cr.communityLicence && cr.driverAttestationIfNeeded && lawful lim prior e holidays

/-- Art. 8(3)(a) to (g): the details of the evidence for one operation. -/
structure Evidence where
  /-- (a) Name, address and signature of the sender. -/
  sender : Bool
  /-- (b) Name, address and signature of the haulier. -/
  haulier : Bool
  /-- (c) Consignee, signature and date of delivery. -/
  consignee : Bool
  /-- (d) Place and date of taking over and place designated for delivery. -/
  places : Bool
  /-- (e) Description of the goods and packing. -/
  goods : Bool
  /-- (f) Gross mass or quantity. -/
  mass : Bool
  /-- (g) Number plates of the motor vehicle and trailer. -/
  numberPlates : Bool

/-- Art. 8(3): the evidence for one operation contains every detail. -/
def Evidence.complete (v : Evidence) : Bool :=
  v.sender && v.haulier && v.consignee && v.places && v.goods && v.mass && v.numberPlates

/-- Art. 8(3), first subparagraph, second sentence: a presence in the host Member State on day
    `d` falls within the four days preceding the international carriage starting on `start`. -/
def inPrecedingFourDays (start d : Date) : Bool :=
  decide (d.toDays < start.toDays) && decide (start.toDays ≤ d.toDays + 4)

/-- Art. 8(3) and (4a): the cabotage is deemed to comply only if complete evidence of the
    incoming carriage, of each cabotage operation and, where required, of the operations in the
    preceding four days, is presented during the roadside check (in any form). -/
def evidenceSufficient (incoming : Evidence) (ops preceding : List Evidence)
    (presentedDuringCheck : Bool) : Bool :=
  presentedDuringCheck && incoming.complete && ops.all Evidence.complete &&
    preceding.all Evidence.complete

/-! ## Art. 9: rules applicable to cabotage -/

/-- Art. 9(1)(a) to (e): matters governed by the law of the host Member State. -/
inductive HostMatter where
  /-- (a) Conditions governing the transport contract. -/
  | transportContract
  /-- (b) Weights and dimensions. -/
  | weightsAndDimensions
  /-- (c) Dangerous goods, perishable foodstuffs, live animals. -/
  | specialGoods
  /-- (d) Driving time and rest periods. -/
  | drivingTimeAndRest
  /-- (e) VAT on transport services. -/
  | vat
  deriving DecidableEq, Repr

/-- Art. 9(1): the list of matters governed by host Member State law. -/
def hostMatters : List HostMatter :=
  [.transportContract, .weightsAndDimensions, .specialGoods, .drivingTimeAndRest, .vat]

/-- Art. 9(1), second subparagraph: the permitted weight or dimension in cabotage: never above the
    host limit for national traffic nor the technical characteristics (Directive 96/53/EC,
    Art. 6(1)); the limit of the Member State of establishment is irrelevant. -/
def cabotageLimit (hostNational technical : Nat) : Nat := min hostNational technical

/-! ## Art. 10: safeguard procedure -/

/-- Art. 10(3): the Commission decides within one month of receipt of the request. -/
def commissionDecisionDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 1)

/-- Art. 10(3): measures last at most 6 months, renewable once within the same limits. -/
def safeguardDurationOk (months renewals : Nat) : Bool := months ≤ 6 && renewals ≤ 1

/-- Art. 10(5): a Member State may refer the decision to the Council within 30 days of its
    notification. -/
def councilReferralDeadline (hol : List Date) (notification : Date) : Date :=
  periodEndDate hol notification (.days 30)

/-- Art. 10(5): the Council may decide within 30 days of the (first) referral. -/
def councilDecisionDeadline (hol : List Date) (firstReferral : Date) : Date :=
  periodEndDate hol firstReferral (.days 30)

/-- Art. 10(5): the Commission decision becomes final unless the Council takes a different
    decision within the period. -/
def commissionDecisionFinal (councilDecidedInTime : Bool) : Bool := !councilDecidedInTime

/-- Art. 10(7): a Member State using the combined transport derogation reviews its measures at
    least every five years. -/
def combinedTransportReviewOk (yearsSinceLastReview : Nat) : Bool := yearsSinceLastReview ≤ 5

/-! ## Arts. 10a, 12 to 14, 14b, 17 and 19: checks, penalties, registers, dates -/

/-- Art. 10a(3): concerted roadside checks at least twice a year, by two or more Member States. -/
def concertedChecksOk (perYear statesInvolved : Nat) : Bool := 2 ≤ perYear && 2 ≤ statesInvolved

/-- Arts. 12(3) and 13(1): communication at the latest within 6 weeks of the final decision. -/
def communicationDeadline (hol : List Date) (finalDecision : Date) : Date :=
  periodEndDate hol finalDecision (.weeks 6)

/-- Art. 14: kind of withdrawal of a Community licence. -/
inductive Withdrawal where
  /-- Temporary withdrawal, ending on the given day. -/
  | temporary (expiry : Date)
  /-- Permanent withdrawal. -/
  | permanent
  deriving DecidableEq, Repr

/-- Art. 14: the register entry remains for 2 years from the expiry of the temporary withdrawal or
    from the date of a permanent withdrawal (Assumption 8). -/
def registerRetentionEnd (withdrawnOn : Date) : Withdrawal → Date
  | .temporary expiry => expiry.addMonths 24
  | .permanent => withdrawnOn.addMonths 24

/-- Art. 14b(2): start of the delegation of power (indeterminate period). -/
def delegationStart : Date := ⟨2020, 8, 20⟩

/-- Art. 14b(6): end of the objection period: two months from notification, four if extended. -/
def objectionPeriodEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

/-- Art. 17(3): national enforcement strategies forwarded by 21 August 2022. -/
def enforcementStrategyDue : Date := ⟨2022, 8, 21⟩

/-- Art. 17(5): evaluation of the Art. 8 amendments by 21 August 2023. -/
def evaluationDue : Date := ⟨2023, 8, 21⟩

/-- Art. 17(4): report on the Union road transport market by 21 August 2024. -/
def marketReportDue : Date := ⟨2024, 8, 21⟩

/-- Art. 19: publication in the Official Journal (OJ L 300, 14.11.2009). -/
def publication : Date := ⟨2009, 11, 14⟩

/-- Art. 19: entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 19: general date of application. -/
def applicationDate : Date := ⟨2011, 12, 4⟩

/-- Art. 19: date of application of Arts. 8 and 9. -/
def cabotageApplicationDate : Date := ⟨2010, 5, 14⟩

/-- Art. 19: whether an article applies on day `d` (`cabotageArticle` for Arts. 8 and 9). -/
def applies (cabotageArticle : Bool) (d : Date) : Bool :=
  if cabotageArticle then decide (cabotageApplicationDate ≤ d) else decide (applicationDate ≤ d)

/-! ## Theorems -/

/-- Art. 1(5)(c), (ca): the light-vehicle threshold never rises over time. -/
theorem lightVehicleThreshold_antitone {a b : Date} (h : a.toDays ≤ b.toDays) :
    lightVehicleThresholdKg b ≤ lightVehicleThresholdKg a := by
  unfold lightVehicleThresholdKg
  by_cases hb : b.toDays < lightVehicleSwitch.toDays
  · have ha : a.toDays < lightVehicleSwitch.toDays := by omega
    simp [ha, hb]
  · by_cases ha : a.toDays < lightVehicleSwitch.toDays <;> simp [ha, hb]

/-- Art. 1(5)(ca): a vehicle of at most 2.5 t is exempt on every day. -/
theorem exempt_of_le_2500 (c : Carriage) (d : Date) (h : c.massKg ≤ 2500) :
    exempt c d = true := by
  unfold exempt lightVehicleThresholdKg
  by_cases hd : d.toDays < lightVehicleSwitch.toDays
  · simp [hd]; omega
  · simp [hd, h]

/-- Art. 1(5)(c), (ca): counterexample to "the exemption depends only on the vehicle": a 3 t van
    for hire or reward is exempt on 20 May 2022 but not on 21 May 2022. -/
theorem threeTonneVan_switch :
    exempt ⟨.hireOrReward, 3000⟩ ⟨2022, 5, 20⟩ = true ∧
      exempt ⟨.hireOrReward, 3000⟩ ⟨2022, 5, 21⟩ = false := by decide

/-- Art. 2(2)(a): a laden journey between two different Member States is international. -/
theorem international_between_states (a b : MemberState) (hab : a ≠ b) (t c : Bool) :
    Journey.isInternational ⟨.member a, .member b, true, t, c⟩ = true := by
  simp [Journey.isInternational, hab]

/-- Art. 2(2) and (6): a laden national journey is never international carriage. -/
theorem national_not_international (j : Journey) (h : j.isNational = true) :
    j.isInternational = false := by
  unfold Journey.isNational at h
  unfold Journey.isInternational
  cases hl : j.laden <;> simp [hl] at h ⊢
  revert h
  cases j.departure <;> cases j.arrival <;> simp

/-- Arts. 4(2) and 5(7): the attestation period cap is shorter than the licence period cap. -/
theorem attestation_shorter_than_licence : maxAttestationYears < maxLicenceYears := by decide

/-- Art. 8(2): a lawful series has at most three cabotage operations. -/
theorem lawful_ops_le_three {prior : List PriorCabotage} {e : Episode} {holidays : Holidays}
    (h : lawful standard prior e holidays = true) : e.ops.length ≤ 3 := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1

/-- Art. 8(2): every unloading is within the adjusted seven-day period for
    the State in which that operation takes place. -/
theorem lawful_unloading_within_seven {prior : List PriorCabotage} {e : Episode} {holidays : Holidays}
    (h : lawful standard prior e holidays = true) (op : CabotageOp) (hop : op ∈ e.ops) :
    op.unloading.toDays ≤ periodEnd (holidays op.state) e.incomingUnloading (.days 7) := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  have := h.1.1.2 op hop
  simp only [opWithinPeriod, cabotageDeadline, standard, Bool.and_eq_true,
    decide_eq_true_eq] at this
  exact of_decide_eq_true this.2

/-- Art. 8(2), second subparagraph: in a lawful series, an operation outside the host Member
    State is the only one of the series in its Member State. -/
theorem lawful_one_per_other_state {prior : List PriorCabotage} {e : Episode} {holidays : Holidays}
    (h : lawful standard prior e holidays = true) (op : CabotageOp) (hop : op ∈ e.ops)
    (hs : op.state ≠ e.host) :
    e.ops.countP (fun o => decide (o.state = op.state)) = 1 := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  have := h.1.2 op hop
  unfold opEntryRule at this
  simp only [hs, ite_false] at this
  cases hu : op.unladenEntry with
  | none => simp [hu] at this
  | some en =>
    simp only [hu, Bool.and_eq_true, beq_iff_eq] at this
    exact this.2

/-- Art. 8(2a). A new loading following an earlier series must be strictly after
    the adjusted fourth day, even when the calendar pushes it into the next week. -/
theorem lawful_after_adjusted_wait {prior : List PriorCabotage} {e : Episode} {holidays : Holidays}
    (h : lawful standard prior e holidays = true) (p : PriorCabotage) (hp : p ∈ prior)
    (op : CabotageOp) (hop : op ∈ e.ops) (hs : p.state = op.state) :
    periodEnd (holidays p.state) p.endDate (.days 4) < op.loading.toDays := by
  simp only [lawful, Bool.and_eq_true, List.all_eq_true] at h
  have wait := h.2.1 op hop
  simp only [respectsCoolingOff, List.all_eq_true] at wait
  simpa [coolingOffLastDay, standard, hs] using wait p hp

/-- Art. 8(2a). A return detected in the same series obeys the same adjusted
    waiting period as a return in a later series. -/
theorem lawful_return_after_exit {prior : List PriorCabotage} {e : Episode}
    {holidays : Holidays} (h : lawful standard prior e holidays = true)
    (p : PriorCabotage) (op : CabotageOp) (pair : (p, op) ∈ returnsAfterExit e.ops)
    (same : p.state = op.state) :
    periodEnd (holidays p.state) p.endDate (.days 4) < op.loading.toDays := by
  simp only [lawful, Bool.and_eq_true, List.all_eq_true] at h
  have wait := h.2.2 (p, op) pair
  simpa [respectsCoolingOff, coolingOffLastDay, standard, same] using wait

/-- Art. 8(2a). The adjusted wait always protects at least the four calendar days. -/
theorem lawful_coolingOff {prior : List PriorCabotage} {e : Episode} {holidays : Holidays}
    (h : lawful standard prior e holidays = true) (p : PriorCabotage) (hp : p ∈ prior)
    (op : CabotageOp) (hop : op ∈ e.ops) (hs : p.state = op.state) :
    p.endDate.toDays + 4 < op.loading.toDays :=
  Nat.lt_of_le_of_lt (lastDay_le_periodEnd (holidays p.state) p.endDate (.days 4))
    (lawful_after_adjusted_wait h p hp op hop hs)

/-- Art. 8(2). A fourth operation is unlawful, whatever the calendar. -/
theorem four_operations_unlawful (prior : List PriorCabotage) (e : Episode)
    (h : 4 ≤ e.ops.length) (holidays : Holidays := fun _ => []) :
    lawful standard prior e holidays = false := by
  cases hl : lawful standard prior e holidays
  · rfl
  · have := lawful_ops_le_three hl
    omega

/-- Art. 8(2a). Earlier operations in other Member States never block an operation. -/
theorem coolingOff_other_states (lim : Limits) (prior : List PriorCabotage) (op : CabotageOp)
    (h : ∀ p ∈ prior, p.state ≠ op.state) (holidays : Holidays := fun _ => []) :
    respectsCoolingOff lim prior op holidays = true := by
  simp only [respectsCoolingOff, List.all_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  intro p hp
  exact Or.inl (Or.inl (h p hp))

/-- Art. 10(7), Regulation 1182/71 Art. 3(4)-(5). For a fixed starting event and
    calendar, a longer period cannot end earlier, even at the two-working-day threshold. -/
private theorem duration_mono (hol : List Date) (d : Date) {a b : Nat} (h : a ≤ b) :
    periodEnd hol d (.days a) ≤ periodEnd hol d (.days b) := by
  have hw := Reg1182_71.nextWorkingDay_mono hol (Nat.add_le_add_left h d.toDays)
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay]
  by_cases ha : a ≥ 2 <;> by_cases hb : b ≥ 2 <;> simp [ha, hb] <;> omega

/-- Art. 10(7). A shorter national waiting period preserves every permitted return. -/
private theorem shorter_wait {l : Limits} (h : l.coolingOffDays ≤ 4) (prior : List PriorCabotage)
    (op : CabotageOp) (holidays : Holidays)
    (ok : respectsCoolingOff standard prior op holidays = true) :
    respectsCoolingOff l prior op holidays = true := by
  simp only [respectsCoolingOff, List.all_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    beq_iff_eq, coolingOffLastDay, standard] at ok ⊢
  intro p hp
  rcases ok p hp with ((diff | zero) | afterWait)
  · exact Or.inl (Or.inl diff)
  · contradiction
  · exact Or.inr (decide_eq_true (Nat.lt_of_le_of_lt (duration_mono _ _ h) (of_decide_eq_true afterWait)))

/-- Art. 10(7). Under the same calendars a lawful series remains lawful under
    a valid national rule for combined transport legs. -/
theorem lawful_combinedTransport {l : Limits} (hl : l.validCombinedTransport = true)
    (prior : List PriorCabotage) (e : Episode) {holidays : Holidays}
    (h : lawful standard prior e holidays = true) : lawful l prior e holidays = true := by
  simp only [Limits.validCombinedTransport, Bool.and_eq_true, beq_iff_eq,
    decide_eq_true_eq] at hl
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hl
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h ⊢
  obtain ⟨⟨⟨hn, hp⟩, he⟩, hc, hr⟩ := h
  refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_, ?_⟩
  · rw [h1]
    exact hn
  · intro op hop
    have timely := hp op hop
    simp only [opWithinPeriod, cabotageDeadline, standard, Bool.and_eq_true,
      decide_eq_true_eq] at timely ⊢
    exact ⟨timely.1, decide_eq_true (Nat.le_trans (of_decide_eq_true timely.2) (duration_mono _ _ h3))⟩
  · intro op hop
    have entry := he op hop
    unfold opEntryRule at entry ⊢
    simp only [standard] at entry
    rw [h2]
    exact entry
  · exact fun op hop => shorter_wait h4 prior op holidays (hc op hop)
  · exact fun r hr' => shorter_wait h4 [r.1] r.2 holidays (hr r hr')

/-- Art. 9(1), second subparagraph: the cabotage limit never exceeds the host limit for national
    traffic. -/
theorem cabotageLimit_le_host (hostNational technical : Nat) :
    cabotageLimit hostNational technical ≤ hostNational := Nat.min_le_left _ _

/-- Art. 10(3): a safeguard measure lasts at most twelve months in total. -/
theorem safeguard_total_le_twelve (months renewals : Nat)
    (h : safeguardDurationOk months renewals = true) : months * (renewals + 1) ≤ 12 := by
  simp only [safeguardDurationOk, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  have : renewals + 1 ≤ 2 := by omega
  calc months * (renewals + 1) ≤ 6 * 2 := Nat.mul_le_mul h1 this
    _ = 12 := rfl

/-- Arts. 12(3) and 13(1): the communication deadline is at least 42 days after the final
    decision. -/
theorem communicationDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 42 ≤ (communicationDeadline hol d).toDays := by
  unfold communicationDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol d (.weeks 6)

/-- Art. 19: entry into force on 4 December 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 12, 4⟩ := by decide

/-- Art. 19: Arts. 8 and 9 applied before the rest of the Regulation. -/
theorem cabotage_applied_first : cabotageApplicationDate < applicationDate := by decide

/-! ## Witnesses and counterexamples -/

/-- Non-vacuity witness for Art. 8(2): an incoming carriage unloaded in Germany on Monday
    5 January 2026, two cabotage operations in Germany, then one in Austria after an unladen
    entry on 9 January. -/
def witness : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 5⟩,
    ops := [⟨.germany, ⟨2026, 1, 6⟩, ⟨2026, 1, 6⟩, none⟩,
      ⟨.germany, ⟨2026, 1, 7⟩, ⟨2026, 1, 8⟩, none⟩,
      ⟨.austria, ⟨2026, 1, 9⟩, ⟨2026, 1, 11⟩, some ⟨2026, 1, 9⟩⟩] }

/-- Art. 8(2): the witness is lawful and uses all three operations (the hypotheses of the
    theorems above are satisfiable). -/
theorem witness_lawful : lawful standard [] witness = true ∧ witness.ops.length = 3 := by
  decide

/-- Art. 8(2): four operations in Germany, all within the 7 days. -/
def fourOps : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 5⟩,
    ops := [⟨.germany, ⟨2026, 1, 6⟩, ⟨2026, 1, 6⟩, none⟩,
      ⟨.germany, ⟨2026, 1, 7⟩, ⟨2026, 1, 8⟩, none⟩,
      ⟨.germany, ⟨2026, 1, 9⟩, ⟨2026, 1, 10⟩, none⟩,
      ⟨.germany, ⟨2026, 1, 11⟩, ⟨2026, 1, 12⟩, none⟩] }

/-- Art. 8(2): counterexample to "every operation within the seven days is lawful": each of the
    four operations meets the time limit, yet the series is unlawful; the first three alone are
    lawful. -/
theorem fourth_operation_counterexample :
    fourOps.ops.all (fun op => opWithinPeriod standard fourOps op) = true ∧
      lawful standard [] fourOps = false ∧
      lawful standard [] { fourOps with ops := fourOps.ops.take 3 } = true := by
  decide

/-- Art. 8(2a): after the witness, whose German operations end on 8 January 2026, a new series
    in Germany may not start loading on 12 January (fourth day) but may on 13 January (fifth
    day); without the earlier series the loading on 12 January would be lawful. -/
theorem coolingOff_example :
    lawful standard witness.priors
        ⟨.germany, ⟨2026, 1, 11⟩, [⟨.germany, ⟨2026, 1, 12⟩, ⟨2026, 1, 12⟩, none⟩]⟩ = false ∧
      lawful standard witness.priors
        ⟨.germany, ⟨2026, 1, 11⟩, [⟨.germany, ⟨2026, 1, 13⟩, ⟨2026, 1, 13⟩, none⟩]⟩ = true ∧
      lawful standard []
        ⟨.germany, ⟨2026, 1, 11⟩, [⟨.germany, ⟨2026, 1, 12⟩, ⟨2026, 1, 12⟩, none⟩]⟩ = true := by
  decide

end EuLaw.Transport.RoadHaulage
