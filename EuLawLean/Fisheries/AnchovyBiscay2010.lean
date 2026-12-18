import EuLawLean.Time.Calendar

/-!
# Fishing opportunities for anchovy in the Bay of Biscay, 2010/11:
Council Regulation (EC) No 685/2010

Source: Council Regulation (EC) No 685/2010 of 26 July 2010 establishing the fishing
opportunities for anchovy in the Bay of Biscay for the 2010/11 fishing season, OJ L 199,
29.7.2010, p. 1, ELI <http://data.europa.eu/eli/reg/2010/685/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the TAC and its allocation for the season from 1 July 2010 to 30 June 2011,
  ICES Zone VIII: Spain 14 040 t, France 1 560 t, EU 15 600, TAC 15 600.
* Art. 1(2): the conditions of Arts. 7, 10 and 13 of Regulation 53/2010.
* Art. 2: the anchovy entry of Annex IA to Regulation 53/2010 becomes Spain 6 300,
  France 700, EU 7 000, TAC 7 000, applicable from 1 January to 30 June 2010.
* Art. 3: entry into force the day after publication, application from 1 July 2010, except
  Art. 2, from 1 January 2010.

Assumptions: quotas in tonnes live weight. Not modelled: the stock assessment.
-/

namespace EuLaw.Fisheries.AnchovyBiscay2010

open EuLaw.Time

/-!
## The season TAC (Art. 1)
-/

/-- The Spanish allocation, 14 040 t. -/
def spainT : Nat := 14040

/-- The French allocation, 1 560 t. -/
def franceT : Nat := 1560

/-- The EU total, 15 600 t. -/
def euT : Nat := 15600

/-- The two allocations make the total. -/
theorem allocation_sum : spainT + franceT = euT := by decide

/-- Spain holds 90 %.
    -/
theorem spain_ninety : spainT * 100 = euT * 90 := by decide

/-- France holds 10 %.
    -/
theorem france_ten : franceT * 100 = euT * 10 := by decide

/-- The TAC equals the EU total.
    -/
def tacT : Nat := 15600

/-- They are equal.
    -/
theorem tac_eq : tacT = euT := rfl

/-!
## The amended entry (Art. 2)
-/

/-- The Spanish figure for 1 January to 30 June 2010, 6 300 t. -/
def spainAmendedT : Nat := 6300

/-- The French one, 700 t. -/
def franceAmendedT : Nat := 700

/-- The amended EU figure, 7 000 t. -/
def euAmendedT : Nat := 7000

/-- The amended figures make their total. -/
theorem amended_sum : spainAmendedT + franceAmendedT = euAmendedT := by decide

/-- The 90 % share is kept in the amendment.
    -/
theorem amended_ninety : spainAmendedT * 100 = euAmendedT * 90 := by decide

/-- The amended TAC is below the season TAC.
    -/
theorem amended_below : euAmendedT < euT := by decide

/-!
## Periods (Arts. 1 to 3)
-/

/-- The season starts on 1 July 2010.
    -/
def seasonStart : Date := ⟨2010, 7, 1⟩

/-- And ends on 30 June 2011.
    -/
def seasonEnd : Date := ⟨2011, 6, 30⟩

/-- The season is ordered.
    -/
theorem season_ordered : seasonStart.toDays < seasonEnd.toDays := by decide

/-- Twelve months after the start is 1 July 2011.
    -/
theorem twelve_months : seasonStart.addMonths 12 = ⟨2011, 7, 1⟩ := by decide

/-- The last day is the day before.
    -/
theorem last_day : seasonEnd.addDays 1 = ⟨2011, 7, 1⟩ := by decide

/-- The period of the amended entry, from 1 January 2010.
    -/
def amendedStart : Date := ⟨2010, 1, 1⟩

/-- Six months later is 1 July 2010, the start of the season.
    -/
theorem amended_six_months : amendedStart.addMonths 6 = seasonStart := by decide

/-- The amended period ends the day before the season starts.
    -/
theorem amended_before_season : (⟨2010, 6, 30⟩ : Date).addDays 1 = seasonStart := by decide

/-!
## Retroactive application (Art. 3)
-/

/-- The Regulation was adopted on 26 July 2010.
    -/
def adoptedOn : Date := ⟨2010, 7, 26⟩

/-- The season application from 1 July 2010 precedes the adoption.
    -/
theorem retroactive : seasonStart.toDays < adoptedOn.toDays := by decide

/-- By twenty-five days.
    -/
theorem twenty_five_days : adoptedOn.toDays - seasonStart.toDays = 25 := by decide

end EuLaw.Fisheries.AnchovyBiscay2010
