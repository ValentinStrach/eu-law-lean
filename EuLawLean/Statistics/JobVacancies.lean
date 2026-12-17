import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 453/2008: quarterly statistics on job vacancies

Source: Regulation (EC) No 453/2008 of the European Parliament and of the Council of 23 April
2008 on quarterly statistics on Community job vacancies, OJ L 145, 4.6.2008, p. 234, ELI
<http://data.europa.eu/eli/reg/2008/453/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R0453>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 12: entry into force on the twentieth day following publication, 24 June 2008 for the
  OJ of 4 June 2008.

## Provisions modelled

* Art. 1(2): business units with one employee or more, the boundary proved (0 refused,
  1 covered); the NACE sections excluded from the mandatory scope (households as employers,
  extraterritorial organisations) as data with membership proved, and agriculture, forestry and
  fishing as the optional section.
* Art. 4: data from business surveys, administrative data only if appropriate in terms of
  quality, neither source refused without one of the two grounds.
* Art. 5(2): the back data of at least four quarters preceding, totals by the first
  transmission and breakdowns at most one year later.
* Art. 6(1): the six quality assessment dimensions as data, counted and proved distinct.
* Art. 7(2): the feasibility study report within twelve months of the entry into force of the
  implementing measures, as a Regulation 1182/71 period.
* Art. 8(1): the Community financial contribution for the first three years of data
  collection.
* Art. 9(2), (3): the committee's votes, the chairman's proved not counted.
* Art. 12: entry into force on the twentieth day after publication, on 24 June 2008, proved by
  the shared offset lemma.

## Assumptions and readings

* NACE sections are the standard two-digit-letter codes (A for agriculture, T and U for the two
  excluded activities), as one-letter strings; the classification itself is not modelled.
* The reference dates (Art. 3), the transmission deadlines (Art. 5(1)) and the modalities of
  Arts. 6(3), 7(1) are left to committee procedures of Decision 1999/468, not modelled.
* Not modelled: Arts. 2 (definitions as concepts), 3, 10 (report), 11 (publication).
-/

namespace EuLaw.Statistics.JobVacancies

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1(2): the minimum size of a covered business unit, one employee. -/
def minimumEmployees : Nat := 1

/-- Art. 1(2): a unit is covered from one employee. -/
def coveredUnit (employees : Nat) : Bool :=
  decide (minimumEmployees ≤ employees)

/-- A unit without employees is not covered. -/
theorem no_employee_not_covered : coveredUnit 0 = false := by decide

/-- One employee is enough. -/
theorem one_employee_covered : coveredUnit 1 = true := by decide

/-- The NACE sections outside the mandatory scope: households as employers (T) and
    extraterritorial organisations (U). -/
def excludedSections : List String := ["T", "U"]

theorem excludedSections_length : excludedSections.length = 2 := rfl

/-- Households as employers are excluded. -/
theorem households_excluded : "T" ∈ excludedSections := by decide

/-- Manufacturing is not. -/
theorem manufacturing_not_excluded : "C" ∉ excludedSections := by decide

/-- Agriculture, forestry and fishing (A) is the optional section. -/
def optionalSections : List String := ["A"]

theorem agriculture_optional : "A" ∈ optionalSections := by decide

/-- Mining is not optional. -/
theorem mining_not_optional : "B" ∉ optionalSections := by decide

/-! ## Art. 4: sources -/

/-- Art. 4: business surveys, or another source such as administrative data when it is
    appropriate in terms of quality. -/
def sourceAllowed (businessSurvey qualityAppropriate : Bool) : Bool :=
  businessSurvey || qualityAppropriate

/-- A survey is always allowed. -/
theorem survey_allowed : sourceAllowed true false = true := rfl

/-- Administrative data are allowed when the quality is appropriate. -/
theorem administrative_if_quality : sourceAllowed false true = true := rfl

/-- Without either, no source. -/
theorem no_source_refused : sourceAllowed false false = false := rfl

/-! ## Art. 5(2): back data -/

/-- Art. 5(2): at least four quarters of back data. -/
def backDataQuarters : Nat := 4

/-- The totals come first, the breakdowns at most a year later. -/
def breakdownWindowMonths : Nat := 12

