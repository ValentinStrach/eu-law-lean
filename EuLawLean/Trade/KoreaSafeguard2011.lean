import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 511/2011: bilateral safeguard clause, EU-Korea

Source: Regulation (EU) No 511/2011 of the European Parliament and of the Council of 11 May 2011
implementing the bilateral safeguard clause of the Free Trade Agreement between the European
Union and its Member States and the Republic of Korea, OJ L 145, 31.5.2011, p. 19,
<https://eur-lex.europa.eu/eli/reg/2011/511/oj>, text of CELEX 32011R0511 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011R0511>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: definitions, including serious injury, threat of serious injury, and the transition
  period, which runs until 10 years from the completion of tariff elimination.
* Art. 2(1): a safeguard measure where increased imports cause or threaten serious injury;
  Art. 2(2): the measure suspends the further reduction or increases the duty up to no more
  than the lesser of the MFN applied rate and the base rate of Annex 2-A.
* Art. 3: monitoring, with particular attention for 5 years after the application date; the
  sensitive products include textiles, consumer electronics and passenger cars.
* Art. 4(4): consultation of the Member States within 8 working days; initiation within
  1 month of the request.
* Art. 5(3): the investigation concluded within 6 months, extended by 3 months in exceptional
  circumstances.
* Art. 6(4): prior surveillance measures valid until the end of the second 6-month period.
* Art. 7(2): the Commission decides within 5 working days of a Member State request;
  Art. 7(3): provisional measures for no more than 200 days.
* Art. 8 and Art. 9: termination or definitive measures under the examination procedure.
* Art. 10: a safeguard measure for at most 2 years, extended by up to 2 years, total at most
  4 years including provisional measures; beyond the transition period only with Korea's
  consent.
* Art. 11(2): the Commission reports within 10 working days; Art. 11(3): 10 percentage points
  and an increase of 10 % are significant.
* Art. 12 and Art. 13: confidentiality and annual report.
* Art. 14: the three procedures (advisory, examination, urgency).
* Art. 15: entry into force on the day following publication, applying from the Agreement's
  application date.

Assumptions and readings:
* Rates and percentages are in the units the text gives, with percentages in basis points.
* The periods stated in months or days are read as Regulation (EEC, Euratom) No 1182/71 periods
  where they are legal time limits, modelled with `periodEnd`.
* The Agreement's application date is not stated in this Regulation (a notice in the OJ
  specifies it), so it is not modelled as a date.
* Not modelled: the procedural details of the investigation, the reports, confidentiality and
  the Annex statements.
-/

namespace EuLaw.Trade.KoreaSafeguard2011

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 2: the form and level of the measure -/

/-- Art. 2(2)(b): the duty increase may not exceed the lesser of the MFN applied rate and the
base rate. -/
def measureRate (mfnApplied baseRate : Nat) : Nat :=
  min mfnApplied baseRate

/-- Art. 2(2)(b): the measure never exceeds the MFN applied rate. -/
theorem measure_at_most_mfn (mfnApplied baseRate : Nat) :
    measureRate mfnApplied baseRate ≤ mfnApplied :=
  Nat.min_le_left mfnApplied baseRate

/-- Art. 2(2)(b): the measure never exceeds the base rate. -/
theorem measure_at_most_base (mfnApplied baseRate : Nat) :
    measureRate mfnApplied baseRate ≤ baseRate :=
  Nat.min_le_right mfnApplied baseRate

/-- Art. 2(2)(b): the cap is the lower of the two when one is lower. -/
theorem measure_is_lower (a b : Nat) (h : a ≤ b) : measureRate a b = a :=
  Nat.min_eq_left h

/-! ## Art. 4 and Art. 7: the working-day deadlines -/

/-- Art. 4(4): consultation within 8 working days.
-/
def consultationDeadline (requestSent : Date) : Nat :=
  addWorkingDays [] requestSent.toDays 8

/-- Art. 4(4): the deadline is never before eight days. -/
theorem consultation_not_before_eight_days (d : Date) :
    d.toDays + 8 ≤ consultationDeadline d :=
  le_addWorkingDays [] d.toDays 8

/-- Art. 7(2): the decision within 5 working days.
-/
def provisionalDecisionDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 5

/-- Art. 7(2): the deadline is never before five days. -/
theorem provisional_not_before_five_days (d : Date) :
    d.toDays + 5 ≤ provisionalDecisionDeadline d :=
  le_addWorkingDays [] d.toDays 5

/-- Art. 11(2): the findings within 10 working days.
-/
def originReportDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 10

/-- Art. 11(2): the deadline is never before ten days. -/
theorem origin_report_not_before_ten_days (d : Date) :
    d.toDays + 10 ≤ originReportDeadline d :=
  le_addWorkingDays [] d.toDays 10

