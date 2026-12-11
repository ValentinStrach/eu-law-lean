import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Motor Insurance Directive 2009/103/EC, as amended by Directive (EU) 2021/2118

Directive 2009/103/EC of the European Parliament and of the Council of 16 September 2009 relating
to insurance against civil liability in respect of the use of motor vehicles, and the enforcement
of the obligation to insure against such liability (codified version),
ELI http://data.europa.eu/eli/dir/2009/103/oj, as in force on 11 December 2026.

## Version used and amendments checked

* Consolidated version 02009L0103-20231223, which incorporates Directive (EU) 2021/2118 of
  24 November 2021 (new Art. 1 points 1 and 1a, the motorsport exclusion in Art. 3, Art. 4(2) on
  data processing, Art. 5(3) to (7), Art. 9 amounts and five-yearly review, Art. 10a and 25a on
  insolvency, Art. 15a on trailers, Art. 16 claims-history statement, Art. 16a price comparison,
  Arts. 28a to 28c). CELLAR records no later amending act.
* Art. 9(2): the Commission reviews the amounts every five years "from 22 December 2021" and adopts
  a delegated act within six months after the end of each five-year period. The first period ends
  on 22 December 2026, so on 11 December 2026 no adjustment can yet have been adopted: the amounts
  of Art. 9(1) as amended by Directive 2021/2118 are in force. The delegated act is due by
  22 June 2027 and is not modelled.

## Checked figures and rules

* Art. 1(1): vehicle = motor vehicle propelled exclusively by mechanical power on land, not on
  rails, with a maximum design speed of more than 25 km/h, or a maximum net weight of more than
  25 kg and a maximum design speed of more than 14 km/h; trailers used with such a vehicle;
  wheelchair vehicles exclusively intended for persons with physical disabilities excluded.
* Art. 1(1a): use of a vehicle = any use consistent with its function as a means of transport at
  the time of the accident, irrespective of characteristics, terrain and of whether it is
  stationary or in motion.
* Art. 1(4): territory in which the vehicle is normally based, points (a) to (d).
* Art. 2: Arts. 4, 6, 7 and 8 apply after the bureaux agreement, from the date fixed by the
  Commission, for the duration of the agreement.
* Art. 3: compulsory insurance of vehicles normally based in the Member State; motorsport events in
  a restricted and demarcated area with alternative third-party cover are outside the Directive;
  the cover includes property damage and personal injuries.
* Art. 4(1): checks on foreign-based vehicles only if non-discriminatory, necessary,
  proportionate and either part of a control not aimed exclusively at insurance or part of a
  general system also applied to domestic vehicles without stopping the vehicle. Art. 4(2): data
  erased immediately when the vehicle is insured, otherwise kept no longer than needed.
* Art. 5: derogations for persons (para. 1), vehicle types or special plates (para. 2), withdrawn
  vehicles (para. 3), restricted-access areas (para. 4), vehicles not admitted on public roads
  (para. 5), with the Art. 10 derogation of para. 6.
* Art. 9(1): personal injury EUR 6 450 000 per accident or EUR 1 300 000 per injured party;
  property damage EUR 1 300 000 per accident. Art. 9(2): five-yearly review.
* Art. 10: body compensating for unidentified or uninsured vehicles; exclusion of voluntary
  passengers who knew the vehicle was uninsured; property damage by an unidentified vehicle may be
  excluded, except where significant personal injuries were compensated, with an excess of at most
  EUR 500.
* Art. 10a: insolvency body, reasoned offer or reply within three months, payment within three
  months of acceptance, reimbursement within six months, not applicable before 23 December 2023.
* Art. 12(1): passengers other than the driver are covered. Art. 13: exclusion clauses void
  (unauthorised, unlicensed, technically non-compliant use; intoxicated driver for passengers);
  stolen-vehicle exception; excess of at most EUR 250 under Art. 13(2).
* Art. 15(1): 30-day window for vehicles dispatched to another Member State.
* Art. 16: claims-history statement covering at least the preceding five years, within 15 days of
  the request; template rules from 23 April 2024 or the implementing act, whichever is later.
* Art. 18: direct right of action against the insurer.
* Art. 22: reasoned offer or reasoned reply within three months of the claim; interest where the
  offer is late.

Not modelled: Arts. 6 to 8 (bureaux and green card details), Art. 11, Art. 14 (single premium),
Art. 15a (trailers), Art. 16a (price comparison tools), Arts. 17, 19 to 21, 23 to 26a (visitors'
claims, information centres, compensation bodies of Art. 24 and 25a, except as context), Arts. 27
to 31 (procedure, final provisions), the conversion into national currencies. No CJEU judgment is
cited: none was read on CELLAR in this run.

