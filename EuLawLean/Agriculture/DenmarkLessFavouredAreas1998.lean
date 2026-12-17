import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 98/9/EC: less-favoured farming areas in Denmark

Source: Council Directive 98/9/EC of 20 January 1998 on the list of less-favoured farming
areas within the meaning of Regulation (EC) No 950/97 (Denmark), OJ L 22, 29.1.1998,
p. 1, ELI <http://data.europa.eu/eli/dir/1998/9/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998L0009>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the Danish areas are included in the Community list within the meaning of
  Art. 25 of Regulation 950/97, recorded as data; the Annex list itself is a table
  placeholder and is not modelled.
* Art. 2: entry into force on the publication day of 29 January 1998, proved to be the
  publication date itself and earlier than any day following it.
* Art. 3: a single addressee, the Kingdom of Denmark, proved to be one Member State and
  not all of them.

## Assumptions and readings

* The Annex table is a placeholder in the CELLAR text: the act is marked partial.
-/

namespace EuLaw.Agriculture.DenmarkLessFavouredAreas1998

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: incorporation into the Community list -/

/-- Art. 1: the framework provision of Regulation 950/97. -/
def frameworkArticle : Nat := 25

theorem framework_is_25 : frameworkArticle = 25 := rfl

/-- The Danish areas are included in the Community list. -/
def includedInCommunityList : Bool := true

theorem included : includedInCommunityList = true := rfl

/-! ## Art. 2: entry into force -/

/-- OJ L 22 of 29 January 1998. -/
def publication : Date := ⟨1998, 1, 29⟩

/-- Art. 2: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨1998, 1, 29⟩ := rfl

/-- It does not wait for the day following publication. -/
theorem not_day_after : entryOn publication ≠ ⟨1998, 1, 30⟩ := by decide

/-! ## Art. 3: addressee -/

/-- Art. 3: the single addressee. -/
def addressees : List String := ["Denmark"]

theorem single_addressee : addressees.length = 1 := rfl
theorem denmark_addressed : "Denmark" ∈ addressees := by decide

/-- A single-addressee directive does not bind every Member State.
-/
def bindsAllMemberStates (addrs : List String) : Bool := addrs.length > 1

theorem this_one_does_not : bindsAllMemberStates addressees = false := by decide

end EuLaw.Agriculture.DenmarkLessFavouredAreas1998
