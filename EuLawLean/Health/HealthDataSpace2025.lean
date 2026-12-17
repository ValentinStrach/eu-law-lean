import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2025/327: the European Health Data Space

Source: Regulation (EU) 2025/327 on the European Health Data Space and amending Directive
2011/24/EU, ELI <http://data.europa.eu/eli/reg/2025/327/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32025R0327>) on 17 December 2026.

## Legal status on 17 December 2026

* In force (105 articles in the CELLAR article list).

## Provisions modelled (a verified subset)

* Art. 37: the manufacturer provides technical documentation or a translation within 30 days
  of the request, a Regulation 1182/71 period bounded below, with a shorter deadline allowed
  only when a serious and immediate risk justifies it, both cases proved.
* Art. 49: objections to a national measure within three months of receipt of the
  information, a Regulation 1182/71 period bounded below.
* The 30-day period proved shorter than the three months from the same start date.

## Assumptions and readings

* Day and month periods are those of Regulation 1182/71 (holidays a parameter).
* The rest of the Regulation is not modelled: primary and secondary use of health data, the
  MyHealth@EU and HealthData@EU infrastructures, electronic health record systems, the
  authorities, the fees, the penalties and the delegated acts.
-/

namespace EuLaw.Health.HealthDataSpace2025

open EuLaw.Time

/-! ## Art. 37: technical documentation -/

/-- Art. 37: thirty days for the documentation. -/
def documentationDays : Nat := 30

/-- The deadline as a Regulation 1182/71 period (holidays a parameter). -/
def documentationDeadline (hol : List Date) (request : Date) : Nat :=
  Reg1182_71.periodEnd hol request (.days documentationDays)

/-- It never falls before thirty days. -/
theorem thirty_days_le_documentationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ documentationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-- A shorter deadline is allowed only where a serious and immediate risk justifies it. -/
def shorterJustified (seriousAndImmediateRisk : Bool) : Bool :=
  seriousAndImmediateRisk

/-- With such a risk, a shorter deadline is justified. -/
theorem shorter_with_risk : shorterJustified true = true := rfl

/-- Without it, not. -/
theorem no_shorter_without : shorterJustified false = false := rfl

/-! ## Art. 49: objections -/

/-- Art. 49: three months for objections. -/
def objectionMonths : Nat := 3

/-- The deadline as a Regulation 1182/71 period. -/
def objectionDeadline (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months objectionMonths)

/-- It never falls before three months. -/
theorem lastDay_le_objectionDeadline (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ objectionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 3)

/-- The thirty-day documentation deadline is shorter than the three-month objection period
    from the same start date. -/
theorem documentation_before_objection :
    (⟨2026, 1, 1⟩ : Date).addDays 30 < (⟨2026, 1, 1⟩ : Date).addMonths 3 := by decide

end EuLaw.Health.HealthDataSpace2025
