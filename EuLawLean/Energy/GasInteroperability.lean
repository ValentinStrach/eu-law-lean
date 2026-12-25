import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.GasBalancing
import EuLawLean.Energy.CapacityAllocation2017

/-!
# Gas interoperability and data exchange network code: Commission Regulation (EU) 2015/703

Commission Regulation (EU) 2015/703 of 30 April 2015 establishing a network code on
interoperability and data exchange rules, OJ L 113, 1.5.2015, p. 13. ELI
<http://data.europa.eu/eli/reg/2015/703/oj>, CELEX 32015R0703.

## Version used

Original text (32015R0703), read on EUR-Lex on 25 December 2026, status "In force". EUR-Lex
lists no consolidated version and no amending act. 26 articles, none deleted, one Annex
(conversion factors between reference conditions).

## Checked figures and rules

* Art. 1(2), (3): application at interconnection points, optionally at third-country entry
  and exit points by national decision, not while a Member State holds an Art. 49 derogation
  unless the Member States agree otherwise; Art. 17 also at other points where gas quality is
  measured.
* Art. 2: the lesser rule (the lower of the two processed quantities), the steering difference
  (scheduled minus measured), the exceptional event (unplanned, not reasonably controllable or
  preventable, capacity reduction for a limited period).
* Art. 3: the seven mandatory terms of an interconnection agreement, Arts. 6 to 12.
* Art. 4(2): consultation on the matching, allocation and exceptional event rules at least two
  months before conclusion; Art. 4(3): communication to the regulatory authority and ENTSOG
  within 10 days.
* Art. 5: the ENTSOG template dates 30 June, 31 August, 31 October and 31 December 2015, and
  the template as default for the terms of Arts. 6 to 10 the operators fail to agree on.
* Art. 6(1)(c): the operator of the flow control equipment steers the flow by default;
  Art. 6(2): a decision for each hour of the gas day; Art. 6(4): three grounds to alter a flow.
* Art. 7(3): the eleven minimum measurement principles; Art. 7(4): default responsibility of
  the operator in control of the measurement equipment and the standard EN 1776.
* Art. 8(2)(a), (b), (d): identical confirmed quantities for each pair of network users, a
  matching rule other than the lesser rule only if published with at least two months for
  comments, the whole matching process at most two hours; Art. 8(4)(b): the seven harmonised
  data items; Art. 8(5): the lesser rule, the flow control operator as matching operator, and
  the 45, 90 and 120 minute steps by default.
* Art. 9(2), (3): the operational balancing account by default, allocations equal to the
  confirmed quantities, and on reaching the account limits either an extension or a
  proportional allocation on the measured quantity; Art. 9(4): other rules with two months of
  comments.
* Art. 10(1), (2): oral communication in English followed by an electronic written
  confirmation by default; who is told what.
* Art. 11: the minimum content of the dispute settlement mechanism, the New York Convention
  for arbitration, Regulations 44/2001 and 593/2008 failing agreement. Art. 12: the amendment
  process.
* Art. 13: bar (absolute or gauge stated), degree Celsius, m3, kWh/m3 for GCV and Wobbe index,
  kWh for energy; volume reference conditions 0 degrees Celsius and 1,01325 bar(a) (101 325 Pa),
  combustion reference temperature 25 degrees Celsius; Art. 13(3) the derogation for a Member
  State connected to only one other Member State.
* Art. 14 and the Annex: additional units, conversion on the actual gas composition or, failing
  that, by the eighteen Annex factors (EN ISO 13443), all checked.
* Art. 15(2): the 12-month sequence of five actions on gas quality restrictions. Art. 16:
  hourly publication of the Wobbe index and GCV. Art. 17: the recipients of gas quality
  variation information. Art. 18: the biennial ten-year outlook from the TYNDP of 2017.
* Art. 19: odourisation restrictions: agreement within six months, then a plan within the
  following 12 months, approval within six months of submission, failing which a shift to
  non-odourised cross-border flows within at most four years.
* Arts. 20 to 23: counterparties, the three types of data exchange with AS4, HTTP/S-SOAP and
  HTTP/S, Edig@s-XML or an ENTSOG equivalent, internet; security and availability duties;
  continuation of solutions in place on 21 May 2015.
* Art. 25: TSO information by 31 July 2016, ENTSOG monitoring by 30 September 2016.
* Art. 26: entry into force on the twentieth day following publication (1 May 2015, so
  21 May 2015), application from 1 May 2016 without prejudice to Art. 5.

Links with other modules: Art. 2 incorporates the definitions of Art. 3 of Regulation (EU)
No 312/2014 and Art. 20(2) its data exchange requirements; the module proves that Regulation
entered into force first (`EuLaw.Energy.GasBalancing.entryDate`). The entry into force rule
coincides with the twentieth-day rule of Regulation (EU) 2017/459
(`EuLaw.Energy.CapacityAllocation2017.entryOn`). Art. 9(4) and Art. 8(2)(b) are proved to
impose the same comment period.

## Assumptions

* Quantities of gas are natural numbers in kWh (Art. 13(2)(e)); signed quantities (steering
  difference, operational balancing account) are integers. The sign convention of the account
  (a positive balance meaning more gas scheduled than measured) is not fixed by the text.
* The proportional allocation of Art. 9(3) is read as measured quantity times the user's
  confirmed share, rounded down.
* Times within the nomination cycle are whole minutes from its start; "within 45 minutes" and
  similar limits are inclusive.
* "At least two months" (Arts. 4(2), 8(2)(b), 9(4)) is computed with `Date.addMonths`.
  "Concluded after the entry into force" (Art. 4(3)) includes the day of entry into force.
* Art. 19(2) "within the following 12 months" is counted from the end of the six-month period.
  Art. 18(1) "every two years" is read as successive outlooks at most two years apart.
* References to repealed acts are read as references to their successors: Regulation (EC)
  No 715/2009 to Regulation (EU) 2024/1789, Directive 2009/73/EC to Directive (EU) 2024/1788,
  Regulation (EU) No 984/2013 to Regulation (EU) 2017/459, Regulation (EU) No 994/2010 to
  Regulation (EU) 2017/1938, Regulation (EC) No 44/2001 to Regulation (EU) No 1215/2012. The
  model keeps the names used in the text of Regulation 2015/703.
* Art. 20(1)(b) is subsumed in point (a) on a literal reading; this is proved.

Not modelled: the content of the ENTSOG template, of the common network operation tools
(Art. 24) and of the long-term outlook (Art. 18(2) to (8)), the regulatory decisions of
Art. 15(3), the change procedure of Art. 21(3), and the conditions of point 2.2.3.1 of Annex I
to Regulation (EC) No 715/2009 (recorded as a Boolean in Art. 8(5)(a)).
-/

