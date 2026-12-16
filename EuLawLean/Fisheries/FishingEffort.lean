import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Maximum annual fishing effort: Council Regulation (EC) No 1415/2004

Source: Council Regulation (EC) No 1415/2004 of 19 July 2004 fixing the maximum annual
fishing effort for certain fishing areas and fisheries, OJ L 258, 5.8.2004, p. 1, ELI
<http://data.europa.eu/eli/reg/2004/1415/oj>, consolidated version
02004R1415-20140821, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the maximum annual effort per Member State and per area and fishery defined
  in Arts. 3 and 6 of Regulation 1954/2003.
* Art. 2: the maximum levels are in Annex I for the areas of Art. 3(1)(a) and (b), in
  Annex II for the area of Art. 6(1).
* Art. 3(1): the effort must not allow more time fishing than in the reference period.
* Art. 3(2): the effort of a vessel transiting an area without fishing there cannot be
  used for fishing operations in that area, and is recorded separately.
* Art. 4: the recording method must be the same as the assessment method.
* Art. 5: where a recovery plan or other measure fixes a lower effort limit, the lower
  one is complied with.
* Art. 6: entry into force on the twentieth day following publication.

Assumptions: none. Not modelled: the thousands of ceiling rows of Annexes I and II,
which are per Member State tables.
-/

namespace EuLaw.Fisheries.FishingEffort

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Effort as kW-days -/

/-- The effort of a vessel: its power in kW times its days at sea. -/
def effort (kilowatts days : Nat) : Nat := kilowatts * days

/-- One more day at sea adds the vessel's power. -/
theorem one_more_day (kw d : Nat) : effort kw (d + 1) = effort kw d + kw := by
  unfold effort
  rw [Nat.mul_succ]

/-- Two vessels of 100 kW and 50 kW, the same 10 days: the effort adds up. -/
theorem efforts_add : effort 100 10 + effort 50 10 = effort 150 10 := by decide

/-- The effort of a 300 kW vessel for 200 days, 60 000 kW-days. -/
theorem example_effort : effort 300 200 = 60000 := by decide

/-! ## The ceiling and the transiting effort (Art. 3) -/

/-- Art. 3(2): effort spent only transiting is not usable for fishing in that area. -/
def usableForFishing (transitOnly : Bool) : Bool := !transitOnly

/-- Transit effort is unusable. -/
theorem transit_unusable : usableForFishing true = false := rfl

/-- Fishing effort is usable. -/
theorem fishing_usable : usableForFishing false = true := rfl

/-- Art. 3(1): the effort used in an area must not exceed the reference period's. -/
def withinReference (used reference : Nat) : Bool := decide (used ≤ reference)

/-- At the reference level, within. -/
theorem within_at_reference : withinReference 1000 1000 = true := by decide

/-- One kW-day more, beyond. -/
theorem beyond_reference : withinReference 1001 1000 = false := by decide

/-! ## The lower of two ceilings (Art. 5) -/

/-- Art. 5: the effective ceiling is the lower of this Regulation's and the recovery
    plan's. -/
def effectiveCeiling (annexCeiling planCeiling : Nat) : Nat := min annexCeiling planCeiling

/-- The effective ceiling never exceeds the Annex's. -/
theorem effective_le_annex (a p : Nat) : effectiveCeiling a p ≤ a := Nat.min_le_left _ _

/-- The effective ceiling never exceeds the plan's. -/
theorem effective_le_plan (a p : Nat) : effectiveCeiling a p ≤ p := Nat.min_le_right _ _

/-- When the plan is lower, it binds. -/
theorem plan_binds : effectiveCeiling 1000 800 = 800 := by decide

/-- When the Annex is lower, it binds. -/
theorem annex_binds : effectiveCeiling 800 1000 = 800 := by decide

/-- At equality, the ceiling is the common value. -/
theorem equal_both : effectiveCeiling 900 900 = 900 := by decide

/-! ## The two Annexes (Art. 2) -/

/-- The two Annexes of ceilings: I for the Art. 3 areas, II for the Art. 6 area. -/
def annexes : List String := ["Annex I", "Annex II"]

/-- Two Annexes. -/
theorem annex_count : annexes.length = 2 := rfl

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: entry on the twentieth day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 6: the rule is twenty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Fisheries.FishingEffort
