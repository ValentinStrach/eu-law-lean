import EuLawLean.Procurement.Concessions
import EuLawLean.Procurement.Utilities
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2022/1031: International Procurement Instrument (IPI)

Regulation (EU) 2022/1031 of the European Parliament and of the Council of 23 June 2022 on the
access of third-country economic operators, goods and services to the Union's public
procurement and concession markets and procedures supporting negotiations on access of Union
economic operators, goods and services to the public procurement and concession markets of
third countries (International Procurement Instrument, IPI) (OJ L 173, 30.6.2022, p. 1),
ELI <http://data.europa.eu/eli/reg/2022/1031/oj>. Version used: the original text 32022R1031
(CELLAR, 11 December 2026). CELLAR records no amending act and no corrigendum, so the original
text is the text in force.

The Regulation applies on top of Directives 2014/23/EU, 2014/24/EU and 2014/25/EU (Art. 1(2)).
This module reuses their thresholds (`EuLaw.Procurement.thresholdsAt`,
`Concessions.thresholdAt`, `Utilities.utilThresholdsAt`) for Art. 6(5) and Art. 8(1), the sum
`Value.total`, the time-limit rules of Regulation 1182/71 for the deadlines, the
entry-into-force rule of `Institutions.OfficialJournal`, and the examination procedure of
`Institutions.Comitology` for Art. 11(3).

## Checked figures and rules

* Art. 1(1) and (2): measures concern non-covered procurement (Art. 2(1)(k)) under the three
  procurement Directives. Art. 1(4): the Regulation applies to procedures launched after its
  entry into force; an IPI measure applies only to procedures launched between its entry into
  force and its expiry, withdrawal or suspension.
* Art. 2(1)(d): score adjustment: relative diminution of the score by a percentage; where price
  or cost is the only award criterion, relative increase of the price offered, for evaluation
  only. Art. 2(2): works are treated as services except in Art. 6(3) and (7).
* Art. 3(1): origin of a natural person: nationality or right of permanent residence; of a legal
  person: the country of constitution if it carries on substantive business operations there,
  otherwise the origin of the persons with dominant influence, presumed where they hold the
  majority of the subscribed capital, control the majority of the votes or can appoint more than
  half of the administrative, management or supervisory body.
* Art. 3(2): a group is caught if one member originates in the targeted country, unless those
  members together amount to less than 15 % of the value of the tender and none is necessary to
  fulfil the majority of at least one selection criterion.
* Art. 3(3): exclusion of an operator that fails, without reasonable explanation, to provide
  the information requested and thereby prevents verification of its origin.
* Art. 3(4): origin of goods under Art. 60 of the Union Customs Code; origin of a service is
  that of the operator providing it.
* Art. 4: no investigation against least developed countries (Annex IV to Regulation 978/2012)
  unless there is evidence of circumvention.
* Art. 5(1): initiation on the Commission's initiative or on a substantiated complaint of a
  Union interested party or a Member State, made through the online tool. Art. 5(3): the
  investigation and consultations are concluded within nine months of initiation, extendable
  by five months. Art. 5(5): termination where the practice is not maintained or there is no
  serious and recurrent impairment. Art. 5(6): suspension on satisfactory corrective action or
  on commitments to end or phase out the practice no later than six months after undertaking
  them. Art. 5(7): resumption. Art. 5(1), (3), (5) and (8): notices in the Official Journal.
* Art. 6(1) and (2): an IPI measure is adopted where a third-country measure or practice exists
  and the measure is in the Union's interest. Art. 6(4) and (8)(d): the measure applies only
  above the thresholds it sets, which must be at or above EUR 15 000 000 (works and concessions)
  and EUR 5 000 000 (goods and services), net of VAT. Art. 6(5): specific contracts under a DPS
  are covered where the DPS is, except those below the Directive thresholds; contracts based on
  a framework agreement and small lots under Art. 5(10) of Directive 2014/24/EU or Art. 16(10)
  of Directive 2014/25/EU are not. Art. 6(6): score adjustment or exclusion. Art. 6(7): the
  adjustment does not affect the price paid. Art. 6(8): adjustment up to 50 % of the evaluation
  score; twice that percentage where price or cost is the only criterion. Art. 6(10):
  withdrawal, suspension and reinstatement. Art. 6(11): expiry five years after entry into
  force, extension by five years, review notice no later than nine months before expiry, review
  concluded within six months.
* Art. 7: exemption list of local contracting authorities in administrative units below 50 000
  inhabitants; granted only if the contracts of the non-exempted authorities exceed 80 % of the
  total value of above-threshold contracts over the three years before the 31 December preceding
  the request; valid three years.
* Art. 8(1): duties of the successful tenderer: subcontract no more than 50 % of the value to
  operators of the targeted country; for supply contracts, goods and services of that origin no
  more than 50 % of the value; evidence on request; proportionate charge between 10 % and 30 %
  of the value for non-observance. They also apply to contracts based on a framework agreement
  subject to the measure, at or above the Directive thresholds. Art. 8(2): it suffices to show
  that more than 50 % of the value originates elsewhere; evidence must be requested on
  reasonable indications of non-compliance or for groups with a legal person of the targeted
  country.
* Art. 9: the authority may decide not to apply the measure where only tenders from the targeted
  country meet the requirements, or for overriding reasons of public interest; it informs the
  Commission no later than thirty days after the award, with the items (a) to (e).
* Art. 11(3): where the committee delivers no opinion on a draft exclusion measure, the
  Commission shall not adopt it (Art. 5(4) third subparagraph of Regulation 182/2011).
* Art. 12: guidelines within six months from 29 August 2022. Art. 13(1): first report by
  30 August 2025, then at least every two years. Art. 14: review no later than four years after
  the adoption of an implementing act or 30 August 2027, whichever is earlier, then every five
  years. Art. 15: entry into force on the sixtieth day following publication (29 August 2022).

## Corrections to the brief

* The exceptions are in Art. 9, not Art. 6(9); they are "only tenders from the targeted country
  meet the requirements" and overriding public interest. There is no SME exception (SMEs appear
  only in recital 84, on the guidelines). Art. 6(9) is the Commission's choice of the
  proportionate kind of measure.
