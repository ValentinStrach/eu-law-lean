import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 64/2004: third-country weightings from 1 July 2003

Source: Council Regulation (EC, Euratom) No 64/2004 of 22 December 2003 laying down the
weightings applicable from 1 July 2003 to the remuneration of officials of the European
Communities serving in third countries, OJ L 10, 16.1.2004, p. 1, ELI
<http://data.europa.eu/eli/reg/2004/64/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004R0064>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the weightings apply from 1 July 2003, payable in the currency of the country of
  employment, with the exchange rates of the preceding month, proved to be June 2003 and
  to precede the application date. The Annex weightings table is a placeholder in the
  CELLAR text and is not modelled.
* Art. 2(1) and (2): back-payments on an increase and retrospective downward adjustments
  on a reduction, as mutually exclusive comparisons.
* Art. 2(2): recovery of overpaid sums restricted to the six months preceding the entry
  into force, proved to start on 16 July 2003, so the first 15 days of the adjustment
  period (from 1 July 2003) fall outside it; the recovery spread over at most 12 months,
  proved to end on 16 January 2005.
* Art. 3: entry into force on the publication day of 16 January 2004, proved to be the
  publication date itself, and retroactive by more than six months.

## Assumptions and readings

* The Annex table is not readable in the fetched text, so the act is complete with its annex flagged as partly modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: application date and exchange rates -/

def appliesFrom : Date := ⟨2003, 7, 1⟩
def rateMonth : Date := ⟨2003, 6, 1⟩

theorem rate_month_before : rateMonth < appliesFrom := by decide
theorem rate_month_successor : rateMonth.addMonths 1 = appliesFrom := by decide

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

/-- The adjustment period runs from 1 July 2003. -/
def adjustmentStart : Date := ⟨2003, 7, 1⟩

/-- The six-month recovery window before the 16 January 2004 entry into force starts on
16 July 2003. -/
def recoveryStart : Date := ⟨2003, 7, 16⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2004, 1, 16⟩ := by decide

/-- The adjustment period starts before the recovery window: the first 15 days are not
recoverable. -/
theorem adjustment_before_window : adjustmentStart < recoveryStart := by decide
theorem days_outside : recoveryStart.toDays - adjustmentStart.toDays = 15 := by decide

/-- The recovery spread of at most 12 months ends on 16 January 2005. -/
def spreadLimit : Date := ⟨2005, 1, 16⟩

theorem spread_limit_eq : (⟨2004, 1, 16⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2004, 1, 16⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2004, 1, 16⟩ := rfl

/-- The weightings apply from 1 July 2003, before the 16 January 2004 entry into force:
the act is retroactive. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

/-- The retroactivity spans more than six months. -/
theorem retroactive_six_months : appliesFrom.addMonths 6 < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2004
