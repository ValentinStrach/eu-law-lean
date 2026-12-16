import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Allocation of fishing possibilities: Council Regulation (EC) No 1570/1999

Source: Council Regulation (EC) No 1570/1999 on the allocation of fishing possibilities
for certain fish stocks and amending Regulation (EC) No 48/1999, ELI
<http://data.europa.eu/eli/reg/1999/1570/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): in Annex I of Regulation 48/1999, three tables are replaced (blue whiting
  Vb, VI and VII; blue whiting VIIIabd; sprat IIIbcd), one is deleted (blue whiting
  VIIIe) and two are inserted (Northern prawn, spurdog).
* Art. 1(2): in Annex III, the area VIIIabd for blue whiting becomes VIIIabde, the
  VIIIe entries are deleted, and the Northern prawn and spurdog entries are inserted.
* Art. 2: Art. 5(1) of Regulation 847/96 does not apply to four landings: spurdog in the
  North Sea, Northern prawn in the North Sea, blue whiting in Vb, VI, VII, XII and XIV,
  and blue whiting in VIIabde.
* Art. 3: entry into force on the third day following publication.

Assumptions: none. Not modelled: the quota tables themselves, which the Annexes carry.
-/

namespace EuLaw.Fisheries.Allocation1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Annex I operations (Art. 1(1)) -/

/-- The three replaced tables. -/
def replaced : List String :=
  ["Blue whiting Vb, VI, VII", "Blue whiting VIIIabd", "Sprat IIIbcd"]

/-- The one deleted table. -/
def deleted : List String := ["Blue whiting VIIIe"]

/-- The two inserted tables. -/
def inserted : List String := ["Northern prawn", "Spurdog"]

/-- Three replacements. -/
theorem replaced_count : replaced.length = 3 := rfl

/-- One deletion. -/
theorem deleted_count : deleted.length = 1 := rfl

/-- Two insertions. -/
theorem inserted_count : inserted.length = 2 := rfl

/-- The net growth of the tables, three replacements keeping the count, minus one, plus
    two: four more than the replaced set. -/
theorem net_change : replaced.length - deleted.length + inserted.length = 4 := by decide

/-- The four species concerned in Annex I: blue whiting, sprat, Northern prawn and
    spurdog. -/
def species : List String := ["Blue whiting", "Sprat", "Northern prawn", "Spurdog"]

/-- Four species. -/
theorem species_count : species.length = 4 := rfl

/-- Each inserted table is for one of the species. -/
theorem inserts_in_species :
    inserted.all (fun t => species.contains t) = true := by decide

/-! ## The area rename (Art. 1(2)) -/

/-- The old area name. -/
def oldArea : String := "VIIIabd"

/-- The new one. -/
def newArea : String := "VIIIabde"

/-- The rename adds one letter: 7 to 8 characters (VIII plus the two division letters). -/
theorem rename_adds_one :
    oldArea.length = 7 ∧ newArea.length = 8 := ⟨by decide, by decide⟩

/-- The renamed area is the union of VIIIabd and VIIIe, whose entries were deleted:
    one letter more. -/
theorem union_of_seven : newArea.length - oldArea.length = 1 := by decide

/-! ## The exceptions (Art. 2) -/

/-- Art. 2: the four landings excepted from Art. 5(1) of Regulation 847/96. -/
def exceptedLandings : List String :=
  ["spurdog, North Sea", "northern prawn, North Sea", "blue whiting, Vb, VI, VII, XII, XIV",
   "blue whiting, VIIabde"]

/-- Four. -/
theorem excepted_count : exceptedLandings.length = 4 := rfl

/-- Art. 2: whether Art. 5(1) applies to a landing. -/
def art5Applies (excepted : Bool) : Bool := !excepted

/-- Art. 2: for an excepted landing, it does not. -/
theorem not_for_excepted : art5Applies true = false := rfl

/-- Art. 2: for others, it does. -/
theorem for_others : art5Applies false = true := rfl

/-- Two of the exceptions concern blue whiting, the third and fourth entries. -/
theorem two_blue_whiting :
    exceptedLandings[2]? = some "blue whiting, Vb, VI, VII, XII, XIV" ∧
    exceptedLandings[3]? = some "blue whiting, VIIabde" := ⟨rfl, rfl⟩

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: entry on the third day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some (.nthDayFollowing 3))

/-- Art. 3: three days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d (.nthDayFollowing 3) 3 rfl

end EuLaw.Fisheries.Allocation1999
