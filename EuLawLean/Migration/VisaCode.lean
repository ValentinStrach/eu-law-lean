import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.SchengenBorders

/-!
# Regulation (EC) No 810/2009: the Community Code on Visas (Visa Code)

Regulation (EC) No 810/2009 of the European Parliament and of the Council of 13 July 2009
establishing a Community Code on Visas (Visa Code), OJ L 243, 15.9.2009, p. 1, ELI
<http://data.europa.eu/eli/reg/2009/810/oj>, CELEX 32009R0810.

## Version used

Consolidated version 02009R0810-20240628 (CELLAR), which includes Regulation (EU) No 977/2011
(M1), Regulation (EU) No 154/2012 (M2), Regulation (EU) No 610/2013 (M3), Regulation (EU)
2016/399 (M4), Regulation (EU) 2019/1155 (M5, the 2019 reform: fees, the multiple-entry
cascade of Art. 24(2), the readmission lever of Art. 25a), the provisions of Regulation (EU)
2023/2667 (M6) that already apply, and Commission Delegated Regulation (EU) 2024/1415 (M7),
which sets the fees at EUR 90 and EUR 45 and the Art. 16(2a) fees at EUR 135 and EUR 180
(replacing the EUR 80, 40, 120 and 160 of Regulation 2019/1155). Corrigenda C1 and C2 included.

Regulation (EU) 2023/2667 (digitalisation of the visa procedure), read on CELLAR in this run:
its Art. 8(2) makes it apply "from the date set by the Commission in accordance with
Article 7(1)", the decision setting the start of operations of the EU visa application
platform (EU VAP); its Art. 8(3) makes Art. 1, points (1), (3), (15), (30), (34), (35) and (36)
(Art. 1(2)(c), Art. 3(5), deletion of Arts. 20 and 42, Annexes I, III and V) apply from
28 June 2024; those are in the consolidated text. Its Art. 7(3) lets a Member State stay out of
the EU VAP for up to 7 years. Whether the Commission had adopted the Art. 7(1) decision by
11 December 2026 was not checked in this run, so the start date is a parameter
(`vapStart : Option Date`) and the model applies the consolidated text when it is `none`. Behind
the switch (`digital`): lodging via the EU VAP (new Art. 9(1a)), multiple-entry visas not
restricted by the validity of the travel document (new Art. 24(2aa)), and the refusal decision
in the secure account, deemed accessed on the eighth day after the message (new Art. 32(2)).
The other digital rules (Arts. 7a to 7g of the VIS Regulation, digital visa format of
Art. 26a, payment tool of Art. 16(7)) are not modelled. CELLAR records no amending act after
Delegated Regulation 2024/1415. No pending proposal is modelled.

## Checked figures and rules

* Art. 5(1): sole destination; main destination by length of stay in days or by purpose;
  otherwise the State of first entry across the external border. Art. 5(2): transit through
  one State or the State of first external border. Art. 5(3): the (first) transit airport.
* Art. 9(1): no more than six months (seafarers in the performance of their duties: nine
  months) before the start of the visit and, as a rule, no later than 15 calendar days before,
  later in justified individual cases of urgency.
* Art. 16: EUR 90 (Art. 16(1)); children from 6 to under 12 EUR 45 (Art. 16(2)); EUR 135 or
  EUR 180 after an Art. 25a(5)(b) decision, not for children under 12 (Art. 16(2a)); mandatory
  waivers (Art. 16(4)): children under six, pupils, students and accompanying teachers,
  researchers, non-profit representatives aged 25 or less; optional waivers (Art. 16(5), (6)).
* Art. 19: admissibility (lodged in the Art. 9(1) period, items of Art. 10(3)(a) to (c),
  biometric data, fee); inadmissibility returns the documents and reimburses the fee
  (Art. 19(3)); derogation on humanitarian grounds, national interest or international
  obligations (Art. 19(4)).
* Art. 23: decision within 15 calendar days of lodging an admissible application (Art. 23(1)),
  extendable to at most 45 calendar days (Art. 23(2)); decision types (Art. 23(4)).
* Art. 24(1): validity at most five years; 15-day period of grace for single-entry visas
  unless excluded for public policy or international relations.
* Art. 24(2): the cascade: one year after three visas obtained and lawfully used within the
  previous two years; two years after a one-year multiple-entry visa within the previous two
  years; five years after a two-year multiple-entry visa within the previous three years;
  airport transit visas and Art. 25(1) visas with limited territorial validity do not count;
  not beyond the validity of the travel document (until the digital switch).
* Art. 25a: suspension of Arts. 23(1) and 24(2) and the higher fees for third countries not
  cooperating on readmission (Art. 25a(5)); EUR 60 fee and a 10-day decision period for
  cooperating ones (Art. 25a(8)(a) and (b)).
