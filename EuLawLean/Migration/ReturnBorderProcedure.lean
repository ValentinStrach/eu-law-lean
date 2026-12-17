import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.Return

/-!
# Regulation (EU) 2024/1349: the return border procedure

Regulation (EU) 2024/1349 of the European Parliament and of the Council of 14 May 2024
establishing a return border procedure, and amending Regulation (EU) 2021/1148,
OJ L, 2024/1349, 22.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1349/oj>, CELEX 32024R1349.

## Version used

The Official Journal text 32024R1349, the version listed by CELLAR. CELLAR records no amending
act and no corrigendum, and links no judgment of the Court of Justice to the Regulation. No
case law is cited. Pending proposals were not checked against their text; none is modelled.

Regulation (EU) 2024/1348 (asylum procedure) is not modelled in this repository: the rejection
of an application in the asylum border procedure (its Arts. 43 to 54), the right to remain and
the manifestly unfounded ground are inputs. Regulation (EU) 2024/1359 (crisis and force
majeure) is not modelled either: the request, the Council Implementing Decision of its
Art. 4(3) and the rejection under its Art. 11(3), (4) and (6) are inputs. The Return Directive
is reused from `EuLaw.Migration.Return`.

## Checked figures and rules

* Art. 1(1): scope: third-country nationals and stateless persons whose application was
  rejected in the asylum border procedure (Arts. 43 to 54 of Regulation 2024/1348); temporary
  crisis rules (Chapter III); amendment of Regulation 2021/1148 (Chapter IV). Art. 1(2), (3):
  crisis measures necessary, proportionate, temporary, and only to the extent of the Council
  Implementing Decision of Art. 4(3) of Regulation 2024/1359.
* Art. 2: for States not bound by Regulation 2024/1348, references to it are references to
  equivalent national provisions. Recitals 20 to 24: Denmark and Ireland are not bound; the
  Regulation develops the Schengen acquis for Iceland, Norway, Switzerland and Liechtenstein.
* Art. 3: "application" and "applicant" as in Art. 3, points (12) and (13), of Regulation
  2024/1348 (inputs).
* Art. 4(1): no authorisation to enter. Art. 4(2): residence for a period not exceeding
  12 weeks at or near the external border or in transit zones, elsewhere in the territory only
  where the State cannot accommodate the persons there; the 12 weeks start on the date on which
  the person no longer has a right to remain and is not allowed to remain; the residence is not
  an authorisation to enter or stay; conditions equivalent to Arts. 19 and 20 of Directive
  (EU) 2024/1346. Art. 4(3): the provisions of Directive 2008/115/EC that apply (Art. 3,
  Art. 4(1), Art. 5, Art. 6(1) to (5), Art. 7(2) and (3), Arts. 8 to 11, Art. 12, Art. 14(1),
  Art. 15(2) to (4), Arts. 16 to 18). Art. 4(4): after the maximum period, return continues
  under Directive 2008/115/EC. Art. 4(5): voluntary departure only on request, at most 15 days,
  not where there is a risk of absconding, a rejection as manifestly unfounded or a risk to
  public policy, public security or national security; no right to enter; surrender of travel
  documents. Art. 4(6): States that refuse entry under Art. 14 of Regulation 2016/399 and use
  Art. 2(2)(a) of Directive 2008/115/EC must give Art. 4(4) of that Directive and treatment
  equivalent to Art. 4(2) and Art. 5(4) of this Regulation.
* Art. 5(1): detention as a last resort after an individual assessment. Art. 5(2): persons
  detained during the asylum border procedure may continue to be detained (to prevent entry,
  prepare return or carry out removal). Art. 5(3): others may be detained for a risk of
  absconding, avoiding or hampering return, or a risk to public policy, public security or
  national security. Art. 5(4): as short as possible, while a reasonable prospect of removal
  exists and arrangements proceed with due diligence; never beyond the Art. 4(2) period; a
  consecutive detention under the Directive counts this detention toward Art. 15(5) and (6)
  of Directive 2008/115/EC. Art. 5(5): EUAA guidelines on alternatives by 12 December 2024.
* Art. 6(1)(a): in a crisis, the 12 weeks may be prolonged by at most six weeks; Art. 6(1)(b):
  detention not beyond that period, counted toward Art. 15(5) and (6) of the Directive.
  Art. 6(2): also for persons rejected before the Implementing Decision who have no right to
  remain after it. Art. 6(3): effective access of counsellors, limits only if objectively
  necessary and not severe. Art. 7: request procedure of Regulation 2024/1359 (input). Art. 8:
  information on the measures and their duration in a language understood.
