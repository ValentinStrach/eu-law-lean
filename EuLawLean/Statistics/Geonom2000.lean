import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2032/2000: nomenclature of countries and territories (Geonom)

Source: Commission Regulation (EC) No 2032/2000 of 26 September 2000 on the nomenclature
of countries and territories for the external trade statistics of the Community and
statistics of trade between Member States, OJ L 243, 28.9.2000, p. 1, ELI
<http://data.europa.eu/eli/reg/2000/2032/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32000R2032>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  nomenclature has been replaced yearly since, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the version valid on 1 January 2001, with that date recorded.
* Art. 2: entry into force on 1 January 2001, proved to be exactly the version date (the
  nomenclature applies from the very date it is valid), and proved to come more than
  three months after the 28 September 2000 publication.
* Art. 2, second sentence: the transitional permission for three-digit numeric codes until
  the Regulation 2454/93 Annexes 37 and 38 revisions come into force; the two code kinds
  are modelled and the permission proved to apply only to the numeric one.

## Assumptions and readings

* The Annex table is a placeholder in the CELLAR text, so the country list itself is not
  modelled; the act is marked partial.
-/

namespace EuLaw.Statistics.Geonom2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Art. 2: the dates -/

/-- Art. 1: version valid from 1 January 2001. -/
def versionDate : Date := ⟨2001, 1, 1⟩

/-- Art. 2: entry into force on 1 January 2001. -/
def entryDate : Date := ⟨2001, 1, 1⟩

/-- Art. 2: OJ L 243 of 28 September 2000. -/
def publication : Date := ⟨2000, 9, 28⟩

/-- The entry into force is the version date itself. -/
theorem entry_eq_version : entryDate = versionDate := rfl

/-- The publication precedes the entry into force by more than three months. -/
theorem entry_after_publication : publication.addMonths 3 < entryDate := by decide

/-! ## Art. 2: the transitional permission -/

/-- The two code kinds of the nomenclature. -/
inductive CodeKind where
  | alpha2
  | numeric3
  deriving DecidableEq, Repr

/-- Art. 2: Member States may use the three-digit numeric codes during the transition.
-/
def permittedDuringTransition : CodeKind → Bool
  | .alpha2 => false
  | .numeric3 => true

theorem numeric_permitted : permittedDuringTransition .numeric3 = true := rfl
theorem alpha_not_permitted : permittedDuringTransition .alpha2 = false := rfl

/-- The transitional permission is temporary: it ends when the Annexes 37 and 38
revisions of Regulation 2454/93 come into force. -/
def transitionalEndsWith : String := "the revisions of Annexes 37 and 38 of Regulation 2454/93"

end EuLaw.Statistics.Geonom2000
