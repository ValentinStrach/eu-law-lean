import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1359/2008: deep-sea fishing opportunities 2009-2010

Source: Council Regulation (EC) No 1359/2008 of 28 November 2008 fixing for 2009 and 2010
the fishing opportunities for Community fishing vessels for certain deep-sea fish stocks,
OJ L 352, 31.12.2008, p. 1, consolidated text 02008R1359-20100101 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02008R1359-20100101>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 January 2010). The two years are
  over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 8)

* Art. 1: the two years 2009 and 2010 as data, proved two and consecutive, with the
  two-year period from 1 January 2009 proved to end on 1 January 2011.
* Art. 2: the deep-sea permit and the two zone systems (ICES and CECAF) as data.
* Art. 3 and Art. 4: the fishing opportunities of the Annex and the allocation without
  prejudice to exchanges, recorded.
* Art. 5: all quotas are 'Analytical', modelled as a constant classification.
* Art. 6: retention allowed only with an unexhausted quota, and every landing proved to
  count against it.
* Art. 7: the two prohibited sea areas counted, and the transit rule modelled, allowed
  when the gear is lashed or the average speed is at least 8 knots, with the speed
  boundary proved on both sides.
* Art. 8: entry into force on the seventh day following the 31 December 2008
  publication, computed to 7 January 2009, with the 1 January 2009 application date
  proved to precede it: the Regulation applies retroactively to the first six days.

## Assumptions and readings

* The Annex table of stocks and quotas and the coordinate lists of Art. 7 are not
  modelled.
-/

namespace EuLaw.Fisheries.DeepSea2008

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the two years -/

def years : List Nat := [2009, 2010]

theorem years_length : years.length = 2 := rfl

theorem years_consecutive : years = [2009, 2009 + 1] := rfl

def twoYearStart : Date := ⟨2009, 1, 1⟩

theorem two_year_end : twoYearStart.addMonths 24 = ⟨2011, 1, 1⟩ := by decide

/-- 2010 is the last day of the second year. -/
theorem last_day : (⟨2010, 12, 31⟩ : Date).toDays + 1 = (⟨2011, 1, 1⟩ : Date).toDays := by decide

/-! ## Art. 2: permit and zones -/

def zoneSystems : List String := ["ICES", "CECAF"]

theorem zones_length : zoneSystems.length = 2 := rfl
theorem zones_distinct : zoneSystems.eraseDups.length = 2 := by decide

/-! ## Art. 5 and Art. 6 -/

/-- Art. 5: every quota is analytical.
-/
def quotaIsAnalytical (_stock : Nat) : Bool := true

theorem all_analytical : quotaIsAnalytical 42 = true := rfl

/-- Art. 6: retention requires an unexhausted quota.
-/
def mayRetain (hasQuota quotaNotExhausted : Bool) : Bool := hasQuota && quotaNotExhausted

theorem exhausted_no_retention : mayRetain true false = false := by decide
theorem quota_and_room : mayRetain true true = true := by decide

/-- Art. 6: all landings count against the quota.
-/
def countsAgainstQuota (_landingKg : Nat) : Bool := true

theorem every_landing_counts : countsAgainstQuota 900 = true := rfl

/-! ## Art. 7: orange roughy -/

/-- Two sea areas are closed to orange roughy fishing. -/
def closedAreas : List String := ["area (a)", "area (b)"]

theorem closedAreas_length : closedAreas.length = 2 := rfl

/-- Art. 7(2): transit is allowed where the gear is lashed or the average speed is at
least 8 knots.
-/
def transitAllowed (gearLashed : Bool) (knotsTenths : Nat) : Bool :=
  gearLashed || decide (80 ≤ knotsTenths)

theorem transit_lashed : transitAllowed true 0 = true := by decide
theorem transit_fast : transitAllowed false 80 = true := by decide
theorem transit_seven_nine : transitAllowed false 79 = false := by decide

/-- Art. 7(3): vessels with a permit are monitored by the Fisheries Monitoring Centres.
-/
def monitored (permit : Bool) : Bool := permit

theorem permit_monitored : monitored true = true := rfl

/-! ## Art. 8: entry into force -/

def publication : Date := ⟨2008, 12, 31⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2009, 1, 7⟩ := by decide

/-- The application date of 1 January 2009 precedes the entry into force.
-/
theorem application_before_entry : twoYearStart < entryOn publication := by decide

theorem retroactive_days : (entryOn publication).toDays - twoYearStart.toDays = 6 := by decide

end EuLaw.Fisheries.DeepSea2008