namespace EuLaw.Energy.GasInteroperability

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1(2), (3): the facts about a point that decide whether the Regulation applies. -/
structure PointFacts where
  /-- Art. 1(2): the point is an interconnection point. -/
  interconnectionPoint : Bool
  /-- Art. 1(3): one of the two Member States holds a derogation under Art. 49 of Directive
      2009/73/EC. -/
  derogationHeld : Bool
  /-- Art. 1(3): the Member States concerned agreed that the Regulation applies anyway. -/
  memberStatesAgreed : Bool
  /-- Art. 1(2), last sentence: an entry point from or exit point to a third country. -/
  thirdCountryPoint : Bool
  /-- Art. 1(2), last sentence: the national authorities decided to apply the Regulation. -/
  nationalDecision : Bool
  /-- Art. 1(2) and Art. 17(1): another transmission point where gas quality is measured. -/
  qualityMeasured : Bool
deriving DecidableEq, Repr

/-- Art. 1(2), (3): the Regulation applies at an interconnection point, unless a derogation is
    held without agreement of the Member States, and at a third-country point by national
    decision. -/
def PointFacts.inScope (p : PointFacts) : Bool :=
  (p.interconnectionPoint && !(p.derogationHeld && !p.memberStatesAgreed)) ||
  (p.thirdCountryPoint && p.nationalDecision)

/-- Art. 1(2) and Art. 17(1): Art. 17 also applies at other points where gas quality is
    measured. -/
def PointFacts.art17Applies (p : PointFacts) : Bool := p.inScope || p.qualityMeasured

/-- Art. 1(3): at an interconnection point with a derogation and no agreement, the Regulation
    does not apply (unless the point is also an opted-in third-country point). -/
theorem derogation_excludes (p : PointFacts) (h1 : p.derogationHeld = true)
    (h2 : p.memberStatesAgreed = false) (h3 : p.thirdCountryPoint = false) :
    p.inScope = false := by
  simp [PointFacts.inScope, h1, h2, h3]

/-- Art. 1(2): Art. 17 applies wherever the rest of the Regulation applies. -/
theorem inScope_art17 (p : PointFacts) (h : p.inScope = true) : p.art17Applies = true := by
  simp [PointFacts.art17Applies, h]

/-! ## Definitions (Art. 2) -/

/-- Art. 2(c): the lesser rule, the confirmed quantity is the lower of the two processed
    quantities (kWh). -/
def lesserRule (initiating matching : Nat) : Nat := min initiating matching

/-- Art. 2(c): the confirmed quantity never exceeds the initiating side's processed
    quantity. -/
theorem lesserRule_le_left (a b : Nat) : lesserRule a b ≤ a := Nat.min_le_left a b

/-- Art. 2(c): nor the matching side's. -/
theorem lesserRule_le_right (a b : Nat) : lesserRule a b ≤ b := Nat.min_le_right a b

/-- Art. 2(c): the result does not depend on which side initiates. -/
theorem lesserRule_comm (a b : Nat) : lesserRule a b = lesserRule b a := Nat.min_comm a b

/-- Art. 2(c): aligned processed quantities are confirmed as they are. -/
theorem lesserRule_aligned (a : Nat) : lesserRule a a = a := Nat.min_self a

/-- Art. 2(c): the confirmed quantity is one of the two processed quantities. -/
theorem lesserRule_is_one_side (a b : Nat) : lesserRule a b = a ∨ lesserRule a b = b := by
  unfold lesserRule; omega

/-- Art. 2(i): the steering difference, scheduled quantity minus measured quantity (kWh). -/
def steeringDifference (scheduled measured : Nat) : Int := (scheduled : Int) - measured

/-- Art. 2(i): no steering difference when the flow was exactly as scheduled. -/
theorem steering_zero (q : Nat) : steeringDifference q q = 0 := by
  simp [steeringDifference]

/-- Art. 2(a): the elements of an exceptional event. -/
structure EventFacts where
  /-- Art. 2(a): the event was unplanned. -/
  unplanned : Bool
  /-- Art. 2(a): the event was not reasonably controllable or preventable. -/
  notControllable : Bool
  /-- Art. 2(a): it may cause capacity reductions affecting quantity or quality of gas at the
      interconnection point. -/
  mayReduceCapacity : Bool
  /-- Art. 2(a): the effects are for a limited period. -/
  limitedPeriod : Bool
deriving DecidableEq, Repr

/-- Art. 2(a): an exceptional event requires all four elements. -/
def EventFacts.exceptional (e : EventFacts) : Bool :=
  e.unplanned && e.notControllable && e.mayReduceCapacity && e.limitedPeriod

/-- Art. 2(a): planned maintenance is never an exceptional event. -/
theorem planned_not_exceptional (e : EventFacts) (h : e.unplanned = false) :
    e.exceptional = false := by
  simp [EventFacts.exceptional, h]

/-! ## Interconnection agreements (Arts. 3 to 5, 11, 12) -/

/-- Art. 3: the seven terms an interconnection agreement must cover at each interconnection
    point. -/
inductive Term where
  /-- Art. 3(a) and Art. 6: rules for flow control. -/
  | flowControl
  /-- Art. 3(b) and Art. 7: measurement principles for gas quantities and quality. -/
  | measurement
  /-- Art. 3(c) and Art. 8: rules for the matching process. -/
  | matching
  /-- Art. 3(d) and Art. 9: rules for the allocation of gas quantities. -/
  | allocation
  /-- Art. 3(e) and Art. 10: communication procedures in case of exceptional events. -/
  | exceptionalEvents
  /-- Art. 3(f) and Art. 11: settlement of disputes. -/
  | disputes
  /-- Art. 3(g) and Art. 12: amendment process. -/
  | amendment
deriving DecidableEq, Repr

/-- Art. 3: all seven terms. -/
def allTerms : List Term :=
  [.flowControl, .measurement, .matching, .allocation, .exceptionalEvents, .disputes,
   .amendment]

/-- Art. 3: seven mandatory terms. -/
theorem allTerms_length : allTerms.length = 7 := rfl

/-- Art. 3: every term is in the list. -/
theorem mem_allTerms (t : Term) : t ∈ allTerms := by
  cases t <;> simp [allTerms]

/-- Art. 3: the article that details each term (Arts. 6 to 12). -/
def Term.article : Term → Nat
  | .flowControl => 6
  | .measurement => 7
  | .matching => 8
  | .allocation => 9
  | .exceptionalEvents => 10
  | .disputes => 11
  | .amendment => 12

/-- Art. 5(1), (3): the ENTSOG template covers the default terms of Arts. 6 to 10. -/
def Term.coveredByTemplate (t : Term) : Bool := t.article ≤ 10

/-- Art. 4(2): the terms of Art. 3(c), (d) and (e) need prior consultation of network
    users. -/
def Term.needsConsultation : Term → Bool
  | .matching | .allocation | .exceptionalEvents => true
  | _ => false

/-- Where a term of the agreement comes from. -/
inductive TermSource where
  /-- Art. 3: agreed by the adjacent transmission system operators. -/
  | agreed
  /-- Art. 5(3): taken from the ENTSOG template for a term of Arts. 6 to 10 not agreed. -/
  | entsogTemplate
  /-- Art. 11(2): Regulations 44/2001 and 593/2008 apply failing an agreed mechanism. -/
  | statutoryFallback
  /-- No source: the term remains to be agreed (only the amendment process, Art. 12). -/
  | missing
