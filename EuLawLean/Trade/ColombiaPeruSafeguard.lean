import EuLawLean.Time.Reg1182_71
import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) No 19/2013: safeguard clause and banana stabilisation (EU-Colombia/Peru/Ecuador)

Regulation (EU) No 19/2013 of the European Parliament and of the Council of 15 January 2013
implementing the bilateral safeguard clause and the stabilisation mechanism for bananas of the
Trade Agreement between the European Union and its Member States, of the one part, and Colombia,
Peru and Ecuador, of the other part, OJ L 17, 19.1.2013, p. 1, CELEX 32013R0019, ELI
http://data.europa.eu/eli/reg/2013/19/oj.

Version used: consolidated text 02013R0019-20170101, which incorporates Regulation (EU)
2017/540 of 15 March 2017 (OJ L 88, 31.3.2017, p. 1): Ecuador was added to every list of
parties, Art. 15(2a) was inserted and the Annex gained the Ecuador column. Text checked against
the CELLAR consolidated version 02013R0019-20170101.

## Checked figures and rules

* Art. 1: definitions, points (a) to (h); the parties after the 2017 amendment are Colombia,
  Ecuador and Peru; the transitional period is 10 years from the date of application of the
  Agreement for products whose tariff elimination period is less than 10 years, or the
  elimination period plus 3 years for products eliminated over 10 years or more; a threat of
  serious injury must rest on verifiable facts, not on allegation, conjecture or remote
  possibility.
* Art. 2(1): the safeguard conditions: a product originating in Colombia, Ecuador or Peru,
  imported in such increased quantities, in absolute terms or relative to Union production, as
  to cause or threaten to cause serious injury to the Union industry. Art. 2(2): the two forms
  of measure, suspension of a further duty reduction or a duty increase capped at the lesser
  of the MFN applied rate in effect when the measure is taken and the base rate.
* Art. 3: monitoring of the import statistics of bananas from Colombia, Ecuador and Peru,
  extendable to other sectors on a duly justified request, an annual monitoring report to the
  European Parliament and the Council, and monitoring of the Title IX social and environmental
  standards.
* Art. 4: initiation by a Member State, by the Union industry (legal person or association) or
  on the Commission's own initiative, also where a surge of imports is concentrated in one or
  several Member States or outermost regions; initiation within one month of receipt of the
  request or information (Art. 4(6)), with a notice in the Official Journal (Art. 4(7)).
* Art. 5: the investigation, concluded within six months of initiation where possible, extendable
  by a further three months in exceptional circumstances (Art. 5(3)); the eight factors of
  Art. 5(5), the list being not exhaustive; written notification of Colombia, Ecuador and Peru
  (Art. 5(11)).
* Art. 6: prior surveillance measures under the advisory procedure, valid at most twelve
  months (they cease at the end of the second six-month period following the first six months,
  Art. 6(3)).
* Art. 7: provisional safeguard measures in critical circumstances, a decision within five
  working days of a Member State's request (Art. 7(2)), at most 200 calendar days (Art. 7(3)),
  automatic refund of duties if the measure is repealed (Art. 7(4)).
* Art. 8: termination of the investigation without measures under the examination procedure,
  with a public report.
* Art. 9: definitive safeguard measures after consultations with the authorities of Colombia,
  Ecuador or Peru under Art. 49 of the Agreement, where no satisfactory solution has been
  reached within 45 days (Art. 9(1)), under the examination procedure.
* Art. 10: initial duration at most two years, exceptional extension by up to two years, total
  duration (any provisional measure included) at most four years (Art. 10(6)); no measure beyond
  the expiry of the transitional period (Art. 10(7)); no re-application to a product previously
  subject to a measure, except once for half the previous duration after a non-application
  period of at least one year (Art. 10(8)).
* Art. 11: safeguard measures where imports cause or threaten to cause serious deterioration in
  the economic situation of one or several outermost regions (Art. 349 TFEU).
* Art. 12: confidentiality: purpose limitation (Art. 12(1)), no disclosure of confidential
  information without the express consent of the supplier (Art. 12(2)), unjustified
  confidentiality requests may be disregarded (Art. 12(3)), the adverse-effect test
  (Art. 12(4)).
* Art. 13: annual report to the European Parliament and the Council on the application of the
  Regulation; the Parliament may invite the Commission within one month of submission
  (Art. 13(5)); the report is made public no later than three months after submission
  (Art. 13(6)).
* Art. 14: the Commission is assisted by the Committee established by Art. 4(1) of Council
  Regulation (EC) No 260/2009, a committee within the meaning of Regulation (EU) No 182/2011;
  the advisory procedure (Art. 14(2)), the examination procedure (Art. 14(3)) and the urgency
  procedure (Art. 14(4), Art. 8 in conjunction with Art. 4 of Regulation (EU) No 182/2011).
* Art. 15: the stabilisation mechanism for bananas: fresh bananas (excluding plantains) under
  CN heading 0803 90 10, staging category BA for Colombia and Peru and SP1 for Ecuador, until
  31 December 2019 (Art. 15(1), 15(7)); the Annex trigger import volumes for 2017, 2018 and
  2019 (not applicable as from 1 January 2020); the 80 % alert to the European Parliament and
  the Council (Art. 15(2a)); once the trigger is met, suspension of the preferential customs
  duty for at most three months and not beyond the end of the calendar year, or a determination
  that suspension is not appropriate (Art. 15(2)); the lesser of the base rate and the MFN rate
  (Art. 15(4)); no simultaneous Chapter I and Chapter II measures (Art. 15(6)).