* Art. 9: amendments to Regulation 2021/1148: "solidarity action", external assigned revenue,
  a Union contribution of up to 100 % of eligible expenditure for solidarity actions (new
  Art. 12(7a)), reporting, Annex II, Annex VI codes (Table 1 code 030; Table 3 codes 005 to 009).
* Art. 10: challenge by public authorities under national law (completion section).
* Art. 11: computation of periods: the day of the event does not count; weeks end on the same
  weekday; Saturdays, Sundays and official holidays included; a time limit ending on one of
  them ends on the next working day.
* Art. 12: Commission implementation plan by 12 September 2024; national plans by
  12 December 2024; implementation completed by 1 July 2026.
* Art. 13: Commission report by 13 June 2028 and every five years; information from the
  Member States not later than 12 September 2027.
* Art. 14: entry into force on the twentieth day following publication (22 May 2024), so
  11 June 2024; application from 12 June 2026.

## Assumptions

* Art. 11(c) is applied to the 12-week maximum of Art. 4(2) as written ("any period of time
  prescribed in this Regulation"): if the last day is a Saturday, a Sunday or an official
  holiday, the procedure ends on the next working day. The raw last day (Art. 11(a), (b)) is
  also given (`rawLastDay`). This is a doubt for the maintainer: applying Art. 11(c) to a
  maximum length of detention lengthens it.
* The start day of the 12 weeks (the day the right to remain ends) belongs to the procedure;
  the period itself runs from the next day (Art. 11(a)).
* Art. 4(5): the grounds remove the duty to grant a period; they are read as not prohibiting
  one. A period is at least one day. The starting point of the period is an input.
* Art. 6(1)(a): the additional weeks are those decided by the State, capped by six and by the
  weeks the Council Implementing Decision allows (Art. 1(3)); they run from the same start.
* Art. 5(4), second sentence: only detention "as provided for under this Article" counts
  toward the Directive maximum; detention during the asylum border procedure keeps the
  `asylum` basis of `Return.Basis` and does not count (as in the Return module).
* Art. 2: whether a State is bound by Regulation 2024/1348 is an input; which States are bound
  by it was not checked against Regulation 2024/1348.
* Art. 4(4): Directive 2008/115/EC is repealed by Regulation (EU) 2026/2280 from 17 October 2027
  for the States bound by that Regulation (see `EuLaw.Migration.Return`); how the reference in
  Art. 4(4) reads after that date was not checked in this run, so the model only reports
  whether the Directive still governs (`Return.governing`).
-/

namespace EuLaw.Migration.ReturnBorderProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 5(5), 12, 13 and 14) -/