/-- Art. 4(4): initiation within one month of the request.
-/
def initiationDeadline (request : Date) : Nat :=
  periodEnd [] request (.months 1)

/-- Art. 4(4): the deadline never ends before one month.
-/
theorem initiation_not_before_one_month (d : Date) :
    (d.addMonths 1).toDays ≤ initiationDeadline d := by
  have h := lastDay_le_periodEnd [] d (.months 1)
  simpa [Period.lastDay, initiationDeadline] using h

/-! ## Art. 5: the investigation -/

/-- Art. 5(3): the normal investigation period, in months.
-/
def investigationMonths : Nat := 6

/-- Art. 5(3): the extension in exceptional circumstances, in months.
-/
def investigationExtensionMonths : Nat := 3

/-- Art. 5(3): the maximum investigation period.
-/
def investigationMaxMonths : Nat := investigationMonths + investigationExtensionMonths

theorem investigation_max_nine : investigationMaxMonths = 9 := rfl

/-- Art. 5(3): the extension is shorter than the normal period.
-/
theorem extension_shorter : investigationExtensionMonths < investigationMonths := by decide

/-! ## Art. 6: prior surveillance -/

/-- Art. 6(4): the two 6-month halves.
-/
def surveillanceHalfMonths : Nat := 6

/-- Art. 6(4): the validity, at most one year.
-/
def surveillanceValidityMonths : Nat := 2 * surveillanceHalfMonths

theorem surveillance_one_year : surveillanceValidityMonths = 12 := rfl

/-! ## Art. 3 and Art. 10: durations -/

/-- Art. 1(f): the transition period, in years after tariff elimination.
-/
def transitionYears : Nat := 10

/-- Art. 3(4): the special attention period for duty drawback, in years.
-/
def drawbackMonitoringYears : Nat := 5

/-- Art. 10(1): the initial duration of a safeguard measure, in years.
-/
def safeguardInitialYears : Nat := 2

/-- Art. 10(3): the maximum extension, in years.
-/
def safeguardExtensionYears : Nat := 2

/-- Art. 10(4): the maximum total duration, including provisional measures.
-/
def safeguardMaxYears : Nat := safeguardInitialYears + safeguardExtensionYears

theorem safeguard_max_four : safeguardMaxYears = 4 := rfl

/-- Art. 10 and Art. 1(f): a maximum safeguard measure fits in the transition period.
-/
theorem measures_within_transition : safeguardMaxYears < transitionYears := by decide

/-- Art. 3(4) and Art. 1(f): the monitoring period is shorter than the transition period.
-/
theorem monitoring_within_transition : drawbackMonitoringYears < transitionYears := by decide

/-- Art. 7(3): the maximum duration of provisional measures, in days.
-/
def provisionalMaxDays : Nat := 200

/-- Art. 7(3) and Art. 10(1): six months of provisional measures are less than two years.
-/
theorem provisional_shorter_than_two_years : provisionalMaxDays < 2 * 365 := by decide

/-- Art. 10(5): a measure beyond the transition period needs Korea's consent.
-/
def mayApplyBeyondTransition (koreaConsent : Bool) : Bool :=
  koreaConsent

theorem no_measure_beyond_transition_without_consent :
    mayApplyBeyondTransition false = false := rfl

/-! ## Art. 11(3): the significance thresholds -/

/-- Art. 11(3): the threshold on the rate difference, in basis points (10 percentage
points).
-/
def significantRateGapBp : Nat := 1000

/-- Art. 11(3): the threshold on the increase of exports, in basis points (10 %).
-/
def significantIncreaseBp : Nat := 1000

/-- Art. 11(3): the two thresholds are the same number.
-/
theorem thresholds_equal : significantRateGapBp = significantIncreaseBp := rfl

/-- Art. 11(3): a gap at or above the threshold is significant.
-/
def isSignificant (gapBp : Nat) : Bool :=
  decide (significantRateGapBp ≤ gapBp)

theorem below_threshold_not_significant : isSignificant 999 = false := by decide

theorem at_threshold_significant : isSignificant 1000 = true := by decide

/-! ## Art. 14: the procedures -/

/-- Art. 14: the committee procedures used.
-/
inductive CommitteeProcedure where
  | advisory
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 14: the three procedures.
-/
def committeeProcedures : List CommitteeProcedure := [.advisory, .examination, .urgency]

theorem committeeProcedures_count : committeeProcedures.length = 3 := rfl

theorem committeeProcedures_distinct : committeeProcedures.eraseDups.length = 3 := by decide

/-! ## Art. 15: entry into force -/

/-- Publication date, from the OJ header ("31.5.2011").
-/
def publicationDate : Date := ⟨2011, 5, 31⟩

/-- Art. 15: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("11 May 2011").
-/
def adoptionDate : Date := ⟨2011, 5, 11⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.Trade.KoreaSafeguard2011
