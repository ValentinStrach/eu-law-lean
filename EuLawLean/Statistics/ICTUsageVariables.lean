import EuLawLean.Institutions.OfficialJournal

/-!
# Variables of the ICT usage statistics: Delegated Regulation (EU) 2020/1432

Source: Commission Delegated Regulation (EU) 2020/1432 of 14 July 2020 supplementing Regulation
(EU) 2019/1700 by specifying the number and titles of the variables for the use of information
and communication technologies statistics domain for reference year 2021,
OJ L 331, 12.10.2020, p. 4, ELI <http://data.europa.eu/eli/reg_del/2020/1432/oj>, original text
32020R1432 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the number and titles of the variables of the ICT domain for reference year 2021 are
  those of the Annex.
* Annex: 15 mandatory technical variables and 2 optional technical variables, the NUTS 1 region
  being mandatory and the NUTS 2 and NUTS 3 regions optional, with identifiers such as REFYEAR,
  INTDATE, STRATUM_ID, PSU, HH_ID, IND_ID, HH_REF_ID, HH_WGHT, IND_WGHT, TIME, INT_TYPE and
  COUNTRY.
* Art. 2: entry into force on the twentieth day following publication.

Assumptions: the variable list is Annex data, represented by the counts and the NUTS example.
-/

namespace EuLaw.Statistics.ICTUsageVariables

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Reference year (Art. 1) -/

/-- Art. 1: the reference year of the variables. -/
def referenceYear : Nat := 2021

/-! ## Technical variables (Annex) -/

/-- Annex: 15 mandatory technical variables. -/
def mandatoryTechnical : Nat := 15

/-- Annex: 2 optional technical variables. -/
def optionalTechnical : Nat := 2

/-- Annex: 17 technical variables in total. -/
theorem technical_total : mandatoryTechnical + optionalTechnical = 17 := rfl

/-- Annex: the optional ones are the minority. -/
theorem optional_minority : optionalTechnical < mandatoryTechnical := by decide

/-- Annex: the NUTS region variable is mandatory at level 1 and optional at levels 2 and 3. -/
def nutsOptional (level : Nat) : Bool := decide (2 ≤ level)

/-- NUTS 1 is mandatory. -/
theorem nuts1_mandatory : nutsOptional 1 = false := by decide

/-- NUTS 2 is optional. -/
theorem nuts2_optional : nutsOptional 2 = true := by decide

/-- NUTS 3 is optional. -/
theorem nuts3_optional : nutsOptional 3 = true := by decide

/-- Annex: the identifiers of the technical variables read in the Annex. -/
def technicalIdentifiers : List String :=
  ["REFYEAR", "INTDATE", "STRATUM_ID", "PSU", "HH_ID", "IND_ID", "HH_REF_ID", "HH_WGHT",
   "IND_WGHT", "TIME", "INT_TYPE", "COUNTRY", "GEO_NUTS1", "GEO_NUTS2", "GEO_NUTS3"]

/-- Annex: fifteen identifiers are read, the list not being asserted to be the complete Annex. -/
theorem identifier_count : technicalIdentifiers.length = 15 := rfl

/-- Annex: the reference year is one of the variables. -/
theorem reference_year_listed : "REFYEAR" ∈ technicalIdentifiers := by decide

/-- Annex: the household and individual weights are both present. -/
theorem weights_listed : "HH_WGHT" ∈ technicalIdentifiers ∧ "IND_WGHT" ∈ technicalIdentifiers := by
  decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 2: entry into force in 2020 precedes the reference year. -/
theorem entry_before_reference :
    (entryDate ⟨2020, 10, 12⟩).toDays < (⟨2021, 12, 31⟩ : Date).toDays := by decide

end EuLaw.Statistics.ICTUsageVariables
