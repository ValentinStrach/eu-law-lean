import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.MarketSurveillance

/-!
# Regulation (EU) 2025/14: non-road mobile machinery circulating on public roads

Regulation (EU) 2025/14 of the European Parliament and of the Council of 19 December 2024 on
the approval and market surveillance of non-road mobile machinery circulating on public roads
and amending Regulation (EU) 2019/1020, OJ L, 2025/14, 8.1.2025,
ELI <http://data.europa.eu/eli/reg/2025/14/oj>, CELEX 32025R0014.

## Version used

The original OJ text (CELEX 32025R0014), read on EUR-Lex on 24 December 2026; EUR-Lex shows
it as in force and lists no consolidated version and no amending act. The Regulation has no
Annexes. No proposal amending it is modelled.

## The law on 24 December 2026

The Regulation entered into force on 28 January 2025 (Art. 56, first paragraph: twentieth day
after publication on 8 January 2025) but applies only from 29 January 2028 (Art. 56, fourth
paragraph). On 24 December 2026 the operative regime is therefore the voluntary one of
Art. 56, second and third paragraphs: national authorities may grant EU type-approval or EU
individual approval on the manufacturer's request, and must then admit complying new machinery
and not refuse further complying approvals. The empowerments of the Commission (Arts. 49 and
50, with Arts. 5(6), 16(2), 22(9), 23(6), 42 and the deadline of Art. 29(2)) run from entry
into force (Art. 50(2): "from 28 January 2025"). Everything else, in particular the
obligations of Member States and economic operators (Arts. 5 to 17), the mandatory approval
regime, the safeguard clauses (Arts. 33 to 36), technical services (Arts. 38 to 48), penalties
(Art. 53) and the Art. 51 amendment to Regulation (EU) 2019/1020, is not yet applicable;
`articleApplies` and `regimeAt` say so, and the substantive rules below are the rules that the
early, voluntary approvals have to meet (Art. 56, second paragraph: "in compliance with this
Regulation") and that will bind from 29 January 2028.

## Modelled

* Scope (Art. 2), the definitions it relies on (Art. 3(1), (2), (18)) and category U (Art. 4).
* The route to the market: EU type-approval, EU individual approval or national law
  (Arts. 2(3), 7(1), 10(1), 17, 55, 56), and the national limits of Art. 5(6).
* Economic operators: roles (Art. 3(13) to (18)), importers and distributors treated as
  manufacturers (Art. 14, reusing `LowVoltage.effectiveRole`), representatives (Arts. 7(3),
  9(1)(e), 9(2), 18(1)), retention and identification periods (Arts. 8(3), 11(4), 15),
  distributor checks (Arts. 12(2), 13(1)).
* EU type-approval: applications (Art. 18), grant and refusal (Arts. 20(1) to (2), 6(2)),
  information package retention (Art. 20(4)), copies to other authorities (Art. 21(3)), test
  procedures (Art. 22(3)), withdrawal (Art. 23(5)), amendments (Arts. 24(1), 25, 26(2)),
  validity (Art. 27).
* Certificate of conformity (Art. 28(1) to (3), (5)) and statutory plate (Art. 29).
* New technologies (Art. 30) and EU individual approval (Art. 32(1), (2), (4)).
* Safeguard clauses (Arts. 33 to 36).
* Technical services: categories (Art. 40(1), (2)), in-house services (Art. 41(1)),
  reassessment (Art. 43(2)), prior notification (Art. 44(2)).
* Delegated acts (Art. 50(2), (6), (7)), the Annex I entry in Regulation (EU) 2019/1020
  (Art. 51, reusing `MarketSurveillance.annexIActs`), penalties (Art. 53), review (Art. 54),
  transitional provisions (Art. 55), entry into force and application (Art. 56).

## Checked figures and rules

* Art. 2(2)(a), (b): excluded above 40 km/h and at or below 6 km/h maximum design speed;
  Art. 2(2)(c): more than three seating positions including the driver's; Art. 2(2)(f):
  machinery placed on the market, registered or entered into service before 29 January 2028.
* Art. 2(3)(a): at most 70 units per type per year in each Member State.
* Arts. 8(3), 11(4), 15: 10 years after placing on the market; Art. 20(4): 10 years after the
  end of validity of the type-approval; Art. 28(5): duplicate for 10 years after the
  production date, against at most the cost.
* Art. 21(3) and Art. 27(5): within 1 month.
* Art. 27(2), second subparagraph: invalid 24 months after the date of application of new
  requirements that cannot be integrated by an amendment.
* Art. 29(2): first implementing act on the statutory plate by 29 July 2027.
* Art. 30(3): exempted type-approval valid for at least 36 months; Art. 30(6): provisional
  approval revoked 6 months after the date of application of the refusing implementing act.
* Art. 35(3): 1 month for other Member States; Art. 35(4), (5): 3 months for objections.
* Art. 36(2): 1 month to confirm the non-compliance, then withdrawal.
* Art. 40(1): four categories A to D; Art. 41(1): in-house services only for category A;
  Art. 43(2): assessment report reviewed at least every 3 years.
* Art. 50(2): delegation for 5 years from 28 January 2025, report 9 months before the end,
  tacit extension unless opposed 3 months before the end; Art. 50(6): 2 months plus 2 months
  for objections; Art. 50(7): delegated acts before 29 January 2027.
* Art. 53(1): penalty rules notified by 28 January 2028; Art. 53(2)(a) to (g).
* Art. 54(1): Commission report by 29 January 2033; Art. 54(3): Member State information by
  29 January 2032.
* Art. 55: national type-approval law may be applied until 29 January 2036 to machinery placed
  on the market between 29 January 2028 and 29 January 2036.
* Art. 56: entry into force 28 January 2025 (proved from the publication date); early approvals
  from 28 January 2025; application from 29 January 2028.

## Assumptions

* Speeds are whole km/h; "exceeding 40 km/h" is `40 < v` and "not exceeding 6 km/h" is
  `v ≤ 6`. Seating positions are counted including the driver's (Art. 2(2)(c)).
* Art. 2(2)(f) is read with the date of first placing on the market, registration or entry into
  service, whichever is earliest, as one input date.
* Art. 2(2)(f) and Art. 56, second paragraph: machinery placed on the market before
  29 January 2028 is outside the Regulation's general scope, but a manufacturer may still use
  the voluntary early EU approval of Art. 56; the protection against national prohibitions
  then applies to that machinery. This is the reading that gives Art. 56 its effect.
* Art. 55: "between 29 January 2028 and 29 January 2036" and "until 29 January 2036" are read
  inclusively at both ends. During the Art. 55 window the national route exists only if the
  Member State has national type-approval law and chooses to apply it.
* Art. 2(3): the optional cases leave the choice to the manufacturer among EU type-approval,
  EU individual approval and national law "where appropriate", that is where national law
  provides a route; the model takes that as an input.
* Periods of "1 month", "3 months", "24 months", "6 months", "36 months", "10 years" are
  counted with `Date.addMonths` (same day, or last day of a short month), as in
  `LowVoltage.retentionEnd`; the working-day extension of Regulation 1182/71 is not applied.
* Art. 14(a) ("makes available on the market, registers or is responsible for the entry into
  service ... under its name or trade mark") is one Boolean input, mapped to the "own name or
  mark" input of `LowVoltage.effectiveRole`, whose operative rule is the same.
* The manufacturer's representative for market surveillance (Art. 3(14)) is mapped to the
  shared role `authorisedRepresentative` of Regulation 765/2008 (`Accreditation.Role`).
* Art. 22(3)(b) and (c) refer to "the accredited in-house technical service, referred to in
  Article 43"; the in-house service is regulated by Art. 41 (as Art. 30(2)(c) says), and the
  cross-reference is read as one to Art. 41.
* Art. 27(2)(b): the 24 months run from the date of application of the new requirements and
  concern placing on the market; the date on which the update proves impossible is not modelled.
* Whether delegated and implementing acts under Arts. 5(6), 16(2), 19(4), 21, 22, 28 and 29 had
  been adopted by 24 December 2026 was not checked; early EU approvals presuppose them
  (Art. 56, second paragraph: "and with the delegated and implementing acts").

Not modelled: the authorities and resources of Art. 5(1) to (3), (7), (8); approval authority
duties of Art. 6(1), (3) to (5); the content of the manufacturer, importer and distributor
duties other than those listed above (Arts. 7(4) to (8), 8(1), (2), (4), (5), 10(2) to (4),
11(2), (3), (5), (6), 12(1), (3), 13(2) to (5)); the technical requirements of Art. 16 and
the delegated acts; the information folder (Art. 19); certificate templates and attachments
(Art. 21(2), (4) to (7)); conformity of production arrangements other than withdrawal
(Art. 23(1) to (4), (6)); the electronic certificate of conformity (Art. 28(4), (6) to (13));
Art. 31; user information (Art. 37); the requirements, subcontracting, changes and challenges
of technical services (Arts. 38, 39, 42, 45 to 48); the committee (Art. 49); and the Forum
(Art. 52).
-/

namespace EuLaw.InternalMarket.NonRoadMachineryRoads

open EuLaw.Time
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Entry into force and application (Arts. 50, 56) -/

/-- Art. 56, first paragraph: publication in the OJ L series on 8 January 2025. -/
def published : Date := ⟨2025, 1, 8⟩

/-- Art. 56, first paragraph: entry into force on the twentieth day after publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 56, first paragraph: the Regulation entered into force on 28 January 2025, the date
    named in Art. 56, second paragraph, and in Art. 50(2). -/
theorem inForce_eq : inForce = ⟨2025, 1, 28⟩ := by decide

/-- Art. 56, second paragraph: from 28 January 2025, early EU approvals on request. -/
def earlyApprovalDate : Date := ⟨2025, 1, 28⟩

/-- Art. 56, fourth paragraph: the Regulation applies from 29 January 2028. -/
def application : Date := ⟨2028, 1, 29⟩

/-- Art. 2(2)(f): machinery placed on the market, registered or entered into service before
    this date is outside the Regulation. -/
def scopeCutoff : Date := ⟨2028, 1, 29⟩

/-- Art. 55: end of the period in which national type-approval law may still be applied. -/
def nationalLawEnd : Date := ⟨2036, 1, 29⟩

/-- Art. 50(7): delegated acts under Arts. 5(6), 16(2), 22(9), 23(6) and 42 before this date. -/
def delegatedActsDeadline : Date := ⟨2027, 1, 29⟩

/-- Art. 29(2): the first implementing act on the statutory plate by this date. -/
def plateActDeadline : Date := ⟨2027, 7, 29⟩

/-- Art. 53(1): Member States notify their penalty rules by this date. -/
def penaltiesNotification : Date := ⟨2028, 1, 28⟩

/-- Art. 54(3): Member States inform the Commission by this date. -/
def memberStateReview : Date := ⟨2032, 1, 29⟩

/-- Art. 54(1): the Commission reports on implementation by this date. -/
def commissionReview : Date := ⟨2033, 1, 29⟩

/-- Art. 56, second paragraph: early approvals start on the day of entry into force. -/
theorem early_eq_inForce : earlyApprovalDate = inForce := by decide

/-- Art. 2(2)(f) and Art. 56, fourth paragraph: the scope cut-off is the date of application. -/
theorem cutoff_eq_application : scopeCutoff = application := rfl

/-- Arts. 29(2), 50(7), 53(1), 54, 55, 56: the dates are in chronological order. -/
theorem dates_ordered :
    inForce < delegatedActsDeadline ∧ delegatedActsDeadline < plateActDeadline ∧
    plateActDeadline < penaltiesNotification ∧ penaltiesNotification < application ∧
    application < memberStateReview ∧ memberStateReview < commissionReview ∧
    commissionReview < nationalLawEnd := by decide

/-- Arts. 49, 50 and 56: the articles operative from entry into force. Art. 50(2) confers the
    delegated powers "from 28 January 2025"; Art. 49 is the committee for the implementing acts
    those powers need; Art. 56 governs early approvals. -/
def earlyArticles : List Nat := [49, 50, 56]

/-- Arts. 50(2) and 56: the date from which an article applies. -/
def appliesFrom (art : Nat) : Date :=
  if art ∈ earlyArticles then inForce else application

/-- Art. 56: whether article `art` applies on day `d`. -/
def articleApplies (art : Nat) (d : Date) : Bool := decide (appliesFrom art ≤ d)

/-- Arts. 5(6), 16(2), 22(9), 23(6), 42 read with Art. 50(2): the delegated powers exist from
    entry into force, even though the articles that contain them apply only from 2028. -/
def empowermentArticles : List Nat := [5, 16, 22, 23, 42]

/-- Art. 50(2): end of the first five-year period of the delegation (tacit extension for
    further five-year periods is not modelled). -/
def delegationEnd : Date := ⟨2030, 1, 28⟩

/-- Art. 50(2): a delegated power under article `art` is exercisable on day `d` within the
    first five-year period. -/
def empowermentEffective (art : Nat) (d : Date) : Bool :=
  decide (art ∈ empowermentArticles) && decide (inForce ≤ d) && decide (d < delegationEnd)

/-- Art. 50(2): the first period of the delegation ends 5 years after 28 January 2025. -/
theorem delegationEnd_eq : inForce.addMonths 60 = delegationEnd := by decide +kernel

/-- Art. 50(2): the Commission's report is due 9 months before the end of the period. -/
def delegationReportDue : Date := ⟨2029, 4, 28⟩

/-- Art. 50(2): the report date is 9 months before the end of the five-year period. -/
theorem delegationReport_nine_months :
    delegationReportDue.addMonths 9 = delegationEnd := by decide

/-- Art. 50(2): Parliament or Council must oppose extension at least 3 months before the end. -/
def oppositionDeadline : Date := ⟨2029, 10, 28⟩

/-- Art. 50(2): the opposition deadline is 3 months before the end of the period. -/
theorem opposition_three_months :
    oppositionDeadline.addMonths 3 = delegationEnd := by decide

/-- Art. 50(6): a delegated act notified on `notified` enters into force at the earliest when
    the objection period of 2 months (4 months if extended) has run, unless both institutions
    have said earlier that they will not object. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 50(6): a delegated act enters into force on `d` only if nobody objected and either the
    period has ended or both institutions declared they will not object. -/
def delegatedActMayEnterIntoForce (notified d : Date) (extended objection bothWaived : Bool) :
    Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended ≤ d))

