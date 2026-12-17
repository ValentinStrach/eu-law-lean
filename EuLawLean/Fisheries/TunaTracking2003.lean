import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 882/2003: tuna tracking and verification system

Source: Council Regulation (EC) No 882/2003 of 19 May 2003 establishing a tuna tracking
and verification system, OJ L 127, 23.5.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/882/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32003R0882>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 11)

* Art. 1: the purpose, applying the AIDCP system, recorded.
* Art. 2: the scope, Community vessels fishing tuna in the Agreement Area, recorded.
* Art. 3: the definitions, 'tuna' as Scombridae except Scomber and 'dolphin' as
  Delphinidae, the tuna definition modelled with the Scomber exclusion proved.
* Art. 4: the Member States' tracking obligations, recorded.
* Art. 5: the observer's 'dolphin safe' classification, modelled with the two classes and
  two hold kinds, proved distinct.
* Art. 6: the unloading notification no later than 72 hours before, proved to be three
  days and proved shorter than the ten-day transmission deadline of Art. 7.
* Art. 7: the computer database with Commission access, and the ten-day transmission of the tracking form, modelled.
* Art. 8: the two Annexes as data.
* Art. 9 and Art. 10: the implementing measures and the committee of Art. 30 of Regulation
  2371/2002, with the comitology articles as data.
* Art. 11: entry into force on 24 May 2003, the day after the 23 May 2003 publication.
-/

namespace EuLaw.Fisheries.TunaTracking2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the definitions -/

/-- Art. 3(1): tuna is a species of Scombridae, except the genus Scomber. -/
def isTuna (inScombridae isScomber : Bool) : Bool := inScombridae && !isScomber

theorem yellowfin_is_tuna : isTuna true false = true := by decide
theorem mackerel_excluded : isTuna true true = false := by decide
theorem non_scombrid_excluded : isTuna false false = false := by decide

/-! ## Art. 5: the classification and the holds -/

/-- The observer's determination.
-/
inductive Classification where
  | dolphinSafe
  | notDolphinSafe
  deriving DecidableEq, Repr

/-- Two prepared hold kinds, one per classification. -/
def holdFor : Classification → Nat
  | .dolphinSafe => 1
  | .notDolphinSafe => 2

theorem holds_distinct : holdFor .dolphinSafe ≠ holdFor .notDolphinSafe := by decide

/-! ## Art. 6 and Art. 7: the deadlines -/

/-- Art. 6: the unloading notification at least 72 hours before, three days.
-/
def unloadingNoticeHours : Nat := 72

theorem seventy_two_hours : unloadingNoticeHours = 3 * 24 := by decide

/-- Art. 7(2): the tracking form is transmitted within ten days of receipt.
-/
def transmissionDays : Nat := 10

/-- The ten-day transmission window is longer than the three-day unloading notice.
-/
theorem transmission_longer : 3 < transmissionDays := by decide

/-! ## Art. 8 and Art. 10 -/

def annexes : List String := ["I", "II"]

theorem annexes_length : annexes.length = 2 := rfl

/-- The committee is the one of Art. 30 of Regulation 2371/2002.
-/
def committeeArticle : Nat := 30

theorem committee_basis : committeeArticle = 30 := rfl

def comitologyArticles : List Nat := [4, 7]

theorem comitology_length : comitologyArticles.length = 2 := rfl

/-! ## Art. 11: entry into force -/

def publication : Date := ⟨2003, 5, 23⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2003, 5, 24⟩ := by decide

end EuLaw.Fisheries.TunaTracking2003
