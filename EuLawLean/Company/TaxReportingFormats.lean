import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Common template and electronic reporting formats for the income tax report:
Commission Implementing Regulation (EU) 2024/2952

Source: Commission Implementing Regulation (EU) 2024/2952 of 29 November 2024 laying
down a common template and electronic reporting formats for the application of
Directive 2013/34/EU of the European Parliament and of the Council as regards the report
on income tax information, OJ L 2024/2952, 2.12.2024, ELI
<http://data.europa.eu/eli/reg_impl/2024/2952/oj>, original text, retrieved from CELLAR.
Adopted under Art. 48c(4) of Directive 2013/34/EU.

Checked figures and rules:
* Art. 1: the common template and electronic formats for the report on income tax
  information, referred to in Art. 48c(4) of Directive 2013/34/EU.
* Art. 2: four definitions: the report on income tax information (Arts. 48b(1), 48c(2)
  and (3)), the core taxonomy (table 2 of Annex IV plus four linkbases: presentation,
  calculation, label and definition), the XHTML format and Inline XBRL.
* Art. 3: the template of Annex I binds undertakings.
* Art. 4(1): the XHTML format with Inline XBRL markup (Annex II) and the mark-up with the
  core taxonomy elements of table 2 of Annex IV (Annex III requirements) are mandatory;
  Art. 4(2): the elements of table 3 are optional.
* Art. 5: application to financial years starting on or after 1 January 2025.
* Art. 6: entry into force on the twentieth day following publication (OJ of
  2 December 2024, so 22 December 2024).

Assumptions: none. Not modelled: the content of the Annexes, the template fields and the
taxonomy elements.
-/

namespace EuLaw.Company.TaxReportingFormats

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Subject matter and definitions (Arts. 1 and 2) -/

/-- Art. 2: the four defined notions. -/
inductive Notion where
  /-- The report on income tax information. -/
  | report
  /-- The core taxonomy. -/
  | coreTaxonomy
  /-- The XHTML format. -/
  | xhtml
  /-- Inline XBRL. -/
  | inlineXbrl
  deriving DecidableEq, Repr

/-- Art. 2: four notions. -/
def notions : List Notion := [.report, .coreTaxonomy, .xhtml, .inlineXbrl]

/-- Art. 2: four. -/
theorem notion_count : notions.length = 4 := rfl

/-- Art. 2(2): the four linkbases of the core taxonomy. -/
def linkbases : List String := ["presentation", "calculation", "label", "definition"]

/-- Art. 2(2): four linkbases. -/
theorem linkbase_count : linkbases.length = 4 := rfl

/-- Art. 2(2): the taxonomy elements themselves are table 2 of Annex IV, a separate source from the linkbases. -/
theorem elements_not_linkbase : "table 2 of Annex IV" ∉ linkbases := by decide

/-! ## Template and formats (Arts. 3 and 4) -/

/-- Art. 4: the mandatory electronic formats: XHTML with Inline XBRL markup. -/
def mandatoryFormats : List String := ["XHTML", "Inline XBRL"]

/-- Art. 4(1): two mandatory formats. -/
theorem formats_count : mandatoryFormats.length = 2 := rfl

/-- Art. 4: the two tables of Annex IV. -/
inductive TaxonomyTable where
  /-- Table 2: the mark-up is mandatory. -/
  | table2
  /-- Table 3: the mark-up is optional. -/
  | table3
  deriving DecidableEq, Repr

/-- Art. 4(1)(b) and (2): whether the mark-up with a table's elements is obligatory. -/
def markUpObligatory : TaxonomyTable → Bool
  | .table2 => true
  | .table3 => false

/-- Art. 4(2): the table 3 mark-up is not obligatory. -/
theorem table3_optional : markUpObligatory .table3 = false := rfl

/-- Art. 4(1)(b): the table 2 mark-up is. -/
theorem table2_obligatory : markUpObligatory .table2 = true := rfl

/-- Art. 3 and Art. 4: the four annexes, the template, the XBRL specifications, the
    filing requirements and the taxonomy. -/
def annexRoles : List (String × String) :=
  [("I", "common template"), ("II", "XBRL specifications"),
   ("III", "mark-up and filing requirements"), ("IV", "core taxonomy")]

/-- The four annexes. -/
theorem annex_count : annexRoles.length = 4 := rfl

/-- Every annex has a role. -/
theorem annex_roles :
    annexRoles.map (·.2) =
      ["common template", "XBRL specifications", "mark-up and filing requirements",
       "core taxonomy"] := rfl

/-! ## Transitions and entry into force (Arts. 5 and 6) -/

/-- Art. 5: the Regulation applies to financial years starting on or after 1 January
    2025. -/
def appliesFromFinancialYear : Date := ⟨2025, 1, 1⟩

/-- Art. 5: whether a financial year starting on a date is covered. -/
def yearCovered (start : Date) : Bool := decide (appliesFromFinancialYear.toDays ≤ start.toDays)

/-- Art. 5: the year starting on 1 January 2025 is covered. -/
theorem covered_2025 : yearCovered ⟨2025, 1, 1⟩ = true := by decide

/-- Art. 5: the year starting on 31 December 2024 is not. -/
theorem not_covered_2024 : yearCovered ⟨2024, 12, 31⟩ = false := by decide

/-- Art. 6: publication in the Official Journal on 2 December 2024. -/
def published : Date := ⟨2024, 12, 2⟩

/-- Art. 6: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 6: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 6: the Regulation entered into force on 22 December 2024. -/
theorem entry_eq : entryDate = ⟨2024, 12, 22⟩ := by decide

/-- Arts. 5 and 6: the first covered financial year starts after entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFromFinancialYear.toDays := by
  decide

end EuLaw.Company.TaxReportingFormats