* Art. 32(1): the refusal grounds (a)(i) to (vii) and (b); (a)(iv) reuses the 90/180-day
  computation of `EuLaw.Migration.SchengenBorders`. Art. 32(2): Annex VI form. Art. 32(3):
  right of appeal against the Member State that took the final decision.
* Art. 58: entry into force on the 20th day after publication (5 October 2009), application
  from 5 April 2010, Art. 32(2) and (3) from 5 April 2011.

## Case law (operative parts read on CELLAR in this run)

* C-84/12 Koushkaki (19 December 2013): the authorities "cannot refuse" a uniform visa unless
  one of the Art. 32(1) grounds applies; they have a wide discretion in assessing whether one
  does (`refuse_has_ground`, `issue_iff_no_ground`).
* C-403/16 El Hassani (13 December 2017): Art. 32(3), read with Art. 47 of the Charter,
  requires an appeal procedure that, at a certain stage, guarantees a judicial appeal
  (`AppealProcedure.elHassaniCompliant`).

## Assumptions

* Art. 5(1)(b): a main destination fixed by purpose (an input) prevails; otherwise the State
  with strictly the most days of stay; if neither is unique, Art. 5(1)(c) applies.
* Art. 9(1): "no more than six months before" means the visit starts no later than the
  lodging date plus six calendar months (`Date.addMonths`); "15 calendar days before" means
  lodging date plus 15 days is on or before the start date.
* Art. 23: periods are counted in calendar days from the lodging date, without the
  Reg 1182/71 extension to a working day (the Code says "calendar days"). Where Art. 23(1) is
  suspended under Art. 25a(5)(a), the 45-day ceiling of Art. 23(2) is taken as the period.
* Art. 24(2): "within the previous two (three) years" means obtained no more than 24 (36)
  months before the application date; a visa "valid for one (two) years" means a validity of
  at least 12 (24) months; a validity that would exceed the travel document is capped at its
  expiry rather than refused.
* Art. 32(1)(a)(iv): the "current 180-day period" is the one ending on the decision date.
* Art. 32(2) as amended by 2023/2667: an access before the eighth day counts from the access.
* Qualitative assessments (purpose, means, threat, reasonable doubts, entry conditions of
  Art. 6(1) of the Schengen Borders Code) are Boolean inputs.

Not modelled: Arts. 1 to 4 (scope, definitions, airport transit visa list), 6 to 8
(territorial competence, representation), 10 to 15 (appearance, form, travel document,
biometrics, supporting documents, insurance), 17 and 18 (service fee, verification of
competence), 21 and 22 (examination, prior consultation), 25 and 26 (limited territorial
validity, airport transit visa), 27 to 31 (filling in the sticker, notifications), 33 and 34
(extension, annulment and revocation), 35 and 36 (visas at the border), 37 to 58 (consular
organisation, external service providers, local Schengen cooperation, final provisions).
-/

namespace EuLaw.Migration.VisaCode

open EuLaw.Time

/-! ## Dates (Art. 58; Regulation (EU) 2023/2667, Art. 8) -/

/-- Art. 58(1): date of publication in the Official Journal (OJ L 243, 15.9.2009). -/
def published : Date := ⟨2009, 9, 15⟩

