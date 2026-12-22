import EuLawLean.Time.Calendar
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# Protection of chickens kept for meat production: Council Directive 2007/43/EC

Source: Council Directive 2007/43/EC of 28 June 2007 laying down minimum rules for the
protection of chickens kept for meat production, OJ L 182, 12.7.2007, p. 19, ELI
<http://data.europa.eu/eli/dir/2007/43/oj>, consolidated version of 14 December 2019
(`02007L0043-20191214`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: applies to chickens kept for meat production, except holdings with fewer than
  500 chickens, breeding stock, hatcheries, extensive indoor and free range, and organic.
* Art. 2: the daily mortality rate is the number of dead chickens divided by those present,
  multiplied by 100.
* Art. 3: 33 kg/m² at most; a derogation up to 39 kg/m² where Annex II is complied with;
  a further 3 kg/m² where the Annex V criteria are fulfilled.
* Arts. 5 to 14: reports, inspections, guides, penalties, committee, transposition, entry into
  force on 1 August 2007 and addressees.
* Art. 4(4): experience acquired before 30 June 2010 may be recognised as equivalent to
  the training.

Assumptions: densities in kg/m², mortality thresholds in per mille. Outside the model:
Annexes I to V in full.
-/

namespace EuLaw.Agriculture.BroilerWelfare

open EuLaw.Time

/-!
## Scope (Art. 1)
-/

/-- Holdings with fewer than 500 chickens are outside the Directive.
    -/
def covered (chickens : Nat) : Bool :=
  chickens ≥ 500

/-- At 500, covered. -/
theorem at_500 : covered 500 = true := by decide

/-- At 499, not. -/
theorem at_499 : covered 499 = false := by decide

/-- A larger holding stays covered. -/
theorem covered_mono {a b : Nat} (h : a ≤ b) (ha : covered a = true) : covered b = true := by
  unfold covered at *
  simp only [ge_iff_le, decide_eq_true_eq] at ha ⊢
  omega

/-!
## Stocking density (Art. 3)
-/

/-- The base maximum, 33 kg/m². -/
def baseMaxKgM2 : Nat := 33

/-- The derogation maximum, 39. -/
def derogationMaxKgM2 : Nat := 39

/-- The further increase, 3. -/
def extraKgM2 : Nat := 3

/-- The absolute maximum with the Annex V criteria, 42. -/
theorem absolute_max : derogationMaxKgM2 + extraKgM2 = 42 := by decide

/-- The derogation allows more than the base. -/
theorem derogation_higher : baseMaxKgM2 < derogationMaxKgM2 := by decide

/-- Whether a density is within a limit.
    -/
def withinLimit (densityKgM2 limitKgM2 : Nat) : Bool :=
  densityKgM2 ≤ limitKgM2

/-- 33 is within the base limit. -/
theorem at_33 : withinLimit 33 baseMaxKgM2 = true := by decide

/-- 34 is not. -/
theorem at_34 : withinLimit 34 baseMaxKgM2 = false := by decide

/-- 39 is within the derogation. -/
theorem at_39 : withinLimit 39 derogationMaxKgM2 = true := by decide

/-- 40 is not. -/
theorem at_40 : withinLimit 40 derogationMaxKgM2 = false := by decide

/-- A density allowed under the base is allowed under the derogation.
    -/
theorem base_implies_derogation {d : Nat} (h : withinLimit d baseMaxKgM2 = true) :
    withinLimit d derogationMaxKgM2 = true := by
  unfold withinLimit at *
  unfold baseMaxKgM2 derogationMaxKgM2 at *
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-!
## Mortality (Art. 2)
-/

/-- Whether the mortality proportion of a house exceeds a threshold, compared without
    division: dead over present against the threshold in per mille.
    -/
def mortalityAbove (dead present thresholdPermille : Nat) : Bool :=
  decide (dead * 1000 > thresholdPermille * present)

/-- 100 dead of 1 000 is exactly 10 %, not above it. -/
theorem at_ten_percent : mortalityAbove 100 1000 100 = false := by decide

/-- One more is above. -/
theorem above_ten_percent : mortalityAbove 101 1000 100 = true := by decide

/-- With no dead chickens, never above. -/
theorem none_above (present threshold : Nat) : mortalityAbove 0 present threshold = false := by
  unfold mortalityAbove
  rw [Nat.zero_mul]
  exact decide_eq_false (Nat.not_lt_zero _)

/-!
## Training (Art. 4)
-/

/-- The date before which experience may be recognised, 30 June 2010. -/
def experienceCutoff : Date := ⟨2010, 6, 30⟩

/-- Experience acquired before that date may be recognised.
    -/
def mayRecognise (acquired : Date) : Bool :=
  decide (acquired.toDays < experienceCutoff.toDays)

/-- An experience of 1 January 2010 is recognised. -/
theorem recognise_2010 : mayRecognise ⟨2010, 1, 1⟩ = true := by decide

/-- One of 1 July 2010 is not.
    -/
theorem not_2010 : mayRecognise ⟨2010, 7, 1⟩ = false := by decide

/-! ## Reports, inspections and penalties (Arts. 5 to 9) -/

/-- Arts. 5, 6(1) and 6(3): the three reports due by the Commission. -/
inductive CommissionReport where
  | labelling
  | geneticParameters
  | application
  deriving DecidableEq, Repr

/-- Arts. 5, 6(1) and 6(3): the latest dates of the reports. -/
def CommissionReport.due : CommissionReport → Date
  | .labelling => ⟨2009, 12, 31⟩
  | .geneticParameters => ⟨2010, 12, 31⟩
  | .application => ⟨2012, 6, 30⟩

/-- Art. 5: only the labelling report has to be accompanied by legislative proposals, as
    appropriate; the genetic one "may" be. -/
def CommissionReport.proposalsExpected : CommissionReport → Bool
  | .labelling => true
  | _ => false

/-- Arts. 5 and 6: the order of the reports. -/
theorem reports_ordered :
    CommissionReport.labelling.due < CommissionReport.geneticParameters.due ∧
      CommissionReport.geneticParameters.due < CommissionReport.application.due := by decide

/-- Art. 6(2): the data come from a representative sample monitored for at least one year. -/
def dataCollectionValid (months : Nat) (representative : Bool) : Bool :=
  decide (12 ≤ months) && representative

/-- Art. 6(2): eleven months are not enough. -/
theorem collection_boundary :
    dataCollectionValid 11 true = false ∧ dataCollectionValid 12 true = true := by decide

/-- Art. 7(2), as replaced by Regulation (EU) 2017/625 (Art. 7(1) is deleted): the annual
    report on the inspections of a year is due by 31 August of the next one. -/
def inspectionReportDue (yearInspected : Nat) : Date := ⟨yearInspected + 1, 8, 31⟩

/-- Art. 7(2): the report comes with an analysis of the most serious findings and a national
    action plan. -/
def inspectionReportComplete (analysis actionPlan : Bool) : Bool := analysis && actionPlan

/-- Art. 7(2): the inspections of 2025 are reported by 31 August 2026. -/
theorem inspection_report_2025 : inspectionReportDue 2025 = ⟨2026, 8, 31⟩ := rfl

/-- Art. 8: guides to good management practice are encouraged, not imposed: their absence is
    no breach by the keeper. -/
def guideBinding : Bool := false

/-- Art. 9: national penalties are effective, proportionate and dissuasive, and notified by
    30 June 2010. -/
def penaltiesCompliant (effective proportionate dissuasive : Bool) (notified : Date) : Bool :=
  effective && proportionate && dissuasive && decide (notified ≤ ⟨2010, 6, 30⟩)

/-- Art. 9: a notification on 1 July 2010 is late. -/
theorem penalties_notification_boundary :
    penaltiesCompliant true true true ⟨2010, 6, 30⟩ = true ∧
      penaltiesCompliant true true true ⟨2010, 7, 1⟩ = false := by decide

/-! ## Committee and final provisions (Arts. 10 to 14) -/

/-- Arts. 10 and 11(2): uniform implementing measures follow the regulatory procedure, with a
    period of three months. -/
def committeePeriodMonths : Nat := 3

/-- Art. 11(2): the longest period Decision 1999/468/EC allows. -/
theorem committee_period_maximal :
    EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed committeePeriodMonths = true ∧
      EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed (committeePeriodMonths + 1) =
        false := by decide

/-- Art. 12: transposition by 30 June 2010. -/
def transpositionLimit : Date := ⟨2010, 6, 30⟩

/-- Art. 12: the same day as the cut-off for the recognition of experience (Art. 4(3)). -/
theorem transposition_is_experience_cutoff : transpositionLimit = experienceCutoff := rfl

/-- Art. 13: in force on the twentieth day following publication on 12 July 2007. -/
def entryDate : Date := (⟨2007, 7, 12⟩ : Date).addDays 20

/-- Art. 13: 1 August 2007. -/
theorem entry_eq : entryDate = ⟨2007, 8, 1⟩ := by decide

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

end EuLaw.Agriculture.BroilerWelfare
