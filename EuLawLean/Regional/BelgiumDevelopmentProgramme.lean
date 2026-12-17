import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1941/81: integrated development programme for Belgium's less-favoured areas

Source: Council Regulation (EEC) No 1941/81 of 30 June 1981 on an integrated development
programme for the less-favoured areas of Belgium, OJ L 197, 20.7.1981, p. 13, consolidated
version of 1 January 1986 (`01981R1941-19860101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01981R1941-19860101>) on 17 December 2026.

## Legal status on 17 December 2026

* A common measure under Regulation 729/70, limited to five years from the notification of the
  Commission's opinion (Art. 10(1)); the consolidated text used here is the one in force on
  1 January 1986.

## Provisions modelled

* Art. 9: projects which may benefit under other common measures are outside this one,
  both directions proved.
* Art. 10(1), (2): the five-year duration from notification, computed on a date, and the
  fourth-year progress report with the extension decision before the end of the period, proved
  ordered.
* Art. 10(3): the estimated cost to the Fund, five million ECU.
* Art. 11(2): the grant at most 35 % of the actual cost, compared by cross-multiplication in one
  common unit (basis points times the cost), with exactly 35 % accepted, 35.01 % refused and
  monotonicity in the project cost proved.
* Art. 14: entry into force on the third day following publication, a Regulation 1182/71
  period, proved to end on 23 July 1981 for the OJ of 20 July 1981.

## Assumptions and readings

* The 35 % cap is compared exactly: `grant * 10000 ≤ 3500 * cost`, no division, so no rounding
  hides a wrong threshold. The grant and the cost are in the same unit (cents).
* "The third day following publication" is a period of three days under Regulation 1182/71.
* Not modelled: Arts. 1 to 8, 11(1), 12 and 13 (framework, programme content, payment and
  committee procedure).
-/

namespace EuLaw.Regional.BelgiumDevelopmentProgramme

open EuLaw.Time

/-! ## Art. 9: cumulation with other common measures -/

/-- Art. 9: a project already eligible under another common measure is outside this one. -/
def inScope (alreadyAidedElsewhere : Bool) : Bool :=
  !alreadyAidedElsewhere

theorem already_aided_out : inScope true = false := rfl

theorem new_project_in : inScope false = true := rfl

/-! ## Art. 10: duration and estimate -/

/-- Art. 10(1): the duration is limited to five years from the notification of the opinion. -/
def durationYears : Nat := 5

/-- Art. 10(1): the end of the common measure, five years after notification. -/
def measureEnd (notified : Date) : Date :=
  notified.addMonths (12 * durationYears)

/-- A notification on 1 January 2026 ends the measure on 1 January 2031. -/
theorem measureEnd_example : measureEnd ⟨2026, 1, 1⟩ = ⟨2031, 1, 1⟩ := by decide

/-- Art. 10(2): the progress report comes in the fourth year. -/
def progressReportYear : Nat := 4

/-- The extension decision comes before the end of the five-year period. -/
theorem report_within_duration : progressReportYear < durationYears := by decide

/-- Art. 10(3): the estimated cost to the Fund, five million ECU. -/
def estimatedCost : Nat := 5000000

/-! ## Art. 11(2): the 35 % grant cap -/

/-- Art. 11(2): the maximum grant, 35 % in basis points. -/
def maxGrantBp : Nat := 3500

/-- Art. 11(2): the grant is at most 35 % of the actual cost, cross-multiplied so that no
    division rounds the comparison. -/
def grantWithinCap (actualCost grant : Nat) : Bool :=
  decide (grant * 10000 ≤ maxGrantBp * actualCost)

/-- Exactly 35 % of 1 000 is accepted. -/
theorem exactly_35 : grantWithinCap 100000 35000 = true := by decide

/-- One cent more is refused. -/
theorem above_35 : grantWithinCap 100000 35001 = false := by decide

/-- The same share of a bigger project is accepted. -/
theorem double_cost : grantWithinCap 200000 70000 = true := by decide

/-- A bigger project accepts at least the same grant. -/
theorem grantWithinCap_mono_cost {a b g : Nat} (h : a ≤ b) (ha : grantWithinCap a g = true) :
    grantWithinCap b g = true := by
  unfold grantWithinCap at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha (Nat.mul_le_mul_left maxGrantBp h)

/-- A smaller grant is always within the cap when a bigger one is. -/
theorem grantWithinCap_mono_grant {a g1 g2 : Nat} (h : g2 ≤ g1) (ha : grantWithinCap a g1 = true) :
    grantWithinCap a g2 = true := by
  unfold grantWithinCap at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) ha

/-! ## Art. 14: entry into force -/

/-- OJ L 197 of 20 July 1981. -/
def publication : Date := ⟨1981, 7, 20⟩

/-- Art. 14: the third day following publication, as a Regulation 1182/71 period (holidays are
    a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- With no holidays, 20 July 1981 gives 23 July 1981. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1981, 7, 23⟩ : Date).toDays := by
  decide

/-- The deadline never falls before three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

end EuLaw.Regional.BelgiumDevelopmentProgramme
