import EuLawLean.Time.Calendar
import EuLawLean.Aviation.CarrierLiability

/-!
# Regulation (EC) No 785/2004: insurance requirements for air carriers and aircraft operators

Source: Regulation (EC) No 785/2004 of the European Parliament and of the Council of 21 April
2004 on insurance requirements for air carriers and aircraft operators, OJ L 138, 30.4.2004,
p. 1, ELI <http://data.europa.eu/eli/reg/2004/785/oj>, CELEX 32004R0785.

Version used: the CELLAR consolidated version 02004R0785-20200730, which incorporates
Regulation (EC) No 1137/2008 (M1), Commission Regulation (EU) No 285/2010 (M2),
Regulation (EU) 2019/1243 (M3, delegated acts: Art. 6(5), Art. 7(2), Art. 8a, deletion of
Art. 9(3)) and Commission Delegated Regulation (EU) 2020/1118 (M4, the current baggage and cargo
figures of Art. 6(2) and (3), which replaced those set by M2). CELLAR records no later amending
act. Pending proposals were not checked against their text; none is modelled.

The figures of M2 were not read in this run, so only the M4 wording is modelled; the Art. 6
amounts are a parameter (`Art6Limits`) because Art. 6(5) lets the Commission amend them, with one
instance `current`. The text still refers to Regulations (EEC) No 2407/92 and 2408/92 and to
Decision 1999/468/EC; they are kept as written and no successor act is asserted here.

Reuse: `EuLaw.Aviation.CarrierLiability` (Regulation 2027/97) gives `sdr` (amounts in hundredths
of an SDR), `Licence` and `Operator`, whose `isAirCarrier` and `isUnionCarrier` are the
definitions of Art. 3(a) and (b) here as well. `EuLaw.Aviation.AirServices.Applicant.insured785`
(Art. 4(h) of Regulation 1008/2008) is the licensing condition that points to this Regulation.

## Checked figures and rules

* Art. 2(1): air carriers and aircraft operators flying within, into, out of or over the
  territory of a Member State. Art. 2(2)(a) to (f): State aircraft, model aircraft with an MTOM
  of less than 20 kg, foot-launched flying machines, captive balloons, kites and parachutes are
  excluded. Art. 2(2)(g): aircraft, including gliders, with an MTOM of less than 500 kg, and
  microlights, used for non-commercial purposes or for local flight instruction not crossing
  international borders, are excluded only as regards the war and terrorism risks. Art. 2(3)
  and (4): Gibraltar airport suspended.
* Art. 3(a) to (c): air carrier, Community air carrier, aircraft operator with the
  presumption for the registered person. Art. 3(g) and (h): passenger (on the flight with
  consent, not on-duty crew) and third party (neither passenger nor on-duty crew). Art. 3(i):
  commercial operation.
* Art. 4(1): the insured risks include war, terrorism, hijacking, sabotage, unlawful seizure of
  aircraft and civil commotion. Art. 4(2): cover for each and every flight whatever the basis on
  which the aircraft is at the operator's disposal.
* Art. 5(1), (2) and (4): the Member State concerned (licensing State, State of registration, or
  State to or from which the flights are operated); one deposit suffices for all Member States
  for Community carriers and operators of Community-registered aircraft. Art. 5(3): overflown
  States may require evidence.
* Art. 6(1): 250 000 SDR per passenger; for non-commercial operations of aircraft with an MTOM
  of 2 700 kg or less, Member States may set a lower level of at least 100 000 SDR. Art. 6(2):
  1 288 SDR per passenger for baggage in commercial operations (M4). Art. 6(3): 22 SDR per
  kilogram for cargo in commercial operations (M4). Art. 6(4): paragraphs 1 to 3 do not apply to
  overflights without landing or take-off by non-Community air carriers and by aircraft
  operators using aircraft registered outside the Union.
* Art. 7(1): the ten MTOM categories, from less than 500 kg (0,75 million SDR) to 500 000 kg or
  more (700 million SDR), and the aggregate basis for war and terrorism when per-accident cover
  is not available.
* Art. 8(2), (5), (6), (7): evidence on overflights and non-traffic stops; withdrawal of the
  operating licence for Community carriers; refusal of the right to land for non-Community
  carriers and operators of aircraft registered outside the Union; no take-off without evidence.
* Art. 8a(2): delegation for five years from 26 July 2019, report nine months and opposition
  three months before the end, tacit extension. Art. 8a(3): revocation effective the day after
  publication or later. Art. 8a(6): objection period of two months, extendable by two.
* Art. 10(1): Commission report by 30 April 2008. Art. 11: entry into force twelve months
  following publication, 30 April 2005.

## Case law (operative part read on CELLAR, 11 December 2026)

* C-6/14 Wucher Helicopter, 26 February 2015, point 1: the occupant of a helicopter of a
  Community air carrier, carried under a contract between the carrier and the occupant's
  employer to perform a specific task, is a passenger within Art. 3(g) (`c6_14`).

## Assumptions

1. Art. 2(2): the closing words "in so far as ... war and terrorism" qualify point (g) only;
   points (a) to (f) are complete exclusions.
2. Art. 2(2)(g): the 500 kg limit qualifies "aircraft, including gliders"; microlights qualify
   whatever their MTOM.
