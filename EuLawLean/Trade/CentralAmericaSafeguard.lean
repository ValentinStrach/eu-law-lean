import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) No 20/2013: the Central America safeguard clause and banana stabilisation mechanism

Regulation (EU) No 20/2013 of the European Parliament and of the Council of 15 January 2013
implementing the bilateral safeguard clause and the stabilisation mechanism for bananas of the
Agreement establishing an Association between the European Union and its Member States, on the
one hand, and Central America on the other, OJ L 17, 19.1.2013, p. 13,
ELI: http://data.europa.eu/eli/reg/2013/20/oj.

Version used: consolidated text 02013R0020-20170101. The consolidation incorporates
Regulation (EU) 2017/540 (OJ L 88, 31.3.2017, p. 1), which replaced Art. 15(1), (2) and (7) and
inserted Art. 15(2a) for the banana stabilisation mechanism; everything marked M1 below is the
wording of that amending act. The consolidated text was checked against CELLAR.

## Checked figures and rules

* Art. 1: definitions, points (a) to (i); the six Central American countries of point (i); the
  transitional period of point (h) (ten years, or the tariff elimination period plus three years
  where that period is ten years or more); a threat of serious injury must rest on verifiable
  facts, not merely on allegation, conjecture or remote possibility.
* Art. 2: the safeguard conditions of Art. 2(1) (increased imports in absolute terms or relative
  to Union production, as a result of the duty reduction or elimination, causing or threatening
  serious injury); the two forms of measure of Art. 2(2), the duty increase capped at the lesser
  of the MFN applied rate at the time of the measure and the MFN applied rate the day before the
  Agreement's entry into force; Art. 2(3): no measure within the preferential duty-free tariff
  quotas.
* Art. 3: monitoring of banana import statistics, extension to other sectors on a duly justified
  request, the annual monitoring report to the European Parliament and the Council, and monitoring
  of the social and environmental standards of Title VIII of Part IV of the Agreement.
* Art. 4: initiation on request of a Member State, of the Union industry (or an association
  acting for it), or on the Commission's own initiative with sufficient prima facie evidence;
  initiation within one month of the request; surge of imports concentrated in one or several
  Member States or outermost regions; the content of the notice.
* Art. 5: the investigation starts on publication of the initiation decision; it is concluded
  within six months, extendable by three months in exceptional circumstances (nine months at
  most); the factors of Art. 5(5).
* Art. 6: prior surveillance measures on the two grounds of Art. 6(1), adopted under the advisory
  procedure, valid until the end of the second six-month period following the first six months
  (twelve months in total).
* Art. 7: provisional measures in critical circumstances, a decision within five working days of
  a Member State's request, a maximum of 200 calendar days, automatic refund of duties if the
  conditions turn out not to be met, and application to products put into free circulation after
  the entry into force of the measures.
* Art. 8: termination of the investigation without measures where the Art. 2(1) conditions are
  not met, under the examination procedure, with a public report.
* Art. 9: definitive measures after referral to the Association Committee, where no
  recommendation or satisfactory solution within 30 days of the referral.
* Art. 10: duration of at most two years, extendable by up to two years, total duration
  (including any provisional measure) of at most four years, no application beyond the
  transitional period without the Central American country's consent, and the half-period bar on
  reapplication.
* Art. 11: safeguard measures for serious deterioration in the economic situation of one or
  several outermost regions (Art. 349 TFEU).
* Art. 12: confidentiality of information received.
* Art. 13: annual report to the European Parliament and the Council, the Parliament's one-month
  window to invite the Commission, publication within three months of submission.
* Art. 14: the committee of Art. 4(1) of Council Regulation (EC) No 260/2009, a committee within
  the meaning of Regulation (EU) No 182/2011; advisory procedure (Art. 4 of that Regulation) for
  prior surveillance and provisional measures, examination procedure (Art. 5) for termination
  and definitive measures, urgency procedure (Art. 8 with Art. 4) for imperative provisional
  measures and banana duty suspensions.
* Art. 15 (M1): the stabilisation mechanism for fresh bananas (heading 0803 90 10, category 'ST')
  until 31 December 2019; the Annex trigger import volumes per Central American country and year;
  the export certificate; suspension of the preferential duty for at most three months and not
  beyond the end of the calendar year once the trigger is met; the 80 % alert of Art. 15(2a); the
  lesser of the base rate or the MFN rate on suspension; consultations; no simultaneous Chapter I
  and Chapter II measures; measures only until 31 December 2019.
* Art. 16: implementing rules under Art. 247a of Council Regulation (EEC) No 2913/92.
* Art. 17: entry into force on the third day following publication (22 January 2013); application
  from the date of application of the Agreement under its Art. 353, specified by a notice in the
  Official Journal; binding in its entirety and directly applicable in all Member States.

## Assumptions

* Duty rates and percentages are in basis points; volumes in tonnes; amounts of time in calendar
  days, months or years as stated in the article.
* Qualitative findings (serious injury, prima facie evidence, critical circumstances, necessity)
  are Boolean inputs; the model checks the structure of the rules, not the weighing of evidence.
* Time limits for acts of the Commission are periods under Regulation 1182/71 and end on a
  working day; the 200-day provisional cap, the three-month suspension cap and the twelve-month
  surveillance validity are durations counted in calendar days or months from the event.
* The Annex trigger volumes grow linearly: each calendar year from 2011 adds one twentieth (5 %)
  of the base volume of the row "until 31 December 2010"; the formula reproduces every cell of
  the Annex table (checked in the tests).
-/

