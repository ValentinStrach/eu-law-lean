import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Classification of goods in the Combined Nomenclature:
Commission Regulation (EC) No 384/2004

Source: Commission Regulation (EC) No 384/2004 of 1 March 2004 concerning the
classification of certain goods in the Combined Nomenclature, OJ L 64, 2.3.2004, p. 21,
ELI <http://data.europa.eu/eli/reg/2004/384/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the goods described in column 1 of the Annex table are classified under the CN
  codes of column 2.
* Art. 2: binding tariff information not in accordance with the Regulation may still be
  invoked for three months under Art. 12(6) of Regulation 2913/92.
* Art. 3: entry into force on the twentieth day following publication: published on
  2 March 2004, in force on 22 March 2004.

Assumptions: none. Not modelled: the Annex table itself, which comes back from CELLAR as a
table placeholder with image files, so the goods and codes are not readable in the text and
the act is partial.
-/

namespace EuLaw.Customs.CnClassification2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Annex structure (Art. 1) -/

/-- The two columns of the Annex table. -/
def annexColumns : List String := ["description of the goods", "CN code"]

/-- Two columns. -/
theorem columns_count : annexColumns.length = 2 := rfl

/-- A classification row pairs a description with a CN code. -/
structure Row where
  description : String
  cnCode : String
  deriving DecidableEq, Repr

/-- The code of a row is the one of its second column. -/
def Row.code (r : Row) : String := r.cnCode

/-- A row's code is its CN code. -/
theorem code_eq (r : Row) : r.code = r.cnCode := rfl

/-- Whether a goods description matches a row. -/
def Row.matches (r : Row) (goods : String) : Bool :=
  goods == r.description

/-- A row matches its own description. -/
theorem matches_own (r : Row) : r.matches r.description = true := by
  unfold Row.matches
  rw [beq_iff_eq]

/-! ## Binding tariff information (Art. 2) -/

/-- The three-month period for the earlier binding information. -/
def btiMonths : Nat := 3

/-- Whether binding information is still invocable after a number of months. -/
def btiValid (months : Nat) : Bool :=
  months ≤ btiMonths

/-- At three months, still valid. -/
theorem bti_three : btiValid 3 = true := by decide

/-- At four, not. -/
theorem bti_four : btiValid 4 = false := by decide

/-- Shorter than a year. -/
theorem bti_short : btiMonths < 12 := by decide

/-! ## Entry into force (Art. 3) -/

/-- Published on 2 March 2004 (OJ L 64). -/
def publishedOn : Date := ⟨2004, 3, 2⟩

/-- Art. 3: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 22 March 2004. -/
theorem inForceOn_eq : inForceOn = ⟨2004, 3, 22⟩ := by decide

/-- After publication. -/
theorem published_before : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.CnClassification2004
