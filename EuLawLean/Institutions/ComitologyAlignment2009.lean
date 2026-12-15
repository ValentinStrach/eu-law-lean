import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Alignment to the amended comitology Decision: Regulation (EC) No 219/2009

Source: Regulation (EC) No 219/2009 of the European Parliament and of the Council of 11 March 2009
adapting a number of instruments subject to the procedure referred to in Article 251 of the Treaty
to Council Decision 1999/468/EC with regard to the regulatory procedure with scrutiny,
OJ L 87, 31.3.2009, p. 109, ELI <http://data.europa.eu/eli/reg/2009/219/oj>, consolidated text
02009R0219-20211020, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the instruments of the Annex are adapted to Decision 1999/468/EC as amended by
  Decision 2006/512/EC.
* Art. 2: references to the listed instruments are read as adapted.
* Art. 3: entry into force on the 20th day following publication.
* The Annex, by policy area, replaces committee articles; the first entry read is Council
  Regulation 1257/96 on humanitarian aid, where a decision to continue emergency operations is
  taken under the management procedure, within the limits of Art. 15(2) second indent, while
  measures of general scope supplementing the Regulation with non-essential elements follow the
  regulatory procedure with scrutiny of Art. 5a.

Assumptions: the Annex list is data; the procedures are represented by their names.
This is the fourth comitology-alignment act modelled in this run, after 806/2003, 1882/2003 and
1137/2008.
-/

namespace EuLaw.Institutions.ComitologyAlignment2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Procedures (Art. 1) -/

/-- The committee procedures appearing in the Annex. -/
inductive Procedure where
  /-- Advisory. -/
  | advisory
  /-- Management. -/
  | management
  /-- Regulatory. -/
  | regulatory
  /-- Regulatory with scrutiny. -/
  | scrutiny
  deriving DecidableEq, Repr

/-- The Annex of the humanitarian aid entry: a decision to continue emergency operations follows
    the management procedure. -/
def continuingOperations : Procedure :=
  .management

/-- A measure of general scope supplementing the instrument with non-essential elements follows
    the scrutiny procedure. -/
def supplementingMeasure : Procedure :=
  .scrutiny

/-- The two procedures differ: continuing operations is not a supplementing measure. -/
theorem procedures_differ : continuingOperations ≠ supplementingMeasure := by decide

/-- A measure amending non-essential elements requires the scrutiny, as in Regulation 1137/2008. -/
def requiresScrutiny (generalScope amendsNonEssential : Bool) : Bool :=
  generalScope && amendsNonEssential

/-- The scrutiny is required when both conditions hold. -/
theorem scrutiny_both : requiresScrutiny true true = true := rfl

/-- It is not required for a measure of limited scope. -/
theorem no_scrutiny_limited : requiresScrutiny false true = false := rfl

/-- The number of the scrutiny Article in Decision 1999/468/EC. -/
def scrutinyArticle : String := "5a"

/-- The scrutiny is Art. 5a. -/
theorem art_5a : scrutinyArticle = "5a" := rfl

/-- The continuing operations are limited by Art. 15(2) second indent of the humanitarian aid Regulation. -/
def limitedByArticle : String := "Art. 15(2) second indent"

/-- The limit is recorded. -/
theorem limited : limitedByArticle = "Art. 15(2) second indent" := rfl

/-! ## The Annex as data -/

/-- The first policy area read in the Annex is humanitarian aid. -/
def firstArea : String := "Humanitarian aid"

/-- The first instrument read is Regulation 1257/96. -/
def firstInstrument : String := "1257/96"

/-- The instrument is the humanitarian aid Regulation. -/
theorem instrument_1257 : firstInstrument = "1257/96" := rfl

/-! ## References (Art. 2) -/

/-- A reference to an instrument is redirected to its adapted version. -/
def redirect (_instrument : String) : Bool := true

/-- The reference is redirected. -/
theorem redirected : redirect "1257/96" = true := rfl

/-! ## Entry into force (Art. 3) -/

/-- Entry into force on the 20th day following publication, under the Official Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.ComitologyAlignment2009