/-- Art. 14(1): publication in the Official Journal (OJ L, 2024/1349, 22.5.2024). -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 14(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 14(1): the Regulation entered into force on 11 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 11⟩ := by decide

/-- Art. 14(2): application from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 14(2): the Regulation applies on a date. -/
def appliesOn (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 5(5): EUAA guidelines on alternatives to detention by 12 December 2024. -/
def euaaGuidelinesDeadline : Date := ⟨2024, 12, 12⟩

/-- Art. 12, first paragraph: common implementation plan by 12 September 2024. -/
def commonPlanDeadline : Date := ⟨2024, 9, 12⟩

/-- Art. 12, second paragraph: national implementation plans by 12 December 2024. -/
def nationalPlanDeadline : Date := ⟨2024, 12, 12⟩

/-- Art. 12, first and second paragraphs: implementation of Chapter II completed by
    1 July 2026. -/
def implementationDeadline : Date := ⟨2026, 7, 1⟩

/-- Art. 13, second paragraph: information to the Commission not later than
    12 September 2027. -/
def informationDeadline : Date := ⟨2027, 9, 12⟩

/-- Art. 13, first paragraph: report by 13 June 2028 and every five years thereafter. -/
def reportDue (k : Nat) : Date := ⟨2028 + 5 * k, 6, 13⟩

/-- Arts. 5(5), 12, 13 and 14: the dates are in order. -/
theorem dates_ordered :
    published < entryIntoForce ∧ entryIntoForce < commonPlanDeadline ∧
      commonPlanDeadline < nationalPlanDeadline ∧ nationalPlanDeadline < applicationDate ∧
      informationDeadline < reportDue 0 := by decide

/-- Arts. 12 and 14(2): the deadline to complete the national plans (1 July 2026) falls after
    the date of application (12 June 2026); counterexample to "Member States must be ready when
    the Regulation applies". -/
theorem implementation_after_application : applicationDate < implementationDeadline := by
  decide

/-- Art. 13, first paragraph: reports are five years apart. -/
theorem reportDue_succ (k : Nat) : (reportDue (k + 1)).year = (reportDue k).year + 5 := by
  simp [reportDue]; omega

/-! ## States (Art. 2, recitals 20 to 24) -/

/-- Recitals 20 to 24: the States concerned. -/
inductive State where
  /-- A Member State other than Denmark and Ireland. -/
  | memberState
  /-- Recital 20: Denmark is not bound (Protocol No 22). -/
  | denmark
  /-- Recital 21: Ireland is not bound (Decision 2002/192/EC). -/
  | ireland
  /-- Recitals 22 to 24: Iceland, Norway, Switzerland and Liechtenstein (Schengen acquis). -/
  | schengenAssociate
  deriving DecidableEq, Repr

/-- Recitals 20 to 24: the State applies the Regulation. -/
def State.applies : State → Bool
  | .denmark | .ireland => false
  | _ => true

/-- Art. 2: how a reference to Regulation 2024/1348 reads. -/
inductive Reference1348 where
  /-- The provision of Regulation 2024/1348 itself. -/
  | regulation
  /-- An equivalent provision of national law. -/
  | nationalEquivalent
  deriving DecidableEq, Repr

/-- Art. 2: for a State not bound by Regulation 2024/1348, references are to equivalent
    national provisions. -/
def reference1348 (bound1348 : Bool) : Reference1348 :=
  if bound1348 then .regulation else .nationalEquivalent

/-! ## Scope (Arts. 1(1), 3 and 4(1)) -/

/-- Arts. 1(1), 3 and 4(1), (2): the facts that decide whether the procedure applies. -/
structure Person where
  /-- Art. 1(1): a third-country national or a stateless person. -/
  thirdCountryOrStateless : Bool
  /-- Art. 1(1): the application was rejected in the asylum border procedure (Arts. 43 to 54
      of Regulation 2024/1348). -/
  rejectedInBorderProcedure : Bool
  /-- Art. 4(2): the person still has a right to remain or is allowed to remain. -/
  rightToRemain : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): the person falls within the scope of the Regulation. -/
def Person.inScope (p : Person) : Bool := p.thirdCountryOrStateless && p.rejectedInBorderProcedure

/-- Art. 4(2): the 12-week period runs (no right to remain and not allowed to remain). -/
def Person.subject (p : Person) : Bool := p.inScope && !p.rightToRemain

/-- Art. 4(1): entry into the territory may be authorised only for persons outside scope. -/
def Person.entryMayBeAuthorised (p : Person) : Bool := !p.inScope

/-- Art. 4(1): a person within scope is not authorised to enter. -/
theorem no_entry (p : Person) (h : p.inScope = true) : p.entryMayBeAuthorised = false := by
  simp [Person.entryMayBeAuthorised, h]

/-- Art. 4(2): the period runs only for persons within scope. -/
theorem subject_inScope (p : Person) (h : p.subject = true) : p.inScope = true := by
  simp [Person.subject] at h; exact h.1

/-! ## Art. 4(2): place and conditions of residence -/

/-- Art. 4(2): the locations of residence. -/
inductive Location where
  /-- Art. 4(2): at the external border. -/
  | atBorder
  /-- Art. 4(2): in proximity to the external border. -/
  | nearBorder
  /-- Art. 4(2): a transit zone. -/
  | transitZone
  /-- Art. 4(2), second sentence: another location within the territory. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 4(2), first sentence: a location at or near the border or a transit zone. -/
def Location.border : Location → Bool
  | .elsewhere => false
  | _ => true

/-- Art. 4(2), first and second sentences: the location is lawful; another location only if
    the State cannot accommodate the person at the border locations. -/
def locationLawful (cannotAccommodate : Bool) (l : Location) : Bool :=
  l.border || cannotAccommodate

/-- Art. 4(2), last sentence: conditions equivalent to Arts. 19 and 20 of Directive (EU)
    2024/1346 (Boolean inputs). -/
structure Conditions where
  /-- Art. 19 of Directive 2024/1346: material reception conditions. -/
  materialReception : Bool
  /-- Art. 20 of Directive 2024/1346: healthcare. -/
  healthcare : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), last sentence: the conditions meet the standard. -/
def Conditions.adequate (c : Conditions) : Bool := c.materialReception && c.healthcare

/-- Art. 4(2), second sentence: a location elsewhere is unlawful when the State can
    accommodate the person at the border. -/
theorem elsewhere_needs_reason : locationLawful false .elsewhere = false := by decide

/-! ## Art. 11: computation of periods -/

/-- Art. 4(2): the 12 weeks. -/
abbrev baseWeeks : Nat := 12

/-- Art. 6(1)(a): the additional period of at most six weeks. -/
abbrev crisisWeeksCap : Nat := 6

/-- Art. 4(5): the maximum period for voluntary departure in days. -/
abbrev maxDepartureDays : Nat := 15

