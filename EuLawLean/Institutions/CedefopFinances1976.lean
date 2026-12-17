import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 1416/76: financial provisions for CEDEFOP

Source: Council Regulation (EEC) No 1416/76 of 1 June 1976 on the financial provisions
applying to the European Centre for the Development of Vocational Training, OJ L 164,
24.6.1976, p. 1, consolidated version of 26 July 1993 (`01976R1416-19930726`), retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/01976R1416-19930726>) on
17 December 2026, 78 articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 5: the financial year is the calendar year - twelve months from 1 January, computed for
  a common year and a leap year, both ending on the next 1 January, and proved to be the day
  after 31 December.
* Art. 5: appropriations serve only the financial year for which they were granted, save as
  otherwise provided - modelled as an exception flag, both cases proved.
* Art. 1(2): local-usage administrative contracts are excepted from the rule on expenditure
  beyond the financial year only when BOTH conditions hold, each proved necessary.

## Assumptions and readings

* The general statement "twelve months from 1 January is the next 1 January" is not provable
  with this library's lemmas for a variable year, so it is proved on two concrete years (2026,
  a common year, and 2024, a leap year).
* The rest of the Regulation (budget establishment, commitment and payment, accounts, audit,
  procurement) is procedural and is not modelled.
-/

namespace EuLaw.Institutions.CedefopFinances1976

open EuLaw.Time

/-! ## Art. 5: the financial year -/

/-- A financial year starts on 1 January. -/
def yearStart (year : Nat) : Date :=
  ⟨year, 1, 1⟩

/-- For a common year, twelve months from 1 January 2026 give 1 January 2027. -/
theorem common_year : (⟨2026, 1, 1⟩ : Date).addMonths 12 = ⟨2027, 1, 1⟩ := by decide

/-- For a leap year, twelve months from 1 January 2024 also give 1 January 2025. -/
theorem leap_year : (⟨2024, 1, 1⟩ : Date).addMonths 12 = ⟨2025, 1, 1⟩ := by decide

/-- And the period is the day after 31 December: the year is the whole calendar year. -/
theorem ends_the_day_after_new_year_eve :
    (⟨2026, 1, 1⟩ : Date).addMonths 12 = (⟨2026, 12, 31⟩ : Date).addDays 1 := by decide

/-- 31 December 2026 is followed by 1 January 2027. -/
theorem year_boundary : (⟨2026, 12, 31⟩ : Date).addDays 1 = ⟨2027, 1, 1⟩ := by decide

/-! ## Art. 5: appropriations and their year -/

/-- An appropriation may be used only in its own year unless otherwise provided. -/
def mayUse (appropriationYear useYear : Nat) (otherwiseProvided : Bool) : Bool :=
  decide (appropriationYear = useYear) || otherwiseProvided

/-- In its year: yes. -/
theorem same_year : mayUse 2026 2026 false = true := by decide

/-- In another year only if otherwise provided. -/
theorem other_year_needs_provision : mayUse 2026 2027 false = false := by decide

/-- With the exception: yes. -/
theorem other_year_with_provision : mayUse 2026 2027 true = true := by decide

/-! ## Art. 1(2): the local-usage exception -/

/-- Administrative expenditure under contracts concluded in accordance with local usage is
    excepted from the rule on expenditure going beyond the financial year. -/
def localUsageException (administrative localUsage : Bool) : Bool :=
  administrative && localUsage

/-- Both conditions: excepted. -/
theorem both_excepted : localUsageException true true = true := rfl

/-- Commercial expenditure under a local contract is not excepted by this rule. -/
theorem commercial_not_excepted : localUsageException false true = false := rfl

/-- Administrative expenditure under a non-local contract is not either. -/
theorem non_local_not_excepted : localUsageException true false = false := rfl

end EuLaw.Institutions.CedefopFinances1976
