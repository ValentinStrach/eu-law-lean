import EuLawLean.Banking.DepositGuarantee

/-!
# Tests for the Deposit Guarantee Schemes Directive 2014/49/EU

Realistic cases for `EuLaw.Banking.DepositGuarantee`: Annex I examples, joint accounts, set-off,
exclusions, temporary high balances, repayment deadlines with holidays, the transitional periods
of Art. 8(2), the target level and cooperation between DGSs. Amounts in cents.
-/

namespace EuLaw.Banking.DepositGuarantee.Tests

open EuLaw.Time EuLaw.Banking.DepositGuarantee

/-- Determination of unavailability (Art. 2(1)(8)(a)) on Friday 11 December 2026. -/
def det : Date := ⟨2026, 12, 11⟩

/-- Public holidays used in the tests. -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-- National options with a three-month, EUR 1 000 000 protection of temporary high balances. -/
def opts : Options :=
  { thbMonths := 3, thbCeilingRealEstate := 100000000, thbCeilingOther := 50000000 }

/-- Annex I example: a savings account with EUR 90 000. -/
def savings : Holding := { balance := 9000000 }

/-- Annex I example: a current account with EUR 20 000. -/
def current : Holding := { balance := 2000000 }

/-- A joint account of EUR 200 000 held by two persons (Art. 7(2)). -/
def joint : Holding := { balance := 20000000, holders := 2 }

/-- EUR 350 000 of which EUR 300 000 is the price of a home sold on 1 November 2026. -/
def houseSale : Holding :=
  { balance := 35000000, thb := some ⟨.realEstate, 30000000, ⟨2026, 11, 1⟩⟩ }

/-- The same, but the price was credited on 1 August 2026. -/
def oldHouseSale : Holding :=
  { balance := 35000000, thb := some ⟨.realEstate, 30000000, ⟨2026, 8, 1⟩⟩ }

/-- A local authority with an annual budget of EUR 400 000 holding EUR 60 000. -/
def smallTown : Holding := { balance := 6000000, attrs := { holder := .localAuthority 40000000 } }

/-- Options valid for the regime of Directive 2026/804. -/
def cmdiOpts : Options :=
  { thbMonths := 6, thbCeilingRealEstate := 250000000, thbCeilingOther := 50000000 }

-- Annex I: EUR 90 000 plus EUR 20 000 are repaid EUR 100 000.
#guard payout .original opts det [savings, current] [] = 10000000
-- Art. 7(1): the payout depends only on the total, not on the order of the accounts.
#guard payout .original opts det [current, savings] [] = payout .original opts det [savings, current] []
-- Art. 7(2): each holder of a joint account of EUR 200 000 receives EUR 100 000.
#guard payout .original opts det [joint] [] = 10000000
#guard joint.share = 10000000
-- Art. 7(2) with special provisions: a 25 % share.
#guard payout .original opts det [{ joint with specialShare := some 5000000 }] [] = 5000000
-- Art. 7(7): interest accrued but not credited is included, within the limit.
#guard payout .original opts det [{ balance := 9900000, interest := 200000 }] [] = 10000000
#guard payout .original opts det [{ balance := 5000000, interest := 12345 }] [] = 5012345
-- Art. 7(4): no set-off by default.
#guard payout .original opts det [{ balance := 5000000 }] [⟨1000000, ⟨2026, 12, 1⟩⟩] = 5000000
-- Art. 7(5): with the option, a liability due on 1 December 2026 is set off.
#guard payout .original { opts with setOff := true } det [{ balance := 5000000 }] [⟨1000000, ⟨2026, 12, 1⟩⟩] = 4000000
-- Art. 7(5): a liability falling due after the determination is not set off.
#guard payout .original { opts with setOff := true } det [{ balance := 5000000 }] [⟨1000000, ⟨2027, 1, 15⟩⟩] = 5000000

