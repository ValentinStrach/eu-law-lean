import EuLawLean.Institutions.PublicOfficeholders

/-!
# Tests for Council Regulation (EU) 2016/300: emoluments of EU high-level public office
holders

Concrete cases: the salary and allowance tables, the transitional allowance bands of
Art. 10, the early-drawdown coefficients of Art. 11, the opt-in deadline of Art. 24 and
the entry date of Art. 26.
-/

namespace EuLaw.Institutions.PublicOfficeholders

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2 and Art. 5: salaries and residence allowance.
#guard salaryTable.length == 19
#guard salaryOf 2000000 13800 == 2760000
#guard salaryOf 2000000 10000 == 2000000
#guard residenceAllowance 2000000 == 300000
#guard residenceAllowance 0 == 0

-- Art. 4: the removal ceiling.
#guard removalOk 100 100 == true
#guard removalOk 150 100 == true
#guard removalOk 151 100 == false

-- Art. 7 and Art. 8: entertainment and special duty.
#guard entertainmentTable.length == 16
#guard (entertainmentTable.map (·.2.2)).foldl max 0 == 141807
#guard specialDutyTable.length == 3

-- Art. 10: the transitional duration and rate.
#guard transitionalDurationMonths 0 == 6
#guard transitionalDurationMonths 6 == 6
#guard transitionalDurationMonths 18 == 18
#guard transitionalDurationMonths 30 == 24
#guard transitionalRateBp 1 == 4000
#guard transitionalRateBp 2 == 4000
#guard transitionalRateBp 3 == 4500
#guard transitionalRateBp 4 == 5000
#guard transitionalRateBp 7 == 5500
#guard transitionalRateBp 12 == 6000
#guard transitionalRateBp 20 == 6500

-- Art. 11: the early-drawdown coefficients.
#guard earlyCoefficient 6 == 70
#guard earlyCoefficient 5 == 70
#guard earlyCoefficient 3 == 75
#guard earlyCoefficient 2 == 80
#guard earlyCoefficient 1 == 87
#guard earlyCoefficient 0 == 95

-- Art. 12: the monthly share.
#guard monthlyShare 1200000 == 100000

-- Art. 14 and Art. 18: disablement and survivors.
#guard disablementRateBp true false == 3000
#guard disablementRateBp false true == 6000
#guard disablementRateBp false false == 3000
#guard survivorRateBp .spouse == 6000
#guard survivorRateBp .childBothParentsDead == 2000
#guard replacedAfter 7 == true
#guard replacedAfter 6 == false

-- Art. 24 and Art. 26: the opt-in deadline and entry.
#guard optInDeadline == ⟨2016, 9, 4⟩
#guard optInInTime ⟨2016, 9, 4⟩ == true
#guard optInInTime ⟨2016, 9, 5⟩ == false
#guard entryDate == ⟨2016, 3, 4⟩

end EuLaw.Institutions.PublicOfficeholders
