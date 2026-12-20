import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Duty-free treatment for pharmaceutical INNs:
Council Regulation (EC) No 1110/1999

Source: Council Regulation (EC) No 1110/1999 of 10 May 1999 providing for duty-free
treatment of specified pharmaceutical active ingredients bearing an international
non-proprietary name (INN) from the World Health Organisation and specified products used
for the manufacture of finished pharmaceutical products, OJ L 135, 29.5.1999, p. 1, ELI
<http://data.europa.eu/eli/reg/1999/1110/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: as from 1 July 1999, duty-free treatment for the INNs of Annex I and the salts,
  esters and hydrates of such products.
* Art. 2: duty-free treatment for the products used in the production and manufacture of
  finished pharmaceutical products listed in Annex II.
* Art. 3: the specified prefixes and suffixes of Annex III are included in the eligible
  INNs.
* Art. 4: entry into force on the seventh day following publication: published on
  29 May 1999, in force on 5 June 1999, before the 1 July 1999 treatment date.

Assumptions: none. Not modelled: the three Annex lists (INNs, intermediates, prefixes and
suffixes), whose tables come back as placeholders from CELLAR, so the act is partial.
-/

namespace EuLaw.Customs.PharmaceuticalINNs1110

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The INN family (Art. 1) -/

/-- A product benefits as a listed INN, a salt, an ester or a hydrate (Art. 1). -/
def innFamily (listed salt ester hydrate : Bool) : Bool :=
  listed || salt || ester || hydrate

/-- A listed INN benefits. -/
theorem listed_benefits : innFamily true false false false = true := rfl

/-- A hydrate of an unlisted INN does too. -/
theorem hydrate_benefits : innFamily false false false true = true := rfl

/-- Without any of the four, no benefit. -/
theorem none_benefits : innFamily false false false false = false := rfl

/-! ## Prefixes and suffixes (Art. 3) -/

/-- A prefix or suffix listed in Annex III, combined with the INN, describes a salt, an
    ester or a hydrate (Art. 3). -/
def combinedEligible (innListed affixListed : Bool) : Bool :=
  innListed || affixListed

/-- An affix makes it eligible. -/
theorem affix_eligible : combinedEligible false true = true := rfl

/-- An INN alone is eligible too. -/
theorem inn_eligible : combinedEligible true false = true := rfl

/-- Without either, no. -/
theorem neither_not : combinedEligible false false = false := rfl

/-! ## The Annexes -/

/-- The three Annexes of the Regulation. -/
def annexes : List String := ["I", "II", "III"]

/-- Three Annexes. -/
theorem annexes_count : annexes.length = 3 := rfl

/-- They are distinct. -/
theorem annexes_distinct : annexes.eraseDups.length = 3 := by decide

/-! ## Dates (Arts. 1 to 4) -/

/-- Adopted in Brussels, 10 May 1999. -/
def adoptedOn : Date := ⟨1999, 5, 10⟩

/-- Published on 29 May 1999 (OJ L 135). -/
def publishedOn : Date := ⟨1999, 5, 29⟩

/-- Art. 4: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 5 June 1999. -/
theorem inForceOn_eq : inForceOn = ⟨1999, 6, 5⟩ := by decide

/-- Arts. 1 to 3: the duty-free treatment applies from 1 July 1999. -/
def treatmentFrom : Date := ⟨1999, 7, 1⟩

/-- The treatment starts after the entry into force. -/
theorem treatment_after_entry : inForceOn.toDays < treatmentFrom.toDays := by decide

/-- The publication follows the adoption. -/
theorem published_after_adoption : adoptedOn.toDays < publishedOn.toDays := by decide

end EuLaw.Customs.PharmaceuticalINNs1110