/-- Art. 50(6): an objection blocks entry into force. -/
theorem objection_blocks (n d : Date) (e w : Bool) :
    delegatedActMayEnterIntoForce n d e true w = false := by
  simp [delegatedActMayEnterIntoForce]

/-- The regimes of the Regulation over time (Art. 56). -/
inductive Regime where
  /-- Before 28 January 2025: the Regulation is not in force. -/
  | notInForce
  /-- Art. 56, second and third paragraphs: in force, voluntary EU approvals only. -/
  | voluntary
  /-- Art. 56, fourth paragraph, with Art. 55: applicable, national law still possible. -/
  | transitional
  /-- After 29 January 2036: the Regulation alone. -/
  | full
  deriving DecidableEq, Repr

/-- Arts. 55 and 56: the regime on day `d`. -/
def regimeAt (d : Date) : Regime :=
  if d < inForce then .notInForce
  else if d < application then .voluntary
  else if d ≤ nationalLawEnd then .transitional
  else .full

/-- Art. 56: on 24 December 2026 only the voluntary early regime is operative. -/
theorem regime_today : regimeAt ⟨2026, 12, 24⟩ = .voluntary := by decide

/-- Art. 56: on 24 December 2026, the Commission's empowerments and the early-approval rule
    apply, but not the obligations of Member States (Art. 5), manufacturers (Art. 7), the ban on
    non-conforming machinery (Art. 17), the safeguard clauses (Art. 34) or penalties (Art. 53). -/
