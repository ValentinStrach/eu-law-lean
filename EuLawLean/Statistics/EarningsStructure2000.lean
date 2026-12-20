import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Regulation (EC) No 1916/2000: structure of earnings statistics

Source: Commission Regulation (EC) No 1916/2000 of 8 September 2000 on implementing Council
Regulation (EC) No 530/1999 concerning structural statistics on earnings and on labour costs as
regards the definition and transmission of information on structure of earnings, OJ L 229,
9.9.2000, p. 3, <https://eur-lex.europa.eu/eli/reg/2000/1916/oj>, consolidated version
02000R1916-20260101, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02000R1916-20260101>) on 18 December 2026.

Checked figures and rules:
* Art. 1: Member States provide the information on the variables listed in Annex I, with the
  definitions of Annex II.
* Art. 2: the technical format for transmission is laid down in Annex III.
* Art. 3: entry into force on the twentieth day following publication (OJ of 9 September 2000).
* Annex I: the variables are grouped in four parts: information about the local unit (1),
  individual characteristics of each employee (2), working periods (3) and earnings (4). Some
  variables are marked optional, for example 1.6, 1.7, 2.4, 2.9, 3.4 and 4.1.2.
* Annex I also refers to the NACE, ISCO-08 and ISCED 2011 classifications (as amended).

Assumptions and readings:
* Only the four Annex I groups and a sample of the optional markers are modelled; the full
  variable list, the Annex II definitions and the Annex III format are not.
* The optional markers are read from the text of the variables listed above.
-/

namespace EuLaw.Statistics.EarningsStructure2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Annex I: the four groups -/

/-- Annex I: the four groups of variables. -/
inductive VariableGroup where
  | localUnit
  | individualCharacteristics
  | workingPeriods
  | earnings
  deriving DecidableEq, Repr

/-- Annex I: the four groups in order. -/
def variableGroups : List VariableGroup :=
  [.localUnit, .individualCharacteristics, .workingPeriods, .earnings]

theorem variableGroups_count : variableGroups.length = 4 := rfl

theorem variableGroups_distinct : variableGroups.eraseDups.length = 4 := by decide

/-- Annex I: the classifications referred to (NACE, ISCO-08, ISCED 2011). -/
def classifications : List String := ["NACE", "ISCO-08", "ISCED 2011"]

theorem classifications_count : classifications.length = 3 := rfl

/-- Annex I: the sampled variable codes marked optional. -/
def optionalCodes : List String := ["1.6", "1.7", "2.4", "2.9", "3.4", "4.1.2"]

theorem optionalCodes_count : optionalCodes.length = 6 := rfl

theorem optionalCodes_distinct : optionalCodes.eraseDups.length = 6 := by decide

/-- Annex I: whether a variable is marked optional. -/
def isOptional (code : String) : Bool :=
  decide (code ∈ optionalCodes)

theorem mandatory_variable_not_optional : isOptional "2.1" = false := by decide

theorem optional_variable_marked : isOptional "2.9" = true := by decide

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ reference ("L 229, 09/09/2000"). -/
def publicationDate : Date := ⟨2000, 9, 9⟩

/-- Art. 3: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 3: entry into force is 20 days after publication. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 3: the entry date is 29 September 2000. -/
theorem entry_is_september : entryDate.toDays = (⟨2000, 9, 29⟩ : Date).toDays := by
  decide

end EuLaw.Statistics.EarningsStructure2000
