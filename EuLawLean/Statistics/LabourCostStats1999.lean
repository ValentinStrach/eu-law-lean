import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Regulation (EC) No 1726/1999: labour cost statistics

Source: Commission Regulation (EC) No 1726/1999 of 27 July 1999 implementing Council
Regulation (EC) No 530/1999 concerning structural statistics on earnings and on labour costs
as regards the definition and transmission of information on labour costs, OJ L 203,
3.8.1999, p. 28, <https://eur-lex.europa.eu/eli/reg/1999/1726/oj>, consolidated version
01999R1726-20080101 (as amended by Regulations 1737/2005 and 973/2007), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01999R1726-20080101>) on 18 December 2026.

Checked figures and rules:
* Art. 1: Member States provide the information on the variables listed in Annex I, with the
  definitions of Annex II.
* Art. 2: the technical format for transmission is laid down in Annex III.
* Art. 2a (inserted by Regulation 973/2007): for the 2008 calendar year, results are transmitted
  according to both NACE Rev. 2 and NACE Rev. 1.1, the latter compulsory only for Table A and
  only at the NACE Rev. 1.1 section level.
* Art. 3: entry into force on the twentieth day after publication (OJ of 3 August 1999).
* Annex I: Tables A (national), B (national by size class) and C (regional); for the variables
  listed, either Table A only or all three tables must be provided, with mandatory delivery
  marked 'm' and optional delivery 'o'.

Assumptions and readings:
* The table rule is modelled as the two allowed combinations, [A] and [A, B, C].
* Only a sample of the Annex I variables is modelled (the top-level A, B, C, D totals and the
  four optional D.1114x items); the full variable list, the Annex II definitions and the
  Annex III format are not modelled.
-/

namespace EuLaw.Statistics.LabourCostStats1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Annex I: the tables and the variables -/

/-- Annex I: the three tables. -/
inductive Table where
  | a
  | b
  | c
  deriving DecidableEq, Repr

/-- Annex I: either Table A only or all three tables are provided. -/
def tableSetsAllowed : List (List Table) := [[.a], [.a, .b, .c]]

/-- Annex I: a set of tables is valid when it is one of the two allowed combinations. -/
def validTableSet (ts : List Table) : Bool :=
  decide (ts ∈ tableSetsAllowed)

theorem onlyA_allowed : validTableSet [.a] = true := by decide

theorem allThree_allowed : validTableSet [.a, .b, .c] = true := by decide

theorem twoTables_refused : validTableSet [.a, .b] = false := by decide

theorem empty_refused : validTableSet [] = false := by decide

/-- Annex I: Table A is always part of a valid set. -/
theorem tableA_always_required (ts : List Table) (h : validTableSet ts = true) : Table.a ∈ ts := by
  unfold validTableSet at h
  rw [decide_eq_true_eq] at h
  simp [tableSetsAllowed] at h
  rcases h with h | h
  · rw [h]; simp
  · rw [h]; simp

/-- Annex I: the delivery code of a variable. -/
inductive Delivery where
  | mandatory
  | optional
  deriving DecidableEq, BEq, Repr

/-- One Annex I variable. -/
structure Variable where
  /-- The variable code. -/
  code : String
  /-- The delivery code, 'm' or 'o'. -/
  delivery : Delivery
  deriving DecidableEq, BEq, Repr

/-- Annex I: a sample of variables (the four top-level totals and the four optional
D.1114x items).
-/
def sampleVariables : List Variable :=
  [ ⟨"A.1", .mandatory⟩, ⟨"B.1", .mandatory⟩, ⟨"C.1", .mandatory⟩, ⟨"D.1", .mandatory⟩
  , ⟨"D.11141", .optional⟩, ⟨"D.11142", .optional⟩, ⟨"D.11143", .optional⟩
  , ⟨"D.11144", .optional⟩ ]

theorem sampleVariables_count : sampleVariables.length = 8 := rfl

/-- Annex I: the top-level totals are mandatory. -/
theorem totals_mandatory :
    sampleVariables.all
      (fun v => (v.delivery == .mandatory) == (["A.1", "B.1", "C.1", "D.1"].contains v.code))
      = true := by
  decide

/-- Annex I: the optional sample items are exactly the D.1114x ones.
-/
theorem optional_sample_items :
    (sampleVariables.filter (fun v => v.delivery == .optional)).map (·.code)
      = ["D.11141", "D.11142", "D.11143", "D.11144"] := rfl

/-! ## Art. 2a: the NACE versions for 2008 -/

/-- Art. 2a: the two NACE versions transmitted for 2008. -/
def naceVersions2008 : List String := ["NACE Rev. 2", "NACE Rev. 1.1"]

theorem naceVersions2008_count : naceVersions2008.length = 2 := rfl

/-- Art. 2a: NACE Rev. 1.1 is compulsory only for Table A. -/
def compulsoryRev11 : Table → Bool
  | .a => true
  | .b => false
  | .c => false

/-- Art. 2a: the restriction to Table A.
-/
theorem rev11_only_for_tableA :
    compulsoryRev11 .a = true ∧ compulsoryRev11 .b = false ∧ compulsoryRev11 .c = false := by
  decide

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ reference ("3.8.1999"). -/
def publicationDate : Date := ⟨1999, 8, 3⟩

/-- Art. 3: entry into force on the twentieth day after publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 3: entry into force is 20 days after publication, on 23 August 1999. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 3: the entry date is 23 August 1999. -/
theorem entry_is_august : entryDate.toDays = (⟨1999, 8, 23⟩ : Date).toDays := by
  decide

end EuLaw.Statistics.LabourCostStats1999