/-- Art. 58(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 58(1): the entry into force falls on 5 October 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 10, 5⟩ := by decide

/-- Art. 58(2): general date of application. -/
def applicationDate : Date := ⟨2010, 4, 5⟩

/-- Art. 58(5): date of application of Art. 32(2) and (3) (refusal form and appeal). -/
def appealApplicationDate : Date := ⟨2011, 4, 5⟩

/-- Regulation (EU) 2023/2667, Art. 8(3): date of application of the provisions of its Art. 1
    already in the consolidated text. -/
def digitalisationPartial : Date := ⟨2024, 6, 28⟩

/-- Regulation (EU) 2023/2667, Arts. 7(1) and 8(2): whether the amended Visa Code applies on
    date `d`, given the start date of the EU VAP set by the Commission (`none`: not set). -/
def digital (vapStart : Option Date) (d : Date) : Bool :=
  match vapStart with
  | none => false
  | some s => decide (s ≤ d)

/-- Regulation (EU) 2023/2667, Art. 8(2): without a Commission decision, the digital rules do
    not apply. -/
theorem digital_none (d : Date) : digital none d = false := rfl

/-- Art. 32(3) and Art. 58(5): whether the right of appeal against a refusal applied on `d`. -/
def appealRightApplies (d : Date) : Bool := decide (appealApplicationDate ≤ d)

/-! ## Art. 5: the competent Member State -/

/-- Art. 5(1): one visit (or separate visit within two months) to a Member State. -/
structure Visit where
  /-- Art. 5(1): the Member State visited. -/
  state : String
  /-- Art. 5(1)(b): length of stay, counted in days. -/
  days : Nat
  /-- Art. 5(1)(b): the purpose of stay makes this State the main destination (input). -/
  mainPurpose : Bool := false
  deriving Repr, DecidableEq

/-- Art. 5(1)(a): the sole destination, if every visit is to the same State. -/
def soleDestination : List Visit → Option String
  | [] => none
  | v :: rest => if rest.all (fun t => t.state == v.state) then some v.state else none

/-- Art. 5(1)(b): total days of stay in State `s`. -/
def daysIn (vs : List Visit) (s : String) : Nat :=
  ((vs.filter (fun t => t.state == s)).map Visit.days).sum

/-- Art. 5(1)(b): the main destination by purpose, if the purpose points to one State. -/
def purposeDestination (vs : List Visit) : Option String :=
  match vs.find? Visit.mainPurpose with
  | none => none
  | some v => if vs.all (fun t => !t.mainPurpose || t.state == v.state) then some v.state
              else none

/-- Art. 5(1)(b): the main destination by length of stay: the State with strictly more days
    than every other State visited. -/
def lengthDestination (vs : List Visit) : Option String :=
  (vs.map Visit.state).find? (fun s =>
    vs.all (fun t => t.state == s || decide (daysIn vs t.state < daysIn vs s)))

/-- Art. 5(1): the Member State competent for a uniform visa; `firstEntry` is the State whose
    external border the applicant intends to cross first (Art. 5(1)(c)). -/
def competentUniform (vs : List Visit) (firstEntry : String) : String :=
  match soleDestination vs with
  | some s => s
  | none =>
    match purposeDestination vs with
    | some s => s
    | none => (lengthDestination vs).getD firstEntry

/-- Art. 5(1)(a): a single visit makes its State competent. -/
theorem competent_single (v : Visit) (fe : String) : competentUniform [v] fe = v.state := by
  simp [competentUniform, soleDestination]

/-- Art. 5(2): the Member State competent for a uniform visa for transit, given the States
    crossed in order and the State of the first external border. -/
def competentTransit (states : List String) (firstEntry : String) : String :=
  match states with
  | [s] => s
  | _ => firstEntry

/-- Art. 5(3): the Member State competent for an airport transit visa: the State of the
    (first) transit airport. -/
def competentAirportTransit (airports : List String) : Option String := airports.head?

/-! ## Art. 9(1): when an application may be lodged -/

/-- Art. 9(1): the dates of an application. -/
structure Lodging where
  /-- Art. 9(1): date of lodging. -/
  lodged : Date
  /-- Art. 9(1): start of the intended visit. -/
  tripStart : Date
  /-- Art. 9(1): seafarer in the performance of duties. -/
  seafarer : Bool := false
  /-- Art. 9(1), second sentence: late lodging allowed in a justified case of urgency. -/
  urgencyAllowed : Bool := false
  deriving Repr, DecidableEq

/-- Art. 9(1): the maximum advance in months: six, nine for seafarers. -/
def maxAdvanceMonths (seafarer : Bool) : Nat := if seafarer then 9 else 6

/-- Art. 9(1): not lodged too early. -/
def notTooEarly (l : Lodging) : Bool :=
  decide (l.tripStart ≤ l.lodged.addMonths (maxAdvanceMonths l.seafarer))

/-- Art. 9(1): lodged at least 15 calendar days before the visit, or urgency allowed. -/
def notTooLate (l : Lodging) : Bool :=
  decide (l.lodged.toDays + 15 ≤ l.tripStart.toDays) || l.urgencyAllowed

/-- Art. 9(1) and Art. 19(1), first indent: lodged within the period. -/
def withinPeriod (l : Lodging) : Bool := notTooEarly l && notTooLate l

/-- Art. 9(1): without urgency, a timely application is lodged 15 days before the visit. -/
theorem lodged_fifteen_before (l : Lodging) (h : notTooLate l = true)
    (hu : l.urgencyAllowed = false) : l.lodged.toDays + 15 ≤ l.tripStart.toDays := by
  simp [notTooLate, hu] at h
  exact h

/-- Art. 9(1)(a) to (c) of the amended text (Reg 2023/2667, Art. 1(5)): channel of lodging. -/
inductive Channel where
  /-- Art. 9(4): at the consulate or external service provider (consolidated text). -/
  | consulate
  /-- Art. 9(1a) as amended: via the EU visa application platform. -/
  | euVAP
  deriving Repr, DecidableEq

/-- Art. 9(1a) as amended by Reg 2023/2667: the channel on date `d`; `optOut` is a Member State
    not availing itself of the EU VAP under Art. 7(3) of that Regulation. -/
def channel (vapStart : Option Date) (optOut : Bool) (d : Date) : Channel :=
  if digital vapStart d && !optOut then .euVAP else .consulate

/-! ## Art. 16: the visa fee (in euro cents) -/

/-- Art. 16(1), 16(2a), 25a(5)(b) and 25a(8)(a): the fee level applying to the nationals of
    the third country concerned. -/
inductive FeeLevel where
  /-- Art. 16(1): EUR 90. -/
  | standard
  /-- Art. 25a(8)(a): EUR 60 for a cooperating third country. -/
  | reduced60
  /-- Art. 16(2a) and 25a(5)(b): EUR 135. -/
  | raised135
  /-- Art. 16(2a) and 25a(5)(b): EUR 180. -/
  | raised180
  deriving Repr, DecidableEq

/-- Art. 16(1), 16(2a) and 25a(8)(a): the amount for an applicant aged 12 or more, in cents. -/
def FeeLevel.amount : FeeLevel → Nat
  | .standard => 9000
  | .reduced60 => 6000
  | .raised135 => 13500
  | .raised180 => 18000

/-- Art. 16(4) and (5): the applicant's characteristics relevant to the fee. -/
structure FeeApplicant where
  /-- Art. 16(2), (4)(a), (4)(d): age in years. -/
  age : Nat
  /-- Art. 16(4)(b): school pupil, student, postgraduate or accompanying teacher, for study. -/
  student : Bool := false
  /-- Art. 16(4)(c): researcher within Directive 2016/801, for research. -/
  researcher : Bool := false
  /-- Art. 16(4)(d): representative of a non-profit organisation at a non-profit event. -/
  nonProfitRep : Bool := false
  /-- Art. 16(5) and (6): waiver granted by the Member State (optional). -/
  optionalWaiver : Bool := false
  deriving Repr, DecidableEq

/-- Art. 16(4): the mandatory waivers. -/
def mandatoryWaiver (a : FeeApplicant) : Bool :=
  decide (a.age < 6) || a.student || a.researcher || (a.nonProfitRep && decide (a.age ≤ 25))

/-- Art. 16: the visa fee in cents. -/
def visaFee (a : FeeApplicant) (lvl : FeeLevel) : Nat :=
  if mandatoryWaiver a then 0
  else if a.optionalWaiver then 0
  else if a.age < 12 then 4500
  else lvl.amount

/-- Art. 16(4)(a): the fee for a child under six is zero. -/
theorem fee_under_six (a : FeeApplicant) (lvl : FeeLevel) (h : a.age < 6) :
    visaFee a lvl = 0 := by
  simp [visaFee, mandatoryWaiver, h]

/-- Art. 16(2) and 16(2a), second sentence: a child from 6 to under 12 without a waiver pays
    EUR 45 whatever the fee level. -/
theorem fee_child (a : FeeApplicant) (lvl : FeeLevel) (h : a.age < 12)
    (hw : mandatoryWaiver a = false) (ho : a.optionalWaiver = false) :
    visaFee a lvl = 4500 := by
  simp [visaFee, hw, ho, h]

/-- Art. 16(2a): no fee exceeds EUR 180. -/
theorem fee_le (a : FeeApplicant) (lvl : FeeLevel) : visaFee a lvl ≤ 18000 := by
  have hl : lvl.amount ≤ 18000 := by cases lvl <;> decide
  unfold visaFee
  split
  · omega
  · split
    · omega
    · split
      · omega
      · exact hl

/-! ## Art. 19: admissibility -/

/-- Art. 19(1): the elements checked for admissibility. -/
structure Application where
  /-- Art. 9(1): the dates. -/
  lodging : Lodging
  /-- Art. 10(3)(a) to (c): form, travel document, photograph. -/
  itemsComplete : Bool
  /-- Art. 19(1), third indent: biometric data collected. -/
  biometricsCollected : Bool
  /-- Art. 19(1), fourth indent: fee collected (or waived). -/
  feeCollected : Bool
  deriving Repr, DecidableEq

/-- Art. 19: the outcome of the admissibility check. -/
inductive Admissibility where
  /-- Art. 19(2). -/
  | admissible
  /-- Art. 19(4): humanitarian grounds, national interest or international obligations. -/
  | admissibleByDerogation
  /-- Art. 19(3). -/
  | inadmissible
  deriving Repr, DecidableEq

/-- Art. 19(1): all four conditions met. -/
def conditionsMet (a : Application) : Bool :=
  withinPeriod a.lodging && a.itemsComplete && a.biometricsCollected && a.feeCollected

/-- Art. 19(2) to (4): admissibility; `derogation` is the Art. 19(4) decision. -/
def admissibility (a : Application) (derogation : Bool) : Admissibility :=
  if conditionsMet a then .admissible
  else if derogation then .admissibleByDerogation
  else .inadmissible

/-- Art. 19(3), third indent, and Art. 16(7): the fee is reimbursed if inadmissible. -/
def feeReimbursed (r : Admissibility) : Bool := r == .inadmissible

/-- Art. 19(3), fourth indent, and Art. 23(1): whether the application is examined. -/
def examined (r : Admissibility) : Bool := r != .inadmissible

/-! ## Art. 25a: readmission measures -/

/-- Art. 25a(5) and (8): implementing decisions for the nationals of a third country. -/
structure Measures where
  /-- Art. 25a(5)(a): Art. 23(1) suspended. -/
  suspend23_1 : Bool := false
  /-- Art. 25a(5)(a): Art. 24(2) and (2c) suspended. -/
  suspend24_2 : Bool := false
  /-- Art. 25a(8)(b): decision period reduced to 10 days. -/
  shortened23 : Bool := false
  /-- Art. 16(1), 16(2a), 25a(5)(b) and 25a(8)(a): fee level. -/
  fee : FeeLevel := .standard
  deriving Repr, DecidableEq

/-! ## Art. 23: decision periods -/

/-- Art. 23(1), 25a(5)(a) and 25a(8)(b): the ordinary decision period in calendar days. -/
def basePeriod (m : Measures) : Nat :=
  if m.suspend23_1 then 45 else if m.shortened23 then 10 else 15

/-- Art. 23(1) and (2): the decision period; `ext` is an extension decided in an individual
    case, capped at 45 calendar days. -/
def decisionPeriod (m : Measures) (ext : Option Nat) : Nat :=
  match ext with
  | none => basePeriod m
  | some n => min 45 (max n (basePeriod m))

/-- Art. 23(1) and (2): the last day for the decision, from the lodging of an admissible
    application. -/
def decisionDeadline (lodged : Date) (m : Measures) (ext : Option Nat) : Date :=
  lodged.addDays (decisionPeriod m ext)

/-- Art. 23(1) and 25a: helper, the ordinary period is at most 45 days. -/
theorem basePeriod_le (m : Measures) : basePeriod m ≤ 45 := by
  unfold basePeriod
  split
  · omega
  · split <;> omega

/-- Art. 23(2): the decision period never exceeds 45 calendar days. -/
theorem decisionPeriod_le (m : Measures) (ext : Option Nat) : decisionPeriod m ext ≤ 45 := by
  cases ext with
  | none => exact basePeriod_le m
  | some n => exact Nat.min_le_left _ _

/-- Art. 23(2): the decision deadline is at most 45 days after lodging. -/
theorem decisionDeadline_le (lodged : Date) (m : Measures) (ext : Option Nat) :
    decisionDeadline lodged m ext ≤ lodged.addDays 45 :=
  Date.addDays_mono lodged (decisionPeriod_le m ext)

/-- Art. 23(2): an extension never shortens the ordinary period. -/
theorem extension_ge (m : Measures) (n : Nat) :
    decisionPeriod m none ≤ decisionPeriod m (some n) := by
  have := basePeriod_le m
  simp only [decisionPeriod]
  omega

/-- Arts. 9(1) and 23(1): an application lodged 15 days before the visit is decided, without
    extension, by the start of the visit. -/
theorem decided_before_trip (l : Lodging) (h : l.lodged.toDays + 15 ≤ l.tripStart.toDays) :
    decisionDeadline l.lodged {} none ≤ l.tripStart := by
  show (Date.ofDays (l.lodged.toDays + 15)).toDays ≤ l.tripStart.toDays
  rw [(Date.ofDays_spec _).2]
  exact h

/-! ## Art. 24: validity, period of grace and the multiple-entry cascade -/

/-- Art. 24(1): maximum validity of a visa in years. -/
def maxValidityYears : Nat := 5

/-- Art. 24(1), third and fourth subparagraphs: last day of validity of a single-entry visa,
    with the 15-day period of grace unless excluded. -/
def singleEntryValidityEnd (lastDayOfStay : Date) (graceExcluded : Bool) : Date :=
  if graceExcluded then lastDayOfStay else lastDayOfStay.addDays 15

/-- Art. 24(1), first subparagraph, with Art. 1(1): the length of stay that can be authorised
    on date `d` given the previous stays (90/180-day rule of the Schengen Borders Code). -/
def maxAuthorisedStay (h : List SchengenBorders.Stay) (d : Date) : Nat :=
  SchengenBorders.remainingDays h d

/-- Art. 24(2), last subparagraph: kinds of previous visas. -/
inductive VisaKind where
  /-- Art. 24: a uniform visa. -/
  | uniform
  /-- Art. 25(1): a visa with limited territorial validity. -/
  | limitedTerritorial
  /-- Art. 26: an airport transit visa. -/
  | airportTransit
  deriving Repr, DecidableEq

/-- Art. 24(2): a previous visa in the applicant's history. -/
structure PastVisa where
  /-- Art. 24(2): date the visa was obtained. -/
  issued : Date
  /-- Art. 24(2), last subparagraph: kind of visa. -/
  kind : VisaKind := .uniform
  /-- Art. 24(2)(b) and (c): multiple-entry visa. -/
  multiple : Bool := false
  /-- Art. 24(2)(b) and (c): validity in months. -/
  validityMonths : Nat := 1
  /-- Art. 24(2): lawfully used. -/
  lawfullyUsed : Bool := true
  deriving Repr, DecidableEq

/-- Art. 24(2): obtained within the `m` months before the application date. -/
def within (issued app : Date) (m : Nat) : Bool :=
  decide (issued ≤ app) && decide (app ≤ issued.addMonths m)

/-- Art. 24(2), last subparagraph: only lawfully used uniform visas count. -/
def counts (v : PastVisa) : Bool := v.kind == .uniform && v.lawfullyUsed

/-- Art. 24(2)(a): a visa counted for the one-year tier. -/
def tier1 (app : Date) (v : PastVisa) : Bool := counts v && within v.issued app 24

/-- Art. 24(2)(b): a one-year multiple-entry visa within the previous two years. -/
def tier2 (app : Date) (v : PastVisa) : Bool :=
  counts v && v.multiple && decide (12 ≤ v.validityMonths) && within v.issued app 24

/-- Art. 24(2)(c): a two-year multiple-entry visa within the previous three years. -/
def tier5 (app : Date) (v : PastVisa) : Bool :=
  counts v && v.multiple && decide (24 ≤ v.validityMonths) && within v.issued app 36

/-- Art. 24(2): the validity in years given which tiers are met (0: no entitlement). -/
def tierValue (b5 b2 b1 : Bool) : Nat :=
  if b5 then 5 else if b2 then 2 else if b1 then 1 else 0

/-- Art. 24(2): the cascade, in years. -/
def cascadeYears (h : List PastVisa) (app : Date) : Nat :=
  tierValue (h.any (tier5 app)) (h.any (tier2 app)) (decide (3 ≤ (h.filter (tier1 app)).length))

/-- Art. 24(2): helper, the tier value grows with the tiers met. -/
theorem tierValue_mono {a5 a2 a1 b5 b2 b1 : Bool} (h5 : a5 = true → b5 = true)
    (h2 : a2 = true → b2 = true) (h1 : a1 = true → b1 = true) :
    tierValue a5 a2 a1 ≤ tierValue b5 b2 b1 := by
  revert h5 h2 h1
  cases a5 <;> cases a2 <;> cases a1 <;> cases b5 <;> cases b2 <;> cases b1 <;> decide

/-- Art. 24(2): the cascade is monotone: more visas in the history never shorten it. -/
theorem cascade_mono (h e : List PastVisa) (app : Date) :
    cascadeYears h app ≤ cascadeYears (h ++ e) app := by
  unfold cascadeYears
  apply tierValue_mono
  · intro hh; simp [List.any_append, hh]
  · intro hh; simp [List.any_append, hh]
  · intro hh
    simp only [decide_eq_true_eq] at hh
    simp only [List.filter_append, List.length_append, decide_eq_true_eq]
    omega

/-- Art. 24(1) and (2): the cascade never exceeds five years. -/
theorem cascade_le_five (h : List PastVisa) (app : Date) : cascadeYears h app ≤ 5 := by
  unfold cascadeYears tierValue
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- Art. 24(2), the entry conditions of Art. 6(1)(a) and (c) to (e) of the Schengen Borders
    Code, and Art. 25a(5)(a): the validity in years to which the applicant is entitled. -/
def mevYears (h : List PastVisa) (app : Date) (entryConditionsOk : Bool) (m : Measures) : Nat :=
  if m.suspend24_2 || !entryConditionsOk then 0 else cascadeYears h app

/-- Art. 24(2): the entitlement is monotone in the history. -/
theorem mevYears_mono (h e : List PastVisa) (app : Date) (ok : Bool) (m : Measures) :
    mevYears h app ok m ≤ mevYears (h ++ e) app ok m := by
  unfold mevYears
  split
  · omega
  · exact cascade_mono h e app

/-- Art. 24(2), first subparagraph (consolidated text) and Art. 24(2aa) (Reg 2023/2667): the
    last day of validity of a multiple-entry visa starting on `start`, capped by the travel
    document's expiry until the digital switch. -/
def mevValidityEnd (start : Date) (years : Nat) (docExpiry : Date) (digitalRules : Bool) :
    Date :=
  let e := start.addMonths (12 * years)
  if digitalRules then e else if e ≤ docExpiry then e else docExpiry

/-- Art. 24(2): under the consolidated text the validity never exceeds the travel document. -/
theorem mevValidityEnd_le_doc (start doc : Date) (years : Nat) :
    mevValidityEnd start years doc false ≤ doc := by
  unfold mevValidityEnd
  dsimp only
  split
  · contradiction
  · split
    · assumption
    · exact Nat.le_refl _

/-! ## Art. 32: refusal and appeal -/

/-- Art. 32(1): the grounds for refusal. -/
inductive RefusalGround where
  /-- Art. 32(1)(a)(i). -/
  | falseDocument
  /-- Art. 32(1)(a)(ii). -/
  | noPurposeJustification
  /-- Art. 32(1)(a)(iia). -/
  | noTransitJustification
  /-- Art. 32(1)(a)(iii). -/
  | noMeans
  /-- Art. 32(1)(a)(iv). -/
  | ninetyDaysUsed
  /-- Art. 32(1)(a)(v). -/
  | sisAlert
  /-- Art. 32(1)(a)(vi). -/
  | threat
  /-- Art. 32(1)(a)(vii). -/
  | noInsurance
  /-- Art. 32(1)(b). -/
  | reasonableDoubts
  deriving Repr, DecidableEq

/-- Art. 21 and Art. 32(1): the findings of the examination (inputs). -/
structure Examination where
  /-- Art. 32(1)(a)(i). -/
  falseDocument : Bool := false
  /-- Art. 32(1)(a)(ii); `true` also for an airport transit application. -/
  purposeJustified : Bool := true
  /-- Art. 32(1)(a)(iia): the application is for an airport transit visa. -/
  airportTransit : Bool := false
  /-- Art. 32(1)(a)(iia). -/
  transitJustified : Bool := true
  /-- Art. 32(1)(a)(iii). -/
  meansProven : Bool := true
  /-- Art. 32(1)(a)(iv): previous stays. -/
  history : List SchengenBorders.Stay := []
  /-- Art. 32(1)(a)(iv): date of the decision. -/
  decisionDate : Date
  /-- Art. 32(1)(a)(v). -/
  sisAlert : Bool := false
  /-- Art. 32(1)(a)(vi). -/
  threat : Bool := false
  /-- Art. 32(1)(a)(vii): insurance required (Art. 15) and proven. -/
  insuranceRequired : Bool := true
  /-- Art. 32(1)(a)(vii). -/
  insuranceProven : Bool := true
  /-- Art. 32(1)(b). -/
  reasonableDoubts : Bool := false
  deriving Repr

/-- Art. 32(1)(a)(iv): 90 days already used in the 180-day period ending on the decision date
    (Art. 6(1) of the Schengen Borders Code). -/
def ninetyUsed (e : Examination) : Bool :=
  decide (90 ≤ SchengenBorders.daysInWindow e.history e.decisionDate)

/-- Art. 32(1): the grounds that apply. -/
def refusalGrounds (e : Examination) : List RefusalGround :=
  (if e.falseDocument then [.falseDocument] else []) ++
  (if !e.airportTransit && !e.purposeJustified then [.noPurposeJustification] else []) ++
  (if e.airportTransit && !e.transitJustified then [.noTransitJustification] else []) ++
  (if !e.meansProven then [.noMeans] else []) ++
  (if ninetyUsed e then [.ninetyDaysUsed] else []) ++
  (if e.sisAlert then [.sisAlert] else []) ++
  (if e.threat then [.threat] else []) ++
  (if e.insuranceRequired && !e.insuranceProven then [.noInsurance] else []) ++
  (if e.reasonableDoubts then [.reasonableDoubts] else [])

/-- Art. 23(4): the decision on an examined application. -/
inductive Decision where
  /-- Art. 23(4)(a) and Art. 24. -/
  | issueUniform
  /-- Art. 23(4)(b) and Art. 25(1): limited territorial validity despite a ground. -/
  | issueLTV
  /-- Art. 23(4)(c) and Art. 32. -/
  | refuse (grounds : List RefusalGround)
  deriving Repr, DecidableEq

/-- Art. 23(4) and 32(1), as read in C-84/12 Koushkaki: refuse only on a ground; `ltv` is the
    Art. 25(1) decision to issue a visa with limited territorial validity. -/
def decision (e : Examination) (ltv : Bool) : Decision :=
  if (refusalGrounds e).isEmpty then .issueUniform
  else if ltv then .issueLTV
  else .refuse (refusalGrounds e)

/-- Art. 32(1), C-84/12 Koushkaki, point 1: a refusal rests on at least one listed ground. -/
theorem refuse_has_ground (e : Examination) (ltv : Bool) (g : List RefusalGround)
    (h : decision e ltv = .refuse g) : g ≠ [] ∧ g = refusalGrounds e := by
  unfold decision at h
  by_cases h1 : (refusalGrounds e).isEmpty = true
  · simp [h1] at h
  · by_cases h2 : ltv = true
    · simp [h1, h2] at h
    · simp [h1, h2] at h
      subst h
      refine ⟨?_, rfl⟩
      intro hg
      rw [hg] at h1
      exact h1 rfl

/-- Art. 23(4) and 32(1), C-84/12 Koushkaki: the uniform visa is issued exactly when no ground
    applies. -/
theorem issue_iff_no_ground (e : Examination) (ltv : Bool) :
    decision e ltv = .issueUniform ↔ refusalGrounds e = [] := by
  unfold decision
  cases hg : refusalGrounds e with
  | nil => simp
  | cons a l => cases ltv <;> simp

/-- Art. 32(3): an appeal procedure under national law. -/
structure AppealProcedure where
  /-- Art. 32(3): conducted against the Member State that took the final decision. -/
  againstDecidingState : Bool
  /-- C-403/16 El Hassani: a judicial appeal at a certain stage of the proceedings. -/
  judicialStage : Bool
  deriving Repr, DecidableEq

/-- Art. 32(3) read with Art. 47 of the Charter (C-403/16 El Hassani). -/
def AppealProcedure.elHassaniCompliant (p : AppealProcedure) : Bool :=
  p.againstDecidingState && p.judicialStage

/-- Art. 32(3): whether the decision opens the right of appeal. -/
def appealable : Decision → Bool
  | .refuse _ => true
  | _ => false

/-- Art. 32(2) as replaced by Reg 2023/2667: the day the refusal is taken as accessed in the
    secure account: the actual access, or at the latest the eighth day after the message. -/
def deemedAccess (sent : Date) (accessed : Option Date) : Date :=
  match accessed with
  | some a => if a ≤ sent.addDays 8 then a else sent.addDays 8
  | none => sent.addDays 8

/-- Art. 32(2) as replaced by Reg 2023/2667: the appeal time limit starts no later than the
    eighth day after the message. -/
theorem deemedAccess_le (sent : Date) (acc : Option Date) :
    deemedAccess sent acc ≤ sent.addDays 8 := by
  unfold deemedAccess
  cases acc with
  | none => exact Nat.le_refl _
  | some a =>
    dsimp only
    split
    · assumption
    · exact Nat.le_refl _

/-! ## A full application (non-vacuity) -/

/-- Art. 24(2): a frequent traveller with three visas, then a one-year and a two-year
    multiple-entry visa. -/
def frequentTraveller : List PastVisa :=
  [{ issued := ⟨2021, 3, 1⟩ }, { issued := ⟨2021, 9, 1⟩ }, { issued := ⟨2022, 2, 1⟩ },
   { issued := ⟨2022, 6, 1⟩, multiple := true, validityMonths := 12 },
   { issued := ⟨2023, 7, 1⟩, multiple := true, validityMonths := 24 }]

/-- Art. 24(2)(c): non-vacuity witness: on 11 December 2026 the frequent traveller is entitled
    to a five-year multiple-entry visa, and a clean examination leads to issuing it. -/
theorem witness :
    mevYears frequentTraveller ⟨2026, 1, 15⟩ true {} = 5 ∧
    decision { decisionDate := ⟨2026, 12, 11⟩ } false = .issueUniform := by
  set_option maxRecDepth 100000 in decide

/-- Art. 24(2), last subparagraph: counterexample to "three lawfully used visas give a one-year
    multiple-entry visa": one of them is an airport transit visa. -/
theorem atv_does_not_count :
    cascadeYears [{ issued := ⟨2026, 1, 1⟩ }, { issued := ⟨2026, 3, 1⟩ },
      { issued := ⟨2026, 5, 1⟩, kind := .airportTransit }] ⟨2026, 12, 11⟩ = 0 := by
  set_option maxRecDepth 100000 in decide

end EuLaw.Migration.VisaCode