deriving DecidableEq, Repr

/-- Arts. 3, 5(3) and 11(2): the source of a term, given whether the operators agreed on it. -/
def termSource (t : Term) (agreedOn : Bool) : TermSource :=
  if agreedOn then .agreed
  else if t.coveredByTemplate then .entsogTemplate
  else if t = .disputes then .statutoryFallback
  else .missing

/-- Arts. 5(3), 11(2) and 12: the amendment process is the only term the law does not fill
    when the operators fail to agree on it. -/
theorem missing_iff (t : Term) (a : Bool) :
    termSource t a = .missing ↔ (t = .amendment ∧ a = false) := by
  cases t <;> cases a <;> decide

/-- Art. 5(3): a term of Arts. 6 to 10 is always either agreed or taken from the template. -/
theorem template_terms_filled (t : Term) (a : Bool) (h : t.coveredByTemplate = true) :
    termSource t a = .agreed ∨ termSource t a = .entsogTemplate := by
  cases a <;> simp [termSource, h]

/-- Art. 4(2): consultation only concerns terms that the template also covers. -/
theorem consultation_terms_in_template (t : Term) (h : t.needsConsultation = true) :
    t.coveredByTemplate = true := by
  cases t <;> simp_all [Term.needsConsultation, Term.coveredByTemplate, Term.article]

/-- Art. 4(2): network users must be invited to comment at least two months before
    conclusion or amendment. -/
def consultationTimely (invitation conclusion : Date) : Bool :=
  decide (invitation.addMonths 2 ≤ conclusion)

/-- Art. 4(3): the mandatory terms are communicated within 10 days after conclusion or
    amendment (and within 10 days of a request of a competent national authority). -/
def communicationDeadline (concludedOrRequested : Date) : Date :=
  concludedOrRequested.addDays 10

/-- Art. 11(1): the forms a dispute settlement mechanism can take. -/
inductive Mechanism where
  /-- Art. 11(1)(b): a court of jurisdiction. -/
  | court
  /-- Art. 11(1)(b): appointment of experts, institutional or ad hoc. -/
  | experts
  /-- Art. 11(1)(b): arbitration. -/
  | arbitration
deriving DecidableEq, Repr

/-- The instruments named in Art. 11. -/
inductive Instrument where
  /-- Art. 11(1), third subparagraph: the New York Convention of 1958. -/
  | newYorkConvention
  /-- Art. 11(2): Council Regulation (EC) No 44/2001 (jurisdiction). -/
  | reg44_2001
  /-- Art. 11(2): Regulation (EC) No 593/2008 (Rome I, applicable law). -/
  | reg593_2008
deriving DecidableEq, Repr

/-- Art. 11: the instruments that apply by force of the Regulation, given the agreed mechanism
    (`none` when the operators did not agree on one). -/
def instrumentsApplying : Option Mechanism → List Instrument
  | none => [.reg44_2001, .reg593_2008]
  | some .arbitration => [.newYorkConvention]
  | some _ => []

/-- Art. 11(1): the minimum content of the agreed mechanism: applicable law and forum. -/
def mechanismComplete (applicableLaw forumOrExperts : Bool) : Bool :=
  applicableLaw && forumOrExperts

/-- Art. 12(2): failing agreement on the amendment process, the operators may use the
    dispute settlement mechanism of Art. 11. -/
def amendmentRoute (processAgreed : Bool) : String :=
  if processAgreed then "agreed amendment process on written notice (Art. 12(1))"
  else "dispute settlement mechanism (Art. 11)"

/-! ## Flow control (Art. 6) -/

/-- Art. 6(1)(c): the operator steering the flow is the designated one, failing designation
    the operator of the flow control equipment. -/
def steeringTso {α : Type} (designated : Option α) (flowControlOperator : α) : α :=
  designated.getD flowControlOperator

/-- Art. 6(2): an hourly flow decision, quantity in kWh and direction. -/
structure HourlyFlow where
  /-- Art. 6(2): the quantity decided for the hour (kWh). -/
  quantity : Nat
  /-- Art. 6(2): the direction, `true` for the agreed forward direction. -/
  forward : Bool
deriving DecidableEq, Repr

/-- Art. 6(2): a decision exists for each hour of the gas day (`hours` is the length of the
    gas day in hours). -/
def coversGasDay (schedule : List HourlyFlow) (hours : Nat) : Bool := schedule.length == hours

/-- Art. 6(4): the grounds on which an operator may alter quantity or direction. -/
inductive AlterationGround where
  /-- Art. 6(4)(a): national or Union safety legislation. -/
  | safety
  /-- Art. 6(4)(b): Emergency Plans and Preventive Action Plans. -/
  | emergencyPlan
  /-- Art. 6(4)(c): the operator's system is affected by an exceptional event. -/
  | exceptionalEvent
deriving DecidableEq, Repr

/-- Art. 6(4): an alteration is permitted only when needed on at least one ground. -/
def mayAlter (grounds : List AlterationGround) : Bool := !grounds.isEmpty

/-- Art. 6(3)(a), (b): the scheduled flow reflects the matching result (the sum of confirmed
    quantities) and the operational balancing account correction. -/
def scheduledFlow (confirmed : List Nat) (obaCorrection : Int) : Int :=
  (confirmed.foldl (· + ·) 0 : Nat) + obaCorrection

/-! ## Measurement (Art. 7) -/

/-- Art. 7(3): the eleven minimum measurement principles, points (a) to (k). -/
def measurementPrinciples : List String :=
  ["metering station description", "parameters, ranges, errors, frequency, units, standards",
   "calculation of parameters not measured", "error calculation method for energy",
   "data validation", "validation and quality assurance", "data provision",
   "signals and alarms", "correction method", "failure rules", "access and calibration"]

/-- Art. 7(3): eleven points, (a) to (k). -/
theorem measurementPrinciples_length : measurementPrinciples.length = 11 := rfl

/-- Art. 7(1)(b) and 7(4)(a): the operator responsible for the measurement equipment, the
    identified one, failing that the one in control of the equipment. -/
def measurementResponsible {α : Type} (identified : Option α) (inControl : α) : α :=
  identified.getD inControl

/-- Art. 7(1)(a) and 7(4)(b): the applicable measurement standard, the agreed one, failing
    that EN 1776 in the version applicable at the time. -/
def measurementStandard (agreed : Option String) : String := agreed.getD "EN 1776"

/-! ## Matching (Art. 8) -/

/-- Art. 8(2)(b) and 9(4): a rule other than the default must be published and network users
    given at least two months after publication to comment. -/
def commentPeriodOk (published commentsClose : Date) : Bool :=
  decide (published.addMonths 2 ≤ commentsClose)

