import EuLawLean.Institutions.OfficialJournal

/-!
# Additional indicators of the Erasmus+ monitoring framework: Delegated Regulation (EU)
2023/2710

Source: Commission Delegated Regulation (EU) 2023/2710 of 13 September 2023 supplementing
Regulation (EU) 2021/817 with provisions on the establishment of a monitoring and evaluation
framework for the Erasmus+ Programme, OJ L, 2023/2710, 5.12.2023, ELI
<http://data.europa.eu/eli/reg_del/2023/2710/oj>, original text 32023R2710 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Annex indicators supplement those of Annex II to Regulation 2021/817. They are
  measured annually for the Annex II indicators and for points 1 and 2 of the Annex (output and
  result indicators), while the impact indicators of point 3 are measured in the interim and
  final evaluations under Art. 24 of Regulation 2021/817.
* Annex: the quantitative indicators are disaggregated, where appropriate, by country, gender and
  type of action and activity.
* Annex, point 1: five output indicators are read, shares of activities and projects addressing
  digital transformation, inclusion and diversity, participation and civic engagement, and the
  number of less experienced organisations.
* Art. 2: entry into force on the twentieth day following publication.

Assumptions: the indicators themselves are data, the ones read are represented without asserting
the Annex to be exhausted.
-/

namespace EuLaw.Programmes.ErasmusIndicators

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Indicator groups and their measurement (Art. 1) -/

/-- The three groups of indicators of the Annex. -/
inductive Group where
  /-- Output indicators, point 1. -/
  | output
  /-- Result indicators, point 2. -/
  | result
  /-- Impact indicators, point 3. -/
  | impact
  deriving DecidableEq, Repr

/-- Art. 1: the groups are measured annually for the first two and in the evaluations for the
    impact ones. -/
def measuredAnnually : Group → Bool
  | .output => true
  | .result => true
  | .impact => false

/-- Art. 1: the output indicators are measured annually. -/
theorem output_annual : measuredAnnually .output = true := rfl

/-- Art. 1: the impact indicators are not. -/
theorem impact_not_annual : measuredAnnually .impact = false := rfl

/-- Art. 1: the impact indicators are measured in the interim and final evaluations. -/
def measuredInEvaluation (_evaluation : String) : Bool := true

/-- Art. 1: there are two kinds of evaluation, interim and final. -/
def evaluations : List String := ["interim", "final"]

/-- Art. 1: two evaluations are provided. -/
theorem evaluation_count : evaluations.length = 2 := rfl

/-- Art. 1 and Art. 24 of Regulation 2021/817: the impact indicators are attached to the
    evaluation article. -/
def evaluationArticle : Nat := 24

/-- The evaluation is governed by Art. 24 of Regulation 2021/817. -/
theorem evaluation_art24 : evaluationArticle = 24 := rfl

/-! ## Output indicators (Annex, point 1) -/

/-- The output indicators read from the Annex. -/
def outputIndicators : List String :=
  ["share of activities addressing digital transformation (KA1)",
   "share of projects addressing inclusion and diversity (KA2)",
   "share of projects addressing digital transformation (KA2)",
   "share of projects addressing participation and civic engagement (KA2)",
   "number of less experienced organisations (KA1 and KA2)"]

/-- Five output indicators are read. -/
theorem output_count : outputIndicators.length = 5 := rfl

/-- A share indicator is a proportion, a number indicator a count. -/
inductive Measure where
  /-- A share. -/
  | share
  /-- A count. -/
  | count
  deriving DecidableEq, Repr

/-- The kind of the first and of the fifth output indicators. -/
def measureOf : String → Measure
  | "share of activities addressing digital transformation (KA1)" => .share
  | "number of less experienced organisations (KA1 and KA2)" => .count
  | _ => .share

/-- The digital transformation indicator is a share. -/
theorem digital_share : measureOf "share of activities addressing digital transformation (KA1)" = .share := rfl

/-- The less experienced organisations indicator is a count. -/
theorem organisations_count : measureOf "number of less experienced organisations (KA1 and KA2)" = .count := rfl

/-- The two kinds differ. -/
theorem measures_differ : measureOf "share of activities addressing digital transformation (KA1)" ≠ measureOf "number of less experienced organisations (KA1 and KA2)" := by decide

/-! ## Disaggregation (Annex) -/

/-- The dimensions of the disaggregation. -/
def disaggregationDimensions : List String := ["country", "gender", "type of action and activity"]

/-- Three dimensions are listed. -/
theorem dimension_count : disaggregationDimensions.length = 3 := rfl

/-- A share of participants never exceeds the whole. -/
def shareValid (part whole : Nat) : Bool := decide (part ≤ whole)

/-- A share of 5 in 10 is valid. -/
theorem share_ok : shareValid 5 10 = true := by decide

/-- A share of 11 in 10 is not. -/
theorem share_too_large : shareValid 11 10 = false := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Programmes.ErasmusIndicators