namespace EuLaw.Trade.CentralAmericaSafeguard

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Institutions.Comitology

/-! ## Calendar helpers -/

private theorem daysInMonth_ge_28 (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    28 ≤ daysInMonth y m := by
  unfold daysInMonth; repeat' split
  all_goals omega

private theorem daysInMonth_12 (y : Nat) : daysInMonth y 12 = 31 := by
  simp [daysInMonth]

private theorem addMonths_one_ge_28 {d : Date} (hd : d.Valid) :
    d.toDays + 28 ≤ (d.addMonths 1).toDays := by
  obtain ⟨y1, m1, m2, d1, d2⟩ := hd
  have c1 := daysInMonth_ge_28 d.year d.month m1 m2
  simp only [Date.addMonths, Date.toDays]
  by_cases h : d.month < 12
  · have e1 : (d.year * 12 + (d.month - 1) + 1) / 12 = d.year := by omega
    have e2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 = d.month + 1 := by omega
    rw [e1, e2]
    have e3 : daysBeforeMonth d.year (d.month + 1) =
        daysBeforeMonth d.year d.month + daysInMonth d.year d.month := rfl
    rw [e3]
    have c2 := daysInMonth_ge_28 d.year (d.month + 1) (by omega) (by omega)
    omega
  · have h12 : d.month = 12 := by omega
    rw [h12]
    have e1 : (d.year * 12 + (12 - 1) + 1) / 12 = d.year + 1 := by omega
    have e2 : (d.year * 12 + (12 - 1) + 1) % 12 + 1 = 1 := by omega
    rw [e1, e2]
    have e3 : daysBeforeMonth d.year 12 + daysInMonth d.year 12 = daysInYear d.year :=
      daysBeforeMonth_twelve d.year
    have e4 : daysBeforeYear (d.year + 1) = daysBeforeYear d.year + daysInYear d.year :=
      daysBeforeYear_succ d.year y1
    have e5 : daysBeforeMonth (d.year + 1) 1 = 0 := by simp [daysBeforeMonth, daysInMonth]
    have e6 : daysInMonth (d.year + 1) 1 = 31 := by simp [daysInMonth]
    have e7 : 365 ≤ daysInYear d.year := by unfold daysInYear; split <;> omega
    have e8 := daysInMonth_le d.year 12
    have ac : daysInMonth d.year d.month = daysInMonth d.year 12 := by rw [h12]
    rw [e4, e5, e6]
    omega

private theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays := by
  rcases Nat.eq_or_lt_of_le h with heq | hlt
  · subst heq; exact Nat.le_refl _
  · have keymono : (d.addMonths m).key ≤ (d.addMonths n).key := by
      obtain ⟨_, _, _, d1, _⟩ := hd
      have b1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
      have p2 := daysInMonth_pos ((d.year * 12 + (d.month - 1) + n) / 12)
        ((d.year * 12 + (d.month - 1) + n) % 12 + 1) (by omega) (by omega)
      have step : (d.year * 12 + (d.month - 1) + m) / 12 * 10000 +
            ((d.year * 12 + (d.month - 1) + m) % 12 + 1) * 100 + 100 ≤
          (d.year * 12 + (d.month - 1) + n) / 12 * 10000 +
            ((d.year * 12 + (d.month - 1) + n) % 12 + 1) * 100 := by
        omega
      simp only [Date.addMonths, Date.key]
      omega
    exact Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n) keymono