theorem articles_today :
    articleApplies 50 ⟨2026, 12, 24⟩ = true ∧ articleApplies 56 ⟨2026, 12, 24⟩ = true ∧
    articleApplies 5 ⟨2026, 12, 24⟩ = false ∧ articleApplies 7 ⟨2026, 12, 24⟩ = false ∧
    articleApplies 17 ⟨2026, 12, 24⟩ = false ∧
    articleApplies 34 ⟨2026, 12, 24⟩ = false ∧
    articleApplies 53 ⟨2026, 12, 24⟩ = false := by decide

/-- Art. 50(2): on 24 December 2026 the power to adopt the technical requirements of
    Art. 16(2) can be exercised although Art. 16 does not yet apply. -/
theorem art16_power_today : empowermentEffective 16 ⟨2026, 12, 24⟩ = true := by decide

/-- Art. 56: every article applies at the latest from 29 January 2028. -/
theorem appliesFrom_le (art : Nat) : appliesFrom art ≤ application := by
  unfold appliesFrom
  split
  · decide
  · exact Nat.le_refl _

/-- Art. 51: Regulation 2019/1020, Annex I, does not yet list this Regulation on
    24 December 2026; it does from 29 January 2028. -/
theorem annexI_2019_1020 :
    MarketSurveillance.ActRef.reg 2025 14 ∉ MarketSurveillance.annexIActs ⟨2026, 12, 24⟩ ∧
    MarketSurveillance.ActRef.reg 2025 14 ∈ MarketSurveillance.annexIActs application := by
  decide

/-- Art. 51: the date used in Regulation 2019/1020 is this Regulation's date of application. -/
theorem nrmmAmendment_eq : MarketSurveillance.nrmmAmendment = application := rfl

/-! ## Scope (Arts. 2 to 4) -/

/-- Art. 2(3): the cases where the manufacturer may choose the route to the market. -/
inductive OptionalCase where
  /-- Art. 2(3)(b): prototypes for development test programmes or field tests. -/
  | prototype
  /-- Art. 2(3)(c): machinery for use principally in quarries, ports or airport facilities. -/
  | quarryPortAirport
  /-- Art. 2(3)(d): civil protection, fire services, forces maintaining public order. -/
  | civilProtection
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: the features of a machine used for scope. -/
structure Machine where
  /-- Art. 3(1): self-propelled, with a propulsion system. -/
  selfPropelled : Bool := true
  /-- Art. 3(1): within the scope of Directive 2006/42/EC. -/
  machineryDirective : Bool := true
  /-- Art. 3(1): designed and constructed for the purpose of performing work. -/
  forWork : Bool := true
  /-- Art. 2(1): intended to circulate on a public road, occasionally or regularly. -/
  publicRoad : Bool := true
  /-- Art. 2(2)(a), (b): maximum design speed in km/h. -/
  designSpeedKmh : Nat := 25
  /-- Art. 2(2)(c), Art. 3(35): seating positions including the driver's. -/
  seats : Nat := 1
  /-- Art. 2(2)(d): primarily intended for transport of persons, animals or goods (other than
      work instruments, work materials or site materials). -/
  primarilyTransport : Bool := false
  /-- Art. 2(2)(e): falls exclusively within Regulation 167/2013, 168/2013 or 2018/858. -/
  otherVehicleRegulation : Bool := false
  /-- Art. 2(2)(f): earliest date of placing on the market, registration or entry into
      service. -/
  firstUse : Date := ⟨2028, 6, 1⟩
  /-- Art. 2(3)(a): units of the type per year in the Member State concerned. -/
  unitsPerYearInState : Nat := 500
  /-- Art. 2(3)(b) to (d): an optional case, if any. -/
  optional : Option OptionalCase := none
  deriving DecidableEq, Repr

/-- Art. 3(1): non-road mobile machinery. -/
def Machine.isNRMM (m : Machine) : Bool :=
  m.selfPropelled && m.machineryDirective && m.forWork

/-- Art. 2(2)(a) and (b): the speed band of the Regulation, above 6 and up to 40 km/h. -/
def speedInBand (v : Nat) : Bool := decide (6 < v) && decide (v ≤ 40)

/-- Art. 2(2): the machine falls under one of the exclusions (a) to (f). -/
def Machine.excluded (m : Machine) : Bool :=
  !speedInBand m.designSpeedKmh || decide (3 < m.seats) || m.primarilyTransport
    || m.otherVehicleRegulation || decide (m.firstUse < scopeCutoff)

/-- Art. 2(3): the machine is one for which the manufacturer may choose the route. -/
def Machine.isOptional (m : Machine) : Bool :=
  decide (m.unitsPerYearInState ≤ 70) || m.optional.isSome

/-- The outcome of Art. 2 for a machine. -/
inductive ScopeResult where
  /-- Art. 2(1), (2): outside the Regulation. -/
  | outside
  /-- Art. 2(3): EU type-approval, EU individual approval or national law, at the
      manufacturer's choice. -/
  | optional
  /-- Art. 2(1) with Arts. 7(1) and 17: EU approval required. -/
  | mandatory
  deriving DecidableEq, Repr

/-- Art. 2: how the Regulation applies to a machine. -/
def scope (m : Machine) : ScopeResult :=
  if !(m.isNRMM && m.publicRoad) || m.excluded then .outside
  else if m.isOptional then .optional
  else .mandatory

/-- Art. 2(2)(a), (b): a machine within the Regulation runs above 6 and up to 40 km/h. -/
theorem scope_speed (m : Machine) (h : scope m ≠ .outside) :
    6 < m.designSpeedKmh ∧ m.designSpeedKmh ≤ 40 := by
  unfold scope Machine.excluded speedInBand at h
  by_cases h1 : 6 < m.designSpeedKmh <;> by_cases h2 : m.designSpeedKmh ≤ 40 <;> simp_all

/-- Art. 2(2)(c): a machine with four seating positions, including the driver's, is outside. -/
theorem four_seats_outside (m : Machine) (h : m.seats = 4) : scope m = .outside := by
  simp [scope, Machine.excluded, h]

/-- Art. 2(2)(f): machinery first used before 29 January 2028 is outside the Regulation. -/
theorem before_cutoff_outside (m : Machine) (h : m.firstUse < scopeCutoff) :
    scope m = .outside := by
  simp [scope, Machine.excluded, h]

