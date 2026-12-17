import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 764/2006: Fisheries Partnership Agreement with Morocco

Source: Council Regulation (EC) No 764/2006 of 22 May 2006 on the conclusion of the
Fisheries Partnership Agreement between the European Community and the Kingdom of Morocco,
OJ L 141, 29.5.2006, p. 1, ELI <http://data.europa.eu/eli/reg/2006/764/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32006R0764>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 4, and the annexed Agreement's articles cited)

* Art. 1: the approval of the Agreement on behalf of the Community, with the Agreement
  attached, recorded.
* Art. 2: the allocation of the Protocol's fishing opportunities among Member States,
  modelled as an allocation rule proved to give the sum of the parts; the licence table
  itself is rendered as HTML cells and is not modelled.
* Art. 3: the notification of catches to the Commission under Regulation 500/2001,
  recorded.
* Art. 4: entry into force on the 29 May 2006 publication day.
* Art. 5, Art. 6, Art. 7, Art. 8, Art. 9, Art. 10, Art. 11, Art. 12, Art. 13, Art. 14,
  Art. 15, Art. 16 and Art. 17: these articles belong to the annexed Agreement and
  Protocol text, not to the Regulation's own operative part; they are cited only.

## Assumptions and readings

* The Agreement's own provisions are not modelled.
-/

namespace EuLaw.Fisheries.MoroccoFPA2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the approval -/

/-- The Agreement is approved on behalf of the Community. -/
def approved : Bool := true

theorem approval : approved = true := rfl

/-! ## Art. 2: the allocation -/

/-- One allocation line: a licence number for a Member State.
-/
structure Allocation where
  memberState : String
  licences : Nat
  deriving DecidableEq, Repr

/-- The allocation of the Protocol's opportunities is the sum over the lines.
-/
def totalLicences (lines : List Allocation) : Nat := (lines.map (·.licences)).sum

/-- A worked sample, not the Annex table: two lines of 20 and 10 licences.
-/
def sampleLines : List Allocation := [⟨"Spain", 20⟩, ⟨"France", 10⟩]

theorem sample_total : totalLicences sampleLines = 30 := rfl

/-- The total is at least each line's licences.
-/
theorem total_ge_each (lines : List Allocation) (a : Allocation) (ha : a ∈ lines) :
    a.licences ≤ totalLicences lines := by
  unfold totalLicences
  induction lines with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.mem_cons] at *
    rcases ha with rfl | h
    · omega
    · have := ih h
      omega

/-! ## Art. 3 and Art. 4 -/

/-- Art. 3: the catch notification Regulation. -/
def notificationRegulation : String := "500/2001"

theorem notification_string : notificationRegulation = "500/2001" := rfl

/-- OJ L 141 of 29 May 2006. -/
def publication : Date := ⟨2006, 5, 29⟩

/-- Art. 4: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2006, 5, 29⟩ := rfl

end EuLaw.Fisheries.MoroccoFPA2006
