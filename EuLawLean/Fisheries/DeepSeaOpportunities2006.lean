import EuLawLean.Time.Calendar

/-!
# Deep-sea fishing opportunities for 2007 and 2008:
Council Regulation (EC) No 2015/2006

Source: Council Regulation (EC) No 2015/2006 of 19 December 2006 fixing for 2007 and 2008
the fishing opportunities for Community fishing vessels for certain deep-sea fish stocks,
OJ L 379, 21.12.2006, p. 1, ELI <http://data.europa.eu/eli/reg/2006/2015/oj>,
consolidated version of 26 July 2008 (`02006R2015-20080726`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the annual opportunities for 2007 and 2008 for deep-sea stocks.
* Art. 2: the deep-sea fishing permit of Art. 3 of Regulation 2347/2002 and the ICES and
  CECAF zone definitions of Regulations 3880/91 and 2597/95.
* Art. 3: the opportunities are fixed in the Annex.
* Art. 4: the allocation is without prejudice to five listed possibilities (exchanges,
  reallocations, additional landings, withheld quantities, deductions).
* Art. 5: all quotas are "Analytic" for Regulation 847/96, whose Art. 5(2) does not apply.
* Art. 6: catch may be landed only by vessels of a Member State with a non-exhausted quota,
  except scientific catches.
* Art. 7: three Orange Roughy Protection Areas, with a monitoring of the vessels' transit
  and a minimum average transit speed of 8 knots.
* Art. 8: entry into force on the seventh day following publication, application from
  1 January 2007.

Assumptions: none. Not modelled: the Annex fishing-opportunity tables, which keep the act
partial.
-/

namespace EuLaw.Fisheries.DeepSeaOpportunities2006

open EuLaw.Time

/-!
## The two years (Art. 1)
-/

/-- The two years covered.
    -/
def years : List Nat := [2007, 2008]

/-- Two years. -/
theorem years_count : years.length = 2 := rfl

/-- They are distinct. -/
theorem years_distinct : years.eraseDups.length = 2 := by decide

/-- They are consecutive.
    -/
theorem consecutive : 2007 + 1 = 2008 := by decide

/-!
## Allocation exceptions (Art. 4)
-/

/-- The five possibilities the allocation is without prejudice to.
    -/
def allocationExceptions : List String :=
  ["exchanges", "reallocations", "additional landings", "withheld quantities",
   "deductions"]

/-- Five of them. -/
theorem exceptions_count : allocationExceptions.length = 5 := rfl

/-- They are distinct. -/
theorem exceptions_distinct : allocationExceptions.eraseDups.length = 5 := by decide

/-!
## Quota flexibility (Art. 5)
-/

/-- All quotas are analytic for Regulation 847/96.
    -/
def allAnalytic : Bool := true

/-- As stated. -/
theorem analytic : allAnalytic = true := rfl

/-- And Art. 5(2) of that Regulation does not apply.
    -/
def art5_2Applies : Bool := false

/-- It does not. -/
theorem art5_2_no : art5_2Applies = false := rfl

/-!
## Landing conditions (Art. 6)
-/

/-- Landing is allowed only if the Member State quota is not exhausted.
    -/
def mayLand (quotaNotExhausted : Bool) : Bool :=
  quotaNotExhausted

/-- With a balance.
    -/
theorem may_land : mayLand true = true := rfl

/-- Without, not.
    -/
theorem not_exhausted : mayLand false = false := rfl

/-- Scientific catches under Regulation 850/98 are excepted and do not count against the
    quota.
    -/
def countsAgainstQuota (scientific : Bool) : Bool :=
  !scientific

/-- Scientific catches do not count.
    -/
theorem scientific_not_counted : countsAgainstQuota true = false := rfl

/-- Others do.
    -/
theorem others_counted : countsAgainstQuota false = true := rfl

/-!
## Orange roughy protection (Art. 7)
-/

/-- The three protection areas.
    -/
def protectionAreas : List String := ["area (a)", "area (b)", "area (c)"]

/-- Three of them. -/
theorem areas_count : protectionAreas.length = 3 := rfl

/-- They are distinct. -/
theorem areas_distinct : protectionAreas.eraseDups.length = 3 := by decide

/-- The minimum average speed during transit, 8 knots.
    -/
def minSpeedKnots : Nat := 8

/-- A transit at the minimum speed satisfies the condition.
    -/
def speedOk (knots : Nat) : Bool :=
  minSpeedKnots ≤ knots

/-- At 8 knots, yes. -/
theorem speed_8 : speedOk 8 = true := by decide

/-- At 7, not. -/
theorem speed_7 : speedOk 7 = false := by decide

/-!
## Entry into force (Art. 8)
-/

/-- The application date, 1 January 2007.
    -/
def appliesFrom : Date := ⟨2007, 1, 1⟩

/-- It precedes the end of the two-year period.
    -/
theorem within_period : appliesFrom.toDays < (⟨2008, 12, 31⟩ : Date).toDays := by decide

/-- The two-year period runs 24 months from the application date.
    -/
theorem two_years : appliesFrom.addMonths 24 = ⟨2009, 1, 1⟩ := by decide

end EuLaw.Fisheries.DeepSeaOpportunities2006