/-- Art. 2(3)(a): a type sold in 70 units a year in a Member State is optional, 71 is not. -/
theorem small_series_boundary :
    scope { unitsPerYearInState := 70 } = .optional ∧
    scope { unitsPerYearInState := 71 } = .mandatory := by decide

/-- Art. 4: the single vehicle category of type-approved non-road mobile machinery. -/
inductive Category where
  /-- Art. 4: category U. -/
  | U
  deriving DecidableEq, Repr

/-- Art. 4: every type-approved machine is in category U. -/
def category (_m : Machine) : Category := .U

/-! ## Route to the market (Arts. 2(3), 7(1), 17, 55, 56) -/

/-- Arts. 7(1), 2(3), 55: the routes by which a machine may reach the road. -/
inductive Route where
  /-- Art. 3(7), Arts. 18 to 27: EU type-approval. -/
  | euTypeApproval
  /-- Art. 3(8), Art. 32: EU individual approval. -/
  | euIndividualApproval
  /-- Arts. 2(3), 55: national law (national type-approval or other national rules). -/
  | national
  deriving DecidableEq, Repr

/-- Art. 3(7), (8): EU routes. -/
def Route.isEU : Route → Bool
  | .euTypeApproval | .euIndividualApproval => true
  | .national => false

/-- Facts about the Member State relevant to the route. -/
structure StateLaw where
  /-- Arts. 2(3), 55: the Member State has national law providing a route. -/
  hasNationalRoute : Bool := true
  /-- Art. 55: the Member State chooses to apply its national type-approval law. -/
  appliesNationalLaw : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 2, 7(1), 17, 55, 56: whether route `r` is lawful for machine `m` placed on the market
    on day `d` in a Member State with law `s`. Before entry into force only national law exists.
    In the voluntary phase EU approvals are open on request (Art. 56, second paragraph) and
    national law continues. From 29 January 2028, machinery outside the Regulation stays under
    national law; optional machinery may use any route (Art. 2(3)); otherwise EU approval is
    required (Arts. 7(1), 17(1)), with national type-approval law also available up to
    29 January 2036 where the Member State applies it (Art. 55). -/
def routeLawful (m : Machine) (s : StateLaw) (d : Date) (r : Route) : Bool :=
  match regimeAt d with
  | .notInForce => r == .national
  | .voluntary => r.isEU || s.hasNationalRoute
  | .transitional | .full =>
    match scope m with
    | .outside => r == .national
    | .optional => r.isEU || s.hasNationalRoute
    | .mandatory =>
      r.isEU || (regimeAt d == .transitional && s.hasNationalRoute && s.appliesNationalLaw)

/-- Art. 56, second paragraph: on 24 December 2026 a manufacturer may ask for an EU
    type-approval, even for a machine of a type that would be mandatory from 2028. -/
theorem eu_open_today (m : Machine) (s : StateLaw) :
    routeLawful m s ⟨2026, 12, 24⟩ .euTypeApproval = true := by
  simp [routeLawful, regime_today, Route.isEU]

/-- Art. 56: before entry into force, no EU approval under this Regulation existed. -/
theorem no_eu_before_force (m : Machine) (s : StateLaw) (r : Route) (h : r.isEU = true) :
    routeLawful m s ⟨2024, 12, 1⟩ r = false := by
  have hr : regimeAt ⟨2024, 12, 1⟩ = .notInForce := by decide
  cases r <;> simp_all [routeLawful, Route.isEU] <;> rfl

/-- Arts. 7(1), 17(1), 55: after 29 January 2036 a mandatory machine needs an EU approval. -/
theorem national_closed_after_2036 (m : Machine) (s : StateLaw) (d : Date)
    (hd : nationalLawEnd < d) (hm : scope m = .mandatory) :
    routeLawful m s d .national = false := by
  have hd' : nationalLawEnd.toDays < d.toDays := hd
  have ha : inForce.toDays < nationalLawEnd.toDays := by decide
  have hb : application.toDays < nationalLawEnd.toDays := by decide
  have h1 : ¬ d < inForce := fun h => by
    have h' : d.toDays < inForce.toDays := h
    omega
  have h2 : ¬ d < application := fun h => by
    have h' : d.toDays < application.toDays := h
    omega
  have h3 : ¬ d ≤ nationalLawEnd := fun h => by
    have h' : d.toDays ≤ nationalLawEnd.toDays := h
    omega
  have hr : regimeAt d = .full := by simp [regimeAt, h1, h2, h3]
  simp [routeLawful, hr, hm, Route.isEU]

/-- Art. 55: in the transitional window a Member State that does not apply its national law
    leaves only the EU routes for a mandatory machine. -/
theorem art55_state_choice (m : Machine) (hm : scope m = .mandatory) :
    routeLawful m { appliesNationalLaw := false } ⟨2030, 1, 1⟩ .national = false ∧
    routeLawful m {} ⟨2030, 1, 1⟩ .national = true := by
  simp [routeLawful, regimeAt, hm, Route.isEU]; decide

/-- Art. 56, second paragraph: the request on which early protection depends. -/
structure EarlyRequest where
  /-- Art. 3(2): new machinery, never placed on the Union market before. -/
  isNew : Bool := true
  /-- Art. 56, second paragraph: in compliance with this Regulation and its delegated and
      implementing acts. -/
  complies : Bool := true
  /-- Art. 56, second paragraph: the manufacturer so requests. -/
  manufacturerRequests : Bool := true
  /-- Art. 56, second paragraph, "without prejudice to Article 5(6)": a national limit applies. -/
  art5_6Limit : Bool := false
  /-- Art. 56, second paragraph, "without prejudice to ... Chapter X": a safeguard measure. -/
  safeguardMeasure : Bool := false
  deriving DecidableEq, Repr

/-- Art. 56, second paragraph: from 28 January 2025, authorities may not prohibit registration,
    placing on the market or entry into service of the machine on day `d`. -/
def earlyProtected (r : EarlyRequest) (d : Date) : Bool :=
  decide (earlyApprovalDate ≤ d) && r.isNew && r.complies && r.manufacturerRequests
    && !r.art5_6Limit && !r.safeguardMeasure

/-- Art. 56, second paragraph: without the manufacturer's request there is no protection. -/
theorem early_needs_request (r : EarlyRequest) (d : Date) (h : r.manufacturerRequests = false) :
    earlyProtected r d = false := by
  simp [earlyProtected, h]

/-- Art. 56, third paragraph: once an authority has granted an early EU approval, it may not
    refuse another complying EU approval requested by a manufacturer. -/
def mayRefuseFurtherApproval (alreadyGrantedEarly complies requested : Bool) : Bool :=
  !(alreadyGrantedEarly && complies && requested)

/-- Art. 56, third paragraph: an authority that has not yet granted an early approval keeps its
    discretion (Art. 56, second paragraph: "may grant"). -/
theorem first_approval_discretionary :
    mayRefuseFurtherApproval false true true = true := rfl

/-! ## National limits (Art. 5(4) to (6)) -/

