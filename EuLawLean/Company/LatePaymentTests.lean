import EuLawLean.Company.LatePayment

/-!
# Late payment Directive 2011/7/EU: tests

ECB reference rates are real (ECB Data Portal, retrieved 10 December 2026); the commercial
cases are illustrative unless they follow a judgment. Amounts in cents, rates in basis points,
days as `Date.toDays`, statutory margin 8 points and a 365-day year unless stated.
-/

namespace EuLaw.Company.LatePaymentTests

open EuLaw.Time EuLaw.Company.LatePayment

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-- Statutory B2B rate (euro area, 8-point margin) on a day number. -/
def stat : Nat → Bp := statutoryRateOn ecbMRO 800

/-! ## Scope -/

#guard regime .undertaking .undertaking == .art3
#guard regime .undertaking .publicAuthority == .art4
#guard regime .publicAuthority .undertaking == .publicCreditor
#guard regime .publicAuthority .publicAuthority == .outside
#guard regime .undertaking .consumer == .outside
-- Art. 1(3): an insolvent debtor's debts are out only where the Member State so chose.
#guard covered .undertaking .undertaking true false
#guard !covered .undertaking .undertaking true true

/-! ## Reference rate and statutory rate -/

-- The ECB schedule is chronologically sorted.
#guard (ecbMRO.zip ecbMRO.tail).all fun (a, b) => a.1.toDays < b.1.toDays
-- Rate in force on the first day of each half-year (Art. 3(2)).
#guard referenceRate ecbMRO ⟨2023, 3, 1⟩ == 250
#guard referenceRate ecbMRO ⟨2023, 9, 1⟩ == 400
#guard referenceRate ecbMRO ⟨2024, 2, 1⟩ == 450
#guard referenceRate ecbMRO ⟨2024, 8, 1⟩ == 425
#guard referenceRate ecbMRO ⟨2025, 5, 1⟩ == 315
#guard referenceRate ecbMRO ⟨2025, 12, 31⟩ == 215
#guard referenceRate ecbMRO ⟨2026, 6, 30⟩ == 215
#guard referenceRate ecbMRO ⟨2026, 12, 10⟩ == 240
-- The ECB rise of 17 June 2026 (to 2.40 %) did not affect the first half of 2026, and the
-- rise of 16 September 2026 (to 2.65 %) only reaches the first half of 2027.
#guard rateInForce ecbMRO ⟨2026, 6, 20⟩ == 240 && referenceRate ecbMRO ⟨2026, 6, 20⟩ == 215
#guard rateInForce ecbMRO ⟨2026, 10, 1⟩ == 265 && referenceRate ecbMRO ⟨2026, 10, 1⟩ == 240
-- Statutory minimum B2B rate in the euro area: 10.15 % in H1 2026, 10.40 % in H2 2026.
#guard stat (day 2026 3 1) == 1015
#guard stat (day 2026 12 10) == 1040
-- A Member State with a 9-point margin (Art. 12(3) allows more favourable rules).
#guard statutoryRateOn ecbMRO 900 (day 2026 12 10) == 1140

/-! ## Interest -/

-- One full year at a constant 10 % on EUR 10 000: EUR 1 000.
#guard interest 1000000 (fun _ => 1000) 0 365 365 == 100000
-- Invoice of EUR 10 000 due 20 June 2026, paid 20 July 2026: 30 days late, 10 days at
-- 10.15 % and 20 days at 10.40 %: 1 000 000 * 30 950 / 3 650 000 = 8 479 cents (EUR 84.79).
#guard lateInterest 1000000 stat (day 2026 6 20) (day 2026 7 20) 365 == 8479
-- The same on a 360-day year (a national choice): EUR 85.97.
#guard lateInterest 1000000 stat (day 2026 6 20) (day 2026 7 20) 360 == 8597
-- Paid on the last day: no interest.
#guard lateInterest 1000000 stat (day 2026 6 20) (day 2026 6 20) 365 == 0
-- C-585/20: VAT is part of the amount due; EUR 10 000 + 21 % VAT earns more interest.
#guard lateInterest 1210000 stat (day 2026 6 20) (day 2026 7 20) 365 == 10260
-- C-256/15 Nemec: a national cap stops interest at the principal (EUR 100 debt).
#guard nemecCap true 10000 12500 == 10000
#guard nemecCap false 10000 12500 == 12500

/-! ## Start of the period: Art. 3(3)(b) and 4(3)(a) -/

-- (i) invoice received 5 March after the goods (1 March): 30 days from 5 March.
#guard dueDay none ⟨some (day 2026 3 5), day 2026 3 1, none⟩ == day 2026 4 4
-- (ii) uncertain invoice date: from the goods.
#guard dueDay none ⟨none, day 2026 3 1, none⟩ == day 2026 3 31
-- (iii) invoice before the goods: from the goods.
#guard dueDay none ⟨some (day 2026 2 20), day 2026 3 1, none⟩ == day 2026 3 31
-- (iv) invoice before acceptance on 20 March: from acceptance.
#guard dueDay none ⟨some (day 2026 3 5), day 2026 3 1, some (day 2026 3 20)⟩ == day 2026 4 19
-- (iv) does not apply when the invoice comes after acceptance: from the invoice.
#guard dueDay none ⟨some (day 2026 3 25), day 2026 3 1, some (day 2026 3 20)⟩ == day 2026 4 24
-- Art. 3(3)(a): a contractual date prevails.
#guard dueDay (some (day 2026 5 15)) ⟨some (day 2026 3 5), day 2026 3 1, none⟩ == day 2026 5 15

