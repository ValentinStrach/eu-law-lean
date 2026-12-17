import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 679/2013: third-country weightings 2011-2012 and from July 2012

Source: Council Regulation (EU) No 679/2013 of 15 July 2013 laying down the weightings
applicable from 1 July 2011 to 30 June 2012 and the weightings applicable from 1 July 2012
to the remuneration of officials, temporary staff and contract staff of the European Union
serving in third countries, OJ L 195, 18.7.2013, p. 3, ELI
<http://data.europa.eu/eli/reg/2013/679/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R0679>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1(1), (2): the Annex I period from 1 July 2011 to 30 June 2012 and the Annex II
  weightings from 1 July 2012, proved to follow the first period without gap or overlap.
* Art. 1(3): the exchange rates of 1 July 2011 and 1 July 2012 respectively, recorded.
  The Annex tables themselves are not modelled.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the six-month recovery window proved to start on 18 January
  2013, so the first 567 days of the adjustment period (from 1 July 2011) fall outside
  it, the recovery covering only the last six months; the recovery spread over at most
  12 months, proved to end on 18 July 2014.
* Art. 3: entry into force on the 18 July 2013 publication day, proved retroactive by two
  years for the first period.

## Assumptions and readings

* The Annex weightings tables are not modelled: the act is marked partial.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the two periods -/

/-- Art. 1(1): the first period opens on 1 July 2011. -/
def firstFrom : Date := ⟨2011, 7, 1⟩

/-- And closes on 30 June 2012. -/
def firstTo : Date := ⟨2012, 6, 30⟩

/-- Art. 1(2): the second set of weightings applies from 1 July 2012. -/
def secondFrom : Date := ⟨2012, 7, 1⟩

/-- The second period starts the day after the first ends: no gap, no overlap. -/
theorem periods_consecutive : firstTo.toDays + 1 = secondFrom.toDays := by decide

/-- The first period lasts exactly one year. -/
theorem first_period_one_year : firstFrom.addMonths 12 = secondFrom := by decide

/-- Art. 1(3): the two exchange-rate dates. -/
def rateDates : List Date := [⟨2011, 7, 1⟩, ⟨2012, 7, 1⟩]

theorem rateDates_length : rateDates.length = 2 := rfl
theorem rateDates_ordered : (⟨2011, 7, 1⟩ : Date) < ⟨2012, 7, 1⟩ := by decide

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

/-- The adjustment period starts on 1 July 2011. -/
def adjustmentStart : Date := ⟨2011, 7, 1⟩

/-- The six-month recovery window before the 18 July 2013 entry into force starts on
18 January 2013. -/
def recoveryStart : Date := ⟨2013, 1, 18⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2013, 7, 18⟩ := by decide

/-- Only the last six months are recoverable: 567 days of the adjustment period fall
outside the window. -/
theorem days_outside : recoveryStart.toDays - adjustmentStart.toDays = 567 := by decide

/-- The adjustment period starts with the first Annex I period. -/
theorem adjustment_start_eq_first : adjustmentStart = firstFrom := rfl

/-- The recovery spread of at most 12 months ends on 18 July 2014. -/
def spreadLimit : Date := ⟨2014, 7, 18⟩

theorem spread_limit_eq : (⟨2013, 7, 18⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2013, 7, 18⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2013, 7, 18⟩ := rfl

/-- The first period's weightings apply two years before the entry into force: 1 July
2013, seventeen days before it. -/
theorem retroactive_two_years : firstFrom.addMonths 24 < entryOn publication := by decide

theorem two_years_is_july_2013 : firstFrom.addMonths 24 = ⟨2013, 7, 1⟩ := by decide

/-- Even the second period started a year before it. -/
theorem second_period_retroactive : secondFrom < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2013