* The 50 % rules are in Art. 8(1)(a) and (b), not Art. 3; Art. 3(2) has a 15 % rule for groups.
* The 50 % cap on the score adjustment applies to every category (Art. 6(8)), doubled where price
  or cost is the only award criterion.
* EUR 15 000 000 and EUR 5 000 000 are floors for the threshold each measure sets.

## CJEU

*Kolin Inşaat Turizm Sanayi ve Ticaret* (C-652/22, judgment of 22 October 2024, Grand Chamber,
operative part read on CELLAR): the request for a preliminary ruling was inadmissible. The Court
recalled (para. 15) that the Regulation entered into force on 29 August 2022, which
`entryIntoForce_eq` confirms, and held (paras. 59 to 63) that the access of operators of third
countries without an agreement is an exclusive Union competence, confirmed by the Regulation,
and that absent Union acts the contracting entity decides whether to admit them. Not modelled
beyond the input `Proc.coveredByAgreement`.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

* Amounts in euro cents; the Directive thresholds of the reused modules are in euros, compared
  as `100 * threshold ≤ value`. Percentages in basis points.
* Art. 6(4) first says "above a threshold" and then "equal to or above": a procedure at exactly
  the threshold is covered.
* Art. 2(2) excludes "Article 6(3) and (7)" from the assimilation of works to services, while the
  works threshold is in Art. 6(4) and 6(8)(d); following the wording of Art. 6(4), works use the
  EUR 15 000 000 floor.
* Art. 5(3): the extended period is read as fourteen months from initiation (not nine months
  and then five months from the end of the first period, which differ at month ends).
* Art. 6(11): each extension is for five years and may be repeated after a new review;
  `extensions` counts them. Expiry is a duration (`Period.lastDay`, no Art. 3(4) shift); the
  review notice is in time if nine months after it fall on or before the expiry day.
* Art. 1(4): a measure covers procedures launched on or after its entry into force, up to and
  including its expiry day, and before its withdrawal or suspension (reinstatement is a new
  measure date).
* Art. 3(1)(a): a natural person originates in every country of nationality and of permanent
  residence. Art. 3(1)(b)(ii): the country of each controller is an input (no recursion through
  chains of legal persons); "majority" means more than half.
* Art. 3(2): the 15 % test aggregates all group members from the targeted country.
* Art. 5(6)(b): the six months run from the undertaking of the commitments, counted as a
  duration (no shift to a working day).
* Art. 7(2): the three years are the calendar years ending on the 31 December preceding the
  request.
* Art. 8(1): `otherOrigin` is the part of the contract value originating in countries other than
  the targeted one.
* Art. 14: "an implementing act" is the first IPI implementing act.
* Commission assessments (Union interest, proportionality, alternative sources of supply,
  serious and recurrent impairment, strict necessity under Art. 7(3)) are Boolean inputs.

Not modelled: the content of the notices and reports (Arts. 5(1), 5(4), 13), the scope of a
measure by CPV codes and categories (Art. 6(8)(a) to (c), an input), remedies (Art. 10, which
refers to Directives 89/665/EEC and 92/13/EEC), and the origin of goods under the Union Customs
Code (an input).
-/

namespace EuLaw.Procurement.InternationalProcurement

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Calendar helper -/

/-- Helper for Arts. 5(3) and 6(11): adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · have l1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    have l2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    simp only [Date.addMonths, Date.key]
    generalize min d.day _ = da at *
    generalize min d.day _ = db
    generalize d.year * 12 + (d.month - 1) = base at *
    omega

/-! ## Key dates (Arts. 1(4), 12 to 15) -/

/-- Art. 15: publication in the Official Journal (OJ L 173, 30.6.2022). -/
def published : Date := ⟨2022, 6, 30⟩

/-- Art. 15: entry into force on the sixtieth day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce published (some (.nthDayFollowing 60))

/-- Art. 15 and Art. 12: the Regulation entered into force on 29 August 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 8, 29⟩ := by decide

/-- Art. 1(4): the Regulation applies to procurement procedures launched after its entry into
    force. -/
def regulationApplies (launched : Date) : Bool := decide (entryIntoForce.toDays < launched.toDays)

/-- Art. 12: last day for the Commission's guidelines, six months from 29 August 2022 (the date
    stated in Art. 12, equal to `entryIntoForce` by `entryIntoForce_eq`). -/
def guidelinesDeadline : Date := Date.addMonths ⟨2022, 8, 29⟩ 6

/-- Art. 12: the guidelines were due by 28 February 2023 (no 29 February in 2023). -/
theorem guidelinesDeadline_eq : guidelinesDeadline = ⟨2023, 2, 28⟩ := by decide

/-- Art. 13(1): the first report on the application of the Regulation is due by 30 August
    2025. -/
def firstReport : Date := ⟨2025, 8, 30⟩

/-- Art. 13(1): the `n`th later report is due at the latest two years after the previous one
    (`n = 0` is the first report). -/
def reportDue (n : Nat) : Date := firstReport.addMonths (24 * n)

/-- Art. 14: the long-stop date of the first review. -/
def reviewLongStop : Date := ⟨2027, 8, 30⟩

/-- Art. 14: the first review is due four years after the adoption of the first implementing
    act or on 30 August 2027, whichever is earlier. -/
def firstReviewDue (firstImplementingAct : Option Date) : Date :=
  match firstImplementingAct with
  | none => reviewLongStop
  | some a =>
    if (a.addMonths 48).toDays ≤ reviewLongStop.toDays then a.addMonths 48 else reviewLongStop

/-- Art. 14: the first review is never due after 30 August 2027. -/
theorem firstReviewDue_le (a : Option Date) :
    (firstReviewDue a).toDays ≤ reviewLongStop.toDays := by
  cases a with
  | none => exact Nat.le_refl _
  | some a =>
    simp only [firstReviewDue]
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 14: the `n`th later review, every five years after the first. -/
def reviewDue (firstImplementingAct : Option Date) (n : Nat) : Date :=
  (firstReviewDue firstImplementingAct).addMonths (60 * n)

/-! ## Countries and origin (Arts. 2(1)(n), 3) -/

/-- Art. 2(1)(n): a country, any State or separate customs territory, named by a code. -/
abbrev Country := String

