import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 23/97: statistics on labour costs

Source: Council Regulation (EC) No 23/97 of 20 December 1996 on statistics on the level and
structure of labour costs, OJ L 6, 10.1.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/23/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31997R0023>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 12: entry into force on the twentieth day after publication, 30 January 1997.

## Provisions modelled

* Art. 2: the reference period, the financial year 1996.
* Art. 3: the NACE Rev. 1 scope, sections C to H and K as data with membership proved, and
  the partial entries of group 63.3 of I and divisions 65 and 66 of J as data.
* Art. 5: the three collected items and the four components of total labour costs as data,
  counted and proved distinct.
* Art. 9: transmission within eighteen months of the end of the reference year, a Regulation
  1182/71 period, computed for the 1996 reference period (30 June 1998) and bounded below.
* Art. 11: the committee votes, the chairman's proved not counted.
* Art. 12: entry into force on the twentieth day after the OJ of 10 January 1997, on
  30 January 1997, by the shared offset lemma.

## Assumptions and readings

* NACE codes are strings of the classification in force (NACE Rev. 1); the classification
  itself is not modelled.
* The Annex's special provisions are not modelled.
* Not modelled: Arts. 1, 4, 6 to 8 and 10 (common provisions, units, collection, processing,
  implementing arrangements).
-/

namespace EuLaw.Statistics.LabourCosts

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: reference period -/

/-- Art. 2: the reference period is the financial year 1996. -/
def referenceYear : Nat := 1996

/-- Its end is 31 December 1996. -/
theorem reference_year_end : (⟨referenceYear, 12, 31⟩ : Date) = ⟨1996, 12, 31⟩ := rfl

/-! ## Art. 3: NACE scope -/

/-- Art. 3: the NACE Rev. 1 sections covered in whole. -/
def naceSections : List String := ["C", "D", "E", "F", "G", "H", "K"]

theorem naceSections_length : naceSections.length = 7 := rfl

/-- Mining and quarrying are covered. -/
theorem mining_covered : "C" ∈ naceSections := by decide

/-- Agriculture is not. -/
theorem agriculture_not_covered : "A" ∉ naceSections := by decide

/-- Art. 3: parts of other sections are added as (code, section) pairs: group 63.3 of I and
    divisions 65 and 66 of J. -/
def partialEntries : List (String × String) :=
  [("63.3", "I"), ("65", "J"), ("66", "J")]

theorem partialEntries_length : partialEntries.length = 3 := rfl

/-! ## Art. 5: information required -/

/-- The three collected items of Art. 5. -/
inductive Collected where
  | labourCosts
  | staff
  | workingTime
  deriving DecidableEq, Repr

/-- Art. 5: labour costs, staff and working time. -/
def collectedItems : List Collected := [.labourCosts, .staff, .workingTime]

theorem collectedItems_length : collectedItems.length = 3 := rfl

/-- The components of total labour costs, Art. 5(1). -/
inductive CostComponent where
  | compensationOfEmployees
  | vocationalTraining
  | otherExpenditure
  | taxesAndSubsidies
  deriving DecidableEq, Repr

/-- Art. 5(1): four components. -/
def costComponents : List CostComponent :=
  [.compensationOfEmployees, .vocationalTraining, .otherExpenditure, .taxesAndSubsidies]

theorem costComponents_length : costComponents.length = 4 := rfl

theorem costComponents_nodup : costComponents.Nodup := by decide

/-! ## Art. 9: transmission -/

/-- Art. 9: day number at whose end the eighteen-month period after the reference year expires
    (a Regulation 1182/71 period, holidays are a parameter). -/
def transmissionDeadline (hol : List Date) (referenceYearEnd : Date) : Nat :=
  Reg1182_71.periodEnd hol referenceYearEnd (.months 18)

/-- The deadline never falls before eighteen months after the end of the reference year. -/
theorem lastDay_le_transmissionDeadline (hol : List Date) (d : Date) :
    (d.addMonths 18).toDays ≤ transmissionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 18)

/-- For the 1996 reference period the deadline is 30 June 1998. -/
theorem deadline_example :
    transmissionDeadline [] ⟨1996, 12, 31⟩ = (⟨1998, 6, 30⟩ : Date).toDays := by decide

/-! ## Art. 11: committee -/

/-- Art. 11: the votes of the Member States, the chairman not voting. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat :=
  memberStatesVotes

/-- The chairman's votes never count. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-! ## Art. 12: entry into force -/

/-- OJ L 6 of 10 January 1997. -/
def publication : Date := ⟨1997, 1, 10⟩

/-- Art. 12: entry into force on the twentieth day after publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- Art. 12 is a twenty-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Regulation entered into force on 30 January 1997. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1997, 1, 30⟩ := by decide

end EuLaw.Statistics.LabourCosts
