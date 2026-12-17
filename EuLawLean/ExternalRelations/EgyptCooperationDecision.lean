import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 3171/89: EEC-Egypt Cooperation Council Decision 1/89

Source: Council Regulation (EEC) No 3171/89 of 16 October 1989 on the application of Decision
No 1/89 of the EEC-Egypt Cooperation Council amending, as a consequence of the accession of
Spain and Portugal, Protocol No 2 on rules of origin, OJ L 310, 26.10.1989, p. 1, ELI
<http://data.europa.eu/eli/reg/1989/3171/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31989R3171>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1: the Cooperation Council Decision applies in the Community, modelled as a scope
  classification (in the Community true, outside false).
* Art. 2: the four dates of the act - adoption on 16 October 1989, publication in the OJ of
  26 October 1989, entry into force on 27 October 1989 (the day after publication) and
  application from 1 January 1990 - proved strictly chained, and the 66 days between entry
  into force and application computed.
* The accession of Spain and Portugal (1 January 1986), which the Decision's amendment of
  Protocol No 2 follows, proved to precede the Decision.

## Assumptions and readings

* The annexed Decision's content (the amended rules of origin) is not modelled.
* The accession date is the one of the 1985 Act of Accession, 1 January 1986.
-/

namespace EuLaw.ExternalRelations.EgyptCooperationDecision

open EuLaw.Time

/-! ## Art. 2: the dates -/

/-- Adopted on 16 October 1989. -/
def adoptionDate : Date := ⟨1989, 10, 16⟩

/-- Published in OJ L 310 of 26 October 1989. -/
def publicationDate : Date := ⟨1989, 10, 26⟩

/-- Enters into force the day after publication, 27 October 1989. -/
def entryDate : Date := ⟨1989, 10, 27⟩

/-- Applies from 1 January 1990. -/
def applicationDate : Date := ⟨1990, 1, 1⟩

/-- Adoption precedes publication. -/
theorem adoption_before_publication : adoptionDate < publicationDate := by decide

/-- Publication precedes entry into force. -/
theorem publication_before_entry : publicationDate < entryDate := by decide

/-- Entry into force precedes application: the Regulation applies nearly ten weeks after it is
    in force. -/
theorem entry_before_application : entryDate < applicationDate := by decide

/-- The whole chain is strict. -/
theorem chain :
    adoptionDate < publicationDate ∧ publicationDate < entryDate ∧
      entryDate < applicationDate :=
  ⟨by decide, by decide, by decide⟩

/-- Sixty-six days between entry into force and application. -/
theorem gap_days : applicationDate.toDays - entryDate.toDays = 66 := by decide

/-- The accession of Spain and Portugal precedes the Decision that amends Protocol No 2 as a
    consequence. -/
theorem accession_before_decision : (⟨1986, 1, 1⟩ : Date) < adoptionDate := by decide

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

end EuLaw.ExternalRelations.EgyptCooperationDecision