/-- Art. 11(a) and (b): the day number of the last day of a period of `w` weeks running from
    `start` (the day itself not counted; the same weekday). -/
def rawLastDay (start : Date) (w : Nat) : Nat := (Period.weeks w).lastDay start

/-- Art. 11(c): the last day moved to the next working day of the State concerned
    (`hol`: its official holidays). -/
def lastDay (hol : List Date) (start : Date) (w : Nat) : Nat :=
  nextWorkingDay hol (rawLastDay start w)

/-- Art. 11(b): a period in weeks ends on the same weekday as the start. -/
theorem rawLastDay_weekday (start : Date) (w : Nat) :
    weekdayOfDays (rawLastDay start w) = start.weekday := by
  simp only [rawLastDay, Period.lastDay, Date.weekday, weekdayOfDays, Nat.add_mul_mod_self_left]

/-- Art. 11(c): the end never comes before the raw last day. -/
theorem rawLastDay_le_lastDay (hol : List Date) (start : Date) (w : Nat) :
    rawLastDay start w ≤ lastDay hol start w := le_nextWorkingDay hol _

/-- Art. 11(c): when the raw last day is a working day, it is the last day. -/
theorem lastDay_of_working (hol : List Date) (start : Date) (w : Nat)
    (h : isWorkingDay hol (rawLastDay start w) = true) : lastDay hol start w = rawLastDay start w :=
  nextWorkingDay_of_isWorking hol h

/-- Art. 11(c): the period ends on a working day. -/
theorem lastDay_isWorking (hol : List Date) (start : Date) (w : Nat) :
    isWorkingDay hol (lastDay hol start w) = true := nextWorkingDay_isWorking hol _

/-- Arts. 4(2) and 11: a longer period never ends earlier. -/
theorem lastDay_mono (hol : List Date) (start : Date) {a b : Nat} (h : a ≤ b) :
    lastDay hol start a ≤ lastDay hol start b := by
  apply nextWorkingDay_mono
  simp only [rawLastDay, Period.lastDay]; omega

/-! ## Arts. 1(3), 6 and 7: the crisis derogation -/

/-- Art. 6(1) and (2): how the application was rejected. -/
inductive CrisisRejection where
  /-- Art. 6(1): rejected in the asylum border procedure pursuant to Art. 11(3), (4) and (6) of
      Regulation 2024/1359. -/
  | underCrisisRules
  /-- Art. 6(2): rejected before the adoption of the Council Implementing Decision. -/
  | beforeDecision
  /-- Any other rejection. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 1(3), 6 and 7: the facts of a crisis. -/
structure Crisis where
  /-- Art. 7: the State submitted a request to apply the Art. 6 derogations. -/
  requested : Bool
  /-- Art. 1(3): the Council Implementing Decision of Art. 4(3) of Regulation 2024/1359 allows
      the Art. 6 measures. -/
  authorised : Bool
  /-- Art. 1(3): the additional weeks the Decision allows. -/
  decisionWeeks : Nat
  /-- Art. 6(1) and (2): the rejection. -/
  rejection : CrisisRejection
  /-- Art. 6(2): no right to remain after the adoption of the Decision. -/
  noRightAfterDecision : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 7: no crisis (no request, no Council Implementing Decision). -/
def noCrisis : Crisis := ⟨false, false, 0, .other, false⟩

/-- Arts. 1(3), 6(1), 6(2) and 7: the derogation is available for the person. -/
def Crisis.available (c : Crisis) : Bool :=
  c.requested && c.authorised &&
    (match c.rejection with
     | .underCrisisRules => true
     | .beforeDecision => c.noRightAfterDecision
     | .other => false)

/-- Arts. 1(3) and 6(1)(a): the additional weeks that apply when the State prolongs by `extra`
    weeks. -/
def Crisis.extraWeeks (c : Crisis) (extra : Nat) : Nat :=
  if c.available then min extra (min c.decisionWeeks crisisWeeksCap) else 0

/-- Arts. 4(2) and 6(1)(a): the maximum length of the procedure in weeks. -/
def maxWeeks (c : Crisis) (extra : Nat) : Nat := baseWeeks + c.extraWeeks extra

/-- Art. 6(1)(a): at most 18 weeks. -/
theorem maxWeeks_le (c : Crisis) (extra : Nat) : maxWeeks c extra ≤ 18 := by
  unfold maxWeeks Crisis.extraWeeks baseWeeks crisisWeeksCap
  split <;> omega

/-- Art. 4(2): at least 12 weeks are available (the derogation only prolongs). -/
theorem baseWeeks_le_maxWeeks (c : Crisis) (extra : Nat) : 12 ≤ maxWeeks c extra := by
  unfold maxWeeks baseWeeks; omega

