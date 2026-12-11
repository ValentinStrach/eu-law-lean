import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.SchengenBorders

/-!
# Directive (EU) 2021/1883: the EU Blue Card (highly qualified employment)

Directive (EU) 2021/1883 of the European Parliament and of the Council of 20 October 2021 on
the conditions of entry and residence of third-country nationals for the purpose of highly
qualified employment, and repealing Council Directive 2009/50/EC, OJ L 382, 28.10.2021, p. 1,
ELI <http://data.europa.eu/eli/dir/2021/1883/oj>, CELEX 32021L1883.

## Version used

The original text (32021L1883). The only consolidated version on EUR-Lex (02021L1883-20211028)
is the original: the Directive has not been amended. No pending proposal is modelled.

## Checked figures and rules

* Art. 3(2)(a) to (h): eight excluded groups.
* Art. 5(1)(a): work contract or binding job offer of at least six months. Art. 5(3): salary
  threshold between 1.0 and 1.6 times the average gross annual salary. Art. 5(4) and (5):
  lower threshold of at least 80 % of the standard one and never below 1.0 times the average,
  for shortage occupations (ISCO major groups 1 and 2) and recent graduates (qualification no
  more than three years before the application; kept on renewal while the three years or 24
  months from the first card have not elapsed).
* Art. 7: mandatory (Art. 7(1)(a) to (d)) and optional (Art. 7(2)(a) to (e)) grounds for
  rejection.
* Art. 8: mandatory and optional withdrawal or non-renewal; Art. 8(4): tolerance of up to 12
  months for illness, disability or parental leave; Art. 8(5): unemployment of more than three
  months (card held under two years) or six months (two years or more); Art. 8(6): job search
  of at least three months, six months after two years of employment.
* Art. 9(2): standard validity of at least 24 months; a shorter contract gives at least the
  contract plus three months, never above the standard; capped by the travel document.
* Art. 11: decision within 90 days, 30 days for recognised employers (Art. 13); suspension
  while documents are awaited; renewal deadline of at most 90 days before expiry; stay during
  renewal.
* Art. 15(2) and (3): during the first 12 months, a change of employer may be suspended for
  at most 30 days; afterwards only a communication may be required.
* Art. 17(2), (4), (6), (7): family members: no minimum residence or one-year permit, decision
  within 90 days, no time limit for labour market access, at most two years of residence in
  the Member State for an autonomous permit.
* Art. 18(2) to (4): EU long-term residence: cumulation of residence in several Member States
  (five years under Art. 4(1) of Directive 2003/109) with two years in the Member State of the
  application; absences shorter than 12 consecutive months and at most 18 months in total;
  absence from the Union of up to 24 consecutive months.
* Art. 20: business stays of up to 90 days in any 180-day period, reusing the window rule of
  Art. 6(1) of the Schengen Borders Code (`SchengenBorders`).
* Art. 21: long-term mobility after 12 months in the first Member State (six months from the
  second move, Art. 21(11)); application within one month of entry; work may start at the
  latest 30 days after the complete application; decision within 30 days, extendable by 30.
* Art. 22(3) and (5): family members in the second Member State: application within one
  month; decision within 30 days, extendable by 30.
* Arts. 25 to 32: statistics from 18 November 2025, reports from 18 November 2026,
  transposition by 18 November 2023, repeal of Directive 2009/50 from 19 November 2023, entry
  into force on the twentieth day after publication (17 November 2021).

## Assumptions

* Amounts are in cents; the factors 1.0, 1.6 and 80 % are checked by cross-multiplication.
  Durations of contracts, cards and residence are in whole months.
* Periods in days are computed with Regulation 1182/71 (`periodEnd`); "within 1 month" after an
  entry (Arts. 21(3), 22(3)) is computed as a period of one month.
* Art. 8(5): "exceeding 3 months" is read as strictly more than three months; the holding
  period is counted in months at the time of the decision.
* Art. 5(5): the recent-graduate threshold applies on renewal if either of the two periods of
  the second subparagraph has not elapsed (the text says "or").
* Art. 18(2)(a): the number of years required by Art. 4(1) of Directive 2003/109 is five.
* Qualitative conditions (documents, threats, employer defaults, ethical recruitment) are
  Boolean inputs.

