import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 3203/90: EEC-Cyprus Association Council Decision 4/90

Source: Council Regulation (EEC) No 3203/90 of 22 October 1990 on the application of Decision No
4/90 of the EEC-Cyprus Association Council again amending Articles 6 and 16 of the Cooperation
Agreement, OJ L 307, 7.11.1990, p. 1, ELI <http://data.europa.eu/eli/reg/1990/3203/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31990R3203>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the Association Council Decision applies in the Community, modelled as a scope
  classification (in the Community true, outside false).
* Art. 2: the dates of the act - adoption on 22 October 1990, entry into force on 1 November
  1990 - proved ordered, and the OJ publication of 7 November 1990 proved to come SIX DAYS
  AFTER the entry into force. That is an anomaly of the act (a Regulation can hardly enter into
  force before it is published), recorded as a theorem rather than smoothed away.

## Assumptions and readings

* The annexed Decision (amending Articles 6 and 16 of the Cooperation Agreement) is not
  modelled.
-/

namespace EuLaw.ExternalRelations.CyprusAssociationDecision

open EuLaw.Time

/-! ## Art. 2: the dates -/

/-- Adopted on 22 October 1990. -/
def adoptionDate : Date := ⟨1990, 10, 22⟩

/-- Entered into force on 1 November 1990, as Art. 2 states. -/
def entryDate : Date := ⟨1990, 11, 1⟩

/-- Published in OJ L 307 of 7 November 1990. -/
def publicationDate : Date := ⟨1990, 11, 7⟩

/-- Adoption precedes the entry into force. -/
theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-- The entry into force precedes the publication: the anomaly of the act. -/
theorem entry_before_publication : entryDate < publicationDate := by decide

/-- Six days between them. -/
theorem six_days : publicationDate.toDays - entryDate.toDays = 6 := by decide

/-- The adoption is the earliest of the three. -/
theorem adoption_first : adoptionDate < entryDate ∧ adoptionDate < publicationDate :=
  ⟨by decide, by decide⟩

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

end EuLaw.ExternalRelations.CyprusAssociationDecision
