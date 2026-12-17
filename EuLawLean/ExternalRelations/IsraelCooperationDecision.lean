import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 2231/91: EEC-Israel Cooperation Council Decision 3/91

Source: Council Regulation (EEC) No 2231/91 of 17 June 1991 on the application of Decision No
3/91 of the EEC-Israel Cooperation Council again amending Regulation 136/66 on the common
organisation of the market in oils and fats, OJ L 211, 31.7.1991, p. 1, ELI
<http://data.europa.eu/eli/reg/1991/2231/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31991R2231>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the Cooperation Council Decision applies in the Community, modelled as a scope
  classification (in the Community true, outside false).
* Art. 2: the three dates of the act - adoption on 17 June 1991, publication in OJ L 211 on
  31 July 1991, entry into force on 1 January 1992 - proved strictly chained, the 154 days
  between publication and entry into force computed exactly and proved to exceed five months,
  and the entry year proved to be the adoption year plus one.

## Assumptions and readings

* The annexed Decision (amending the market organisation) is not modelled.
-/

namespace EuLaw.ExternalRelations.IsraelCooperationDecision

open EuLaw.Time

/-! ## Art. 2: the dates -/

/-- Adopted on 17 June 1991. -/
def adoptionDate : Date := ⟨1991, 6, 17⟩

/-- Published in OJ L 211 of 31 July 1991. -/
def publicationDate : Date := ⟨1991, 7, 31⟩

/-- Enters into force on 1 January 1992. -/
def entryDate : Date := ⟨1992, 1, 1⟩

/-- The chain is strict. -/
theorem chain : adoptionDate < publicationDate ∧ publicationDate < entryDate :=
  ⟨by decide, by decide⟩

/-- Exactly 154 days between publication and entry into force. -/
theorem gap_days : entryDate.toDays - publicationDate.toDays = 154 := by decide

/-- More than five months after publication. -/
theorem over_five_months : publicationDate.addMonths 5 < entryDate := by decide

/-- Five months after publication is 31 December 1991: entry is the very next day. -/
theorem five_months_is_eve : (⟨1991, 7, 31⟩ : Date).addMonths 5 = ⟨1991, 12, 31⟩ := by decide

/-- The entry year is the adoption year plus one. -/
theorem next_year : entryDate.year = adoptionDate.year + 1 := by decide

/-! ## Art. 1: applicability -/

/-- Where the Decision applies. -/
inductive Scope where
  | inCommunity
  | outside
  deriving DecidableEq, Repr

/-- Art. 1: the Decision applies in the Community. -/
def applicable : Scope → Bool
  | .inCommunity => true
  | .outside => false

theorem in_community : applicable .inCommunity = true := rfl

theorem outside_not : applicable .outside = false := rfl

theorem scopes_distinct : Scope.inCommunity ≠ Scope.outside := by decide

end EuLaw.ExternalRelations.IsraelCooperationDecision