Not modelled: definitions (Art. 2), Annex I occupations, the remarks of Art. 9(4) to
(6) except their one-month reply period, fees (Art. 12), the content of equal treatment (Art.
16), Art. 19 permit format, information and contact points (Arts. 24, 28).
-/

namespace EuLaw.Migration.BlueCard

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Migration.SchengenBorders (Stay presence RespectsRule compliant compliant_iff
  cnt_presence_le respects_iff_allWindows)

/-! ## Dates (Arts. 25 to 32) -/

/-- Art. 32: publication in OJ L 382 of 28 October 2021. -/
def published : Date := ⟨2021, 10, 28⟩

/-- Art. 32: entry into force on the twentieth day following publication (17 November 2021). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 31(1): transposition by 18 November 2023. -/
def transpositionDeadline : Date := ⟨2023, 11, 18⟩

/-- Art. 30: Directive 2009/50/EC is repealed with effect from 19 November 2023. -/
def repealDate : Date := ⟨2023, 11, 19⟩

/-- Art. 30: whether this Directive, rather than Directive 2009/50, governs on date `d`. -/
def applies (d : Date) : Bool := decide (repealDate ≤ d)

/-- Art. 25(1): first statistics by 18 November 2025, then annually. -/
def statisticsDue (n : Nat) : Date := ⟨2025 + n, 11, 18⟩

/-- Art. 27: Commission report by 18 November 2026, then every four years. -/
def reportDue (n : Nat) : Date := ⟨2026 + 4 * n, 11, 18⟩

/-- Art. 26(2): Annex I report by 18 November 2026, then every two years. -/
def annexReportDue (n : Nat) : Date := ⟨2026 + 2 * n, 11, 18⟩

/-! ## Scope (Art. 3) -/

/-- Art. 3(2)(a) to (h): the third-country nationals to whom the Directive does not apply. -/
inductive Exclusion where
  /-- Art. 3(2)(a): applicants for international protection, temporary protection. -/
  | internationalProtectionPending
  /-- Art. 3(2)(b): national protection, sought or granted. -/
  | nationalProtection
  /-- Art. 3(2)(c): researchers under Directive 2016/801. -/
  | researcher
  /-- Art. 3(2)(d): EU long-term residents moving for an economic activity. -/
  | longTermResidentMoving
  /-- Art. 3(2)(e): trade and investment commitments (except intra-corporate transferees). -/
  | tradeCommitment
  /-- Art. 3(2)(f): expulsion suspended. -/
  | expulsionSuspended
  /-- Art. 3(2)(g): posted workers under Directive 96/71. -/
  | posted
  /-- Art. 3(2)(h): free movement rights equivalent to those of Union citizens. -/
  | equivalentFreeMovement
  deriving DecidableEq, Repr

/-! ## Salary thresholds (Art. 5(3) to (5)) -/

/-- The salary choices of a Member State (Arts. 5(3) to (5), 8, 11 and 15). -/
structure NationalLaw where
  /-- Art. 5(3): average gross annual salary in the Member State, in cents. -/
  averageCents : Nat
  /-- Art. 5(3): the standard salary threshold, in cents. -/
  thresholdCents : Nat
  /-- Art. 5(4) and (5): the lower threshold, if the Member State uses one, in cents. -/
  lowerThresholdCents : Option Nat := none
  /-- Art. 5(1)(a): minimum contract length required, in months. -/
  minContractMonths : Nat := 6
  /-- Art. 9(2): the standard validity of the card, in months. -/
  standardValidityMonths : Nat := 24
  /-- Art. 11(4): renewal application required at the latest this many days before expiry. -/
  renewalDaysBefore : Option Nat := none
  /-- Art. 8(5), second subparagraph: longer unemployment periods allowed, in months. -/
  extraUnemploymentMonths : Nat := 0
  /-- Art. 7(2)(a): the Member State checks the labour market situation. -/
  labourMarketTest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(3): the threshold is between 1.0 and 1.6 times the average gross annual salary. -/
def NationalLaw.thresholdOk (l : NationalLaw) : Bool :=
  decide (l.averageCents ≤ l.thresholdCents) && decide (10 * l.thresholdCents ≤ 16 * l.averageCents)