theorem breakdown_window : 0 < breakdownWindowMonths := by decide

/-! ## Art. 6(1): quality dimensions -/

/-- The quality assessment dimensions of Art. 6(1). -/
inductive QualityDimension where
  | relevance
  | accuracy
  | timelinessAndPunctuality
  | accessibilityAndClarity
  | comparability
  | coherence
  deriving DecidableEq, Repr

/-- Art. 6(1), in the order of the text. -/
def qualityDimensions : List QualityDimension :=
  [.relevance, .accuracy, .timelinessAndPunctuality, .accessibilityAndClarity, .comparability,
   .coherence]

theorem qualityDimensions_length : qualityDimensions.length = 6 := rfl

theorem qualityDimensions_nodup : qualityDimensions.Nodup := by decide

/-! ## Art. 7(2): feasibility study report -/

/-- Art. 7(2): the report within twelve months of the entry into force of the implementing
    measures (a Regulation 1182/71 period, holidays are a parameter). -/
def feasibilityReportDeadline (hol : List Date) (measuresEntry : Date) : Nat :=
  Reg1182_71.periodEnd hol measuresEntry (.months 12)

/-- The deadline never falls before twelve months after the measures. -/
theorem lastDay_le_feasibilityDeadline (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ feasibilityReportDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 12)

/-! ## Art. 8(1): financing -/

/-- Art. 8(1): the Community contribution is possible for the first three years of data
    collection. -/
def financedYears : Nat := 3

theorem financed_positive : 0 < financedYears := by decide

/-! ## Art. 9: committee -/

/-- Art. 9(2), (3): the votes of the Member States, the chairman not voting. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat :=
  memberStatesVotes

/-- The chairman's votes never count. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-! ## Art. 12: entry into force -/

/-- OJ L 145 of 4 June 2008. -/
def publication : Date := ⟨2008, 6, 4⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- Art. 12 is a twenty-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Regulation entered into force on 24 June 2008. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2008, 6, 24⟩ := by decide

/-! ## Art. 2: definitions -/

/-- Art. 2(1): a job vacancy is a paid post (new, unoccupied or about to become vacant) for
    which the employer actively seeks an outside candidate and intends to fill immediately or
    within a specific period. -/
def isVacancy (paidPost activeExternalSearch intendsToFill : Bool) : Bool :=
  paidPost && activeExternalSearch && intendsToFill

theorem internal_search_only : isVacancy true false true = false := rfl

theorem genuine_vacancy : isVacancy true true true = true := rfl

/-- Art. 2(2): an occupied post has an employee assigned. -/
def isOccupied (employeeAssigned : Bool) : Bool := employeeAssigned

/-- Job vacancy rate used to standardise (Art. 3(2)), in basis points:
    vacancies / (vacancies + occupied). -/
def vacancyRateBp (vacancies occupied : Nat) : Nat :=
  if vacancies + occupied = 0 then 0 else vacancies * 10000 / (vacancies + occupied)

theorem rate_example : vacancyRateBp 20 980 = 200 := by decide

/-! ## Art. 3: reference dates and seasonal adjustment -/

/-- Art. 3(3): quarterly data must be seasonally adjusted. -/
def seasonalAdjustmentRequired : Bool := true

/-- Art. 3(1): quarterly data, four reference quarters a year. -/
def quartersPerYear : Nat := 4

/-! ## Art. 10: implementation reports -/

/-- Art. 10: the first report by 24 June 2010, then every three years. -/
def reportDue (n : Nat) : Date := ⟨2010 + 3 * n, 6, 24⟩

theorem first_report : reportDue 0 = ⟨2010, 6, 24⟩ := rfl

theorem third_report : reportDue 2 = ⟨2016, 6, 24⟩ := rfl

theorem first_report_after_entry : entryOn publication < reportDue 0 := by decide

/-! ## Art. 11: publication -/

/-- Art. 11: Eurostat publishes the statistics quarterly, notably through EURES. -/
def publicationsPerYear : Nat := quartersPerYear

theorem quarterly_publication : publicationsPerYear = 4 := rfl

end EuLaw.Statistics.JobVacancies