/-- Art. 4(2): without a crisis, 12 weeks. -/
theorem maxWeeks_noCrisis (extra : Nat) : maxWeeks noCrisis extra = 12 := by
  simp [maxWeeks, Crisis.extraWeeks, Crisis.available, noCrisis]

/-- Art. 6(1)(a): the longer the prolongation, the longer the maximum. -/
theorem maxWeeks_mono (c : Crisis) {a b : Nat} (h : a ≤ b) : maxWeeks c a ≤ maxWeeks c b := by
  unfold maxWeeks Crisis.extraWeeks
  split <;> omega

/-- Arts. 1(3) and 7: without the Council Implementing Decision, no prolongation. -/
theorem no_decision_no_extension (c : Crisis) (h : c.authorised = false) (extra : Nat) :
    maxWeeks c extra = 12 := by
  simp [maxWeeks, Crisis.extraWeeks, Crisis.available, h]

/-- Art. 6(1)(a): 18 weeks are reached (non-vacuity witness). -/
theorem eighteen_weeks_reached : maxWeeks ⟨true, true, 6, .underCrisisRules, false⟩ 6 = 18 := by
  decide

/-- Art. 6(2): a person rejected before the Decision who keeps a right to remain afterwards is
    not covered. -/
theorem beforeDecision_needs_no_right :
    maxWeeks ⟨true, true, 6, .beforeDecision, false⟩ 6 = 12 ∧
      maxWeeks ⟨true, true, 6, .beforeDecision, true⟩ 6 = 18 := by decide

/-- Art. 6(3): limits on access of advisers and counsellors. -/
structure AccessLimits where
  /-- Art. 6(3): the State limits access. -/
  limited : Bool
  /-- Art. 6(3): the limits are objectively necessary for security, public order or
      administrative management under national law. -/
  objectivelyNecessary : Bool
  /-- Art. 6(3): access is severely restricted or rendered impossible. -/
  severelyRestricted : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the limits are lawful. -/
def AccessLimits.lawful (a : AccessLimits) : Bool :=
  !a.severelyRestricted && (!a.limited || a.objectivelyNecessary)

/-- Art. 8: the information given to persons subject to the derogation. -/
structure CrisisInformation where
  /-- Art. 8: the measures applied. -/
  measures : Bool
  /-- Art. 8: the duration of the measures. -/
  duration : Bool
  /-- Art. 8: in a language understood or reasonably supposed to be understood. -/
  language : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the duty to inform is met. -/
def CrisisInformation.compliant (i : CrisisInformation) : Bool :=
  i.measures && i.duration && i.language

/-! ## Arts. 4(2) and 4(4): the procedure over time -/

/-- Arts. 4(2) and 6(1)(a): the last day of the procedure, from the day the right to remain
    ended (`start`). -/
def procedureEnd (hol : List Date) (start : Date) (c : Crisis) (extra : Nat) : Nat :=
  lastDay hol start (maxWeeks c extra)

/-- Arts. 4(2) and 4(4): the phase of a person. -/
inductive Phase where
  /-- Before the right to remain ends: the asylum procedure of Regulation 2024/1348. -/
  | asylum
  /-- Art. 4(2): the return border procedure. -/
  | returnBorder
  /-- Art. 4(4): return procedures continue under Directive 2008/115/EC. -/
  | returnDirective
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 4(4): the phase on day `today` (a day number). -/
def phase (hol : List Date) (start : Date) (c : Crisis) (extra : Nat) (today : Nat) : Phase :=
  if today < start.toDays then .asylum
  else if today ≤ procedureEnd hol start c extra then .returnBorder
  else .returnDirective

/-- Art. 4(2) and 11: the procedure lasts at least the 12 weeks. -/
theorem returnBorder_during_12_weeks (hol : List Date) (start : Date) (c : Crisis) (extra n : Nat)
    (h : n ≤ 7 * 12) : phase hol start c extra (start.toDays + n) = .returnBorder := by
  have h1 := rawLastDay_le_lastDay hol start (maxWeeks c extra)
  have h2 := baseWeeks_le_maxWeeks c extra
  have h3 : start.toDays + n ≤ procedureEnd hol start c extra := by
    simp only [procedureEnd]
    simp only [rawLastDay, Period.lastDay] at h1
    omega
  simp [phase, h3]

/-- Art. 4(4): after the maximum period the Directive takes over. -/
theorem directive_after_end (hol : List Date) (start : Date) (c : Crisis) (extra today : Nat)
    (h : procedureEnd hol start c extra < today) :
    phase hol start c extra today = .returnDirective := by
  have h1 := rawLastDay_le_lastDay hol start (maxWeeks c extra)
  have h2 : ¬ today < start.toDays := by
    simp only [procedureEnd, rawLastDay, Period.lastDay] at h h1; omega
  have h3 : ¬ today ≤ procedureEnd hol start c extra := by omega
  simp [phase, h2, h3]