## Assumptions

* Design speeds are whole km/h and weights whole kg; "more than" is strict.
* Art. 1(1)(b): a trailer is a vehicle when the machine it is used with meets point (a) and is not
  an excluded wheelchair vehicle.
* Art. 9(1)(a): the "or" lets the Member State express the personal-injury minimum either per
  accident or per injured party; a policy satisfies it if either formulation reaches its minimum.
* All time limits (Arts. 10a, 16, 22) are computed under Regulation 1182/71 from the day of the
  claim, request or acceptance, with the given list of public holidays.
* Amounts are in euro cents. Qualitative conditions (necessity, proportionality, significance of
  injuries) are Boolean inputs.
-/

namespace EuLaw.Finance.MotorInsurance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units -/

/-- Helper for Arts. 9, 10 and 13: an amount of `n` whole euro, in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Art. 1: definitions -/

/-- Art. 1(1)(a): the technical features of a land machine relevant to the definition of
    "vehicle". -/
structure Machine where
  /-- Propelled exclusively by mechanical power. -/
  mechanicalOnly : Bool
  /-- Moves on land. -/
  onLand : Bool
  /-- Runs on rails. -/
  onRails : Bool
  /-- Maximum design speed, km/h. -/
  maxSpeedKmh : Nat
  /-- Maximum net weight, kg. -/
  maxNetWeightKg : Nat
  /-- Wheelchair vehicle exclusively intended for persons with physical disabilities. -/
  wheelchair : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1)(a)(i) and (ii): the speed and weight thresholds. -/
def Machine.meetsThresholds (m : Machine) : Bool :=
  decide (25 < m.maxSpeedKmh) || (decide (25 < m.maxNetWeightKg) && decide (14 < m.maxSpeedKmh))

/-- Art. 1(1)(a): a motor vehicle within point (a). -/
def Machine.isPointA (m : Machine) : Bool :=
  m.mechanicalOnly && m.onLand && !m.onRails && m.meetsThresholds

/-- Art. 1(1): the candidate object, a motor machine or a trailer used with a machine. -/
inductive Candidate where
  | motor (m : Machine)
  | trailer (towing : Machine)
  deriving DecidableEq, Repr

/-- Art. 1(1): whether the candidate is a "vehicle" within the meaning of the Directive. -/
def isVehicle : Candidate → Bool
  | .motor m => m.isPointA && !m.wheelchair
  | .trailer t => t.isPointA && !t.wheelchair

/-- Art. 1(1a): the circumstances of a use at the time of the accident. -/
structure Use where
  /-- Consistent with the vehicle's function as a means of transport. -/
  transportFunction : Bool
  /-- Used on a public road (irrelevant under Art. 1(1a)). -/
  publicRoad : Bool
  /-- Stationary rather than in motion (irrelevant under Art. 1(1a)). -/
  stationary : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1a): "use of a vehicle". -/
def Use.isUseOfVehicle (u : Use) : Bool := u.transportFunction

/-- Art. 1(4): facts determining the territory in which the vehicle is normally based. -/
structure BaseFacts (State : Type) where
  /-- State whose registration plate the vehicle bears (permanent or temporary), if any and if it
      corresponds to the vehicle. -/
  registration : Option State
  /-- State issuing the insurance plate or analogous sign, if any. -/
  insurancePlate : Option State
  /-- Whether no plate or sign is required for the type of vehicle. -/
  noPlateRequired : Bool
  /-- State of permanent residence of the person with custody. -/
  custodianResidence : State
  /-- State of the accident, if any. -/
  accidentState : Option State

/-- Art. 1(4): the territory in which the vehicle is normally based (points (a) to (d)); `none`
    where no point applies. -/
def normallyBased {State : Type} (f : BaseFacts State) : Option State :=
  match f.registration with
  | some s => some s
  | none =>
    match f.insurancePlate with
    | some s => some s
    | none => if f.noPlateRequired then some f.custodianResidence else f.accidentState

/-! ## Art. 2: green card scope -/

/-- Art. 2: the bureaux agreement and the date fixed by the Commission. -/
structure BureauxAgreement where
  /-- Date from which the Commission fixed application, once it ascertained the agreement. -/
  commissionDate : Date
  /-- Whether the agreement is still in force. -/
  inForce : Bool

/-- Art. 2(a) to (c): whether Arts. 4, 6, 7 and 8 apply on day `d`. -/
def art2Applies (a : BureauxAgreement) (d : Date) : Bool :=
  decide (a.commissionDate ≤ d) && a.inForce

