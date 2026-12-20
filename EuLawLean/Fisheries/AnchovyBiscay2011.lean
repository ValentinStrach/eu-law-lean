import EuLawLean.Time.Calendar

/-!
# Fishing opportunities for anchovy in the Bay of Biscay:
Council Regulation (EC) No 716/2011

Source: Council Regulation (EC) No 716/2011 of 19 July 2011 establishing the fishing
opportunities for anchovy in the Bay of Biscay for the 2011/2012 fishing season, OJ L 193,
22.7.2011, p. 1, ELI <http://data.europa.eu/eli/reg/2011/716/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the TAC and its allocation for the season from 1 July 2011 to 30 June 2012,
  for anchovy in ICES Subarea VIII: Spain 26 730 t, France 2 970 t, EU 29 700, TAC 29 700.
* Art. 1(2): the conditions of Arts. 9, 12 and 14 of Regulation 57/2011.
* Art. 1(3): an analytical TAC, with Arts. 3(2), 3(3) and 4 of Regulation 847/96 applying.
* Art. 2: entry into force on the day following publication, application from 1 July 2011,
  which precedes the 19 July adoption, so retroactively.

Assumptions: quotas in tonnes live weight. Not modelled: the stock assessment itself.
-/

namespace EuLaw.Fisheries.AnchovyBiscay2011

open EuLaw.Time

/-!
## The allocation (Art. 1)
-/

/-- The Spanish allocation, 26 730 t.
    -/
def spainT : Nat := 26730

/-- The French allocation, 2 970 t.
    -/
def franceT : Nat := 2970

/-- The EU total, 29 700 t.
    -/
def euT : Nat := 29700

/-- The two national allocations make the EU total.
    -/
theorem allocation_sum : spainT + franceT = euT := by decide

/-- Spain holds 90 % of the total.
    -/
theorem spain_ninety : spainT * 100 = euT * 90 := by decide

/-- France holds 10 %.
    -/
theorem france_ten : franceT * 100 = euT * 10 := by decide

/-- The two shares make the whole.
    -/
theorem shares_sum : 90 + 10 = 100 := by decide

/-- Spain's share exceeds France's.
    -/
theorem spain_larger : franceT < spainT := by decide

/-- The TAC equals the EU total.
    -/
def tacT : Nat := 29700

/-- They are equal.
    -/
theorem tac_eq_eu : tacT = euT := rfl

/-!
## The season (Art. 1)
-/

/-- The season starts on 1 July 2011.
    -/
def seasonStart : Date := ⟨2011, 7, 1⟩

/-- And ends on 30 June 2012.
    -/
def seasonEnd : Date := ⟨2012, 6, 30⟩

/-- The season is ordered.
    -/
theorem season_ordered : seasonStart.toDays < seasonEnd.toDays := by decide

/-- Twelve months after the start is 1 July 2012.
    -/
theorem twelve_months : seasonStart.addMonths 12 = ⟨2012, 7, 1⟩ := by decide

/-- The last day is the day before.
    -/
theorem last_day : seasonEnd.addDays 1 = ⟨2012, 7, 1⟩ := by decide

/-!
## Retroactive application (Art. 2)
-/

/-- The Regulation was adopted on 19 July 2011.
    -/
def adoptedOn : Date := ⟨2011, 7, 19⟩

/-- It applies from 1 July 2011, before the adoption: retroactive effect.
    -/
theorem retroactive : seasonStart.toDays < adoptedOn.toDays := by decide

/-- By eighteen days.
    -/
theorem eighteen_days : adoptedOn.toDays - seasonStart.toDays = 18 := by decide

/-- The entry into force follows the adoption.
    -/
def entryNotBefore : Date := adoptedOn

/-- A fortiori it precedes the application date's 18-day gap being closed: the application
    date is before the adoption, hence before the entry.
    -/
theorem application_before_entry : seasonStart.toDays < entryNotBefore.toDays := by decide

end EuLaw.Fisheries.AnchovyBiscay2011