/-- Helper: a period in months ends later for more months. -/
theorem periodEnd_months_mono (hol : List Date) (s : Date) (hs : s.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol s (.months m) ≤ periodEnd hol s (.months n) := by
  have h1 : (Period.months m).lastDay s ≤ (Period.months n).lastDay s := by
    simp only [Period.lastDay]; exact addMonths_toDays_mono hs h
  have h2 := nextWorkingDay_mono hol h1
  have h3 := secondWorkingDay_mono hol (Nat.le_of_eq rfl : s ≤ s)
  have hm' : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hn' : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  unfold periodEnd
  simp only [hm', hn', ↓reduceIte]
  omega

/-! ## Art. 1: definitions -/

/-- Art. 1(i): a Central American country. -/
inductive CentralAmericaCountry where
  | costaRica
  | elSalvador
  | guatemala
  | honduras
  | nicaragua
  | panama
  deriving DecidableEq, Repr

/-- Art. 1(i): the six Central American countries, in the order of the article. -/
def CentralAmericaCountry.all : List CentralAmericaCountry :=
  [.costaRica, .elSalvador, .guatemala, .honduras, .nicaragua, .panama]

/-- Art. 1(i): every Central American country is one of the six. -/
theorem CentralAmericaCountry.mem_all (c : CentralAmericaCountry) :
    c ∈ CentralAmericaCountry.all := by
  cases c <;> simp [CentralAmericaCountry.all]

/-- Art. 1(i): there are exactly six Central American countries, all distinct. -/
theorem six_central_american_countries :
    CentralAmericaCountry.all.length = 6 ∧ CentralAmericaCountry.all.Nodup := by
  decide

/-- Art. 1(h): the transitional period in years: ten years from the application of the Agreement
where the tariff elimination period is less than ten years, otherwise that period plus three
years. -/
def transitionalPeriodYears (eliminationYears : Nat) : Nat :=
  if eliminationYears < 10 then 10 else eliminationYears + 3

/-- Art. 1(h): a short elimination period gives the flat ten years. -/
theorem transitionalPeriodYears_short (e : Nat) (h : e < 10) :
    transitionalPeriodYears e = 10 := by
  simp only [transitionalPeriodYears, h, ↓reduceIte]

/-- Art. 1(h): an elimination period of ten years or more gives the period plus three years. -/
theorem transitionalPeriodYears_long (e : Nat) (h : 10 ≤ e) :
    transitionalPeriodYears e = e + 3 := by
  simp only [transitionalPeriodYears, Nat.not_lt.mpr h, ↓reduceIte]

/-- Art. 1(h): the transitional period is always at least ten years. -/
theorem transitionalPeriodYears_ge_ten (e : Nat) : 10 ≤ transitionalPeriodYears e := by
  unfold transitionalPeriodYears; split <;> omega

/-- Art. 1 second paragraph: a threat of serious injury must be based on verifiable facts and not
merely on an allegation, a conjecture or a remote possibility. -/
def threatBasedOnVerifiableFacts (verifiableFacts mereAllegation : Bool) : Bool :=
  verifiableFacts && !mereAllegation

/-- Art. 1 second paragraph: a mere allegation never suffices. -/
theorem allegation_alone_insufficient (v : Bool) :
    threatBasedOnVerifiableFacts v true = false := by
  simp [threatBasedOnVerifiableFacts]

/-! ## Art. 2: principles -/

/-- Art. 2(1): the conditions for imposing a safeguard measure on a product originating in a
Central American country. -/
structure SafeguardConditions where
  /-- The product originates in this Central American country. -/
  origin : CentralAmericaCountry
  /-- Imports increased in absolute terms. -/
  increasedAbsolute : Bool
  /-- Imports increased relative to Union production. -/
  increasedRelative : Bool
  /-- The increase is a result of the reduction or elimination of the customs duty. -/
  dutyReducedOrEliminated : Bool
  /-- Serious injury to the Union industry. -/
  seriousInjury : Bool
  /-- Threat of serious injury to the Union industry. -/
  threatOfSeriousInjury : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the conditions are met where imports increased (in absolute terms or relative to
Union production) as a result of the duty reduction or elimination and cause or threaten serious
injury. -/
def SafeguardConditions.met (c : SafeguardConditions) : Bool :=
  (c.increasedAbsolute || c.increasedRelative) && c.dutyReducedOrEliminated &&
    (c.seriousInjury || c.threatOfSeriousInjury)

/-- Art. 2(1): without an increase in imports (absolute or relative) the conditions are not met. -/
private theorem and_true_imp {a b : Bool} (h : (a && b) = true) : a = true ∧ b = true := by
  cases a <;> cases b <;> simp_all

private theorem not_true_eq_false {b : Bool} (h : (!b) = true) : b = false := by
  cases b <;> simp_all

theorem no_increase_not_met (c : SafeguardConditions)
    (h : (!c.increasedAbsolute && !c.increasedRelative) = true) : c.met = false := by
  have ha : c.increasedAbsolute = false := not_true_eq_false (and_true_imp h).1
  have hr : c.increasedRelative = false := not_true_eq_false (and_true_imp h).2
  simp [SafeguardConditions.met, ha, hr]

/-- Art. 2(1): without the duty reduction or elimination the conditions are not met. -/
theorem no_duty_reduction_not_met (c : SafeguardConditions) (h : c.dutyReducedOrEliminated = false) :
    c.met = false := by
  simp [SafeguardConditions.met, h]

/-- Art. 2(1): without serious injury or a threat of it the conditions are not met. -/
theorem no_injury_not_met (c : SafeguardConditions)
    (h : (!c.seriousInjury && !c.threatOfSeriousInjury) = true) : c.met = false := by
  have hs : c.seriousInjury = false := not_true_eq_false (and_true_imp h).1
  have ht : c.threatOfSeriousInjury = false := not_true_eq_false (and_true_imp h).2
  simp [SafeguardConditions.met, hs, ht]

/-- Art. 2(2): the two forms of a safeguard measure. -/
inductive SafeguardForm where
  /-- Art. 2(2)(a): suspension of a further reduction of the customs duty rate. -/
  | suspendFurtherReduction
  /-- Art. 2(2)(b): an increase of the customs duty rate. -/
  | dutyIncrease
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): the cap on an increased duty, in basis points: the lesser of the MFN applied
rate in effect at the time the measure is taken and the MFN applied rate in effect on the day
immediately preceding the entry into force of the Agreement. -/
def dutyCapBp (mfnAtMeasure mfnBeforeAgreement : Nat) : Nat :=
  min mfnAtMeasure mfnBeforeAgreement

/-- Art. 2(2)(b): the cap never exceeds the MFN rate at the time of the measure. -/
theorem dutyCapBp_le_mfnAtMeasure (a b : Nat) : dutyCapBp a b ≤ a := Nat.min_le_left _ _

/-- Art. 2(2)(b): the cap never exceeds the MFN rate before the Agreement. -/
theorem dutyCapBp_le_mfnBefore (a b : Nat) : dutyCapBp a b ≤ b := Nat.min_le_right _ _

/-- Art. 2(2)(b): an increased duty is admissible only up to the cap. -/
def dutyIncreaseOk (newRateBp mfnAtMeasure mfnBeforeAgreement : Nat) : Bool :=
  decide (newRateBp ≤ dutyCapBp mfnAtMeasure mfnBeforeAgreement)

/-- Art. 2(2)(b): a duty above both MFN rates is never admissible. -/
theorem duty_above_cap_not_ok (r a b : Nat) (h1 : a < r) (_h2 : b < r) :
    dutyIncreaseOk r a b = false := by
  rw [dutyIncreaseOk, decide_eq_false_iff_not]
  exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (Nat.min_le_left a b) h1)