/-- Art. 5(6)(a) to (c): grounds on which a Member State may limit approved machinery. -/
structure LimitGrounds where
  /-- Art. 5(6)(a): excessive dimensions, insufficient manoeuvrability. -/
  excessiveDimensions : Bool := false
  /-- Art. 5(6)(b): excessive mass, axle loads or ground contact pressure. -/
  excessiveMass : Bool := false
  /-- Art. 5(6)(c): fully automated or remotely operated driving system restricted by national
      traffic law. -/
  automatedRestricted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(5), (6): a Member State may limit or prohibit circulation or registration of
    approved, complying machinery only on an Art. 5(6) ground. Art. 5(6) does not cover
    making available or entry into service. -/
inductive Restriction where
  /-- Art. 5(6): circulation on public roads. -/
  | circulation
  /-- Art. 5(6): registration. -/
  | registration
  /-- Art. 5(5): making available on the market. -/
  | makingAvailable
  /-- Art. 5(5): entry into service. -/
  | entryIntoService
  deriving DecidableEq, Repr

/-- Art. 5(5), (6): whether a national restriction of complying machinery is allowed. -/
def mayRestrict (g : LimitGrounds) : Restriction → Bool
  | .circulation | .registration =>
    g.excessiveDimensions || g.excessiveMass || g.automatedRestricted
  | .makingAvailable | .entryIntoService => false

/-- Art. 5(5): without an Art. 5(6) ground, a complying machine may not be restricted. -/
theorem no_ground_no_restriction (x : Restriction) : mayRestrict {} x = false := by
  cases x <;> rfl

/-- Art. 5(6): even on an Art. 5(6) ground, sale of complying machinery may not be restricted. -/
theorem art5_6_not_sales (g : LimitGrounds) : mayRestrict g .makingAvailable = false := rfl

/-! ## Economic operators (Arts. 3(13) to (18), 7 to 15) -/

/-- Art. 3(18): the economic operators are the manufacturer, the representative for market
    surveillance (`authorisedRepresentative`), the importer and the distributor. -/
def isEconomicOperator (r : Role) : Bool := r != .other

/-- Art. 14: an importer or distributor that markets, registers or puts into service under its
    own name or trade mark (point (a)), or modifies the machinery so that compliance may be
    affected (point (b)), is a manufacturer. Same rule as Directive 2014/35/EU, Art. 10. -/
def effectiveRole (r : Role) (ownNameOrMark modifies : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifies

/-- Art. 14(b): a dealer that fits a different speed governor becomes the manufacturer. -/
theorem modifying_dealer : effectiveRole .distributor false true = .manufacturer := rfl

/-- Art. 14: the representative for market surveillance is never requalified. -/
theorem representative_stays (a b : Bool) :
    effectiveRole .authorisedRepresentative a b = .authorisedRepresentative := rfl

/-- Art. 7(3) and Art. 18(1), second subparagraph: the representatives a manufacturer needs. -/
structure Representatives where
  /-- Art. 7(3): a single representative for market surveillance. -/
  marketSurveillance : Bool := false
  /-- Art. 18(1): a single representative for EU type-approval. -/
  typeApproval : Bool := false
  /-- Art. 7(3): the same person acts as both. -/
  samePerson : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(3), Art. 18(1): a manufacturer established outside the Union must appoint both (the
    same person may act as both); one established inside the Union may, but need not. -/
def representativesOk (establishedInUnion seeksTypeApproval : Bool) (r : Representatives) :
    Bool :=
  establishedInUnion
    || ((r.marketSurveillance || r.samePerson)
        && (!seeksTypeApproval || r.typeApproval || r.samePerson))

/-- Art. 7(3), Art. 18(1): a Union manufacturer needs no representative. -/
theorem union_manufacturer_no_rep (t : Bool) : representativesOk true t {} = true := rfl

/-- Art. 7(3): a third-country manufacturer without a representative is in breach. -/
theorem third_country_needs_rep (t : Bool) : representativesOk false t {} = false := by
  cases t <;> rfl

/-- Art. 9(1)(e), (2): a representative that ends its mandate because the manufacturer acts
    contrary to the Regulation incurs no penalty and must inform the approval authority. -/
def terminationWithoutPenalty (manufacturerInBreach : Bool) : Bool := manufacturerInBreach

/-- Arts. 8(3), 11(4): the documents kept for the authorities. -/
inductive Document where
  /-- Art. 8(3), Art. 20(4): the information package. -/
  | informationPackage
  /-- Arts. 8(3), 11(4): a copy of the certificate of conformity. -/
  | cocCopy
  deriving DecidableEq, Repr

/-- Art. 8(3): the manufacturer keeps both; Art. 11(4): the importer keeps the certificate of
    conformity copy and only ensures the package can be made available; distributors keep
    neither. -/
def keeps : Role → List Document
  | .manufacturer => [.informationPackage, .cocCopy]
  | .importer => [.cocCopy]
  | _ => []

/-- Arts. 8(3), 11(4), 15: end of the 10-year period after placing on the market (shared with
    `LowVoltage.retentionEnd`). -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Arts. 8(3), 11(4): role `r` must still hold `doc` on `today`. -/
def mustKeep (r : Role) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps r) && decide (today ≤ retentionEnd placed)

/-- Art. 15: an economic operator must still identify its suppliers and customers on `today`. -/
def mustIdentify (r : Role) (placed today : Date) : Bool :=
  isEconomicOperator r && decide (today ≤ LowVoltage.identificationEnd placed)

/-- Art. 12(2): what a distributor verifies before making machinery available. -/
structure DistributorCheck where
  /-- Art. 12(2): the machine has an EU type-approval (`false`: EU individual approval). -/
  typeApproved : Bool := true
  /-- Art. 12(2)(a): statutory plate with marking. -/
  plate : Bool := true
  /-- Art. 12(2)(b): accompanied by the certificate of conformity. -/
  coc : Bool := true
  /-- Art. 12(2)(c): documents, information and instructions for the user. -/
  userDocuments : Bool := true
  /-- Art. 12(2)(d): Art. 7(3) and (4) and Art. 10(3) met (representative, contact details). -/
  contactAndRepresentative : Bool := true
  /-- Art. 13(1): the distributor has sufficient reason to believe the machine does not conform. -/
  suspectsNonConformity : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 12(2), 13(1): whether the distributor may make the machine available. Points (a) and
    (b) concern only EU type-approved machinery. -/
def distributorMay (c : DistributorCheck) : Bool :=
  (!c.typeApproved || (c.plate && c.coc)) && c.userDocuments && c.contactAndRepresentative
    && !c.suspectsNonConformity

/-- Art. 12(2)(a), (b): an individually approved machine needs no certificate of conformity
    for the distributor's check. -/
theorem individual_no_coc :
    distributorMay { typeApproved := false, coc := false, plate := false } = true := rfl

/-- Art. 13(1): a suspected non-conformity blocks resale. -/
theorem suspicion_blocks (c : DistributorCheck) (h : c.suspectsNonConformity = true) :
    distributorMay c = false := by
  simp [distributorMay, h]

/-! ## EU type-approval (Arts. 6(2), 18 to 27) -/

/-- Art. 18(1), (3), (4): an application for EU type-approval of one type. -/
structure Application where
  /-- Art. 18(1): submitted by the manufacturer or its representative for EU type-approval. -/
  byManufacturerOrRep : Bool := true
  /-- Arts. 18(1), 19: accompanied by the information folder. -/
  informationFolder : Bool := true
  /-- Art. 18(3): other applications already made for the same type (any State, any
      authority). -/
  otherApplications : Nat := 0
  /-- Art. 18(4): the application covers exactly one type. -/
  typesCovered : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 18(1), (3), (4): the application is admissible. -/
