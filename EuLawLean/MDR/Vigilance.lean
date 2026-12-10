import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/745 (MDR): vigilance, Arts. 87 and 88

Source: consolidated version 02017R0745-20261109 (9 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0745-20261109>). Arts. 87 and 88 have not
been amended since 2017 (Art. 88(1) carries corrigendum C2 only).

* Art. 87(1): manufacturers of devices made available on the Union market, other than
  investigational devices, report (a) any serious incident, except expected side-effects which
  are clearly documented in the product information, quantified in the technical documentation
  and subject to trend reporting under Art. 88; (b) any field safety corrective action (FSCA),
  including one undertaken in a third country for a device also legally on the Union market, if
  its reason is not limited to the device made available in the third country.
* Art. 87(3): a serious incident is reported immediately after the manufacturer has established
  the causal relationship with its device, or that it is reasonably possible, and not later than
  15 days after it becomes aware of the incident.
* Art. 87(4): a serious public health threat: immediately, and not later than 2 days after
  awareness.
* Art. 87(5): death or an unanticipated serious deterioration in a person's state of health:
  immediately after the manufacturer has established or suspects a causal relationship, but not
  later than 10 days after awareness.
* Art. 87(6): an incomplete initial report may be followed by a complete report.
* Art. 87(7): if uncertain whether the incident is reportable, the manufacturer reports anyway,
  within the same timeframe.
* Art. 87(8): except in urgent cases, an FSCA is reported, without undue delay, in advance of
  being undertaken.
* Art. 87(9): periodic summary reports may replace individual reports for similar serious
  incidents with the same device or device type, where the root cause has been identified, an
  FSCA implemented, or the incidents are common and well documented, if the coordinating
  competent authority (Art. 89(9)) has agreed format, content and frequency with the
  manufacturer.
* Art. 88(1): trend reporting of any statistically significant increase in the frequency or
  severity of non-serious incidents or expected undesirable side-effects that could have a
  significant impact on the benefit-risk analysis and have led or may lead to unacceptable
  risks. The MDR sets no deadline for it.

## Counting the days

The MDR does not say whether the days are calendar days. MDCG 2023-3 Rev.2, Questions and
Answers on vigilance terms and concepts (January 2025), question 14
(<https://health.ec.europa.eu/document/download/af1433fd-ed64-4c53-abc7-612a7f16f976_en?filename=mdcg_2023-3_en.pdf>),
says that they are calendar days including weekends and public holidays, that the awareness
date is day 0 and the period starts the day after (Reg. 1182/71 Art. 3(1)), that it ends at the
end of the 15th, 2nd or 10th day, and that "if this (last) day is a public holiday, Saturday or
Sunday the deadline is moved to the following working day automatically" (Reg. 1182/71
Art. 3(4)); its footnote also quotes the two-working-day rule of Art. 3(5). The model follows
the guidance: the deadline is `EuLaw.Time.Reg1182_71.periodEnd` with a period of 15, 10 or 2
days, with the holidays of the Member State concerned as a parameter. With Art. 3(5) a 2-day
period always contains two working days, so a threat known on a Friday must be reported by the
Tuesday.

Caveat: the guidance's own worked example (question 14) gives 16 July 2022 as the last day for
a 15-day report from 1 July 2022; 16 July 2022 was a Saturday, so its stated rule would give
Monday 18 July 2022, which is what this model computes (see `PostMarketTests.lean`). Reporting
"immediately" is the primary obligation; the day count is only the outer limit (`onTime`
checks the outer limit only).

Awareness (question 15 of the guidance): the date the manufacturer, or anyone in its
organisation, first receives information on the incident; if it first concluded that the
incident was not reportable and later receives information making it reportable, the period
runs from that later date. Both are an input (`awareness`).

## Eudamed (Regulation (EU) 2024/1860)

The reports are to be submitted through the vigilance module of Eudamed (Arts. 87(1) and 92).
Under Art. 123(3)(d), as replaced by Regulation 2024/1860, the obligations relating to that
module apply 6 months after the notice that it is functional, and until then the Directive
provisions on vigilance information continue to apply: in practice the reports go to the
national competent authorities with the MIR form. Commission Decision (EU) 2025/2371 did not
cover the vigilance module and no notice had been found on 10 December 2026. The deadlines
apply in both cases; only the channel changes, so the channel is not modelled here.