/-- Art. 2(3): imports within the preferential duty-free tariff quotas are exempt: a safeguard
measure applies only to the volume above the quota. -/
def safeguardAppliesToVolume (importVolume quotaVolume : Nat) : Bool :=
  decide (quotaVolume < importVolume)

/-- Art. 2(3): a volume within the quota is never subject to the measure. -/
theorem within_quota_exempt (i q : Nat) (h : i ≤ q) :
    safeguardAppliesToVolume i q = false := by
  rw [safeguardAppliesToVolume, decide_eq_false_iff_not, Nat.not_lt]
  omega

/-- Art. 2(3): a volume above the quota is subject to the measure. -/
theorem above_quota_subject (i q : Nat) (h : q < i) :
    safeguardAppliesToVolume i q = true := by
  rw [safeguardAppliesToVolume, decide_eq_true_eq]; omega

/-! ## Art. 3: monitoring -/

/-- Art. 3: the Commission's monitoring duties and the annual monitoring report to the European
Parliament and to the Council. -/
structure MonitoringReport where
  /-- Art. 3(1): updated statistics on banana imports from Central American countries. -/
  bananaStatistics : Bool
  /-- Art. 3(2): monitoring extended to other sectors on a duly justified request. -/
  otherSectors : Bool
  /-- Art. 3(3): the report is presented annually. -/
  annual : Bool
  /-- Art. 3(4): observance of the social and environmental standards of Title VIII of Part IV
  of the Agreement is monitored. -/
  standardsMonitored : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), (3): the report must contain the banana statistics and be annual. -/
def MonitoringReport.ok (r : MonitoringReport) : Bool := r.bananaStatistics && r.annual

/-- Art. 3(3): a non-annual report is not the required monitoring report. -/
theorem monitoring_not_annual_not_ok (r : MonitoringReport) (h : r.annual = false) :
    r.ok = false := by
  simp [MonitoringReport.ok, h]

/-! ## Art. 4: initiation of proceedings -/

/-- Art. 4(1), (3): who or what triggers the initiation of a proceeding. -/
inductive InitiationTrigger where
  /-- Art. 4(1): a request by a Member State. -/
  | memberState
  /-- Art. 4(1): a request by a legal person or association acting on behalf of the Union
  industry. -/
  | unionIndustry
  /-- Art. 4(1): the Commission's own initiative, with sufficient prima facie evidence. -/
  | ownInitiative
  /-- Art. 4(3): a surge of imports concentrated in one or several Member States or outermost
  regions. -/
  | concentratedSurge
  deriving DecidableEq, Repr

/-- Art. 4(6): initiation takes place within one month of receipt of the request or information. -/
def initiationDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-- Art. 4(6): one month is at least 28 days. -/
theorem initiationDeadline_ge_28 (hol : List Date) (request : Date) (hv : request.Valid) :
    request.toDays + 28 ≤ initiationDeadline hol request := by
  show request.toDays + 28 ≤ periodEnd hol request (.months 1)
  have h1 := lastDay_le_periodEnd hol request (.months 1)
  simp only [Period.lastDay] at h1
  have h2 := addMonths_one_ge_28 hv
  omega

/-! ## Art. 5: investigations -/

/-- Art. 5(1), (3): the investigation normally ends six months after initiation. -/
def investigationNormalEnd (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months 6)

/-- Art. 5(3): in exceptional circumstances the six months may be extended by a further three
months, so nine months at most. -/
def investigationExtendedEnd (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months 9)

/-- Art. 5(3): the normal six months never exceed the extended nine months. -/
theorem investigationNormalEnd_le_extended (hol : List Date) (initiation : Date)
    (hv : initiation.Valid) :
    investigationNormalEnd hol initiation ≤ investigationExtendedEnd hol initiation :=
  periodEnd_months_mono hol initiation hv (by decide) (by decide)

/-- Art. 5(5): the factors evaluated in the investigation. -/
inductive InvestigationFactor where
  /-- Rate and amount of the increase in imports, absolute and relative. -/
  | increaseRate
  /-- Share of the domestic market taken by increased imports. -/
  | marketShare
  /-- Sales, production, productivity, capacity utilisation, profits and losses, employment. -/
  | industryIndicators
  /-- Other factors: stocks, prices, return on capital, cash flow, and the like. -/
  | otherFactors
  deriving DecidableEq, Repr

/-- Art. 5(5): the four groups of factors; the list in the article is not exhaustive. -/
def InvestigationFactor.all : List InvestigationFactor :=
  [.increaseRate, .marketShare, .industryIndicators, .otherFactors]

/-- Art. 5(5): every factor group is on the list. -/
theorem InvestigationFactor.mem_all (f : InvestigationFactor) : f ∈ InvestigationFactor.all := by
  cases f <;> simp [InvestigationFactor.all]

/-! ## Art. 6: prior surveillance measures -/

/-- Art. 6(1): the grounds for prior surveillance measures. -/
def surveillanceGround (trendDanger bananaSurge concentrated : Bool) : Bool :=
  trendDanger || (bananaSurge && concentrated)

/-- Art. 6(1)(b): a banana surge must be concentrated in one or several Member States or
outermost regions. -/
theorem unconcentrated_surge_no_ground (t : Bool) :
    surveillanceGround t true false = t := by
  simp [surveillanceGround]

/-- Art. 6(3): prior surveillance ceases at the end of the second six-month period following the
first six months after introduction, i.e. twelve months after introduction. -/
def surveillanceEnd (introduction : Date) : Date := introduction.addMonths 12

