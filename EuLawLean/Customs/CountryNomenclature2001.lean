import EuLawLean.Time.Calendar

/-!
# Nomenclature of countries and territories for external trade statistics (2002):
Commission Regulation (EC) No 2020/2001

Source: Commission Regulation (EC) No 2020/2001 of 15 October 2001 on the nomenclature of
countries and territories for the external trade statistics of the Community and statistics
of trade between Member States, OJ L 273, 16.10.2001, p. 6, ELI
<http://data.europa.eu/eli/reg/2001/2020/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the version valid as of 1 January 2002 of the nomenclature is set out in the
  Annex.
* Art. 2: entry into force on 1 January 2002, with the possibility for Member States to use
  the three-digit numeric codes of the Annex until the revision of Annexes 37 and 38 to
  Regulation 2454/93 comes into force.

Assumptions: none. Not modelled: the Annex nomenclature table (a CELLAR placeholder), which
keeps the act partial.

The earlier version of this nomenclature (Regulation 2543/1999) was valid from 1 January
2000, two years before this one.
-/

namespace EuLaw.Customs.CountryNomenclature2001

open EuLaw.Time

/-- The date from which the nomenclature version is valid, 1 January 2002 (Art. 1). -/
def validFrom : Date := ⟨2002, 1, 1⟩

/-- The date of entry into force (Art. 2). -/
def inForceOn : Date := ⟨2002, 1, 1⟩

/-- The two dates coincide. -/
theorem entry_eq_validFrom : inForceOn = validFrom := rfl

/-- The version of 1999 was valid from 1 January 2000, exactly 24 months earlier. -/
theorem two_years_after_1999 : (⟨2000, 1, 1⟩ : Date).addMonths 24 = validFrom := by decide

/-- The Regulation was adopted on 15 October 2001. -/
def adoptedOn : Date := ⟨2001, 10, 15⟩

/-- Published on 16 October 2001 (OJ L 273). -/
def publishedOn : Date := ⟨2001, 10, 16⟩

/-- Publication follows adoption. -/
theorem adopted_before_publication : adoptedOn.toDays < publishedOn.toDays := by decide

/-- Entry follows publication. -/
theorem publication_before_entry : publishedOn.toDays < inForceOn.toDays := by decide

/-- The three-digit numeric codes may be used until Annexes 37 and 38 are revised
    (Art. 2). -/
def mayUseNumericCodes (annexesRevised : Bool) : Bool :=
  !annexesRevised

/-- Before the revision, they may. -/
theorem before_revision : mayUseNumericCodes false = true := rfl

/-- After, they may not. -/
theorem after_revision : mayUseNumericCodes true = false := rfl

end EuLaw.Customs.CountryNomenclature2001
