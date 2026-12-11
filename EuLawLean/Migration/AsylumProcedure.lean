import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU) 2024/1348: the Asylum Procedure Regulation

Regulation (EU) 2024/1348 of the European Parliament and of the Council of 14 May 2024
establishing a common procedure for international protection in the Union and repealing
Directive 2013/32/EU, OJ L, 2024/1348, 22.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1348/oj>,
CELEX 32024R1348.

## Version used

Consolidated version 02024R1348-20260227 (CELLAR), which includes:

* M1, Regulation (EU) 2026/463 (OJ L, 26.2.2026): the safe third country concept as it now reads
  (Art. 59(5), first subparagraph, point (b)(iii) on agreements and arrangements with the third
  country and the paragraphs on Union-level agreements; the last sentence of Art. 59(6), which
  excludes point (b)(iii) for unaccompanied minors) and Art. 68(3)(b) as it now reads.
* M2, Regulation (EU) 2026/464 (OJ L, 26.2.2026): Art. 62(1a) and (1b) (Union list of safe
  countries of origin in Annex II and candidate countries), changes to Arts. 60 to 64, the second
  subparagraphs of Art. 79(2) and (3) (early application from 27 February 2026), the
  renumbering of the correlation table as Annex I and the new Annex II.
* C1, corrigendum OJ L 90922, 25.11.2025 (Art. 14 on interview records, not modelled).

CELLAR records no amending act after Regulations 2026/463 and 2026/464, both in the
consolidated text. The amending acts themselves were not read in this run: the dates of
application used are those written in Art. 79 as amended. The Qualification Regulation
(EU) 2024/1347 is not on `main`, so the criteria it governs (persecution, serious harm,
withdrawal grounds) are Boolean inputs.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 10(1), (3), (4): right to remain during the administrative procedure, lost on surrender
  under a European arrest warrant, optional national exceptions (points (a) to (c)).
* Art. 26(1): an application is made when the person expresses the wish for protection.
* Art. 27(1): registration no later than five days from making; Art. 27(3): an authority that
  receives but does not register informs within three working days, and registration follows
  within five days of that information; Art. 27(5): 15 days from making in disproportionate
  situations.
* Art. 28(1): lodging no later than 21 days from registration; Art. 28(2): 21 days from when the
  applicant identifies himself or herself after a Dublin transfer; Art. 28(5): an appointment no
  later than two months from registration in disproportionate situations.
* Art. 35(1): inadmissibility within two months of lodging (ten working days for
  Art. 38(1)(e)); Art. 35(2): extension by no more than two months on three grounds;
  Art. 35(3): accelerated procedure three months; Art. 35(4): merits six months; Art. 35(5):
  extension by no more than six months on three grounds; Art. 35(6): after a Dublin transfer
  the six months run from lodging under Art. 28(2); Art. 35(7): postponement, reviews at least
  every four months, 21 months at most.
* Art. 38(1)(a) to (e) (optional) and 38(2) (mandatory) inadmissibility grounds, with the
  seven working days after a return decision of Art. 38(1)(e).
* Art. 39(4): an unfounded application may be declared manifestly unfounded when an Art. 42(1)
  or (3) circumstance applies.
* Art. 42(1)(a) to (j): the ten grounds of the accelerated procedure, including the 20 % rule of
  point (j) (Union-wide Eurostat recognition rate of 20 % or lower, unless a significant change
  or a non-representative category); Art. 42(2): switch back for complex cases; Art. 42(3): only
  five grounds for unaccompanied minors.
* Art. 43(1): border procedure after screening, before entry authorisation, for applicants not
  fulfilling the entry conditions, in four situations (points (a) to (d)).
* Art. 44(1): decisions in the border procedure (inadmissibility; merits under Art. 42(1)(a) to
  (g) and (j) and 42(3)(b)).
* Art. 45(1): border procedure mandatory under Art. 42(1)(c), (f) or (j).
* Art. 46: adequate capacity at Union level 30 000.
* Art. 47(1), (4): national capacity = 30 000 times the national share of irregular crossings,
  search and rescue arrivals and refusals of entry in the previous three years; annual maximum
  two, three and four times that number from 12 June 2026, 13 June 2027 and 13 June 2028;
  Art. 47(2), (3): relief from the mandatory border procedure (point (j) when capacity is
  reached; points (c) and (j) when the annual maximum is reached, never point (f) or
  Art. 42(3)(b)); Art. 47(5): implementing acts on 12 August 2024 and on 15 October every three
  years thereafter, capacity in place before 12 June 2026 and then within six months.
* Art. 48: relief for point (j) on an inflow-outflow basis, from the day after notification
  until the end of that calendar year.
* Art. 50: authorisation not to examine points (c) and (j) once the annual maximum is reached;
  point (f) and Art. 42(3)(b) remain.
* Art. 51(1): lodging within five days of registration in the border procedure (or of arrival
  after a relocation transfer); Art. 51(2): 12 weeks from registration at most, 16 weeks after
  a relocation transfer to a Member State applying the border procedure.
* Art. 53(1): unaccompanied minors only under Art. 42(3)(b); Art. 53(2)(a) to (e): the border
  procedure is not applied or ceases.
* Art. 54(3): locations notified by 11 April 2026, changes within two months.
* Art. 57: effective protection (Geneva Convention, or the minimum criteria (a) to (e)).
* Art. 58(1) to (3): first country of asylum (conditions, rebuttal, unaccompanied minors).
* Art. 59(1), (4) to (7): safe third country (conditions, designation or individual
  application, rebuttal, connection, transit or agreement, unaccompanied minors, Art. 218 TFEU
  agreements).
* Art. 61(1), (5): safe country of origin and its application to an applicant.
* Art. 62(1a): Annex II lists Bangladesh, Colombia, Egypt, India, Kosovo, Morocco and Tunisia;
  Art. 62(1b): candidate States are designated unless armed conflict, restrictive measures or a
  recognition rate higher than 20 %.
* Art. 63: suspension for six months, proposal within three months or the suspension ceases,
  extension of six months renewable once, suspension ends 15 months after the proposal.
* Art. 64(2): no national designation while the Union designation is suspended;
  Art. 64(3): Commission objection within two years of removal and three months of
  notification; Art. 64(4): national lists notified by 12 June 2026.
* Art. 67(1): decisions open to an effective remedy; Art. 67(7): appeal time limits between five
  and ten days (decisions taken in Art. 42(1) or (3) circumstances) or between two weeks and one
  month (all other cases); Art. 67(8): they run from notification.
* Art. 68(2), (3): right to remain pending appeal and its exceptions; Art. 68(5)(a): at least
  five days to request to remain; Art. 68(7): further appeals.
* Art. 79: entry into force on 11 June 2024, application from 12 June 2026 to applications
  lodged from that date; Arts. 59(2), 61(2) and 61(5)(b) from 27 February 2026; early use of
  Art. 42(1)(j) and 42(3)(e) by Member States that transposed before 27 February 2026.

Case law (operative parts read on CELLAR in this run): C-406/22 (4 October 2024), point 2, and
C-758/24 (1 August 2025), point 3, held that Directive 2013/32/EU precluded designating a safe
country of origin with exceptions for parts of its territory or for categories of persons.
Art. 61(2) of this Regulation, applicable from 27 February 2026 (Art. 79(2)), allows them;
`exceptionsAllowed` models that switch.

## Assumptions