/-! ## Arts. 3 and 5: compulsory insurance and derogations -/

/-- Art. 3, second paragraph: a motorsport event or activity. -/
structure Motorsport where
  /-- Race, competition, training, testing or demonstration. -/
  motorsportActivity : Bool
  /-- In a restricted and demarcated area. -/
  restrictedDemarcated : Bool
  /-- Alternative insurance or guarantee covering third parties, including spectators. -/
  alternativeCover : Bool
  deriving DecidableEq, Repr

/-- Art. 3, second paragraph: the Directive does not apply to the use. -/
def Motorsport.excluded (m : Motorsport) : Bool :=
  m.motorsportActivity && m.restrictedDemarcated && m.alternativeCover

/-- Art. 5: the derogations a Member State may use. -/
inductive Derogation where
  /-- Art. 5(1): listed natural or legal persons. -/
  | exemptPerson
  /-- Art. 5(2): listed types of vehicle or vehicles with a special plate. -/
  | vehicleType
  /-- Art. 5(3): vehicles withdrawn and prohibited from use, with a verifiable procedure. -/
  | withdrawn (formalProcedure : Bool)
  /-- Art. 5(4): vehicles used exclusively in restricted-access areas. -/
  | restrictedArea
  /-- Art. 5(5): vehicles not admitted for use on public roads. -/
  | notAdmittedOnRoads
  deriving DecidableEq, Repr

/-- Art. 5: the derogation is validly used (Art. 5(3) requires a formal procedure). -/
def Derogation.valid : Derogation → Bool
  | .withdrawn p => p
  | _ => true

/-- Art. 5(2) to (5): vehicles under the derogation are treated as uninsured vehicles, so the
    Art. 10 body compensates (Art. 5(1) uses a designated authority instead). -/
def Derogation.treatedAsUninsured : Derogation → Bool
  | .exemptPerson => false
  | _ => true

/-- Arts. 3 and 5: whether third-party liability insurance is compulsory for the use of a
    candidate normally based in the Member State. -/
def insuranceCompulsory (c : Candidate) (u : Use) (ms : Motorsport)
    (derogation : Option Derogation) : Bool :=
  isVehicle c && u.isUseOfVehicle && !ms.excluded &&
    match derogation with
    | some g => !g.valid
    | none => true

/-! ## Art. 4: checks on insurance -/

/-- Art. 4(1): a check on the insurance of a vehicle normally based in another Member State. -/
structure Check where
  nonDiscriminatory : Bool
  necessary : Bool
  proportionate : Bool
  /-- Part of a control not aimed exclusively at insurance verification. -/
  broaderControl : Bool
  /-- Part of a general system also applied to domestically based vehicles. -/
  generalSystem : Bool
  /-- The check requires the vehicle to stop. -/
  requiresStop : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), second subparagraph: the check is permitted. -/
def Check.permitted (c : Check) : Bool :=
  c.nonDiscriminatory && c.necessary && c.proportionate &&
    (c.broaderControl || (c.generalSystem && !c.requiresStop))

/-- Art. 4(2): maximum retention in days of check data; zero when the vehicle is insured,
    otherwise the days needed to determine whether cover exists. -/
def maxRetentionDays (insured : Bool) (daysNeeded : Nat) : Nat :=
  if insured then 0 else daysNeeded

/-! ## Art. 9: minimum amounts -/

/-- Art. 9(1)(a): personal injury minimum per accident, EUR 6 450 000. -/
def injuryPerAccident : Nat := eur 6450000

/-- Art. 9(1)(a): personal injury minimum per injured party, EUR 1 300 000. -/
def injuryPerVictim : Nat := eur 1300000

/-- Art. 9(1)(b): property damage minimum per accident, EUR 1 300 000. -/
def propertyPerAccident : Nat := eur 1300000

/-- Art. 9(1)(a): how the policy limits personal-injury cover, in cents. -/
inductive InjuryLimit where
  | perAccident (amount : Nat)
  | perVictim (amount : Nat)
  /-- No limit (unlimited cover, as some Member States require). -/
  | unlimited
  deriving DecidableEq, Repr

/-- Art. 9(1)(b): how the policy limits property cover, in cents. -/
inductive PropertyLimit where
  | perAccident (amount : Nat)
  | unlimited
  deriving DecidableEq, Repr

/-- Art. 9(1): the limits of a motor liability policy. -/
structure Policy where
  injury : InjuryLimit
  property : PropertyLimit
  deriving DecidableEq, Repr