3. Art. 2(2)(g): "risks of war and terrorism" lifts only the war and terrorism risks of
   Art. 4(1); hijacking, sabotage, unlawful seizure and civil commotion stay required.
4. Art. 7(1): the consolidated text extracted here has no lead-in sentence before the table;
   the amounts are read as minimum cover per accident, as the second subparagraph ("on a
   per-accident basis") implies, and an aggregate cover (Art. 7(1), second subparagraph) must
   reach at least the table amount.
5. Art. 6: compliance is checked per unit (per passenger, per kilogram), as the text states the
   minima, not as a total over the passengers or cargo of a flight.
6. Art. 5(2): for non-Community air carriers, the Member State concerned is the State to or
   from which the flights are operated whatever the State of registration of the aircraft.
7. Art. 6(4): the carve-out turns on the carrier's status for air carriers and on the State of
   registration for aircraft operators, as the two limbs of the sentence say.
8. Art. 8a(2): "nine months" and "three months" before the end of a period are counted back to
   the same day of the month; the end of a period is the start plus 60 months.
9. Art. 2(3) and (4): Gibraltar airport is an input; the suspension is modelled as written.
-/

namespace EuLaw.Aviation.AirCarrierInsurance

open EuLaw.Time
open EuLaw.Aviation.CarrierLiability (sdr Licence Operator)

/-! ## Dates (Arts. 8a, 10 and 11) -/

/-- Art. 11: publication in OJ L 138 of 30 April 2004. -/
def published : Date := ⟨2004, 4, 30⟩

/-- Art. 11: entry into force twelve months following publication. -/
def entryIntoForce : Date := published.addMonths 12

/-- Art. 11: the Regulation entered into force on 30 April 2005. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2005, 4, 30⟩ := by decide

/-- Art. 10(1): the Commission report on the operation of the Regulation, by 30 April 2008. -/
def reportDue : Date := ⟨2008, 4, 30⟩

/-- Art. 8a(2) (M3): the delegation runs from 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 8a(2): the start of the `n`-th five-year period (the first is `n = 0`). -/
def periodStart (n : Nat) : Date := delegationStart.addMonths (60 * n)

/-- Art. 8a(2): the end of the `n`-th five-year period (Assumption 8). -/
def periodEnd (n : Nat) : Date := delegationStart.addMonths (60 * n + 60)

/-- Art. 8a(2): the Commission report, nine months before the end of the period. -/
def delegationReportDue (n : Nat) : Date := delegationStart.addMonths (60 * n + 51)

/-- Art. 8a(2): the last day for the Parliament or the Council to oppose the tacit extension,
    three months before the end of the period. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * n + 57)

/-- Art. 8a(2): the first period ends on 26 July 2024, the report was due by 26 October 2023,
    and opposition had to be expressed by 26 April 2024. -/
theorem firstPeriod :
    periodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ := by decide

/-- Art. 8a(2): in the first two periods the report precedes the opposition deadline, which
    precedes the end of the period. -/
theorem deadlines_in_order :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < periodEnd 0 ∧
      delegationReportDue 1 < oppositionDeadline 1 ∧ oppositionDeadline 1 < periodEnd 1 := by
  decide

/-- Art. 8a(2) and (3): the history of the delegation. -/
structure Delegation where
  /-- Art. 8a(2): the index of the period at whose end the extension was opposed, if any. -/
  opposedAtEndOf : Option Nat
  /-- Art. 8a(3): publication of a decision to revoke, and the later date it specifies. -/
  revocation : Option (Date × Option Date)
  deriving DecidableEq, Repr

/-- Art. 8a(3): a revocation takes effect the day following publication or at the later date
    specified in the decision. -/
def revocationEffective : Date × Option Date → Date
  | (pub, none) => pub.addDays 1
  | (pub, some later) => if pub.addDays 1 ≤ later then later else pub.addDays 1

/-- Art. 8a(2) and (3): whether the power to adopt delegated acts under Art. 6(5) and Art. 7(2)
    exists on day `d`. -/
def delegationActive (h : Delegation) (d : Date) : Bool :=
  decide (delegationStart ≤ d) &&
    (match h.opposedAtEndOf with
      | none => true
      | some k => decide (d < periodEnd k)) &&
    (match h.revocation with
      | none => true
      | some r => decide (d < revocationEffective r))

/-- Art. 8a(6): the scrutiny of a delegated act notified on `notified`. -/
structure Scrutiny where
  /-- Art. 8a(5): the day of notification to the Parliament and the Council. -/
  notified : Date
  /-- Art. 8a(6): the period was extended by two months. -/
  extended : Bool
  /-- Art. 8a(6): an objection was expressed within the period. -/
  objection : Bool
  /-- Art. 8a(6): the day by which both institutions had said they would not object, if any. -/
  bothNoObjection : Option Date
  deriving DecidableEq, Repr

/-- Art. 8a(6): the end of the objection period, two months after notification, or four when
    extended. -/
def Scrutiny.periodEnd (s : Scrutiny) : Date :=
  s.notified.addMonths (if s.extended then 4 else 2)

/-- Art. 8a(6): whether the delegated act may enter into force on day `d`: no objection, and
    either the period has expired or both institutions have said they will not object. -/