## Pending proposal, not modelled

COM(2025) 1023 (targeted revision, not adopted on 10 December 2026) would replace Art. 87(3):
30 days instead of 15 for serious incidents other than public health threats, deaths and
serious deteriorations (Arts. 87(4) and (5) unchanged); reports "without undue delay"; and a new
Art. 87a on actively exploited vulnerabilities and severe incidents (Cyber Resilience Act,
Regulation (EU) 2024/2847), reported to the CSIRTs and ENISA within 30 days. If adopted, the
change is `generalDays := 30`, and every theorem below still holds (the order 2 ≤ 10 ≤ 30).

## Assumptions

* Whether an event is a serious incident (Art. 2(65)), a serious public health threat
  (Art. 2(66)), a death or an unanticipated serious deterioration, is an input.
* The strictest applicable period applies: the paragraphs 4 and 5 apply "notwithstanding"
  paragraph 3, and MDCG 2023-3 question 14 concludes "it is the earliest date of reporting which
  should be considered".
* An FSCA reported on the day it starts counts as reported in advance (the model has dates, not
  hours). In urgent cases there is no date-based limit ("without undue delay" is not decidable).

Not modelled: the competent authority to report to (Art. 92(8)), Art. 89 (analysis, field
safety notices), reports by healthcare professionals and patients (Art. 87(10) and (11)),
legacy devices (Art. 120(3d) applies Arts. 87 to 92 to them).
-/

namespace EuLaw.MDR.Vigilance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Periods -/

/-- Art. 87(3). -/
def generalDays : Nat := 15
/-- Art. 87(5). -/
def deathDays : Nat := 10
/-- Art. 87(4). -/
def threatDays : Nat := 2

/-! ## Serious incidents -/

/-- A potentially reportable incident. -/
structure Incident where
  /-- Day 0: the awareness date (MDCG 2023-3, questions 14 and 15). -/
  awareness : Date
  /-- Art. 2(65): a serious incident, as assessed by the manufacturer. -/
  serious : Bool := true
  /-- Art. 87(7): the manufacturer is uncertain whether the incident is reportable. -/
  uncertain : Bool := false
  /-- Art. 87(1)(a): an expected side-effect clearly documented in the product information,
      quantified in the technical documentation and subject to trend reporting. -/
  documentedSideEffect : Bool := false
  /-- Art. 87(4) and Art. 2(66). -/
  publicHealthThreat : Bool := false
  /-- Art. 87(5): death or an unanticipated serious deterioration in a person's state of
      health. -/
  deathOrDeterioration : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 87(1)(a) and 87(7). -/
def mustReport (i : Incident) : Bool := (i.serious || i.uncertain) && !i.documentedSideEffect

/-- The periods that apply to the incident (paragraph 3 always, 4 and 5 when their facts hold). -/
def applicablePeriods (i : Incident) : List Nat :=
  [generalDays] ++ (if i.deathOrDeterioration then [deathDays] else [])
    ++ (if i.publicHealthThreat then [threatDays] else [])

/-- The strictest applicable period, in days. -/
def deadlineDays (i : Incident) : Nat :=
  if i.publicHealthThreat then threatDays
  else if i.deathOrDeterioration then deathDays
  else generalDays

/-- Day number of the last day for reporting (Reg. 1182/71 Art. 3, as MDCG 2023-3). -/
def deadline (hol : List Date) (i : Incident) : Nat :=
  periodEnd hol i.awareness (.days (deadlineDays i))

def deadlineDate (hol : List Date) (i : Incident) : Date := Date.ofDays (deadline hol i)

/-- A report (initial, possibly incomplete, or complete). -/
structure Report where
  date : Date
  /-- Art. 87(6): an initial report may be incomplete. -/
  complete : Bool := true
  deriving DecidableEq, Repr

