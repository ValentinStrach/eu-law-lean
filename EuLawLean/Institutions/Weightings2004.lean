import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Weightings for staff serving in third countries:
Council Regulation (EC, Euratom) No 257/2005

Source: Council Regulation (EC, Euratom) No 257/2005 of 4 February 2005 laying down the
weightings applicable from 1 July 2004 to the remuneration of officials, contract staff and
temporary staff of the European Communities serving in third countries and of certain
officials remaining in post in the 10 new Member States for a maximum period of 15 months
after accession, OJ L 46, 17.2.2005, p. 1, ELI
<http://data.europa.eu/eli/reg/2005/257/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the weightings apply from 1 July 2004, payable in the currency of the country of
  employment, with the exchange rates at that date; a 0,0 weighting marks a place for which
  no weighting is given.
* Art. 2(1): back-payments in the event of an increase.
* Art. 2(2): retrospective downward adjustments for the period from 1 July 2004 to entry
  into force, recovery limited to the six months preceding entry into force, spread over no
  more than 12 months from that date.
* Art. 3: entry into force on the day of publication, 17 February 2005.

Assumptions: weightings in basis points of a percentage (87,7 % = 8770). Not modelled: the
Annex table of places and weightings, which keeps the act partial; only its structure is
modelled.
-/

namespace EuLaw.Institutions.Weightings2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The weightings (Art. 1) -/

/-- A weighting printed with one decimal, kept in basis points of a percentage. -/
def weightingBp (tenthsOfPercent : Nat) : Nat :=
  tenthsOfPercent * 10

/-- 87,7 % is 8770 basis points. -/
theorem example_87_7 : weightingBp 877 = 8770 := rfl

/-- 100 % is 10000 basis points. -/
theorem example_100 : weightingBp 1000 = 10000 := rfl

/-- A place with a 0,0 weighting has none. -/
def available (tenthsOfPercent : Nat) : Bool :=
  tenthsOfPercent > 0

/-- A zero weighting is not available. -/
theorem zero_not_available : available 0 = false := by decide

/-- A positive one is. -/
theorem positive_available : available 877 = true := by decide

/-- The exchange-rate date is the adjustment date (Art. 1). -/
def exchangeRateDate : Date := ⟨2004, 7, 1⟩

/-- The adjustment date. -/
def adjustmentDate : Date := ⟨2004, 7, 1⟩

/-- Both dates coincide. -/
theorem exchange_eq_adjustment : exchangeRateDate = adjustmentDate := rfl

/-! ## Payments and recovery (Art. 2) -/

/-- Art. 2: an increase gives a back-payment, a reduction a downward adjustment. -/
def adjustment (increase : Bool) : String :=
  if increase then "back-payment" else "downward adjustment"

/-- An increase is paid back.
    -/
theorem increase_backpay : adjustment true = "back-payment" := rfl

/-- A reduction is deducted.
    -/
theorem reduction_downward : adjustment false = "downward adjustment" := rfl

/-- Published on 17 February 2005 (OJ L 46). -/
def publishedOn : Date := ⟨2005, 2, 17⟩

/-- Art. 3: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry date is the publication date itself. -/
theorem entry_eq_publication (d : Date) : entryOn d = d := rfl

/-- The date of entry into force.
    -/
def inForceOn : Date := entryOn publishedOn

/-- Which is 17 February 2005. -/
theorem inForceOn_eq : inForceOn = ⟨2005, 2, 17⟩ := by decide

/-- Art. 2(2): recovery reaches back at most six months before entry into force.
    -/
def recoveryStart : Date := ⟨2004, 8, 17⟩

/-- The recovery window opens after the adjustment date, so the first months of the
    retroactive period cannot be recovered.
    -/
theorem recovery_after_adjustment : adjustmentDate.toDays < recoveryStart.toDays := by decide

/-- And it closes at the entry into force. -/
theorem recovery_before_entry : recoveryStart.toDays < inForceOn.toDays := by decide

/-- Art. 2(2): the recovery is spread over at most twelve months from entry into force.
    -/
def spreadEnd : Date := ⟨2006, 2, 17⟩

/-- The spread ends one year after entry into force.
    -/
theorem spread_after_entry : inForceOn.toDays < spreadEnd.toDays := by decide

/-- The adjustment is retroactive: 1 July 2004 precedes the publication of
    17 February 2005.
    -/
theorem retroactive : adjustmentDate.toDays < publishedOn.toDays := by decide

/-- By more than 200 days.
    -/
theorem retroactive_span : 200 < publishedOn.toDays - adjustmentDate.toDays := by decide

/-- The maximum period of 15 months after accession for officials remaining in the new
    Member States (title). -/
def remainingMaxMonths : Nat := 15

/-- More than a year.
    -/
theorem remaining_more_than_year : 12 < remainingMaxMonths := by decide

end EuLaw.Institutions.Weightings2004
