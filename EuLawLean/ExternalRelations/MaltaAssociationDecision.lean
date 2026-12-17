import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 2175/90: EEC-Malta Association Council Decision 2/90

Source: Council Regulation (EEC) No 2175/90 of 23 July 1990 on the application of Decision No
2/90 of the EEC-Malta Association Council again amending Articles 6 and 16 of the Cooperation
Agreement, OJ L 198, 28.7.1990, p. 1, ELI <http://data.europa.eu/eli/reg/1990/2175/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31990R2175>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the Association Council Decision applies in the Community, modelled as a scope
  classification (in the Community true, outside false).
* Art. 2: the date chain - adoption on 23 July 1990, publication in the OJ of 28 July 1990,
  entry into force on 1 November 1990 - proved strictly ordered, with the 96 days between
  publication and entry into force computed exactly. Unlike some sibling regulations, this one
  has no separate application date: entry into force is the only date fixed.

## Assumptions and readings

* The annexed Decision (amending Articles 6 and 16 of the Cooperation Agreement) is not
  modelled.
-/

namespace EuLaw.ExternalRelations.MaltaAssociationDecision

open EuLaw.Time

/-! ## Art. 2: the dates -/

/-- Adopted on 23 July 1990. -/
def adoptionDate : Date := ⟨1990, 7, 23⟩

/-- Published in OJ L 198 of 28 July 1990. -/
def publicationDate : Date := ⟨1990, 7, 28⟩

/-- Enters into force on 1 November 1990. -/
def entryDate : Date := ⟨1990, 11, 1⟩

/-- Adoption precedes publication. -/
theorem adoption_before_publication : adoptionDate < publicationDate := by decide

/-- Publication precedes entry into force. -/
theorem publication_before_entry : publicationDate < entryDate := by decide

/-- The chain is strict. -/
theorem chain : adoptionDate < publicationDate ∧ publicationDate < entryDate :=
  ⟨by decide, by decide⟩

/-- Ninety-six days between publication and entry into force. -/
theorem gap_days : entryDate.toDays - publicationDate.toDays = 96 := by decide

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

end EuLaw.ExternalRelations.MaltaAssociationDecision
