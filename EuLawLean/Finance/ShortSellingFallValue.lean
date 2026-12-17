import EuLawLean.Time.Calendar

/-!
# Delegated Regulation (EU) No 919/2012: the fall in value for short selling

Source: Commission Delegated Regulation (EU) No 919/2012 of 5 July 2012 supplementing
Regulation (EU) No 236/2012 of the European Parliament and of the Council on short selling and
certain aspects of credit default swaps with regard to regulatory technical standards for the
method of calculation of the fall in value for liquid shares and other financial instruments,
OJ L 274, 9.10.2012, p. 16, ELI <http://data.europa.eu/eli/reg_del/2012/919/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32012R0919>) on 17 December 2026.

## Legal status on 17 December 2026

* In force (the RTS under Regulation 236/2012).

## Provisions modelled

* Art. 1(1): the 10 % significant fall for liquid shares, with a comparison by
  cross-multiplication in basis points (no division), proved to trigger at exactly 10 %, not
  at 8.99 %, to trigger at 10.1 %, and not to trigger without a fall or on a rise.
* Art. 2(2): the exclusion of corporate actions, proved on a 2-for-1 split: the halved
  previous price against 500 is no fall, while the same price without the split adjustment is
  a 50 % fall.
* Art. 3(2) to (4): the three measurement bases (price, yield curve, yield variation) as data
  of a 3-element list.
* Art. 5: entry into force on 10 October 2012, the day after the OJ of 9 October 2012, and
  application from 1 November 2012, the 22-day gap computed.

## Assumptions and readings

* Prices are natural numbers in the same unit, percentages in basis points.
* The thresholds of Delegated Regulation 918/2012 for the other instruments are data of that
  act, not modelled.
-/

namespace EuLaw.Finance.ShortSellingFallValue

open EuLaw.Time

/-! ## Art. 1: the 10 % threshold -/

/-- Art. 1(1): the significant fall for liquid shares, 10 %. -/
def liquidShareFallPct : Nat := 10

/-- A fall reaches a threshold, compared by cross-multiplication in basis points so that no
    division rounds the result. -/
def fellBy (previous current thresholdBp : Nat) : Bool :=
  decide (previous * thresholdBp ≤ (previous - current) * 10000)

/-- Exactly 10 % of 1 000: 900 triggers. -/
theorem exactly_ten : fellBy 1000 900 1000 = true := by decide

/-- 8.99 % does not. -/
theorem just_under_ten : fellBy 1000 901 1000 = false := by decide

/-- 10.1 % does. -/
theorem just_over_ten : fellBy 1000 899 1000 = true := by decide

/-- No fall, no trigger. -/
theorem no_fall : fellBy 1000 1000 1000 = false := by decide

/-- A rise is no fall (truncated subtraction). -/
theorem rise : fellBy 1000 1200 1000 = false := by decide

/-! ## Art. 2(2): corporate actions -/

/-- A 2-for-1 split halves the previous price: 500 against the halved 500 is no fall. -/
theorem split_no_fall : fellBy (1000 / 2) 500 1000 = false := by decide

/-- Without the split adjustment, the same 500 would be a 50 % fall. -/
theorem without_split : fellBy 1000 500 1000 = true := by decide

/-! ## Art. 3: the measurement bases -/

/-- The bases of Art. 3(2) to (4). -/
inductive MeasurementBase where
  | price
  | yieldCurve
  | yieldVariation
  deriving DecidableEq, Repr

/-- Art. 3(2) price, (3) yield curve, (4) yield variation. -/
def bases : List MeasurementBase := [.price, .yieldCurve, .yieldVariation]

theorem bases_length : bases.length = 3 := rfl

theorem bases_nodup : bases.Nodup := by decide

/-! ## Art. 5: dates -/

/-- OJ L 274 of 9 October 2012. -/
def publication : Date := ⟨2012, 10, 9⟩

/-- Entry into force the next day. -/
def entryDate : Date := ⟨2012, 10, 10⟩

/-- Application from 1 November 2012. -/
def applicationDate : Date := ⟨2012, 11, 1⟩

/-- Entry after publication. -/
theorem entry_after_publication : publication < entryDate := by decide

/-- Application after entry into force. -/
theorem application_after_entry : entryDate < applicationDate := by decide

/-- Twenty-two days between them. -/
theorem gap_days : applicationDate.toDays - entryDate.toDays = 22 := by decide

end EuLaw.Finance.ShortSellingFallValue
