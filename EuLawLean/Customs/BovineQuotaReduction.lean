import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Reduction of the tariff rate under the WTO live bovine animals quota:
Council Regulation (EC) No 2345/97

Source: Council Regulation (EC) No 2345/97 of 24 November 1997 providing for the reduction
of the tariff rate applicable to imports under the WTO tariff quota for certain live
bovine animals, OJ L 326, 28.11.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/2345/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Recital 1: the WTO annual quota is 169 000 head, with a duty of 16 % ad valorem plus
  ECU 582 per tonne.
* Art. 1: any reduction of the import duty under the quota, originally for nine countries,
  is extended to all imports under the quota irrespective of origin.
* Art. 2: detailed rules by the Commission under Art. 27 of Regulation 805/68.
* Art. 3: entry into force on the third day following publication (28 November 1997, so
  1 December 1997), applying to licences issued from 1 July 1995 to 30 June 1997, so
  retroactively.

Assumptions: percentages in basis points, amounts in cents. Not modelled: the licence
management rules of Regulation 805/68 and the WTO schedule itself.
-/

namespace EuLaw.Customs.BovineQuotaReduction

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-!
## The quota and its tariff (recital 1)
-/

/-- The annual quota, 169 000 head. -/
def quotaHead : Nat := 169000

/-- It is a large quota.
    -/
theorem quota_large : 100000 < quotaHead := by decide

/-- The ad valorem part, 16 % in basis points. -/
def adValoremBp : Nat := 1600

/-- The specific part, ECU 582 per tonne in cents. -/
def specificCents : Nat := 58200

/-- The specific part is positive. -/
theorem specific_positive : 0 < specificCents := by decide

/-- The ad valorem part is 16 %. -/
theorem ad_valorem_16 : adValoremBp = 16 * 100 := rfl

/-! ## The origins (Art. 1) -/

/-- The nine countries named in the original reduction. -/
def listedCountries : List String :=
  ["Poland", "Hungary", "Czech Republic", "Slovakia", "Romania", "Bulgaria", "Estonia",
   "Latvia", "Lithuania"]

/-- Nine countries. -/
theorem countries_count : listedCountries.length = 9 := rfl

/-- They are distinct. -/
theorem countries_distinct : listedCountries.eraseDups.length = 9 := by decide

/-- No origin is excluded from the reduction (Art. 1).
    -/
def excludedOrigins : List String := []

/-- None is.
    -/
theorem no_excluded : excludedOrigins.length = 0 := rfl

/-- Whether an origin gets the reduction: never excluded.
    -/
def reductionApplies (origin : String) : Bool :=
  decide (origin ∉ excludedOrigins)

/-- A listed origin gets it.
    -/
theorem poland_applies : reductionApplies "Poland" = true := by decide

/-- An unlisted one gets it too.
    -/
theorem canada_applies : reductionApplies "Canada" = true := by decide

/-! ## The procedure (Art. 2) -/

/-- The management committee article cited. -/
def procedureArticle : String := "Article 27 of Regulation 805/68"

/-- The stated procedure.
    -/
theorem procedure_eq : procedureArticle = "Article 27 of Regulation 805/68" := rfl

/-! ## Entry into force and retrospective application (Art. 3) -/

/-- Published on 28 November 1997 (OJ L 326). -/
def publishedOn : Date := ⟨1997, 11, 28⟩

/-- Art. 3: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 1 December 1997. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 12, 1⟩ := by decide

/-- The licence period, from 1 July 1995. -/
def licencePeriodStart : Date := ⟨1995, 7, 1⟩

/-- To 30 June 1997. -/
def licencePeriodEnd : Date := ⟨1997, 6, 30⟩

/-- The period is ordered. -/
theorem licence_ordered : licencePeriodStart.toDays < licencePeriodEnd.toDays := by decide

/-- It spans almost two years, more than 365 days after the first year.
    -/
theorem licence_over_a_year :
    365 < licencePeriodEnd.toDays - licencePeriodStart.toDays := by decide

/-- The licence period ended before the entry into force: the Regulation applies
    retroactively. -/
theorem retroactive : licencePeriodEnd.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.BovineQuotaReduction
