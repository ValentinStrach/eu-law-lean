import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The Irish language derogation: Council Regulation (EU, Euratom) 2015/2264

Source: Council Regulation (EU, Euratom) 2015/2264 of 3 December 2015 extending and phasing
out the temporary derogation measures from Regulation No 1 of 15 April 1958 determining the
languages to be used by the European Economic Community and Regulation No 1 of 15 April 1958
determining the languages to be used by the European Atomic Energy Community introduced by
Regulation (EC) No 920/2005, OJ L 322, 8.12.2015, p. 1, ELI
<http://data.europa.eu/eli/reg/2015/2264/oj>, version 32015R2264 (unamended, no consolidated
version), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the derogation of Regulation 920/2005 is extended for five years from 1 January
  2017; it does not apply to Regulations adopted jointly by the European Parliament and the
  Council from the start, and to the categories of the Annex from their respective dates.
* Art. 2: the Irish authorities and the Commission monitor the recruitment of Irish-language
  personnel, the Commission reports to the Council no later than October 2019, and the Council
  may revise the Annex dates under Art. 342.
* Art. 3: the Commission reports no later than June 2021 on the capacity to apply the
  language Regulations without derogation as of 1 January 2022.
* Art. 4: in the absence of a Council Regulation stating otherwise, the derogation ceases on
  1 January 2022.
* Art. 5: Article 3 of Regulation 920/2005 is deleted.
* Annex: the phase-out dates of the eight act categories: EP and Council Directives from 1
  January 2017, EP and Council Decisions from 2018, Council acts from 2020, Commission acts
  from 2021.
* Art. 6: entry into force on the publication day (OJ of 8 December 2015), application from
  1 January 2017.

Assumptions:
- The "No later than 1 January" dates of the Annex are read as the derogation ceasing for the
  category on that date.

Not covered: the content of Regulation 920/2005 beyond the deletion of its Art. 3.
-/

namespace EuLaw.Institutions.IrishDerogation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The extension and the phase-out (Arts. 1 to 4 and Annex) -/

/-- Art. 1: the extension runs from 1 January 2017. -/
def extensionStart : Date := ⟨2017, 1, 1⟩

/-- Art. 1: five years. -/
def extensionYears : Nat := 5

/-- Arts. 1 and 4: the end of the five-year extension is 1 January 2022, which is where
    Art. 4 puts the cessation in the absence of a prolonging Regulation. -/
def derogationCessation : Date := ⟨2022, 1, 1⟩

/-- Art. 1: the extension start comes before the cessation. -/
theorem extension_ordered : extensionStart.toDays < derogationCessation.toDays := by decide

/-- Art. 1 and Annex: the categories of acts whose phase-out is dated, by adopter and form. -/
inductive ActCategory where
  /-- Directives adopted by the European Parliament and the Council. -/
  | epcDirective
  /-- Decisions adopted by the European Parliament and the Council. -/
  | epcDecision
  /-- Directives adopted by the Council which are addressed to all Member States. -/
  | councilDirective
  /-- Regulations adopted by the Council. -/
  | councilRegulation
  /-- Decisions adopted by the Council which do not specify to whom they are addressed. -/
  | councilDecisionUnaddressed
  /-- Regulations adopted by the Commission. -/
  | commissionRegulation
  /-- Directives adopted by the Commission which are addressed to all Member States. -/
  | commissionDirective
  /-- Decisions adopted by the Commission which do not specify to whom they are addressed. -/
  | commissionDecisionUnaddressed
  deriving DecidableEq, Repr

/-- Annex: the eight categories. -/
def categories : List ActCategory :=
  [.epcDirective, .epcDecision, .councilDirective, .councilRegulation,
    .councilDecisionUnaddressed, .commissionRegulation, .commissionDirective,
    .commissionDecisionUnaddressed]

/-- Annex: eight categories. -/
theorem category_count : categories.length = 8 := rfl

/-- Annex: no later than 1 January of which year the derogation ceases for the category. -/
def phaseOutDate : ActCategory → Date
  | .epcDirective => ⟨2017, 1, 1⟩
  | .epcDecision => ⟨2018, 1, 1⟩
  | .councilDirective => ⟨2020, 1, 1⟩
  | .councilRegulation => ⟨2020, 1, 1⟩
  | .councilDecisionUnaddressed => ⟨2020, 1, 1⟩
  | .commissionRegulation => ⟨2021, 1, 1⟩
  | .commissionDirective => ⟨2021, 1, 1⟩
  | .commissionDecisionUnaddressed => ⟨2021, 1, 1⟩

/-- Annex: every category phases out strictly before the final cessation of Art. 4. -/
theorem phaseOut_before_cessation (c : ActCategory) :
    (phaseOutDate c).toDays < derogationCessation.toDays := by
  cases c <;> decide

/-- Annex: the EP and Council categories go first, then the Council's own, then the
    Commission's. -/
theorem category_order :
    (phaseOutDate .epcDirective).toDays < (phaseOutDate .epcDecision).toDays ∧
      (phaseOutDate .epcDecision).toDays < (phaseOutDate .councilRegulation).toDays ∧
        (phaseOutDate .councilRegulation).toDays < (phaseOutDate .commissionRegulation).toDays := by
  decide

/-- Art. 1: Regulations adopted jointly by the European Parliament and the Council are not
    covered by the extension and are drafted in Irish without delay. -/
def derogationAppliesToJointRegulation (adoptedJointly : Bool) : Bool :=
  !adoptedJointly

/-- Art. 1: a jointly adopted Regulation escapes the derogation. -/
theorem joint_no_derogation : derogationAppliesToJointRegulation true = false := by decide

/-- Art. 2: the Commission reports on the gradual reduction no later than October 2019. -/
def progressReportLimit : Date := ⟨2019, 10, 31⟩

/-- Art. 3: the Commission reports on the capacity for the full application no later than
    June 2021. -/
def capacityReportLimit : Date := ⟨2021, 6, 30⟩

/-- Arts. 2 and 3: the capacity report follows the progress report. -/
theorem reports_ordered : progressReportLimit.toDays < capacityReportLimit.toDays := by decide

/-- Art. 3: the capacity report lands before the cessation of Art. 4. -/
theorem report_before_cessation : capacityReportLimit.toDays < derogationCessation.toDays := by
  decide

/-- Art. 5: the deleted Article of Regulation (EC) No 920/2005. -/
def deletedArticle : Nat := 3

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: publication in the OJ on 8 December 2015. -/
def published : Date := ⟨2015, 12, 8⟩

/-- Art. 6: entry into force on the date of publication, under the Official Journal model. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 6: entry into force is the publication day. -/
theorem entry_eq : entryDate = published := by
  decide

/-- Art. 6: the Regulation applies from 1 January 2017, the start of the extension. -/
def applicationDate : Date := ⟨2017, 1, 1⟩

/-- Art. 6: the application start is the extension start. -/
theorem application_is_extension_start : applicationDate = extensionStart := rfl

/-- Art. 6: application follows entry into force by more than a year. -/
theorem entry_before_application : entryDate.toDays < applicationDate.toDays := by decide

end EuLaw.Institutions.IrishDerogation