/-- Art. 4(4), with `EuLaw.Migration.Return.governing`: whether Directive 2008/115/EC still
    governs the continued procedure on a date, for a State bound (`bound`) or not by Regulation
    (EU) 2026/2280. -/
def directiveGoverns (bound : Bool) (d : Date) : Bool :=
  Return.governing bound d == .directive

/-- Art. 4(4): on 11 December 2026 the Directive governs the continued procedure. -/
theorem directiveGoverns_today (bound : Bool) : directiveGoverns bound ⟨2026, 12, 11⟩ = true := by
  cases bound <;> decide

/-! ## Art. 4(3): the provisions of Directive 2008/115/EC that apply -/

/-- Art. 4(3): a provision of Directive 2008/115/EC (an article, or one paragraph of it). -/
structure Provision where
  /-- The article. -/
  art : Nat
  /-- The paragraph; `none` for the whole article. -/
  para : Option Nat
  deriving DecidableEq, Repr

/-- Art. 4(3): the list, in the order of the text. -/
def appliedProvisions : List Provision :=
  [⟨3, none⟩, ⟨4, some 1⟩, ⟨5, none⟩, ⟨6, some 1⟩, ⟨6, some 2⟩, ⟨6, some 3⟩, ⟨6, some 4⟩,
   ⟨6, some 5⟩, ⟨7, some 2⟩, ⟨7, some 3⟩, ⟨8, none⟩, ⟨9, none⟩, ⟨10, none⟩, ⟨11, none⟩,
   ⟨12, none⟩, ⟨14, some 1⟩, ⟨15, some 2⟩, ⟨15, some 3⟩, ⟨15, some 4⟩, ⟨16, none⟩,
   ⟨17, none⟩, ⟨18, none⟩]

/-- Art. 4(3): paragraph `para` of article `art` of the Directive applies in the procedure. -/
def directiveApplies (art para : Nat) : Bool :=
  appliedProvisions.contains ⟨art, none⟩ || appliedProvisions.contains ⟨art, some para⟩

/-- Art. 4(3) and 4(5): the Directive's own period of 7 to 30 days (Art. 7(1)) and its
    refusal grounds (Art. 7(4)) do not apply; Art. 4(5) replaces them. -/
theorem directive_art7_1_and_7_4_excluded :
    directiveApplies 7 1 = false ∧ directiveApplies 7 4 = false ∧ directiveApplies 7 2 = true := by
  decide

/-- Art. 4(3) and 5: the Directive's detention grounds (Art. 15(1)) and maxima (Art. 15(5), (6))
    do not apply; Art. 5 of this Regulation replaces them. -/
theorem directive_art15_split :
    directiveApplies 15 1 = false ∧ directiveApplies 15 5 = false ∧
      directiveApplies 15 6 = false ∧ directiveApplies 15 2 = true := by decide

/-- Art. 4(3): Art. 13 of the Directive (remedies) and its Art. 2(2) options are not listed. -/
theorem directive_art13_not_listed : directiveApplies 13 1 = false ∧ directiveApplies 2 2 = false := by
  decide

/-! ## Art. 4(5): voluntary departure -/

/-- Art. 4(5): the facts that decide on voluntary departure. -/
structure DepartureFacts where
  /-- Art. 4(5): risk of absconding. -/
  riskOfAbsconding : Bool
  /-- Art. 4(5): the application was rejected as manifestly unfounded in the asylum border
      procedure. -/
  manifestlyUnfounded : Bool
  /-- Art. 4(5): risk to public policy, public security or national security. -/
  securityRisk : Bool
  /-- Art. 4(5), second sentence: the person requested a period. -/
  requested : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5), first sentence: a ground for not granting a period. -/
def DepartureFacts.excluded (f : DepartureFacts) : Bool :=
  f.riskOfAbsconding || f.manifestlyUnfounded || f.securityRisk

/-- Art. 4(5): the grant (a period in days, or none) is lawful. -/
def departureLawful (f : DepartureFacts) : Option Nat → Bool
  | none => !f.requested || f.excluded
  | some d => f.requested && 1 ≤ d && d ≤ maxDepartureDays

/-- Art. 4(5), second sentence: a lawful period never exceeds 15 days. -/
theorem departure_le_15 (f : DepartureFacts) (d : Nat) (h : departureLawful f (some d) = true) :
    d ≤ 15 := by
  simp [departureLawful, maxDepartureDays] at h; omega

