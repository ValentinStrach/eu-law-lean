import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Quality reports for European statistics on persons and households:
Commission Implementing Regulation (EU) 2019/2180

Source: Commission Implementing Regulation (EU) 2019/2180 of 16 December 2019 specifying the
detailed arrangements and content for the quality reports pursuant to Regulation (EU)
2019/1700 of the European Parliament and of the Council, OJ L 330, 20.12.2019, p. 8, ELI
<http://data.europa.eu/eli/reg_impl/2019/2180/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation lays down the arrangements for the quality reports and their
  content, including the method for assessing compliance with the precision requirements, on
  the data transmitted under Regulation 2019/1700.
* Art. 2: the ten defined terms, among them non-response (unit and item), eligible and
  ineligible units, net and gross sample, sampling and non-sampling error, substitution,
  imputation and proxy interview. The gross sample is the eligible units (net sample and
  non-response units) plus the ineligible units.
* Art. 3: the quality reports follow the Annex criteria and concepts and must refer to any
  instance where the criteria were not complied with, the concepts were not correctly
  applied, or both.
* Art. 4: Eurostat assesses precision non-compliance on six factors (magnitude and
  frequency, prompt rectification, indirect mitigation, Member State control, persistence
  over rounds, approved corrective action plan).
* Art. 5: the reports are transmitted under the technical standards of Eurostat, through the
  single entry point.
* Art. 6: entry into force on the twentieth day following publication: published on
  20 December 2019, in force on 9 January 2020.

Assumptions: none. Not modelled: the Annex quality criteria and statistical concepts in
detail, which are recorded as data only.
-/

namespace EuLaw.Statistics.QualityReports

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 2) -/

/-- Art. 2(2)(a) and (b): the kinds of non-response, unit (no data about a population unit)
    and item (no data for a survey variable). -/
inductive NonResponseKind where
  | unit
  | item
  deriving DecidableEq, Repr

/-- The two kinds are distinct. -/
theorem nonResponseKinds_distinct : NonResponseKind.unit ≠ NonResponseKind.item := by decide

/-- Art. 2: the ten terms defined. -/
def definedTerms : List String :=
  ["proxy interview", "non-response", "sampling error", "non-sampling error",
   "substitution", "eligible units", "ineligible units", "net sample", "gross sample",
   "imputation"]

/-- Ten definitions. -/
theorem definedTerms_count : definedTerms.length = 10 := rfl

/-- They are distinct terms. -/
theorem definedTerms_distinct : definedTerms.eraseDups.length = 10 := by decide

/-- Art. 2(8) and (9): the gross (initial) sample is the eligible units (net sample and
    non-response units) plus the ineligible units. -/
def grossSample (netSample nonResponse ineligibleUnits : Nat) : Nat :=
  netSample + nonResponse + ineligibleUnits

/-- The net sample is part of the gross sample. -/
theorem netSample_le_gross (net nonResp inelig : Nat) :
    net ≤ grossSample net nonResp inelig := by
  unfold grossSample; omega

/-- So are the non-response units. -/
theorem nonResponse_le_gross (net nonResp inelig : Nat) :
    nonResp ≤ grossSample net nonResp inelig := by
  unfold grossSample; omega

/-- The eligible units are contained in the gross sample, the ineligible ones making the rest. -/
theorem eligible_le_gross (net nonResp inelig : Nat) :
    net + nonResp ≤ grossSample net nonResp inelig := by
  unfold grossSample; omega

/-- A larger net sample gives a larger gross sample. -/
theorem grossSample_mono {a b : Nat} (h : a ≤ b) (nr i : Nat) :
    grossSample a nr i ≤ grossSample b nr i := by
  unfold grossSample; omega

/-! ## Quality reports (Art. 3) -/

/-- Art. 3: a quality report must refer to any instance where the quality criteria were not
    complied with, the statistical concepts were not correctly applied, or both. -/
def mustDisclose (criteriaNotMet conceptsMisapplied : Bool) : Bool :=
  criteriaNotMet || conceptsMisapplied

/-- Non-compliance alone must be disclosed. -/
theorem disclose_criteria : mustDisclose true false = true := rfl

/-- Misapplied concepts alone must be disclosed. -/
theorem disclose_concepts : mustDisclose false true = true := rfl

/-- Nothing to disclose when neither occurs. -/
theorem nothing_to_disclose : mustDisclose false false = false := rfl

/-! ## Assessment of precision non-compliance (Art. 4) -/

/-- Art. 4: the six factors of the assessment. -/
def assessmentFactors : List String :=
  ["magnitude and frequency", "prompt rectification", "indirect mitigation",
   "control by the Member State", "persistence over rounds", "corrective action plan"]

/-- Six factors. -/
theorem assessmentFactor_count : assessmentFactors.length = 6 := rfl

/-- They are distinct. -/
theorem assessmentFactor_distinct : assessmentFactors.eraseDups.length = 6 := by decide

/-- Persistence during successive rounds is one of the assessed factors (Art. 4). -/
theorem persistence_assessed : "persistence over rounds" ∈ assessmentFactors := by decide

/-- A corrective action plan is assessed too (Art. 4). -/
theorem actionPlan_assessed : "corrective action plan" ∈ assessmentFactors := by decide

/-! ## Transmission (Art. 5) -/

/-- Art. 5: the reports travel under the technical standards of Eurostat, through the single
    entry point. -/
def transmissionRequirements : List String := ["technical standards", "single entry point"]

/-- Two requirements. -/
theorem transmission_count : transmissionRequirements.length = 2 := rfl

/-! ## Entry into force (Art. 6) -/

/-- Published on 20 December 2019 (OJ L 330). -/
def published : Date := ⟨2019, 12, 20⟩

/-- Art. 6: the twentieth day following publication, the Treaty default. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- Twenty days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The date of entry into force. -/
def entryDate : Date := entryOn published

/-- In force on 9 January 2020. -/
theorem entryDate_eq : entryDate = ⟨2020, 1, 9⟩ := by decide

/-- Entry follows publication. -/
theorem published_lt_entry : published.toDays < entryDate.toDays := by decide

/-- Art. 6: binding and directly applicable, so no transposition is needed in any Member
    State. -/
def needsTransposition (_memberState : String) : Bool := false

/-- No Member State needs to transpose it. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Statistics.QualityReports