-- Art. 5(1)(a): an interbank deposit is excluded; held for clients (Art. 7(3)) it is not.
#guard payout .original opts det [{ balance := 5000000, attrs := { holder := .creditInstitution } }] [] = 0
#guard eligible .original opts { holder := .creditInstitution, onOwnAccount := false } = true
-- Art. 5(1)(g), (h), (i): insurers, funds, pension funds.
#guard eligible .original opts { holder := .insurer } = false
#guard eligible .original opts { holder := .collectiveInvestment } = false
#guard eligible .original opts { holder := .pensionFund } = false
-- Art. 5(2)(a): SME pension schemes only with the national option.
#guard eligible .original opts { holder := .smePensionScheme } = false
#guard eligible .original { opts with includeSmePensions := true } { holder := .smePensionScheme } = true
-- Art. 5(1)(j), 5(2)(b): small local authority only with the option; included from 2028.
#guard payout .original opts det [smallTown] [] = 0
#guard payout .original { opts with includeSmallLocalAuthorities := true } det [smallTown] [] = 6000000
#guard eligible .original { opts with includeSmallLocalAuthorities := true } { holder := .localAuthority 50000001 } = false
#guard payout .cmdi cmdiOpts det [smallTown] [] = 6000000
#guard eligible .cmdi cmdiOpts { holder := .centralOrStateGovernment } = false
-- Art. 5(1)(e): investment firms excluded; after Directive 2026/804, only on their own account.
#guard eligible .original opts { holder := .investmentFirm, onOwnAccount := false } = false
#guard eligible .cmdi cmdiOpts { holder := .investmentFirm, onOwnAccount := false } = true
-- Art. 5(1)(k), (c), Art. 2(1)(3)(a): debt securities, laundering convictions, instruments.
#guard eligible .original opts { debtSecurity := true } = false
#guard eligible .original opts { mlConviction := true } = false
#guard eligible .original opts { financialInstrument := true } = false
-- Art. 5(3): mortgage-linked deposits only where the Member State excludes them.
#guard eligible .original opts { mortgageLinked := true } = true
#guard eligible .original { opts with excludeMortgageLinked := true } { mortgageLinked := true } = false
-- Art. 5(1)(l) as added by Directive 2026/804.
#guard eligible .original opts { mrelEligible := true } = true
#guard eligible .cmdi cmdiOpts { mrelEligible := true } = false

-- Art. 6(2): the house price credited six weeks earlier is protected above EUR 100 000.
#guard payout .original opts det [houseSale] [] = 35000000
-- Art. 6(2): after the three-month window only EUR 100 000 is protected.
#guard payout .original opts det [oldHouseSale] [] = 10000000
-- Art. 6(2): with a twelve-month window the old sale is still protected.
#guard payout .original { opts with thbMonths := 12 } det [oldHouseSale] [] = 35000000
-- Art. 6(2): the national ceiling limits the extra protection.
#guard payout .original { opts with thbCeilingRealEstate := 20000000 } det [houseSale] [] = 30000000
-- Art. 6(1) is never lost: EUR 300 000 of house price with a EUR 10 000 ceiling pays EUR 110 000.
#guard payout .original { opts with thbCeilingRealEstate := 1000000 } det [{ houseSale with balance := 30000000 }] [] = 11000000
-- Directive 2026/804, Art. 6(2a): EUR 700 000 of insurance benefits pay EUR 100 000 + EUR 500 000.
#guard payout .cmdi cmdiOpts det [{ balance := 70000000, thb := some ⟨.insuranceOrCompensation, 70000000, ⟨2026, 11, 1⟩⟩ }] [] = 60000000
-- Window boundary: the last protected day is 1 February 2027.
#guard thbInWindow opts ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = true
#guard thbInWindow opts ⟨2026, 11, 1⟩ ⟨2027, 2, 2⟩ = false
-- Valid national options.
#guard decide (opts.Valid .original)
#guard !decide ({ opts with thbMonths := 13 }.Valid .original)
#guard !decide (opts.Valid .cmdi)
#guard decide (cmdiOpts.Valid .cmdi)

-- Directive 2026/804, Art. 3(1): the original text applies on 11 December 2026.
#guard regimeOn det = .original
#guard regimeOn ⟨2028, 5, 10⟩ = .original
#guard regimeOn ⟨2028, 5, 11⟩ = .cmdi

-- Art. 8(1): seven working days from Friday 11 December 2026 end on Tuesday 22 December.
#guard repaymentDeadline hol .original opts det = Date.toDays ⟨2026, 12, 22⟩
-- Over Christmas: from Friday 18 December 2026 to Wednesday 30 December.
#guard repaymentDeadline hol .original opts ⟨2026, 12, 18⟩ = Date.toDays ⟨2026, 12, 30⟩
-- Art. 3(2): determination five working days after Monday 7 December 2026: Monday 14 December.
#guard determinationDeadline hol ⟨2026, 12, 7⟩ = Date.toDays ⟨2026, 12, 14⟩
-- Art. 8(2) (spent): the transitional maxima on each side of the boundaries.
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2018, 12, 31⟩ = 20
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2019, 1, 1⟩ = 15
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2020, 12, 31⟩ = 15
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2021, 1, 1⟩ = 10
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2023, 12, 31⟩ = 10
#guard repaymentPeriod .original { opts with transitionalRepayment := true } ⟨2024, 1, 1⟩ = 7
#guard repaymentPeriod .original opts ⟨2018, 6, 1⟩ = 7
-- Art. 8(3): client money within three months.
#guard clientMoneyDeadline det = ⟨2027, 3, 11⟩
-- Art. 8(9): a dormant account worth less than the cost of repaying it.
#guard repaymentDue true 1000 2500 = false
#guard repaymentDue false 1000 2500 = true