/-- Art. 9(1)(a): the personal-injury limit reaches the minimum. -/
def InjuryLimit.compliant : InjuryLimit → Bool
  | .perAccident a => decide (injuryPerAccident ≤ a)
  | .perVictim a => decide (injuryPerVictim ≤ a)
  | .unlimited => true

/-- Art. 9(1)(b): the property limit reaches the minimum. -/
def PropertyLimit.compliant : PropertyLimit → Bool
  | .perAccident a => decide (propertyPerAccident ≤ a)
  | .unlimited => true

/-- Art. 9(1): the policy meets every minimum amount. -/
def Policy.compliant (p : Policy) : Bool := p.injury.compliant && p.property.compliant

/-- Art. 9(2): start of the five-yearly review cycle, 22 December 2021. -/
def reviewStart : Date := ⟨2021, 12, 22⟩

/-- Art. 9(2): end of the `k`-th five-year period. -/
def reviewPeriodEnd (k : Nat) : Date := reviewStart.addMonths (60 * k)

/-- Art. 9(2): deadline for the delegated act adapting the amounts after the `k`-th period, six
    months after its end. -/
def delegatedActDeadline (k : Nat) : Date := (reviewPeriodEnd k).addMonths 6

/-- Art. 9(2): whether any five-year period has ended by day `d`, so that an adaptation of the
    amounts could have been adopted. Before that the amounts of Art. 9(1) apply unchanged. -/
def adaptationPossible (d : Date) : Bool := decide (reviewPeriodEnd 1 < d)

/-! ## Art. 10: compensation body for unidentified or uninsured vehicles -/

/-- Art. 10: the cause of the damage. -/
inductive Cause where
  | unidentified
  | uninsured
  deriving DecidableEq, Repr

/-- Art. 10(3): the Member State's choice on property damage by an unidentified vehicle. -/
inductive PropertyOption where
  | full
  | excluded
  | excess (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 10(3), second subparagraph: the excess allowed is at most EUR 500. -/
def maxExcess : Nat := eur 500

/-- Art. 10(3): the option is lawful when the excess does not exceed EUR 500. -/
def PropertyOption.lawful : PropertyOption → Bool
  | .excess e => decide (e ≤ maxExcess)
  | _ => true

/-- Art. 10(1) and (3): property compensation paid by the body, in cents, for `damage` (assumed
    within the Art. 9 limits). Exclusion is not allowed where significant personal injuries in
    the same accident were compensated; an excess is then capped at EUR 500. -/
def propertyCompensation (cause : Cause) (opt : PropertyOption) (significantInjuryPaid : Bool)
    (damage : Nat) : Nat :=
  match cause with
  | .uninsured => damage
  | .unidentified =>
    match opt with
    | .full => damage
    | .excluded => if significantInjuryPaid then damage else 0
    | .excess e =>
      if significantInjuryPaid then damage - min e maxExcess else damage - e

/-- Art. 10(2), second subparagraph: the body may refuse a person who voluntarily entered the
    vehicle when it proves that the person knew it was uninsured. -/
def mayRefuseVoluntaryPassenger (cause : Cause) (bodyProvesKnowledge : Bool) : Bool :=
  cause == .uninsured && bodyProvesKnowledge

/-! ## Art. 10a: insolvency protection -/

/-- Art. 30, fourth paragraph: Art. 10a(1) to (12) never apply before 23 December 2023. -/
def insolvencyFloor : Date := ⟨2023, 12, 23⟩

/-- Art. 30, second and fourth paragraphs: Art. 10a applies from the date of the agreement or the
    delegated act, but not before 23 December 2023. -/
def art10aApplies (agreementDate d : Date) : Bool :=
  decide (insolvencyFloor ≤ d) && decide (agreementDate ≤ d)

/-- Art. 10a(1): the insurer is in bankruptcy or winding-up proceedings. -/
def insolvencyTrigger (bankruptcy windingUp : Bool) : Bool := bankruptcy || windingUp

/-- Art. 10a(7): last day for the reasoned offer or reply, three months after the claim. -/
def art10aReplyDeadline (hol : List Date) (claim : Date) : Date :=
  periodEndDate hol claim (.months 3)

/-- Art. 10a(8): last day for payment, three months after acceptance of the offer. -/
def art10aPaymentDeadline (hol : List Date) (acceptance : Date) : Date :=
  periodEndDate hol acceptance (.months 3)

/-- Art. 10a(10): last day for reimbursement between bodies, six months after the request, unless
    the bodies agree otherwise in writing. -/
def art10aReimbursementDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.months 6)

