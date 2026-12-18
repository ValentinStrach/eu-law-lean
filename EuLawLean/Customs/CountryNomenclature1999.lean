import EuLawLean.Time.Calendar

/-!
# Nomenclature of countries and territories for external trade statistics:
Commission Regulation (EC) No 2543/1999

Source: Commission Regulation (EC) No 2543/1999 of 1 December 1999 on the nomenclature of
countries and territories for the external trade statistics of the Community and statistics
of trade between Member States, OJ L 307, 2.12.1999, p. 46, ELI
<http://data.europa.eu/eli/reg/1999/2543/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the version valid on 1 January 2000 of the nomenclature is set out in the Annex.
* Art. 2: entry into force on 1 January 2000, with the possibility for Member States to use
  the three-digit numeric codes of the Annex until the revision of Annexes 37 and 38 to
  Regulation 2454/93 comes into force.

Assumptions: none. Not modelled: the Annex nomenclature table (a CELLAR placeholder), which
keeps the act partial.
-/

namespace EuLaw.Customs.CountryNomenclature1999

open EuLaw.Time

/-- The date from which the nomenclature version is valid, 1 January 2000 (Art. 1). -/
def validFrom : Date := ⟨2000, 1, 1⟩

/-- The date of entry into force (Art. 2). -/
def inForceOn : Date := ⟨2000, 1, 1⟩

/-- The two dates coincide. -/
theorem entry_eq_validFrom : inForceOn = validFrom := rfl

/-- The Regulation was adopted on 1 December 1999. -/
def adoptedOn : Date := ⟨1999, 12, 1⟩

/-- And published on 2 December 1999 (OJ L 307). -/
def publishedOn : Date := ⟨1999, 12, 2⟩

/-- Publication follows the adoption. -/
theorem adopted_before_publication : adoptedOn.toDays < publishedOn.toDays := by decide

/-- Entry follows the publication. -/
theorem publication_before_entry : publishedOn.toDays < inForceOn.toDays := by decide

/-- The three-digit numeric codes may be used until Annexes 37 and 38 to Regulation
    2454/93 are revised (Art. 2). -/
def mayUseNumericCodes (annexesRevised : Bool) : Bool :=
  !annexesRevised

/-- Before the revision, they may. -/
theorem before_revision : mayUseNumericCodes false = true := rfl

/-- After, they may not. -/
theorem after_revision : mayUseNumericCodes true = false := rfl

end EuLaw.Customs.CountryNomenclature1999
