import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quota for high-quality beef: Regulation (EC) No 617/2009

Source: Council Regulation (EC) No 617/2009 of 13 July 2009 opening an autonomous tariff
quota for imports of high-quality beef, OJ L 182, 15.7.2009, p. 1, ELI
<http://data.europa.eu/eli/reg/2009/617/oj>, consolidated version 02009R0617-20120701
(Regulation 2012/519), retrieved from CELLAR. Linked to the Memoranda of Understanding
with the United States and Canada on hormone-free beef.

Checked figures and rules:
* Art. 1(1): an annual Union import tariff quota of 21 500 tonnes in product weight,
  Order No 09.4449, for high-quality fresh, chilled or frozen beef under CN codes 0201,
  0202, 0206 10 95 and 0206 29 91.
* Art. 1(1a): from 1 August 2012 the quota is increased to 48 200 tonnes.
* Art. 1(2): the import duty within the quota is 0 %.
* Art. 1(3): the quota year runs from 1 July to 30 June.
* Art. 2(1): the quota is managed by the Commission by implementing acts, under the
  examination procedure of Art. 2a(2).
* Art. 2(2): the Commission may suspend the quota, wholly or partly, by implementing
  acts if the United States or Canada do not take the steps planned in their
  Memoranda of Understanding.
* Art. 2a: the Management Committee for the Common Organisation of Agricultural Markets
  (Art. 195(1) of Regulation 1234/2007); Art. 5 of Regulation 182/2011.
* Art. 3: entry into force on the third day following publication (OJ of 15 July 2009,
  so 18 July 2009); application from 1 August 2009.

Assumptions: the volume is in tonnes of product weight; the increase is applied as a
parameter by date. Not modelled: the licence administration of the Commission
implementing acts.
-/

namespace EuLaw.Customs.HiltonBeef

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota (Art. 1) -/

/-- Art. 1(1): the initial annual volume, in tonnes. -/
def initialTonnes : Nat := 21500

/-- Art. 1(1a): the increased annual volume from 1 August 2012. -/
def increasedTonnes : Nat := 48200

/-- Art. 1(1a): the increase of 1 August 2012. -/
def increaseDate : Date := ⟨2012, 8, 1⟩

/-- Art. 1: the annual volume, by whether the increase date is reached. -/
def quotaTonnes (afterIncrease : Bool) : Nat :=
  if afterIncrease then increasedTonnes else initialTonnes

/-- Art. 1(1a): the increased volume is 48 200 tonnes. -/
theorem increased_volume : quotaTonnes true = 48200 := rfl

/-- Art. 1(1): before the increase, 21 500 tonnes. -/
theorem initial_volume : quotaTonnes false = 21500 := rfl

/-- Art. 1(1a): the increase is 26 700 tonnes. -/
theorem increase_amount : increasedTonnes - initialTonnes = 26700 := rfl

/-- Art. 1(1): the four CN codes of the quota. -/
def cnCodes : List String := ["0201", "0202", "0206 10 95", "0206 29 91"]

/-- Art. 1(1): four CN codes. -/
theorem cn_code_count : cnCodes.length = 4 := rfl

/-- Art. 1(1): the Order number of the quota. -/
def orderNo : String := "09.4449"

/-- Art. 1(2): the duty within the quota. -/
def quotaDutyBp : Nat := 0

/-- Art. 1(2): the quota is duty-free. -/
theorem duty_free : quotaDutyBp = 0 := rfl

/-- Art. 1(1) and (2): whether a quantity falls within the quota, and so pays the
    zero duty instead of the full tariff. -/
def withinQuota (quantity quota : Nat) : Bool := decide (quantity ≤ quota)

/-- Art. 1(2): the full quota is still within it. -/
theorem within_at_volume : withinQuota 48200 48200 = true := by decide

/-- Art. 1(2): one tonne more is outside, and the suspension no longer applies. -/
theorem outside_above : withinQuota 48201 48200 = false := by decide

/-- Art. 1(3): the quota year runs from 1 July to 30 June. -/
def quotaYearMonthRange : List Nat := [7, 8, 9, 10, 11, 12, 1, 2, 3, 4, 5, 6]

/-- Art. 1(3): twelve months in the quota year. -/
theorem quota_year_months : quotaYearMonthRange.length = 12 := rfl

/-- Art. 1(3): the year of a date starts on the 1 July on or before it. -/
def quotaYearStartYear (d : Date) : Nat :=
  if 7 ≤ d.month then d.year else d.year - 1

/-- Art. 1(3): 1 August 2012 belongs to the quota year starting on 1 July 2012. -/
theorem year_2012 : quotaYearStartYear ⟨2012, 8, 1⟩ = 2012 := by decide

/-- Art. 1(3): 30 June 2013 belongs to the same quota year. -/
theorem year_2013 : quotaYearStartYear ⟨2013, 6, 30⟩ = 2012 := by decide

/-- Art. 1(3): the quota year of the increase date is 2012/2013, so the increase applies
    within it. -/
theorem increase_in_year :
    quotaYearStartYear increaseDate = quotaYearStartYear ⟨2013, 6, 30⟩ := by decide

/-! ## Management and suspension (Art. 2) -/

/-- Art. 2(2): the quota is suspended if the United States or Canada do not take the
    planned steps. -/
def suspended (usSteps canadaSteps : Bool) : Bool := !(usSteps && canadaSteps)

/-- Art. 2(2): if Canada does not act, the quota may be suspended. -/
theorem suspended_without_canada (u : Bool) : suspended u false = true := by
  cases u <;> rfl

/-- Art. 2(2): with both acting, no suspension. -/
theorem not_suspended_both : suspended true true = false := rfl

/-- Art. 2(2): the two Memoranda of Understanding, with the United States and with
    Canada. -/
def memorandaParties : List String := ["United States", "Canada"]

/-- Art. 2(2): two memoranda. -/
theorem memoranda_count : memorandaParties.length = 2 := rfl

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: publication in the Official Journal on 15 July 2009. -/
def published : Date := ⟨2009, 7, 15⟩

/-- Art. 3: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 3: the Regulation entered into force on 18 July 2009. -/
theorem entry_eq : entryDate = ⟨2009, 7, 18⟩ := by decide

/-- Art. 3: application starts on 1 August 2009. -/
def appliesFrom : Date := ⟨2009, 8, 1⟩

/-- Art. 3: application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFrom.toDays := by decide

end EuLaw.Customs.HiltonBeef
