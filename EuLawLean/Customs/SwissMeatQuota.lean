import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Tariff quota for Swiss meat and sausage products: Council Regulation (EC)
No 1355/2007

Source: Council Regulation (EC) No 1355/2007 of 19 November 2007 adopting autonomous and
transitional measures to open Community tariff quotas for the import of certain meat and
sausage products originating in Switzerland, ELI
<http://data.europa.eu/eli/reg/2007/1355/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): an annual duty free quota, for the volume of the Annex, for products
  originating in Switzerland, from 1 January to 31 December, under order number 09.4180,
  opened from 1 January 2008 and ending on 31 December 2009, so two annual periods.
* Annex: 1 900 tonnes (net weight), duty 0, for the listed CN codes (ex 0210 19 50,
  ex 0210 19 81, ex 1601 00, ex 1602 49 19).
* Art. 1(2): the origin rules are those of Art. 4 of the Agreement.
* Art. 2: implementation under the procedure of Art. 24(2) of Regulation 2759/75.
* Art. 3: entry into force on the twentieth day following publication (no publication
  date in the CELEX text, so only the rule is proved).

Assumptions: quantities in tonnes. Not modelled: the detailed administration rules.
-/

namespace EuLaw.Customs.SwissMeatQuota

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota (Art. 1) -/

/-- Annex: the annual volume, 1 900 tonnes. -/
def annualQuotaTonnes : Nat := 1900

/-- Annex: the duty within the quota, zero. -/
def quotaDuty: Nat := 0

/-- Annex: the duty is zero. -/
theorem duty_zero : quotaDuty = 0 := rfl

/-- Art. 1: the two annual periods, 2008 and 2009. -/
def quotaYears : List Nat := [2008, 2009]

/-- Art. 1: two periods. -/
theorem year_count : quotaYears.length = 2 := rfl

/-- Art. 1: the total volume over the two years, 3 800 tonnes. -/
theorem total_volume : quotaYears.length * annualQuotaTonnes = 3800 := by decide

/-- Art. 1: the order number.
    -/
def orderNumber : String := "09.4180"

/-- The order number has the seven characters of the format.
    -/
theorem order_length : orderNumber.length = 7 := by decide

/-- Art. 1: whether a quantity fits within one year's quota. -/
def withinQuota (tonnes : Nat) : Bool := decide (tonnes ≤ annualQuotaTonnes)

/-- Art. 1: at the quota, it fits. -/
theorem at_quota : withinQuota 1900 = true := by decide

/-- Art. 1: one tonne above, it does not. -/
theorem above_quota : withinQuota 1901 = false := by decide

/-- Art. 1: the quota is annual, so the two years add up: a quantity above one year's quota but below the two-year total is only admissible over two periods. -/
def admissibleOver (tonnes years : Nat) : Bool := decide (tonnes ≤ years * annualQuotaTonnes)

/-- A 2 500-tonne shipment fits over two years. -/
theorem fits_two_years : admissibleOver 2500 2 = true := by decide

/-- But not within one. -/
theorem not_one_year : withinQuota 2500 = false := by decide

/-! ## Origin and products (Art. 1) -/

/-- Art. 1: only Swiss-origin products benefit. -/
def admissible (swissOrigin : Bool) : Bool := swissOrigin

/-- A Swiss product is admissible. -/
theorem swiss_ok : admissible true = true := rfl

/-- A non-Swiss one is not. -/
theorem non_swiss_no : admissible false = false := rfl

/-- Annex: the listed CN codes, four of them. -/
def cnCodes : List String := ["ex 0210 19 50", "ex 0210 19 81", "ex 1601 00", "ex 1602 49 19"]

/-- Four codes. -/
theorem code_count : cnCodes.length = 4 := rfl

/-- The sausages of ex 1601 00 are listed. -/
theorem sausages_listed : cnCodes.contains "ex 1601 00" = true := by decide

/-- Hams in brine ex 0210 19 50 are listed. -/
theorem hams_listed : cnCodes.contains "ex 0210 19 50" = true := by decide

/-- An unlisted code is not. -/
theorem unlisted : cnCodes.contains "ex 0201 30 00" = false := by decide

/-! ## Implementation and dates (Arts. 2 and 3) -/

/-- Art. 2: the management committee procedure of Regulation 2759/75. -/
def managementCommittee : String := "Art. 24(2) of Regulation (EEC) No 2759/75"

/-- Art. 3: entry on the twentieth day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 3: the rule is twenty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 1: the quota period is the calendar year, 1 January to 31 December. -/
def periodStart (year : Nat) : Date := ⟨year, 1, 1⟩

/-- The period end. -/
def periodEndDate (year : Nat) : Date := ⟨year, 12, 31⟩

/-- Each period is a calendar year, the start before the end (2020 checked). -/
theorem period_order : (periodStart 2020).toDays < (periodEndDate 2020).toDays := by
  decide

/-- The quota runs for the two calendar years 2008 and 2009. -/
theorem covers_two_years :
    (periodStart 2008).toDays < (periodEndDate 2009).toDays := by decide

end EuLaw.Customs.SwissMeatQuota
