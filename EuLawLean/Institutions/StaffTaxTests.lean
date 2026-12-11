import EuLawLean.Institutions.StaffTax

/-!
# Tests for the tax for the benefit of the Communities (Regulation No 260/68)

Expected values checked against the bracket-by-bracket reading of Art. 4 (`textRaw`) and
Arts. 3, 5 and 8, with the coefficient of Art. 14 of Regulation (EU) No 1239/2010. Cases with the
coefficient 1000000 use the bare 2002 amounts and are illustrative.
-/

namespace EuLaw.Institutions.StaffTax.Tests

open EuLaw.Institutions.StaffTax

-- Art. 2: local staff are not liable; officials and Art. 11 to 12c categories are.
#guard liable .localStaff = false
#guard liable .official && liable .commissionMember && liable .ecb && liable .eif
#guard liable .terminationAllowance && liable .unemploymentBenefit

-- Art. 13: payments under Art. 13 of Regulation No 32 (EEC), 12 (EAEC) are exempt.
#guard taxedPayment .official true = false
#guard taxedPayment .official false = true

-- Art. 4: the increment form agrees with the bracket-by-bracket reading of the text.
#guard [0, 1991, 1992, 35146, 35147, 48409, 62998, 100000, 125769, 125770, 200000].all (fun x => rawTax scale x == textRaw scale x)

-- Art. 4: the marginal rate on the first cent of each bracket is the rate of the text.
#guard [1991, 35146, 48409, 55479, 62997, 70067, 76921, 83994, 90848, 97918, 104772, 111845, 118699, 125769].all (fun t => marginalRate scale (t + 1) == textRate scale t)
#guard marginalRate scale 1992 = 800
#guard marginalRate scale 125770 = 4500

-- Art. 4: nothing is due on EUR 19,91; one cent more is taxed at 8 %.
#guard rawTax scale 1991 = 0
#guard rawTax scale 1992 = 800

-- Art. 4: at EUR 351,46 the 8 % bracket is full: 8 % of EUR 331,55 = EUR 26,52 (Art. 8 rounds down).
#guard taxOn scale 35146 = 2652

-- Art. 4 with Reg 1239/2010, thresholds rounded down to the cent (assumption): from 1 July 2010 the nil band ends at EUR 109,83 and 45 % applies above EUR 6 938,38.
/-- Art. 4 with Art. 14 of Reg 1239/2010: the scale from 1 July 2010, no corrective factor. -/
def scale2010 : List Bracket := adjustedScale art4Coefficient2010 10000 scale
#guard scale2010.head? = some ⟨10983, 800⟩
#guard scale2010.getLast? = some ⟨693838, 4500⟩

-- Arts. 3 and 4: the sample official (EUR 5 000, one child, EUR 250 family allowance, EUR 500 contributions).
#guard taxable 10000 sampleOfficial = 327500
#guard monthlyTax scale 1000000 10000 sampleOfficial = 114208
#guard monthlyTax scale art4Coefficient2010 10000 sampleOfficial = 30040

-- Arts. 3 and 4: an official with EUR 10 000 of emoluments and EUR 1 200 of contributions, 2010 scale.
/-- Arts. 3 and 4: an official with EUR 10 000 of emoluments and no children. -/
def seniorOfficial : Remuneration :=
  { emoluments := 1000000, expenseCompensation := 0, familyAllowances := 0, socialBenefits := 0,
    socialSecurity := 120000, dependentChildren := 0, childAllowance := 0 }
#guard taxable 10000 seniorOfficial = 780000
#guard monthlyTax scale art4Coefficient2010 10000 seniorOfficial = 168026

-- Art. 5: a corrective factor of 110 % applies to the elements and the thresholds, not to the contributions.
#guard taxable 11000 seniorOfficial = 870000
#guard monthlyTax scale art4Coefficient2010 11000 seniorOfficial = 190229

-- Art. 3(2): expense compensation is excluded from the base.
/-- Art. 3(2): the same official with EUR 300 of expense compensation. -/
def withMission : Remuneration := { seniorOfficial with expenseCompensation := 30000 }
#guard taxable 10000 withMission < taxable 10000 seniorOfficial

-- Art. 3(4): two more children lower the tax.
/-- Art. 3(4): the same official with two dependent children. -/
def withChildren : Remuneration := { seniorOfficial with dependentChildren := 2, childAllowance := 40000 }
#guard monthlyTax scale art4Coefficient2010 10000 withChildren < monthlyTax scale art4Coefficient2010 10000 seniorOfficial

-- Art. 3(4): abatements exceeding the amount give a nil tax.
/-- Art. 3(4): a low-paid servant with three dependent children. -/
def lowPaid : Remuneration :=
  { emoluments := 100000, expenseCompensation := 0, familyAllowances := 0, socialBenefits := 0,
    socialSecurity := 0, dependentChildren := 3, childAllowance := 40000 }
#guard monthlyTax scale art4Coefficient2010 10000 lowPaid = 0

-- Art. 6(1)(a): EUR 500 of overtime after a month at EUR 7 000 taxable is taxed at 45 %.
#guard specialRateTax scale2010 700000 50000 = 22500

-- Art. 6(1)(b): last tax EUR 1 500 on a basic amount of EUR 7 000; EUR 10 000 paid on termination.
#guard terminationTax 150000 700000 1000000 = 128571

-- Art. 6(2): the tax is capped so that pay stays at the minimum subsistence rate.
#guard capAtSubsistence 200000 50000 180000 = 20000
#guard capAtSubsistence 400000 50000 180000 = 50000

-- Art. 7: half a month's payment is taxed at the average rate of the full month.
#guard partialMonthTax scale 100000 50000 = 7235

-- Art. 7: spreading EUR 400 of arrears over two months gives EUR 43,24 instead of EUR 55,74.
#guard spreadTax scale 35000 40000 2 = 4324
#guard lumpTax scale 35000 40000 = 5574

-- Art. 15: entry into force on 5 March 1968.
#guard inForce = ⟨1968, 3, 5⟩

end EuLaw.Institutions.StaffTax.Tests
