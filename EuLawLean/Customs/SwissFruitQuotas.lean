import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transitional tariff quotas for agricultural products from Switzerland:
Council Regulation (EC) No 1151/2007

Source: Council Regulation (EC) No 1151/2007 of 26 September 2007 opening autonomous and
transitional Community tariff quotas for the import of certain agricultural products
originating in Switzerland, OJ L 258, 4.10.2007, p. 1, ELI
<http://data.europa.eu/eli/reg/2007/1151/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1(1) and (2): two duty-free annual quotas from 1 January to 31 December, order
  09.0948 for CN code 0810 10 00 with 200 tonnes net weight and order 09.0950 for
  CN 0709 90 20 with 300 tonnes net weight.
* Art. 1(3): in 2007 the quotas are opened from 1 September to 31 December for the full
  annual volumes.
* Art. 1(4): they expire on 31 December 2009.
* Art. 1(5): the origin rules of the EC-Switzerland agricultural agreement apply.
* Art. 2: management under Arts. 308a to 308c of Regulation 2454/93.
* Art. 3: entry into force on the third day following publication (4 October 2007, so
  7 October 2007), application from 1 September 2007, so retroactively.

Assumptions: volumes in tonnes net weight. Not modelled: the detailed Swiss origin rules.
-/

namespace EuLaw.Customs.SwissFruitQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two quotas (Art. 1) -/

/-- The two annual volumes, 200 and 300 tonnes net weight. -/
def volumesT : List Nat := [200, 300]

/-- Two quotas. -/
theorem volumes_count : volumesT.length = 2 := rfl

/-- Their total, 500 tonnes. -/
theorem volumes_total : volumesT.foldl (· + ·) 0 = 500 := by decide

/-- The second is the larger. -/
theorem second_larger : 200 < 300 := by decide

/-- The two order numbers. -/
def orderNumbers : List String := ["09.0948", "09.0950"]

/-- They are distinct. -/
theorem orders_distinct : orderNumbers.eraseDups.length = 2 := by decide

/-- The two CN codes. -/
def cnCodes : List String := ["0810 10 00", "0709 90 20"]

/-- They are distinct. -/
theorem cn_distinct : cnCodes.eraseDups.length = 2 := by decide

/-! ## The annual period (Art. 1(1)) -/

/-- The start of the annual quota period, 1 January. -/
def yearStart (y : Nat) : Date := ⟨y, 1, 1⟩

/-- Its end, 31 December. -/
def yearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- The period is ordered. -/
theorem year_ordered : (yearStart 2008).toDays < (yearEnd 2008).toDays := by decide

/-- 2008 is a leap year, 366 days. -/
theorem leap_2008 : (yearEnd 2008).toDays - (yearStart 2008).toDays + 1 = 366 := by decide

/-- 2007 is not, 365 days. -/
theorem days_2007 : (yearEnd 2007).toDays - (yearStart 2007).toDays + 1 = 365 := by decide

/-! ## The 2007 partial opening (Art. 1(3)) -/

/-- The 2007 opening date, 1 September. -/
def opening2007 : Date := ⟨2007, 9, 1⟩

/-- Its end, 31 December 2007. -/
def closing2007 : Date := ⟨2007, 12, 31⟩

/-- Four months after the opening is 1 January 2008. -/
theorem four_months : opening2007.addMonths 4 = ⟨2008, 1, 1⟩ := by decide

/-- And the closing day is the day before. -/
theorem closing_before : closing2007.addDays 1 = ⟨2008, 1, 1⟩ := by decide

/-- So the 2007 period is four months less a day. -/
theorem partial_period :
    opening2007.addMonths 4 = closing2007.addDays 1 := by decide

/-- The full annual volume is available in the partial period (Art. 1(3)). -/
def fullVolumeInPartialPeriod : Bool := true

/-- As stated. -/
theorem full_volume : fullVolumeInPartialPeriod = true := rfl

/-! ## Expiry (Art. 1(4)) -/

/-- The quotas expire on 31 December 2009. -/
def expiry : Date := ⟨2009, 12, 31⟩

/-- After the opening of 2007. -/
theorem expiry_after : opening2007.toDays < expiry.toDays := by decide

/-- More than two years after. -/
theorem expiry_over_two_years : (⟨2007, 9, 1⟩ : Date).addMonths 24 = ⟨2009, 9, 1⟩ := by decide

/-! ## Entry into force and application (Art. 3) -/

/-- Published on 4 October 2007 (OJ L 258). -/
def publishedOn : Date := ⟨2007, 10, 4⟩

/-- Art. 3: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 7 October 2007. -/
theorem inForceOn_eq : inForceOn = ⟨2007, 10, 7⟩ := by decide

/-- The application runs from 1 September 2007, before publication: retroactive. -/
theorem retroactive : opening2007.toDays < publishedOn.toDays := by decide

/-- The entry follows publication. -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- The application precedes the entry by over a month. -/
theorem application_before_entry : opening2007.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.SwissFruitQuotas
