import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 3949/92: survey of labour costs

Source: Council Regulation (EEC) No 3949/92 of 21 December 1992 relating to the organization of
a survey of labour costs in industry and the services sector, OJ L 404, 31.12.1992, p. 7, ELI
<http://data.europa.eu/eli/reg/1992/3949/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R3949>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the survey of 1993 on accounting data of 1992, the survey year proved to be the
  data year plus one and always later than it.
* Art. 2: undertakings or local units of at least 10 employees, the boundary proved (9 not
  covered, 10 covered); the seven NACE sections and the three partial entries as data.
* Art. 4: the three recorded items (wage costs, staff, working hours) as data, counted and
  proved distinct.
* Art. 7: statistical purposes only, as a whitelist - statistics permitted, tax use and
  communication to third parties proved not.
* Art. 8: entry into force on 1 January 1993, the day after the OJ of 31 December 1992, proved
  to be exactly the first day of the survey year.

## Assumptions and readings

* NACE (Rev. 1) codes are strings; the classification is not modelled.
* Not modelled: the sampling design (Art. 2(2)), the questionnaire procedure (Arts. 3, 5), the
  transmission and breakdown (Art. 6).
-/

namespace EuLaw.Statistics.LabourCostSurvey1992

open EuLaw.Time

/-! ## Art. 1: the survey years -/

/-- Art. 1: the survey of a data year is carried out the following year. -/
def surveyYear (dataYear : Nat) : Nat :=
  dataYear + 1

/-- The 1993 survey relates to 1992. -/
theorem survey_of_1992 : surveyYear 1992 = 1993 := rfl

/-- A survey comes after the year it covers. -/
theorem dataYear_lt_surveyYear (y : Nat) : y < surveyYear y := by
  unfold surveyYear
  omega

/-! ## Art. 2: coverage -/

/-- The minimum size, ten employees. -/
def minimumEmployees : Nat := 10

/-- Art. 2(1): undertakings or local units with at least ten employees. -/
def covered (employees : Nat) : Bool :=
  decide (minimumEmployees ≤ employees)

/-- Nine employees are not covered. -/
theorem nine_not_covered : covered 9 = false := by decide

/-- Ten are. -/
theorem ten_covered : covered 10 = true := by decide

/-- The NACE sections of Art. 2(1). -/
def naceSections : List String := ["C", "D", "E", "F", "G", "H", "K"]

theorem naceSections_length : naceSections.length = 7 := rfl

/-- Manufacturing is covered. -/
theorem manufacturing_covered : "D" ∈ naceSections := by decide

/-- Agriculture is not. -/
theorem agriculture_not_covered : "A" ∉ naceSections := by decide

/-- The partial entries: divisions 65 and 66 of J, group 63.3 of I. -/
def partialEntries : List (String × String) := [("65", "J"), ("66", "J"), ("63.3", "I")]

theorem partialEntries_length : partialEntries.length = 3 := rfl

/-! ## Art. 4: the recorded items -/

/-- Art. 4: wage costs, staff and working hours. -/
inductive Item where
  | wageCosts
  | staff
  | workingHours
  deriving DecidableEq, Repr

/-- Art. 4, in the order of the text. -/
def items : List Item := [.wageCosts, .staff, .workingHours]

theorem items_length : items.length = 3 := rfl

theorem items_nodup : items.Nodup := by decide

/-! ## Art. 7: statistical purposes only -/

/-- What the information may be used for. -/
inductive Purpose where
  | statistics
  | taxation
  | thirdParties
  deriving DecidableEq, Repr

/-- Art. 7: statistical purposes only, no tax or other use, no communication to third
    parties. -/
def permitted : Purpose → Bool
  | .statistics => true
  | .taxation => false
  | .thirdParties => false

theorem statistics_permitted : permitted .statistics = true := rfl

theorem tax_not_permitted : permitted .taxation = false := rfl

theorem third_parties_not_permitted : permitted .thirdParties = false := rfl

/-! ## Art. 8: entry into force -/

/-- OJ L 404 of 31 December 1992. -/
def publication : Date := ⟨1992, 12, 31⟩

/-- Art. 8: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 1 January 1993. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1993, 1, 1⟩ := by decide

/-- That is exactly the first day of the survey year. -/
theorem entry_is_survey_year_start : entryOn publication = ⟨surveyYear 1992, 1, 1⟩ := by decide

/-! ## Art. 3: employers' duty -/

/-- Art. 3: employers of sampled undertakings or local units give the information from the
    1992 accounting data. -/
def accountingYear : Nat := 1992

def mustReply (inSample : Bool) : Bool := inSample

theorem sampled_reply : mustReply true = true := rfl

theorem not_sampled_free : mustReply false = false := rfl

/-! ## Art. 5: collection -/

/-- Art. 5(2): a reply complies only if truthful, complete and on time. -/
def replyCompliant (truthful complete onTime : Bool) : Bool := truthful && complete && onTime

theorem late_reply : replyCompliant true true false = false := rfl

/-- Art. 5(1): the national statistical offices collect; the Commission fixes the
    characteristics, definitions, dates and deadlines in cooperation with them. -/
def collector : String := "national statistical offices"

/-! ## Art. 6: processing and breakdown -/

/-- Art. 6(2): the three breakdowns of the results. -/
def breakdowns : List String := ["NACE Rev. 1 sector", "region", "size category"]

theorem breakdowns_count : breakdowns.length = 3 := rfl

/-- Art. 6(1): confidential data are forwarded too, under Regulation 1588/90. -/
def forwardedWithConfidential : Bool := true

end EuLaw.Statistics.LabourCostSurvey1992