def Scrutiny.mayEnterIntoForce (s : Scrutiny) (d : Date) : Bool :=
  !s.objection &&
    (decide (s.periodEnd < d) ||
      match s.bothNoObjection with
      | none => false
      | some b => decide (b ≤ d))

/-- Art. 8a(6): an objection always prevents entry into force. -/
theorem objection_blocks (s : Scrutiny) (d : Date) (h : s.objection = true) :
    s.mayEnterIntoForce d = false := by
  simp [Scrutiny.mayEnterIntoForce, h]

/-! ## Scope (Art. 2) -/

/-- Art. 2(2): the kinds of aircraft and flying machines named in the exclusions. -/
inductive Kind where
  /-- Art. 2(2)(b): model aircraft. -/
  | model
  /-- Art. 2(2)(c): foot-launched flying machines, including powered paragliders and hang
      gliders. -/
  | footLaunched
  /-- Art. 2(2)(d): captive balloons. -/
  | captiveBalloon
  /-- Art. 2(2)(e): kites. -/
  | kite
  /-- Art. 2(2)(f): parachutes, including parascending parachutes. -/
  | parachute
  /-- Art. 2(2)(g): gliders. -/
  | glider
  /-- Art. 2(2)(g): microlights. -/
  | microlight
  /-- Any other aircraft. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(f): an aircraft, with its MTOM in kilograms as certified. -/
structure Aircraft where
  /-- Art. 2(2): the kind of aircraft. -/
  kind : Kind
  /-- Art. 2(2)(a): a State aircraft within Art. 3(b) of the Chicago Convention. -/
  stateAircraft : Bool
  /-- Art. 3(f): the maximum take-off mass, in kilograms. -/
  mtom : Nat
  /-- Arts. 5(2) and 6(4): registered in a Member State. -/
  registeredInUnion : Bool
  deriving DecidableEq, Repr

/-- Art. 3(i) and Art. 2(2)(g): the use made of the aircraft on the flight. -/
structure Operation where
  /-- Art. 3(i): an operation for remuneration and/or hire. -/
  commercial : Bool
  /-- Art. 2(2)(g), second indent: local flight instruction not crossing international
      borders. -/
  localInstructionNoBorder : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): where the flight is with respect to the territory of the Member States. -/
inductive Route where
  /-- Within the territory. -/
  | within
  /-- Into the territory. -/
  | into
  /-- Out of the territory. -/
  | outOf
  /-- Over the territory, without landing or take-off there (Arts. 6(4), 8(2)). -/
  | overflight
  /-- Not touching the territory of a Member State. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(2)(a) to (f): complete exclusions (Assumption 1). -/
def fullyExcluded (a : Aircraft) : Bool :=
  a.stateAircraft || (a.kind == .model && decide (a.mtom < 20)) || a.kind == .footLaunched ||
    a.kind == .captiveBalloon || a.kind == .kite || a.kind == .parachute

/-- Art. 2(2)(g): aircraft (gliders included) under 500 kg MTOM, and microlights, used
    non-commercially or for local flight instruction without crossing borders, are exempt from
    the war and terrorism obligations only (Assumptions 2 and 3). -/
def warTerrorExempt (a : Aircraft) (op : Operation) : Bool :=
  (decide (a.mtom < 500) || a.kind == .microlight) &&
    (!op.commercial || op.localInstructionNoBorder)

/-- Art. 2(1), (2), (4): the flight is within the scope of the Regulation. -/
def inScope (a : Aircraft) (r : Route) (gibraltarAirport : Bool) : Bool :=
  r != .outside && !gibraltarAirport && !fullyExcluded a

/-- Art. 2(2)(b): a model aircraft of 20 kg or more is within scope. -/
theorem heavy_model_in_scope (a : Aircraft) (hk : a.kind = .model) (hs : a.stateAircraft = false)
    (hm : 20 ≤ a.mtom) (r : Route) (hr : r ≠ .outside) : inScope a r false = true := by
  have : ¬ a.mtom < 20 := by omega
  simp [inScope, fullyExcluded, hk, hs, this, hr]

/-- Art. 2(2)(g): commercial operations other than local instruction are never exempt. -/
theorem commercial_not_exempt (a : Aircraft) (op : Operation) (hc : op.commercial = true)
    (hi : op.localInstructionNoBorder = false) : warTerrorExempt a op = false := by
  simp [warTerrorExempt, hc, hi]

/-- Art. 2(2)(g): a glider of 500 kg or more is not exempt. -/
theorem heavy_glider_not_exempt (a : Aircraft) (hk : a.kind = .glider) (hm : 500 ≤ a.mtom)
    (op : Operation) : warTerrorExempt a op = false := by
  have : ¬ a.mtom < 500 := by omega
  simp [warTerrorExempt, hk, this]

/-! ## Definitions (Art. 3) -/

/-- Art. 3(a) and (b), with Art. 6(4): a non-Community air carrier, or an aircraft operator using
    an aircraft registered outside the Union (Assumption 7). -/
def nonCommunity (o : Operator) (a : Aircraft) : Bool :=
  if o.isAirCarrier then !o.isUnionCarrier else !a.registeredInUnion