/-- Art. 3(1), second subparagraph: a person or persons who may exercise influence over a legal
    person. -/
structure Controller where
  /-- Country of origin of the controlling person (an input). -/
  country : Country
  /-- Share of the subscribed capital held directly or indirectly, in basis points. -/
  capitalBp : Nat := 0
  /-- Share of the votes attaching to shares, in basis points. -/
  votesBp : Nat := 0
  /-- Members of the administrative, management or supervisory body it can appoint. -/
  appoints : Nat := 0
  /-- Dominant influence shown otherwise, by ownership, financial participation or the rules
      governing the legal person (Art. 3(1)(b)(ii)). -/
  otherwiseDominant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1), second subparagraph, (a) to (c): presumption of dominant influence: majority of
    the capital, majority of the votes, or power to appoint more than half of the body. -/
def Controller.presumedDominant (boardSize : Nat) (c : Controller) : Bool :=
  decide (c.capitalBp > 5000) || decide (c.votesBp > 5000) || decide (2 * c.appoints > boardSize)

/-- Art. 3(1)(b)(ii): dominant influence, presumed or otherwise shown. -/
def Controller.dominant (boardSize : Nat) (c : Controller) : Bool :=
  c.presumedDominant boardSize || c.otherwiseDominant

/-- Art. 2(1)(a) and 3(1): an economic operator. -/
inductive Operator where
  /-- Art. 3(1)(a): a natural person, with the countries of nationality and of permanent
      residence. -/
  | natural (nationalities : List Country) (permanentResidence : List Country)
  /-- Art. 3(1)(b): a legal person: country of constitution, whether it carries on substantive
      business operations there, size of its administrative, management or supervisory body,
      and its controllers. -/
  | legal (constitutedIn : Country) (substantiveOperations : Bool) (boardSize : Nat)
      (controllers : List Controller)
  deriving Repr

/-- Art. 3(1): the countries in which an operator originates. -/
def Operator.origins : Operator → List Country
  | .natural n r => n ++ r
  | .legal c ops bs ctrl =>
    if ops then [c] else (ctrl.filter (fun k => k.dominant bs)).map (fun k => k.country)

/-- Art. 3(1): the operator originates in country `c`. -/
def Operator.originatesIn (o : Operator) (c : Country) : Bool := o.origins.contains c

/-- Art. 3(1)(b)(i): a legal person with substantive business operations in its country of
    constitution originates there only, whoever controls it. -/
theorem substantive_operations_prevail (c : Country) (bs : Nat) (ctrl : List Controller) :
    (Operator.legal c true bs ctrl).origins = [c] := by
  simp [Operator.origins]

/-- Art. 3(1)(b)(ii): a letterbox company takes the origin of a controller holding the majority
    of its capital. -/
theorem letterbox_takes_controller_origin (c home : Country) (bs : Nat) (k : Controller)
    (hk : k.country = home) (hcap : k.capitalBp > 5000) :
    (Operator.legal c false bs [k]).originatesIn home = true := by
  have hd : k.dominant bs = true := by
    simp [Controller.dominant, Controller.presumedDominant, hcap]
  simp [Operator.originatesIn, Operator.origins, hd, hk]

/-- Art. 3(1), second subparagraph: exactly half of the capital is not a majority. -/
theorem half_capital_not_presumed :
    ({ country := "X", capitalBp := 5000 } : Controller).presumedDominant 4 = false := by decide

/-- Art. 3(2): a member of a group submitting a tender. -/
structure Member where
  operator : Operator
  /-- Value of its participation in the tender, in cents. -/
  share : Nat
  /-- It is necessary to fulfil the majority of at least one selection criterion. -/
  necessaryForSelection : Bool := false
  deriving Repr

/-- Art. 3(2): the group's tender is caught by a measure against country `c`: at least one member
    originates in `c`, and those members together reach 15 % of the value of the tender or one of
    them is necessary to fulfil the majority of a selection criterion. -/
def groupCaught (c : Country) (ms : List Member) : Bool :=
  let caught := ms.filter (fun m => m.operator.originatesIn c)
  !caught.isEmpty &&
    (decide (100 * Value.total (caught.map (·.share)) ≥ 15 * Value.total (ms.map (·.share))) ||
      caught.any (·.necessaryForSelection))

/-- Art. 2(1)(m) and 3(2): a tenderer, alone or as a group. -/
inductive Tenderer where
  | single (o : Operator)
  | group (ms : List Member)
  deriving Repr

/-- Art. 3(1) and 3(2): the tender is from an operator originating in country `c`. -/
def Tenderer.caught (c : Country) : Tenderer → Bool
  | .single o => o.originatesIn c
  | .group ms => groupCaught c ms

/-- Art. 3(2), first subparagraph: a group with no member from `c` is never caught. -/
theorem group_without_member_not_caught (c : Country) (ms : List Member)
    (h : ∀ m ∈ ms, m.operator.originatesIn c = false) : groupCaught c ms = false := by
  have : ms.filter (fun m => m.operator.originatesIn c) = [] := by
    rw [List.filter_eq_nil_iff]; intro m hm; simp [h m hm]
  simp [groupCaught, this]

/-- Art. 3(3): exclusion of an operator that, without reasonable explanation, fails to provide
    the information requested on its origin and thereby prevents its verification. -/
def excludedForUnverifiedOrigin (requested failed reasonableExplanation preventsVerification :
    Bool) : Bool :=
  requested && failed && !reasonableExplanation && preventsVerification

/-- Art. 3(4) and 2(2): the origin of a service (including the execution of works) is that of
    the operator providing it. -/
def serviceOrigins (provider : Operator) : List Country := provider.origins

/-! ## Investigation and consultations (Arts. 4, 5) -/

/-- Art. 5(1): who initiates an investigation. -/
inductive Initiator where
  | ownInitiative
  /-- Substantiated complaint of a Union interested party (Art. 2(1)(h)). -/
  | unionInterestedParty
  | memberState
  deriving DecidableEq, Repr

/-- Art. 4 and 5(1): the Commission may initiate an investigation: complaints must be
    substantiated and submitted through the online tool, and a least developed country listed in
    Annex IV to Regulation 978/2012 is investigated only on evidence of circumvention. -/