* Periods in days, weeks and months are computed with Regulation (EEC, Euratom) No 1182/71
  (`periodEnd`, including the extension to the next working day), with the Member State's
  public holidays as input; this applies also to the 12-week maximum of Art. 51(2).
  Periods in working days use `EuLaw.Competition.MergerProcedure.addWorkingDays`.
* The Art. 63 suspension periods are validity periods, not time limits to act: they end on the
  day given by Reg 1182/71, Art. 3(2)(c), without the extension of Art. 3(4).
* The ten working days of Art. 35(1), second subparagraph, run from lodging, as the other
  periods of Art. 35(1).
* Art. 67(7)(a): the condition "if at the time of the decision any of the circumstances referred
  to in Article 42(1) or (3) apply" is read as qualifying all four decision types listed, not
  only the unfounded ones.
* Art. 47(4): the formula is rounded down (the text does not say how the implementing act
  rounds); the actual figures of the implementing acts were not read and are inputs.
* Art. 47(2) is read as giving the relief for point (j) whenever the number of applicants in the
  border procedure is at or above the adequate capacity, whether or not the Member State has
  notified under Art. 48 (which adds the calendar-year window).
* Qualitative criteria (relevance, credibility, bad faith, danger, effective protection, best
  interests of the child) are Boolean inputs.
-/

namespace EuLaw.Migration.AsylumProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 79) -/