/-- Art. 6(3): the surveillance period never ends before its introduction. -/
theorem surveillanceEnd_ge (introduction : Date) (hv : introduction.Valid) :
    introduction ≤ surveillanceEnd introduction := by
  show introduction.toDays ≤ (surveillanceEnd introduction).toDays
  exact Date.toDays_le_addMonths hv 12

/-! ## Art. 7: provisional safeguard measures -/

/-- Art. 7(3): provisional safeguard measures do not apply for more than 200 calendar days. -/
def provisionalMaxDays : Nat := 200

/-- Art. 7(3): the last day of a provisional measure entering into force on `entryIntoForce`. -/
def provisionalEnd (entryIntoForce : Date) : Date := entryIntoForce.addDays provisionalMaxDays

/-- Art. 7(3): a provisional measure lasts 200 calendar days at most. -/
theorem provisionalEnd_span (entryIntoForce : Date) :
    (provisionalEnd entryIntoForce).toDays = entryIntoForce.toDays + provisionalMaxDays :=
  Date.toDays_addDays _ _

/-- Art. 7(2): on a Member State's request the Commission decides within five working days. -/
def provisionalDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 5

/-- Art. 7(2): five working days take at least five calendar days. -/
theorem provisionalDecisionDeadline_ge (hol : List Date) (request : Date) :
    request.toDays + 5 ≤ provisionalDecisionDeadline hol request :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol request.toDays 5

/-- Art. 7(4): where provisional measures are repealed because the Art. 2(1) conditions are not
met, the collected customs duty is refunded automatically. -/
def mustRefundDuty (repealed conditionsMet : Bool) : Bool := repealed && !conditionsMet

/-- Art. 7(4): no refund is due while the conditions are met. -/
theorem no_refund_when_conditions_met (r : Bool) : mustRefundDuty r true = false := by
  simp [mustRefundDuty]

/-- Art. 7(5): provisional measures apply to products put into free circulation after their entry
into force. -/
def provisionalAppliesTo (putIntoFreeCirculationAfter : Bool) : Bool :=
  putIntoFreeCirculationAfter

/-! ## Art. 8: termination without measures -/

/-- Art. 8(1): where the Art. 2(1) conditions are not met, the investigation and proceeding are
terminated (examination procedure, Art. 14(3)). -/
def mustTerminateWithoutMeasure (conditionsMet : Bool) : Bool := !conditionsMet

/-- Art. 8(1): where the conditions are met there is no termination without measures. -/
theorem no_termination_when_met : mustTerminateWithoutMeasure true = false := rfl

/-- Art. 8(2): a public report sets out the findings and reasoned conclusions, with due regard to
confidentiality under Art. 12. -/
def terminationReportOk (published regardConfidentiality : Bool) : Bool :=
  published && regardConfidentiality

/-! ## Art. 9: definitive safeguard measures -/

/-- Art. 9(1): the 30 days of the referral to the Association Committee. -/
def associationCommitteeDeadline (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.days 30)

/-- Art. 9(1): the 30-day period ends at least 30 days after the referral. -/
theorem associationCommitteeDeadline_ge (hol : List Date) (referral : Date) :
    referral.toDays + 30 ≤ associationCommitteeDeadline hol referral :=
  days_le_periodEnd hol referral 30

/-- Art. 9(1): the Commission may adopt definitive measures only where the Association Committee
made no recommendation or no satisfactory solution was reached, and only within 30 days of the
referral. -/
def mayImposeDefinitive (hol : List Date) (referral decision : Date)
    (recommendationMade solutionReached : Bool) : Bool :=
  decide (decision.toDays ≤ associationCommitteeDeadline hol referral) &&
    (!recommendationMade || !solutionReached)

/-- Art. 9(1): a recommendation and a satisfactory solution bar definitive measures
(counterexample to adoption in that case). -/
theorem recommendation_and_solution_bar (hol : List Date) (r d : Date) :
    mayImposeDefinitive hol r d true true = false := by
  simp [mayImposeDefinitive]

/-! ## Art. 10: duration and review of safeguard measures -/

/-- Art. 10(1): the initial duration of a safeguard measure, in years. -/
def initialMaxYears : Nat := 2

/-- Art. 10(3): the maximum extension, in years. -/
def extensionMaxYears : Nat := 2

/-- Art. 10(6): the total duration including any provisional measure, in years. -/
def totalMaxYears : Nat := 4

/-- Art. 10(1), (3), (6): two years plus a two-year extension make the four-year total cap. -/
theorem duration_years_add : initialMaxYears + extensionMaxYears = totalMaxYears := rfl

/-- Days in a period of at most `y` years: 366 days per year is a safe bound. -/
def yearsToMaxDays (y : Nat) : Nat := 366 * y

/-- Art. 10(6): the longest four consecutive years, 1461 days. -/
def totalMaxDays : Nat := 1461

/-- Art. 10(1), (3), (6): a safeguard measure (initial period, extension and any provisional
measure) respects the caps. -/
def safeguardDurationOk (provisionalDays initialDays extensionDays : Nat) : Bool :=
  provisionalDays ≤ provisionalMaxDays && initialDays ≤ yearsToMaxDays initialMaxYears &&
    extensionDays ≤ yearsToMaxDays extensionMaxYears &&
    provisionalDays + initialDays + extensionDays ≤ totalMaxDays

/-- Art. 7(3) and Art. 10: the 200-day provisional cap is shorter than the two-year initial cap
(731 days at most). -/
theorem provisional_shorter_than_initial : provisionalMaxDays ≤ yearsToMaxDays initialMaxYears := by
  decide