/-- Art. 8(2)(b): the matching rule in use. -/
inductive MatchingRule where
  /-- Art. 2(c) and 8(5)(a): the lesser rule. -/
  | lesser
  /-- Art. 8(2)(b): another rule, published on `published` with comments closing on
      `commentsClose`. -/
  | other (published commentsClose : Date)
deriving DecidableEq, Repr

/-- Art. 8(2)(b): the lesser rule is always lawful; another rule needs publication and two
    months of comments. -/
def MatchingRule.lawful : MatchingRule → Bool
  | .lesser => true
  | .other p c => commentPeriodOk p c

/-- Art. 8(2)(a): applying the lesser rule gives one confirmed quantity for the pair of network
    users, the same on both sides of the interconnection point. -/
def confirmedPair (initiating matching : Nat) : Nat × Nat :=
  (lesserRule initiating matching, lesserRule matching initiating)

/-- Art. 8(2)(a): identical confirmed quantities on both sides. -/
theorem confirmedPair_identical (a b : Nat) : (confirmedPair a b).1 = (confirmedPair a b).2 :=
  lesserRule_comm a b

/-- Art. 8(5)(a): the lesser rule is the default; its restriction needs both the conditions of
    point 2.2.3.1 of Annex I to Regulation 715/2009 and that it would prevent the offer of firm
    capacity. -/
def lesserRuleRestrictable (annexConditionsMet preventsFirmCapacity : Bool) : Bool :=
  annexConditionsMet && preventsFirmCapacity

/-- Art. 8(2)(c) and 8(5)(b): the two roles in the matching process. -/
inductive Role where
  /-- Art. 2(b): the initiating transmission system operator. -/
  | initiating
  /-- Art. 2(e): the matching transmission system operator. -/
  | matching
deriving DecidableEq, Repr

/-- Art. 8(5)(b): the matching operator, the agreed one, failing that the operator in control
    of the flow control equipment. -/
def matchingTso {α : Type} (agreed : Option α) (flowControlOperator : α) : α :=
  agreed.getD flowControlOperator

/-- Arts. 6(1)(c) and 8(5)(b): absent agreement on both, the operator steering the flow and
    the matching operator are the same, the operator of the flow control equipment. -/
theorem default_steering_is_matching {α : Type} (op : α) :
    steeringTso none op = matchingTso none op := rfl

/-- Art. 8(2)(d): the whole matching process takes at most two hours (minutes). -/
def maxMatchingMinutes : Nat := 120

/-- Art. 8(5)(c): the default limits of the three steps, in minutes from the start of the
    cycle. -/
def defaultStepLimits : List Nat := [45, 90, 120]

/-- Art. 8(5)(c): the times of the three steps, in minutes from the start of the nomination or
    re-nomination cycle. -/
structure MatchingTimeline where
  /-- Art. 8(5)(c)(i): processed quantities sent by the initiating operator. -/
  processedSent : Nat
  /-- Art. 8(5)(c)(ii): confirmed quantities sent by the matching operator. -/
  confirmedSent : Nat
  /-- Art. 8(5)(c)(iii): confirmed quantities sent to users and flow scheduled. -/
  usersInformed : Nat
deriving DecidableEq, Repr

/-- Art. 8(5)(c): the default sequence, steps in order and within 45, 90 and 120 minutes. -/
def MatchingTimeline.defaultOk (t : MatchingTimeline) : Bool :=
  decide (t.processedSent ≤ t.confirmedSent ∧ t.confirmedSent ≤ t.usersInformed ∧
    t.processedSent ≤ 45 ∧ t.confirmedSent ≤ 90 ∧ t.usersInformed ≤ 120)

/-- Art. 8(2)(d): an agreed timetable, steps in order and the whole process within two
    hours. -/
def MatchingTimeline.agreedOk (t : MatchingTimeline) : Bool :=
  decide (t.processedSent ≤ t.confirmedSent ∧ t.confirmedSent ≤ t.usersInformed ∧
    t.usersInformed ≤ maxMatchingMinutes)

/-- Arts. 8(2)(d) and 8(5)(c): the default timetable always respects the two-hour cap. -/
theorem defaultOk_agreedOk (t : MatchingTimeline) (h : t.defaultOk = true) :
    t.agreedOk = true := by
  simp [MatchingTimeline.defaultOk] at h
  simp only [MatchingTimeline.agreedOk, maxMatchingMinutes]
  exact decide_eq_true (by omega)

/-- Art. 8(5)(c): the agreed timetable may be slower in the first steps than the default
    (an agreed 60-minute first step is lawful, though not under the default). -/
theorem agreed_may_differ :
    (MatchingTimeline.mk 60 100 120).agreedOk = true ∧
    (MatchingTimeline.mk 60 100 120).defaultOk = false := by decide

/-- Art. 8(4)(b): the harmonised information of the matching data exchange. -/
inductive MatchingItem where
  /-- Art. 8(4)(b)(i): interconnection point identification. -/
  | pointId
  /-- Art. 8(4)(b)(ii): network user or portfolio identification. -/
  | userId
  /-- Art. 8(4)(b)(iii): counterparty (delivering or receiving party) identification. -/
  | counterpartyId
  /-- Art. 8(4)(b)(iv): start and end time of the flow. -/
  | startEnd
  /-- Art. 8(4)(b)(v): gas day. -/
  | gasDay
  /-- Art. 8(4)(b)(vi): processed and confirmed quantities. -/
  | quantities
  /-- Art. 8(4)(b)(vii): direction of gas flow. -/
  | direction
deriving DecidableEq, Repr

/-- Art. 8(4)(b): the seven minimum items. -/
def requiredItems : List MatchingItem :=
  [.pointId, .userId, .counterpartyId, .startEnd, .gasDay, .quantities, .direction]

/-- Art. 8(4)(b): a message is complete when it contains all seven items. -/
def messageComplete (items : List MatchingItem) : Bool :=
  requiredItems.all (fun i => items.contains i)

/-- Art. 8(4)(b): seven items. -/
theorem requiredItems_length : requiredItems.length = 7 := rfl

/-- Art. 8(4)(b)(v): a message without the gas day is incomplete. -/
theorem no_gasDay_incomplete (items : List MatchingItem) (h : MatchingItem.gasDay ∉ items) :
    messageComplete items = false := by
  simp [messageComplete, requiredItems, h]

/-! ## Allocation (Art. 9) -/

/-- Art. 9(2) and 9(3)(a): the steering difference of the day is allocated to the operational
    balancing account (kWh, signed). -/
def obaAfter (balance : Int) (scheduled measured : Nat) : Int :=
  balance + steeringDifference scheduled measured

/-- Art. 9(3): the account is within its limit when its balance does not exceed the limit in
    absolute value. -/
def withinLimit (balance : Int) (limit : Nat) : Bool := decide (balance.natAbs ≤ limit)

/-- Art. 9(3), second subparagraph: proportional allocation of the measured quantity on the
    confirmed quantities, rounded down. -/