/-- The outer limit is met if some report, complete or not, is made by the deadline. -/
def onTime (hol : List Date) (i : Incident) (reports : List Report) : Bool :=
  reports.any fun r => decide (r.date.toDays ≤ deadline hol i)

/-! ## Periodic summary reports (Art. 87(9)) -/

structure SummaryConditions where
  /-- Similar serious incidents with the same device or device type. -/
  similar : Bool
  rootCauseIdentified : Bool := false
  fscaImplemented : Bool := false
  commonAndWellDocumented : Bool := false
  /-- Format, content and frequency agreed with the coordinating competent authority (or the
      single competent authority). -/
  agreed : Bool
  deriving DecidableEq, Repr

def periodicSummaryAllowed (s : SummaryConditions) : Bool :=
  s.similar && (s.rootCauseIdentified || s.fscaImplemented || s.commonAndWellDocumented) && s.agreed

/-! ## Field safety corrective actions (Arts. 87(1)(b) and 87(8)) -/

structure FSCA where
  /-- The day the action is undertaken. -/
  start : Date
  /-- Undertaken for a device made available on the Union market. -/
  unionMarket : Bool := true
  /-- Undertaken in a third country for a device also legally on the Union market. -/
  thirdCountry : Bool := false
  /-- The reason is limited to the device made available in the third country. -/
  reasonLimitedToThirdCountry : Bool := false
  /-- Art. 87(8): urgency requiring immediate action. -/
  urgent : Bool := false
  deriving DecidableEq, Repr

def FSCA.reportable (f : FSCA) : Bool :=
  f.unionMarket || (f.thirdCountry && !f.reasonLimitedToThirdCountry)

/-- Art. 87(8): the last day for the report, if there is a date-based limit. -/
def FSCA.deadline (f : FSCA) : Option Date := if f.urgent then none else some f.start

/-! ## Trend reporting (Art. 88) -/

structure TrendFacts where
  statisticallySignificantIncrease : Bool
  /-- Incidents that are not serious, or expected undesirable side-effects. -/
  nonSeriousOrExpected : Bool
  significantImpactOnBenefitRisk : Bool
  /-- Have led or may lead to unacceptable risks. -/
  unacceptableRisk : Bool
  deriving DecidableEq, Repr

def trendReportRequired (t : TrendFacts) : Bool :=
  t.statisticallySignificantIncrease && t.nonSeriousOrExpected && t.significantImpactOnBenefitRisk
    && t.unacceptableRisk

/-! ## Theorems -/

