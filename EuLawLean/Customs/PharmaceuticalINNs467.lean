import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Duty-free treatment for pharmaceutical active ingredients:
Council Regulation (EC) No 467/97

Source: Council Regulation (EC) No 467/97 of 3 March 1997 providing for duty-free
treatment for specified pharmaceutical active ingredients bearing an international
non-proprietary name (INN) from the World Health Organization and specified products used
for the manufacture of finished pharmaceuticals and withdrawing duty-free treatment as
pharmaceutical products from certain INNs whose predominant use is not pharmaceutical, OJ
L 71, 13.3.1997, p. 1, ELI <http://data.europa.eu/eli/reg/1997/467/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: from 1 April 1997, duty-free treatment for the INNs of Annex I and the salts,
  esters and hydrates of such products.
* Art. 2: duty-free treatment for the products used in the production and manufacture of
  pharmaceuticals of Annex II.
* Art. 3: the specified prefixes and suffixes of Annex III are also eligible.
* Art. 4: the products of Annex IV, with their salts, esters and hydrates, no longer
  benefit from duty-free treatment.
* Art. 5: entry into force on the day following publication: published on 13 March 1997,
  in force on 14 March 1997, before the 1 April 1997 date of the treatment.

Assumptions: none. Not modelled: the four Annex lists of INNs, CN codes, CAS numbers and
products, which are very long and keep the act partial.
-/

namespace EuLaw.Customs.PharmaceuticalINNs467

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The INN family (Art. 1) -/

/-- A product benefits as a listed INN, a salt, an ester or a hydrate of one (Art. 1). -/
def innFamily (listed salt ester hydrate : Bool) : Bool :=
  listed || salt || ester || hydrate

/-- A listed INN benefits. -/
theorem listed_benefits : innFamily true false false false = true := rfl

/-- A salt of an unlisted INN does too. -/
theorem salt_benefits : innFamily false true false false = true := rfl

/-- An ester does too. -/
theorem ester_benefits : innFamily false false true false = true := rfl

/-- A hydrate does too. -/
theorem hydrate_benefits : innFamily false false false true = true := rfl

/-- Without any of the four, no benefit. -/
theorem none_benefits : innFamily false false false false = false := rfl

/-! ## Prefixes and suffixes (Art. 3) -/

/-- A prefix, the base or a suffix of an INN makes it eligible (Art. 3). -/
def innEligible (prefixListed baseListed suffixListed : Bool) : Bool :=
  prefixListed || baseListed || suffixListed

/-- A listed prefix suffices. -/
theorem prefix_eligible : innEligible true false false = true := rfl

/-- A listed suffix suffices. -/
theorem suffix_eligible : innEligible false false true = true := rfl

/-- Nothing listed, not eligible. -/
theorem not_eligible : innEligible false false false = false := rfl

/-! ## Withdrawal (Art. 4) -/

/-- Whether a product still benefits: the Annex IV products no longer do (Art. 4). -/
def benefits (listedInAnnexIV : Bool) : Bool :=
  !listedInAnnexIV

/-- A withdrawn product no longer benefits. -/
theorem withdrawn_no : benefits true = false := rfl

/-- A product not withdrawn benefits. -/
theorem kept : benefits false = true := rfl

/-! ## The Annexes -/

/-- The four Annexes of the Regulation. -/
def annexes : List String := ["I", "II", "III", "IV"]

/-- Four Annexes. -/
theorem annexes_count : annexes.length = 4 := rfl

/-- They are distinct. -/
theorem annexes_distinct : annexes.eraseDups.length = 4 := by decide

/-! ## Dates (Arts. 1 to 5) -/

/-- Adoption in Brussels, 3 March 1997. -/
def adoptedOn : Date := ⟨1997, 3, 3⟩

/-- Publication, 13 March 1997 (OJ L 71). -/
def publishedOn : Date := ⟨1997, 3, 13⟩

/-- Art. 5: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force, 14 March 1997. -/
def inForceOn : Date := entryOn publishedOn

/-- The date. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 3, 14⟩ := by decide

/-- Arts. 1 to 4: the duty-free treatment applies from 1 April 1997. -/
def treatmentFrom : Date := ⟨1997, 4, 1⟩

/-- The treatment starts after the entry into force. -/
theorem treatment_after_entry : inForceOn.toDays < treatmentFrom.toDays := by decide

/-- Eighteen days after. -/
theorem treatment_span : treatmentFrom.toDays - inForceOn.toDays = 18 := by decide

/-- The publication follows the adoption. -/
theorem published_after_adoption : adoptedOn.toDays < publishedOn.toDays := by decide

end EuLaw.Customs.PharmaceuticalINNs467
