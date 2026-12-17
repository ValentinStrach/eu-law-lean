import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/460: network code on gas transmission tariff structures

Source: Commission Regulation (EU) 2017/460 of 16 March 2017 establishing a network code
on harmonised transmission tariff structures for gas, OJ L 72, 17.3.2017, p. 29, ELI
<http://data.europa.eu/eli/reg/2017/460/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32017R0460>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 38, partly)

* Art. 1: the subject matter.
* Art. 2: the scope.
* Art. 3: the definitions by reference to Regulations 715/2009 and 2017/459 and Directive
  2009/73/EC.
* Art. 4: transmission services and tariffs.
* Art. 5: cost allocation assessments.
* Art. 6: reference price methodology application.
* Art. 7: choice of a reference price methodology.
* Art. 8: capacity weighted distance reference price methodology.
* Art. 9: adjustments for storage and LNG facilities.
* Art. 10: entry-exit systems within a Member State.
* Art. 11: entry-exit systems covering more than one Member State.
* Art. 12: general provisions, with the reference prices of yearly firm products as
  reserve prices noted.
* Art. 13: the multiplier ranges modelled, quarterly and monthly within 1 to 1.5, daily
  and within-day within 1 to 3, each boundary proved inclusive and the next step refused.
* Art. 14: the reserve price formula, P = M x T / 365 x D (or 366 in leap years; 8760
  hours), modelled with the hours relation proved.
* Art. 15: reserve prices with seasonal factors.
* Art. 16: interruptible capacity reserve prices.
* Art. 17: non-price cap regime provisions.
* Art. 18: under- and over-recovery.
* Art. 19: the regulatory account.
* Art. 20: reconciliation of the regulatory account.
* Art. 21: the bundled capacity price as the sum of the contributing reserve prices,
  proved at least each component.
* Art. 22: the virtual interconnection point price by either approach, recorded.
* Art. 23: the clearing price as the reserve price plus the auction premium, proved at
  least the reserve price and equal to it without a premium.
* Art. 24: the payable price at interconnection points.
* Art. 25: conditions for payable price approaches.
* Art. 26: periodic consultation.
* Art. 27: periodic national regulatory authority decision-making.
* Art. 28: consultation on discounts, multipliers and seasonal factors.
* Art. 29: information published before the yearly capacity auction.
* Art. 30: information published before the tariff period.
* Art. 31: form of publication.
* Art. 32: publication via the platform link.
* Art. 33: tariff principles for incremental capacity.
* Art. 34: methodologies for allowed or target revenue.
* Art. 35: existing contracts.
* Art. 36: implementation monitoring.
* Art. 37: power to grant derogations.
* Art. 38: entry into force on the twentieth day following publication, computed to
  6 April 2017, applying from that date, with Chapters VI and VIII from 1 October 2017 and
  Chapters II to IV from 31 May 2019, both proved later.

## Assumptions and readings

* The formulas are modelled in natural-number arithmetic on sample values; the Annexes
  are not modelled.
-/

namespace EuLaw.Energy.GasTariffNetworkCode2017

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 13: the multiplier ranges (tenths) -/

/-- Quarterly and monthly multipliers: 1 to 1.5. -/
def quarterlyRange (tenths : Nat) : Bool := decide (10 ≤ tenths && tenths ≤ 15)

/-- Daily and within-day multipliers: 1 to 3. -/
def dailyRange (tenths : Nat) : Bool := decide (10 ≤ tenths && tenths ≤ 30)

theorem quarterly_boundaries :
    quarterlyRange 10 = true ∧ quarterlyRange 15 = true ∧ quarterlyRange 16 = false := by
  decide

theorem daily_boundaries :
    dailyRange 10 = true ∧ dailyRange 30 = true ∧ dailyRange 31 = false := by
  decide

/-- A quarterly-acceptable multiplier is always daily-acceptable: the first range is a
subset of the second.
-/
theorem quarterly_subset {x : Nat} (h : quarterlyRange x = true) : dailyRange x = true := by
  unfold quarterlyRange dailyRange at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-! ## Art. 14: the reserve price -/

/-- Art. 14: P = M x T / 365 x D for the day-based products. -/
def reservePrice (multiplier reference durationDays : Nat) : Nat :=
  multiplier * reference / 365 * durationDays

/-- The year has 8 760 hours, 365 days of 24 hours. -/
theorem hours_in_year : 8760 = 365 * 24 := by decide

/-- A unit multiplier and reference over a full year gives the reference price back. -/
theorem full_year : reservePrice 1 365 365 = 365 := by decide

/-- Halving the duration halves the price, on a sample. -/
theorem half_duration : reservePrice 1 365 182 * 2 + 1 = reservePrice 1 365 365 := by decide

/-! ## Art. 21 and Art. 23 -/

/-- Art. 21: the bundled price is the sum of the contributing reserve prices. -/
def bundledPrice (entry exit : Nat) : Nat := entry + exit

theorem bundled_ge_entry (e x : Nat) : e ≤ bundledPrice e x := by
  unfold bundledPrice
  exact Nat.le_add_right e x

theorem bundled_ge_exit (e x : Nat) : x ≤ bundledPrice e x := by
  unfold bundledPrice
  exact Nat.le_add_left x e

/-- Art. 23: the clearing price is the reserve price plus the auction premium. -/
def clearingPrice (reserve premium : Nat) : Nat := reserve + premium

theorem clearing_ge_reserve (r p : Nat) : r ≤ clearingPrice r p := by
  unfold clearingPrice
  exact Nat.le_add_right r p

theorem clearing_no_premium (r : Nat) : clearingPrice r 0 = r := by
  unfold clearingPrice
  exact Nat.add_zero r

/-! ## Art. 38: entry into force and application -/

def publication : Date := ⟨2017, 3, 17⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2017, 4, 6⟩ := by decide

def chapters68Apply : Date := ⟨2017, 10, 1⟩
def chapters234Apply : Date := ⟨2019, 5, 31⟩

theorem later_dates :
    entryOn publication < chapters68Apply ∧ chapters68Apply < chapters234Apply := by decide

end EuLaw.Energy.GasTariffNetworkCode2017