/-- Art. 3(c): the operator is the person in whose name the aircraft is registered unless that
    person proves that another person is the operator. -/
def presumedOperator (registered : String) (provenOther : Option String) : String :=
  provenOther.getD registered

/-- Art. 3(g) and (h): the role of a person on board. -/
inductive Role where
  /-- On-duty member of the flight crew. -/
  | flightCrewOnDuty
  /-- On-duty member of the cabin crew. -/
  | cabinCrewOnDuty
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(g) and (h): a person affected by a flight. -/
structure Person where
  /-- Art. 3(g): on the flight. -/
  onFlight : Bool
  /-- Art. 3(g): with the consent of the air carrier or aircraft operator. -/
  consent : Bool
  /-- Art. 3(g) and (h): the role on board. -/
  role : Role
  /-- C-6/14: carried under a contract between the carrier and the person's employer. -/
  contractWithEmployer : Bool
  deriving DecidableEq, Repr

/-- Art. 3(g) and (h): an on-duty crew member. -/
def Person.onDutyCrew (p : Person) : Bool := p.role != .other

/-- Art. 3(g): any person on a flight with the consent of the carrier or operator, excluding
    on-duty flight and cabin crew. -/
def Person.isPassenger (p : Person) : Bool := p.onFlight && p.consent && !p.onDutyCrew

/-- Art. 3(h): any person other than passengers and on-duty crew. -/
def Person.isThirdParty (p : Person) : Bool := !p.isPassenger && !p.onDutyCrew

/-- Art. 3(g) and (h): no person is both a passenger and a third party. -/
theorem passenger_not_thirdParty (p : Person) :
    !(p.isPassenger && p.isThirdParty) = true := by
  cases h : p.isPassenger <;> simp [Person.isThirdParty, h]

/-- Art. 3(g), C-6/14, point 1: an occupant who is not on-duty crew, carried with the carrier's
    consent under a contract with the employer, is a passenger. -/
theorem c6_14 (p : Person) (hf : p.onFlight = true) (hc : p.consent = true)
    (hr : p.role = .other) (_he : p.contractWithEmployer = true) : p.isPassenger = true := by
  simp [Person.isPassenger, Person.onDutyCrew, hf, hc, hr]

/-! ## Risks (Art. 4) -/

/-- Art. 4(1): the risks to be insured. -/
inductive Risk where
  /-- Art. 4(1), first sentence: aviation-specific liability in general. -/
  | ordinary
  /-- Art. 4(1): acts of war. -/
  | war
  /-- Art. 4(1): terrorism. -/
  | terrorism
  /-- Art. 4(1): hijacking. -/
  | hijacking
  /-- Art. 4(1): acts of sabotage. -/
  | sabotage
  /-- Art. 4(1): unlawful seizure of aircraft. -/
  | unlawfulSeizure
  /-- Art. 4(1): civil commotion. -/
  | civilCommotion
  deriving DecidableEq, Repr

/-- Art. 4(1), with Art. 2(2)(g): the risks to be covered; war and terrorism drop out for exempt
    flights (Assumption 3). -/
def requiredRisks (exempt : Bool) : List Risk :=
  if exempt then [.ordinary, .hijacking, .sabotage, .unlawfulSeizure, .civilCommotion]
  else [.ordinary, .war, .terrorism, .hijacking, .sabotage, .unlawfulSeizure, .civilCommotion]

/-- Art. 4(1): without the Art. 2(2)(g) exemption, war and terrorism must be insured. -/
theorem war_required : Risk.war ∈ requiredRisks false ∧ Risk.terrorism ∈ requiredRisks false := by
  decide

/-- Art. 4(1) and Art. 2(2)(g): hijacking stays required even for exempt flights. -/
theorem hijacking_always (e : Bool) : Risk.hijacking ∈ requiredRisks e := by
  cases e <;> decide

/-- Art. 4(2): how the aircraft is at the operator's disposal. -/
inductive Disposal where
  /-- Ownership. -/
  | ownership
  /-- Any form of lease agreement. -/
  | lease
  /-- Joint or franchise operations. -/
  | jointOrFranchise
  /-- Code-sharing. -/
  | codeShare
  /-- Any other agreement of the same nature. -/
  | otherAgreement
  deriving DecidableEq, Repr

/-! ## Passengers, baggage and cargo (Art. 6) -/

/-- Art. 6(1) to (3): the minimum amounts, in hundredths of an SDR; amendable by delegated act
    under Art. 6(5). -/
structure Art6Limits where
  /-- Art. 6(1): per passenger. -/
  passenger : Nat
  /-- Art. 6(1): the floor for a national lower level, per passenger. -/
  passengerFloor : Nat
  /-- Art. 6(2): baggage, per passenger, in commercial operations. -/
  baggage : Nat
  /-- Art. 6(3): cargo, per kilogram, in commercial operations. -/
  cargoPerKg : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1) to (3) as amended by Delegated Regulation 2020/1118: 250 000, 100 000, 1 288 and
    22 SDR. -/
def current : Art6Limits := ⟨sdr 250000, sdr 100000, sdr 1288, sdr 22⟩