def Application.admissible (a : Application) : Bool :=
  a.byManufacturerOrRep && a.informationFolder && a.otherApplications == 0
    && a.typesCovered == 1

/-- Art. 18(3): a second application for the same type is inadmissible. -/
theorem second_application (a : Application) (h : a.otherApplications = 1) :
    a.admissible = false := by
  simp [Application.admissible, h]

/-- Art. 20(2): what the approval authority found. -/
structure Findings where
  /-- Art. 20(2)(a), Art. 23: conformity of production arrangements are adequate. -/
  copArrangements : Bool := true
  /-- Art. 20(2)(b), Art. 6(2): the type complies with the applicable technical requirements. -/
  compliesTechnical : Bool := true
  /-- Art. 20(2), second subparagraph: a serious risk despite technical conformity. -/
  seriousRisk : Bool := false
  /-- Art. 20(1): an EU type-approval already exists for this type. -/
  alreadyApproved : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 6(2), 20(1), (2): whether the approval authority may grant. The refusal for serious
    risk is discretionary ("may refuse"); the model gives the authority the choice `refuseRisk`. -/
def mayGrant (a : Application) (f : Findings) (refuseRisk : Bool) : Bool :=
  a.admissible && f.copArrangements && f.compliesTechnical && !f.alreadyApproved
    && !(f.seriousRisk && refuseRisk)

/-- Art. 20(2): a serious risk does not oblige refusal, it allows it. -/
theorem risk_discretionary :
    mayGrant {} { seriousRisk := true } false = true ∧
    mayGrant {} { seriousRisk := true } true = false := by decide

/-- Art. 20(1): only one EU type-approval per type. -/
theorem one_per_type (a : Application) (f : Findings) (b : Bool) (h : f.alreadyApproved = true) :
    mayGrant a f b = false := by
  simp [mayGrant, h]

/-- Art. 20(4): the approval authority keeps the information package for 10 years after the
    end of validity of the type-approval. -/
def packageRetentionEnd (validityEnd : Date) : Date := validityEnd.addMonths 120

/-- Art. 21(3): a copy of the certificate goes to the other approval authorities within 1 month
    of issue. -/
def certificateCopyDeadline (issued : Date) : Date := issued.addMonths 1

/-- Art. 22(3)(a) to (c): the test procedures. -/
inductive TestProcedure where
  /-- Art. 22(3)(a): testing by the manufacturer. -/
  | manufacturer
  /-- Art. 22(3)(b): testing by a designated or accredited in-house technical service. -/
  | technicalService
  /-- Art. 22(3)(c): manufacturer testing supervised by a technical service other than an
      in-house one. -/
  | supervised
  deriving DecidableEq, Repr

/-- Art. 22(3)(a): for manufacturer testing the authority only checks that the declaration and
    the reports are in the file. -/
def authorityChecksOnlyFile : TestProcedure → Bool
  | .manufacturer => true
  | _ => false

/-- Art. 22(3)(c): an accredited in-house technical service may not supervise manufacturer
    testing. -/
def supervisorAllowed (p : TestProcedure) (inHouse : Bool) : Bool :=
  match p with
  | .supervised => !inHouse
  | _ => true

/-- Art. 23(5): when production arrangements are missing or inadequate, the authority either
    restores the procedure or withdraws the approval. -/
inductive CopResponse where
  /-- Art. 23(5): measures so that the conformity of production procedure is followed. -/
  | correctProcedure
  /-- Art. 23(5): withdrawal of the EU type-approval. -/
  | withdraw
  deriving DecidableEq, Repr

/-- Art. 23(5): whether `resp` is an allowed response to the state of the arrangements. -/
def copResponseAllowed (arrangementsAdequate : Bool) (resp : Option CopResponse) : Bool :=
  if arrangementsAdequate then resp.isNone else resp.isSome

/-! ### Amendments (Arts. 24 to 26) -/

/-- Art. 25: the kind of amendment. -/
inductive Amendment where
  /-- Art. 25(5): no amendment required. -/
  | none
  /-- Art. 25(2): a revision. -/
  | revision
  /-- Art. 25(3): an extension. -/
  | extension
  deriving DecidableEq, Repr

/-- Arts. 24(1), 25(1) to (3), (5): the change notified by the holder. -/
structure Change where
  /-- Art. 25(1): the particulars recorded in the information package have changed. -/
  particularsChanged : Bool := false
  /-- Art. 25(3)(a): further inspections or tests are required. -/
  furtherTests : Bool := false
  /-- Art. 25(3)(b): information on the certificate (not its attachments) has changed. -/
  certificateInfoChanged : Bool := false
  /-- Art. 25(3)(c): new requirements under an act adopted under the Regulation apply. -/
  newRequirements : Bool := false
  /-- Art. 25(5): the new requirements are technically irrelevant to the type. -/
  newRequirementsIrrelevant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25: extension if a point of Art. 25(3) occurs (new requirements count unless
    technically irrelevant, Art. 25(5)); revision if particulars changed otherwise. -/
def amendment (c : Change) : Amendment :=
  if c.furtherTests || c.certificateInfoChanged
      || (c.newRequirements && !c.newRequirementsIrrelevant) then .extension
  else if c.particularsChanged then .revision
  else .none

/-- Art. 25(2), (3)(a): a change needing new tests is never a mere revision. -/
theorem tests_extension (c : Change) (h : c.furtherTests = true) :
    amendment c = .extension := by
  simp [amendment, h]

/-- Art. 25(5): technically irrelevant new requirements need no amendment. -/
theorem irrelevant_none :
    amendment { newRequirements := true, newRequirementsIrrelevant := true } = .none := rfl

/-- Art. 26(2): the extension number of the next updated certificate. -/
def nextExtensionNumber (extensionsGranted : Nat) : Nat := extensionsGranted + 1

/-! ### Validity (Art. 27) -/

/-- Art. 27(2): the events that end an EU type-approval. -/
structure ValidityEvents where
  /-- Art. 27(2)(a): production definitively and voluntarily discontinued on this date. -/
  discontinued : Option Date := none
  /-- Art. 27(2)(b): date of application of new mandatory requirements that cannot be
      integrated by an amendment under Chapter V. -/
  newRequirementsApplied : Option Date := none
  /-- Art. 27(2)(c), Art. 30(3): expiry date set by a restriction. -/
  restrictionExpiry : Option Date := none
  /-- Art. 27(2)(d), Art. 23(5): date of withdrawal. -/
  withdrawn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 27(2), second subparagraph: the type-approval lapses for placing on the market
    24 months after the new requirements apply. -/
def newRequirementsLapse (applied : Date) : Date := applied.addMonths 24

/-- Whether an optional end date has been reached on `d`. -/
def reached (e : Option Date) (d : Date) : Bool :=
  match e with
  | some x => decide (x ≤ d)
  | none => false

/-- Art. 27(1), (2): the EU type-approval is valid for placing on the market on day `d`
    (unlimited duration unless an event of Art. 27(2) has occurred). -/
def validOn (v : ValidityEvents) (d : Date) : Bool :=
  !reached v.discontinued d && !reached (v.newRequirementsApplied.map newRequirementsLapse) d
    && !reached v.restrictionExpiry d && !reached v.withdrawn d

/-- Art. 27(1): without any event, an approval is valid on any day. -/
theorem unlimited (d : Date) : validOn {} d = true := rfl