* Art. 16: Article 247a of Regulation (EEC) No 2913/92 applies for the implementing rules of
  Appendices 2A and 5 of Annex II and Appendix 1 of Annex I to the Agreement.
* Art. 17: entry into force on the third day following publication (published 19 January 2013,
  so in force 22 January 2013); application from the date of application of the Agreement under
  Art. 330 thereof, specified in a notice in the Official Journal; binding in its entirety and
  directly applicable in all Member States.

## Assumptions

* Percentages are in basis points (80 % = 8000 bp); the Art. 15(2a) alert is tested as
  `8000 * trigger <= 10000 * imports` to stay in exact Nat arithmetic.
* Duty rates are in basis points, volumes in metric tonnes. Time limits run under Regulation
  1182/71 (`periodEnd`), except the five working days of Art. 7(2) (`workingDaysPeriodEnd`).
* The dates of application of the Agreement (Peru 1 March 2013, Colombia 1 August 2013,
  Ecuador 1 January 2017) are data from the Official Journal notices under Art. 330 of the
  Agreement; Art. 17 itself only provides that a notice specifies the date.
* Qualitative findings (serious injury, prima facie evidence, critical circumstances, due
  justification) are Boolean inputs.
-/

namespace EuLaw.Trade.ColombiaPeruSafeguard

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 1: definitions and scope -/

/-- Art. 1(a) after the 2017 amendment: the parties whose originating products are covered by
the Regulation: Colombia, Ecuador and Peru. -/
inductive Party where
  | colombia
  | peru
  | ecuador
  deriving DecidableEq, Repr

/-- Art. 1: all three parties. -/
def Party.all : List Party := [.colombia, .peru, .ecuador]

/-- Art. 1: the list of parties is complete. -/
theorem Party.mem_all (p : Party) : p ∈ Party.all := by
  cases p <;> simp [Party.all]

/-- Art. 1: the three parties are pairwise distinct. -/
theorem parties_distinct :
    Party.colombia ≠ Party.peru ∧ Party.colombia ≠ Party.ecuador ∧ Party.peru ≠ Party.ecuador :=
  by decide

/-- Art. 1(h): the transitional period, in years: 10 years from the date of application of the
Agreement for products whose tariff elimination period is less than 10 years, or the
elimination period plus 3 years for products eliminated over 10 years or more. -/
def transitionalPeriodYears (eliminationYears : Nat) : Nat :=
  if eliminationYears < 10 then 10 else eliminationYears + 3

/-- Art. 1(h): a 9-year elimination period gives a 10-year transitional period. -/
theorem transitionalPeriod_short : transitionalPeriodYears 9 = 10 := by decide

/-- Art. 1(h): a 10-year elimination period gives 13 years (10 + 3). -/
theorem transitionalPeriod_at_ten : transitionalPeriodYears 10 = 13 := by decide

/-- Art. 1(h): a 17-year elimination period gives 20 years. -/
theorem transitionalPeriod_long : transitionalPeriodYears 17 = 20 := by decide

/-- Art. 1(h): the transitional period is monotone in the elimination period. -/
theorem transitionalPeriodYears_mono {a b : Nat} (h : a ≤ b) :
    transitionalPeriodYears a ≤ transitionalPeriodYears b := by
  unfold transitionalPeriodYears; split <;> split <;> omega

/-- Art. 1 second paragraph: a threat of serious injury must be based on verifiable facts and
not merely on an allegation, a conjecture or a remote possibility. -/
def threatOfSeriousInjury (verifiableFacts : Bool) : Bool := verifiableFacts

/-- Art. 1 second paragraph: an allegation alone is not a threat of serious injury. -/
theorem allegation_not_enough : threatOfSeriousInjury false = false := rfl

/-! ## Art. 2: principles -/

/-- Art. 2(1): the grounds for a safeguard measure. -/
structure SafeguardGrounds where
  /-- The product originates in Colombia, Ecuador or Peru. -/
  origin : Party
  /-- Imports increased in absolute terms. -/
  increasedAbsolute : Bool
  /-- Imports increased relative to Union production. -/
  increasedRelative : Bool
  /-- The imports cause serious injury to the Union industry. -/
  causesInjury : Bool
  /-- The imports threaten to cause serious injury. -/
  threatensInjury : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): increased quantities, in absolute terms or relative to Union production. -/
def SafeguardGrounds.increased (g : SafeguardGrounds) : Bool :=
  g.increasedAbsolute || g.increasedRelative

/-- Art. 2(1): the conditions for a safeguard measure are met. -/
def SafeguardGrounds.met (g : SafeguardGrounds) : Bool :=
  g.increased && (g.causesInjury || g.threatensInjury)

/-- Art. 2(1): without increased imports there is no safeguard ground. -/
theorem no_ground_without_increase (g : SafeguardGrounds)
    (h1 : g.increasedAbsolute = false) (h2 : g.increasedRelative = false) :
    g.met = false := by
  simp [SafeguardGrounds.met, SafeguardGrounds.increased, h1, h2]