/-- Art. 6(1): the MTOM limit, in kilograms, for a national lower level (2 700 kg or less). -/
def lowerLevelMtom : Nat := 2700

/-- Art. 6(1): the national lower level may apply: non-commercial operation, MTOM of 2 700 kg or
    less. -/
def lowerLevelEligible (a : Aircraft) (op : Operation) : Bool :=
  !op.commercial && decide (a.mtom ≤ lowerLevelMtom)

/-- Art. 6(1): the minimum passenger cover, given the national lower level, if any; a national
    level below the floor or above the general minimum is disregarded. -/
def passengerMinimum (lim : Art6Limits) (a : Aircraft) (op : Operation) (national : Option Nat) :
    Nat :=
  match national with
  | some l =>
    if lowerLevelEligible a op && decide (lim.passengerFloor ≤ l) && decide (l ≤ lim.passenger)
    then l else lim.passenger
  | none => lim.passenger

/-- Art. 6(2): the minimum baggage cover per passenger. -/
def baggageMinimum (lim : Art6Limits) (op : Operation) : Nat :=
  if op.commercial then lim.baggage else 0

/-- Art. 6(3): the minimum cargo cover per kilogram. -/
def cargoMinimum (lim : Art6Limits) (op : Operation) : Nat :=
  if op.commercial then lim.cargoPerKg else 0

/-- Art. 6(3): the cargo cover for a consignment of `kg` kilograms. -/
def cargoCover (lim : Art6Limits) (op : Operation) (kg : Nat) : Nat := cargoMinimum lim op * kg

/-- Art. 6(1): the passenger minimum lies between the floor and the general minimum. -/
theorem passengerMinimum_bounds (lim : Art6Limits) (h : lim.passengerFloor ≤ lim.passenger)
    (a : Aircraft) (op : Operation) (n : Option Nat) :
    lim.passengerFloor ≤ passengerMinimum lim a op n ∧ passengerMinimum lim a op n ≤ lim.passenger := by
  unfold passengerMinimum
  cases n with
  | none => exact ⟨h, Nat.le_refl _⟩
  | some l =>
    by_cases hc : (lowerLevelEligible a op && decide (lim.passengerFloor ≤ l) &&
        decide (l ≤ lim.passenger)) = true
    · simp only [hc, ite_true]
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact ⟨hc.1.2, hc.2⟩
    · simp only [hc]
      exact ⟨h, Nat.le_refl _⟩

/-- Art. 6(1): commercial operations always need the full 250 000 SDR. -/
theorem commercial_full_passenger (a : Aircraft) (op : Operation) (hc : op.commercial = true)
    (n : Option Nat) : passengerMinimum current a op n = sdr 250000 := by
  cases n <;> simp [passengerMinimum, lowerLevelEligible, hc, current]

/-- Art. 6(1): above 2 700 kg the full 250 000 SDR applies. -/
theorem heavy_full_passenger (a : Aircraft) (hm : 2700 < a.mtom) (op : Operation)
    (n : Option Nat) : passengerMinimum current a op n = sdr 250000 := by
  have : ¬ a.mtom ≤ 2700 := by omega
  cases n <;> simp [passengerMinimum, lowerLevelEligible, lowerLevelMtom, this, current]

/-- Art. 6(2) and (3): no baggage or cargo minimum outside commercial operations. -/
theorem noncommercial_no_baggage_cargo (lim : Art6Limits) (op : Operation)
    (hc : op.commercial = false) : baggageMinimum lim op = 0 ∧ cargoMinimum lim op = 0 := by
  simp [baggageMinimum, cargoMinimum, hc]

/-- Art. 6(3): the cargo cover grows with the mass of the cargo. -/
theorem cargoCover_mono (lim : Art6Limits) (op : Operation) {a b : Nat} (h : a ≤ b) :
    cargoCover lim op a ≤ cargoCover lim op b :=
  Nat.mul_le_mul_left _ h

/-- Art. 6(4): paragraphs 1 to 3 apply unless the flight is an overflight by a non-Community air
    carrier or by an operator of an aircraft registered outside the Union. -/
def art6Applies (o : Operator) (a : Aircraft) (r : Route) : Bool :=
  !(r == .overflight && nonCommunity o a)

/-! ## Third parties (Art. 7) -/

/-- Helper for Art. 7(1): 1 if an MTOM of `m` kilograms reaches the lower bound `t` of a
    category, else 0. -/
def reached (t m : Nat) : Nat := if t ≤ m then 1 else 0

/-- Helper for Art. 7(1): `reached` is monotone in the MTOM. -/
theorem reached_mono (t : Nat) {a b : Nat} (h : a ≤ b) : reached t a ≤ reached t b := by
  unfold reached; split <;> split <;> omega

/-- Helper for Art. 7(1): `reached` is 0 or 1. -/
theorem reached_le (t m : Nat) : reached t m ≤ 1 := by
  unfold reached; split <;> omega

/-- Art. 7(1): the MTOM category (1 to 10) of an aircraft of `mtom` kilograms: one plus the number
    of category limits (500, 1 000, 2 700, 6 000, 12 000, 25 000, 50 000, 200 000 and 500 000 kg)
    it reaches, since each row of the table reads "less than" its limit. -/