/-! ## Arts. 12 and 13: passengers and exclusion clauses -/

/-- Art. 13(1) and (3): grounds on which a statutory provision or a policy clause excludes cover. -/
inductive ExclusionGround where
  /-- Art. 13(1)(a): driver without authorisation. -/
  | unauthorisedDriver
  /-- Art. 13(1)(b): driver without a licence. -/
  | unlicensedDriver
  /-- Art. 13(1)(c): breach of technical requirements on condition and safety. -/
  | technicalBreach
  /-- Art. 13(3): passenger who knew the driver was intoxicated. -/
  | intoxicatedDriverKnown
  /-- A ground not listed in Art. 13. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(1) and (3): whether the exclusion can be invoked against an injured third party.
    The unauthorised-driver ground may be invoked against a voluntary passenger the insurer proves
    knew the vehicle was stolen. -/
def exclusionInvocable (g : ExclusionGround) (voluntaryPassengerKnewStolen : Bool) : Bool :=
  match g with
  | .unauthorisedDriver => voluntaryPassengerKnewStolen
  | .unlicensedDriver => false
  | .technicalBreach => false
  | .intoxicatedDriverKnown => false
  | .other => true

/-- Art. 12(1): the insurance covers personal injuries to every passenger other than the driver. -/
def passengerCovered (isDriver : Bool) : Bool := !isDriver

/-- Art. 13(2): the excess a Member State may impose for property damage by stolen vehicles
    compensated by the Art. 10 body is at most EUR 250. -/
def maxStolenExcess : Nat := eur 250

/-! ## Art. 15: vehicles dispatched to another Member State -/

/-- Art. 15(1): the Member State of destination may be the state of risk for 30 days from
    acceptance of delivery; this returns the last day of that window. -/
def dispatchWindowEnd (acceptance : Date) : Date := acceptance.addDays 30

/-! ## Art. 16: claims-history statement -/

/-- Art. 16, first paragraph: minimum number of years covered by the statement. -/
def statementYears : Nat := 5

/-- Art. 16, second paragraph: last day to provide the statement, 15 days after the request. -/
def statementDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.days 15)

/-- Art. 30, fifth paragraph: earliest application of the template rules of Art. 16. -/
def art16TemplateFloor : Date := ⟨2024, 4, 23⟩

/-- Art. 30, fifth paragraph: the template rules apply from 23 April 2024 or from the application
    of the implementing act, whichever is later. -/
def art16TemplateApplies (implementingActDate d : Date) : Bool :=
  decide (art16TemplateFloor ≤ d) && decide (implementingActDate ≤ d)

/-! ## Arts. 18 and 22: direct action and offer -/

/-- Art. 18: every party injured by a vehicle insured under Art. 3 has a direct right of action
    against the insurer of the person responsible. -/
def directRightOfAction (insuredUnderArt3 : Bool) : Bool := insuredUnderArt3

/-- Art. 22: what the insurer owes within three months. -/
inductive Response where
  | reasonedOffer
  | reasonedReply
  deriving DecidableEq, Repr

/-- Art. 22(a) and (b): a reasoned offer where liability is not contested and damages are
    quantified; otherwise a reasoned reply. -/
def requiredResponse (liabilityContested damagesQuantified : Bool) : Response :=
  if !liabilityContested && damagesQuantified then .reasonedOffer else .reasonedReply

/-- Art. 22: last day for the reasoned offer or reply, three months after the claim. -/
def offerDeadline (hol : List Date) (claim : Date) : Date :=
  periodEndDate hol claim (.months 3)

/-- Art. 22, second paragraph: interest is payable where the offer is not made in time. -/
def interestDue (hol : List Date) (claim : Date) (offer : Option Date) : Bool :=
  match offer with
  | none => true
  | some o => decide (offerDeadline hol claim < o)

/-! ## Theorems -/

/-- Art. 1(1)(a)(i): a mechanically propelled land machine off rails, faster than 25 km/h and not
    a wheelchair vehicle, is a vehicle whatever its weight. -/
theorem fast_is_vehicle (m : Machine) (h1 : m.mechanicalOnly = true) (h2 : m.onLand = true)
    (h3 : m.onRails = false) (h4 : 25 < m.maxSpeedKmh) (h5 : m.wheelchair = false) :
    isVehicle (.motor m) = true := by
  simp [isVehicle, Machine.isPointA, Machine.meetsThresholds, h1, h2, h3, h4, h5]

