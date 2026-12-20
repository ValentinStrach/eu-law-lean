import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2019/287: bilateral safeguard clauses

Source: Regulation (EU) 2019/287 of the European Parliament and of the Council of 13 February
2019 implementing bilateral safeguard clauses and other mechanisms allowing for the temporary
withdrawal of tariff preferences in trade agreements concluded between the Union and third
countries, OJ L 53, 22.2.2019, p. 1,
<https://eur-lex.europa.eu/eli/reg/2019/287/oj>, consolidated version 02019R0287-20261106,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02019R0287-20261106>) on
18 December 2026.

Checked figures and rules:
* Art. 1: scope, the agreements listed in the Annex, without prejudice to their specific
  provisions; Art. 194 of Regulation 1308/2013 remains for the others.
* Art. 2(8): the transition period is 10 years from the entry into force of an Agreement, unless
  otherwise defined.
* Art. 3(1): the three cumulative conditions for a safeguard measure; Art. 3(2): the duty
  increase capped at the lesser of the MFN applied rate and the base rate.
* Art. 4: monitoring of sensitive products.
* Art. 5 and Art. 6: initiation and investigation.
* Art. 7(2): prior surveillance valid until the end of the second six-month period.
* Art. 8(2): the Commission decides within five working days on a Member State request;
  Art. 8(3): provisional measures for no more than 200 calendar days.
* Art. 9 and Art. 10: termination or definitive measures.
* Art. 11: a safeguard measure for at most two years, extended by up to two, with a total of at
  most four years including provisional measures.
* Art. 12 and Art. 13: confidentiality and the annual report.
* Art. 14: other withdrawal mechanisms.
* Art. 15 and Art. 16: delegated acts amending the Annex.
* Art. 17: the committee procedures (advisory, examination, urgency).
* Art. 18: entry into force on the twentieth day following publication.

Assumptions and readings:
- Rates are compared in the units the text gives; the transition period is in years.
- The 200 calendar days are days, not working days, as the text says.
- Not modelled: the detailed investigation procedure, the Annex list of agreements, and the
  Annex specific provisions.
-/

namespace EuLaw.Trade.BilateralSafeguards2019

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 2 and Art. 3: transition and the measure cap -/

/-- Art. 2(8): the transition period, in years.
-/
def transitionYears : Nat := 10

/-- Art. 3(2): the duty increase may not exceed the lesser of the MFN applied rate and the base
rate.
-/
def measureRate (mfnApplied baseRate : Nat) : Nat :=
  min mfnApplied baseRate

/-- Art. 3(2): the measure never exceeds the MFN applied rate.
-/
theorem measure_at_most_mfn (mfnApplied baseRate : Nat) :
    measureRate mfnApplied baseRate ≤ mfnApplied :=
  Nat.min_le_left mfnApplied baseRate

/-- Art. 3(2): the measure never exceeds the base rate.
-/
theorem measure_at_most_base (mfnApplied baseRate : Nat) :
    measureRate mfnApplied baseRate ≤ baseRate :=
  Nat.min_le_right mfnApplied baseRate

/-! ## Art. 7: prior surveillance -/

/-- Art. 7(2): the two six-month halves.
-/
def surveillanceHalfMonths : Nat := 6

/-- Art. 7(2): the maximum validity, one year.
-/
def surveillanceValidityMonths : Nat := 2 * surveillanceHalfMonths

theorem surveillance_one_year : surveillanceValidityMonths = 12 := rfl

/-! ## Art. 8: provisional measures -/

/-- Art. 8(2): the decision deadline, five working days.
-/
def decisionDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 5

/-- Art. 8(2): the deadline is never before five working days.
-/
theorem decision_not_before_five_days (d : Date) :
    d.toDays + 5 ≤ decisionDeadline d :=
  le_addWorkingDays [] d.toDays 5

/-- Art. 8(3): the maximum duration of provisional measures, in calendar days.
-/
def provisionalMaxDays : Nat := 200

/-- Art. 8(3): the provisional period is under one year (365 days at least).
-/
theorem provisional_under_a_year : provisionalMaxDays < 365 := by decide

/-! ## Art. 11: duration of definitive measures -/

/-- Art. 11(1): the initial duration, in years.
-/
def initialYears : Nat := 2

/-- Art. 11(2): the maximum extension, in years.
-/
def extensionYears : Nat := 2

/-- Art. 11(6): the maximum total duration including provisional measures.
-/
def maxTotalYears : Nat := initialYears + extensionYears

theorem max_four_years : maxTotalYears = 4 := rfl

/-- Art. 11(6) and Art. 2(8): the maximum measure fits in the transition period.
-/
theorem measures_within_transition : maxTotalYears < transitionYears := by decide

/-- Art. 11(2): the extension is no longer than the initial period.
-/
theorem extension_not_longer : extensionYears ≤ initialYears := by decide

/-! ## Art. 17: committee procedures -/

/-- Art. 17: the three procedures.
-/
inductive CommitteeProcedure where
  | advisory
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 17(2), (3) and (4): the three procedures.
-/
def committeeProcedures : List CommitteeProcedure := [.advisory, .examination, .urgency]

theorem committeeProcedures_count : committeeProcedures.length = 3 := rfl

theorem committeeProcedures_distinct : committeeProcedures.eraseDups.length = 3 := by decide

/-! ## Art. 18: entry into force -/

/-- Art. 18: the entry into force period, in days.
-/
def entryPeriodDays : Nat := 20

theorem entry_period_positive : 0 < entryPeriodDays := by decide

end EuLaw.Trade.BilateralSafeguards2019