def category (mtom : Nat) : Nat :=
  1 + reached 500 mtom + reached 1000 mtom + reached 2700 mtom + reached 6000 mtom +
    reached 12000 mtom + reached 25000 mtom + reached 50000 mtom + reached 200000 mtom +
    reached 500000 mtom

/-- Art. 7(1): the minimum insurance of category `k`, in whole SDR: 0,75, 1,5, 3, 7, 18, 80, 150,
    300, 500 and 700 million SDR. -/
def categorySdr (k : Nat) : Nat :=
  if k ≤ 1 then 750000
  else if k ≤ 2 then 1500000
  else if k ≤ 3 then 3000000
  else if k ≤ 4 then 7000000
  else if k ≤ 5 then 18000000
  else if k ≤ 6 then 80000000
  else if k ≤ 7 then 150000000
  else if k ≤ 8 then 300000000
  else if k ≤ 9 then 500000000
  else 700000000

/-- Art. 7(1): the minimum insurance of category `k`, in hundredths of an SDR. -/
def categoryMinimum (k : Nat) : Nat := sdr (categorySdr k)

/-- Art. 7(1): the minimum third-party cover per accident for an aircraft of `mtom` kilograms
    (Assumption 4). -/
def thirdPartyMinimum (mtom : Nat) : Nat := categoryMinimum (category mtom)

/-- Art. 7(1): every aircraft falls in one of the ten categories. -/
theorem category_range (m : Nat) : 1 ≤ category m ∧ category m ≤ 10 := by
  unfold category
  have := reached_le 500 m; have := reached_le 1000 m; have := reached_le 2700 m
  have := reached_le 6000 m; have := reached_le 12000 m; have := reached_le 25000 m
  have := reached_le 50000 m; have := reached_le 200000 m; have := reached_le 500000 m
  omega

/-- Art. 7(1): a heavier aircraft never falls in a lower category. -/
theorem category_mono {a b : Nat} (h : a ≤ b) : category a ≤ category b := by
  unfold category
  have := reached_mono 500 h; have := reached_mono 1000 h; have := reached_mono 2700 h
  have := reached_mono 6000 h; have := reached_mono 12000 h; have := reached_mono 25000 h
  have := reached_mono 50000 h; have := reached_mono 200000 h; have := reached_mono 500000 h
  omega

/-- Art. 7(1): the category boundaries are those of the table: 499 kg is category 1, 500 kg
    category 2, and so on up to 500 000 kg, category 10. -/
theorem category_boundaries :
    category 499 = 1 ∧ category 500 = 2 ∧ category 999 = 2 ∧ category 1000 = 3 ∧
      category 2699 = 3 ∧ category 2700 = 4 ∧ category 5999 = 4 ∧ category 6000 = 5 ∧
      category 11999 = 5 ∧ category 12000 = 6 ∧ category 24999 = 6 ∧ category 25000 = 7 ∧
      category 49999 = 7 ∧ category 50000 = 8 ∧ category 199999 = 8 ∧ category 200000 = 9 ∧
      category 499999 = 9 ∧ category 500000 = 10 := by
  decide

/-- Helper for Art. 7(1): from category 10 upward the amount is 700 million SDR. -/
theorem categorySdr_top (k : Nat) (h : 10 ≤ k) : categorySdr k = 700000000 := by
  unfold categorySdr
  repeat' split
  all_goals first | rfl | omega

/-- Helper for Art. 7(1): no category requires more than 700 million SDR. -/
theorem categorySdr_le (k : Nat) : categorySdr k ≤ 700000000 := by
  unfold categorySdr
  repeat' split
  all_goals omega

/-- Helper for Art. 7(1): monotonicity on the categories 0 to 10, checked case by case. -/
theorem categorySdr_mono_table :
    ∀ j, j < 11 → ∀ k, k < 11 → j ≤ k → categorySdr j ≤ categorySdr k := by
  decide

/-- Art. 7(1): the minimum grows with the category. -/
theorem categorySdr_mono {j k : Nat} (h : j ≤ k) : categorySdr j ≤ categorySdr k := by
  by_cases hk : k < 11
  · exact categorySdr_mono_table j (by omega) k hk h
  · rw [categorySdr_top k (by omega)]; exact categorySdr_le j

/-- Art. 7(1): each category requires strictly more than the one below. -/
theorem categorySdr_strict : ∀ k, k < 10 → 1 ≤ k → categorySdr k < categorySdr (k + 1) := by
  decide

/-- Art. 7(1): the minimum, in hundredths of an SDR, grows with the category. -/
theorem categoryMinimum_mono {j k : Nat} (h : j ≤ k) : categoryMinimum j ≤ categoryMinimum k :=
  Nat.mul_le_mul_left _ (categorySdr_mono h)

/-- Art. 7(1): the third-party minimum is monotone in the MTOM. -/
theorem thirdPartyMinimum_mono {a b : Nat} (h : a ≤ b) :
    thirdPartyMinimum a ≤ thirdPartyMinimum b :=
  categoryMinimum_mono (category_mono h)