def proportional (measured : Nat) (confirmed : List Nat) : List Nat :=
  let total := confirmed.foldr (· + ·) 0
  confirmed.map (fun c => measured * c / total)

/-- The allocation regime after the account update (Art. 9(3)). -/
inductive AllocationOutcome where
  /-- Art. 9(3)(a): allocations equal the confirmed quantities. -/
  | confirmedQuantities
  /-- Art. 9(3), second subparagraph: limits reached, allocation on the measured quantity. -/
  | proportionalToMeasured
deriving DecidableEq, Repr

/-- Art. 9(3): within the limits, or with limits extended by agreement, the users get their
    confirmed quantities; otherwise a proportional allocation on the measured quantity. -/
def allocationOutcome (newBalance : Int) (limit : Nat) (extensionAgreed : Bool) :
    AllocationOutcome :=
  if withinLimit newBalance limit || extensionAgreed then .confirmedQuantities
  else .proportionalToMeasured

/-- Art. 9(3)(a): the users' allocations, given the outcome. -/
def allocations (o : AllocationOutcome) (measured : Nat) (confirmed : List Nat) : List Nat :=
  match o with
  | .confirmedQuantities => confirmed
  | .proportionalToMeasured => proportional measured confirmed

/-- Art. 9(3)(a): within the account limits, the network users are insulated from the steering
    difference: their allocations are their confirmed quantities whatever was measured. -/
theorem within_limit_confirmed (b : Int) (l : Nat) (e : Bool) (h : withinLimit b l = true)
    (m : Nat) (cs : List Nat) :
    allocations (allocationOutcome b l e) m cs = cs := by
  simp [allocationOutcome, h, allocations]

/-- Helper: a sum of floors is at most the floor of the sum. -/
theorem sum_div_le (m t : Nat) (cs : List Nat) :
    (cs.map (fun c => m * c / t)).foldr (· + ·) 0 ≤ m * (cs.foldr (· + ·) 0) / t := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    simp only [List.map_cons, List.foldr_cons]
    have h1 : m * c / t + m * cs.foldr (· + ·) 0 / t ≤ (m * c + m * cs.foldr (· + ·) 0) / t :=
      Nat.div_add_div_le_add_div
    rw [Nat.mul_add]
    omega

/-- Art. 9(3), second subparagraph: a proportional allocation never allocates more than the
    measured quantity. -/
theorem proportional_le_measured (m : Nat) (cs : List Nat) :
    (proportional m cs).foldr (· + ·) 0 ≤ m := by
  unfold proportional
  have h := sum_div_le m (cs.foldr (· + ·) 0) cs
  by_cases ht : cs.foldr (· + ·) 0 = 0
  · have hz : m * cs.foldr (· + ·) 0 / cs.foldr (· + ·) 0 = 0 := by simp [ht]
    simp only at h ⊢
    omega
  · have hm : m * cs.foldr (· + ·) 0 / cs.foldr (· + ·) 0 = m :=
      Nat.mul_div_cancel m (Nat.pos_of_ne_zero ht)
    simp only at h ⊢
    omega

/-- Art. 9(4) and 8(2)(b): the alternative allocation rule and the alternative matching rule
    are subject to the same publication and comment condition. -/
theorem same_comment_period (p c : Date) :
    MatchingRule.lawful (.other p c) = commentPeriodOk p c := rfl

/-! ## Exceptional events (Art. 10) -/

/-- Art. 10(2): the information items about an exceptional event. -/
inductive EventInfo where
  /-- Art. 10(2)(a): possible impact on quantities and quality transportable. -/
  | impactOnFlow
  /-- Art. 10(2)(b): possible impact on confirmed quantities of network users. -/
  | impactOnConfirmed
  /-- Art. 10(2)(c): expected and actual end of the event. -/
  | endOfEvent
deriving DecidableEq, Repr

/-- Art. 10(2): the recipients of the information. -/
inductive Recipient where
  /-- Art. 10(2): the network users of the affected operator. -/
  | networkUser
  /-- Art. 10(2): the adjacent transmission system operators. -/
  | adjacentTso
deriving DecidableEq, Repr

/-- Art. 10(2): network users get points (b) and (c) if their confirmed quantities may be
    affected; adjacent operators always get points (a) and (c). -/
def infoDue (r : Recipient) (impactOnConfirmed : Bool) : List EventInfo :=
  match r with
  | .networkUser => if impactOnConfirmed then [.impactOnConfirmed, .endOfEvent] else []
  | .adjacentTso => [.impactOnFlow, .endOfEvent]

/-- Art. 10(2): the end of the event is due to everyone who is informed at all. -/
theorem end_always_told (r : Recipient) (i : Bool) (h : infoDue r i ≠ []) :
    EventInfo.endOfEvent ∈ infoDue r i := by
  cases r <;> cases i <;> simp_all [infoDue]

/-- Art. 10(1): the default communication between operators. -/
def defaultCommunication : String :=
  "oral communication in English, followed by an electronic written confirmation"

/-! ## Units (Arts. 13 and 14, Annex) -/

/-- Art. 13(2): the six parameters with a common unit. -/
inductive Parameter where
  /-- Art. 13(2)(a). -/
  | pressure
  /-- Art. 13(2)(b). -/
  | temperature
  /-- Art. 13(2)(c). -/
  | volume
  /-- Art. 13(2)(d): gross calorific value. -/
  | gcv
  /-- Art. 13(2)(e). -/
  | energy
  /-- Art. 13(2)(f). -/
  | wobbe
deriving DecidableEq, Repr

/-- Art. 13(2): the common units. -/
inductive Unit' where
  /-- Art. 13(2)(a): bar. -/
  | bar
  /-- Art. 13(2)(b): degree Celsius. -/
  | degreeCelsius
  /-- Art. 13(2)(c): cubic metre. -/
  | cubicMetre
  /-- Art. 13(2)(d), (f): kWh per cubic metre (on GCV basis). -/
  | kWhPerCubicMetre
  /-- Art. 13(2)(e): kWh (on GCV basis). -/
  | kWh
deriving DecidableEq, Repr

/-- Art. 13(2): the common unit of each parameter. -/
def commonUnit : Parameter → Unit'
  | .pressure => .bar
  | .temperature => .degreeCelsius
  | .volume => .cubicMetre
  | .gcv => .kWhPerCubicMetre
  | .energy => .kWh
  | .wobbe => .kWhPerCubicMetre

/-- Art. 13(2)(d), (f): GCV and Wobbe index share the unit kWh/m3. -/
theorem gcv_wobbe_same_unit : commonUnit .gcv = commonUnit .wobbe := rfl

/-- Art. 13(2), last subparagraph: the parameters for which reference conditions must be
    stated. -/
def Parameter.needsReference : Parameter → Bool
  | .volume | .gcv | .energy | .wobbe => true
  | _ => false

/-- Art. 13(2), second subparagraph: absolute or gauge pressure. -/
inductive PressureBasis where
  /-- bar (a). -/
  | absolute
  /-- bar (g). -/
  | gauge