def mayInitiate (i : Initiator) (substantiated viaOnlineTool leastDeveloped circumvention : Bool) :
    Bool :=
  (!leastDeveloped || circumvention) &&
    match i with
    | .ownInitiative => true
    | .unionInterestedParty | .memberState => substantiated && viaOnlineTool

/-- Art. 4: without evidence of circumvention, no investigation against a least developed
    country, whoever asks. -/
theorem ldc_exempt (i : Initiator) (s t : Bool) : mayInitiate i s t true false = false := by
  simp [mayInitiate]

/-- Art. 5(3): last day (Regulation 1182/71) to conclude the investigation and consultations
    initiated on `init`: nine months, or fourteen with the five-month extension. -/
def investigationDeadline (hol : List Date) (init : Date) (extended : Bool) : Nat :=
  periodEnd hol init (.months (if extended then 14 else 9))

/-- Art. 5(3): the extension never shortens the period. -/
theorem investigationDeadline_le_extended (hol : List Date) {init : Date} (h : init.Valid) :
    investigationDeadline hol init false ≤ investigationDeadline hol init true := by
  have h1 : (init.addMonths 9).toDays ≤ (init.addMonths 14).toDays :=
    addMonths_le_addMonths h (by decide)
  have h2 := nextWorkingDay_mono hol h1
  simp only [investigationDeadline, periodEnd, Period.twoDaysOrMore, Period.lastDay]
  simp only [Bool.false_eq_true, ite_false, ite_true]
  show max _ _ ≤ max _ _
  omega

/-- Art. 5(3): the deadline is a working day after the nine months have elapsed. -/
theorem investigationDeadline_after (hol : List Date) (init : Date) (e : Bool) :
    (init.addMonths (if e then 14 else 9)).toDays ≤ investigationDeadline hol init e := by
  show Period.lastDay init (.months (if e then 14 else 9)) ≤
    periodEnd hol init (.months (if e then 14 else 9))
  exact lastDay_le_periodEnd hol init _

/-- Art. 5(1), (3), (5) and (8): steps of the investigation. -/
inductive Step where
  | initiation
  | extension
  | termination
  | suspension
  | resumption
  /-- Art. 5(4): report on conclusion, made public and presented to Parliament and Council. -/
  | report
  deriving DecidableEq, Repr

/-- Art. 5(1), (3), (5) and (8): steps requiring a notice in the Official Journal (the report
    of Art. 5(4) is made public otherwise). -/
def Step.ojNotice : Step → Bool
  | .report => false
  | _ => true

/-- Art. 5(6)(b): commitments qualify only if the practice is ended or phased out no later than
    six months after they are undertaken. -/
def commitmentInTime (undertaken phaseOut : Date) : Bool :=
  decide (phaseOut.toDays ≤ Period.lastDay undertaken (.months 6))

/-- Art. 5(6): the Commission may suspend the investigation on satisfactory corrective action or
    on qualifying commitments (`commitment`: undertaking and phase-out dates). -/
def maySuspend (satisfactoryCorrective : Bool) (commitment : Option (Date × Date)) : Bool :=
  satisfactoryCorrective ||
    match commitment with
    | none => false
    | some (u, p) => commitmentInTime u p

/-- Art. 5(7): a suspended investigation must be resumed once the reasons are no longer valid. -/
def mustResume (suspended reasonsStillValid : Bool) : Bool := suspended && !reasonsStillValid

/-- Art. 5(5) and 2(1)(i): the Commission's finding at the end of the investigation. -/
inductive Finding where
  | notMaintained
  | noSeriousRecurrentImpairment
  | practiceExists
  deriving DecidableEq, Repr

/-- Arts. 5(5), 6(1) and 6(2): what follows the investigation. -/
inductive Outcome where
  | terminate
  /-- A practice exists but a measure is not in the Union's interest. -/
  | noMeasure
  | adoptMeasure
  deriving DecidableEq, Repr

/-- Arts. 5(5), 6(1) and 6(2): termination, no measure, or adoption of an IPI measure. -/
def outcome (f : Finding) (unionInterest : Bool) : Outcome :=
  match f with
  | .practiceExists => if unionInterest then .adoptMeasure else .noMeasure
  | _ => .terminate

/-- Arts. 6(1) and 6(2): a measure is adopted exactly when a practice exists and the measure is
    in the Union's interest. -/
theorem adopt_iff (f : Finding) (u : Bool) :
    outcome f u = .adoptMeasure ↔ f = .practiceExists ∧ u = true := by
  cases f <;> cases u <;> simp [outcome]

/-! ## IPI measures (Art. 6) -/

/-- Art. 6(4): the categories with distinct thresholds. -/
inductive Category where
  | works
  | concession
  | goods
  | services
  deriving DecidableEq, Repr

/-- Art. 6(4): works and concessions share the higher threshold. -/
def Category.worksOrConcession : Category → Bool
  | .works | .concession => true
  | .goods | .services => false

/-- Art. 6(6): the two kinds of IPI measure. -/
inductive Kind where
  /-- Art. 6(6)(a): score adjustment. -/
  | scoreAdjustment
  /-- Art. 6(6)(b): exclusion of tenders. -/
  | exclusion
  deriving DecidableEq, Repr

/-- Art. 6(4): floor of the threshold for works and concessions, EUR 15 000 000 in cents. -/
def floorWorksConcessions : Nat := 1500000000

/-- Art. 6(4): floor of the threshold for goods and services, EUR 5 000 000 in cents. -/
def floorGoodsServices : Nat := 500000000

/-- Art. 6(8), second subparagraph: maximum score adjustment, 50 % in basis points. -/
def maxAdjustmentBp : Nat := 5000

/-- Art. 6(1) and 6(8): an IPI measure as adopted by implementing act. -/
structure Measure where
  /-- The third country concerned. -/
  country : Country
  kind : Kind
  /-- Art. 6(8)(d): threshold for works and concessions, in cents, net of VAT. -/
  thresholdWorksConcessions : Nat
  /-- Art. 6(8)(d): threshold for goods and services, in cents, net of VAT. -/
  thresholdGoodsServices : Nat
  /-- Art. 6(8)(e): score adjustment in basis points of the evaluation score. -/
  adjustmentBp : Nat := 0
  /-- Art. 1(4): entry into force of the implementing act. -/
  inForce : Date
  /-- Art. 6(11): number of five-year extensions. -/
  extensions : Nat := 0
  /-- Art. 6(10): date of withdrawal or suspension, if any. -/
  stoppedOn : Option Date := none
  deriving Repr