/-- Art. 7(1): the minimum lies between 0,75 and 700 million SDR. -/
theorem thirdPartyMinimum_bounds (m : Nat) :
    sdr 750000 ≤ thirdPartyMinimum m ∧ thirdPartyMinimum m ≤ sdr 700000000 := by
  have h1 : categorySdr 1 ≤ categorySdr (category m) := categorySdr_mono (category_range m).1
  have h2 : categorySdr (category m) ≤ 700000000 := categorySdr_le _
  have e1 : categorySdr 1 = 750000 := rfl
  unfold thirdPartyMinimum categoryMinimum sdr
  omega

/-- Art. 7(1): within a category the minimum does not change, so it is not strictly monotone in
    the MTOM (counterexample: 1 kg and 499 kg). -/
theorem thirdPartyMinimum_not_strict : thirdPartyMinimum 1 = thirdPartyMinimum 499 := by decide

/-- Art. 6(1) and Art. 7(1): the two thresholds do not coincide. An aircraft of exactly 2 700 kg
    may have the lower national passenger level, yet falls in category 4 (7 million SDR), not
    category 3. -/
theorem boundary_2700 :
    category 2700 = 4 ∧ category 2699 = 3 ∧
      lowerLevelEligible ⟨.other, false, 2700, true⟩ ⟨false, false⟩ = true := by
  decide

/-- Art. 7(1), second subparagraph: how war and terrorism risks are insured. -/
inductive Basis where
  /-- Per accident. -/
  | perAccident
  /-- On an aggregate basis. -/
  | aggregate
  deriving DecidableEq, Repr

/-- Art. 7(1), second subparagraph: the aggregate basis is allowed only when per-accident cover
    for war or terrorism is not available. -/
def warTerrorBasisOk (perAccidentAvailable : Bool) (b : Basis) : Bool :=
  b == .perAccident || !perAccidentAvailable

/-! ## Compliance (Arts. 4, 6 and 7) -/

/-- Arts. 2 to 7: a flight and the facts that determine the insurance requirements. -/
structure Flight where
  /-- Art. 3(a) to (c): who operates. -/
  undertaking : Operator
  /-- Art. 3(f): the aircraft. -/
  aircraft : Aircraft
  /-- Art. 3(i), Art. 2(2)(g): the use made of it. -/
  operation : Operation
  /-- Art. 2(1): the route. -/
  route : Route
  /-- Art. 2(4): to or from Gibraltar airport. -/
  gibraltarAirport : Bool
  /-- Art. 4(2): how the aircraft is at the operator's disposal. -/
  disposal : Disposal
  deriving Repr

/-- Arts. 4, 6 and 7: the cover held for the flight, amounts in hundredths of an SDR. -/
structure Policy where
  /-- Art. 6(1): per passenger. -/
  perPassenger : Nat
  /-- Art. 6(2): baggage per passenger. -/
  baggagePerPassenger : Nat
  /-- Art. 6(3): cargo per kilogram. -/
  cargoPerKg : Nat
  /-- Art. 7(1): third parties, per accident or in the aggregate. -/
  thirdParty : Nat
  /-- Art. 7(1): the basis on which war and terrorism are insured. -/
  warTerrorBasis : Basis
  /-- Art. 4(1): the risks covered. -/
  risks : List Risk
  deriving Repr

/-- Art. 6: the passenger, baggage and cargo cover is sufficient, or Art. 6(4) disapplies it. -/
def art6Ok (lim : Art6Limits) (f : Flight) (national : Option Nat) (p : Policy) : Bool :=
  !art6Applies f.undertaking f.aircraft f.route ||
    (decide (passengerMinimum lim f.aircraft f.operation national ≤ p.perPassenger) &&
      decide (baggageMinimum lim f.operation ≤ p.baggagePerPassenger) &&
      decide (cargoMinimum lim f.operation ≤ p.cargoPerKg))

/-- Art. 7(1): the third-party cover reaches the table amount (Assumption 4). -/
def art7Ok (f : Flight) (p : Policy) : Bool := decide (thirdPartyMinimum f.aircraft.mtom ≤ p.thirdParty)

/-- Art. 4(1), Art. 2(2)(g) and Art. 7(1): the required risks are covered, war and terrorism on a
    per-accident basis unless that is unavailable. -/
def art4Ok (f : Flight) (perAccidentAvailable : Bool) (p : Policy) : Bool :=
  let exempt := warTerrorExempt f.aircraft f.operation
  (requiredRisks exempt).all (fun r => p.risks.contains r) &&
    (exempt || warTerrorBasisOk perAccidentAvailable p.warTerrorBasis)

/-- Arts. 2, 4, 6 and 7: the flight complies with the insurance requirements; flights outside
    scope comply trivially. Art. 4(2): the result does not depend on `f.disposal`. -/
def compliant (lim : Art6Limits) (f : Flight) (national : Option Nat) (perAccidentAvailable : Bool)
    (p : Policy) : Bool :=
  !inScope f.aircraft f.route f.gibraltarAirport ||
    (art6Ok lim f national p && art7Ok f p && art4Ok f perAccidentAvailable p)

/-- Art. 4(2): the disposal basis (ownership, lease, code-share and so on) makes no difference. -/
theorem compliant_disposal (lim : Art6Limits) (f : Flight) (d : Disposal) (n : Option Nat)
    (av : Bool) (p : Policy) :
    compliant lim { f with disposal := d } n av p = compliant lim f n av p := rfl