/-- Art. 2(1): a threat of serious injury suffices, actual injury is not required. -/
theorem threat_suffices (g : SafeguardGrounds) (hi : g.increased = true)
    (ht : g.threatensInjury = true) : g.met = true := by
  simp [SafeguardGrounds.met, hi, ht]

/-- Art. 2(2): the two forms a safeguard measure may take. -/
inductive MeasureForm where
  /-- Art. 2(2)(a): suspension of a further reduction of the customs duty rate provided for in
  the Tariff Elimination Schedule. -/
  | suspendFurtherReduction
  /-- Art. 2(2)(b): an increase of the customs duty rate. -/
  | dutyIncrease
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): the increased duty may not exceed the lesser of the MFN applied rate in
  effect at the time the measure is taken and the base rate of the Tariff Elimination Schedule
  (rates in basis points). -/
def dutyCap (mfnApplied base : Nat) : Nat := min mfnApplied base

/-- Art. 2(2)(b): the cap never exceeds the MFN applied rate. -/
theorem dutyCap_le_mfn (mfn base : Nat) : dutyCap mfn base ≤ mfn := Nat.min_le_left _ _

/-- Art. 2(2)(b): the cap never exceeds the base rate. -/
theorem dutyCap_le_base (mfn base : Nat) : dutyCap mfn base ≤ base := Nat.min_le_right _ _

/-! ## Art. 3: monitoring -/

/-- Art. 3(1): the Commission monitors the import statistics of bananas from Colombia, Ecuador
and Peru. -/
def monitoredBananaParties : List Party := Party.all

/-- Art. 3(1): bananas from all three parties are monitored. -/
theorem monitoring_covers_all : monitoredBananaParties = Party.all := rfl

/-- Art. 3(2): the monitoring may be extended to other sectors on a duly justified request of
the industries concerned. -/
def monitoringExtensionOk (dulyJustifiedRequest : Bool) : Bool := dulyJustifiedRequest

/-- Art. 3(3): the monitoring report to the European Parliament and the Council is annual. -/
def monitoringReportMonths : Nat := 12

/-- Art. 3(4): observance by Colombia, Ecuador and Peru of the social and environmental
standards of Title IX of the Agreement is monitored. -/
def titleIXMonitored : Bool := true

/-! ## Art. 4: initiation of proceedings -/

/-- Art. 4(1): who may initiate a proceeding. -/
inductive Initiator where
  /-- A Member State. -/
  | memberState
  /-- A legal person or an association not having legal personality, acting on behalf of the
  Union industry. -/
  | unionIndustry
  /-- The Commission's own initiative, with sufficient prima facie evidence. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 4(2): the information the request generally contains (eight elements). -/
def requestContents : List String :=
  ["rate and amount of the increase in imports, absolute and relative",
   "share of the domestic market taken by increased imports",
   "sales", "production", "productivity", "capacity utilisation",
   "profits and losses", "employment"]

/-- Art. 4(2): eight elements. -/
theorem requestContents_length : requestContents.length = 8 := rfl

/-- Art. 4(3): a proceeding may also be initiated where a surge of imports is concentrated in
one or several Member States or outermost regions. -/
def surgeConcentrated (inMemberStates inOutermostRegions : Bool) : Bool :=
  inMemberStates || inOutermostRegions

/-- Art. 4(6): initiation takes place within one month of receipt of the request or
information (Regulation 1182/71 period in months). -/
def initiationDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 4(6): initiation within the one-month deadline. -/
def initiatedInTime (hol : List Date) (receipt initiation : Date) : Bool :=
  decide (initiation.toDays ≤ initiationDeadline hol receipt)

/-! ## Art. 5: investigations -/

/-- Art. 5(3): the investigation is concluded within six months of its initiation. -/
def investigationMonths : Nat := 6

/-- Art. 5(3): extension by a further three months in exceptional circumstances. -/
def investigationExtensionMonths : Nat := 3

/-- Art. 5(3): the ordinary deadline, a Regulation 1182/71 period running from the publication
of the initiation decision (Art. 5(1)). -/
def investigationDeadline (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months investigationMonths)

/-- Art. 5(3): the extended deadline (six months plus three). -/
def investigationDeadlineExtended (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months (investigationMonths + investigationExtensionMonths))

/-- Helper: the key of `d.addMonths k`, unfolded. -/
private theorem addMonths_key (d : Date) (k : Nat) :
    (d.addMonths k).key =
      ((d.year * 12 + (d.month - 1) + k) / 12) * 10000 +
      (((d.year * 12 + (d.month - 1) + k) % 12 + 1) * 100) +
      min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + k) / 12)
        ((d.year * 12 + (d.month - 1) + k) % 12 + 1)) := rfl

/-- Helper: adding months is monotone in the number of months added. -/
theorem addMonths_n_mono {s : Date} (hs : s.Valid) {m n : Nat} (h : m ≤ n) :
    s.addMonths m ≤ s.addMonths n := by
  have hm := Date.addMonths_valid hs m
  have hn := Date.addMonths_valid hs n
  refine Date.toDays_le_of_key_le hm hn ?_
  rw [addMonths_key, addMonths_key]
  obtain ⟨_, _, _, _, hday⟩ := hs
  have h5 := daysInMonth_le s.year s.month
  have h3 := Nat.min_le_left s.day (daysInMonth ((s.year * 12 + (s.month - 1) + m) / 12)
    ((s.year * 12 + (s.month - 1) + m) % 12 + 1))
  by_cases hy : (s.year * 12 + (s.month - 1) + m) / 12 <
      (s.year * 12 + (s.month - 1) + n) / 12
  · omega
  · by_cases hc : (s.year * 12 + (s.month - 1) + m) % 12 <
        (s.year * 12 + (s.month - 1) + n) % 12
    · omega
    · have : m = n := by omega
      subst this
      omega

