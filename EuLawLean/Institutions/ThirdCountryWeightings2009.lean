import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 613/2009: third-country weightings from 1 July 2008

Source: Council Regulation (EC) No 613/2009 of 6 July 2009 laying down the weightings
applicable from 1 July 2008 to the remuneration of officials, temporary staff and contract
staff of the European Communities serving in third countries, OJ L 181, 14.7.2009, p. 1,
ELI <http://data.europa.eu/eli/reg/2009/613/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32009R0613>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the weightings apply from 1 July 2008, payable in the currency of the country of
  employment, the exchange rates corresponding to that date, recorded as data. The Annex
  weightings table is flat text in the CELLAR document (no table cells), so it is not
  parsed or modelled.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the six-month recovery window proved to start on 14 January
  2009, so the first 197 days of the adjustment period fall outside it; the recovery
  spread over at most 12 months, proved to end on 14 July 2010.
* Art. 3: entry into force on the 14 July 2009 publication day, proved retroactive by
  more than a year.

## Assumptions and readings

* The Annex table is not modelled because its figures are only available as a flattened
  text run; the act is complete with its annex flagged as partly modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: application date -/

def appliesFrom : Date := ⟨2008, 7, 1⟩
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

def recoveryStart : Date := ⟨2009, 1, 14⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2009, 7, 14⟩ := by decide

theorem adjustment_before_window : appliesFrom < recoveryStart := by decide
theorem days_outside : recoveryStart.toDays - appliesFrom.toDays = 197 := by decide

def spreadLimit : Date := ⟨2010, 7, 14⟩

theorem spread_limit_eq : (⟨2009, 7, 14⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2009, 7, 14⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2009, 7, 14⟩ := rfl

theorem retroactive : appliesFrom < entryOn publication := by decide
theorem retroactive_year : appliesFrom.addMonths 12 < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2009
