import EuLawLean.Time.Calendar

/-!
# Directive 72/221/EEC: coordinated annual surveys of industrial activity

Source: Council Directive 72/221/EEC of 6 June 1972 concerning coordinated annual surveys of
industrial activity, consolidated version of 1 January 1986 (`01972L0221-19860101`), retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/01972L0221-19860101>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used; the Annex lists the variables.

## Provisions modelled

* Art. 1: the survey of a data year is carried out the following year, the first collection
  (1974) relating to 1973, and the survey year proved always after the data year.
* Art. 2: the twenty-person coverage threshold, proved on both sides (19 refused, 20 covered),
  the five-yearly extension to smaller undertakings, and sampling allowed only below the
  threshold.
* Art. 3: the statistical units, the local unit only for regional statistics, proved by length
  and membership.
* Art. 4: undertakings of 100 persons or more report every Annex variable, those of 20 to 99
  only four of them, the 99/100 boundary proved, and one of the four proved always required.
* Art. 8: addressed to the Member States.

## Assumptions and readings

* Employees are a natural number; the NACE classification (Art. 2, Art. 3) is an external
  classification, not modelled.
* Not modelled: Art. 5 (transmission of results, three-digit breakdown, statistical secrecy),
  Art. 6 (reduction of processing time), Art. 7 (costs borne by national budgets).
-/

namespace EuLaw.Statistics.IndustrialActivitySurveys

open EuLaw.Time

/-! ## Art. 1: the survey years -/

/-- Art. 1: the survey of a data year is carried out the following year. -/
def surveyYear (dataYear : Nat) : Nat :=
  dataYear + 1

/-- The first collection, in 1974, relates to 1973. -/
theorem first_collection : surveyYear 1973 = 1974 := rfl

/-- A survey comes after the year it covers. -/
theorem dataYear_lt_surveyYear (y : Nat) : y < surveyYear y := by
  unfold surveyYear
  omega

/-! ## Art. 2: coverage -/

/-- Art. 2: the coverage threshold, twenty persons employed. -/
def coverageThreshold : Nat := 20

/-- Art. 2: undertakings employing twenty or more persons are covered. -/
def covered (employees : Nat) : Bool :=
  decide (coverageThreshold ≤ employees)

/-- Nineteen persons are not covered. -/
theorem nineteen_not_covered : covered 19 = false := by decide

/-- Twenty are. -/
theorem twenty_covered : covered 20 = true := by decide

/-- Art. 2: at least once every five years the surveys extend to smaller undertakings. -/
def extensionPeriodYears : Nat := 5

theorem extension_positive : 0 < extensionPeriodYears := by decide

/-- Art. 2: below the threshold, surveys may be carried out by sampling. -/
def samplingAllowed (employees : Nat) : Bool :=
  !covered employees

theorem sampling_allowed_below : samplingAllowed 19 = true := by decide

theorem sampling_not_the_rule_above : samplingAllowed 20 = false := by decide

/-! ## Art. 3: statistical units -/

/-- The statistical units of Art. 3. -/
inductive StatisticalUnit where
  | undertaking
  | economicActivityUnit
  | localUnit
  deriving DecidableEq, Repr

/-- Art. 3: the local unit is added only where regional statistics are concerned. -/
def statisticalUnits (regional : Bool) : List StatisticalUnit :=
  if regional then [.undertaking, .economicActivityUnit, .localUnit]
  else [.undertaking, .economicActivityUnit]

/-- Two units for national statistics. -/
theorem national_units_length : (statisticalUnits false).length = 2 := rfl

/-- Three for regional statistics. -/
theorem regional_units_length : (statisticalUnits true).length = 3 := rfl

/-- The local unit is a unit only in the regional case. -/
theorem local_unit_only_regional :
    StatisticalUnit.localUnit ∈ statisticalUnits true ∧
      StatisticalUnit.localUnit ∉ statisticalUnits false :=
  ⟨by decide, by decide⟩

/-! ## Art. 4: the variables recorded -/

/-- A variable of the Annex to the Directive. -/
inductive Variable where
  | personsEmployed
  | turnover
  | grossWages
  | purchases
  | other
  deriving DecidableEq, Repr

/-- Art. 4: undertakings of 100 persons or more report every Annex variable. -/
def fullReporting (employees : Nat) : Bool :=
  decide (100 ≤ employees)

/-- Art. 4: undertakings of 20 to 99 persons report only the number of persons employed,
    turnover, gross wages and salaries and purchases of raw materials, intermediate products
    and industrial services; the others report everything. -/
def variableRequired (employees : Nat) (v : Variable) : Bool :=
  fullReporting employees ||
    (v == .personsEmployed || v == .turnover || v == .grossWages || v == .purchases)

/-- At 99 persons a fifth variable is not required. -/
theorem ninety_nine_limited : variableRequired 99 .other = false := by decide

/-- At 100 it is. -/
theorem hundred_full : variableRequired 100 .other = true := by decide

/-- Turnover is required at every size. -/
theorem turnover_always (e : Nat) : variableRequired e .turnover = true := by
  unfold variableRequired
  cases fullReporting e <;> rfl

/-! ## Art. 8: addressees -/

/-- Art. 8: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

/-! ## Art. 5: forwarding the results -/

/-- Art. 5: results go to the Commission every year, broken down by three-digit NACE heading,
    except information under national statistical secrecy. -/
def nacedigits : Nat := 3

def forwarded (secret : Bool) : Bool := !secret

theorem secret_kept : forwarded true = false := rfl

/-- Art. 5: a Member State using another nomenclature must transpose its results into NACE. -/
def transpositionNeeded (usesNace : Bool) : Bool := !usesNace

theorem other_nomenclature_transposed : transpositionNeeded false = true := rfl

/-! ## Art. 6: speed -/

/-- Art. 6: the Member States keep the processing time to a minimum; a shorter processing time
    is always preferred. -/
def faster (a b : Nat) : Bool := decide (a < b)

theorem six_months_faster_than_nine : faster 6 9 = true := by decide

/-! ## Art. 7: costs -/

/-- Art. 7: the national budgets bear the cost of the surveys, not the Community budget. -/
inductive Payer where
  | nationalBudget | communityBudget
  deriving DecidableEq, Repr

def surveyPayer : Payer := .nationalBudget

theorem not_community : surveyPayer ≠ .communityBudget := by decide

end EuLaw.Statistics.IndustrialActivitySurveys