deriving DecidableEq, Repr

/-- Art. 13(2) and the Annex: reference conditions, temperatures in degrees Celsius and the
    volume reference pressure in pascals (absolute). -/
structure RefConditions where
  /-- Art. 13(2): combustion reference temperature (degrees Celsius). -/
  combustionC : Nat
  /-- Art. 13(2): volume reference temperature (degrees Celsius). -/
  volumeC : Nat
  /-- Art. 13(2): volume reference pressure (Pa, absolute). -/
  volumePa : Nat
deriving DecidableEq, Repr

/-- Art. 13(2): the common reference conditions: combustion 25 degrees Celsius, volume
    0 degrees Celsius and 1,01325 bar(a), that is 101 325 Pa. -/
def commonReference : RefConditions := ⟨25, 0, 101325⟩

/-- Art. 13(2): the checked figures, 25 degrees Celsius for combustion, 0 degrees Celsius and
    1,01325 bar(a) for volume (1 bar = 100 000 Pa, so 101 325 Pa, above 1 bar absolute). -/
theorem common_reference_figures :
    commonReference.combustionC = 25 ∧ commonReference.volumeC = 0 ∧
    commonReference.volumePa = 101325 ∧ 100000 < commonReference.volumePa := by decide

/-- Art. 13(2): a data item exchanged or published by a transmission system operator. -/
structure DataItem where
  /-- Art. 13(2): the parameter. -/
  parameter : Parameter
  /-- Art. 13(1): the unit used. -/
  unit : Unit'
  /-- Art. 13(2), second subparagraph: the stated pressure basis, if any. -/
  pressureBasis : Option PressureBasis
  /-- Art. 13(2), last subparagraph: the stated reference conditions, if any. -/
  reference : Option RefConditions
deriving DecidableEq, Repr

/-- Art. 13(1), (2): an item uses the common unit, states absolute or gauge for a pressure and
    states the reference conditions for volume, GCV, energy and Wobbe index. -/
def DataItem.compliant (d : DataItem) : Bool :=
  d.unit == commonUnit d.parameter &&
  (d.parameter != .pressure || d.pressureBasis.isSome) &&
  (!d.parameter.needsReference || d.reference.isSome)

/-- Art. 13(2): the reference conditions an item must use, the common ones unless the
    derogation of Art. 13(3) applies. -/
def DataItem.referenceOk (d : DataItem) (derogation : Bool) : Bool :=
  match d.reference with
  | none => !d.parameter.needsReference
  | some r => r == commonReference || derogation

/-- Art. 13(3): other reference conditions may continue to be used where a Member State is
    connected to only one other Member State, by agreement and with approval of the regulatory
    authorities. -/
def otherReferenceAllowed (connectedToOnlyOne agreed nraApproved : Bool) : Bool :=
  connectedToOnlyOne && agreed && nraApproved

/-- Art. 13(2): an energy figure without reference conditions is not compliant. -/
theorem energy_needs_reference :
    (DataItem.mk .energy .kWh none none).compliant = false := rfl

/-- Annex: the six pairs of reference conditions (combustion/volume temperature, degrees
    Celsius). -/
inductive RefPair where
  /-- Annex: 25/20 to 25/0. -/
  | p25_20to25_0
  /-- Annex: 25/20 to 15/15. -/
  | p25_20to15_15
  /-- Annex: 25/20 to 0/0. -/
  | p25_20to0_0
  /-- Annex: 25/0 to 15/15. -/
  | p25_0to15_15
  /-- Annex: 25/0 to 0/0. -/
  | p25_0to0_0
  /-- Annex: 15/15 to 0/0. -/
  | p15_15to0_0
deriving DecidableEq, Repr

/-- Annex: the three converted quantities. -/
inductive Quantity where
  /-- Annex: volume-basis real superior (gross) calorific value. -/
  | superiorCV
  /-- Annex: volume-basis real inferior (net) calorific value. -/
  | inferiorCV
  /-- Annex: real Wobbe index. -/
  | wobbe
deriving DecidableEq, Repr

/-- Annex: the conversion factors (EN ISO 13443), in units of 0,0001. -/
def factor : Quantity → RefPair → Nat
  | .superiorCV, .p25_20to25_0 => 10738
  | .superiorCV, .p25_20to15_15 => 10185
  | .superiorCV, .p25_20to0_0 => 10766
  | .superiorCV, .p25_0to15_15 => 9486
  | .superiorCV, .p25_0to0_0 => 10026
  | .superiorCV, .p15_15to0_0 => 10570
  | .inferiorCV, .p25_20to25_0 => 10738
  | .inferiorCV, .p25_20to15_15 => 10176
  | .inferiorCV, .p25_20to0_0 => 10741
  | .inferiorCV, .p25_0to15_15 => 9477
  | .inferiorCV, .p25_0to0_0 => 10003
  | .inferiorCV, .p15_15to0_0 => 10555
  | .wobbe, .p25_20to25_0 => 10736
  | .wobbe, .p25_20to15_15 => 10185
  | .wobbe, .p25_20to0_0 => 10764
  | .wobbe, .p25_0to15_15 => 9487
  | .wobbe, .p25_0to0_0 => 10026
  | .wobbe, .p15_15to0_0 => 10569

/-- Annex: conversion of a value (any integer scale, for example Wh/m3) by the Annex factor,
    rounded down. -/
def convert (q : Quantity) (pr : RefPair) (value : Nat) : Nat := value * factor q pr / 10000

/-- Art. 14: the basis for converting between reference conditions. -/
inductive ConversionBasis where
  /-- Art. 14: the actual gas composition. -/
  | actualComposition
  /-- Art. 14: the Annex factors, when composition data is not available. -/
  | annexFactors
deriving DecidableEq, Repr

/-- Art. 14: actual composition first, the Annex only if composition data is unavailable. -/
def conversionBasis (compositionAvailable : Bool) : ConversionBasis :=
  if compositionAvailable then .actualComposition else .annexFactors

/-- The absolute difference of two natural numbers. -/
def absDiff (a b : Nat) : Nat := (a - b) + (b - a)

/-- Annex: chaining two factors reproduces the direct factor to within one unit of the fourth
    decimal, for every quantity and both chains to 0/0 (via 25/0 and via 15/15), and for
    25/0 to 0/0 via 15/15. -/
theorem annex_consistent (q : Quantity) :
    absDiff (factor q .p25_20to25_0 * factor q .p25_0to0_0) (factor q .p25_20to0_0 * 10000)
      < 10000 ∧
    absDiff (factor q .p25_20to15_15 * factor q .p15_15to0_0) (factor q .p25_20to0_0 * 10000)
      < 10000 ∧
    absDiff (factor q .p25_0to15_15 * factor q .p15_15to0_0) (factor q .p25_0to0_0 * 10000)
      < 10000 := by
  cases q <;> decide

/-- Annex: every conversion to a lower volume reference temperature increases the value
    (factor above 1), except 25/0 to 15/15, which decreases it. -/