/-- Helper: a period in months is monotone in the number of months. -/
theorem periodEnd_months_mono (hol : List Date) {s : Date} (hs : s.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol s (.months m) ≤ periodEnd hol s (.months n) := by
  have h1 : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have h2 : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hl : (Period.months m).lastDay s ≤ (Period.months n).lastDay s := by
    simp only [Period.lastDay]
    exact addMonths_n_mono hs h
  have hw := nextWorkingDay_mono hol hl
  unfold periodEnd
  simp only [h1, h2, ↓reduceIte, Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans hw (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 5(3): the extended deadline is never earlier than the ordinary one. -/
theorem investigationDeadline_le_extended (hol : List Date) {s : Date} (hs : s.Valid) :
    investigationDeadline hol s ≤ investigationDeadlineExtended hol s :=
  periodEnd_months_mono hol hs (by decide) (by decide)

/-- Art. 5(5): the eight factors the Commission evaluates (the list is not exhaustive; other
factors such as stocks, prices, return on capital employed and cash flow may also be
considered). -/
def investigationFactors : List String :=
  ["rate and amount of the increase in imports, absolute and relative",
   "share of the domestic market taken by increased imports",
   "sales", "production", "productivity", "capacity utilisation",
   "profits and losses", "employment"]

/-- Art. 5(5): eight listed factors. -/
theorem investigationFactors_length : investigationFactors.length = 8 := rfl

/-- Art. 5(11): the Commission notifies Colombia, Ecuador and Peru in writing of the initiation
of an investigation and of the imposition of provisional or definitive measures. -/
def notifiedInWriting (p : Party) : Bool := p ∈ Party.all

/-- Art. 5(11): every party is notified. -/
theorem all_parties_notified (p : Party) : notifiedInWriting p = true := by
  simp [notifiedInWriting, Party.mem_all]

/-! ## Art. 14 (procedure type, used throughout): the three committee procedures -/

/-- Art. 14(2) to (4): the three committee procedures. -/
inductive CommitteeProcedure where
  /-- Art. 14(2): advisory procedure, Art. 4 of Regulation (EU) No 182/2011. -/
  | advisory
  /-- Art. 14(3): examination procedure, Art. 5 of Regulation (EU) No 182/2011. -/
  | examination
  /-- Art. 14(4): urgency procedure, Art. 8 in conjunction with Art. 4 of Regulation (EU)
  No 182/2011. -/
  | urgency
  deriving DecidableEq, Repr

/-! ## Art. 6: prior surveillance measures -/

/-- Art. 6(1): grounds for prior surveillance measures: a trend that could lead to a situation
under Arts. 2 and 4, or a surge of banana imports concentrated in Member States or outermost
regions. -/
def surveillanceGround (trendCouldLeadToHarm bananaSurgeConcentrated : Bool) : Bool :=
  trendCouldLeadToHarm || bananaSurgeConcentrated

/-- Art. 6(3): prior surveillance measures cease to be valid at the end of the second six-month
period following the first six months after their introduction: twelve months. -/
def surveillanceMonths : Nat := 12

/-- Art. 6(3): last day of validity of a prior surveillance measure (Regulation 1182/71). -/
def surveillanceEnd (hol : List Date) (introduced : Date) : Nat :=
  periodEnd hol introduced (.months surveillanceMonths)

/-- Art. 6(3): the validity never ends before twelve calendar months after introduction. -/
theorem surveillanceEnd_ge (hol : List Date) (d : Date) :
    (d.addMonths surveillanceMonths).toDays ≤ surveillanceEnd hol d :=
  lastDay_le_periodEnd hol d (.months surveillanceMonths)

/-! ## Art. 7: provisional safeguard measures -/

/-- Art. 7(3): provisional safeguard measures apply for at most 200 calendar days. -/
def provisionalMaxDays : Nat := 200

/-- Art. 7(2): where a Member State requests immediate intervention, the Commission decides
within five working days. -/
def provisionalDecisionWorkingDays : Nat := 5

/-- Art. 7(2): deadline for the decision on a Member State's request (Regulation 1182/71 period
in working days). -/
def provisionalDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  workingDaysPeriodEnd hol request provisionalDecisionWorkingDays

/-- Art. 7(2): the five-working-day deadline never falls before the fifth calendar day. -/
theorem provisionalDecisionDeadline_ge (hol : List Date) (request : Date) :
    request.toDays + provisionalDecisionWorkingDays ≤ provisionalDecisionDeadline hol request :=
  days_le_workingDays hol request provisionalDecisionWorkingDays

/-- Art. 7(4): if provisional measures are repealed because the Art. 2(1) conditions are not met,
the customs duties collected are refunded automatically. -/
def refundAutomatic (conditionsMet repealed : Bool) : Bool := repealed && !conditionsMet

/-- Art. 7(4): no refund while the conditions are met. -/
theorem no_refund_while_met : refundAutomatic true true = false := rfl

/-! ## Art. 8: termination without measures -/

/-- Art. 8(1): where the conditions of Art. 2(1) are not met, the Commission terminates the
investigation under the examination procedure (Art. 14(3)). -/
def terminationProcedure : CommitteeProcedure := .examination

/-- Art. 8(2): a public report sets out the findings and reasoned conclusions, with due regard
to confidentiality under Art. 12. -/
def terminationReport (findings reasoned published : Bool) : Bool :=
  findings && reasoned && published

/-! ## Art. 9: definitive safeguard measures -/

/-- Art. 9(1): consultations under Art. 49 of the Agreement must not reach a satisfactory
solution within 45 days before definitive measures may be adopted. -/
def consultationDays : Nat := 45

/-- Art. 9(1): the 45-day consultation window (Regulation 1182/71 period in days). -/
def consultationDeadline (hol : List Date) (invitation : Date) : Nat :=
  periodEnd hol invitation (.days consultationDays)

/-- Art. 9(1): the consultation deadline never falls before 45 calendar days after the
invitation. -/
theorem consultationDeadline_ge (hol : List Date) (invitation : Date) :
    invitation.toDays + consultationDays ≤ consultationDeadline hol invitation :=
  days_le_periodEnd hol invitation consultationDays

/-- Art. 9(1): definitive measures may be adopted only where no satisfactory solution has been
reached within the 45 days. -/
def mayImposeDefinitive (satisfactorySolutionWithin45Days : Bool) : Bool :=
  !satisfactorySolutionWithin45Days

/-- Art. 9(1): definitive measures follow the examination procedure (Art. 14(3)). -/
def definitiveProcedure : CommitteeProcedure := .examination

/-! ## Art. 10: duration and review of safeguard measures -/

/-- Art. 10(1): the initial duration is at most two years. -/
def initialYears : Nat := 2

/-- Art. 10(3): the exceptional extension is by up to two years. -/
def maxExtensionYears : Nat := 2

/-- Art. 10(6): the total duration, any provisional measure included, is at most four years. -/
def totalMaxYears : Nat := 4

/-- Art. 10(1), (6): two initial years plus a two-year extension make the four-year cap. -/
theorem total_cap : initialYears + maxExtensionYears = totalMaxYears := rfl

/-- Art. 10(3): an extension requires that the measure is still necessary and that there is
evidence that the Union industry is adjusting. -/
def extensionJustified (stillNecessary evidenceAdjusting : Bool) : Bool :=
  stillNecessary && evidenceAdjusting

/-- Art. 10(3): one condition alone does not justify an extension. -/
theorem extension_needs_both : extensionJustified true false = false ∧
    extensionJustified false true = false := by decide

/-- Art. 10(6): a provisional measure of 200 days on its own never exceeds the four-year total
cap (4 * 366 days). -/
theorem provisional_within_total : provisionalMaxDays ≤ totalMaxYears * 366 := by decide

/-- Art. 10(7): no safeguard measure beyond the expiry of the transitional period. -/
def withinTransitionalPeriod (measureEnd transitionalPeriodEnd : Date) : Bool :=
  decide (measureEnd.toDays ≤ transitionalPeriodEnd.toDays)

/-- Art. 10(7): a measure ending on the last day of the transitional period is allowed. -/
theorem at_transitional_end_ok (d : Date) : withinTransitionalPeriod d d = true := by
  simp [withinTransitionalPeriod]

/-- Art. 10(8): no re-application to a product previously subject to a safeguard measure, except
once, for a period equal to half of the previous one, and only after a non-application period of
at least one year. -/
def reapplicationOk (previousYears nonApplicationYears newYears : Nat)
    (alreadyReapplied : Bool) : Bool :=
  !alreadyReapplied && decide (1 ≤ nonApplicationYears) && decide (2 * newYears ≤ previousYears)

/-- Art. 10(8): after a 4-year measure and one year of non-application, a single re-application
for 2 years (half) is allowed, but not twice. -/
theorem reapplication_once : reapplicationOk 4 1 2 false = true ∧
    reapplicationOk 4 1 2 true = false := by decide

/-- Art. 10(8): the re-application may not exceed half of the previous duration. -/
theorem reapplication_half_cap : reapplicationOk 4 1 3 false = false := by decide

/-- Art. 10(8): the non-application period must be at least one year. -/
theorem reapplication_needs_gap : reapplicationOk 4 0 2 false = false := by decide

/-! ## Art. 11: outermost regions -/

/-- Art. 11: a safeguard measure may be imposed where imports of a product originating in
Colombia, Ecuador or Peru cause or threaten to cause serious deterioration in the economic
situation of one or several outermost regions (Art. 349 TFEU). -/
def outermostSafeguard (deterioration threat inOutermostRegion : Bool) : Bool :=
  inOutermostRegion && (deterioration || threat)

/-- Art. 11: outside the outermost regions, no such measure. -/
theorem outermost_needs_region : outermostSafeguard true true false = false := rfl

/-! ## Art. 12: confidentiality -/

/-- Art. 12(1): information received is used only for the purpose for which it was requested. -/
def purposeLimited (usedOnlyForRequestedPurpose : Bool) : Bool := usedOnlyForRequestedPurpose

/-- Art. 12(2): confidential information is not disclosed without the express consent of the
supplier. -/
def disclosureOk (confidential expressConsent : Bool) : Bool := !confidential || expressConsent

/-- Art. 12(4): information is confidential if its disclosure is likely to have a significantly
adverse effect upon the supplier or the source. -/
def confidential (significantAdverseEffectLikely : Bool) : Bool := significantAdverseEffectLikely

/-- Art. 12(2), (4): confidential information without consent is not disclosed. -/
theorem no_disclosure_without_consent :
    disclosureOk (confidential true) false = false ∧ disclosureOk (confidential true) true = true :=
  by decide

/-! ## Art. 13: annual report -/

/-- Art. 13(1): the Commission submits an annual report to the European Parliament and to the
Council. -/
def reportMonths : Nat := 12

/-- Art. 13(5): the European Parliament may invite the Commission within one month of the
submission of the report. -/
def parliamentInviteMonths : Nat := 1

/-- Art. 13(6): the report is made public no later than three months after submission. -/
def publicationMonths : Nat := 3

/-- Art. 13(5): the invitation deadline (Regulation 1182/71). -/
def inviteDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months parliamentInviteMonths)

/-- Art. 13(6): the publication deadline (Regulation 1182/71). -/
def publicationDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months publicationMonths)