-- Art. 10(2): EUR 80 million for EUR 10 billion of covered deposits meets 0.8 %.
#guard targetReached 8000000000 1000000000000 targetBp = true
#guard targetReached 7999999999 1000000000000 targetBp = false
-- Art. 10(6): a reduced 0.5 % target needs approval and both conditions.
#guard applicableTargetBp (some ⟨50, true, true, true⟩) = 50
#guard applicableTargetBp (some ⟨50, false, true, true⟩) = 80
#guard applicableTargetBp (some ⟨40, true, true, true⟩) = 80
#guard targetReached 5000000000 1000000000000 (applicableTargetBp (some ⟨50, true, true, true⟩)) = true
-- Art. 10(2): extension by at most four years after disbursements above 0.8 %.
#guard targetDeadline 9000000000 1000000000000 6 = ⟨2028, 7, 3⟩
#guard targetDeadline 9000000000 1000000000000 2 = ⟨2026, 7, 3⟩
#guard targetDeadline 1000000000 1000000000000 2 = ⟨2024, 7, 3⟩
-- Art. 10(2): means at half the target must be restored within six years.
#guard belowTwoThirds 4000000000 1000000000000 targetBp = true
#guard sixYearContribution 4000000000 1000000000000 targetBp = 666666667
-- Art. 10(3), (8), Art. 12(1)(f), (2)(a).
#guard paymentCommitmentsOk 30 100 = true
#guard paymentCommitmentsOk 31 100 = false
#guard extraordinaryOk 5000000000 1000000000000 false = true
#guard extraordinaryOk 5000000001 1000000000000 false = false
#guard extraordinaryOk 5000000001 1000000000000 true = true
#guard loanAllowed 5000000000 1000000000000 60 = true
#guard loanAllowed 5000000000 1000000000000 61 = false
-- Art. 11(5): means below 25 % of the target trigger replenishment.
#guard mustReplenish 1900000000 1000000000000 targetBp false = true
#guard mustReplenish 5000000000 1000000000000 targetBp false = false

-- Art. 14(2), (3), (4): host payout, transfer of contributions, notice.
#guard payer true = .hostOnBehalfOfHome
#guard transferredContributions 1200000 200000 false = 1000000
#guard transferredContributions 1200000 200000 true = 0
#guard partialTransfer 1200000 200000 25 100 = 250000
#guard transferNoticeOk ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = true
#guard transferNoticeOk ⟨2026, 6, 2⟩ ⟨2026, 12, 1⟩ = false
-- Art. 4(5): deposits before the end of the exclusion notice stay covered.
#guard exclusionNoticeOk ⟨2026, 12, 1⟩ ⟨2027, 1, 1⟩ = true
#guard coveredAfterExclusion ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = true
#guard coveredAfterExclusion ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = false

-- Art. 16(6): EUR 150 000 after a merger: EUR 50 000 may be withdrawn without penalty.
#guard penaltyFreeWithdrawal 15000000 = 5000000
#guard withdrawalWindowEnd ⟨2026, 12, 11⟩ = ⟨2027, 3, 11⟩
#guard mergerNoticeOk ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ false = true
#guard mergerNoticeOk ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ false = false
#guard (InformationPractice.compliant ⟨true, true, true, true⟩) = false
#guard annexISheet.repaymentWorkingDays = 7

-- Art. 19(4) (spent): a legacy EUR 103 000 level until 31 December 2018 only.
#guard coverageOn ⟨2018, 12, 31⟩ (some 10300000) = 10300000
#guard coverageOn ⟨2019, 1, 1⟩ (some 10300000) = coverageLevel

/-- Counterexample, Art. 7(1): capping each account separately would pay EUR 110 000 for the
    Annex I example; the Directive caps the aggregate at EUR 100 000. -/
theorem per_account_cap_wrong :
    min savings.balance coverageLevel + min current.balance coverageLevel ≠
      payout .original opts det [savings, current] [] := by decide

/-- Counterexample, Art. 7(2): a single account can yield more than EUR 100 000 in total, since
    each holder of a joint account is covered separately. -/
theorem joint_account_two_payouts :
    payout .original opts det [joint] [] + payout .original opts det [joint] [] > coverageLevel := by
  decide

/-- Non-vacuity witness, Art. 6(2): a temporary high balance yields a payout above EUR 100 000. -/
theorem thb_witness : coverageLevel < payout .original opts det [houseSale] [] := by decide

/-- Art. 6(1): the cap theorem applies to the Annex I accounts. -/
example : payout .original opts det [savings, current] [] ≤ coverageLevel :=
  payout_le_coverage _ _ _ _ _ rfl

end EuLaw.Banking.DepositGuarantee.Tests