/-- A longer period in days never ends earlier (Reg. 1182/71 Arts. 3(4) and 3(5) included). -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (h : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  by_cases ha : 2 ≤ a
  · have hb : 2 ≤ b := by omega
    simp only [ha, hb, decide_true, ite_true]
    omega
  · by_cases hb : 2 ≤ b
    · simp only [hb, decide_true, ite_true, show decide (a ≥ 2) = false by simp; omega]
      simp only [Bool.false_eq_true, ite_false]
      omega
    · simp only [show decide (a ≥ 2) = false by simp; omega,
        show decide (b ≥ 2) = false by simp; omega, Bool.false_eq_true, ite_false]
      exact h1

/-- The periods are ordered: 2 ≤ 10 ≤ 15. -/
theorem periods_ordered : threatDays ≤ deathDays ∧ deathDays ≤ generalDays := by decide

/-- The deadline is one of the three periods. -/
theorem deadlineDays_mem (i : Incident) : deadlineDays i ∈ applicablePeriods i := by
  unfold deadlineDays applicablePeriods
  by_cases ht : i.publicHealthThreat <;> by_cases hd : i.deathOrDeterioration <;> simp [ht, hd]

/-- The strictest applicable deadline applies: it is no longer than any applicable period. -/
theorem deadlineDays_le (i : Incident) {n : Nat} (h : n ∈ applicablePeriods i) :
    deadlineDays i ≤ n := by
  unfold deadlineDays
  unfold applicablePeriods at h
  by_cases ht : i.publicHealthThreat <;> by_cases hd : i.deathOrDeterioration <;>
    simp [ht, hd, generalDays, deathDays, threatDays] at h ⊢ <;> omega

/-- The same in days of the calendar: the deadline is never later than the end of any
    applicable period. -/
theorem deadline_le (hol : List Date) (i : Incident) {n : Nat} (h : n ∈ applicablePeriods i) :
    deadline hol i ≤ periodEnd hol i.awareness (.days n) :=
  periodEnd_days_le hol i.awareness (deadlineDays_le i h)

/-- For the same awareness date: threat ≤ death ≤ other serious incident. -/
theorem deadlines_ordered (hol : List Date) (e : Date) :
    periodEnd hol e (.days threatDays) ≤ periodEnd hol e (.days deathDays) ∧
    periodEnd hol e (.days deathDays) ≤ periodEnd hol e (.days generalDays) :=
  ⟨periodEnd_days_le hol e (by decide), periodEnd_days_le hol e (by decide)⟩

/-- A later awareness never gives an earlier deadline. -/
theorem deadline_mono (hol : List Date) (i j : Incident) (h : i.awareness ≤ j.awareness)
    (ht : i.publicHealthThreat = j.publicHealthThreat)
    (hd : i.deathOrDeterioration = j.deathOrDeterioration) : deadline hol i ≤ deadline hol j := by
  have : deadlineDays i = deadlineDays j := by simp [deadlineDays, ht, hd]
  unfold deadline; rw [this]
  exact periodEnd_days_mono h hol _

/-- More severe facts never give a later deadline. -/
theorem severity_never_later (hol : List Date) (i : Incident) :
    deadline hol { i with deathOrDeterioration := true } ≤ deadline hol i ∧
    deadline hol { i with publicHealthThreat := true } ≤ deadline hol i := by
  constructor <;> apply periodEnd_days_le <;> unfold deadlineDays <;>
    by_cases ht : i.publicHealthThreat <;> by_cases hd : i.deathOrDeterioration <;>
    simp [ht, hd, generalDays, deathDays, threatDays]

/-- The deadline is never earlier than the number of days after awareness, and never falls on
    a Saturday or Sunday. -/
theorem deadline_bounds (hol : List Date) (i : Incident) :
    i.awareness.toDays + deadlineDays i ≤ deadline hol i ∧ isWeekend (deadline hol i) = false :=
  ⟨days_le_periodEnd hol _ _, periodEnd_not_weekend hol _ _⟩

/-- The deadline is at most 15 days after awareness, plus the Reg. 1182/71 extension. -/
theorem deadlineDays_le_15 (i : Incident) : deadlineDays i ≤ 15 :=
  deadlineDays_le i (by simp [applicablePeriods, generalDays])

/-- Art. 87(6): an incomplete initial report on time is enough for the outer limit. -/
theorem incomplete_initial_ok (hol : List Date) (i : Incident) (r : Report) (rest : List Report)
    (hr : r.date.toDays ≤ deadline hol i) : onTime hol i (r :: rest) = true := by
  simp [onTime, hr]

/-- Art. 87(7): an uncertain incident is reported (unless a documented side-effect). -/
theorem uncertain_reported (i : Incident) (hu : i.uncertain = true)
    (hs : i.documentedSideEffect = false) : mustReport i = true := by
  simp [mustReport, hu, hs]

/-- Art. 87(8): a non-urgent FSCA is reported at the latest on the day it starts. -/
theorem fsca_in_advance (f : FSCA) (h : f.urgent = false) : f.deadline = some f.start := by
  simp [FSCA.deadline, h]

/-- An FSCA in a third country whose reason is limited to that country is not reportable. -/
theorem fsca_thirdCountry_limited (f : FSCA) (hu : f.unionMarket = false)
    (hl : f.reasonLimitedToThirdCountry = true) : f.reportable = false := by
  simp [FSCA.reportable, hu, hl]

/-- Art. 87(9): no periodic summary without the authority's agreement. -/
theorem summary_needs_agreement (s : SummaryConditions) (h : s.agreed = false) :
    periodicSummaryAllowed s = false := by
  simp [periodicSummaryAllowed, h]

end EuLaw.MDR.Vigilance
