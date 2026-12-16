import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Deep-sea fishing opportunities for 2005 and 2006: Council Regulation (EC)
No 2270/2004

Source: Council Regulation (EC) No 2270/2004 fixing for 2005 and 2006 the fishing
opportunities for Community fishing vessels for certain deep-sea fish stocks, OJ L 396,
31.12.2004, p. 4, ELI <http://data.europa.eu/eli/reg/2004/2270/oj>, consolidated version
02004R2270-20061211, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: two years, 2005 and 2006, and the specific conditions of use.
* Art. 2: the deep-sea fishing permit of Regulation 2347/2002, and the ICES and CECAF
  zones, two zone systems.
* Art. 3: the opportunities of the Annex.
* Art. 4: the allocation is without prejudice to five adjustment mechanisms (a) to (e)
  of Regulations 2371/2002, 2847/93 and 847/96.
* Art. 5: all quotas are analytic, and Art. 5(2) of Regulation 847/96 does not apply.
* Art. 6: retention and landing only for vessels of a Member State whose quota is not
  exhausted, with the scientific catches of Regulation 850/98 excepted from counting.
* Art. 7: three Orange Roughy Protection Areas (a), (b) and (c), the (a) polygon closed
  by repeating its first position, coordinates in WGS84; the vessels monitored by the
  Fisheries Monitoring Centres; the average transit speed not below 8 knots.
* Art. 8: for 2005, the effort (kW-days absent from port) of deep-sea permit holders
  must not exceed 90 % of the 2003 effort.
* Art. 9: entry on the day of publication, application from 1 January 2005.

Assumptions: none. Not modelled: the Annex's stock tables.
-/

namespace EuLaw.Fisheries.DeepSeaTacs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The effort cap (Art. 8) -/

/-- Art. 8: the 2005 effort cap is 90 % of the 2003 effort. -/
def effortCap (effort2003 : Nat) : Nat := effort2003 * 90 / 100

/-- With 1 000 kW-days in 2003, the cap is 900. -/
theorem cap_example : effortCap 1000 = 900 := by decide

/-- The cap is at most the 2003 effort. -/
theorem cap_bounded (e : Nat) : effortCap e ≤ e := by
  unfold effortCap
  calc e * 90 / 100 ≤ e * 100 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left e (by decide))
    _ = e := Nat.mul_div_left e (by decide)

/-- An effort within the cap. -/
def withinCap (effort2003 used : Nat) : Bool := decide (used ≤ effortCap effort2003)

/-- 900 of 1 000 is within. -/
theorem at_cap : withinCap 1000 900 = true := by decide

/-- 901 is not. -/
theorem above_cap : withinCap 1000 901 = false := by decide

/-! ## The transit speed (Art. 7) -/

/-- Art. 7(3): the average transit speed must be at least 8 knots. -/
def transitOk (knots : Nat) : Bool := decide (8 ≤ knots)

/-- 8 knots suffice. -/
theorem at_8 : transitOk 8 = true := by decide

/-- 7 do not. -/
theorem at_7 : transitOk 7 = false := by decide

/-! ## The protection areas (Art. 7) -/

/-- The positions of the (a) polygon, as printed, in degrees and minutes. -/
def areaAPositions : List String :=
  ["57 00 N 11 00 W", "57 00 N 8 30 W", "56 23 N 8 30 W", "55 00 N 9 38 W",
   "55 00 N 11 00 W", "57 00 N 11 00 W"]

/-- The (a) polygon is closed: its first and last positions coincide. -/
theorem areaA_closed : areaAPositions.head? = areaAPositions.getLast? := by decide

/-- It has five distinct vertices plus the repeated first one: six points. -/
theorem areaA_six : areaAPositions.length = 6 := rfl

/-- The polygon has five distinct positions. -/
theorem areaA_five_distinct : areaAPositions.dropLast.eraseDups.length = 5 := by decide

/-- The three Protection Areas. -/
def protectionAreas : List String := ["(a)", "(b)", "(c)"]

/-- Three areas. -/
theorem area_count : protectionAreas.length = 3 := rfl

/-- The reference standard of the coordinates. -/
def coordinateStandard : String := "WGS84"

/-! ## Landing conditions (Art. 6) -/

/-- Art. 6: landing is possible when the quota is not exhausted, or for scientific catches. -/
def canLand (quotaExhausted scientificCatch : Bool) : Bool :=
  !quotaExhausted || scientificCatch

/-- The four cases of Art. 6. -/
theorem landing_table :
    canLand false false = true ∧ canLand false true = true ∧
    canLand true true = true ∧ canLand true false = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- With the quota exhausted, only scientific catches land. -/
theorem only_scientific (b : Bool) : canLand true b = b := by
  cases b <;> rfl

/-! ## The adjustment mechanisms (Art. 4) -/

/-- The five mechanisms to which the allocation is without prejudice. -/
def adjustmentMechanisms : List String :=
  ["exchanges (Art. 20(5) of 2371/2002)", "reallocations (2847/93 and 2371/2002)",
   "additional landings (Art. 3 of 847/96)", "withheld quantities (Art. 4 of 847/96)",
   "deductions (Art. 5 of 847/96 and 2371/2002)"]

/-- Five mechanisms. -/
theorem mechanism_count : adjustmentMechanisms.length = 5 := rfl

/-- The two zone systems of the definitions. -/
def zoneSystems : List String := ["ICES", "CECAF"]

/-- Two. -/
theorem zone_count : zoneSystems.length = 2 := rfl

/-! ## Entry and application (Art. 9) -/

/-- Art. 9: entry on the publication day, for any date (the dayOfPublication rule). -/
def entryRule (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 9: the entry is the publication date. -/
theorem entry_is_publication (d : Date) : entryRule d = d := rfl

/-- Art. 9: application from 1 January 2005. -/
def appliesFrom : Date := ⟨2005, 1, 1⟩

/-- Art. 9: whether a date is covered. -/
def appliesOn (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 9: on 1 January 2005, applies. -/
theorem on_date : appliesOn ⟨2005, 1, 1⟩ = true := by decide

/-- Art. 9: on 31 December 2004, not yet. -/
theorem not_before : appliesOn ⟨2004, 12, 31⟩ = false := by decide

/-- The two years of the opportunities. -/
def years : List Nat := [2005, 2006]

/-- Two years. -/
theorem year_count : years.length = 2 := rfl

end EuLaw.Fisheries.DeepSeaTacs