/-- Art. 5(4) and (5): a lower threshold is at least 80 % of the standard one and at least
    1.0 times the average gross annual salary. -/
def NationalLaw.lowerOk (l : NationalLaw) : Bool :=
  l.lowerThresholdCents.all fun t =>
    decide (4 * l.thresholdCents ≤ 5 * t) && decide (l.averageCents ≤ t)

/-- The national choices stay within the margins of Arts. 5, 9(2) and 11(4). -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  l.thresholdOk && l.lowerOk && decide (l.minContractMonths ≤ 6) &&
  decide (24 ≤ l.standardValidityMonths) && l.renewalDaysBefore.all (· ≤ 90)

/-- Art. 5(3): the threshold that a Member State may set ranges from 1.0 to 1.6 times the
    average; at the ceiling, it is accepted. -/
theorem ceiling_ok (avg : Nat) :
    ({ averageCents := 10 * avg, thresholdCents := 16 * avg } : NationalLaw).thresholdOk =
      true := by
  simp only [NationalLaw.thresholdOk, Bool.and_eq_true, decide_eq_true_eq]; omega

/-- Art. 5(3): a threshold of 1.7 times the average breaches the ceiling. -/
theorem above_ceiling (avg : Nat) (h : 0 < avg) :
    ({ averageCents := 10 * avg, thresholdCents := 17 * avg } : NationalLaw).thresholdOk =
      false := by
  simp only [NationalLaw.thresholdOk, Bool.and_eq_false_iff, decide_eq_false_iff_not]; omega

/-- Art. 5(4) and (5): why the lower threshold applies. -/
inductive LowerBasis where
  /-- Art. 5(4): shortage occupation in ISCO major groups 1 or 2. -/
  | shortage
  /-- Art. 5(5): higher education qualification no more than three years old. -/
  | recentGraduate
  deriving DecidableEq, Repr

/-- Art. 5(5), second subparagraph: on renewal, the recent-graduate threshold still applies if
    the three years since the qualification or the 24 months since the first card have not
    elapsed. -/
def recentGraduateRenewalOk (monthsSinceQualification monthsSinceFirstCard : Nat) : Bool :=
  decide (monthsSinceQualification < 36) || decide (monthsSinceFirstCard < 24)

/-- Arts. 5(3) to (5): the threshold applicable to an applicant (`lower` if a lower basis
    applies and the Member State uses a lower threshold). -/
def NationalLaw.applicable (l : NationalLaw) (lower : Option LowerBasis) : Nat :=
  match lower, l.lowerThresholdCents with
  | some _, some t => t
  | _, _ => l.thresholdCents

/-- Arts. 5(3) to (5): in a compliant Member State, the applicable threshold is never below the
    average gross annual salary. -/
theorem applicable_ge_average (l : NationalLaw) (h : l.compliant = true) (b : Option LowerBasis) :
    l.averageCents ≤ l.applicable b := by
  simp only [NationalLaw.compliant, Bool.and_eq_true] at h
  have ht := h.1.1.1.1
  have hlo := h.1.1.1.2
  simp only [NationalLaw.thresholdOk, Bool.and_eq_true, decide_eq_true_eq] at ht
  unfold NationalLaw.applicable
  split
  · rename_i t hl
    simp only [NationalLaw.lowerOk, hl, Option.all_some, Bool.and_eq_true,
      decide_eq_true_eq] at hlo
    exact hlo.2
  · exact ht.1

/-- Art. 5(3): a salary of 1.6 times the average meets the standard threshold in every compliant
    Member State. -/
theorem salary_16_always_enough (l : NationalLaw) (h : l.compliant = true) :
    10 * l.thresholdCents ≤ 16 * l.averageCents := by
  simp only [NationalLaw.compliant, Bool.and_eq_true] at h
  have ht := h.1.1.1.1
  simp only [NationalLaw.thresholdOk, Bool.and_eq_true, decide_eq_true_eq] at ht
  exact ht.2

/-! ## Admission and rejection (Arts. 5 and 7) -/

