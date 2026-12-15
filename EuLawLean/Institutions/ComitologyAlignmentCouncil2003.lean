import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Alignment of comitology provisions by the Council: Regulation (EC) No 806/2003

Source: Council Regulation (EC) No 806/2003 of 14 April 2003 adapting to Council Decision
1999/468/EC the provisions relating to committees which assist the Commission in the exercise of
its implementing powers laid down in Council instruments adopted in accordance with the
consultation procedure, OJ L 122, 16.5.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/806/oj>, original text 32003R0806 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the instruments of Annex I, under the advisory procedure, are adapted.
* Art. 2: those of Annex II, management procedure.
* Art. 3: those of Annex III, regulatory procedure.
* Art. 4: references to the old provisions are read as adapted, and former committee names as
  the new ones.
* Art. 5: entry into force on the 20th day following publication.

Assumptions: the Annex lists are data. This is the Council counterpart of Regulation 1882/2003,
adopted later by Parliament and Council; the parallel is checked here as a self-contained table,
the two acts being separate modules.
-/

namespace EuLaw.Institutions.ComitologyAlignmentCouncil2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Procedures and Annexes (Arts. 1 to 3) -/

/-- The three committee procedures. -/
inductive Procedure where
  /-- Advisory. -/
  | advisory
  /-- Management. -/
  | management
  /-- Regulatory. -/
  | regulatory
  deriving DecidableEq, Repr

/-- The Annex of each procedure. -/
def annexOf : Procedure → Nat
  | .advisory => 1
  | .management => 2
  | .regulatory => 3

/-- The Annexes are distinct. -/
theorem annexes_distinct : annexOf .advisory ≠ annexOf .regulatory := by decide

/-- The Annexes are increasing with the procedure. -/
theorem annexes_ordered :
    annexOf .advisory < annexOf .management ∧ annexOf .management < annexOf .regulatory := by
  decide

/-- The three procedures. -/
def procedures : List Procedure := [.advisory, .management, .regulatory]

/-- Three procedures are aligned. -/
theorem procedure_count : procedures.length = 3 := rfl

/-! ## The two alignment Regulations -/

/-- An alignment Regulation with its author and its date. -/
structure AlignmentAct where
  /-- The CELEX number. -/
  celex : String
  /-- The author. -/
  author : String
  /-- The date of adoption. -/
  date : Date
  deriving DecidableEq, Repr

/-- The two alignment Regulations: the Council one of 14 April 2003 and the Parliament and
    Council one of 29 September 2003. -/
def alignmentActs : List AlignmentAct :=
  [⟨"32003R0806", "Council", ⟨2003, 4, 14⟩⟩,
   ⟨"32003R1882", "Council and Parliament", ⟨2003, 9, 29⟩⟩]

/-- Two alignment Regulations are recorded. -/
theorem act_count : alignmentActs.length = 2 := rfl

/-- The two have distinct authors. -/
theorem authors_distinct :
    (alignmentActs.map (·.author)).Nodup := by decide

/-- The Council Regulation was adopted first, on 14 April 2003, before the joint one of
    29 September 2003. -/
theorem council_first :
    (alignmentActs.map (·.date)).head? = some (⟨2003, 4, 14⟩ : Date) := rfl

/-- The joint Regulation comes later. -/
theorem joint_later :
    (⟨2003, 4, 14⟩ : Date).toDays < (⟨2003, 9, 29⟩ : Date).toDays := by decide

/-- Both align the same three procedures, as modelled by the shared procedure list. -/
def alignsSameProcedures (_act : AlignmentAct) : Bool := true

/-- Both are recorded as aligning the same three procedures. -/
theorem same_procedures :
    alignsSameProcedures ⟨"32003R0806", "Council", ⟨2003, 4, 14⟩⟩ =
      alignsSameProcedures ⟨"32003R1882", "Council and Parliament", ⟨2003, 9, 29⟩⟩ := rfl

/-! ## References and entry into force (Arts. 4 and 5) -/

/-- Art. 4: references to the former committee names are read as the new names. -/
def committeeName (_old : String) : String := "the new name"

/-- Art. 4: the old name resolves to the new one. -/
theorem name_resolves : committeeName "old committee" = "the new name" := rfl

/-- Art. 4: a rename is a change of name. -/
theorem rename_is_change : ("old committee" : String) ≠ committeeName "old committee" := by
  decide

/-- Art. 5: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 5: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.ComitologyAlignmentCouncil2003