/-- Art. 6(4), 6(8)(d) and 6(8) second subparagraph: thresholds at or above the floors; for a
    score adjustment, a positive percentage of at most 50 %. -/
def Measure.wellFormed (m : Measure) : Bool :=
  decide (floorWorksConcessions ≤ m.thresholdWorksConcessions) &&
    decide (floorGoodsServices ≤ m.thresholdGoodsServices) &&
    match m.kind with
    | .scoreAdjustment => decide (0 < m.adjustmentBp) && decide (m.adjustmentBp ≤ maxAdjustmentBp)
    | .exclusion => true

/-- Art. 6(8), second subparagraph: where price or cost is the only award criterion, the
    adjustment is twice the percentage. -/
def Measure.priceAdjustmentBp (m : Measure) : Nat := 2 * m.adjustmentBp

/-- Art. 6(8): the price adjustment never exceeds 100 %. -/
theorem priceAdjustment_le (m : Measure) (h : m.wellFormed = true) (hk : m.kind = .scoreAdjustment) :
    m.priceAdjustmentBp ≤ 10000 := by
  have h' : m.adjustmentBp ≤ maxAdjustmentBp := by
    unfold Measure.wellFormed at h
    rw [hk] at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2.2
  unfold maxAdjustmentBp at h'
  simp only [Measure.priceAdjustmentBp]
  omega

/-- Art. 6(4) and 6(8)(d): the threshold of the measure for a category. -/
def Measure.threshold (m : Measure) (c : Category) : Nat :=
  if c.worksOrConcession then m.thresholdWorksConcessions else m.thresholdGoodsServices

/-- Art. 6(4): a well-formed measure never sets a threshold below the floor of the category. -/
theorem threshold_ge_floor (m : Measure) (h : m.wellFormed = true) (c : Category) :
    (if c.worksOrConcession then floorWorksConcessions else floorGoodsServices) ≤ m.threshold c := by
  simp only [Measure.wellFormed, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Measure.threshold]
  split
  · exact h.1.1
  · exact h.1.2

/-- Art. 6(11): day number of the expiry of the measure, five years from entry into force and
    five more for each extension. -/
def Measure.expiryDay (m : Measure) : Nat := Period.lastDay m.inForce (.years (5 * (m.extensions + 1)))

/-- Art. 6(11): an extension postpones expiry. -/
theorem expiry_extension (m : Measure) (h : m.inForce.Valid) :
    m.expiryDay ≤ ({ m with extensions := m.extensions + 1 } : Measure).expiryDay := by
  simp only [Measure.expiryDay, Period.lastDay]
  exact addMonths_le_addMonths h (by omega)

/-- Art. 6(11): the review notice is in time if published no later than nine months before
    expiry. -/
def Measure.reviewNoticeInTime (m : Measure) (notice : Date) : Bool :=
  decide ((notice.addMonths 9).toDays ≤ m.expiryDay)

/-- Art. 6(11): last day (Regulation 1182/71) to conclude the review, six months from the
    notice. -/
def reviewDeadline (hol : List Date) (notice : Date) : Nat := periodEnd hol notice (.months 6)

/-- Art. 6(11): a review opened in time ends, before any shift to a working day, no later than
    the expiry of the measure. -/
theorem review_before_expiry (m : Measure) {notice : Date} (hv : notice.Valid)
    (h : m.reviewNoticeInTime notice = true) :
    Period.lastDay notice (.months 6) ≤ m.expiryDay := by
  simp only [Measure.reviewNoticeInTime, decide_eq_true_eq] at h
  have := addMonths_le_addMonths hv (show 6 ≤ 9 by decide)
  simp only [Period.lastDay]
  exact Nat.le_trans this h

/-- Art. 1(4) and 6(10): the measure covers a procedure launched on `launched`: on or after its
    entry into force, no later than its expiry, and before any withdrawal or suspension. -/
def Measure.activeFor (m : Measure) (launched : Date) : Bool :=
  decide (m.inForce.toDays ≤ launched.toDays) && decide (launched.toDays ≤ m.expiryDay) &&
    match m.stoppedOn with
    | none => true
    | some s => decide (launched.toDays < s.toDays)

/-! ## Procedures within the scope of a measure (Arts. 1, 6(5), 7) -/

/-- Art. 1(2): the Directive under which the procedure is run. -/
inductive Regime where
  /-- Directive 2014/24/EU. -/
  | publicSector
  /-- Directive 2014/25/EU. -/
  | utilities
  /-- Directive 2014/23/EU. -/
  | concessions
  deriving DecidableEq, Repr

/-- Art. 6(5) and 8(1): the threshold of Art. 4 of Directive 2014/24/EU, Art. 15 of Directive
    2014/25/EU or Art. 8 of Directive 2014/23/EU applicable on a date, in euros (`none` outside
    2024 to 2027, where the reused modules have no figures). -/
def directiveThresholdAt (r : Regime) (p : EuLaw.Procurement.Procurement) (d : Date) : Option Nat :=
  match r with
  | .publicSector => (EuLaw.Procurement.thresholdsAt d).map (fun t => t.threshold p)
  | .utilities => (Utilities.utilThresholdsAt d).map (fun t => t.threshold p)
  | .concessions => Concessions.thresholdAt d

/-- Art. 6(5): how the contract is awarded. -/
inductive Route where
  /-- A procurement procedure of its own. -/
  | ordinary
  /-- A specific contract under a dynamic purchasing system; `dpsSubject`: the measure applies
      to the system. -/
  | dpsSpecific (dpsSubject : Bool)
  /-- A contract based on a framework agreement; `frameworkSubject`: the framework agreement was
      subject to the measure (relevant for Art. 8(1)). -/
  | frameworkCallOff (frameworkSubject : Bool)
  /-- A lot awarded under Art. 5(10) of Directive 2014/24/EU or Art. 16(10) of Directive
      2014/25/EU. -/
  | smallLot
  deriving DecidableEq, Repr