/-- Art. 1(1)(a): a machine with a design speed of at most 14 km/h is never a vehicle. -/
theorem slow_not_vehicle (m : Machine) (h : m.maxSpeedKmh ≤ 14) :
    isVehicle (.motor m) = false := by
  have h1 : ¬ 25 < m.maxSpeedKmh := by omega
  have h2 : ¬ 14 < m.maxSpeedKmh := by omega
  simp [isVehicle, Machine.isPointA, Machine.meetsThresholds, h1, h2]

/-- Art. 1(1)(a): a machine of at most 25 kg and at most 25 km/h is never a vehicle. -/
theorem light_slow_not_vehicle (m : Machine) (hw : m.maxNetWeightKg ≤ 25)
    (hs : m.maxSpeedKmh ≤ 25) : isVehicle (.motor m) = false := by
  have h1 : ¬ 25 < m.maxSpeedKmh := by omega
  have h2 : ¬ 25 < m.maxNetWeightKg := by omega
  simp [isVehicle, Machine.isPointA, Machine.meetsThresholds, h1, h2]

/-- Art. 1(1)(a): the thresholds are monotone: a faster and heavier machine that is otherwise
    identical stays within the definition. -/
theorem thresholds_mono (m : Machine) (s w : Nat) (hs : m.maxSpeedKmh ≤ s)
    (hw : m.maxNetWeightKg ≤ w) (h : m.meetsThresholds = true) :
    ({ m with maxSpeedKmh := s, maxNetWeightKg := w } : Machine).meetsThresholds = true := by
  simp only [Machine.meetsThresholds, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 1(1), last subparagraph: an excluded wheelchair vehicle is never a vehicle. -/
theorem wheelchair_not_vehicle (m : Machine) (h : m.wheelchair = true) :
    isVehicle (.motor m) = false := by
  simp [isVehicle, h]

/-- Art. 1(1)(a): a machine not propelled exclusively by mechanical power (for instance pedal
    assisted) is not a vehicle. -/
theorem not_mechanical_not_vehicle (m : Machine) (h : m.mechanicalOnly = false) :
    isVehicle (.motor m) = false := by
  simp [isVehicle, Machine.isPointA, h]

/-- Art. 1(1a): neither the terrain nor whether the vehicle is stationary affects whether there is
    a use of the vehicle. -/
theorem use_irrespective (u : Use) (road stat : Bool) :
    ({ u with publicRoad := road, stationary := stat } : Use).isUseOfVehicle = u.isUseOfVehicle :=
  rfl

/-- Art. 1(4)(a): a registration plate determines the territory in which the vehicle is normally
    based. -/
theorem normallyBased_registration {State : Type} (f : BaseFacts State) (s : State)
    (h : f.registration = some s) : normallyBased f = some s := by
  simp [normallyBased, h]

/-- Art. 3, second paragraph: a motorsport use excluded from the Directive is not subject to the
    compulsory insurance. -/
theorem motorsport_not_compulsory (c : Candidate) (u : Use) (ms : Motorsport)
    (g : Option Derogation) (h : ms.excluded = true) :
    insuranceCompulsory c u ms g = false := by
  simp [insuranceCompulsory, h]

/-- Art. 3, second paragraph: without alternative cover for third parties, the motorsport
    exclusion does not apply. -/
theorem motorsport_needs_cover (ms : Motorsport) (h : ms.alternativeCover = false) :
    ms.excluded = false := by
  simp [Motorsport.excluded, h]

/-- Art. 5(3): without a formal or verifiable procedure, a withdrawn vehicle keeps the insurance
    obligation. -/
theorem withdrawn_needs_procedure (c : Candidate) (u : Use) (ms : Motorsport)
    (hv : isVehicle c = true) (hu : u.isUseOfVehicle = true) (hm : ms.excluded = false) :
    insuranceCompulsory c u ms (some (.withdrawn false)) = true := by
  simp [insuranceCompulsory, hv, hu, hm, Derogation.valid]

/-- Art. 4(1): a check that stops the vehicle is lawful only as part of a broader control. -/
theorem stop_needs_broader (c : Check) (hs : c.requiresStop = true) (hp : c.permitted = true) :
    c.broaderControl = true := by
  simp [Check.permitted, hs] at hp
  exact hp.2

/-- Art. 4(1): a discriminatory check is never permitted. -/
theorem discriminatory_check (c : Check) (h : c.nonDiscriminatory = false) :
    c.permitted = false := by
  simp [Check.permitted, h]

/-- Art. 4(2): data on an insured vehicle are erased immediately. -/
theorem insured_erased (n : Nat) : maxRetentionDays true n = 0 := rfl

/-- Art. 9(1): a policy whose personal-injury limit per accident is below EUR 6 450 000 is
    non-compliant. -/
theorem below_injury_accident (a : Nat) (p : PropertyLimit) (h : a < injuryPerAccident) :
    ({ injury := .perAccident a, property := p } : Policy).compliant = false := by
  have : ¬ injuryPerAccident ≤ a := by omega
  simp [Policy.compliant, InjuryLimit.compliant, this]

/-- Art. 9(1): a policy whose personal-injury limit per injured party is below EUR 1 300 000 is
    non-compliant. -/
theorem below_injury_victim (a : Nat) (p : PropertyLimit) (h : a < injuryPerVictim) :
    ({ injury := .perVictim a, property := p } : Policy).compliant = false := by
  have : ¬ injuryPerVictim ≤ a := by omega
  simp [Policy.compliant, InjuryLimit.compliant, this]

/-- Art. 9(1)(b): a policy whose property limit is below EUR 1 300 000 is non-compliant. -/
theorem below_property (i : InjuryLimit) (a : Nat) (h : a < propertyPerAccident) :
    ({ injury := i, property := .perAccident a } : Policy).compliant = false := by
  have : ¬ propertyPerAccident ≤ a := by omega
  simp [Policy.compliant, PropertyLimit.compliant, this]

/-- Art. 9(1): "without prejudice to any higher guarantees": raising the limits of a compliant
    per-accident policy keeps it compliant. -/
theorem compliant_mono (a b c d : Nat) (hab : a ≤ b) (hcd : c ≤ d)
    (h : ({ injury := .perAccident a, property := .perAccident c } : Policy).compliant = true) :
    ({ injury := .perAccident b, property := .perAccident d } : Policy).compliant = true := by
  simp only [Policy.compliant, InjuryLimit.compliant, PropertyLimit.compliant, Bool.and_eq_true,
    decide_eq_true_eq] at *
  omega

/-- Art. 9(1): the per-accident personal-injury minimum is more than four times the per-victim
    one, and the property minimum equals the per-victim one. -/
theorem minimum_relations :
    injuryPerVictim * 4 < injuryPerAccident ∧ propertyPerAccident = injuryPerVictim := by
  decide

/-- Art. 9(2): the first five-year period ends on 22 December 2026 and the delegated act is due
    by 22 June 2027. -/
theorem first_review_dates :
    reviewPeriodEnd 1 = ⟨2026, 12, 22⟩ ∧ delegatedActDeadline 1 = ⟨2027, 6, 22⟩ := by
  decide

/-- Art. 9(2): on 11 December 2026 no five-year period has ended, so the Art. 9(1) amounts are
    those in force. -/
theorem amounts_unchanged_2026 : adaptationPossible ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 10(3): where significant personal injuries were compensated, the body pays at least the
    property damage less EUR 500, whatever option the Member State chose. -/
theorem property_floor (opt : PropertyOption) (damage : Nat) :
    damage - maxExcess ≤ propertyCompensation .unidentified opt true damage := by
  cases opt with
  | full => simp [propertyCompensation]
  | excluded => simp [propertyCompensation]
  | excess e =>
    simp only [propertyCompensation, ↓reduceIte]
    have := Nat.min_le_right e maxExcess
    omega

/-- Art. 10(1): the body never pays more than the property damage. -/
theorem property_le_damage (cause : Cause) (opt : PropertyOption) (sig : Bool) (damage : Nat) :
    propertyCompensation cause opt sig damage ≤ damage := by
  cases cause with
  | uninsured => simp [propertyCompensation]
  | unidentified =>
    cases opt with
    | full => simp [propertyCompensation]
    | excluded => cases sig <;> simp [propertyCompensation]
    | excess e => cases sig <;> simp [propertyCompensation] <;> omega

/-- Art. 10(1): damage by an uninsured vehicle is compensated in full (within the Art. 9 limits),
    whatever the Art. 10(3) option. -/
theorem uninsured_full (opt : PropertyOption) (sig : Bool) (damage : Nat) :
    propertyCompensation .uninsured opt sig damage = damage := rfl

/-- Art. 10(2): the voluntary-passenger exclusion is never available for unidentified vehicles. -/
theorem voluntary_only_uninsured (b : Bool) :
    mayRefuseVoluntaryPassenger .unidentified b = false := by
  cases b <;> rfl

/-- Art. 30: Art. 10a never applies before 23 December 2023, whatever the agreement date. -/
theorem art10a_not_before (a d : Date) (h : d < insolvencyFloor) : art10aApplies a d = false := by
  have : ¬ insolvencyFloor ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [art10aApplies, this]

/-- Art. 13(1)(b) and (c): the unlicensed-driver and technical-breach grounds can never be
    invoked against injured third parties. -/
theorem licence_and_technical_void (b : Bool) :
    exclusionInvocable .unlicensedDriver b = false ∧
      exclusionInvocable .technicalBreach b = false := ⟨rfl, rfl⟩

/-- Art. 13(1), second subparagraph: the unauthorised-driver ground binds only a voluntary
    passenger who knew the vehicle was stolen. -/
theorem unauthorised_only_stolen :
    exclusionInvocable .unauthorisedDriver false = false ∧
      exclusionInvocable .unauthorisedDriver true = true := ⟨rfl, rfl⟩

/-- Art. 13(2) and 10(3): the stolen-vehicle excess cap is half the unidentified-vehicle cap. -/
theorem excess_caps : maxStolenExcess * 2 = maxExcess := by decide

/-- Art. 22 with Reg 1182/71 Art. 3: the offer deadline is never earlier than three calendar
    months after the claim. -/
theorem offerDeadline_after (hol : List Date) (claim : Date) :
    (claim.addMonths 3).toDays ≤ (offerDeadline hol claim).toDays := by
  unfold offerDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol claim (.months 3)

/-- Art. 22 with Reg 1182/71 Art. 3(4): the offer deadline falls on a working day. -/
theorem offerDeadline_working (hol : List Date) (claim : Date) :
    isWorkingDay hol (offerDeadline hol claim).toDays = true := by
  unfold offerDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact periodEnd_isWorking hol claim _

/-- Art. 22, second paragraph: an offer made on or before the deadline triggers no interest. -/
theorem timely_no_interest (hol : List Date) (claim o : Date)
    (h : o ≤ offerDeadline hol claim) : interestDue hol claim (some o) = false := by
  have : ¬ offerDeadline hol claim < o := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [interestDue, this]

/-- Art. 22: an uncontested and quantified claim calls for an offer, any other for a reply. -/
theorem response_cases (c q : Bool) :
    requiredResponse c q = .reasonedOffer ↔ c = false ∧ q = true := by
  cases c <;> cases q <;> decide

/-- Art. 16 with Reg 1182/71: the claims-history statement is due no earlier than 15 days after
    the request. -/
theorem statementDeadline_after (hol : List Date) (request : Date) :
    request.toDays + 15 ≤ (statementDeadline hol request).toDays := by
  unfold statementDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact days_le_periodEnd hol request 15

/-! ## Counterexample and non-vacuity -/

/-- Art. 1(1): a typical e-scooter, 20 kg and 25 km/h, electrically propelled. -/
def eScooter : Machine :=
  { mechanicalOnly := true, onLand := true, onRails := false, maxSpeedKmh := 25,
    maxNetWeightKg := 20, wheelchair := false }

/-- Art. 1(1)(a): the e-scooter is not a vehicle, so Art. 3 does not require its insurance
    (a Member State may still do so under Art. 28(1)). -/
theorem eScooter_not_vehicle : isVehicle (.motor eScooter) = false := by decide

/-- Art. 1(1)(a)(ii): the same e-scooter at 30 kg becomes a vehicle; weight matters, so the
    natural claim "speed at most 25 km/h means no vehicle" fails. -/
theorem heavy_eScooter_vehicle :
    isVehicle (.motor { eScooter with maxNetWeightKg := 30 }) = true := by decide

/-- Art. 1(1)(a): a passenger car with a design speed of 180 km/h. -/
def car : Machine :=
  { mechanicalOnly := true, onLand := true, onRails := false, maxSpeedKmh := 180,
    maxNetWeightKg := 1400, wheelchair := false }

/-- Art. 1(1a): driving the car on a road. -/
def drive : Use := { transportFunction := true, publicRoad := true, stationary := false }

/-- Art. 3: an ordinary road use outside motorsport. -/
def noMotorsport : Motorsport :=
  { motorsportActivity := false, restrictedDemarcated := false, alternativeCover := false }

/-- Art. 9(1): a policy at exactly the minimum amounts. -/
def minimumPolicy : Policy :=
  { injury := .perAccident injuryPerAccident, property := .perAccident propertyPerAccident }

/-- Non-vacuity of Arts. 3 and 9: insurance is compulsory for the car and the minimum policy
    complies. -/
theorem witness :
    insuranceCompulsory (.motor car) drive noMotorsport none = true ∧
      minimumPolicy.compliant = true := by decide

end EuLaw.Finance.MotorInsurance