/-- Art. 13(5), (6): the one-month invitation window ends no later than the three-month
publication deadline. -/
theorem inviteDeadline_le_publication (hol : List Date) {s : Date} (hs : s.Valid) :
    inviteDeadline hol s ≤ publicationDeadline hol s :=
  periodEnd_months_mono hol hs (by decide) (by decide)

/-! ## Art. 14: committee procedure -/

/-- Art. 14(1): the Commission is assisted by the Committee established by Art. 4(1) of Council
Regulation (EC) No 260/2009, a committee within the meaning of Regulation (EU) No 182/2011. -/
def assistingCommittee : String :=
  "Committee established by Art. 4(1) of Council Regulation (EC) No 260/2009"

/-- Art. 14(2) to (4): the article of Regulation (EU) No 182/2011 governing each procedure. -/
def procedureArticle : CommitteeProcedure → Nat
  | .advisory => 4
  | .examination => 5
  | .urgency => 8

/-- Art. 14: the three procedures are governed by three distinct articles of Regulation (EU)
No 182/2011. -/
theorem procedureArticles_distinct :
    procedureArticle .advisory ≠ procedureArticle .examination ∧
    procedureArticle .examination ≠ procedureArticle .urgency ∧
    procedureArticle .advisory ≠ procedureArticle .urgency := by decide

