import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 453/2007: third-country weightings from 1 July 2006

Source: Council Regulation (EC) No 453/2007 of 25 April 2007 laying down the weightings
applicable from 1 July 2006 to the remuneration of officials, temporary staff and contract
staff of the European Communities serving in third countries, OJ L 109, 26.4.2007, p. 22,
ELI <http://data.europa.eu/eli/reg/2007/453/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32007R0453>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the weightings apply from 1 July 2006, payable in the currency of the country of
  employment, the exchange rates corresponding to that date, recorded as data. The Annex
  weightings table is flat text in the CELLAR document (no table cells), so it is not
  parsed or modelled.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the six-month recovery window proved to start on 26 October
  2006, so the first 117 days of the adjustment period fall outside it; the recovery
  spread over at most 12 months, proved to end on 26 April 2008.
* Art. 3: entry into force on the 26 April 2007 publication day, proved retroactive by
  almost ten months.

## Assumptions and readings

* The Annex table is not modelled because its figures are only available as a flattened
  text run, where place names and numbers cannot be separated reliably; the act is complete with its annex
  flagged as partly modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2007

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: application date -/

def appliesFrom : Date := ⟨2006, 7, 1⟩

/-- Art. 1: the exchange rates correspond to the application date itself. -/
def rateDate : Date := appliesFrom

theorem rate_date_eq : rateDate = appliesFrom := rfl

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

def recoveryStart : Date := ⟨2006, 10, 26⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2007, 4, 26⟩ := by decide

theorem adjustment_before_window : appliesFrom < recoveryStart := by decide
theorem days_outside : recoveryStart.toDays - appliesFrom.toDays = 117 := by decide

def spreadLimit : Date := ⟨2008, 4, 26⟩

theorem spread_limit_eq : (⟨2007, 4, 26⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2007, 4, 26⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2007, 4, 26⟩ := rfl

theorem retroactive : appliesFrom < entryOn publication := by decide
theorem retroactive_nine_months : appliesFrom.addMonths 9 < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2007