/-- Art. 4(5), second sentence: no period without a request. -/
theorem departure_needs_request (f : DepartureFacts) (d : Nat) (h : f.requested = false) :
    departureLawful f (some d) = false := by
  simp [departureLawful, h]

/-- Art. 4(5), first sentence: on request and without a ground, a period must be granted. -/
theorem departure_due (f : DepartureFacts) (hr : f.requested = true) (he : f.excluded = false) :
    departureLawful f none = false := by
  simp [departureLawful, hr, he]

/-- Art. 4(5) and Art. 7(1) of Directive 2008/115/EC: a 20-day period is lawful under the
    Directive but not in the return border procedure. -/
theorem twenty_days_differ :
    Return.DepartureGrant.lawful ⟨⟨false, false, false⟩, false, false, false⟩ ⟨some 20, 0⟩ = true ∧
      departureLawful ⟨false, false, false, true⟩ (some 20) = false := by decide

/-- Art. 4(5): no seven-day minimum; a five-day period without any ground is lawful here, while
    Art. 7(1) of Directive 2008/115/EC requires at least seven days. -/
theorem five_days_differ :
    Return.DepartureGrant.lawful ⟨⟨false, false, false⟩, true, true, false⟩ ⟨some 5, 0⟩ = false ∧
      departureLawful ⟨false, false, false, true⟩ (some 5) = true := by decide

/-- Arts. 4(5) and 11: the last day of a period of `d` days running from `granted`. -/
def departureLastDay (hol : List Date) (granted : Date) (d : Nat) : Nat :=
  nextWorkingDay hol ((Period.days d).lastDay granted)

/-! ## Art. 4(6): refusal of entry under the Schengen Borders Code -/

/-- Art. 4(6): the protection owed to persons refused entry. -/
inductive Protection where
  /-- Art. 4(6): Art. 4(4) of Directive 2008/115/EC. -/
  | directiveArt4_4
  /-- Art. 4(6): treatment equivalent to Art. 4(2) of this Regulation (residence and conditions). -/
  | residenceStandards
  /-- Art. 4(6): treatment equivalent to Art. 5(4) of this Regulation (detention cap). -/
  | detentionCap
  deriving DecidableEq, Repr

/-- Art. 4(6): the protection owed when the State refused entry under Art. 14 of Regulation
    2016/399 after the rejection and does not apply the Directive under its Art. 2(2)(a). -/
def refusalProtections (refusedEntry excludedUnderArt2_2a : Bool) : List Protection :=
  if refusedEntry && excludedUnderArt2_2a then [.directiveArt4_4, .residenceStandards, .detentionCap]
  else []

/-- Art. 4(6), with Art. 4(4) of Directive 2008/115/EC: a person excluded under Art. 2(2)(a) of
    the Directive gets no detention limit from the Directive, but this Regulation requires
    treatment equivalent to its Art. 5(4). -/
theorem art4_6_detention_cap (o : Return.ScopeOptions) (p : Return.Person)
    (h : Return.excludedBorder o p = true) :
    Return.Guarantee.detentionLimit ∉ Return.guarantees o p ∧
      Protection.detentionCap ∈ refusalProtections true true := by
  have hs : Return.inScope o p = false := by simp [Return.inScope, h]
  refine ⟨?_, by decide⟩
  simp [Return.guarantees, hs, h, Return.art4_4Guarantees]

/-! ## Art. 5: detention -/

/-- Art. 5(1) to (4): the facts of a detention. -/
structure DetentionFacts where
  /-- Art. 5(2), (3): no right to remain and not allowed to remain. -/
  noRightToRemain : Bool
  /-- Art. 5(2): detained during the asylum border procedure. -/
  detainedBefore : Bool
  /-- Art. 5(2): to prevent entry, prepare return or carry out removal. -/
  returnPurpose : Bool
  /-- Art. 5(3): risk of absconding within the meaning of Directive 2008/115/EC. -/
  riskOfAbsconding : Bool
  /-- Art. 5(3): avoids or hampers the preparation of return or the removal process. -/
  hampers : Bool
  /-- Art. 5(3): risk to public policy, public security or national security. -/
  securityRisk : Bool
  /-- Art. 5(1): an individual assessment was made. -/
  individualAssessment : Bool
  /-- Art. 5(1): less coercive measures can be applied effectively. -/
  lessCoerciveEffective : Bool
  /-- Art. 5(4): a reasonable prospect of removal exists. -/
  reasonableProspect : Bool
  /-- Art. 5(4): arrangements in progress and executed with due diligence. -/
  dueDiligence : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): a ground for detention. -/
def DetentionFacts.ground (f : DetentionFacts) : Bool :=
  (f.detainedBefore && f.returnPurpose) || f.riskOfAbsconding || f.hampers || f.securityRisk

