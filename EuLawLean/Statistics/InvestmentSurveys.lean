import EuLawLean.Time.Calendar

/-!
# Directive 64/475/EEC: coordinated annual surveys of investment in industry

Source: Council Directive 64/475/EEC of 30 July 1964 concerning co-ordinated annual surveys
of investment in industry, consolidated version of 1 January 1986 (`01964L0475-19860101`),
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/01964L0475-19860101>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used; the Annex carries the 1964 NICE
  nomenclature of industries.

## Provisions modelled

* Art. 1: the survey of a data year is carried out the following year, the first survey (for
  1964) in 1965, and the survey year proved always after the data year.
* Art. 2: small undertakings may be surveyed by random sampling while other undertakings are
  surveyed by census, the two methods proved distinct.
* Art. 3: the three investment categories (a) to (c) as data, counted and proved distinct, with
  the separate return for social investments.
* Art. 4: the results are forwarded broken down by industrial sector, subject to national
  statistical secrecy, both conditions proved necessary.
* Art. 5: addressed to the Member States.

## Assumptions and readings

* The NICE classification of the Annex is an external classification of industries: Art. 2
  refers to it and it is not modelled.
* Years are natural numbers.

## Assumptions

* Only the structure of the figures is modelled, not the amounts collected.
-/

namespace EuLaw.Statistics.InvestmentSurveys

open EuLaw.Time

/-! ## Art. 1: the survey years -/

/-- Art. 1: the survey of a data year is carried out the following year. -/
def surveyYear (dataYear : Nat) : Nat :=
  dataYear + 1

/-- The first survey, for 1964, was carried out in 1965. -/
theorem first_survey : surveyYear 1964 = 1965 := rfl

/-- A survey always comes after the year it covers. -/
theorem dataYear_lt_surveyYear (y : Nat) : y < surveyYear y := by
  unfold surveyYear
  omega

/-- Art. 1: a new Member State's first survey covers its accession year, carried out the year
    after. -/
theorem accession_survey_year (accessionYear : Nat) :
    surveyYear accessionYear = accessionYear + 1 := rfl

/-! ## Art. 2: sampling -/

/-- The two ways of surveying undertakings, Art. 2. -/
inductive SamplingMethod where
  | census
  | randomSample
  deriving DecidableEq, Repr

/-- Art. 2: small undertakings may be covered by random sampling, the others by census. -/
def surveyMethod (smallUndertaking : Bool) : SamplingMethod :=
  if smallUndertaking then .randomSample else .census

theorem small_undertakings_sampled : surveyMethod true = .randomSample := rfl

theorem other_undertakings_censused : surveyMethod false = .census := rfl

theorem methods_distinct : surveyMethod true ≠ surveyMethod false := by decide

/-! ## Art. 3: the recorded figures -/

/-- The three investment categories of Art. 3(a) to (c). -/
inductive InvestmentItem where
  | machineryPlantVehicles
  | constructionOfBuildings
  | purchaseOfBuildingsAndLand
  deriving DecidableEq, Repr

/-- Art. 3, in the order of the text. -/
def investmentItems : List InvestmentItem :=
  [.machineryPlantVehicles, .constructionOfBuildings, .purchaseOfBuildingsAndLand]

theorem investmentItems_length : investmentItems.length = 3 := rfl

theorem investmentItems_nodup : investmentItems.Nodup := by decide

/-- Art. 3: social investments are recorded in a separate return. -/
def socialInvestmentsSeparate : Bool := true

theorem social_return_separate : socialInvestmentsSeparate = true := rfl

/-! ## Art. 4: transmission of the results -/

/-- What a transmission of results needs under Art. 4. -/
structure Transmission where
  /-- The results are broken down by industrial sector. -/
  brokenDownBySector : Bool
  /-- National legislation on statistical secrecy permits it. -/
  secrecyPermits : Bool

/-- Art. 4: both are needed. -/
def mayForward (t : Transmission) : Bool :=
  t.brokenDownBySector && t.secrecyPermits

/-- Without the sector breakdown, nothing is forwarded. -/
theorem sector_required : mayForward ⟨false, true⟩ = false := rfl

/-- Without the secrecy clearance, nothing is forwarded. -/
theorem secrecy_required : mayForward ⟨true, false⟩ = false := rfl

/-- With both, the results go to the Commission. -/
theorem forwarded : mayForward ⟨true, true⟩ = true := rfl

/-! ## Art. 5: addressees -/

/-- Art. 5: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

end EuLaw.Statistics.InvestmentSurveys