/-- Art. 6(4) and Art. 7(1): on a pure overflight by a non-Community air carrier, Art. 6 is
    disapplied but the third-party table still binds. -/
theorem overflight_art7_still_applies (lim : Art6Limits) (f : Flight) (n : Option Nat)
    (av : Bool) (p : Policy) (hr : f.route = .overflight)
    (hn : nonCommunity f.undertaking f.aircraft = true)
    (hs : inScope f.aircraft f.route f.gibraltarAirport = true)
    (low : p.thirdParty < thirdPartyMinimum f.aircraft.mtom) :
    art6Ok lim f n p = true ∧ compliant lim f n av p = false := by
  have h7 : art7Ok f p = false := by
    simp only [art7Ok, decide_eq_false_iff_not]; omega
  constructor
  · simp [art6Ok, art6Applies, hr, hn]
  · simp [compliant, hs, h7]

/-! ## Compliance evidence and enforcement (Arts. 5 and 8) -/

/-- Art. 5(2): which Member State is concerned. -/
inductive Concerned where
  /-- The State that granted the operating licence of the Community air carrier. -/
  | licensingState
  /-- The State where the operator's aircraft is registered. -/
  | stateOfRegistration
  /-- The State to or from which the flights are operated. -/
  | stateOfFlights
  deriving DecidableEq, Repr

/-- Art. 5(2): the Member State concerned (Assumption 6). -/
def memberStateConcerned (o : Operator) (a : Aircraft) : Concerned :=
  if o.isAirCarrier then
    if o.isUnionCarrier then .licensingState else .stateOfFlights
  else if a.registeredInUnion then .stateOfRegistration else .stateOfFlights

/-- Art. 5(4): one deposit suffices for all Member States for Community air carriers and
    operators of aircraft registered in the Union. -/
def depositSufficesEverywhere (o : Operator) (a : Aircraft) : Bool :=
  if o.isAirCarrier then o.isUnionCarrier else a.registeredInUnion

/-- Art. 5(2) and (4): a single deposit suffices exactly when the State concerned is not chosen by
    the flights. -/
theorem deposit_iff (o : Operator) (a : Aircraft) :
    depositSufficesEverywhere o a = !(memberStateConcerned o a == .stateOfFlights) := by
  unfold depositSufficesEverywhere memberStateConcerned
  split <;> (try split) <;> simp_all

/-- Art. 8(5) and (6): sanctions named in the Regulation. -/
inductive Sanction where
  /-- Art. 8(5): withdrawal of the operating licence. -/
  | withdrawLicence
  /-- Art. 8(6): refusal of the right to land. -/
  | refuseLanding
  /-- Art. 8(4): any other effective, proportional and dissuasive sanction. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(4) to (6): whether a sanction may be imposed on the undertaking. -/
def sanctionAvailable (o : Operator) (a : Aircraft) : Sanction → Bool
  | .withdrawLicence => o.isUnionCarrier
  | .refuseLanding => nonCommunity o a
  | .other => true

/-- Art. 8(5) and (6): licence withdrawal and refusal of landing never both apply to the same
    air carrier. -/
theorem sanctions_exclusive (o : Operator) (a : Aircraft) (h : o.isAirCarrier = true) :
    !(sanctionAvailable o a .withdrawLicence && sanctionAvailable o a .refuseLanding) = true := by
  cases hu : o.isUnionCarrier <;> simp [sanctionAvailable, nonCommunity, h, hu]

/-- Art. 8(2): on overflights without landing or take-off, and on stops for non-traffic purposes,
    by non-Community carriers or aircraft registered outside the Union, the State concerned may
    request evidence. -/
def mayRequestOverflightEvidence (o : Operator) (a : Aircraft) (r : Route) (nonTrafficStop : Bool) :
    Bool :=
  (r == .overflight || nonTrafficStop) && nonCommunity o a

/-- Art. 8(7): an aircraft may take off only if the Member State is satisfied or evidence of
    adequate cover has been produced. -/
def mayTakeOff (stateSatisfied evidenceProduced : Bool) : Bool :=
  stateSatisfied || evidenceProduced

/-- Art. 8(7): an unsatisfied State must hold the aircraft until evidence is produced. -/
theorem no_takeoff_without_evidence : mayTakeOff false false = false := rfl

/-! ## Non-vacuity -/

/-- Art. 7(1), category 8: an A320 (78 000 kg) registered in a Member State. -/
def a320 : Aircraft := ⟨.other, false, 78000, true⟩

/-- Art. 3(b): a Community air carrier. -/
def unionCarrier : Operator := ⟨true, .memberState⟩

/-- Arts. 4, 6 and 7, non-vacuity: a realistic policy satisfies every requirement for an A320
    flight. -/
theorem nonvacuous :
    compliant current ⟨unionCarrier, a320, ⟨true, false⟩, .within, false, .lease⟩ none true
      ⟨sdr 250000, sdr 1288, sdr 22, sdr 300000000, .perAccident,
        [.ordinary, .war, .terrorism, .hijacking, .sabotage, .unlawfulSeizure, .civilCommotion]⟩
      = true := by
  decide

end EuLaw.Aviation.AirCarrierInsurance
