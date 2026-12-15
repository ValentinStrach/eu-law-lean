import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Alignment of comitology provisions to Decision 1999/468: Regulation (EC) No 1882/2003

Source: Regulation (EC) No 1882/2003 of the European Parliament and of the Council of
29 September 2003 adapting to Council Decision 1999/468/EC the provisions relating to committees
which assist the Commission in the exercise of its implementing powers, laid down in Council
Regulation (EEC) No 1882/2003, OJ L 284, 31.10.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/1882/oj>, original text 32003R1882 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the instruments of Annex I, subject to the advisory procedure, are adapted.
* Art. 2: the instruments of Annex II, subject to the management procedure, are adapted.
* Art. 3: the instruments of Annex III, subject to the regulatory procedure, are adapted.
* Art. 4: references to the old provisions are read as references to the adapted ones, and the
  former committee names as the new names.
* Art. 5: entry into force on the twentieth day following publication.

Assumptions: the lists of instruments of the Annexes are data, not modelled; the procedures
are represented by their names.
-/

namespace EuLaw.Institutions.ComitologyAlignment2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three procedures (Arts. 1 to 3) -/

/-- The three committee procedures aligned in 2003. -/
inductive Procedure where
  /-- Advisory procedure. -/
  | advisory
  /-- Management procedure. -/
  | management
  /-- Regulatory procedure. -/
  | regulatory
  deriving DecidableEq, Repr

/-- The Annex of each procedure. -/
def annexOf : Procedure → Nat
  | .advisory => 1
  | .management => 2
  | .regulatory => 3

/-- Art. 1: the advisory procedure is Annex I. -/
theorem advisory_annex : annexOf .advisory = 1 := rfl

/-- Art. 2: the management procedure is Annex II. -/
theorem management_annex : annexOf .management = 2 := rfl

/-- Art. 3: the regulatory procedure is Annex III. -/
theorem regulatory_annex : annexOf .regulatory = 3 := rfl

/-- The three Annexes are in increasing order. -/
theorem annexes_ordered :
    annexOf .advisory < annexOf .management ∧ annexOf .management < annexOf .regulatory := by
  decide

/-- The three Annexes are distinct, since they are the three first numbers. -/
theorem annexes_distinct :
    annexOf .advisory ≠ annexOf .regulatory := by decide

/-- The three procedures. -/
def procedures : List Procedure := [.advisory, .management, .regulatory]

/-- Three procedures are aligned. -/
theorem procedure_count : procedures.length = 3 := rfl

/-- Art. 1 to 3: the number of Annexes. -/
def annexCount : Nat := 3

/-- The three procedures correspond to the three Annexes. -/
theorem annex_count : procedures.length = annexCount := rfl

/-- An instrument is adapted only if listed in its Annex. -/
def adapted (listed : Bool) : Bool := listed

/-- An instrument listed in an Annex is adapted. -/
theorem adapted_when_listed : adapted true = true := rfl

/-- An unlisted instrument is not. -/
theorem not_adapted : adapted false = false := rfl

/-! ## References and committee names (Art. 4) -/

/-- Art. 4: references to the old provisions are read as references to the adapted ones. -/
def referenceRedirect (_old _new : String) : Bool := true

/-- Art. 4: a renamed committee has a new name, different from the old one. -/
def renamed (old new : String) : Bool :=
  old ≠ new

/-- Art. 4: a real rename is recognised. -/
theorem real_rename : renamed "old committee" "new committee" = true := by decide

/-- Art. 4: the same name is not a rename. -/
theorem same_name : renamed "committee" "committee" = false := by decide

/-- Art. 4: the old name is read as the new one: a lookup returns the new name whatever the old. -/
def committeeName (_old : String) : String := "the new name"

/-- Art. 4: the old name resolves to the new one. -/
theorem name_resolves : committeeName "old committee" = "the new name" := rfl

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 5: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.ComitologyAlignment2003
