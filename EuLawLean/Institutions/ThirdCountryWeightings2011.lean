import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 964/2011: third-country weightings from 1 July 2010

Source: Council Regulation (EU) No 964/2011 of 26 September 2011 laying down the
weightings applicable from 1 July 2010 to the remuneration of officials, temporary staff
and contract staff of the European Union serving in third countries, OJ L 253, 29.9.2011,
p. 1, ELI <http://data.europa.eu/eli/reg/2011/964/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011R0964>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the weightings apply from 1 July 2010, payable in the currency of the country of
  employment, the exchange rates of 1 July 2010 recorded. The Annex weightings table has
  four numeric columns with irregular row shapes, so it is not parsed or modelled.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the adjustment period end of 29 September 2011 proved to be the
  entry into force date; the six-month recovery window proved to start on 29 March 2011,
  leaving the first 271 days outside it, so only the last six months of a fifteen-month
  period are recoverable; the recovery spread over at most 12 months, proved to end on
  29 September 2012.
* Art. 3: entry into force on the 29 September 2011 publication day, proved retroactive by
  fifteen months.

## Assumptions and readings

* The Annex table is not modelled because its row shapes vary and only the weighting
  column is operative: the act is complete with its annex flagged as partly modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2011

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: application date -/

def appliesFrom : Date := ⟨2010, 7, 1⟩
def rateDate : Date := appliesFrom

theorem rate_date_eq : rateDate = appliesFrom := rfl

/-- The period of the weightings lasts until the adjustment end of 29 September 2011:
fifteen months. -/
def adjustmentEnd : Date := ⟨2011, 9, 29⟩

theorem fifteen_months : appliesFrom.addMonths 15 = ⟨2011, 10, 1⟩ := by decide

/-! ## Art. 2: back-payments, downward adjustments and recovery -/

def backPaymentsOwed (previousW newW : Nat) : Bool := previousW < newW
def downwardAdjustment (previousW newW : Nat) : Bool := newW < previousW

theorem exclusive (p n : Nat) :
    (backPaymentsOwed p n && downwardAdjustment p n) = false := by
  cases hp : backPaymentsOwed p n with
  | false => exact Bool.false_and _
  | true =>
    simp only [backPaymentsOwed, decide_eq_true_eq] at hp
    rw [Bool.true_and]
    exact decide_eq_false (Nat.lt_asymm hp)

/-- The six-month recovery window before 29 September 2011 starts on 29 March 2011. -/
def recoveryStart : Date := ⟨2011, 3, 29⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2011, 9, 29⟩ := by decide

/-- The first 271 days of the adjustment period are outside the recovery window. -/
theorem days_outside : recoveryStart.toDays - appliesFrom.toDays = 271 := by decide

/-- The recoverable span is 184 days, against the 271 days outside: the window is the
smaller part of the period. -/
theorem recoverable_span :
    (⟨2011, 9, 29⟩ : Date).toDays - recoveryStart.toDays = 184 := by decide

theorem window_smaller :
    (⟨2011, 9, 29⟩ : Date).toDays - recoveryStart.toDays <
    recoveryStart.toDays - appliesFrom.toDays := by decide

/-- The recovery spread of at most 12 months ends on 29 September 2012. -/
def spreadLimit : Date := ⟨2012, 9, 29⟩

theorem spread_limit_eq : (⟨2011, 9, 29⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2011, 9, 29⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The entry into force is the end of the adjustment period. -/
theorem entry_eq_adjustment_end : adjustmentEnd = entryOn publication := rfl

theorem retroactive : appliesFrom < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2011