/-- An applicant for an EU Blue Card. -/
structure Applicant where
  /-- Art. 3(2): exclusions that apply. -/
  exclusions : List Exclusion := []
  /-- Art. 5(1)(a): length of the work contract or binding job offer, in months. -/
  contractMonths : Nat
  /-- Art. 5(1)(b) and (c): higher professional qualifications, or the regulated profession
      conditions. -/
  qualifications : Bool := true
  /-- Art. 5(1)(d): valid travel document (and visa where required). -/
  travelDocument : Bool := true
  /-- Art. 5(1)(e): sickness insurance. -/
  sicknessInsurance : Bool := true
  /-- Art. 5(2): conditions of collective agreements and practice met. -/
  collectiveTermsMet : Bool := true
  /-- Art. 5(3): gross annual salary, in cents. -/
  salaryCents : Nat
  /-- Art. 5(4) and (5): a basis for the lower threshold. -/
  lowerBasis : Option LowerBasis := none
  deriving Repr

/-- Art. 3(2): the applicant is within the scope of the Directive. -/
def inScope (a : Applicant) : Bool := a.exclusions.isEmpty

/-- Art. 5: all criteria for admission are met. -/
def criteriaMet (l : NationalLaw) (a : Applicant) : Bool :=
  decide (l.minContractMonths ≤ a.contractMonths) && a.qualifications && a.travelDocument &&
  a.sicknessInsurance && a.collectiveTermsMet && decide (l.applicable a.lowerBasis ≤ a.salaryCents)

/-- Art. 5(1)(a): a contract of six months is always long enough in a compliant Member State. -/
theorem six_months_enough (l : NationalLaw) (h : l.compliant = true) : l.minContractMonths ≤ 6 := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 5(3): a salary below the average never qualifies in a compliant Member State. -/
theorem below_average_fails (l : NationalLaw) (h : l.compliant = true) (a : Applicant)
    (hs : a.salaryCents < l.averageCents) : criteriaMet l a = false := by
  have := applicable_ge_average l h a.lowerBasis
  have hd : decide (l.applicable a.lowerBasis ≤ a.salaryCents) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [criteriaMet, hd]

/-- Art. 7: the facts relevant to rejection and withdrawal beyond Art. 5. -/
structure Facts where
  /-- Art. 7(1)(b) and Art. 8(1)(a): fraud. -/
  fraud : Bool := false
  /-- Art. 7(1)(c): threat to public policy, public security or public health. -/
  threat : Bool := false
  /-- Art. 7(1)(d): employer established mainly to facilitate entry. -/
  shellEmployer : Bool := false
  /-- Art. 7(2)(a): the vacancy can be filled from the national or Union workforce. -/
  vacancyFillable : Bool := false
  /-- Art. 7(2)(b): employer's legal obligations not met. -/
  employerDefault : Bool := false
  /-- Art. 7(2)(c): employer insolvent or without economic activity. -/
  insolvent : Bool := false
  /-- Art. 7(2)(d): employer sanctioned under Directive 2009/52 or for illegal employment. -/
  employerSanctioned : Bool := false
  /-- Art. 7(2)(e): ethical recruitment in a profession short of workers in the country of
      origin. -/
  ethicalRecruitment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1): the application must be rejected. -/