/-- Art. 14(2) with Art. 4(2) of Regulation (EU) No 182/2011: in the advisory procedure the
Commission decides whatever the committee's opinion. -/
theorem advisory_never_binds (b : Ballot) :
    Comitology.advisoryOutcome b = .mayAdopt :=
  Comitology.advisory_never_binds b

/-- Art. 14(4) with Art. 8(2) of Regulation (EU) No 182/2011: an immediately applicable act is
in force for at most six months unless the basic act provides otherwise. -/
def urgencyValidityMonths : Nat := 6

/-- Art. 14(4) with Art. 8(4) of Regulation (EU) No 182/2011: an immediately applicable act is
repealed if the committee delivers a negative opinion under the examination procedure. -/
theorem urgency_repealed_on_negative :
    Comitology.art8RemainsInForce true .negative = false :=
  (Comitology.art8_survives true .negative).2 ⟨rfl, rfl⟩

/-! ## Art. 15 and the Annex: stabilisation mechanism for bananas -/

/-- Art. 15(1): the products covered: fresh bananas, excluding plantains, under CN heading
0803 90 10, originating in Colombia, Ecuador or Peru. -/
def bananaCNHeading : Nat := 8039010

/-- Art. 15(1): the staging category in the Tariff Elimination Schedule: BA for Colombia and
Peru, SP1 for Ecuador (under heading 0803 00 19). -/
def stagingCategory : Party → String
  | .colombia => "BA"
  | .peru => "BA"
  | .ecuador => "SP1"

/-- Art. 15(1): Colombia and Peru share staging category BA. -/
theorem colombia_peru_BA : stagingCategory .colombia = "BA" ∧ stagingCategory .peru = "BA" :=
  by decide

/-- Art. 15(1): Ecuador has staging category SP1, distinct from BA. -/
theorem ecuador_SP1_distinct : stagingCategory .ecuador = "SP1" ∧
    stagingCategory .ecuador ≠ stagingCategory .colombia := by decide

/-- Art. 15(1) and 15(7): the stabilisation mechanism and its measures apply only until
31 December 2019. -/
def mechanismEnd : Date := ⟨2019, 12, 31⟩

/-- Art. 15(7): measures under Art. 15(2) and 15(4) are applicable on a given day only within
the period ending 31 December 2019. -/
def bananaMeasureApplicable (d : Date) : Bool := decide (d.toDays ≤ mechanismEnd.toDays)

/-- Art. 15(7): 31 December 2019 is the last applicable day. -/
theorem bananaMeasure_last_day : bananaMeasureApplicable ⟨2019, 12, 31⟩ = true ∧
    bananaMeasureApplicable ⟨2020, 1, 1⟩ = false := by decide