/-- Art. 10(1), (3), (6): the four-year total cap is strictly tighter than two years plus a
two-year extension counted in days (731 + 731 = 1462 > 1461), so the total cap binds. -/
theorem total_cap_bites :
    yearsToMaxDays initialMaxYears + yearsToMaxDays extensionMaxYears > totalMaxDays := by
  decide

/-- Art. 10(7): no safeguard measure beyond the expiry of the transitional period without the
consent of the Central American country concerned. -/
def beyondTransitionalPeriodOk (measureEnd transitionalPeriodEnd : Date) (consent : Bool) : Bool :=
  decide (measureEnd ≤ transitionalPeriodEnd) || consent

/-- Art. 10(7): without consent a measure may not go beyond the transitional period. -/
theorem no_measure_beyond_transitional_without_consent (m t : Date) (h : t < m) :
    beyondTransitionalPeriodOk m t false = false := by
  have h' : t.toDays < m.toDays := h
  have hn : ¬ m ≤ t := by
    show ¬ m.toDays ≤ t.toDays; omega
  simp [beyondTransitionalPeriodOk, hn]

/-- Art. 10(8): no safeguard measure on a product previously subject to one, unless a period
equal to half of the previous measure's duration has elapsed. -/
def reapplicationAllowed (previousDays elapsedDays : Nat) : Bool :=
  decide (previousDays ≤ 2 * elapsedDays)

/-- Art. 10(8): the half-period rule, at the boundary (400 days, 200 elapsed) and just below it
(199 elapsed, a counterexample). -/
theorem half_period_boundary :
    reapplicationAllowed 400 200 = true ∧ reapplicationAllowed 400 199 = false := by
  decide

/-! ## Art. 11: outermost regions -/

/-- Art. 11: a safeguard measure may be imposed where imports cause or threaten serious
deterioration in the economic situation of one or several outermost regions (Art. 349 TFEU). -/
def outermostRegionGround (seriousDeterioration outermostRegion : Bool) : Bool :=
  seriousDeterioration && outermostRegion

/-- Art. 11: deterioration outside the outermost regions is no ground under this article. -/
theorem deterioration_elsewhere_no_ground (s : Bool) :
    outermostRegionGround s false = false := by
  simp [outermostRegionGround]

/-! ## Art. 12: confidentiality -/

/-- Art. 12(1), (2): information is used only for the requested purpose and confidential
information is not disclosed without the supplier's express consent. -/
def confidentialityRespected (usedForRequestedPurpose disclosedWithConsent : Bool) : Bool :=
  usedForRequestedPurpose && disclosedWithConsent

/-- Art. 12(3): an unjustified request not to make information public may be disregarded. -/
def mayDisregardRequest (requestJustified : Bool) : Bool := !requestJustified

/-- Art. 12(4): information is confidential where disclosure is likely to have a significantly
adverse effect upon the supplier or the source. -/
def isConfidentialInformation (significantlyAdverseEffect : Bool) : Bool :=
  significantlyAdverseEffect

/-! ## Art. 13: report -/

/-- Art. 13(5): the European Parliament may invite the Commission within one month of the
submission of the annual report. -/
def epInviteDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months 1)

/-- Art. 13(6): the Commission makes the report public no later than three months after
submitting it. -/
def reportPublicationDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months 3)

/-- Art. 13(5), (6): the Parliament's one-month window ends no later than the three-month
publication deadline. -/
theorem epInviteDeadline_le_publication (hol : List Date) (submission : Date)
    (hv : submission.Valid) :
    epInviteDeadline hol submission ≤ reportPublicationDeadline hol submission :=
  periodEnd_months_mono hol submission hv (by decide) (by decide)

/-! ## Art. 14: committee procedure -/

/-- Art. 14(1): the assisting committee is the one established by Art. 4(1) of Council
Regulation (EC) No 260/2009, a committee within the meaning of Regulation (EU) No 182/2011. -/
def committeeBasicAct : String := "Art. 4(1) of Council Regulation (EC) No 260/2009"

/-- Art. 14(2) to (4): the procedure of Regulation (EU) No 182/2011 that applies. -/
inductive CommitteeProcedure where
  /-- Art. 14(2): the advisory procedure (Art. 4 of Regulation (EU) No 182/2011). -/
  | advisory
  /-- Art. 14(3): the examination procedure (Art. 5 of Regulation (EU) No 182/2011). -/
  | examination
  /-- Art. 14(4): the urgency procedure (Art. 8 in conjunction with Art. 4 of Regulation (EU)
  No 182/2011). -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 6(2), 7(1), 8(1), 9(1), 15(2): the measure and the procedure it is adopted under. -/
inductive MeasureKind where
  /-- Art. 6: prior surveillance measure (advisory procedure, Art. 14(2)). -/
  | surveillance
  /-- Art. 7(1): provisional measure (advisory procedure, Art. 14(2)). -/
  | provisional
  /-- Art. 7(1) second subparagraph: immediately applicable provisional measure on imperative
  grounds of urgency (Art. 14(4)). -/
  | provisionalUrgent
  /-- Art. 8(1): termination without measures (examination procedure, Art. 14(3)). -/
  | termination
  /-- Art. 9(1): definitive measure (examination procedure, Art. 14(3)). -/
  | definitive
  /-- Art. 15(2): banana duty suspension (urgency procedure, Art. 14(4)). -/
  | bananaSuspension
  deriving DecidableEq, Repr