def mustReject (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  !criteriaMet l a || f.fraud || f.threat || f.shellEmployer

/-- Art. 7(2): the application may be rejected (the labour market test only where the Member
    State carries it out). -/
def mayReject (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  mustReject l a f || (l.labourMarketTest && f.vacancyFillable) || f.employerDefault ||
  f.insolvent || f.employerSanctioned || f.ethicalRecruitment

/-- Art. 9(1): an applicant in scope who meets Art. 5 and no Art. 7(1) ground is issued a card
    unless an optional ground is used. -/
def entitled (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  inScope a && !mayReject l a f

/-- Art. 7: every mandatory ground is an optional one too. -/
theorem must_imp_may (l : NationalLaw) (a : Applicant) (f : Facts) (h : mustReject l a f = true) :
    mayReject l a f = true := by
  simp [mayReject, h]

/-- Art. 7(2)(a): without a labour market test, a fillable vacancy is no ground for rejection. -/
theorem no_test_no_rejection (l : NationalLaw) (a : Applicant) (f : Facts)
    (hl : l.labourMarketTest = false) :
    mayReject l a { f with vacancyFillable := true } = mayReject l a f := by
  simp [mayReject, mustReject, hl]

/-! ## Validity (Art. 9(2)) -/

/-- Art. 9(2): the minimum validity of a card, in months, for a contract of `contract` months
    and a travel document valid for `travelDoc` months. -/
def minValidity (l : NationalLaw) (contract travelDoc : Nat) : Nat :=
  min travelDoc (if contract < l.standardValidityMonths then
    min (contract + 3) l.standardValidityMonths else l.standardValidityMonths)

/-- Art. 9(2): a validity of `v` months is allowed. -/
def validityOk (l : NationalLaw) (contract travelDoc v : Nat) : Bool :=
  decide (minValidity l contract travelDoc ≤ v) &&
  (decide (l.standardValidityMonths ≤ contract) || decide (v ≤ l.standardValidityMonths))

/-- Art. 9(2): with a long travel document and a contract at least as long as the standard
    period, the card lasts at least 24 months in a compliant Member State. -/
theorem long_contract_24 (l : NationalLaw) (h : l.compliant = true) (c t : Nat)
    (hc : l.standardValidityMonths ≤ c) (ht : l.standardValidityMonths ≤ t) :
    24 ≤ minValidity l c t := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  have h24 := h.1.2
  unfold minValidity
  have : ¬ c < l.standardValidityMonths := by omega
  simp only [this, ↓reduceIte]; omega

/-! ## Withdrawal, non-renewal and unemployment (Art. 8) -/

/-- Art. 8(5): months of unemployment tolerated: three if the card was held for less than two
    years, six otherwise, plus any longer national period. -/
def unemploymentAllowed (l : NationalLaw) (monthsHeld : Nat) : Nat :=
  (if monthsHeld < 24 then 3 else 6) + l.extraUnemploymentMonths

/-- Art. 8(5): unemployment leads to withdrawal only beyond the tolerated period. -/
def unemploymentBreach (l : NationalLaw) (monthsHeld monthsUnemployed : Nat) : Bool :=
  decide (unemploymentAllowed l monthsHeld < monthsUnemployed)

/-- Art. 8(5): the tolerated period never shrinks as the card is held longer. -/
theorem unemployment_mono (l : NationalLaw) {a b : Nat} (h : a ≤ b) :
    unemploymentAllowed l a ≤ unemploymentAllowed l b := by
  unfold unemploymentAllowed; split <;> split <;> omega

/-- Art. 8(5): three months of unemployment never lead to withdrawal. -/
theorem three_months_safe (l : NationalLaw) (m : Nat) : unemploymentBreach l m 3 = false := by
  unfold unemploymentBreach unemploymentAllowed
  apply decide_eq_false
  split <;> omega

/-- Art. 8(6): minimum period to seek new employment, in months: three, or six after two years
    of employment. -/
def jobSearchMonths (monthsEmployed : Nat) : Nat := if monthsEmployed < 24 then 3 else 6

/-- Art. 8(4): illness, disability or parental leave may be tolerated for at most 12 months. -/
def temporaryToleranceOk (months : Nat) : Bool := decide (months ≤ 12)

/-- Art. 8: the situation of a card holder. -/
structure Holder where
  /-- Art. 8(1)(a): fraud. -/
  fraud : Bool := false
  /-- Art. 8(1)(b) and (d): still employed in highly qualified employment at the threshold. -/
  employedAtThreshold : Bool := true
  /-- Art. 8(1)(c): qualifications still held. -/
  qualifications : Bool := true
  /-- Months the card has been held. -/
  monthsHeld : Nat
  /-- Art. 8(5): cumulated months of unemployment. -/
  monthsUnemployed : Nat := 0
  /-- Art. 8(4): the shortfall is due to illness, disability or parental leave, for this many
      months (`none` otherwise). -/
  protectedLeave : Option Nat := none
  deriving Repr

/-- Art. 8(1), with the derogations of Art. 8(4) and (5): withdrawal or non-renewal is
    mandatory. `tolerate` is the Member State's choice under Art. 8(4). -/
def mustWithdraw (l : NationalLaw) (h : Holder) (tolerate : Bool := false) : Bool :=
  h.fraud || !h.qualifications ||
  (!h.employedAtThreshold &&
    !(tolerate && h.protectedLeave.any temporaryToleranceOk) &&
    (h.monthsUnemployed == 0 || unemploymentBreach l h.monthsHeld h.monthsUnemployed))

/-- Art. 8(5): a holder of three years unemployed for five months keeps the card. -/
theorem five_months_after_two_years (l : NationalLaw) :
    mustWithdraw l { employedAtThreshold := false, monthsHeld := 36, monthsUnemployed := 5 } =
      false := by
  simp [mustWithdraw, unemploymentBreach, unemploymentAllowed]; omega

/-! ## Procedure (Arts. 11 and 13) -/

/-- Art. 11(1): the decision period: 90 days, or 30 days for a recognised employer. -/
def decisionPeriodDays (recognised : Bool) : Nat := if recognised then 30 else 90

/-- Art. 11(1) and (2): last day for the decision, extended by any suspension. -/
def decisionDeadline (hol : List Date) (complete : Date) (recognised : Bool)
    (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol complete (.days (decisionPeriodDays recognised + suspendedDays))

/-- Art. 11(1): the decision deadline is at least the decision period after the complete
    application. -/
theorem decision_after_period (hol : List Date) (d : Date) (r : Bool) (s : Nat) :
    d.toDays + decisionPeriodDays r ≤ decisionDeadline hol d r s := by
  unfold decisionDeadline
  have := days_le_periodEnd hol d (decisionPeriodDays r + s)
  omega

/-- Art. 11(4): a renewal application lodged on `applied` for a card expiring on `expiry`. -/
def renewalTimely (l : NationalLaw) (applied expiry : Date) : Bool :=
  decide (applied < expiry) &&
  l.renewalDaysBefore.all (fun n => decide (applied.toDays + n ≤ expiry.toDays))

/-- Art. 11(5): the holder stays as a card holder while a timely renewal is pending. -/
def mayStayDuringRenewal (timely decided : Bool) : Bool := timely && !decided

/-- Arts. 9(5) and 23(5): the Member State named in a protection remark replies within one
    month. -/
def remarkReplyDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-! ## Labour market access (Art. 15) -/

/-- Art. 15(2) and (3): days for which the right to change employer may be suspended, given the
    months of legal employment as a card holder. -/
def maxSuspensionDays (monthsEmployed : Nat) : Nat := if monthsEmployed < 12 then 30 else 0

/-- Art. 15(3): after the first 12 months, a change of employer is never suspended. -/
theorem no_suspension_after_12 (m : Nat) (h : 12 ≤ m) : maxSuspensionDays m = 0 := by
  unfold maxSuspensionDays; split <;> omega

/-! ## Family members (Art. 17) -/

/-- Art. 17(4): last day for the decision on family members joining later, 90 days after the
    complete application (with Art. 11(2) applied accordingly). -/
def familyDecisionDeadline (hol : List Date) (complete : Date) (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol complete (.days (90 + suspendedDays))

/-- Art. 17(2): no minimum period of residence of the sponsor is allowed. -/
def familyMinResidenceMonths : Nat := 0

/-- Art. 17(6): no waiting period for family members' access to the labour market. -/
def familyLabourWaitMonths : Nat := 0

/-- Art. 17(7): residence required in the Member State for an autonomous permit: at most two
    years immediately before the application. -/
def autonomousPermitMaxLocalMonths : Nat := 24

/-! ## EU long-term residence (Art. 18) -/

/-- Art. 18(2): a card holder who has used mobility may cumulate residence in several Member
    States: five years in the Union and two years as a card holder in the Member State of the
    application. -/
def ltrDurationMet (monthsInUnion monthsInStateAsHolder : Nat) : Bool :=
  decide (60 ≤ monthsInUnion) && decide (24 ≤ monthsInStateAsHolder)

/-- Art. 18(3): absences shorter than 12 consecutive months and at most 18 months in total do
    not interrupt residence in the Union. Both arguments are lengths in whole months. -/
def absencesOk (longestMonths totalMonths : Nat) : Bool :=
  decide (longestMonths < 12) && decide (totalMonths ≤ 18)

/-- Art. 18(4): absence from the Union tolerated for a former card holder with EU long-term
    resident status, in consecutive months. -/
def ltrAbsenceMonths : Nat := 24

/-- Art. 18(2): two years in the Member State alone are not enough without five years in the
    Union. -/
theorem two_years_alone_not_enough : ltrDurationMet 24 24 = false := by decide

/-! ## Short-term mobility (Art. 20) -/

/-- Art. 20: business stays in second Member States respect "90 days in any 180-day period",
    the window rule of Art. 6(1) of the Schengen Borders Code. -/
def businessStaysOk (h : List Stay) : Bool := compliant h

/-- Art. 20: the computable check is the 90/180 rule on each day of stay. -/
theorem businessStaysOk_iff (h : List Stay) :
    businessStaysOk h = true ↔ RespectsRule (presence h) :=
  compliant_iff h

/-- Art. 20: stays totalling at most 90 days always respect the rule. -/
theorem business_of_total_le (h : List Stay) (ht : (h.map Stay.length).sum ≤ 90) :
    businessStaysOk h = true :=
  (businessStaysOk_iff h).2 ((respects_iff_allWindows _).2 fun s =>
    Nat.le_trans (cnt_presence_le s h 180) ht)

/-! ## Long-term mobility (Arts. 21 to 23) -/

/-- Art. 21(1) and (11): months of legal residence as a card holder required before moving: 12,
    or six from the second move. -/
def residenceBeforeMove (secondMove : Bool) : Nat := if secondMove then 6 else 12

/-- Art. 21(1) and (11): the holder may move. -/
def mayMove (secondMove : Bool) (monthsResident : Nat) : Bool :=
  decide (residenceBeforeMove secondMove ≤ monthsResident)

/-- Art. 21(3): last day to apply in the second Member State, one month after entry. -/
def mobilityApplicationDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.months 1)

/-- Art. 21(3), second subparagraph: latest day on which work may start, 30 days after the
    complete application. -/
def workStartLatest (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 30)

/-- Art. 21(9): last day for the second Member State's decision, 30 days after the complete
    application, or 60 days where extended for complexity. -/
def mobilityDecisionDeadline (hol : List Date) (complete : Date) (extended : Bool) : Nat :=
  periodEnd hol complete (.days (if extended then 60 else 30))

/-- Art. 21(9): the extension never brings the deadline forward. -/
theorem extension_later (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ mobilityDecisionDeadline hol d false ∧
    d.toDays + 60 ≤ mobilityDecisionDeadline hol d true := by
  constructor
  · exact days_le_periodEnd hol d 30
  · exact days_le_periodEnd hol d 60

/-- Art. 21(6): mandatory grounds for rejecting long-term mobility. -/
def mobilityMustReject (documents fraud collectiveTermsMet threat : Bool) : Bool :=
  !documents || fraud || !collectiveTermsMet || threat

/-- Art. 21(8): a labour market test in the second Member State only if it tests as first
    Member State. -/
def mobilityLabourTestAllowed (l : NationalLaw) : Bool := l.labourMarketTest

/-- Art. 22(3): last day for family members to apply in the second Member State, one month
    after entry. -/
def familyMobilityApplicationDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.months 1)

/-- Art. 22(5): last day for family members' permits when they join later, 30 days after the
    complete application, or 60 days where extended. -/
def familyMobilityDecisionDeadline (hol : List Date) (complete : Date) (extended : Bool) : Nat :=
  periodEnd hol complete (.days (if extended then 60 else 30))

/-- Art. 23(1): the first Member State may not withdraw the card on the grounds of Art. 8(1)(a)
    or 8(2)(a) while the second Member State's decision is pending. -/
def firstStateMayWithdraw (mobilityPending : Bool) : Bool := !mobilityPending

/-- Art. 23(2): on request of the second Member State, the first Member State readmits the
    holder and the family, even if the card expired or was withdrawn meanwhile. -/
def mustReadmit (requested : Bool) (_cardValid : Bool) : Bool := requested

end EuLaw.Migration.BlueCard
