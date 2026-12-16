import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Voluntary modulation of direct payments: Regulation (EC) No 378/2007

Source: Council Regulation (EC) No 378/2007 of 20 March 2007 laying down rules for
voluntary modulation of direct payments provided for in Regulation (EC) No 1782/2003,
OJ L 95, 5.4.2007, p. 1, ELI <http://data.europa.eu/eli/reg/2007/378/oj>, consolidated
version 02007R0378-20111228 (Regulations 73/2009 and 1312/2011), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): Member States applying the additional reductions of Regulation 1655/2004 or
  derogating from co-financing may apply voluntary modulation to direct payments for the
  period 2007 to 2012.
* Art. 1(2): the net amounts are available in the Member State where generated, as
  rural-development support of the EAFRD.
* Art. 1(3): the reduction basis is that of Art. 7 of Regulation 73/2009.
* Art. 1(4): a single rate per calendar year, possibly in pre-established steps, with a
  maximum reduction of 20 %.
* Art. 1(5): from the voluntary rate is deducted the Art. 7 rate reduced by five
  percentage points, with both the deducted percentage and the final rate at or above
  0.
* Art. 2(1): the Member States communicate their rate within two months of entry into
  force.
* Art. 2(2): an impact assessment precedes the communication.
* Art. 3(1): derogations for regionalised single payment Member States: the EUR 5 000
  exclusion not taken into account, and regionally differentiated rates with 20 % as
  maximum per region.
* Art. 3(2): the regional information submitted within two months.
* Art. 4: the Commission fixes the net amounts by implementing acts, added to the annual
  rural-development breakdown; Member States may waive the ceilings; Art. 25 of
  Regulation 1290/2005 does not apply to those amounts.
* Art. 5: the monitoring report is due by 30 September 2008.
* Art. 6 and Art. 6a: implementing acts, with the Rural Development Committee and the
  Committee on the agricultural funds, under the examination procedure.
* Art. 7: the Commission reports to the Parliament and Council.
* Art. 8 and Art. 9: validity of the references to the repealed Regulation 1782/2003 (by
  the correlation table) and entry into force on the seventh day following publication
  (OJ of 5 April 2007, so 12 April 2007).

Assumptions: rates in basis points. The modulation window of Art. 1(1) ends on
31 December 2012.
-/

namespace EuLaw.Agriculture.VoluntaryModulation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The rate and its maximum (Art. 1) -/

/-- Art. 1(4): the maximum reduction, 20 % in basis points. -/
def maxRateBp : Nat := 2000

/-- Art. 1(4): whether a rate is within the maximum. -/
def rateOk (rateBp : Nat) : Bool := decide (rateBp ≤ maxRateBp)

/-- Art. 1(4): 20 % is the limit. -/
theorem twenty_ok : rateOk 2000 = true := by decide

/-- Art. 1(4): 20,1 % is beyond it. -/
theorem twenty_one_not_ok : rateOk 2001 = false := by decide

/-- Art. 1(4): each Member State applies at most one rate per calendar year. -/
def singleRateOk (ratesOfYear : List Nat) : Bool := decide (ratesOfYear.length ≤ 1)

/-- Art. 1(4): one rate is lawful. -/
theorem one_rate_ok : singleRateOk [1500] = true := by decide

/-- Art. 1(4): two rates in a year are not. -/
theorem two_rates_not_ok : singleRateOk [1500, 1200] = false := by decide

/-- Art. 1(1): the modulation window, 2007 to 2012. -/
def inModulationWindow (y : Nat) : Bool := decide (2007 ≤ y ∧ y ≤ 2012)

/-- Art. 1(1): 2012 is the last year. -/
theorem last_year : inModulationWindow 2012 = true := by decide

/-- Art. 1(1): 2013 is outside. -/
theorem beyond_window : inModulationWindow 2013 = false := by decide

/-- Art. 1(1): 2006 is outside. -/
theorem before_window : inModulationWindow 2006 = false := by decide

/-! ## The deduction and the final rate (Art. 1(5)) -/

/-- Art. 1(5): the percentage deducted, the Art. 7 rate less five points, floored at
    zero by the truncating subtraction on naturals. -/
def deductionBp (art7RateBp : Nat) : Nat := art7RateBp - 500

/-- Art. 1(5): an Art. 7 rate of 8 % deducts 3 %. -/
theorem deduction_example : deductionBp 800 = 300 := by decide

/-- Art. 1(5): an Art. 7 rate below 5 % deducts nothing (the floor). -/
theorem deduction_floor : deductionBp 300 = 0 := by decide

/-- Art. 1(5): the final rate, never negative. -/
def finalRateBp (voluntary art7RateBp : Nat) : Nat :=
  voluntary - deductionBp art7RateBp

/-- Art. 1(5): a voluntary rate of 15 % with a 8 % Art. 7 rate gives 12 %. -/
theorem final_example : finalRateBp 1500 800 = 1200 := by decide

/-- Art. 1(5): a final rate below the deduction is floored at 0. -/
theorem final_floored : finalRateBp 200 1000 = 0 := by decide

/-- Art. 1(5): the final rate never exceeds the voluntary one. -/
theorem final_le_voluntary (v a : Nat) : finalRateBp v a ≤ v := by
  unfold finalRateBp
  exact Nat.sub_le v _

/-! ## Communication and monitoring (Arts. 2 and 5) -/

/-- Art. 2(1): the communication deadline, two months after entry into force. -/
def communicationDeadline : Date := (⟨2007, 4, 12⟩ : Date).addMonths 2

/-- Art. 2(1): 12 June 2007. -/
theorem communication_deadline_eq : communicationDeadline = ⟨2007, 6, 12⟩ := by decide

/-- Art. 2(1): whether a communication is in time. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ communicationDeadline.toDays)

/-- Art. 2(1): 12 June 2007 is in time. -/
theorem communication_in_time : communicatedBy ⟨2007, 6, 12⟩ = true := by decide

/-- Art. 2(1): 13 June 2007 is late. -/
theorem communication_late : communicatedBy ⟨2007, 6, 13⟩ = false := by decide

/-- Art. 5: the monitoring report is due by 30 September 2008. -/
def reportDeadline : Date := ⟨2008, 9, 30⟩

/-- Art. 5: the report precedes the end of the window. -/
theorem report_before_end : reportDeadline.toDays < (⟨2013, 1, 1⟩ : Date).toDays := by decide

/-- Art. 3(1)(a): the EUR 5 000 exclusion is not taken into account, in cents. -/
def exclusionCents : Nat := 500000

/-! ## Entry into force (Art. 9) -/

/-- Art. 9: publication in the Official Journal on 5 April 2007. -/
def published : Date := ⟨2007, 4, 5⟩

/-- Art. 9: entry into force on the seventh day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 9: the Regulation entered into force on 12 April 2007. -/
theorem entry_eq : entryDate = ⟨2007, 4, 12⟩ := by decide

/-- Art. 2(1) and Art. 9: the communication deadline is two months after entry. -/
theorem deadline_after_entry : entryDate.toDays < communicationDeadline.toDays := by decide

end EuLaw.Agriculture.VoluntaryModulation