/-- Art. 14(2) to (4): the procedure for each kind of measure. -/
def MeasureKind.procedure : MeasureKind → CommitteeProcedure
  | .surveillance | .provisional => .advisory
  | .provisionalUrgent | .bananaSuspension => .urgency
  | .termination | .definitive => .examination

/-- Art. 14: surveillance, provisional, termination, definitive and banana measures follow three
distinct procedures. -/
theorem procedures_distinct :
    MeasureKind.procedure .surveillance = .advisory ∧
    MeasureKind.procedure .provisionalUrgent = .urgency ∧
    MeasureKind.procedure .definitive = .examination ∧
    MeasureKind.procedure .bananaSuspension ≠ MeasureKind.procedure .definitive := by
  decide

/-- Art. 14(2) with Art. 4(2) of Regulation (EU) No 182/2011: in the advisory procedure the
Commission decides whatever the committee's opinion. -/
def advisoryOutcomeOf (b : Ballot) : Outcome := Comitology.advisoryOutcome b

/-- Art. 14(3) with Art. 5 of Regulation (EU) No 182/2011: the outcome of the examination
committee on a termination or definitive measure. -/
def examinationOutcomeOf (b : Ballot) : Outcome :=
  Comitology.examinationOutcome { } b

/-! ## Art. 15: stabilisation mechanism for bananas (Annex trigger volumes) -/

/-- Art. 15(1) (M1): fresh bananas excluding plantains, heading 0803 90 10 of the Combined
Nomenclature, category 'ST' in the Tariff Elimination Schedule. -/
def bananaCnHeading : Nat := 80390010

/-- Art. 15(1), (7) (M1): the stabilisation mechanism applies until 31 December 2019. -/
def mechanismEnd : Date := ⟨2019, 12, 31⟩

/-- Art. 15(1) (M1): the mechanism applies on `d` only until 31 December 2019. -/
def mechanismAppliesOn (d : Date) : Bool := decide (d ≤ mechanismEnd)

/-- Annex, row "until 31 December 2010": the base trigger import volume, in tonnes. -/
def baseTriggerTonnes : CentralAmericaCountry → Nat
  | .costaRica => 1025000
  | .panama => 375000
  | .honduras => 50000
  | .guatemala => 50000
  | .nicaragua => 10000
  | .elSalvador => 2000

/-- Annex: each calendar year from 2011 adds 5 % of the base volume, i.e. base / 20, so the
trigger volume grows linearly by that step. -/
def annualStepTonnes (c : CentralAmericaCountry) : Nat := baseTriggerTonnes c / 20

/-- Annex: the trigger import volume for Central American country `c` in calendar year `y`, in
tonnes; `none` from 1 January 2020 ("not applicable"). -/
def triggerVolume (c : CentralAmericaCountry) (y : Nat) : Option Nat :=
  if 2010 ≤ y ∧ y ≤ 2019 then
    some (baseTriggerTonnes c + annualStepTonnes c * (y - 2010))
  else none

/-- Annex: the trigger volume is defined exactly for the years 2010 to 2019. -/
theorem triggerVolume_some_iff (c : CentralAmericaCountry) (y : Nat) :
    (triggerVolume c y).isSome = (2010 ≤ y ∧ y ≤ 2019) := by
  unfold triggerVolume; split <;> simp_all

/-- Annex: the trigger volume is monotone in the year over 2010 to 2019. -/
theorem triggerVolume_mono (c : CentralAmericaCountry) {y z : Nat} (h1 : 2010 ≤ y)
    (h2 : y ≤ z) (h3 : z ≤ 2019) :
    (triggerVolume c y).getD 0 ≤ (triggerVolume c z).getD 0 := by
  have hy : 2010 ≤ y ∧ y ≤ 2019 := ⟨h1, Nat.le_trans h2 h3⟩
  have hz : 2010 ≤ z ∧ z ≤ 2019 := ⟨Nat.le_trans h1 h2, h3⟩
  simp only [triggerVolume, ite_eq_left hy, ite_eq_left hz, Option.getD_some]
  exact Nat.add_le_add_left
    (Nat.mul_le_mul_left _ (show y - 2010 ≤ z - 2010 by omega)) _

/-- Annex: from 2020 the trigger volume is not applicable. -/
theorem triggerVolume_none_from_2020 (c : CentralAmericaCountry) (y : Nat) (h : 2020 ≤ y) :
    triggerVolume c y = none := by
  unfold triggerVolume
  rw [ite_eq_right (by omega)]

/-- Art. 15(2a) (M1): the alert threshold, 80 % of the trigger volume, in basis points. -/
def alertBp : Nat := 8000

/-- Art. 15(2a) (M1): at 80 % of the trigger volume the Commission formally alerts the European
Parliament and the Council in writing. -/
def alertRequired (c : CentralAmericaCountry) (y volume : Nat) : Bool :=
  match triggerVolume c y with
  | none => false
  | some t => decide (alertBp * t ≤ 10000 * volume)

/-- Art. 15(2a): the alert is monotone in the import volume. -/
theorem alertRequired_mono (c : CentralAmericaCountry) (y a b : Nat) (h : a ≤ b)
    (ha : alertRequired c y a = true) : alertRequired c y b = true := by
  unfold alertRequired at ha ⊢
  cases ht : triggerVolume c y with
  | none =>
    rw [ht] at ha
    simp at ha
  | some t =>
    rw [ht] at ha
    simp only [decide_eq_true_eq] at ha ⊢
    omega