/-- Arts. 1, 6(5), 6(8) and 7: a procurement procedure. -/
structure Proc where
  category : Category
  regime : Regime := .publicSector
  /-- Art. 2(1)(c): estimated value under the Directives, in cents, net of VAT. -/
  valueCents : Nat
  /-- Date the procedure was launched (Art. 1(4)). -/
  launched : Date
  route : Route := .ordinary
  /-- Art. 6(5) and 8(1): the applicable Directive threshold in euros (see
      `directiveThresholdAt`). -/
  directiveThreshold : Nat := 0
  /-- Art. 6(8)(a) to (c): within the sectors, categories of authorities and categories of
      operators of the measure. -/
  inMeasureScope : Bool := true
  /-- Art. 2(1)(k) and 1(3): the Union has market access commitments for this procurement
      towards the country (covered procurement). -/
  coveredByAgreement : Bool := false
  /-- Art. 7: the contracting authority is on an exemption list. -/
  exemptAuthority : Bool := false
  deriving Repr

/-- Arts. 1(4), 2(1)(k), 6(4), 6(5), 6(8) and 7: the measure applies to the procedure. -/
def Measure.appliesTo (m : Measure) (p : Proc) : Bool :=
  p.inMeasureScope && !p.coveredByAgreement && !p.exemptAuthority &&
    regulationApplies p.launched && m.activeFor p.launched &&
    match p.route with
    | .ordinary => decide (m.threshold p.category ≤ p.valueCents)
    | .dpsSpecific s => s && decide (100 * p.directiveThreshold ≤ p.valueCents)
    | .frameworkCallOff _ | .smallLot => false

/-- Art. 6(5): contracts based on a framework agreement are never subject to the measure. -/
theorem framework_not_subject (m : Measure) (p : Proc) (s : Bool)
    (h : p.route = .frameworkCallOff s) : m.appliesTo p = false := by
  simp [Measure.appliesTo, h]

/-- Art. 6(5): small lots are never subject to the measure. -/
theorem smallLot_not_subject (m : Measure) (p : Proc) (h : p.route = .smallLot) :
    m.appliesTo p = false := by
  simp [Measure.appliesTo, h]

/-- Art. 2(1)(k): covered procurement is outside every measure. -/
theorem covered_not_subject (m : Measure) (p : Proc) (h : p.coveredByAgreement = true) :
    m.appliesTo p = false := by
  simp [Measure.appliesTo, h]

/-- Art. 7(1): an authority on the exemption list is outside every measure. -/
theorem exempt_not_subject (m : Measure) (p : Proc) (h : p.exemptAuthority = true) :
    m.appliesTo p = false := by
  simp [Measure.appliesTo, h]

/-- Art. 6(4): under a well-formed measure, an ordinary procedure below the floor of its
    category is never subject. -/
theorem below_floor_not_subject (m : Measure) (hw : m.wellFormed = true) (p : Proc)
    (hr : p.route = .ordinary)
    (hv : p.valueCents < if p.category.worksOrConcession then floorWorksConcessions
      else floorGoodsServices) :
    m.appliesTo p = false := by
  have hf := threshold_ge_floor m hw p.category
  have hlt : ¬ m.threshold p.category ≤ p.valueCents := by omega
  simp [Measure.appliesTo, hr, hlt]

