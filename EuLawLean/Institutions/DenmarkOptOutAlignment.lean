import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Alignment to the amended comitology Decision, excluding Denmark: Regulation (EC) No 1103/2008

Source: Regulation (EC) No 1103/2008 of the European Parliament and of the Council of
22 October 2008 adapting a number of instruments subject to the procedure laid down in
Article 251 of the Treaty to Council Decision 1999/468/EC, with regard to the regulatory procedure
with scrutiny, OJ L 304, 14.11.2008, p. 80, ELI <http://data.europa.eu/eli/reg/2008/1103/oj>,
original text 32008R1103 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: in this Regulation, "Member State" means all Member States except Denmark.
* Art. 2: the instruments of the Annex are adapted to Decision 1999/468/EC as amended by
  Decision 2006/512/EC.
* Art. 3: references to the listed instruments are read as adapted.
* Art. 4: entry into force on the 20th day following publication.
* The Annex, read at its first entry, concerns Regulation 44/2001 on jurisdiction and the
  recognition and enforcement of judgments in civil and commercial matters, where the Commission
  is empowered to update the forms of the Annexes, a measure of general scope amending
  non-essential elements, hence adopted under the regulatory procedure with scrutiny.

Assumptions: the Annex list is data. This is the fifth comitology-alignment act modelled in this
run; its distinctive rule, the exclusion of Denmark, is the focus here.
-/

namespace EuLaw.Institutions.DenmarkOptOutAlignment

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The exclusion of Denmark (Art. 1) -/

/-- Art. 1: the State excluded from the meaning of "Member State". -/
def excludedState : String := "Denmark"

/-- Art. 1: whether a State is a Member State for the purposes of the Regulation. -/
def concerned (state : String) : Bool :=
  state != excludedState

/-- Art. 1: Denmark is not concerned. -/
theorem denmark_not : concerned "Denmark" = false := rfl

/-- Art. 1: France is concerned. -/
theorem france_concerned : concerned "France" = true := rfl

/-- Art. 1: with 27 Member States, 26 are concerned. -/
theorem twenty_six : 27 - 1 = 26 := rfl

/-- Art. 1: the concerned States are the Member States minus the excluded one. -/
def concernedCount (memberStates : Nat) : Nat :=
  memberStates - 1

/-- Art. 1: with 27 Member States the count is 26. -/
theorem count_27 : concernedCount 27 = 26 := rfl

/-- Art. 1: at least one State is concerned as soon as there is more than one. -/
theorem some_concerned (n : Nat) (h : 1 < n) : 0 < concernedCount n := by
  unfold concernedCount
  omega

/-- Art. 1: the exclusion is a single State. -/
theorem excluded_single : ([excludedState].length : Nat) = 1 := rfl

/-- Art. 1: Denmark is a Member State of the Union, so the exclusion is a political one, not a membership fact. -/
def isMember (state : String) : Bool :=
  state == "Denmark" || state == "France"

/-- Art. 1: Denmark is a Member State, hence excluded by this Regulation, not because it is not one. -/
theorem denmark_member : isMember "Denmark" = true := rfl

/-- Art. 1: and it is excluded all the same. -/
theorem member_but_excluded : isMember "Denmark" = true ∧ concerned "Denmark" = false :=
  ⟨rfl, rfl⟩

/-! ## The adaptation (Arts. 2 and 3) -/

/-- Art. 2: a measure of general scope amending non-essential elements needs the scrutiny. -/
def requiresScrutiny (generalScope amendsNonEssential : Bool) : Bool :=
  generalScope && amendsNonEssential

/-- Art. 2: the scrutiny is required when both conditions hold. -/
theorem scrutiny : requiresScrutiny true true = true := rfl

/-- Art. 3: references to the instruments are read as adapted. -/
def redirect (_instrument : String) : Bool := true

/-- Art. 3: the reference is redirected. -/
theorem redirected : redirect "44/2001" = true := rfl

/-! ## The first entry read (Annex) -/

/-- The first instrument read in the Annex is Regulation 44/2001. -/
def firstInstrument : String := "44/2001"

/-- The first instrument is the judgments Regulation. -/
theorem judgments_regulation : firstInstrument = "44/2001" := rfl

/-- The forms of the Annexes may be updated by the Commission. -/
def mayUpdateForms (_forms : String) : Bool := true

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 4: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.DenmarkOptOutAlignment