/-! ## Payment periods -/

#guard b2bPeriodPermitted 60 false false
#guard !b2bPeriodPermitted 90 false false
#guard b2bPeriodPermitted 90 true false
#guard !b2bPeriodPermitted 90 true true
#guard b2bAcceptancePermitted 30 false false && !b2bAcceptancePermitted 45 false false
-- Public authorities: 30 days; Art. 4(4) extension for a hospital where the Member State chose 60.
#guard publicLimit .ordinary 60 == 30
#guard publicLimit .healthcare 60 == 60
#guard publicLimit .healthcare 30 == 30
#guard publicLimit .publicUndertaking 90 == 60
#guard publicPeriodPermitted .ordinary 30 30 false false
#guard !publicPeriodPermitted .ordinary 30 45 true false
#guard publicPeriodPermitted .ordinary 30 45 true true
-- Art. 4(6): never above 60 days, even expressly agreed and justified.
#guard !publicPeriodPermitted .healthcare 60 61 true true
#guard publicAcceptancePermitted 30 false false && !publicAcceptancePermitted 40 true true
-- Art. 4(3)(b): an agreed invoice receipt date is ignored.
#guard invoiceReceiptFor (day 2026 3 5) (some (day 2026 3 25)) == day 2026 3 5
-- C-585/20: general 60-day rule for public contracts precluded; 30 days complies.
#guard !generalPublicCapCompliant 60 && generalPublicCapCompliant 30

/-! ## Compensation: Art. 6 -/

-- One late invoice, no further costs: EUR 40.
#guard compensation 1 0 true == 4000
-- C-585/20: three invoices claimed together: EUR 120.
#guard compensation 3 0 true == 12000
-- C-287/17: reminders and lawyer cost EUR 250, reasonable: EUR 250 in all (40 + 210).
#guard compensation 1 25000 true == 25000
-- Unreasonable excess: only the fixed sum.
#guard compensation 1 25000 false == 4000

/-! ## Instalments: Art. 5, C-199/19 and C-370/21 -/

/-- Monthly rent of EUR 2 000 for business premises (C-199/19), due on the 5th, assessed on
10 December 2026: April paid late on 20 April, June unpaid, the rest on time. -/
def rents : List Instalment :=
  [ ⟨200000, day 2026 4 5, some (day 2026 4 20)⟩,
    ⟨200000, day 2026 5 5, some (day 2026 5 5)⟩,
    ⟨200000, day 2026 6 5, none⟩,
    ⟨200000, day 2026 7 5, some (day 2026 7 1)⟩ ]

-- C-370/21: EUR 40 for each late payment under the single contract: 2 late, EUR 80.
#guard instalmentCompensation rents (day 2026 12 10) 0 true == 8000
-- Interest only on the overdue instalments (Art. 5).
#guard (rents.map fun i => i.interest stat 365 (day 2026 12 10)) == [834, 0, 10679, 0]

/-! ## Unfair terms: Art. 7 -/

#guard grosslyUnfair ⟨true, false, true, false⟩
#guard grosslyUnfair ⟨false, true, false, false⟩
#guard !grosslyUnfair ⟨false, true, true, false⟩
#guard consequence ⟨true, false, false, false⟩ false == .unenforceable
#guard consequence ⟨false, false, false, false⟩ true == .none
-- C-555/14 IOS Finance: a freely agreed waiver in exchange for immediate payment is valid.
#guard (Waiver.mk true true).valid && !(Waiver.mk false true).valid

/-! ## Recovery and transitional rules -/

-- 130 days of which 30 for service and 15 caused by the creditor: 85 days count, compliant.
#guard recoveryCompliant 130 30 15
#guard !recoveryCompliant 130 20 15
#guard governing ⟨2012, 6, 1⟩ true == .dir2000_35
#guard governing ⟨2012, 6, 1⟩ false == .dir2011_7
#guard governing ⟨2013, 3, 16⟩ true == .dir2011_7

/-! ## A full claim -/

-- EUR 10 000 due 20 June 2026, paid 20 July 2026, creditor performed, debtor responsible,
-- no extra costs: EUR 84.79 interest + EUR 40.
#guard statutoryClaim ecbMRO 800 365 1000000 (day 2026 6 20) (day 2026 7 20) true true 0 true
  == 12479
-- Debtor not responsible for the delay (Art. 3(1)(b)): nothing.
#guard statutoryClaim ecbMRO 800 365 1000000 (day 2026 6 20) (day 2026 7 20) true false 0 true
  == 0

end EuLaw.Company.LatePaymentTests