/-- Annex (Art. 15(2)): the annual trigger import volume in metric tonnes for each party and
calendar year; `none` where not applicable (as from 1 January 2020). -/
def triggerVolume (year : Nat) (p : Party) : Option Nat :=
  if year = 2017 then
    match p with
    | .colombia => some 1822500
    | .peru => some 93750
    | .ecuador => some 1801788
  else if year = 2018 then
    match p with
    | .colombia => some 1890000
    | .peru => some 97500
    | .ecuador => some 1880127
  else if year = 2019 then
    match p with
    | .colombia => some 1957500
    | .peru => some 101250
    | .ecuador => some 1957500
  else none

/-- Annex: the 2017 trigger volumes. -/
theorem trigger_2017 :
    triggerVolume 2017 .colombia = some 1822500 ∧ triggerVolume 2017 .peru = some 93750 ∧
    triggerVolume 2017 .ecuador = some 1801788 := by decide

/-- Annex: the 2018 trigger volumes. -/
theorem trigger_2018 :
    triggerVolume 2018 .colombia = some 1890000 ∧ triggerVolume 2018 .peru = some 97500 ∧
    triggerVolume 2018 .ecuador = some 1880127 := by decide

/-- Annex: the 2019 trigger volumes; Colombia and Ecuador coincide at 1 957 500 tonnes. -/
theorem trigger_2019 :
    triggerVolume 2019 .colombia = some 1957500 ∧ triggerVolume 2019 .peru = some 101250 ∧
    triggerVolume 2019 .ecuador = some 1957500 := by decide

/-- Annex: as from 1 January 2020 the trigger volumes are not applicable. -/
theorem no_trigger_as_from_2020 (y : Nat) (p : Party) (hy : 2020 ≤ y) :
    triggerVolume y p = none := by
  have h1 : y ≠ 2017 := by omega
  have h2 : y ≠ 2018 := by omega
  have h3 : y ≠ 2019 := by omega
  simp [triggerVolume, h1, h2, h3]

/-- Annex: the trigger volumes strictly increase from 2017 to 2018 to 2019 for every party. -/
theorem trigger_strictly_increasing (p : Party) :
    (triggerVolume 2017 p).getD 0 < (triggerVolume 2018 p).getD 0 ∧
    (triggerVolume 2018 p).getD 0 < (triggerVolume 2019 p).getD 0 := by
  cases p <;> decide

/-- Annex: Peru's trigger volume is strictly below Colombia's and Ecuador's in every year. -/
theorem peru_lowest (y : Nat) (hy : y = 2017 ∨ y = 2018 ∨ y = 2019) :
    (triggerVolume y .peru).getD 0 < (triggerVolume y .colombia).getD 0 ∧
    (triggerVolume y .peru).getD 0 < (triggerVolume y .ecuador).getD 0 := by
  rcases hy with rfl | rfl | rfl <;> decide

/-- Annex: in 2019 the trigger volumes of Colombia and Ecuador are equal. -/
theorem colombia_ecuador_equal_2019 :
    triggerVolume 2019 .colombia = triggerVolume 2019 .ecuador := by decide

/-- Art. 15(2a): the alert threshold, 80 % of the trigger volume, in basis points. -/
def alertThresholdBp : Nat := 8000

/-- Art. 15(2a): when import volumes reach 80 % of the trigger import volume, the Commission
formally alerts the European Parliament and the Council in writing. -/
def alertTriggered (imports trigger : Nat) : Bool :=
  decide (alertThresholdBp * trigger ≤ 10000 * imports)

/-- Art. 15(2a): the alert is monotone in the import volume. -/
theorem alertTriggered_mono {i j t : Nat} (h : i ≤ j) (ha : alertTriggered i t = true) :
    alertTriggered j t = true := by
  have ha' : 8000 * t ≤ 10000 * i := by
    unfold alertTriggered alertThresholdBp at ha
    rw [decide_eq_true_eq] at ha
    exact ha
  show decide (8000 * t ≤ 10000 * j) = true
  rw [decide_eq_true_eq]
  omega

/-- Art. 15(2a): reaching the trigger volume (100 %) always means the 80 % alert fired. -/
theorem alert_when_trigger_met {i t : Nat} (h : t ≤ i) : alertTriggered i t = true := by
  show decide (8000 * t ≤ 10000 * i) = true
  rw [decide_eq_true_eq]
  omega

/-- Annex, Art. 15(2a): exactly 80 % of Colombia's 2017 trigger (1 458 000 tonnes) alerts. -/
theorem alert_exactly_80_colombia_2017 :
    alertTriggered 1458000 1822500 = true ∧ alertTriggered 1457999 1822500 = false := by
  decide

/-- Art. 15(2): the action the Commission adopts once the trigger volume is met during the
calendar year, under the urgency procedure (Art. 14(4)). -/
inductive StabilisationAction where
  /-- Temporarily suspend the preferential customs duty for the corresponding origin during
  the same year. -/
  | suspend
  /-- Determine that such suspension is not appropriate. -/
  | noSuspension
  deriving DecidableEq, Repr

/-- Art. 15(2): the suspension lasts at most three months. -/
def suspensionMaxMonths : Nat := 3

/-- Art. 15(2): the suspension length in days does not exceed three months from its start. -/
def suspensionLengthOk (start : Date) (lenDays : Nat) : Bool :=
  decide (lenDays ≤ (start.addMonths suspensionMaxMonths).toDays - start.toDays)