/-- Art. 5(1) to (4): detention is justified, leaving aside its length. -/
def DetentionFacts.justified (f : DetentionFacts) : Bool :=
  f.noRightToRemain && f.individualAssessment && !f.lessCoerciveEffective && f.ground &&
    f.reasonableProspect && f.dueDiligence

/-- Arts. 5(4) and 6(1)(b): detention is lawful on day `today`. -/
def mayDetain (hol : List Date) (start : Date) (c : Crisis) (extra : Nat) (f : DetentionFacts)
    (today : Nat) : Bool :=
  f.justified && decide (start.toDays ≤ today) && decide (today ≤ procedureEnd hol start c extra)

/-- Art. 5(1): never when less coercive measures can be applied effectively. -/
theorem last_resort (hol : List Date) (start : Date) (c : Crisis) (extra : Nat)
    (f : DetentionFacts) (t : Nat) (h : f.lessCoerciveEffective = true) :
    mayDetain hol start c extra f t = false := by
  simp [mayDetain, DetentionFacts.justified, h]

/-- Arts. 5(4) and 6(1)(b): detention only while the procedure runs. -/
theorem detention_within_procedure (hol : List Date) (start : Date) (c : Crisis) (extra : Nat)
    (f : DetentionFacts) (t : Nat) (h : mayDetain hol start c extra f t = true) :
    phase hol start c extra t = .returnBorder := by
  simp only [mayDetain, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨_, h1⟩, h2⟩ := h
  have h3 : ¬ t < start.toDays := by omega
  simp [phase, h3, h2]

/-- Arts. 5(4) and 6(1)(b), with Arts. 11 and 6(1)(a): detention never lasts beyond 18 weeks
    plus the Art. 11(c) shift. -/
theorem detention_le_18_weeks (hol : List Date) (start : Date) (c : Crisis) (extra : Nat)
    (f : DetentionFacts) (t : Nat) (h : mayDetain hol start c extra f t = true) :
    t ≤ lastDay hol start 18 := by
  simp only [mayDetain, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.2 (lastDay_mono hol start (maxWeeks_le c extra))

/-- Art. 5(2): a person detained in the asylum border procedure needs no new ground. -/
theorem continued_detention :
    DetentionFacts.ground ⟨true, true, true, false, false, false, true, false, true, true⟩ = true ∧
      DetentionFacts.ground ⟨true, false, true, false, false, false, true, false, true, true⟩ =
        false := by decide

/-- Art. 5(4), second sentence: the detention spell, counted under Art. 15 of Directive
    2008/115/EC as detention for the purpose of removal. -/
def borderSpell (days : Nat) : Return.Spell := ⟨.removal, days⟩

/-- Art. 5(4), second sentence: a consecutive detention under the Directive counts the days of
    detention in the return border procedure. -/
theorem borderSpell_counts (days : Nat) (rest : List Return.Spell) :
    Return.countedDays (borderSpell days :: rest) = days + Return.countedDays rest := by
  simp [Return.countedDays, borderSpell, Return.Basis.counts]

/-! ## Art. 9: amendments to Regulation (EU) 2021/1148 -/

/-- Art. 9(3) (new Art. 12(7a) of Regulation 2021/1148): Union contribution for solidarity
    actions of up to 100 % of eligible expenditure, in basis points. -/
abbrev solidarityMaxShareBp : Nat := 10000

/-- Art. 9(6)(a): the code added to Table 1, point I, of Annex VI. -/
def table1SolidarityCode : Nat := 30

/-- Art. 9(6)(b): codes 005 to 009 of Table 3 of Annex VI as they read after the amendment. -/
def table3Codes : List (Nat × String) :=
  [(5, "Special Transit Scheme referred to in Article 17"),
   (6, "Actions covered by Article 85(2) of Regulation (EU) 2018/1240"),
   (7, "Actions covered by Article 85(3) of Regulation (EU) 2018/1240"),
   (8, "Emergency assistance"),
   (9, "Solidarity actions")]

/-- Art. 9(3): the contribution for a solidarity action is within the cap. -/
def solidarityShareLawful (shareBp : Nat) : Bool := shareBp ≤ solidarityMaxShareBp

/-! ## Completion: Art. 10 -/

/-- Art. 10: the Regulation does not affect the possibility, under national law, for public
    authorities to challenge administrative or judicial decisions; the Regulation itself neither
    grants nor removes it. -/
def publicAuthorityMayChallenge (nationalLawAllows : Bool) : Bool := nationalLawAllows

theorem challenge_follows_national_law (b : Bool) : publicAuthorityMayChallenge b = b := rfl

end EuLaw.Migration.ReturnBorderProcedure
