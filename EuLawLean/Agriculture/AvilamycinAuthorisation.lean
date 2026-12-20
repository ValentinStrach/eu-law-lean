import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Authorisation of avilamycin in feedingstuffs:
Council Regulation (EC) No 355/2003

Source: Council Regulation (EC) No 355/2003 of 20 February 2003 on the authorisation of the
additive avilamycin in feedingstuffs, OJ L 53, 28.2.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/355/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the additive avilamycin, of the group "Antibiotics" listed in the Annex, is
  authorised for use in animal nutrition under the conditions laid down in the Annex.
* Art. 2: entry into force on the day following publication: published on 28 February
  2003, in force on 1 March 2003.

Assumptions: none. Not modelled: the Annex conditions (species, maximum content, labelling
and withdrawal period), a CELLAR table placeholder, which keeps the act partial.
-/

namespace EuLaw.Agriculture.AvilamycinAuthorisation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The authorisation (Art. 1) -/

/-- The status of the additive after the Regulation. -/
inductive Status where
  | authorised
  | notAuthorised
  deriving DecidableEq, Repr

/-- Avilamycin is authorised. -/
def avilamycinStatus : Status := .authorised

/-- It is not unauthorised. -/
theorem authorised : avilamycinStatus ≠ .notAuthorised := by decide

/-- The additive group of the Annex. -/
def additiveGroup : String := "Antibiotics"

/-- As stated. -/
theorem group_eq : additiveGroup = "Antibiotics" := rfl

/-- Use is allowed only when the Annex conditions are met. -/
def mayUse (conditionsMet : Bool) : Bool :=
  conditionsMet

/-- With the conditions, yes. -/
theorem may_use : mayUse true = true := rfl

/-- Without them, no. -/
theorem may_not_use : mayUse false = false := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 28 February 2003 (OJ L 53). -/
def publishedOn : Date := ⟨2003, 2, 28⟩

/-- Art. 2: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 1 March 2003. -/
theorem inForceOn_eq : inForceOn = ⟨2003, 3, 1⟩ := by decide

/-- After publication. -/
theorem after_publication : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Agriculture.AvilamycinAuthorisation