/-- Art. 27(2), second subparagraph: the approval stays valid during the 24 months. -/
theorem grace_24_months :
    validOn { newRequirementsApplied := some ⟨2030, 1, 1⟩ } ⟨2031, 12, 31⟩ = true ∧
    validOn { newRequirementsApplied := some ⟨2030, 1, 1⟩ } ⟨2032, 1, 1⟩ = false := by
  decide

/-- Art. 27(5): the other approval authorities are informed within 1 month of the holder's
    notice of discontinuation. -/
def discontinuationNoticeDeadline (received : Date) : Date := received.addMonths 1

/-! ## Certificate of conformity and statutory plate (Arts. 28, 29) -/

/-- Art. 28(1) to (3): the delivery of the certificate with a type-approved machine. -/
structure CocDelivery where
  /-- Art. 28(1): a certificate accompanies the machine. -/
  delivered : Bool := true
  /-- Art. 28(2): charge for the certificate, in euro cents. -/
  chargeCents : Nat := 0
  /-- Art. 28(2): delivery made dependent on a request or further information. -/
  conditional : Bool := false
  /-- Art. 28(3): the purchaser asked for paper at the time of purchase. -/
  paperRequested : Bool := false
  /-- Art. 28(3): a paper certificate was provided. -/
  paperProvided : Bool := false
  deriving DecidableEq, Repr

/-- Art. 28(1) to (3): the delivery complies. -/
def cocDeliveryOk (c : CocDelivery) : Bool :=
  c.delivered && c.chargeCents == 0 && !c.conditional && (!c.paperRequested || c.paperProvided)

/-- Art. 28(2): a fee for the original certificate is unlawful. -/
theorem coc_free (c : CocDelivery) (h : 0 < c.chargeCents) : cocDeliveryOk c = false := by
  have : (c.chargeCents == 0) = false := by
    cases hc : c.chargeCents with
    | zero => omega
    | succ n => rfl
  simp [cocDeliveryOk, this]

/-- Art. 28(5): end of the period in which the owner may ask for a duplicate. -/
def duplicateWindowEnd (produced : Date) : Date := produced.addMonths 120

/-- Art. 28(5): the manufacturer must issue a duplicate requested on `request` for `feeCents`,
    if the fee does not exceed the cost of issuing it. -/
def duplicateDue (produced request : Date) (feeCents costCents : Nat) : Bool :=
  decide (request ≤ duplicateWindowEnd produced) && decide (feeCents ≤ costCents)

/-- Art. 29(1), Art. 7(2): a type-approved machine bears the plate and is accompanied by the
    certificate; an individually approved machine needs neither under Art. 7(2). -/
def plateAndCocRequired (typeApproved : Bool) : Bool := typeApproved

/-! ## New technologies (Art. 30) -/

/-- Art. 30(2): the conditions for an exempted EU type-approval. -/
structure Exemption where
  /-- Art. 30(1): the type incorporates new technologies or concepts incompatible with the
      applicable technical requirements. -/
  incompatible : Bool := true
  /-- Art. 30(2)(a): the application states why. -/
  reasonsStated : Bool := true
  /-- Art. 30(2)(b): implications and measures for at least an equivalent level of
      protection. -/
  equivalentProtection : Bool := true
  /-- Art. 30(2)(c): tests by a technical service or the accredited in-house service prove it. -/
  testsDemonstrate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 30(1), (2): the approval authority shall grant (subject to Art. 30(3)). -/
def Exemption.conditionsMet (e : Exemption) : Bool :=
  e.incompatible && e.reasonsStated && e.equivalentProtection && e.testsDemonstrate

/-- Art. 30(3): minimum validity of an exempted EU type-approval, in months. -/
def exemptionMinMonths : Nat := 36

/-- Art. 30(3): a restriction of validity in the Commission's authorisation is lawful only if it
    leaves at least 36 months. -/
def validityRestrictionOk (granted expiry : Date) : Bool :=
  decide (granted.addMonths exemptionMinMonths ≤ expiry)

/-- Art. 30(4), (5): a provisional approval is valid in the granting State and in States whose
    approval authority accepted it in writing. -/
def provisionalValidIn (granting : String) (accepting : List String) (state : String) : Bool :=
  state == granting || accepting.contains state

/-- Art. 30(6): after a refusal, the provisional approval is revoked 6 months after the date of
    application of the Commission's implementing act. -/
def provisionalRevocation (refusalApplies : Date) : Date := refusalApplies.addMonths 6

/-- Art. 30(6), second subparagraph: machinery under a refused provisional approval. -/
structure SellOff where
  /-- Art. 30(6)(a): manufactured in conformity with it before it ceased to be valid. -/
  manufacturedBeforeEnd : Bool := true
  /-- Art. 30(6)(b): bears the statutory plate. -/
  plate : Bool := true
  /-- Art. 30(6)(c): accompanied by the provisional certificate of conformity. -/
  provisionalCoc : Bool := true
  /-- Art. 30(6)(d): user documents drawn up. -/
  userDocuments : Bool := true
  deriving DecidableEq, Repr

/-- Art. 30(6), second subparagraph: the machine may still be placed on the market, registered
    or entered into service in the granting and accepting States. -/
def sellOffAllowed (granting : String) (accepting : List String) (state : String)
    (s : SellOff) : Bool :=
  provisionalValidIn granting accepting state && s.manufacturedBeforeEnd && s.plate
    && s.provisionalCoc && s.userDocuments

/-! ## EU individual approval (Art. 32) -/

/-- Art. 32(2): who applies for an EU individual approval. -/
inductive Applicant where
  /-- Art. 32(2): the owner. -/
  | owner
  /-- Art. 32(2): the manufacturer. -/
  | manufacturer
  /-- Art. 32(2): a representative established in the Union and appointed for that purpose. -/
  | representative (establishedInUnion appointedForPurpose : Bool)
  /-- Art. 32(2): the importer. -/
  | importer
  /-- A distributor or anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 32(2): the applicant is eligible. -/
def Applicant.eligible : Applicant → Bool
  | .owner | .manufacturer | .importer => true
  | .representative e a => e && a
  | .other => false

/-- Art. 32(1), (2): the Member State shall grant an EU individual approval. -/
def mustGrantIndividual (a : Applicant) (complies : Bool) : Bool := a.eligible && complies

/-- Art. 32(2): a dealer that is not importer, owner or representative cannot apply. -/
theorem dealer_cannot_apply (c : Bool) : mustGrantIndividual .other c = false := rfl

/-! ## Safeguard clauses (Arts. 33 to 36) -/

/-- Art. 33(1): the market surveillance authority must evaluate the machine. -/
def mustEvaluate (sufficientReasons : Bool) : Bool := sufficientReasons

/-- Art. 34(3): national authorities must take provisional restrictive measures when the
    operator did not act within the period of Art. 34(1) or the risk requires rapid action. -/
def provisionalMeasureRequired (riskOrNonConformity operatorActedInTime rapidAction : Bool) :
    Bool :=
  riskOrNonConformity && (!operatorActedInTime || rapidAction)

/-- Art. 34(3): rapid action allows measures even while the operator's period runs. -/
theorem rapid_action_overrides : provisionalMeasureRequired true true true = true := rfl

/-- Art. 35(3): other Member States report within 1 month of notification. -/
def otherStatesDeadline (notified : Date) : Date := notified.addMonths 1

/-- Art. 35(4), (5): end of the 3-month objection period. -/
def objectionDeadline (notified : Date) : Date := notified.addMonths 3