/-- Art. 6(4): applicability is monotone in the estimated value. -/
theorem appliesTo_mono (m : Measure) (p : Proc) {v : Nat} (hv : p.valueCents ≤ v)
    (h : m.appliesTo p = true) : m.appliesTo { p with valueCents := v } = true := by
  simp only [Measure.appliesTo, Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  revert h
  cases p.route with
  | ordinary => simp only [decide_eq_true_eq]; intro h; omega
  | dpsSpecific s =>
    simp only [Bool.and_eq_true, decide_eq_true_eq]; intro h; exact ⟨h.2.1, by omega⟩
  | frameworkCallOff s => simp
  | smallLot => simp

/-! ## Treatment of tenders (Arts. 2(1)(d), 6(6), 6(7), 9) -/

/-- Art. 9(1): the exception grounds. -/
inductive ExceptionGround where
  /-- Art. 9(1)(a): only tenders from the targeted country meet the tender requirements. -/
  | onlyTargetedCompliant
  /-- Art. 9(1)(b): overriding reasons relating to the public interest. -/
  | overridingPublicInterest
  deriving DecidableEq, Repr

/-- Art. 9(1)(a): every tender meeting the requirements comes from the targeted country (and
    there is at least one). -/
def onlyTargetedCompliant (c : Country) (compliant : List Tenderer) : Bool :=
  !compliant.isEmpty && compliant.all (fun t => t.caught c)

/-- Art. 9(1): the authority may decide not to apply the measure on one of the grounds
    (`overriding`: the authority's justification under point (b), an input). -/
def mayDisapply (c : Country) (compliant : List Tenderer) (overriding : Bool) : Bool :=
  onlyTargetedCompliant c compliant || overriding

/-- Art. 9(2): last day (Regulation 1182/71) to inform the Commission, thirty days after the
    award. -/
def disapplicationNoticeDeadline (hol : List Date) (award : Date) : Nat :=
  periodEnd hol award (.days 30)

/-- Art. 9(2)(a) to (d): the mandatory content of the information to the Commission (point (e)
    is optional). -/
structure DisapplicationNotice where
  nameAndContact : Bool
  objectDescription : Bool
  originOfOperators : Bool
  groundAndJustification : Bool
  otherInformation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the information includes points (a) to (d). -/
def DisapplicationNotice.complete (n : DisapplicationNotice) : Bool :=
  n.nameAndContact && n.objectDescription && n.originOfOperators && n.groundAndJustification

/-- Art. 6(6): what happens to a tender. -/
inductive Treatment where
  | unaffected
  /-- Art. 6(6)(a): score adjustment, in basis points. -/
  | adjusted (bp : Nat)
  /-- Art. 6(6)(b): exclusion. -/
  | excluded
  deriving DecidableEq, Repr

/-- Arts. 6(6), 6(8) and 9: treatment of a tender in a procedure (`priceOnly`: price or cost is
    the only award criterion; `disapplied`: the authority used Art. 9). -/
def treatment (m : Measure) (p : Proc) (priceOnly disapplied : Bool) (t : Tenderer) : Treatment :=
  if m.appliesTo p && !disapplied && t.caught m.country then
    match m.kind with
    | .exclusion => .excluded
    | .scoreAdjustment => .adjusted (if priceOnly then m.priceAdjustmentBp else m.adjustmentBp)
  else .unaffected

/-- Art. 6(6)(b): only an exclusion measure excludes tenders. -/
theorem excluded_only_by_exclusion (m : Measure) (p : Proc) (po d : Bool) (t : Tenderer)
    (h : treatment m p po d t = .excluded) : m.kind = .exclusion := by
  unfold treatment at h
  split at h
  · cases hk : m.kind with
    | exclusion => rfl
    | scoreAdjustment => rw [hk] at h; simp at h
  · simp at h

/-- Art. 9(1): a disapplied measure affects no tender. -/
theorem disapplied_unaffected (m : Measure) (p : Proc) (po : Bool) (t : Tenderer) :
    treatment m p po true t = .unaffected := by
  simp [treatment]

/-- Art. 2(1)(d): the evaluated score after a relative diminution of `bp` basis points, scaled
    by 10 000 to stay exact. -/
def evaluatedScore (score bp : Nat) : Nat := score * (10000 - bp)

/-- Art. 2(1)(d): where price or cost is the only criterion, the price used for evaluation after
    a relative increase of `bp` basis points, scaled by 10 000. -/
def evaluatedPrice (price bp : Nat) : Nat := price * (10000 + bp)

/-- Art. 6(8): with at most 50 %, an adjusted tender keeps at least half its score. -/
theorem evaluatedScore_ge_half (score bp : Nat) (h : bp ≤ maxAdjustmentBp) :
    5000 * score ≤ evaluatedScore score bp := by
  unfold evaluatedScore maxAdjustmentBp at *
  rw [Nat.mul_comm 5000 score]
  exact Nat.mul_le_mul_left score (by omega)

/-- Art. 6(8): with a doubled adjustment of at most 100 %, the evaluated price is at most twice
    the price. -/
theorem evaluatedPrice_le_double (price bp : Nat) (h : bp ≤ 2 * maxAdjustmentBp) :
    evaluatedPrice price bp ≤ 20000 * price := by
  unfold evaluatedPrice maxAdjustmentBp at *
  rw [Nat.mul_comm 20000 price]
  exact Nat.mul_le_mul_left price (by omega)

/-- Art. 2(1)(d): a larger adjustment never raises the score. -/
theorem evaluatedScore_anti (score : Nat) {a b : Nat} (h : a ≤ b) :
    evaluatedScore score b ≤ evaluatedScore score a := by
  unfold evaluatedScore
  exact Nat.mul_le_mul_left score (by omega)

/-- Art. 2(1)(d): a larger adjustment never lowers the evaluated price. -/
theorem evaluatedPrice_mono (price : Nat) {a b : Nat} (h : a ≤ b) :
    evaluatedPrice price a ≤ evaluatedPrice price b := by
  unfold evaluatedPrice
  exact Nat.mul_le_mul_left price (by omega)

/-- Art. 2(1)(d) and 6(6): the score used for ranking (`none`: excluded). -/
def rankingScore (score : Nat) : Treatment → Option Nat
  | .unaffected => some (evaluatedScore score 0)
  | .adjusted bp => some (evaluatedScore score bp)
  | .excluded => none

/-- Art. 2(1)(d) and 6(6): the price used for ranking where price or cost is the only criterion
    (`none`: excluded). -/
def rankingPrice (price : Nat) : Treatment → Option Nat
  | .unaffected => some (evaluatedPrice price 0)
  | .adjusted bp => some (evaluatedPrice price bp)
  | .excluded => none

/-- Art. 6(7): the price paid under the contract is the price offered, whatever the treatment. -/
def contractPrice (offered : Nat) (_t : Treatment) : Nat := offered

/-- Art. 6(7): the adjustment does not affect the price to be paid. -/
theorem contractPrice_unaffected (offered : Nat) (t : Treatment) :
    contractPrice offered t = contractPrice offered .unaffected := rfl

/-! ## Exemption list (Art. 7) -/

/-- Art. 7(1) and (2): a Member State's request to exempt local contracting authorities. -/
structure ExemptionRequest where
  /-- Population of the administrative unit of each authority to be exempted. -/
  populations : List Nat
  /-- Value of above-threshold contracts awarded over the three years by the authorities not to
      be exempted, in cents. -/
  nonExemptValue : Nat
  /-- Total value of above-threshold contracts under the three Directives awarded in the Member
      State over the same three years, in cents. -/
  totalValue : Nat
  /-- Art. 7(3): limited to what is strictly necessary and proportionate (an input). -/
  strictlyNecessary : Bool := true
  deriving Repr

/-- Art. 7(1) to (3): the exemption may be granted: every unit below 50 000 inhabitants and the
    non-exempted authorities above 80 % of the total value. -/
def ExemptionRequest.grantable (r : ExemptionRequest) : Bool :=
  r.populations.all (· < 50000) && decide (100 * r.nonExemptValue > 80 * r.totalValue) &&
    r.strictlyNecessary

/-- Art. 7(2): the three-year reference period ending on the 31 December preceding the
    request. -/
def referencePeriod (request : Date) : Date × Date :=
  (⟨request.year - 3, 1, 1⟩, ⟨request.year - 1, 12, 31⟩)

/-- Art. 7(4): day number of the end of the validity of a list published on `published`, three
    years. -/
def listValidUntil (published : Date) : Nat := Period.lastDay published (.years 3)

/-- Art. 7(2): exactly 80 % is not enough. -/
theorem exactly_eighty_not_grantable :
    ({ populations := [12000], nonExemptValue := 80, totalValue := 100 } :
      ExemptionRequest).grantable = false := by decide

/-- Art. 7(1): a unit of exactly 50 000 inhabitants is not below the limit. -/
theorem fifty_thousand_not_grantable :
    ({ populations := [50000], nonExemptValue := 90, totalValue := 100 } :
      ExemptionRequest).grantable = false := by decide

/-- Art. 7(2): a larger share of non-exempted contracts never makes a grantable request
    ungrantable. -/
theorem grantable_mono (r : ExemptionRequest) {v : Nat} (hv : r.nonExemptValue ≤ v)
    (h : r.grantable = true) : ({ r with nonExemptValue := v } : ExemptionRequest).grantable = true := by
  simp only [ExemptionRequest.grantable, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨h.1.1, by omega⟩, h.2⟩

/-! ## Obligations upon the successful tenderer (Art. 8) -/

/-- Art. 8(1): the duties apply to procedures subject to the measure and to contracts based on
    a framework agreement subject to it, at or above the Directive threshold. -/
def obligationsApply (m : Measure) (p : Proc) : Bool :=
  m.appliesTo p ||
    match p.route with
    | .frameworkCallOff true =>
      regulationApplies p.launched && decide (100 * p.directiveThreshold ≤ p.valueCents)
    | _ => false

/-- Art. 8(1): the duties may apply where the IPI measure itself does not. -/
theorem framework_obligations_without_measure (m : Measure) (p : Proc)
    (hr : p.route = .frameworkCallOff true) (hl : regulationApplies p.launched = true)
    (hv : 100 * p.directiveThreshold ≤ p.valueCents) :
    m.appliesTo p = false ∧ obligationsApply m p = true := by
  refine ⟨framework_not_subject m p true hr, ?_⟩
  simp [obligationsApply, hr, hl, hv]

/-- Art. 8(1): the execution of a contract, values in cents. -/
structure Execution where
  /-- Total value of the contract. -/
  total : Nat
  /-- Value subcontracted to operators originating in the targeted country. -/
  subcontractedToTargeted : Nat
  /-- Value of goods and services originating in the targeted country, supplied directly or by
      a subcontractor. -/
  targetedSupplies : Nat
  /-- Value originating in countries other than the targeted one (Art. 8(2)). -/
  otherOrigin : Nat
  /-- The subject matter covers the supply of goods (Art. 8(1)(b)). -/
  suppliesContract : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1)(a) and (b): no more than 50 % subcontracted to, and (supply contracts) no more than
    50 % of goods and services originating in, the targeted country. -/
def Execution.compliant (e : Execution) : Bool :=
  decide (2 * e.subcontractedToTargeted ≤ e.total) &&
    (!e.suppliesContract || decide (2 * e.targetedSupplies ≤ e.total))

/-- Art. 8(2): sufficient evidence: more than 50 % of the value originates elsewhere. -/
def Execution.safeHarbour (e : Execution) : Bool := decide (2 * e.otherOrigin > e.total)

/-- Art. 8(1)(b) and 8(2): where the origins add up, the safe harbour implies compliance with
    point (b). -/
theorem safeHarbour_supplies (e : Execution) (hs : e.safeHarbour = true)
    (hsum : e.otherOrigin + e.targetedSupplies ≤ e.total) : 2 * e.targetedSupplies ≤ e.total := by
  simp only [Execution.safeHarbour, decide_eq_true_eq] at hs
  omega

/-- Art. 8(1)(b) and 8(2): counterexample: exactly 50 % from the targeted country complies, yet
    the evidence of Art. 8(2) (more than 50 % from elsewhere) cannot be given. -/
theorem fifty_fifty_gap :
    ({ total := 100, subcontractedToTargeted := 0, targetedSupplies := 50, otherOrigin := 50,
       suppliesContract := true } : Execution).compliant = true ∧
    ({ total := 100, subcontractedToTargeted := 0, targetedSupplies := 50, otherOrigin := 50,
       suppliesContract := true } : Execution).safeHarbour = false := by decide

/-- Art. 8(1)(d): the charge for non-observance lies between 10 % and 30 % of the total value. -/
def chargeAllowed (total charge : Nat) : Bool :=
  decide (10 * total ≤ 100 * charge) && decide (100 * charge ≤ 30 * total)

/-- Art. 8(1)(d): the range of charges is never empty. -/
theorem charge_range_nonempty (total : Nat) : chargeAllowed (total * 100) (total * 20) = true := by
  simp only [chargeAllowed, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 8(2): evidence must be requested on reasonable indications of non-compliance or where a
    group includes a legal person originating in the targeted country. -/
def mustRequestEvidence (indications groupWithTargetedLegalPerson : Bool) : Bool :=
  indications || groupWithTargetedLegalPerson

/-! ## Committee procedure (Art. 11) -/

/-- Art. 11(2) and (3): the examination procedure of Regulation 182/2011; for an exclusion
    measure, no opinion bars adoption. -/
def comitologyContext (k : Kind) : Comitology.Context :=
  { noOpinionBars := k == .exclusion }

/-- Art. 11(3): with no opinion, the Commission cannot adopt a draft exclusion measure. -/
theorem exclusion_needs_opinion (b : Ballot)
    (h : Comitology.examinationOpinion (comitologyContext .exclusion).allParticipate b =
      .noOpinion) :
    (Comitology.examinationOutcome (comitologyContext .exclusion) b).rank = 0 :=
  Comitology.noOpinion_blocks_of_basicAct _ b rfl h

/-! ## Non-vacuity -/

/-- Arts. 6(4) and 6(6)(b): an invented exclusion measure against country "X", in force from
    1 March 2026, at the floor thresholds. -/
def witnessMeasure : Measure :=
  { country := "X", kind := .exclusion, thresholdWorksConcessions := 1500000000,
    thresholdGoodsServices := 500000000, inForce := ⟨2026, 3, 1⟩ }

/-- Art. 6(4): an invented works procedure of EUR 20 000 000 launched on 1 June 2026. -/
def witnessProc : Proc := { category := .works, valueCents := 2000000000, launched := ⟨2026, 6, 1⟩ }

/-- Arts. 6(4) and 6(6)(b): non-vacuity witness: the well-formed measure excludes a tender from a
    national of the targeted country. -/
theorem exclusion_witness :
    witnessMeasure.wellFormed = true ∧
      treatment witnessMeasure witnessProc false false (.single (.natural ["X"] [])) = .excluded := by
  decide

end EuLaw.Procurement.InternationalProcurement
