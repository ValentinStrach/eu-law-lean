import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Forms, formats and templates of the crypto-asset white papers: Commission
Implementing Regulation (EU) 2024/2984

Source: Commission Implementing Regulation (EU) 2024/2984 of 29 November 2024 laying down
implementing technical standards for the application of Regulation (EU) 2023/1114 of the
European Parliament and of the Council with regard to forms, formats and templates for the
crypto-asset white papers, OJ L 2024/2984, 3.12.2024, ELI
<http://data.europa.eu/eli/reg_impl/2024/2984/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the information is presented in a non-discriminatory, fair, clear and not
  misleading manner, concise and comprehensible, without omitting material
  information.
* Art. 1(2): three white-paper templates: crypto-assets other than asset-referenced or
  e-money tokens, asset-referenced tokens, e-money tokens.
* Art. 2(1): XHTML format with Inline XBRL 1.1 mark-up, as a single XHTML file; the
  issuer or the person drawing up the paper is identified by the ISO 17442 legal entity
  identifier where available, or otherwise as national law requires.
* Art. 2(2): the taxonomy elements are those of Tables 2, 3 or 4 of the Annex.
* Art. 3: ESMA may publish machine-readable XBRL taxonomy files.
* Art. 4: entry into force on the twentieth day following publication (OJ of
  3 December 2024, so 23 December 2024); application from 23 December 2025.

Assumptions: none. Not modelled: the content of the Annex templates.
-/

namespace EuLaw.Finance.WhitePaperFormats

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Templates and presentation (Art. 1) -/

/-- Art. 1(2): the three kinds of crypto-asset white paper. -/
inductive PaperKind where
  /-- Crypto-assets other than asset-referenced or e-money tokens. -/
  | otherCryptoAsset
  /-- Asset-referenced tokens. -/
  | assetReferencedToken
  /-- E-money tokens. -/
  | eMoneyToken
  deriving DecidableEq, Repr

/-- Art. 1(2): three kinds. -/
def paperKinds : List PaperKind := [.otherCryptoAsset, .assetReferencedToken, .eMoneyToken]

/-- Art. 1(2): three. -/
theorem kind_count : paperKinds.length = 3 := rfl

/-- Art. 1(1): the four qualities of the presentation. -/
def presentationQualities : List String :=
  ["non-discriminatory", "fair", "clear", "not misleading"]

/-- Art. 1(1): four qualities. -/
theorem quality_count : presentationQualities.length = 4 := rfl

/-- Art. 1(1): all four qualities must hold. -/
def presentationOk (flags : List Bool) : Bool :=
  flags.length == presentationQualities.length && flags.all id

/-- Art. 1(1): all four present. -/
theorem all_qualities : presentationOk [true, true, true, true] = true := by decide

/-- Art. 1(1): one missing quality fails. -/
theorem missing_quality : presentationOk [true, false, true, true] = false := by decide

/-- Art. 1(1): no material information may be omitted. -/
def omissionOk (omittedMaterial : Bool) : Bool := !omittedMaterial

/-- Art. 1(1): an omission is not allowed. -/
theorem no_omission : omissionOk true = false := rfl

/-! ## Format (Art. 2) -/

/-- Art. 2(1): the two components of the format, XHTML and Inline XBRL. -/
def formatComponents : List String := ["XHTML", "Inline XBRL 1.1"]

/-- Art. 2(1): two components. -/
theorem format_count : formatComponents.length = 2 := rfl

/-- Art. 2(1): the paper is a single XHTML file. -/
def singleFileOk (files : Nat) : Bool := files == 1

/-- Art. 2(1): one file is right. -/
theorem one_file : singleFileOk 1 = true := rfl

/-- Art. 2(1): two files are not. -/
theorem two_files : singleFileOk 2 = false := rfl

/-- Art. 2(1)(b) and (c): the identifier is the LEI where available. -/
def identifiedAs (leiAvailable : Bool) : String :=
  if leiAvailable then "ISO 17442 legal entity identifier" else "other identifier"

/-- Art. 2: the LEI when available. -/
theorem lei_when_available :
    identifiedAs true = "ISO 17442 legal entity identifier" := rfl

/-- Art. 2: another identifier otherwise. -/
theorem other_identifier : identifiedAs false = "other identifier" := rfl

/-- Art. 2(2): the taxonomy tables of the Annex. -/
def taxonomyTables : List String := ["2", "3", "4"]

/-- Art. 2(2): three tables. -/
theorem table_count : taxonomyTables.length = 3 := rfl

/-- Art. 2(2): the template kind selects one table. -/
def tableFor : PaperKind → String
  | .otherCryptoAsset => "2"
  | .assetReferencedToken => "3"
  | .eMoneyToken => "4"

/-- Art. 2(2): each kind's table, one by one. -/
theorem tables_match :
    tableFor .otherCryptoAsset = "2" ∧ tableFor .assetReferencedToken = "3" ∧
      tableFor .eMoneyToken = "4" := ⟨rfl, rfl, rfl⟩

/-- Art. 2(2): the three kinds use three different tables. -/
theorem tables_distinct : (["2", "3", "4"] : List String).eraseDups.length = 3 := by decide

/-! ## Taxonomy files and dates (Arts. 3 and 4) -/

/-- The deontic modalities of a provision. -/
inductive Modality where
  | may
  | shall
  deriving DecidableEq, Repr

/-- Art. 3: ESMA may publish the taxonomy files. -/
def esmaPublishing : Modality := .may

/-- Art. 3: the publication is permitted, not required. -/
theorem esma_not_obliged : esmaPublishing ≠ .shall := by decide

/-- Art. 4: publication in the Official Journal on 3 December 2024. -/
def published : Date := ⟨2024, 12, 3⟩

/-- Art. 4: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 4: the Regulation entered into force on 23 December 2024. -/
theorem entry_eq : entryDate = ⟨2024, 12, 23⟩ := by decide

/-- Art. 4: application from 23 December 2025. -/
def appliesFrom : Date := ⟨2025, 12, 23⟩

/-- Art. 4: application starts exactly one year after entry into force. -/
theorem one_year_later : appliesFrom = entryDate.addMonths 12 := by decide

end EuLaw.Finance.WhitePaperFormats