/-- Art. 35(4) to (6): the outcome at Union level. -/
inductive UnionOutcome where
  /-- Art. 35(4): no objection in time; other States take similar measures. -/
  | similarMeasures
  /-- Art. 35(5), (6): consultation and a Commission implementing act. -/
  | commissionDecides
  /-- The 3-month period is still running. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 35(4), (5): outcome on day `today` for a measure notified on `notified`, given the
    date of the first objection, if any. An objection after 3 months does not count; the
    Commission may also find the measure contrary to Union law at any time (Art. 35(5)). -/
def unionOutcome (notified today : Date) (objection : Option Date) (commissionContrary : Bool) :
    UnionOutcome :=
  let timely := match objection with
    | some o => decide (o ≤ objectionDeadline notified)
    | none => false
  if timely || commissionContrary then .commissionDecides
  else if objectionDeadline notified < today then .similarMeasures
  else .pending

/-- Art. 35(4): a measure notified on 1 March 2029 with no objection must be copied from
    2 June 2029; an objection on 1 June 2029 is in time. -/
theorem art35_example :
    unionOutcome ⟨2029, 3, 1⟩ ⟨2029, 6, 2⟩ none false = .similarMeasures ∧
    unionOutcome ⟨2029, 3, 1⟩ ⟨2029, 6, 2⟩ (some ⟨2029, 6, 1⟩) false =
      .commissionDecides ∧
    unionOutcome ⟨2029, 3, 1⟩ ⟨2029, 5, 1⟩ none false = .pending := by decide

/-- Art. 35(10): the reimbursement of repairs done at the registration holder's expense before
    the corrective measure, capped at the cost of the repairs that measure requires. -/
def reimbursement (paidCents requiredCostCents : Nat) : Nat := min paidCents requiredCostCents

/-- Art. 35(10): the reimbursement never exceeds the cost of the required repairs. -/
theorem reimbursement_le (p c : Nat) : reimbursement p c ≤ c := Nat.min_le_right _ _

/-- Art. 36(2), (3): after a refusal of recognition notified on `notified`, the granting
    authority's reaction. -/
inductive Art36Reaction where
  /-- Art. 36(2): confirms the non-compliance. -/
  | confirms
  /-- Art. 36(3): objects. -/
  | objects
  deriving DecidableEq, Repr

/-- Art. 36(2), (3): the consequence of a reaction on `reacted` to a refusal notified on
    `notified`: withdrawal (`some true`), Commission consultation (`some false`), or neither
    (`none`, reaction outside the 1-month period). -/
def art36Consequence (notified reacted : Date) (r : Art36Reaction) : Option Bool :=
  if reacted ≤ notified.addMonths 1 then
    match r with
    | .confirms => some true
    | .objects => some false
  else none

/-! ## Technical services (Arts. 40, 41, 43, 44) -/

/-- Art. 40(1): the categories of activities of technical services. -/
inductive ServiceCategory where
  /-- Art. 40(1)(a): tests in their own facilities. -/
  | A
  /-- Art. 40(1)(b): supervision of tests in the manufacturer's or a third party's facilities. -/
  | B
  /-- Art. 40(1)(c): assessment and monitoring of conformity of production procedures. -/
  | C
  /-- Art. 40(1)(d): tests or inspections for surveillance of conformity of production. -/
  | D
  deriving DecidableEq, Repr

/-- Art. 40(1), (2), Art. 41(1): kinds of technical service. -/
inductive ServiceKind where
  /-- Art. 38(2): an independent body established under national law. -/
  | independent
  /-- Art. 40(2): the approval authority itself. -/
  | approvalAuthority
  /-- Art. 41: an accredited in-house technical service of the manufacturer. -/
  | inHouse
  deriving DecidableEq, Repr

/-- Art. 40(1), (2), Art. 41(1): whether a service of kind `k` may be designated for `c`. -/
def mayBeDesignated (k : ServiceKind) (c : ServiceCategory) : Bool :=
  match k with
  | .inHouse => c == .A
  | _ => true

/-- Art. 41(1): an in-house service cannot monitor conformity of production. -/
theorem inHouse_not_C : mayBeDesignated .inHouse .C = false := rfl

/-- Art. 43(2): the assessment report is reviewed at least every 3 years. -/
def reassessmentDue (lastReview : Date) : Date := lastReview.addMonths 36

/-- Art. 44(2), Art. 41(3): a technical service may act for the approval authority only if
    notified beforehand to the Commission; an in-house service need not be notified. -/
def mayAct (k : ServiceKind) (c : ServiceCategory) (notified : Bool) : Bool :=
  mayBeDesignated k c && (notified || k == .inHouse)

/-! ## Penalties (Art. 53) -/

/-- Art. 53(2)(a) to (g): infringements that must be subject to penalties. -/
inductive Infringement where
  /-- Art. 53(2)(a): false declarations in approval procedures or under Chapter X measures. -/
  | falseDeclaration
  /-- Art. 53(2)(b): falsified test results. -/
  | falsifiedTests
  /-- Art. 53(2)(c): withholding data that could lead to recall, refusal or withdrawal. -/
  | withholdingData
  /-- Art. 53(2)(d): refusal to provide access to information. -/
  | refusalOfAccess
  /-- Art. 53(2)(e): marketing machinery subject to approval without approval, or falsifying
      documents or markings. -/
  | noApproval
  /-- Art. 53(2)(f): economic operators not fulfilling their obligations. -/
  | operatorObligations
  /-- Art. 53(2)(g): technical services not meeting designation requirements. -/
  | technicalServiceRequirements
  deriving DecidableEq, Repr

/-- Art. 53(2): points (e) and (f) concern economic operators, point (g) technical services; the
    other points apply to anyone. `isTechnicalService` marks a technical service. -/
def penaltyRequired (isTechnicalService : Bool) (i : Infringement) : Bool :=
  match i with
  | .noApproval | .operatorObligations => !isTechnicalService
  | .technicalServiceRequirements => isTechnicalService
  | _ => true

/-- Art. 53(2)(b): falsifying test results is penalised whoever does it. -/
theorem falsified_always (t : Bool) : penaltyRequired t .falsifiedTests = true := rfl

/-- Art. 53 and Art. 56: on 24 December 2026 no penalty for an infringement of this Regulation
    can yet be required, since Art. 53 does not apply. -/
theorem no_penalties_today : articleApplies 53 ⟨2026, 12, 24⟩ = false := by decide

/-! ## Transitional national law (Art. 55) -/

/-- Art. 55: a Member State may apply national type-approval law to a machine placed on the
    market on `placed`, assessed on `today`. -/
def nationalLawAllowed (placed today : Date) : Bool :=
  decide (application ≤ placed) && decide (placed ≤ nationalLawEnd)
    && decide (today ≤ nationalLawEnd)

/-- Art. 55: the window covers exactly eight years of placings. -/
theorem art55_window :
    nationalLawAllowed ⟨2028, 1, 29⟩ ⟨2028, 1, 29⟩ = true ∧
    nationalLawAllowed ⟨2036, 1, 29⟩ ⟨2036, 1, 29⟩ = true ∧
    nationalLawAllowed ⟨2036, 1, 30⟩ ⟨2036, 1, 30⟩ = false ∧
    nationalLawAllowed ⟨2028, 1, 28⟩ ⟨2028, 1, 28⟩ = false := by decide

end EuLaw.InternalMarket.NonRoadMachineryRoads
