import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1338/2003: third-country weightings from 1 January 2003

Source: Council Regulation (EC, Euratom) No 1338/2003 of 22 May 2003 laying down the
weightings applicable from 1 January 2003 to the remuneration of officials of the European
Communities serving in third countries, OJ L 189, 29.7.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/1338/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32003R1338>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the annual successors, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the weightings apply from 1 January 2003, payable in the currency of the
  country of employment, with the exchange rates of the month preceding that date, proved
  to be December 2002 and to precede 1 January 2003. The Annex weightings themselves are a
  table placeholder in the CELLAR text and are not modelled.
* Art. 2(1) and (2): back-payments on an increase and retrospective downward adjustments
  on a reduction, modelled as mutually exclusive comparisons.
* Art. 2(2): the recovery of overpaid sums restricted to the six months preceding the
  entry into force, proved to start on 29 January 2003, so the first 28 days of the
  adjustment period (from 1 January 2003) fall outside it, and the recovery spread over
  at most 12 months, proved to end on 29 July 2004.
* Art. 3: entry into force on the publication day of 29 July 2003, proved to be the
  publication date itself.

## Assumptions and readings

* The yearly third-country weighting tables repeat this act's structure (the same
  recovery rules appear in Regulation 1414/2013).
* The Annex table is not readable in the fetched text, so the act is complete with its annex flagged as partly modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: application date and exchange rates -/

/-- Art. 1: the weightings apply from 1 January 2003. -/
def appliesFrom : Date := ⟨2003, 1, 1⟩

/-- Art. 1: the exchange rates are those of the month preceding that date, that is
December 2002. -/
def rateMonth : Date := ⟨2002, 12, 1⟩

/-- The rate month precedes the application date. -/
theorem rate_month_before : rateMonth < appliesFrom := by decide

/-- December 2002 is exactly the month before: one month later is 1 January 2003. -/
theorem rate_month_successor : rateMonth.addMonths 1 = appliesFrom := by decide

/-! ## Art. 2: back-payments, downward adjustments and recovery -/

/-- Art. 2(1): back-payments are owed on an increase of remuneration. -/
def backPaymentsOwed (previousW newW : Nat) : Bool := previousW < newW

/-- Art. 2(2): a retrospective downward adjustment is made on a reduction. -/
def downwardAdjustment (previousW newW : Nat) : Bool := newW < previousW

/-- The two cases exclude each other. -/
theorem exclusive (p n : Nat) :
    (backPaymentsOwed p n && downwardAdjustment p n) = false := by
  cases hp : backPaymentsOwed p n with
  | false => exact Bool.false_and _
  | true =>
    simp only [backPaymentsOwed, decide_eq_true_eq] at hp
    rw [Bool.true_and]
    exact decide_eq_false (Nat.lt_asymm hp)

/-- The downward adjustment period runs from 1 January 2003 to the entry into force. -/
def adjustmentStart : Date := ⟨2003, 1, 1⟩

/-- Art. 2(2): recovery is restricted to the six months preceding the entry into force of
29 July 2003, so the window starts on 29 January 2003. -/
def recoveryStart : Date := ⟨2003, 1, 29⟩

theorem recovery_start_six_months :
    recoveryStart.addMonths 6 = ⟨2003, 7, 29⟩ := by decide

/-- The adjustment period starts before the recovery window: the first 28 days are not
recoverable. -/
theorem adjustment_before_window : adjustmentStart < recoveryStart := by decide

/-- That is 28 days outside the window. -/
theorem days_outside : recoveryStart.toDays - adjustmentStart.toDays = 28 := by decide

/-- Art. 2(2): the recovery is spread over at most 12 months from the entry into force.
-/
def spreadLimit : Date := ⟨2004, 7, 29⟩

theorem spread_limit_eq : (⟨2003, 7, 29⟩ : Date).addMonths 12 = spreadLimit := by decide

/-- The spread limit comes after the recovery window start by 18 months. -/
theorem spread_after_window : recoveryStart.addMonths 18 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 189 of 29 July 2003. -/
def publication : Date := ⟨2003, 7, 29⟩

/-- Art. 3: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2003, 7, 29⟩ := rfl

/-- The weightings apply from 1 January 2003, before the 29 July 2003 entry into force:
the act is retroactive by almost seven months. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2003
