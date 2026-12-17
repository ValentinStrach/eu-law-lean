import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 3172/89: EEC-Egypt Cooperation Council Decision 2/89

Source: Council Regulation (EEC) No 3172/89 of 16 October 1989 on the application of Decision No
2/89 of the EEC-Egypt Cooperation Council amending Protocol No 2 on rules of origin on account of
the accession of Spain and Portugal, OJ L 310, 26.10.1989, p. 49, ELI
<http://data.europa.eu/eli/reg/1989/3172/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31989R3172>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the Cooperation Council Decision applies in the Community, modelled as a scope
  classification (in the Community true, outside false).
* Art. 2: entry into force on the publication day of 26 October 1989 (the `.dayOfPublication`
  rule) against application with effect from 1 September 1987 - more than two years of
  retroactivity. The gap is proved to be more than 25 months and less than 26, and its exact
  number of days is computed.

## Assumptions and readings

* The annexed Decision (rules of origin) is not modelled.
-/

namespace EuLaw.ExternalRelations.EgyptCooperationDecision2

open EuLaw.Time

/-! ## Art. 2: the dates -/

/-- Adopted on 16 October 1989. -/
def adoptionDate : Date := ⟨1989, 10, 16⟩

/-- Published and entering into force on 26 October 1989 (OJ L 310). -/
def entryDate : Date := ⟨1989, 10, 26⟩

/-- Applying with effect from 1 September 1987. -/
def applicationDate : Date := ⟨1987, 9, 1⟩

/-- Adoption and entry into force on the same OJ, entry ten days after adoption. -/
theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-- The application date is BEFORE the entry into force: the Regulation is retroactive. -/
theorem retroactive : applicationDate < entryDate := by decide

/-- The retroactivity exceeds 25 months: 1 October 1989 is still before the entry into force. -/
theorem more_than_25_months : applicationDate.addMonths 25 < entryDate := by decide

/-- And is less than 26: 1 November 1989 is after it. -/
theorem less_than_26_months : entryDate < applicationDate.addMonths 26 := by decide

/-- The exact gap in days. -/
theorem gap_days : entryDate.toDays - applicationDate.toDays = 786 := by decide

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

end EuLaw.ExternalRelations.EgyptCooperationDecision2