/-- Art. 15(2): the suspension does not go beyond the end of the calendar year. -/
def suspensionWithinYear (start : Date) (lenDays year : Nat) : Bool :=
  decide (start.toDays + lenDays ≤ (⟨year, 12, 31⟩ : Date).toDays + 1)

/-- Art. 15(2): a suspension started on 15 January 2019 may last the full three months
(90 days, until 15 April 2019) and stays within the calendar year. -/
theorem suspension_full_quarter_early_year :
    suspensionLengthOk ⟨2019, 1, 15⟩ 90 = true ∧ suspensionWithinYear ⟨2019, 1, 15⟩ 90 2019 =
      true := by decide

/-- Art. 15(2) (counterexample to "three months always fit"): a suspension started on
15 October 2019 of 90 days is within three months but goes beyond 31 December 2019, so the
calendar-year cap binds. -/
theorem suspension_year_end_cap_binds :
    suspensionLengthOk ⟨2019, 10, 15⟩ 90 = true ∧ suspensionWithinYear ⟨2019, 10, 15⟩ 90 2019 =
      false := by decide

/-- Art. 15(4): where the preferential customs duty is suspended, the lesser of the base rate
or the MFN rate in application at the time is applied (rates in basis points). -/
def suspendedRate (base mfn : Nat) : Nat := min base mfn

/-- Art. 15(4): the suspended rate never exceeds the base rate nor the MFN rate. -/
theorem suspendedRate_le (base mfn : Nat) :
    suspendedRate base mfn ≤ base ∧ suspendedRate base mfn ≤ mfn :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Art. 2(2)(b) and Art. 15(4) use the same lesser-of rule. -/
theorem cap_eq_suspendedRate (mfn base : Nat) :
    dutyCap mfn base = suspendedRate base mfn := by
  simp only [dutyCap, suspendedRate, Nat.min_comm]

/-- Art. 15(6): measures under Chapter I and under Chapter II (the stabilisation mechanism) are
not applied simultaneously. -/
def notSimultaneous (chapterIMeasure chapterIIMeasure : Bool) : Bool :=
  !(chapterIMeasure && chapterIIMeasure)

/-- Art. 15(6): a Chapter I and a Chapter II measure never apply at the same time. -/
theorem no_simultaneous_measures : notSimultaneous true true = false := rfl

/-- Art. 15(5): where the Commission suspends the preferential duty, it immediately enters into
consultations with the affected country or countries. -/
def consultationsImmediate (enteredImmediately : Bool) : Bool := enteredImmediately

/-! ## Art. 16: implementing rules -/

/-- Art. 16: Article 247a of Regulation (EEC) No 2913/92 (the Customs Code) is the applicable
provision for the implementing rules. -/
def customsCodeArticle : String := "247a"

/-- Art. 16: the provisions of the Agreement for which implementing rules are adopted. -/
def implementingRuleTargets : List String :=
  ["Appendix 2A of Annex II", "Appendix 5 of Annex II", "Appendix 1 of Annex I"]

/-- Art. 16: three targets. -/
theorem implementingRuleTargets_length : implementingRuleTargets.length = 3 := rfl

/-! ## Art. 17: entry into force and application -/

/-- Art. 17: publication in the Official Journal, OJ L 17, 19.1.2013, p. 1. -/
def published : Date := ⟨2013, 1, 19⟩

/-- Art. 17: entry into force on the third day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 17: the Regulation entered into force on 22 January 2013. -/
theorem inForce_eq : inForce = ⟨2013, 1, 22⟩ := by decide

/-- Art. 17: the Regulation applies from the date of application of the Agreement (Art. 330 of
the Agreement), specified in a notice published in the Official Journal; the dates are recorded
as data: Peru 1 March 2013, Colombia 1 August 2013, Ecuador 1 January 2017. -/
def agreementApplication : Party → Date
  | .peru => ⟨2013, 3, 1⟩
  | .colombia => ⟨2013, 8, 1⟩
  | .ecuador => ⟨2017, 1, 1⟩

/-- Art. 17: for every party, application follows the entry into force of the Regulation. -/
theorem application_after_inForce (p : Party) : inForce ≤ agreementApplication p := by
  cases p <;> decide

/-- Art. 1(h) with Art. 17: the transitional period for products eliminated in less than ten
years ends ten years after the party's date of application of the Agreement. -/
def transitionalPeriodEnd (p : Party) : Date :=
  (agreementApplication p).addMonths (12 * transitionalPeriodYears 9)

/-- Art. 1(h): the transitional period ends on 1 August 2023 for Colombia. -/
theorem transitionalEnd_colombia : transitionalPeriodEnd .colombia = ⟨2023, 8, 1⟩ := by decide

/-- Art. 1(h): the transitional period ends on 1 March 2023 for Peru. -/
theorem transitionalEnd_peru : transitionalPeriodEnd .peru = ⟨2023, 3, 1⟩ := by decide

/-- Art. 1(h): the transitional period for Ecuador runs from its own date of application and
ends on 1 January 2027. -/
theorem transitionalEnd_ecuador : transitionalPeriodEnd .ecuador = ⟨2027, 1, 1⟩ := by decide

/-- Art. 17 third paragraph: the Regulation is binding in its entirety and directly applicable
in all Member States. -/
def directlyApplicable : Bool := true

end EuLaw.Trade.ColombiaPeruSafeguard