theorem factor_above_one (q : Quantity) (pr : RefPair) :
    (10000 < factor q pr) ↔ pr ≠ .p25_0to15_15 := by
  cases q <;> cases pr <;> decide

/-! ## Gas quality and odourisation (Arts. 15 to 19) -/

/-- Art. 15(2): the five actions, to be carried out in sequence. -/
def qualityActions : List String :=
  ["technically feasible options", "joint cost benefit analysis", "implementation time estimate",
   "public consultation", "joint proposal to the regulatory authorities"]

/-- Art. 15(2): five actions, points (a) to (e). -/
theorem qualityActions_length : qualityActions.length = 5 := rfl

/-- Art. 15(2): the actions are due within 12 months of the regulatory requirement. -/
def qualityDeadline (required : Date) : Date := required.addMonths 12

/-- Art. 15(2): the dates of the five actions are in sequence and the last within 12
    months. -/
def qualitySequenceOk (required : Date) (dates : List Date) : Bool :=
  dates.length == 5 &&
  (List.zip dates dates.tail).all (fun p => decide (p.1 ≤ p.2)) &&
  dates.all (fun d => decide (required ≤ d ∧ d ≤ qualityDeadline required))

/-- Art. 16: publication at least once per hour (interval in minutes). -/
def publicationIntervalOk (minutes : Nat) : Bool := decide (0 < minutes ∧ minutes ≤ 60)

/-- Art. 16 and 18(3): the gas quality parameters published hourly and covered by the
    outlook at least. -/
def minimumQualityParameters : List Parameter := [.wobbe, .gcv]

/-- Art. 17(2): the parties that may receive gas quality variation information. -/
inductive QualityRecipient where
  /-- Art. 17(2)(a): a directly connected final customer. -/
  | finalCustomer
  /-- Art. 17(2)(a): a network user acting on behalf of such a final customer. -/
  | networkUserOnBehalf
  /-- Art. 17(2)(b): a directly connected distribution system operator. -/
  | dso
  /-- Art. 17(2)(c): a directly connected storage system operator. -/
  | sso
deriving DecidableEq, Repr

/-- Art. 17(2): eligibility. All must be directly connected (for a DSO, with affected
    customers) and adversely affected; the final-customer limb applies where national rules do
    not foresee a direct contractual arrangement between the operator and its directly
    connected final customers. -/
def eligibleRecipient (r : QualityRecipient) (directlyConnected adverselyAffected
    directContractForeseen : Bool) : Bool :=
  directlyConnected && adverselyAffected &&
  match r with
  | .finalCustomer | .networkUserOnBehalf => !directContractForeseen
  | .dso | .sso => true

/-- Art. 18(1): the outlook horizon, 10 years. -/
def outlookHorizonYears : Nat := 10

/-- Art. 18(1): outlook years, the first with the TYNDP of 2017, then at most two years
    apart. -/
def outlookScheduleOk (years : List Nat) : Bool :=
  years.head? == some 2017 &&
  (List.zip years years.tail).all (fun p => decide (p.1 < p.2 ∧ p.2 ≤ p.1 + 2))

/-- Art. 19(1): the agreement is due within six months of the requirement. -/
def odourAgreementDeadline (required : Date) : Date := required.addMonths 6

/-- Art. 19(2): the detailed plan is due within the following 12 months. -/
def odourPlanDeadline (required : Date) : Date := (odourAgreementDeadline required).addMonths 12

/-- Art. 19(4): the authorities approve within six months of submission. -/
def odourApprovalDeadline (submitted : Date) : Date := submitted.addMonths 6

/-- Art. 19(4): the shift to non-odourised flows is implemented within at most four years. -/
def maxShiftMonths : Nat := 48

/-- The stage reached in the odourisation procedure of Art. 19. -/
inductive OdourOutcome where
  /-- Art. 19(1): agreement within six months, submitted for approval. -/
  | agreement
  /-- Art. 19(3): a solution approved and implemented on its own timeframe. -/
  | approvedSolution
  /-- Art. 19(4): shift to cross-border flows of non-odourised gas, at most four years. -/
  | shiftToNonOdourised
deriving DecidableEq, Repr

/-- Art. 19: the outcome. `agreementEffective` is an agreement within six months that the
    authorities do not find insufficiently effective; `submitted` the date the solutions were
    submitted, if any; `approved` the approval date, if any. -/
def odourOutcome (required : Date) (agreementEffective : Bool) (submitted approved :
    Option Date) : OdourOutcome :=
  if agreementEffective then .agreement
  else match submitted, approved with
    | some s, some a =>
      if s ≤ odourPlanDeadline required ∧ a ≤ odourApprovalDeadline s then .approvedSolution
      else .shiftToNonOdourised
    | _, _ => .shiftToNonOdourised

/-- Art. 19(4): without a proposal, the procedure ends in the shift to non-odourised gas. -/
theorem no_proposal_shift (r : Date) (a : Option Date) :
    odourOutcome r false none a = .shiftToNonOdourised := by
  cases a <;> rfl

/-! ## Data exchange (Arts. 20 to 23) -/

/-- Art. 20(1): a network user is a counterparty if active at interconnection points, or at
    both interconnection points and virtual trading points. -/
def counterparty (atIp atVtp : Bool) : Bool := atIp || (atIp && atVtp)

/-- Art. 20(1): on a literal reading point (b) adds nothing to point (a). -/
theorem counterparty_iff (atIp atVtp : Bool) : counterparty atIp atVtp = atIp := by
  cases atIp <;> cases atVtp <;> rfl

/-- Art. 21(1): the three types of data exchange. -/
inductive ExchangeType where
  /-- Art. 21(1)(a): document-based. -/
  | document
  /-- Art. 21(1)(b): integrated, application to application. -/
  | integrated
  /-- Art. 21(1)(c): interactive, web application via a browser. -/
  | interactive
deriving DecidableEq, Repr

/-- Art. 21(2): protocols. -/
inductive Protocol where
  /-- Art. 21(2)(a)(i): AS4. -/
  | as4
  /-- Art. 21(2)(b)(i): HTTP/S-SOAP. -/
  | httpsSoap
  /-- Art. 21(2)(c): HTTP/S. -/
  | https
deriving DecidableEq, Repr

/-- Art. 21(2): data formats. -/
inductive DataFormat where
  /-- Art. 21(2)(a)(ii), (b)(ii): Edig@s-XML. -/
  | edigasXml
  /-- Art. 21(2)(a)(ii), (b)(ii): an equivalent format published by ENTSOG. -/
  | entsogEquivalent
  /-- Any other format. -/
  | other
deriving DecidableEq, Repr

/-- Art. 21(2): the protocol of each type. -/
def protocolFor : ExchangeType → Protocol
  | .document => .as4
  | .integrated => .httpsSoap
  | .interactive => .https

