import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Conditions for certain import quotas of high-quality beef:
Council Regulation (EC) No 1532/2006

Source: Council Regulation (EC) No 1532/2006 of 12 October 2006 on the conditions for
certain import quotas of high quality beef, OJ L 283, 14.10.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/1532/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the conditions for the EC-WTO tariff quotas of 11 000 t, 5 000 t and 4 000 t for
  high-quality beef of CN codes 0201 30 00, 0202 30 90, 0206 10 95 and 0206 29 91 apply as
  specified in the Annex.
* Annex: the three quotas at an in-quota tariff rate of 20 %, with Argentina, Brazil and
  Uruguay as supplying countries.
* Art. 2: entry into force on the seventh day following publication: published on
  14 October 2006, in force on 21 October 2006.

Assumptions: none. Not modelled: the detailed conditions of the Annex beyond the country
and the rate.
-/

namespace EuLaw.Customs.HighQualityBeefQuotas2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three quotas (Art. 1 and Annex) -/

/-- The three quota volumes in tonnes. -/
def quotaVolumes : List Nat := [11000, 5000, 4000]

/-- Three quotas. -/
theorem volumes_count : quotaVolumes.length = 3 := rfl

/-- Their total, 20 000 t. -/
theorem volumes_total : quotaVolumes.foldl (· + ·) 0 = 20000 := by decide

/-- The largest is the 11 000 t one. -/
theorem volumes_max : quotaVolumes.foldl max 0 = 11000 := by decide

/-- The supplying country of each quota. -/
def supplier (quotaT : Nat) : Option String :=
  match quotaT with
  | 11000 => some "Argentina"
  | 5000 => some "Brazil"
  | 4000 => some "Uruguay"
  | _ => none

/-- Argentina supplies the 11 000 t quota. -/
theorem argentina : supplier 11000 = some "Argentina" := rfl

/-- Brazil the 5 000 t one. -/
theorem brazil : supplier 5000 = some "Brazil" := rfl

/-- Uruguay the 4 000 t one. -/
theorem uruguay : supplier 4000 = some "Uruguay" := rfl

/-- No other volume has a supplier. -/
theorem other_none : supplier 6000 = none := rfl

/-- The four CN codes of Art. 1. -/
def cnCodes : List String := ["0201 30 00", "0202 30 90", "0206 10 95", "0206 29 91"]

/-- Four codes. -/
theorem cn_count : cnCodes.length = 4 := rfl

/-- They are distinct. -/
theorem cn_distinct : cnCodes.eraseDups.length = 4 := by decide

/-- The in-quota tariff rate, 20 % in basis points. -/
def inQuotaRateBp : Nat := 2000

/-- Twenty per cent. -/
theorem rate_20 : inQuotaRateBp = 20 * 100 := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 14 October 2006 (OJ L 283). -/
def publishedOn : Date := ⟨2006, 10, 14⟩

/-- Art. 2: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 21 October 2006. -/
theorem inForceOn_eq : inForceOn = ⟨2006, 10, 21⟩ := by decide

/-- After publication. -/
theorem published_before : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.HighQualityBeefQuotas2006
