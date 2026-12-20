import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Glucose and lactose: Council Regulation (EC) No 1667/2006

Source: Council Regulation (EC) No 1667/2006 of 7 November 2006 on glucose and lactose
(Codified version), OJ L 312, 11.11.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/1667/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the treatment of glucose and glucose syrup of CN subheadings 1702 30 91,
  1702 30 99 and 1702 40 90 is extended to 1702 30 51 and 1702 30 59.
* Art. 2: the treatment of lactose and lactose syrup of subheading 1702 19 00 is extended
  to 1702 11 00.
* Art. 3: later amendments extend as appropriate, unless harmonising measures are taken.
* Art. 4: Regulation 2730/75 repealed, references read with the correlation table.
* Art. 5: entry into force on the twentieth day following publication: published on
  11 November 2006, in force on 1 December 2006.

Assumptions: none. Not modelled: the tariff treatment itself, which depends on the common
organisations of the markets and the combined nomenclature.
-/

namespace EuLaw.Agriculture.GlucoseLactose2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The CN codes (Arts. 1 and 2) -/

/-- The glucose codes originally treated.
    -/
def glucoseOriginallyTreated : List String := ["1702 30 91", "1702 30 99", "1702 40 90"]

/-- The glucose codes to which the treatment is extended.
    -/
def glucoseExtended : List String := ["1702 30 51", "1702 30 59"]

/-- All the glucose codes after the Regulation.
    -/
def glucoseCodes : List String :=
  glucoseOriginallyTreated ++ glucoseExtended

/-- Five glucose codes. -/
theorem glucose_count : glucoseCodes.length = 5 := rfl

/-- Two of them extended. -/
theorem glucose_extended_count : glucoseExtended.length = 2 := rfl

/-- All five are distinct. -/
theorem glucose_distinct : glucoseCodes.eraseDups.length = 5 := by decide

/-- The extended code 1702 30 51 is in the list.
    -/
theorem glucose_51 : "1702 30 51" ∈ glucoseCodes := by decide

/-- The lactose codes, the originally treated one and the extended one.
    -/
def lactoseCodes : List String := ["1702 19 00", "1702 11 00"]

/-- Two lactose codes. -/
theorem lactose_count : lactoseCodes.length = 2 := rfl

/-- They are distinct. -/
theorem lactose_distinct : lactoseCodes.eraseDups.length = 2 := by decide

/-- The extended lactose code 1702 11 00 is in the list.
    -/
theorem lactose_11 : "1702 11 00" ∈ lactoseCodes := by decide

/-- The glucose and lactose code lists do not overlap. -/
theorem no_overlap : glucoseCodes.all (fun c => c ∉ lactoseCodes) := by decide

/-!
## Extension of the treatment (Arts. 1 and 2)
-/

/-- A code gets the treatment when it is originally treated or extended to.
    -/
def treated (original extendedTo : Bool) : Bool :=
  original || extendedTo

/-- The originally treated codes are treated.
    -/
theorem original_treated : treated true false = true := rfl

/-- The extended ones are treated too.
    -/
theorem extended_treated : treated false true = true := rfl

/-- Neither, not treated.
    -/
theorem not_treated : treated false false = false := rfl

/-!
## Later amendments (Art. 3)
-/

/-- An amendment extends unless a harmonising measure applies.
    -/
def extendsOnAmendment (harmonisingMeasure : Bool) : Bool :=
  !harmonisingMeasure

/-- Without one, it extends.
    -/
theorem extends_yes : extendsOnAmendment false = true := rfl

/-- With one, it does not.
    -/
theorem extends_no : extendsOnAmendment true = false := rfl

/-!
## Repeal and correlation (Art. 4)
-/

/-- The correlation keeps the article numbers 1 to 3.
    -/
def correlatedArticle (a : Nat) : Nat :=
  a

/-- Article 1 stays Article 1.
    -/
theorem correlation_1 : correlatedArticle 1 = 1 := rfl

/-- Article 3 stays Article 3.
    -/
theorem correlation_3 : correlatedArticle 3 = 3 := rfl

/-- The repealed Regulation 2730/75 and this one.
    -/
inductive Act where
  | reg2730_75
  | reg1667_2006

/-- Only this one remains in force.
    -/
def inForce : Act → Bool
  | .reg2730_75 => false
  | .reg1667_2006 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg2730_75 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg1667_2006 = true := rfl

/-!
## Entry into force (Art. 5)
-/

/-- Published on 11 November 2006 (OJ L 312).
    -/
def publishedOn : Date := ⟨2006, 11, 11⟩

/-- Art. 5: entry on the twentieth day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The date of entry into force.
    -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 1 December 2006.
    -/
theorem inForceOn_eq : inForceOn = ⟨2006, 12, 1⟩ := by decide

/-- After publication.
    -/
theorem published_before : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Agriculture.GlucoseLactose2006