/-- Art. 79(1): publication in the Official Journal (OJ L, 2024/1348, 22.5.2024). -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 79(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 79(1): the Regulation entered into force on 11 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 11⟩ := by decide

/-- Art. 79(2), first subparagraph: the Regulation applies from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 79(2), second subparagraph (inserted by Regulation (EU) 2026/464): Arts. 59(2), 61(2)
    and 61(5)(b) apply from 27 February 2026 to the safe country concepts of Directive
    2013/32/EU. -/
def earlyApplicationDate : Date := ⟨2026, 2, 27⟩

/-- Art. 79(3): the text governing a procedure. -/
inductive Governing where
  | directive2013_32
  | regulation
  deriving DecidableEq, Repr

/-- Art. 79(3), first subparagraph, first and second sentences: the granting procedure follows
    the date on which the application was lodged. -/
def governingGrant (lodged : Date) : Governing :=
  if applicationDate ≤ lodged then .regulation else .directive2013_32

/-- Art. 79(3), first subparagraph, third and fourth sentences: the withdrawal procedure
    follows the date on which the examination to withdraw started. -/
def governingWithdrawal (started : Date) : Governing :=
  if applicationDate ≤ started then .regulation else .directive2013_32

/-- Art. 61(2) and Art. 59(2), applicable from 27 February 2026 (Art. 79(2), second
    subparagraph): a designation may carry exceptions for parts of the territory or clearly
    identifiable categories of persons. Before that date Directive 2013/32/EU precluded them
    (C-406/22, point 2; C-758/24, point 3). -/
def exceptionsAllowed (d : Date) : Bool := decide (earlyApplicationDate ≤ d)

/-- Art. 79(3), second subparagraph: Art. 42(1)(j) and 42(3)(e) may be used before 12 June 2026
    by a Member State that transposed and implemented them before 27 February 2026
    (`implemented`, if any, is that date). -/
def lowRecognitionGroundUsable (implemented : Option Date) (d : Date) : Bool :=
  decide (applicationDate ≤ d) ||
    match implemented with
    | some t => decide (t < earlyApplicationDate)
    | none => false

/-! ## Making, registering and lodging (Arts. 26 to 28) -/

/-- Art. 27(1) and (5): the registration period in days, five days, or 15 days where a
    disproportionate number of applications makes registration within five days unfeasible. -/
def registrationDays (disproportionate : Bool) : Nat := if disproportionate then 15 else 5

/-- Art. 27(1) and (5): day number of the last day to register an application made (Art. 26(1))
    on `made` with the authority competent for registering. -/
def registrationDeadline (hol : List Date) (made : Date) (disproportionate : Bool) : Nat :=
  periodEnd hol made (.days (registrationDays disproportionate))

/-- Art. 27(3): an authority receiving applications but not competent to register informs the
    registering authority at the latest within three working days of the making. -/
def informDeadline (hol : List Date) (made : Date) : Nat :=
  Competition.MergerProcedure.addWorkingDays hol made.toDays 3

/-- Art. 27(3) and (5): registration no later than five days from receipt of the information,
    or 15 days from the making in disproportionate situations. -/
def registrationDeadlineVia (hol : List Date) (made informed : Date) (disproportionate : Bool) :
    Nat :=
  if disproportionate then periodEnd hol made (.days 15) else periodEnd hol informed (.days 5)

/-- Art. 28(1), Art. 28(5) and Art. 51(1): the lodging period from registration: five days in the
    border procedure, an appointment within two months in disproportionate situations, otherwise
    21 days. -/
def lodgingPeriod (border disproportionate : Bool) : Period :=
  if border then .days 5 else if disproportionate then .months 2 else .days 21

/-- Art. 28(1), (2), (5) and Art. 51(1): day number of the last day to lodge. `start` is the date
    of registration, or under Art. 28(2) the date on which the applicant identifies himself or
    herself after a Dublin transfer, or under Art. 51(1) the date of arrival after a relocation
    transfer. -/
def lodgingDeadline (hol : List Date) (start : Date) (border disproportionate : Bool) : Nat :=
  periodEnd hol start (lodgingPeriod border disproportionate)

/-! ### Helpers for comparing periods -/

/-- Helper for Arts. 27, 28 and 35: a longer period, by its last day, never ends earlier under
    Reg 1182/71. -/
theorem periodEnd_le_of_lastDay_le (hol : List Date) (e : Date) {p q : Period}
    (h : p.lastDay e ≤ q.lastDay e) (ht : p.twoDaysOrMore = true → q.twoDaysOrMore = true) :
    periodEnd hol e p ≤ periodEnd hol e q := by
  have h1 := nextWorkingDay_mono hol h
  unfold periodEnd
  cases hp : p.twoDaysOrMore <;> cases hq : q.twoDaysOrMore
  · simp only [Bool.false_eq_true, ite_false]; exact h1
  · simp only [Bool.false_eq_true, ite_false, ite_true]; omega
  · simp [hp, hq] at ht
  · simp only [ite_true]; omega

/-- Helper for Arts. 27 and 28: periods in days are monotone in their length. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (hab : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) :=
  periodEnd_le_of_lastDay_le hol e (by simp only [Period.lastDay]; omega)
    (by simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega)

/-- Helper for Art. 35: adding more months never gives an earlier key. -/
theorem addMonths_key_le_of_le (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with h | h
  · subst h; exact Nat.le_refl _
  · have h1 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    simp only [Date.addMonths, Date.key]
    omega

/-- Helper for Art. 35: a period of more months ends no earlier (Reg 1182/71, Art. 3(2)(c)). -/
theorem lastDay_months_le {e : Date} (he : e.Valid) {a b : Nat} (h : a ≤ b) :
    (Period.months a).lastDay e ≤ (Period.months b).lastDay e := by
  simp only [Period.lastDay]
  exact Date.toDays_le_of_key_le (Date.addMonths_valid he a) (Date.addMonths_valid he b)
    (addMonths_key_le_of_le e h)

/-- Helper for Art. 35: monthly time limits are monotone in the number of months. -/
theorem periodEnd_months_le (hol : List Date) {e : Date} (he : e.Valid) {a b : Nat}
    (hab : a ≤ b) : periodEnd hol e (.months a) ≤ periodEnd hol e (.months b) :=
  periodEnd_le_of_lastDay_le hol e (lastDay_months_le he hab)
    (by simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega)

/-- Art. 27(1) and (5): the 15-day registration deadline never ends before the five-day one. -/
theorem registration_disproportionate_later (hol : List Date) (made : Date) :
    registrationDeadline hol made false ≤ registrationDeadline hol made true :=
  periodEnd_days_le hol made (by decide)

/-- Art. 27(1): registration is never due before five days after the making. -/
theorem registration_after_five_days (hol : List Date) (made : Date) (dis : Bool) :
    made.toDays + 5 ≤ registrationDeadline hol made dis := by
  have h := days_le_periodEnd hol made (registrationDays dis)
  have : 5 ≤ registrationDays dis := by unfold registrationDays; split <;> omega
  unfold registrationDeadline; omega

/-- Arts. 28(1) and 51(1): the border lodging deadline (five days) never ends after the regular
    one (21 days). -/
theorem border_lodging_earlier (hol : List Date) (start : Date) :
    lodgingDeadline hol start true false ≤ lodgingDeadline hol start false false :=
  periodEnd_days_le hol start (by decide)

/-! ## Duration of the examination (Art. 35) -/

/-- Art. 35: the kind of examination whose duration is limited. -/
inductive Examination where
  /-- Art. 35(1), first subparagraph: inadmissibility under Art. 38(1)(a) to (d) or 38(2). -/
  | inadmissibility
  /-- Art. 35(1), second subparagraph: inadmissibility under Art. 38(1)(e). -/
  | lateAfterReturn
  /-- Art. 35(3): accelerated examination procedure. -/
  | accelerated
  /-- Art. 35(4): regular examination on the merits. -/
  | merits
  deriving DecidableEq, Repr

/-- Art. 35(2)(a) to (c) and 35(5)(a) to (c): the grounds for extending the time limit. -/
inductive ExtensionGround where
  | disproportionateNumber
  | complexIssues
  | applicantFault
  deriving DecidableEq, Repr

/-- Art. 35(1) to (5): the time limit in months for the examinations measured in months, with the
    extension of Art. 35(2) (two months) or 35(5) (six months) when a ground applies. The
    accelerated procedure (Art. 35(3)) cannot be extended. -/
def monthsLimit (k : Examination) (grounds : List ExtensionGround) : Nat :=
  match k with
  | .inadmissibility => if grounds.isEmpty then 2 else 4
  | .lateAfterReturn => 0
  | .accelerated => 3
  | .merits => if grounds.isEmpty then 6 else 12

/-- Art. 35(7): the absolute limit of 21 months from lodging where the conclusion is postponed. -/
def postponementCapMonths : Nat := 21

/-- Art. 35(7)(a): reviews of the situation in the country of origin at least every four months. -/
def reviewIntervalMonths : Nat := 4

/-- Art. 35(1) to (7): day number of the last day to conclude the examination, counted from
    lodging (Art. 35(6): after a Dublin transfer, from lodging under Art. 28(2)). Art. 38(1)(e)
    cases are decided within ten working days. -/
def decisionDeadline (hol : List Date) (lodged : Date) (k : Examination)
    (grounds : List ExtensionGround) (postponed : Bool) : Nat :=
  match k with
  | .lateAfterReturn => Competition.MergerProcedure.addWorkingDays hol lodged.toDays 10
  | .merits =>
    if postponed then periodEnd hol lodged (.months postponementCapMonths)
    else periodEnd hol lodged (.months (monthsLimit .merits grounds))
  | k => periodEnd hol lodged (.months (monthsLimit k grounds))

/-- Art. 35(3) to (5) and (7): the deadlines are in order: accelerated (three months) before
    merits (six), before extended merits (twelve), before the postponement cap (21). -/
theorem deadlines_ordered (hol : List Date) {lodged : Date} (h : lodged.Valid)
    (g : ExtensionGround) :
    decisionDeadline hol lodged .accelerated [] false ≤ decisionDeadline hol lodged .merits [] false ∧
    decisionDeadline hol lodged .merits [] false ≤ decisionDeadline hol lodged .merits [g] false ∧
    decisionDeadline hol lodged .merits [g] false ≤ decisionDeadline hol lodged .merits [] true := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [decisionDeadline, monthsLimit, List.isEmpty_nil, List.isEmpty_cons, ite_true,
      Bool.false_eq_true, ite_false, postponementCapMonths] <;>
    exact periodEnd_months_le hol h (by decide)

/-- Art. 35(2): the inadmissibility examination, even extended, ends no later than the regular
    merits examination (four months against six). -/
theorem inadmissibility_before_merits (hol : List Date) {lodged : Date} (h : lodged.Valid)
    (gs : List ExtensionGround) :
    decisionDeadline hol lodged .inadmissibility gs false ≤
      decisionDeadline hol lodged .merits [] false := by
  have hm : monthsLimit .inadmissibility gs ≤ monthsLimit .merits [] := by
    simp only [monthsLimit, List.isEmpty_nil, ite_true]; split <;> decide
  simp only [decisionDeadline]
  exact periodEnd_months_le hol h hm

/-! ## Inadmissibility (Art. 38) -/

/-- Art. 38: the inadmissibility grounds. -/
inductive Inadmissibility where
  /-- Art. 38(1)(a): first country of asylum (Art. 58). -/
  | firstCountryOfAsylum
  /-- Art. 38(1)(b): safe third country (Art. 59). -/
  | safeThirdCountry
  /-- Art. 38(1)(c): protection granted by another Member State. -/
  | protectionElsewhere
  /-- Art. 38(1)(d): safe relocation by an international criminal court or tribunal. -/
  | internationalCourt
  /-- Art. 38(1)(e): application made late after a return decision. -/
  | lateAfterReturn
  /-- Art. 38(2): subsequent application without new relevant elements. -/
  | subsequentNoNewElements
  deriving DecidableEq, Repr

/-- Art. 38(1) and (2): only the ground of Art. 38(2) is mandatory; the others require national
    authorisation ("may be authorised under national law"). -/
def Inadmissibility.mandatory : Inadmissibility → Bool
  | .subsequentNoNewElements => true
  | _ => false

/-- Art. 35(1): the examination kind for each inadmissibility ground. -/
def Inadmissibility.examination : Inadmissibility → Examination
  | .lateAfterReturn => .lateAfterReturn
  | _ => .inadmissibility

/-- Art. 38(1)(e): the application was made only after seven working days from receipt of the
    return decision, the applicant had been informed of the consequences, and no new relevant
    element has arisen since. -/
def lateAfterReturn (hol : List Date) (received made : Date) (informed newElements : Bool) :
    Bool :=
  informed && !newElements &&
    decide (Competition.MergerProcedure.addWorkingDays hol received.toDays 7 < made.toDays)

/-- Art. 38(1): rejection as inadmissible is possible on ground `g` when national law
    authorises it (or always for Art. 38(2)). -/
def mayRejectInadmissible (nationalAuthorisation : Bool) (g : Inadmissibility) : Bool :=
  g.mandatory || nationalAuthorisation

/-! ## Accelerated procedure (Art. 42) -/

/-- Art. 42(1)(j) and 42(3)(e): the 20 % recognition-rate threshold, in basis points. -/
def recognitionThresholdBp : Nat := 2000

/-- Art. 42(1)(a) to (j): the circumstances that trigger the accelerated procedure. -/
inductive Ground where
  /-- Art. 42(1)(a): only issues not relevant to qualification. -/
  | irrelevant
  /-- Art. 42(1)(b): clearly unconvincing representations. -/
  | unconvincing
  /-- Art. 42(1)(c) and 42(3)(d): intentionally misled the authorities, or destroyed documents. -/
  | misled
  /-- Art. 42(1)(d): application merely to delay or frustrate removal. -/
  | delay
  /-- Art. 42(1)(e) and 42(3)(a): safe country of origin. -/
  | safeOrigin
  /-- Art. 42(1)(f) and 42(3)(b): danger to national security or public order. -/
  | danger
  /-- Art. 42(1)(g) and 42(3)(c): subsequent application which is not inadmissible. -/
  | subsequent
  /-- Art. 42(1)(h): unlawful entry or stay without applying as soon as possible. -/
  | unlawfulEntry
  /-- Art. 42(1)(i): lawful entry without applying as soon as possible. -/
  | lawfulEntry
  /-- Art. 42(1)(j) and 42(3)(e): recognition rate of 20 % or lower. -/
  | lowRecognition
  deriving DecidableEq, Repr

/-- Art. 42(1): the ten grounds, in the order of the text. -/
def allGrounds : List Ground :=
  [.irrelevant, .unconvincing, .misled, .delay, .safeOrigin, .danger, .subsequent,
   .unlawfulEntry, .lawfulEntry, .lowRecognition]

/-- Art. 42(3)(a) to (e): the only grounds applicable to unaccompanied minors. -/
def Ground.uamAllowed : Ground → Bool
  | .safeOrigin | .danger | .subsequent | .misled | .lowRecognition => true
  | _ => false

/-- Art. 44(1)(b): merits decisions in the border procedure only under Art. 42(1)(a) to (g) and
    (j), and Art. 42(3)(b); not under points (h) and (i). -/
def Ground.borderMerits : Ground → Bool
  | .unlawfulEntry | .lawfulEntry => false
  | _ => true

/-- Art. 45(1): the border procedure is mandatory under Art. 42(1)(c), (f) and (j). -/
def Ground.mandatoryBorder : Ground → Bool
  | .misled | .danger | .lowRecognition => true
  | _ => false

/-- Art. 42(1)(j), first subparagraph: the 20 % rule. The rate is the latest yearly Union-wide
    Eurostat share of decisions granting protection to nationals (or former habitual residents)
    of the country, in basis points; it does not apply where the determining authority finds a
    significant change since publication (or an Asylum Agency guidance note shows one, second
    subparagraph) or a category for which the rate is not representative. -/
def lowRecognition (rateBp : Option Nat) (significantChange nonRepresentative : Bool) : Bool :=
  match rateBp with
  | some r => decide (r ≤ recognitionThresholdBp) && !significantChange && !nonRepresentative
  | none => false

/-- Art. 42(1) and (3): the facts of an applicant relevant to the accelerated procedure (each
    qualitative point is a Boolean finding of the determining authority). -/
structure Applicant where
  /-- Art. 42(3): unaccompanied minor. -/
  unaccompaniedMinor : Bool := false
  /-- Art. 42(1)(a). -/
  irrelevantIssues : Bool := false
  /-- Art. 42(1)(b). -/
  unconvincing : Bool := false
  /-- Art. 42(1)(c), 42(3)(d). -/
  misled : Bool := false
  /-- Art. 42(1)(d). -/
  delayOnly : Bool := false
  /-- Art. 42(1)(e), 42(3)(a): safe country of origin applicable (see `scoApplies`). -/
  safeOrigin : Bool := false
  /-- Art. 42(1)(f), 42(3)(b). -/
  danger : Bool := false
  /-- Art. 42(1)(g), 42(3)(c). -/
  subsequentAdmissible : Bool := false
  /-- Art. 42(1)(h). -/
  unlawfulEntryLate : Bool := false
  /-- Art. 42(1)(i). -/
  lawfulEntryLate : Bool := false
  /-- Art. 42(1)(j): Eurostat recognition rate of the nationality, in basis points. -/
  recognitionRateBp : Option Nat := none
  /-- Art. 42(1)(j): significant change since the Eurostat data. -/
  significantChange : Bool := false
  /-- Art. 42(1)(j): category for which the rate is not representative. -/
  nonRepresentative : Bool := false
  deriving Repr

/-- Art. 42(1): whether the circumstance `g` applies to the applicant. -/
def Applicant.has (a : Applicant) : Ground → Bool
  | .irrelevant => a.irrelevantIssues
  | .unconvincing => a.unconvincing
  | .misled => a.misled
  | .delay => a.delayOnly
  | .safeOrigin => a.safeOrigin
  | .danger => a.danger
  | .subsequent => a.subsequentAdmissible
  | .unlawfulEntry => a.unlawfulEntryLate
  | .lawfulEntry => a.lawfulEntryLate
  | .lowRecognition => lowRecognition a.recognitionRateBp a.significantChange a.nonRepresentative

/-- Art. 42(1) and Art. 39(4): the circumstances of Art. 42(1) that apply. -/
def Applicant.circumstances (a : Applicant) : List Ground := allGrounds.filter a.has

/-- Art. 42(1) and (3): the grounds that trigger the accelerated procedure for this applicant,
    restricted for unaccompanied minors to Art. 42(3). -/
def Applicant.grounds (a : Applicant) : List Ground :=
  if a.unaccompaniedMinor then a.circumstances.filter Ground.uamAllowed else a.circumstances

/-- Art. 42(1) and (3): the examination must be accelerated. -/
def Applicant.accelerated (a : Applicant) : Bool := !a.grounds.isEmpty

/-- Art. 42(2): the procedure followed; the determining authority may continue a too complex case
    under Art. 35(4) and Art. 39. -/
def Applicant.procedure (a : Applicant) (tooComplex : Bool) : Examination :=
  if a.accelerated && !tooComplex then .accelerated else .merits

/-- Art. 39(4): an unfounded application may be declared manifestly unfounded (where national
    law so authorises) if an Art. 42(1) or (3) circumstance applies at the conclusion. -/
def Applicant.mayBeManifestlyUnfounded (a : Applicant) : Bool := !a.circumstances.isEmpty

/-- Art. 42(3): the grounds of an unaccompanied minor are among his or her circumstances. -/
theorem grounds_sub (a : Applicant) {g : Ground} (h : g ∈ a.grounds) : g ∈ a.circumstances := by
  unfold Applicant.grounds at h
  split at h
  · exact (List.mem_filter.mp h).1
  · exact h

/-- Art. 42(3): for an unaccompanied minor, every ground is one of points (a) to (e). -/
theorem uam_grounds_allowed (a : Applicant) (hu : a.unaccompaniedMinor = true) {g : Ground}
    (h : g ∈ a.grounds) : g.uamAllowed = true := by
  unfold Applicant.grounds at h
  simp only [hu, ↓reduceIte] at h
  exact (List.mem_filter.mp h).2

/-- Art. 42(1)(f) and 42(3)(b): danger is a ground for every applicant, minors included. -/
theorem danger_mem (a : Applicant) (h : a.danger = true) : Ground.danger ∈ a.grounds := by
  have hc : Ground.danger ∈ a.circumstances :=
    List.mem_filter.mpr ⟨by decide, by simp [Applicant.has, h]⟩
  unfold Applicant.grounds
  split
  · exact List.mem_filter.mpr ⟨hc, rfl⟩
  · exact hc

/-- Art. 42(1)(j): the 20 % rule is antitone: a lower rate never removes the ground. -/
theorem lowRecognition_antitone {r s : Nat} (hrs : r ≤ s) (c n : Bool)
    (h : lowRecognition (some s) c n = true) : lowRecognition (some r) c n = true := by
  simp only [lowRecognition, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨Nat.le_trans hrs h.1.1, h.1.2⟩, h.2⟩

/-- Art. 42(1)(j): the threshold is inclusive (20.00 % qualifies, 20.01 % does not). -/
theorem lowRecognition_boundary :
    lowRecognition (some 2000) false false = true ∧ lowRecognition (some 2001) false false = false :=
  by decide

/-- Art. 42(3), counterexample: unlawful entry without applying promptly (Art. 42(1)(h))
    accelerates an adult's application but not an unaccompanied minor's. -/
theorem uam_not_accelerated_entry :
    ({ unlawfulEntryLate := true } : Applicant).accelerated = true ∧
    ({ unlawfulEntryLate := true, unaccompaniedMinor := true } : Applicant).accelerated = false :=
  by decide

/-! ## Border procedure (Arts. 43 to 54) -/

/-- Art. 43(1)(a) to (d): the situations in which the border procedure may take place. -/
inductive BorderSituation where
  /-- Art. 43(1)(a): application at a border crossing point or in a transit zone. -/
  | crossingPoint
  /-- Art. 43(1)(b): apprehension for an unauthorised crossing. -/
  | apprehension
  /-- Art. 43(1)(c): disembarkation after search and rescue. -/
  | disembarkation
  /-- Art. 43(1)(d): relocation under Art. 67(11) of Regulation (EU) 2024/1351. -/
  | relocation
  deriving DecidableEq, Repr

/-- Art. 53(2)(a) to (e): the cases in which the border procedure is not applied or ceases. -/
inductive Exception53 where
  /-- Art. 53(2)(a): inadmissibility or acceleration grounds not (or no longer) applicable. -/
  | groundsNotApplicable
  /-- Art. 53(2)(b): special reception needs, including minors, cannot be met. -/
  | specialReceptionNeeds
  /-- Art. 53(2)(c): special procedural guarantees cannot be provided. -/
  | specialProceduralGuarantees
  /-- Art. 53(2)(d): relevant medical reasons, including mental health. -/
  | medical
  /-- Art. 53(2)(e): detention guarantees not met and detention would be necessary. -/
  | detention
  deriving DecidableEq, Repr

/-- Art. 43(1) and Art. 53(2): the border facts of an application. -/
structure BorderFacts where
  /-- Art. 43(1): the screening under Regulation (EU) 2024/1356 has ended, where applicable. -/
  screeningEnded : Bool := true
  /-- Art. 43(1): not yet authorised to enter. -/
  authorisedToEnter : Bool := false
  /-- Art. 43(1): fulfils the entry conditions of Art. 6 of Regulation (EU) 2016/399. -/
  meetsEntryConditions : Bool := false
  /-- Art. 43(1)(a) to (d). -/
  situation : Option BorderSituation := some .crossingPoint
  /-- Art. 53(2). -/
  exceptions : List Exception53 := []
  deriving Repr

/-- Art. 43(1): the conditions of the border procedure. -/
def BorderFacts.eligible (b : BorderFacts) : Bool :=
  b.screeningEnded && !b.authorisedToEnter && !b.meetsEntryConditions && b.situation.isSome

/-- Art. 53(1): unaccompanied minors only in the circumstances of Art. 42(3)(b). -/
def Applicant.borderMinorOk (a : Applicant) : Bool := !a.unaccompaniedMinor || a.danger

/-- Art. 46: the adequate capacity at Union level. -/
def unionCapacity : Nat := 30000

/-- Art. 47(4): irregular crossings of the external border, arrivals after search and rescue and
    refusals of entry at the external border during the previous three years. -/
structure Arrivals where
  /-- Irregular crossings of the external border. -/
  irregularCrossings : Nat
  /-- Arrivals following search and rescue operations. -/
  searchAndRescue : Nat
  /-- Refusals of entry at the external border. -/
  refusals : Nat
  deriving Repr

/-- Art. 47(4): the sum of the three figures. -/
def Arrivals.total (x : Arrivals) : Nat := x.irregularCrossings + x.searchAndRescue + x.refusals

/-- Art. 47(4): the adequate capacity of a Member State, 30 000 times its share of the Union
    total (rounded down; see Assumptions). -/
def nationalCapacity (ms union : Arrivals) : Nat := unionCapacity * ms.total / union.total

/-- Art. 47(1), second subparagraph: 13 June 2027, from which the multiplier is three. -/
def multiplierThreeDate : Date := ⟨2027, 6, 13⟩

/-- Art. 47(1), second subparagraph: 13 June 2028, from which the multiplier is four. -/
def multiplierFourDate : Date := ⟨2028, 6, 13⟩

/-- Art. 47(1), second subparagraph: the annual maximum is two, three or four times the adequate
    capacity from 12 June 2026, 13 June 2027 and 13 June 2028 (none before). -/
def maxMultiplier (d : Date) : Nat :=
  if multiplierFourDate.toDays ≤ d.toDays then 4
  else if multiplierThreeDate.toDays ≤ d.toDays then 3
  else if applicationDate.toDays ≤ d.toDays then 2
  else 0

/-- Art. 47(1), second subparagraph: the maximum number of applications a Member State is
    required to examine in the border procedure per year. -/
def annualMaximum (d : Date) (capacity : Nat) : Nat := maxMultiplier d * capacity

/-- Art. 47(1): the multiplier never decreases over time. -/
theorem maxMultiplier_mono {d e : Date} (h : d ≤ e) : maxMultiplier d ≤ maxMultiplier e := by
  have h' : d.toDays ≤ e.toDays := h
  have h1 : applicationDate.toDays ≤ multiplierThreeDate.toDays := by decide
  have h2 : multiplierThreeDate.toDays ≤ multiplierFourDate.toDays := by decide
  unfold maxMultiplier
  repeat' split
  all_goals omega

/-- Art. 47(5): the date of the `k`-th implementing act: 12 August 2024, then 15 October every
    three years (2027, 2030, ...). -/
def implementingActDate (k : Nat) : Date :=
  if k = 0 then ⟨2024, 8, 12⟩ else ⟨2024 + 3 * k, 10, 15⟩

/-- Art. 47(5), second subparagraph: the capacity of the `k`-th implementing act must be in place
    before 12 June 2026 (first act; the last day is 11 June 2026) or within six months of its
    adoption (later acts). -/
def capacityInPlaceBy (k : Nat) : Date :=
  if k = 0 then ⟨2026, 6, 11⟩ else Date.ofDays ((Period.months 6).lastDay (implementingActDate k))

/-- Arts. 47 to 50: the capacity situation of a Member State. -/
structure CapacityState where
  /-- Art. 48(1): applicants currently in the asylum and return border procedures. -/
  current : Nat
  /-- Art. 50: applications examined in the border procedure this calendar year. -/
  examinedThisYear : Nat
  /-- Art. 47(1), first subparagraph: the adequate capacity in the implementing act. -/
  capacity : Nat
  /-- Art. 47(1), second subparagraph: the annual maximum in the implementing act. -/
  annualMax : Nat
  /-- Art. 50, third paragraph: Commission authorisation by implementing act. -/
  authorised50 : Bool := false
  deriving Repr

/-- Art. 47(3) and Art. 50: relief for Art. 42(1)(c) and (j) once the annual maximum is
    reached. -/
def CapacityState.reliefC (s : CapacityState) : Bool :=
  decide (0 < s.annualMax ∧ s.annualMax ≤ s.examinedThisYear) || s.authorised50

/-- Art. 47(2) and Art. 48(2), (3): relief for Art. 42(1)(j) while the number of applicants is at
    or above the adequate capacity (inflow-outflow), and whenever the relief of Art. 47(3)
    applies. -/
def CapacityState.reliefJ (s : CapacityState) : Bool :=
  decide (0 < s.capacity ∧ s.capacity ≤ s.current) || s.reliefC

/-- Arts. 47(2), 47(3), 48(2) and 50: grounds for which the mandatory border procedure is
    relieved. Art. 42(1)(f) and 42(3)(b) are never relieved (Art. 47(3), second sentence;
    Art. 50, fourth paragraph). -/
def Ground.relieved (s : CapacityState) : Ground → Bool
  | .misled => s.reliefC
  | .lowRecognition => s.reliefJ
  | _ => false

/-- Art. 48(4): the Art. 48 measure applies from the day following the notification until the end
    of the same calendar year. -/
def art48Window (notified d : Date) : Bool :=
  decide (notified < d) && d.year == notified.year

/-- Art. 45(1), with Arts. 47, 48, 50 and 53: the border procedure is mandatory. -/
def borderMandatory (a : Applicant) (b : BorderFacts) (s : CapacityState) : Bool :=
  b.eligible && b.exceptions.isEmpty && a.borderMinorOk &&
    a.grounds.any (fun g => g.mandatoryBorder && !g.relieved s)

/-- Arts. 43(1), 44(1) and 53: the border procedure may be applied (`inadmissible` when an
    Art. 38 ground applies, Art. 44(1)(a)). -/
def borderPermitted (a : Applicant) (b : BorderFacts) (inadmissible : Bool) : Bool :=
  b.eligible && b.exceptions.isEmpty && a.borderMinorOk &&
    (inadmissible || a.grounds.any Ground.borderMerits)

/-- Art. 45(1) within Art. 44(1): whatever is mandatory is permitted. -/
theorem mandatory_permitted (a : Applicant) (b : BorderFacts) (s : CapacityState) (i : Bool)
    (h : borderMandatory a b s = true) : borderPermitted a b i = true := by
  simp only [borderMandatory, borderPermitted, Bool.and_eq_true, Bool.or_eq_true,
    List.any_eq_true] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, g, hg, hm⟩ := h
  refine ⟨⟨⟨h1, h2⟩, h3⟩, Or.inr ⟨g, hg, ?_⟩⟩
  cases g <;> simp_all [Ground.mandatoryBorder, Ground.borderMerits]

/-- Art. 47(3), second sentence, and Art. 50, fourth paragraph: an eligible applicant considered
    a danger (Art. 42(1)(f), 42(3)(b)) goes to the border procedure whatever the capacity, minors
    included, unless an Art. 53(2) exception applies. -/
theorem danger_always_border (a : Applicant) (b : BorderFacts) (s : CapacityState)
    (he : b.eligible = true) (hx : b.exceptions = []) (hd : a.danger = true) :
    borderMandatory a b s = true := by
  have hany : (a.grounds.any fun g => g.mandatoryBorder && !g.relieved s) = true :=
    List.any_eq_true.mpr ⟨.danger, danger_mem a hd, rfl⟩
  simp only [borderMandatory, Applicant.borderMinorOk, he, hx, hd, hany, List.isEmpty_nil,
    Bool.or_true, Bool.and_self]

/-- Art. 53(1): an unaccompanied minor who is not a danger is never in the border procedure. -/
theorem uam_border_only_danger (a : Applicant) (b : BorderFacts) (i : Bool)
    (hu : a.unaccompaniedMinor = true) (hd : a.danger = false) : borderPermitted a b i = false := by
  simp [borderPermitted, Applicant.borderMinorOk, hu, hd]

/-- Art. 53(2): an exception stops the border procedure, whatever the grounds. -/
theorem exception_stops (a : Applicant) (b : BorderFacts) (i : Bool) (x : Exception53)
    (hx : x ∈ b.exceptions) : borderPermitted a b i = false := by
  have : b.exceptions.isEmpty = false := by
    cases h : b.exceptions with
    | nil => rw [h] at hx; cases hx
    | cons _ _ => rfl
  simp [borderPermitted, this]

/-- Art. 51(2): the maximum duration of the border procedure, 12 weeks from registration, or 16
    weeks after a relocation transfer to a Member State applying the border procedure. -/
def borderMaxWeeks (relocated : Bool) : Nat := if relocated then 16 else 12

/-- Art. 51(2): day number of the last day of the border procedure (until the applicant no longer
    has and is not allowed a right to remain), after which entry is authorised. -/
def borderEnd (hol : List Date) (registered : Date) (relocated : Bool) : Nat :=
  periodEnd hol registered (.weeks (borderMaxWeeks relocated))

/-- Art. 51(2): the border procedure always ends 12 weeks or more after registration. -/
theorem borderEnd_ge (hol : List Date) (registered : Date) (relocated : Bool) :
    registered.toDays + 84 ≤ borderEnd hol registered relocated := by
  have h := lastDay_le_periodEnd hol registered (.weeks (borderMaxWeeks relocated))
  have : 12 ≤ borderMaxWeeks relocated := by unfold borderMaxWeeks; split <;> omega
  simp only [Period.lastDay] at h
  unfold borderEnd; omega

/-- Art. 54(3): Member States notify the locations of the border procedure by 11 April 2026. -/
def locationsNotificationDate : Date := ⟨2026, 4, 11⟩

/-- Art. 54(3): changes of location are notified within two months. -/
def locationChangeDeadline (hol : List Date) (changed : Date) : Nat :=
  periodEnd hol changed (.months 2)

/-! ## Safe country concepts (Arts. 57 to 64) -/

/-- Art. 57: the facts on protection in a third country. -/
structure ProtectionFacts where
  /-- Art. 57(1): ratified and respects the Geneva Convention. -/
  geneva : Bool := false
  /-- Art. 57(1), second sentence: geographical limitation excluding the person. -/
  geographicalLimitation : Bool := false
  /-- Art. 57(2)(a): allowed to remain. -/
  allowedToRemain : Bool := false
  /-- Art. 57(2)(b): sufficient means of subsistence. -/
  subsistence : Bool := false
  /-- Art. 57(2)(c): healthcare and essential treatment. -/
  healthcare : Bool := false
  /-- Art. 57(2)(d): education. -/
  education : Bool := false
  /-- Art. 57(2)(e): protection until a durable solution. -/
  untilDurableSolution : Bool := false
  deriving Repr

/-- Art. 57(1) and (2): effective protection, by the Geneva Convention (without a limiting
    geographical reservation), or by the minimum criteria (a) to (e). -/
def ProtectionFacts.effective (p : ProtectionFacts) : Bool :=
  (p.geneva && !p.geographicalLimitation) ||
    (p.allowedToRemain && p.subsistence && p.healthcare && p.education && p.untilDurableSolution)

/-- Art. 58(1) to (3): the facts on a first country of asylum. -/
structure FirstAsylumFacts where
  /-- Art. 58(1)(a): effective protection enjoyed before travelling, still available. -/
  protectionStillAvailable : Bool
  /-- Art. 58(1)(b): no threat to life and liberty on Convention grounds. -/
  noPersecutionThreat : Bool
  /-- Art. 58(1)(c): no real risk of serious harm. -/
  noSeriousHarm : Bool
  /-- Art. 58(1)(d): protection against refoulement. -/
  nonRefoulement : Bool
  /-- Art. 58(2): the applicant provided elements why the concept does not apply. -/
  rebutted : Bool := false
  /-- Art. 58(3). -/
  unaccompaniedMinor : Bool := false
  /-- Art. 58(3): not contrary to the best interests of the child. -/
  bestInterests : Bool := false
  /-- Art. 58(3): prior assurance of taking in charge and immediate effective protection. -/
  assurance : Bool := false
  deriving Repr

/-- Art. 58(1) to (3): the third country is a first country of asylum for the applicant. -/
def FirstAsylumFacts.applies (f : FirstAsylumFacts) : Bool :=
  f.protectionStillAvailable && f.noPersecutionThreat && f.noSeriousHarm && f.nonRefoulement &&
    !f.rebutted && (!f.unaccompaniedMinor || (f.bestInterests && f.assurance))

/-- Art. 59(1) and (4) to (7): the facts on a safe third country. -/
structure SafeThirdFacts where
  /-- Art. 59(1)(a). -/
  noPersecutionThreat : Bool
  /-- Art. 59(1)(b). -/
  noSeriousHarm : Bool
  /-- Art. 59(1)(c). -/
  nonRefoulement : Bool
  /-- Art. 59(1)(d): effective protection can be requested and received. -/
  protectionPossible : Bool
  /-- Art. 59(4)(a): designated at Union or national level (Arts. 60 and 64). -/
  designated : Bool := false
  /-- Art. 59(7): Art. 218 TFEU agreement protecting admitted migrants. -/
  unionAgreement218 : Bool := false
  /-- Art. 59(5)(a): the applicant provided elements why the concept does not apply. -/
  rebutted : Bool := false
  /-- Art. 59(5)(b)(i): connection making it reasonable to go there. -/
  connection : Bool := false
  /-- Art. 59(5)(b)(ii): transit on the way to the Union. -/
  transit : Bool := false
  /-- Art. 59(5)(b)(iii): agreement or arrangement requiring examination of the merits there. -/
  agreement : Bool := false
  /-- Art. 59(6). -/
  unaccompaniedMinor : Bool := false
  /-- Art. 59(6): not contrary to the best interests of the child. -/
  bestInterests : Bool := false
  /-- Art. 59(6): prior assurance of taking in charge and immediate access to protection. -/
  assurance : Bool := false
  deriving Repr

/-- Art. 59(1), (4) and (7): the country may be treated as safe for the applicant, by
    designation, by the conditions of Art. 59(1) for this applicant, or by presumption under an
    Art. 218 TFEU agreement. -/
def SafeThirdFacts.countrySafe (f : SafeThirdFacts) : Bool :=
  f.designated || f.unionAgreement218 ||
    (f.noPersecutionThreat && f.noSeriousHarm && f.nonRefoulement && f.protectionPossible)

/-- Art. 59(5)(b) and 59(6), last sentence (Regulation 2026/463): connection, transit or
    agreement; the agreement link is not available for unaccompanied minors. -/
def SafeThirdFacts.link (f : SafeThirdFacts) : Bool :=
  f.connection || f.transit || (f.agreement && !f.unaccompaniedMinor)

/-- Art. 59(4) to (7): the safe third country concept applies to the applicant. -/
def SafeThirdFacts.applies (f : SafeThirdFacts) : Bool :=
  f.countrySafe && !f.rebutted && f.link &&
    (!f.unaccompaniedMinor || (f.bestInterests && f.assurance))

/-- Art. 59(6), last sentence: an agreement alone never links an unaccompanied minor. -/
theorem uam_agreement_insufficient (f : SafeThirdFacts) (hu : f.unaccompaniedMinor = true)
    (hc : f.connection = false) (ht : f.transit = false) : f.applies = false := by
  simp [SafeThirdFacts.applies, SafeThirdFacts.link, hu, hc, ht]

/-- Art. 62(1a) and Annex II: third countries, with the seven listed by name. -/
inductive Country where
  | bangladesh
  | colombia
  | egypt
  | india
  | kosovo
  | morocco
  | tunisia
  /-- Any other third country. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 62(1a) and Annex II (Regulation 2026/464): the Union list of safe countries of
    origin. Kosovo is listed without prejudice to positions on status (Annex II, footnote). -/
def annexII : List Country := [.bangladesh, .colombia, .egypt, .india, .kosovo, .morocco, .tunisia]

/-- Art. 62(1b): the situation of a candidate State for accession. -/
structure CandidateStatus where
  /-- Art. 62(1b): granted the status of candidate State. -/
  candidate : Bool := false
  /-- Art. 62(1b)(a): indiscriminate violence in armed conflict. -/
  armedConflict : Bool := false
  /-- Art. 62(1b)(b): restrictive measures under Title IV of Part Five TFEU on fundamental
      rights. -/
  restrictiveMeasures : Bool := false
  /-- Art. 62(1b)(c): Eurostat recognition rate in basis points. -/
  recognitionRateBp : Nat := 0
  deriving Repr

/-- Art. 62(1b): a candidate State is designated unless point (a), (b) or (c) applies; point (c)
    excludes a rate "higher than 20 %". -/
def CandidateStatus.designated (c : CandidateStatus) : Bool :=
  c.candidate && !c.armedConflict && !c.restrictiveMeasures &&
    decide (c.recognitionRateBp ≤ recognitionThresholdBp)

/-- Arts. 62(1a), 62(1b) and 63: designated at Union level and not suspended. -/
def unionSafeOrigin (c : Country) (cand : CandidateStatus) (suspended : Bool) : Bool :=
  (annexII.contains c || cand.designated) && !suspended

/-- Art. 61(5) (and Art. 64(1) for national designations): the safe country of origin concept
    applies to the applicant: the country is designated, the applicant is a national (or a
    stateless former habitual resident), not in an excepted category (point (b)), and has not
    rebutted it individually (point (c)). -/
def scoApplies (designated nationalOrFormerResident inExceptedCategory rebutted : Bool) : Bool :=
  designated && nationalOrFormerResident && !inExceptedCategory && !rebutted

/-- Art. 62(1b)(c) and Art. 42(1)(j): for a candidate State with no armed conflict and no
    restrictive measures, Union designation and the 20 % rule coincide, at 20 % exactly too. -/
theorem candidate_threshold_consistent (r : Nat) :
    ({ candidate := true, recognitionRateBp := r } : CandidateStatus).designated =
      lowRecognition (some r) false false := by
  simp [CandidateStatus.designated, lowRecognition]

/-- Art. 63(1): a suspension lasts six months. -/
def suspensionMonths : Nat := 6

/-- Art. 63(3) and (4): the proposal must come within three months of the delegated act. -/
def proposalMonths : Nat := 3

/-- Art. 63(5): the suspension ceases 15 months after the proposal if it is not adopted. -/
def proposalCapMonths : Nat := 15

/-- Art. 63(1), (3) to (5): day number of the last day of a suspension adopted on `adopted`:
    without a proposal within three months it ceases then; otherwise six months, extended by six
    months at most twice (an extension renewed once), and never beyond 15 months after the
    proposal. -/
def suspensionEnd (adopted : Date) (proposal : Option Date) (extensions : Nat) : Nat :=
  let threeMonths := (Period.months proposalMonths).lastDay adopted
  match proposal with
  | none => threeMonths
  | some p =>
    if threeMonths < p.toDays then threeMonths
    else min ((Period.months (suspensionMonths + 6 * min extensions 2)).lastDay adopted)
      ((Period.months proposalCapMonths).lastDay p)

/-- Art. 63(1) and (4): a suspension never lasts more than 18 months from its adoption. -/
theorem suspension_le_eighteen_months {adopted : Date} (h : adopted.Valid)
    (proposal : Option Date) (n : Nat) :
    suspensionEnd adopted proposal n ≤ (Period.months 18).lastDay adopted := by
  unfold suspensionEnd
  have h3 := lastDay_months_le h (show proposalMonths ≤ 18 by decide)
  have h18 := lastDay_months_le h
    (show suspensionMonths + 6 * min n 2 ≤ 18 by unfold suspensionMonths; omega)
  cases proposal with
  | none => exact h3
  | some p =>
    simp only
    split
    · exact h3
    · exact Nat.le_trans (Nat.min_le_left _ _) h18

/-- Art. 64(2): no national designation while the Union designation is suspended; Art. 64(3),
    fourth subparagraph: after a removal under Art. 63(3)(b), only if the Commission does not
    object. -/
def nationalDesignationAllowed (unionSuspended removedUnder63_3b commissionObjects : Bool) :
    Bool :=
  !unionSuspended && !(removedUnder63_3b && commissionObjects)

/-- Art. 64(3), fifth subparagraph: a Commission objection is timely if issued within two years
    of the removal and within three months of the Member State's notification. -/
def objectionTimely (removed notified objection : Date) : Bool :=
  decide (notified ≤ objection) &&
    decide (objection.toDays ≤ (Period.months 24).lastDay removed) &&
    decide (objection.toDays ≤ (Period.months 3).lastDay notified)

/-- Art. 64(4): national lists are notified to the Commission and the Agency by 12 June 2026. -/
def nationalListNotificationDate : Date := ⟨2026, 6, 12⟩

/-! ## Remedies and right to remain (Arts. 10, 67 and 68) -/

/-- Art. 10(1), (3) and (4): the right to remain during the administrative procedure, lost on
    surrender under a European arrest warrant (Art. 10(3)) or where national law uses an
    exception of Art. 10(4)(a) to (c) (`nationalException`). -/
def rightToRemainAdministrative (europeanArrestWarrant nationalException : Bool) : Bool :=
  !europeanArrestWarrant && !nationalException

/-- Art. 67(1)(a) to (d): the decisions open to an effective remedy (a separate return decision
    under Art. 67(1)(e) follows the same limits, third subparagraph). -/
inductive Decision where
  /-- Art. 67(1)(a). -/
  | inadmissible
  /-- Art. 67(1)(b). -/
  | unfounded
  /-- Art. 67(1)(b) and Art. 39(4). -/
  | manifestlyUnfounded
  /-- Art. 67(1)(c). -/
  | implicitlyWithdrawn
  /-- Art. 67(1)(d). -/
  | withdrawal
  deriving DecidableEq, Repr

/-- Art. 67(7) and Art. 68(3): the circumstances of the decision. -/
structure DecisionContext where
  /-- Art. 67(7)(a): an Art. 42(1) or (3) circumstance applies at the time of the decision. -/
  art42Circumstance : Bool := false
  /-- Art. 68(3)(a)(i): subject to the accelerated procedure. -/
  accelerated : Bool := false
  /-- Art. 68(3)(a)(ii) and (b): subject to the border procedure. -/
  border : Bool := false
  /-- Art. 68(3)(a)(ii) and (b). -/
  unaccompaniedMinor : Bool := false
  /-- Art. 68(3)(d): subsequent application. -/
  subsequent : Bool := false
  /-- Art. 68(3)(e): withdrawal under Art. 14(1)(b), (d) or (e) or Art. 19(1)(b) of
      Regulation (EU) 2024/1347. -/
  listedWithdrawalGround : Bool := false
  deriving Repr

/-- Art. 67(7)(a) and (b): the two ranges of national appeal time limits. -/
inductive AppealRange where
  /-- Art. 67(7)(a): between five and ten days. -/
  | short
  /-- Art. 67(7)(b): between two weeks and one month. -/
  | standard
  deriving DecidableEq, Repr

/-- Art. 67(7): the applicable range (see Assumptions for the reading of point (a)). -/
def appealRange (d : Decision) (c : DecisionContext) : AppealRange :=
  match d with
  | .inadmissible | .implicitlyWithdrawn | .unfounded | .manifestlyUnfounded =>
    if c.art42Circumstance then .short else .standard
  | .withdrawal => .standard

/-- Art. 67(7) and (8): a national time limit `p`, running from notification on `notified`, lies
    within the range: from five to ten days, or from two weeks to one month. -/
def validAppealLimit (r : AppealRange) (notified : Date) (p : Period) : Bool :=
  let (lo, hi) : Period × Period := match r with
    | .short => (.days 5, .days 10)
    | .standard => (.weeks 2, .months 1)
  decide (lo.lastDay notified ≤ p.lastDay notified ∧ p.lastDay notified ≤ hi.lastDay notified)

/-- Art. 67(7)(b) and (8): day number of the last day to appeal under a national limit `p`. -/
def appealDeadline (hol : List Date) (notified : Date) (p : Period) : Nat :=
  periodEnd hol notified p

/-- Art. 68(3)(a) to (e): no automatic right to remain pending the appeal. -/
def noAutomaticRemain (d : Decision) (c : DecisionContext) : Bool :=
  match d with
  | .unfounded | .manifestlyUnfounded =>
    c.accelerated || (c.border && !c.unaccompaniedMinor) || c.subsequent
  | .inadmissible => !(c.unaccompaniedMinor && c.border)
  | .implicitlyWithdrawn => true
  | .withdrawal => c.listedWithdrawalGround

/-- Art. 68(2) to (4): the applicant may remain pending the first-instance remedy, either
    automatically or because a court or tribunal allowed it (on request or ex officio). -/
def mayRemainPendingAppeal (d : Decision) (c : DecisionContext) (courtAllows : Bool) : Bool :=
  !noAutomaticRemain d c || courtAllows

/-- Art. 68(5)(a): the time limit to request to remain is at least five days from notification. -/
def validRequestLimit (notified : Date) (p : Period) : Bool :=
  decide ((Period.days 5).lastDay notified ≤ p.lastDay notified)

/-- Art. 68(7): on a further appeal there is no right to remain unless a court or tribunal allows
    it where non-refoulement is invoked. -/
def mayRemainFurtherAppeal (courtAllows : Bool) : Bool := courtAllows

/-- Art. 68(3)(b) (as amended by Regulation 2026/463): an inadmissibility decision removes the
    automatic right to remain, except for an unaccompanied minor in the border procedure. -/
theorem inadmissible_remain (c : DecisionContext) :
    noAutomaticRemain .inadmissible c = !(c.unaccompaniedMinor && c.border) := rfl

/-- Art. 68(2) and (3): an unfounded decision in the regular procedure keeps the right to
    remain. -/
theorem regular_unfounded_remains :
    mayRemainPendingAppeal .unfounded {} false = true := by decide

/-- Art. 67(7): without Art. 42 circumstances, every decision has the standard range. -/
theorem standard_without_art42 (d : Decision) (c : DecisionContext)
    (h : c.art42Circumstance = false) : appealRange d c = .standard := by
  cases d <;> simp [appealRange, h]

end EuLaw.Migration.AsylumProcedure
