import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 3237/76: advance implementation of the TIR Technical Annexes

Source: Council Regulation (EEC) No 3237/76 of 21 December 1976 on the advance
implementation of the Technical Annexes to the Customs Convention on the international
transport of goods under cover of TIR carnets (TIR Convention) of 14 November 1975,
Geneva, and on the advance use of the specimen TIR carnet of that Convention,
OJ L 368, 31.12.1976, p. 1, consolidated version 01976R3237-19820101 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/01976R3237-19820101>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 January 1982).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the six Annexes applied from 1 January 1977 as data (1, 2, 3, 4, 5 and 7),
  and the Explanatory Notes of Annex 6 proved to apply only for those Annexes (Annex 6
  itself and Annex 8 refused).
* Art. 1(2): the 1975 specimen carnet proved to have the same legal force as the 1959
  carnet, the 1959 version proved older.
* Art. 1(3): the Annexes' texts are in the Annex to the Regulation, recorded.
* Art. 2: the Commission informs the Executive Secretary of the Economic Commission for
  Europe, recorded.
* Art. 3: entry into force on the day following the 31 December 1976 publication, proved
  to be 1 January 1977 and to coincide with the date the Annexes apply from.

## Assumptions and readings

* The technical content of the Annexes (the specimen carnet pages) is not modelled.
-/

namespace EuLaw.Customs.TIRAnnexes1976

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(1): the Annexes -/

/-- Art. 1(1): the Annexes applied from 1 January 1977. -/
def annexes : List String := ["1", "2", "3", "4", "5", "7"]

theorem annexes_length : annexes.length = 6 := rfl
theorem annex6_not_applied : "6" ∉ annexes := by decide

/-- The Explanatory Notes of Annex 6 apply for a given Annex only if that Annex is listed.
-/
def notesApply (a : String) : Bool := annexes.any (· == a)

theorem notes_for_annex1 : notesApply "1" = true := by decide
theorem no_notes_for_annex6 : notesApply "6" = false := by decide
theorem no_notes_for_annex8 : notesApply "8" = false := by decide

/-- Art. 1(1): the Annexes apply from 1 January 1977. -/
def appliesFrom : Date := ⟨1977, 1, 1⟩

/-! ## Art. 1(2): the carnet versions -/

/-- The two TIR Convention versions: 1959 and 1975. -/
def convention1959 : Nat := 1959
def convention1975 : Nat := 1975

theorem older_convention_first : convention1959 < convention1975 := by decide

/-- The 1975 specimen carnet has the same legal force in the Community as the 1959 one.
-/
def sameLegalForce (_year : Nat) : Bool := true

theorem both_equal_force :
    sameLegalForce convention1959 = true ∧ sameLegalForce convention1975 = true := by decide

/-! ## Art. 2 -/

/-- Art. 2: the Commission informs the Executive Secretary of the Economic Commission for
Europe.
-/
def notifiedBody : String := "Executive Secretary of the Economic Commission for Europe"

/-! ## Art. 3: entry into force -/

/-- OJ L 368 of 31 December 1976. -/
def publication : Date := ⟨1976, 12, 31⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 1 January 1977, the very date the Annexes apply
from: entry and application coincide.
-/
theorem entry_eq_application : entryOn publication = appliesFrom := by decide

end EuLaw.Customs.TIRAnnexes1976