/-- Art. 21(2): a data exchange solution. -/
structure Solution where
  /-- Art. 21(1): the type. -/
  type : ExchangeType
  /-- Art. 21(2): the protocol. -/
  protocol : Protocol
  /-- Art. 21(2): the data format, if the type prescribes one. -/
  format : Option DataFormat
  /-- Art. 21(2), last subparagraph: the network is the internet. -/
  overInternet : Bool
deriving DecidableEq, Repr

/-- Art. 21(2): a solution is common when it uses the protocol of its type, the internet and,
    for document-based and integrated exchange, Edig@s-XML or the ENTSOG equivalent. -/
def Solution.common (s : Solution) : Bool :=
  s.protocol == protocolFor s.type && s.overInternet &&
  match s.type with
  | .interactive => true
  | _ => s.format == some .edigasXml || s.format == some .entsogEquivalent

/-- Art. 21(2): the three protocols are distinct, one per type. -/
theorem protocolFor_injective (a b : ExchangeType) (h : protocolFor a = protocolFor b) :
    a = b := by
  cases a <;> cases b <;> simp_all [protocolFor]

/-- Art. 22(1): the security duties of each operator and counterparty. -/
structure Security where
  /-- Art. 22(1)(a): confidentiality by encryption. -/
  encryption : Bool
  /-- Art. 22(1)(a): integrity and authenticity by signature of the sender. -/
  signature : Bool
  /-- Art. 22(1)(a): non-repudiation by a signed confirmation. -/
  signedConfirmation : Bool
  /-- Art. 22(1)(b): measures against unauthorised access. -/
  accessProtection : Bool
  /-- Art. 22(1)(c): notification without delay of unauthorised access. -/
  breachNotification : Bool
deriving DecidableEq, Repr

/-- Art. 22(1): all security duties are met. -/
def Security.ok (s : Security) : Bool :=
  s.encryption && s.signature && s.signedConfirmation && s.accessProtection &&
  s.breachNotification

/-- Art. 22(2): the availability duties of each transmission system operator. -/
structure Availability where
  /-- Art. 22(2)(a): no single point of failure, up to the internet connection. -/
  noSinglePointOfFailure : Bool
  /-- Art. 22(2)(b): appropriate services from the internet service provider. -/
  ispSupport : Bool
  /-- Art. 22(2)(c): planned downtime minimised. -/
  downtimeMinimised : Bool
  /-- Art. 22(2)(c): counterparties informed in time before planned unavailability. -/
  downtimeAnnounced : Bool
deriving DecidableEq, Repr

/-- Art. 22(2): all availability duties are met. -/
def Availability.ok (a : Availability) : Bool :=
  a.noSinglePointOfFailure && a.ispSupport && a.downtimeMinimised && a.downtimeAnnounced

/-! ## Dates (Arts. 5, 23, 25 and 26) -/

/-- Art. 26: publication in the Official Journal on 1 May 2015 (OJ L 113). -/
def published : Date := ⟨2015, 5, 1⟩

/-- Art. 26, first paragraph: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 26: the Regulation entered into force on 21 May 2015. -/
theorem entry_eq : entryDate = ⟨2015, 5, 21⟩ := by decide

/-- Art. 26, second paragraph: application from 1 May 2016. -/
def applicationDate : Date := ⟨2016, 5, 1⟩

/-- Art. 26, second paragraph: Art. 5 applies from entry into force, the rest from 1 May
    2016. -/
def applies (article : Nat) (d : Date) : Bool :=
  if article = 5 then decide (entryDate ≤ d) else decide (applicationDate ≤ d)

/-- Art. 5(1), (2): the template dates. -/
def templateDraft : Date := ⟨2015, 6, 30⟩
/-- Art. 5(2): opinions of the regulatory authorities. -/
def nraOpinions : Date := ⟨2015, 8, 31⟩
/-- Art. 5(2): opinion of the Agency. -/
def agencyOpinion : Date := ⟨2015, 10, 31⟩
/-- Art. 5(2): final template. -/
def finalTemplate : Date := ⟨2015, 12, 31⟩

/-- Arts. 5 and 26: the template steps follow entry into force, are in order and end before
    the application date, so the template exists when the default rules start to apply. -/
theorem template_dates_ordered :
    entryDate < templateDraft ∧ templateDraft < nraOpinions ∧ nraOpinions < agencyOpinion ∧
    agencyOpinion < finalTemplate ∧ finalTemplate < applicationDate := by decide

/-- Art. 5: on 1 June 2015 Art. 5 already applies, the default rules of Art. 8 do not. -/
theorem art5_before_rest :
    applies 5 ⟨2015, 6, 1⟩ = true ∧ applies 8 ⟨2015, 6, 1⟩ = false := by
  decide

/-- Art. 25(2): TSO information to ENTSOG by 31 July 2016. -/
def tsoInfoDeadline : Date := ⟨2016, 7, 31⟩
/-- Art. 25(1): ENTSOG monitoring by 30 September 2016. -/
def entsogMonitoringDeadline : Date := ⟨2016, 9, 30⟩

/-- Arts. 25 and 26: the operators report after the application date and before ENTSOG's
    monitoring deadline. -/
theorem monitoring_dates_ordered :
    applicationDate < tsoInfoDeadline ∧ tsoInfoDeadline < entsogMonitoringDeadline := by decide

/-- Art. 4(3): the duty to communicate covers agreements concluded after entry into force. -/
def mustCommunicate (concluded : Date) : Bool := decide (entryDate ≤ concluded)

/-- Art. 23(2): an existing solution may continue if in place on the date of entry into force,
    compatible with Art. 22 and with the requirements of Art. 20(2), after consultation of
    network users and with approval of the regulatory authority. -/
def legacyMayContinue (inPlaceSince : Date) (compatible22 compatibleRequirements consulted
    approved : Bool) : Bool :=
  decide (inPlaceSince ≤ entryDate) && compatible22 && compatibleRequirements && consulted &&
  approved

/-- Art. 23(2): a solution introduced after 21 May 2015 cannot rely on the legacy clause. -/
theorem late_solution_not_legacy (a b c e : Bool) :
    legacyMayContinue ⟨2015, 5, 22⟩ a b c e = false := by
  have h : ¬ ((⟨2015, 5, 22⟩ : Date) ≤ entryDate) := by decide
  simp [legacyMayContinue, h]

/-! ## Links with Regulations 312/2014 and 2017/459 -/

/-- Art. 2 and 20(2): Regulation (EU) No 312/2014, whose definitions and data exchange
    requirements this Regulation takes over, was already in force (16 April 2014). -/
theorem gas_balancing_in_force_first : EuLaw.Energy.GasBalancing.entryDate < entryDate := by
  decide

/-- Art. 26: the same twentieth-day rule as Art. 40 of Regulation (EU) 2017/459. -/
theorem entry_same_rule_as_cam :
    entryDate = EuLaw.Energy.CapacityAllocation2017.entryOn published := rfl

/-- Art. 26: entry into force is exactly 20 days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Energy.CapacityAllocation2017.entryOn_offset published

end EuLaw.Energy.GasInteroperability