/-- Art. 15(2) (M1): importation at the preferential duty rate requires, besides the proof of
origin, an export certificate issued by the competent authority of the exporting Central American
country. -/
def preferentialDutyRequirements (proofOfOrigin exportCertificate : Bool) : Bool :=
  proofOfOrigin && exportCertificate

/-- Art. 15(2) (M1): without the export certificate there is no preferential duty. -/
theorem no_preferential_duty_without_certificate (p : Bool) :
    preferentialDutyRequirements p false = false := by
  simp [preferentialDutyRequirements]

/-- Art. 15(2) (M1): a suspension of the preferential duty lasts at most three months and does
not go beyond the end of the calendar year. -/
def suspensionEndOk (y : Nat) (adoption suspEnd : Date) : Bool :=
  decide (adoption < suspEnd ∧ suspEnd ≤ ⟨y, 12, 31⟩ ∧ suspEnd ≤ adoption.addMonths 3)

/-- Art. 15(2), (7) (M1): a suspension in a calendar year up to 2019 never goes beyond
31 December 2019, the end of the mechanism. -/
theorem suspension_within_mechanism {y : Nat} (hy1 : 1 ≤ y) (hy2 : y ≤ 2019)
    (adoption suspEnd : Date) (h : suspensionEndOk y adoption suspEnd = true) : suspEnd ≤ mechanismEnd := by
  simp only [suspensionEndOk, decide_eq_true_eq] at h
  obtain ⟨_, h1, _⟩ := h
  have h1' : suspEnd.toDays ≤ (⟨y, 12, 31⟩ : Date).toDays := h1
  have hv : (⟨y, 12, 31⟩ : Date).Valid := by
    simp only [Date.Valid, daysInMonth_12]; omega
  have hkey : (⟨y, 12, 31⟩ : Date).key ≤ mechanismEnd.key := by
    simp only [mechanismEnd, Date.key]; omega
  have h2 : (⟨y, 12, 31⟩ : Date).toDays ≤ mechanismEnd.toDays :=
    Date.toDays_le_of_key_le hv (by decide) hkey
  exact Nat.le_trans h1' h2

/-- Art. 15(3): the factors the Commission considers when deciding on banana measures. -/
inductive BananaFactor where
  /-- Effect of the imports on the Union price level. -/
  | priceLevel
  /-- Development of imports from other sources. -/
  | otherSources
  /-- Overall stability of the Union market. -/
  | marketStability
  deriving DecidableEq, Repr

/-- Art. 15(3): the three factors, in the order of the article. -/
def BananaFactor.all : List BananaFactor := [.priceLevel, .otherSources, .marketStability]

/-- Art. 15(3): every factor is on the list. -/
theorem BananaFactor.mem_all (f : BananaFactor) : f ∈ BananaFactor.all := by
  cases f <;> simp [BananaFactor.all]

/-- Art. 15(4): on suspension the Commission applies the lesser of the base rate of customs duty
or the MFN rate of duty in application at the time, in basis points. -/
def suspendedDutyBp (baseRateBp mfnRateBp : Nat) : Nat := min baseRateBp mfnRateBp

/-- Art. 15(4): the suspended duty never exceeds the base rate. -/
theorem suspendedDutyBp_le_base (b m : Nat) : suspendedDutyBp b m ≤ b := Nat.min_le_left _ _

/-- Art. 15(4): the suspended duty never exceeds the MFN rate. -/
theorem suspendedDutyBp_le_mfn (b m : Nat) : suspendedDutyBp b m ≤ m := Nat.min_le_right _ _

/-- Art. 15(5): where the Commission suspends the preferential duty it immediately enters into
consultations with the affected Central American country or countries. -/
def consultationsRequired (suspended : Bool) : Bool := suspended

/-- Art. 15(6): measures of Chapter I (safeguard) and Chapter II (bananas) are never applied
simultaneously. -/
def simultaneousMeasuresOk (chapterI chapterII : Bool) : Bool := !(chapterI && chapterII)

/-- Art. 15(6): applying both chapters at once is never admissible (counterexample to
simultaneity). -/
theorem no_simultaneous_chapters : simultaneousMeasuresOk true true = false := rfl

/-! ## Art. 16: implementing rules -/

/-- Art. 16: the implementing rules for Appendix 2A of Annex II and Appendix 2 of Annex I to the
Agreement are adopted under Art. 247a of Council Regulation (EEC) No 2913/92. -/
def implementingRulesProvision : String := "Art. 247a of Council Regulation (EEC) No 2913/92"

/-! ## Art. 17: entry into force -/

/-- Art. 17: publication in the Official Journal, OJ L 17, 19.1.2013, p. 13. -/
def published : Date := ⟨2013, 1, 19⟩

/-- Art. 17 first paragraph: entry into force on the third day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 17: the Regulation entered into force on 22 January 2013. -/
theorem inForce_eq : inForce = ⟨2013, 1, 22⟩ := by decide

/-- Art. 17 second paragraph: the Regulation applies from the date of application of the
Agreement (Art. 353 of the Agreement), specified in a notice published in the Official Journal. -/
def appliesOn (agreementApplication : Date) (noticePublished : Bool) (day : Date) : Bool :=
  noticePublished && decide (agreementApplication ≤ day)

/-- Art. 17 second paragraph: without the published notice the application date is not fixed. -/
theorem no_application_without_notice (a d : Date) :
    appliesOn a false d = false := by
  simp [appliesOn]

/-- Art. 17 third paragraph: the Regulation is binding in its entirety and directly applicable in
all Member States. -/
def bindingAndDirectlyApplicable : Bool := true

end EuLaw.Trade.CentralAmericaSafeguard
