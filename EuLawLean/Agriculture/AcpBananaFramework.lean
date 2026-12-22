import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# Special assistance framework for ACP banana suppliers:
Council Regulation (EC) No 856/1999

Source: Council Regulation (EC) No 856/1999 of 22 April 1999 establishing a special
framework of assistance for traditional ACP suppliers of bananas, OJ L 108, 27.4.1999,
p. 2, ELI <http://data.europa.eu/eli/reg/1999/856/oj>, consolidated version of
20 November 2003 (`01999R0856-20031120`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the framework lasts at most ten years from 1 January 1999.
* Art. 2: the traditional ACP suppliers are those of the Annex, twelve countries.
* Art. 3: the assistance serves programmes improving competitiveness or supporting
  diversification.
* Art. 4: the Commission decides on eligibility after consulting the suppliers, with
  particular regard to Somalia.
* Art. 5: the committee procedure for operations over EUR 2 million or increases of more
  than 20 %, with an accelerated procedure between EUR 4 million and 20 %.
* Art. 7(2): from 2004, a maximum annual reduction coefficient of 15 %, reduced by the
  observed increase in competitiveness.
* Art. 9: reports by 31 December 2000 and every two years thereafter.

Assumptions: percentages in basis points, amounts in cents. The Annex
country list is recorded as data. Arts. 6, 8 and 10 (committees, entry into force) are in the
last part of the module.
-/

namespace EuLaw.Agriculture.AcpBananaFramework

open EuLaw.Time EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.RegulatoryProcedure1999

/-!
## Duration and beneficiaries (Arts. 1 and 2)
-/

/-- The framework starts on 1 January 1999. -/
def frameworkStart : Date := ⟨1999, 1, 1⟩

/-- Its maximum duration, ten years in months. -/
def frameworkMonths : Nat := 10 * 12

/-- Its latest end, 1 January 2009 (so 31 December 2008). -/
def frameworkEnd : Date := frameworkStart.addMonths frameworkMonths

/-- The end date.
    -/
theorem frameworkEnd_eq : frameworkEnd = ⟨2009, 1, 1⟩ := by decide

/-- The period is ordered. -/
theorem framework_ordered : frameworkStart.toDays < frameworkEnd.toDays := by decide

/-- The twelve traditional ACP suppliers of the Annex. -/
def traditionalSuppliers : List String :=
  ["Belize", "Cameroon", "Cape Verde", "Côte d'Ivoire", "Dominica", "Grenada", "Jamaica",
   "Madagascar", "Saint Lucia", "Saint Vincent and the Grenadines", "Somalia", "Suriname"]

/-- Twelve of them. -/
theorem suppliers_count : traditionalSuppliers.length = 12 := rfl

/-- They are distinct. -/
theorem suppliers_distinct : traditionalSuppliers.eraseDups.length = 12 := by decide

/-- Somalia is among them.
    -/
theorem somalia_listed : "Somalia" ∈ traditionalSuppliers := by decide

/-!
## The programmes (Arts. 3 and 4)
-/

/-- The two aims of the assistance. -/
inductive Aim where
  | competitiveness
  | diversification
  deriving DecidableEq, Repr

/-- Two aims. -/
theorem aims_count : [Aim.competitiveness, Aim.diversification].length = 2 := rfl

/-- They are distinct. -/
theorem aims_distinct : Aim.competitiveness ≠ Aim.diversification := by decide

/-- Art. 4: particular regard for Somalia. -/
def specialRegard (isSomalia : Bool) : Bool :=
  isSomalia

/-- Somalia gets it. -/
theorem regard_somalia : specialRegard true = true := rfl

/-- Another supplier does not get this particular regard. -/
theorem regard_other : specialRegard false = false := rfl

/-!
## Committee thresholds (Art. 5)
-/

/-- The EUR 2 million threshold, in cents. -/
def committeeThresholdCents : Nat := 200000000

/-- An operation over the threshold needs the committee.
    -/
def needsCommittee (amountCents : Nat) : Bool :=
  decide (committeeThresholdCents < amountCents)

/-- At exactly EUR 2 million, not over. -/
theorem at_threshold : needsCommittee 200000000 = false := by decide

/-- One cent more, yes. -/
theorem above_threshold : needsCommittee 200000001 = true := by decide

/-- The 20 % increase threshold on an initially agreed amount.
    -/
def increaseOver20 (initial adjusted : Nat) : Bool :=
  decide (initial * 120 < adjusted * 100)

/-- At exactly 20 %, not over. -/
theorem at_20 : increaseOver20 100 120 = false := by decide

/-- One unit more, yes. -/
theorem above_20 : increaseOver20 100 121 = true := by decide

/-- The accelerated procedure applies to overruns from EUR 4 million, which is twice the
    first threshold. -/
theorem four_million : (400000000 : Nat) = 2 * committeeThresholdCents := by decide

/-!
## The reduction coefficient (Art. 7)
-/

/-- The maximum reduction coefficient from 2004, 15 % in basis points. -/
def maxReductionBp : Nat := 1500

/-- The effective coefficient, reduced by the observed competitiveness increase.
    -/
def effectiveReduction (increaseBp : Nat) : Nat :=
  maxReductionBp - increaseBp

/-- Without an increase, the full 15 %. -/
theorem no_increase : effectiveReduction 0 = 1500 := rfl

/-- A 5 % increase leaves 10 %.
    -/
theorem some_increase : effectiveReduction 500 = 1000 := rfl

/-- A 15 % increase cancels it.
    -/
theorem full_increase : effectiveReduction 1500 = 0 := rfl

/-- Beyond, it stays at zero (saturating subtraction).
    -/
theorem beyond : effectiveReduction 2000 = 0 := rfl

/-!
## Reporting (Art. 9)
-/

/-- The reports, every two years from 31 December 2000. -/
def reportYears : List Nat := [2000, 2002, 2004, 2006, 2008]

/-- Five reports within the framework period.
    -/
theorem report_count : reportYears.length = 5 := rfl

/-- The last is before the end of 2008.
    -/
theorem last_report : (reportYears.getLast?).getD 0 = 2008 := rfl

/-! ## Committee procedures (Arts. 6 and 8) and entry into force (Art. 10) -/

/-- Art. 6(2), as replaced by Regulation (EC) No 1882/2003: the period of Article 5(6) of
    Decision 1999/468/EC is one month. -/
def art6PeriodMonths : Nat := 1

/-- Art. 8(2), as replaced by Regulation (EC) No 1882/2003: for the detailed rules, the period
    is three months. -/
def art8PeriodMonths : Nat := 3

/-- Arts. 6 and 8: both periods are allowed by Decision 1999/468/EC, and the one for the
    detailed rules is the longer. -/
theorem committee_periods :
    periodAllowed art6PeriodMonths = true ∧ periodAllowed art8PeriodMonths = true ∧
      art6PeriodMonths < art8PeriodMonths := by decide

/-- Arts. 6 and 8: on a referral of 1 March 2004 with a silent Council, an assistance decision
    is adopted by the Commission on 2 April, while a detailed rule is still before the
    Council. -/
theorem same_referral_two_periods :
    outcome art6PeriodMonths .noOpinion ⟨2004, 3, 1⟩ ⟨2004, 4, 2⟩ .silent = .commissionAdopts ∧
      outcome art8PeriodMonths .noOpinion ⟨2004, 3, 1⟩ ⟨2004, 4, 2⟩ .silent = .beforeCouncil := by
  decide

/-- Art. 10: published on 27 April 1999. -/
def published : Date := ⟨1999, 4, 27⟩

/-- Art. 10: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 10: 30 April 1999. -/
theorem entry_eq : entryDate = ⟨1999, 4, 30⟩ := by decide

end EuLaw.Agriculture.AcpBananaFramework
