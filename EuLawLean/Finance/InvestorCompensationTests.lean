import EuLawLean.Finance.InvestorCompensation
import EuLawLean.Banking.DepositGuarantee

/-!
# Tests for the Investor-Compensation Schemes Directive module (Directive 97/9/EC)

Realistic cases: a retail client of a failed broker with cash, shares and a margin loan, a
scheme using the 90 % option, joint accounts, Annex I exclusions, dollar balances, a
money-laundering conviction, a partnership, a branch topping up its home cover, and the
Art. 9 time limits around month ends and weekends.
-/

namespace EuLaw.Finance.InvestorCompensation.Tests

open EuLaw.Time EuLaw.Finance.InvestorCompensation

/-! ## Schemes and investors -/

/-- Test fixture (Art. 4(1)): a scheme at the minimum, without the percentage option. -/
def minimumScheme : Options := {}
/-- Test fixture (Art. 4(4)): a scheme covering 90 % of the claim up to EUR 20 000. -/
def ninetyScheme : Options := { pctBp := 9000 }
/-- Test fixture (Art. 4(3)): a scheme with EUR 100 000 of cover. -/
def generousScheme : Options := { cap := eur 100000 }
/-- Test fixture (Art. 4(2), Annex I): professionals and insiders excluded, large companies
    covered up to EUR 5 000. -/
def annexScheme : Options :=
  { annexI := fun c => match c with
      | .professional => .excluded
      | .insider => .excluded
      | .largeCompany => .lower (eur 5000)
      | _ => .full }
/-- Test fixture (Art. 8(1)): non-Member State currencies covered up to EUR 2 000. -/
def dollarScheme : Options := { nonMemberCurrency := .lower (eur 2000) }

/-- Test fixture: a retail client with a EUR 2 000 margin loan set off. -/
def retail : Investor := { setOff := eur 2000 }
/-- Test fixture: an investor with no set-off. -/
def plain : Investor := {}

/-- Test fixture: EUR 8 000 cash and shares worth EUR 30 000 at the determination. -/
def portfolio : List Holding :=
  [{ kind := .money, value := eur 8000 }, { kind := .instrument, value := eur 30000 }]

/-! ## Compensation (Arts. 2(4), 4, 8(1)) -/

-- Gross claim EUR 38 000, net EUR 36 000 after set-off; the minimum scheme pays EUR 20 000.
#guard grossClaim portfolio == eur 38000
#guard netClaim minimumScheme retail portfolio == eur 36000
#guard compensation minimumScheme retail portfolio == eur 20000
-- With EUR 100 000 of cover the whole net claim is paid.
#guard compensation generousScheme retail portfolio == eur 36000
-- A small claim of EUR 1 500 is paid in full under the minimum scheme.
#guard compensation minimumScheme plain [{ kind := .money, value := eur 1500 }] == eur 1500
-- 90 % option: EUR 15 000 claim gives EUR 13 500; EUR 50 000 gives EUR 20 000.
#guard compensation ninetyScheme plain [{ kind := .money, value := eur 15000 }] == eur 13500
#guard compensation ninetyScheme plain [{ kind := .money, value := eur 50000 }] == eur 20000
-- 90 % of EUR 0.05 is rounded up to the cent.
#guard compensation ninetyScheme plain [{ kind := .money, value := 5 }] == 5
-- Aggregation (Art. 8(1)): three accounts of EUR 10 000 are one claim of EUR 30 000.
/-- Test fixture (Art. 8(1)): three accounts of EUR 10 000. -/
def threeAccounts : List Holding :=
  [{ kind := .money, value := eur 10000 }, { kind := .money, value := eur 10000 },
   { kind := .instrument, value := eur 10000 }]
#guard compensation minimumScheme plain threeAccounts == eur 20000
-- Set-off larger than the claim: nothing is due.
#guard compensation minimumScheme { setOff := eur 50000 } portfolio == 0

/-! ## Joint business and entitlement (Art. 8(2), (3)) -/

-- Joint account of two spouses with EUR 60 000: each has a EUR 30 000 claim, paid EUR 20 000.
/-- Test fixture (Art. 8(2)): a joint account of two with EUR 60 000. -/
def spouses : List Holding := [{ kind := .money, value := eur 60000, holders := 2 }]
#guard compensation minimumScheme plain spouses == eur 20000
-- Joint account with EUR 12 000 and a contractual share of 25 %: EUR 3 000.
/-- Test fixture (Art. 8(2)): a joint account with a contractual share of 25 %. -/
def quarterShare : List Holding :=
  [{ kind := .money, value := eur 12000, holders := 2, specialShareBp := some 2500 }]
#guard compensation minimumScheme plain quarterShare == eur 3000
-- Partnership of three with a EUR 90 000 claim: one EUR 20 000 cover if aggregated, else three.
#guard partnershipCovers minimumScheme true (eur 90000) 3 == [eur 20000]
#guard partnershipCovers minimumScheme false (eur 90000) 3 == [eur 20000, eur 20000, eur 20000]
-- Nominee account: the beneficial owner identified before the determination is paid.
#guard payee ⟨false, true, false⟩ == .absolutelyEntitledPerson
#guard payee ⟨false, false, false⟩ == .investor
#guard payee ⟨false, true, true⟩ == .investor

/-! ## Exclusions (Art. 3, Art. 4(2), Annex I, Art. 8(1)) -/

-- A director of the firm (Annex I point 4) receives nothing; a pension fund neither.
#guard compensation annexScheme { categories := [.insider] } portfolio == 0
#guard compensation annexScheme { categories := [.professional] } portfolio == 0
-- A large company receives at most EUR 5 000; a retail client the full minimum.
#guard compensation annexScheme { categories := [.largeCompany] } portfolio == eur 5000
#guard compensation annexScheme plain portfolio == eur 20000
-- A local authority is not restricted in this scheme.
#guard compensation annexScheme { categories := [.localAuthority] } portfolio == eur 20000
-- EUR 5 000 plus USD balances worth EUR 10 000: the dollars count up to EUR 2 000.
/-- Test fixture (Art. 8(1)): EUR 5 000 and USD balances worth EUR 10 000. -/
def withDollars : List Holding :=
  [{ kind := .money, value := eur 5000 },
   { kind := .money, value := eur 10000, nonMemberCurrency := true }]
#guard compensation dollarScheme plain withDollars == eur 7000
-- US shares held in custody are instruments: the currency option does not apply.
/-- Test fixture (Art. 8(1)): US shares worth EUR 10 000. -/
def usShares : List Holding := [{ kind := .instrument, value := eur 10000, nonMemberCurrency := true }]
#guard compensation dollarScheme plain usShares == eur 10000
-- Transactions with a money-laundering conviction are excluded; the clean account is paid.
/-- Test fixture (Art. 3): a convicted transaction and a clean account. -/
def convicted : List Holding :=
  [{ kind := .money, value := eur 50000, mlConviction := true }, { kind := .money, value := eur 4000 }]
#guard compensation minimumScheme plain convicted == eur 4000
-- C-671/13: use of the funds without consent is no condition of compensation.
/-- Test fixture (C-671/13): funds used with the investor's consent. -/
def withConsent : List Holding := [{ kind := .money, value := eur 9000, usedWithoutConsent := false }]
#guard compensation minimumScheme plain withConsent == eur 9000
-- Money not entrusted in connection with investment business is not covered (Art. 1(4)).
/-- Test fixture (Art. 1(4)): money not entrusted for investment business. -/
def unrelated : List Holding := [{ kind := .money, value := eur 9000, inConnection := false }]
#guard compensation minimumScheme plain unrelated == 0

/-! ## Trigger and dual claims (Art. 2(2), (3)) -/

-- Determination on 15 March 2026, insolvency ruling on 10 March 2026: the ruling triggers.
#guard triggerDate (some ⟨2026, 3, 15⟩) (some ⟨2026, 3, 10⟩) == some ⟨2026, 3, 10⟩
#guard triggerDate (some ⟨2026, 3, 15⟩) none == some ⟨2026, 3, 15⟩
-- C-688/15: no national direction, the holder picks the deposit-guarantee scheme.
#guard dualClaimScheme none .depositGuarantee == .depositGuarantee
#guard dualClaimScheme (some .investorCompensation) .depositGuarantee == .investorCompensation
-- Deposit-guarantee side: the EUR 100 000 coverage level of Directive 2014/49 (Art. 6(1)), taken
-- from the DGS module as the illustrative alternative cover of a EUR 36 000 dual claim.
#guard dualClaimPayout (eur 20000) (min (eur 36000) EuLaw.Banking.DepositGuarantee.coverageLevel) .depositGuarantee == eur 36000
#guard dualClaimPayout (eur 20000) (min (eur 36000) EuLaw.Banking.DepositGuarantee.coverageLevel) .investorCompensation == eur 20000

/-! ## Membership and exclusion (Arts. 2(1), 5, 6, 7(2)) -/

-- A credit institution exempt under the deposit-guarantee rules may operate outside a scheme.
#guard mayCarryOnBusiness .creditInstitution false ⟨true, true, true, true⟩ false
#guard !mayCarryOnBusiness .investmentFirm false ⟨true, true, true, true⟩ false
#guard mayCarryOnBusiness .investmentFirm false ⟨false, false, false, false⟩ true
-- Notice on 1 June 2025: exclusion possible from 1 June 2026, not on 31 May 2026.
#guard (Exclusion.mk true true true true ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩).lawful
#guard !(Exclusion.mk true true true true ⟨2025, 6, 1⟩ ⟨2026, 5, 31⟩).lawful
#guard !(Exclusion.mk true true false true ⟨2025, 6, 1⟩ ⟨2026, 9, 1⟩).lawful
-- Without alternative arrangements the authorisation is withdrawn.
#guard fateAfterExclusion false true true == .authorisationWithdrawn
#guard fateAfterExclusion true true true == .continuesUnderAlternative
-- Business on the exclusion day is covered; the day after is not.
#guard firmBusinessCovered (some ⟨2026, 6, 1⟩) none ⟨2026, 6, 1⟩
#guard !firmBusinessCovered (some ⟨2026, 6, 1⟩) none ⟨2026, 6, 2⟩
-- Art. 6: withdrawal on 30 September 2026 ends the cover of later business.
#guard !firmBusinessCovered none (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩
-- Art. 7(2): a branch's supplementary cover ends before the exclusion day.
#guard !branchSupplementCovered (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩
#guard branchSupplementCovered (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩

/-! ## Branches (Art. 7(1), Annex II, Art. 1(5)) -/

-- Home cover EUR 20 000, host EUR 50 000 for a EUR 70 000 claim: top-up EUR 30 000.
#guard hostOffersMore (eur 20000) (eur 50000) false
#guard topUp (eur 20000) (eur 50000) == eur 30000
#guard branchInvestorTotal (eur 20000) (eur 50000) true == eur 50000
#guard branchInvestorTotal (eur 20000) (eur 50000) false == eur 20000
-- Two offices in Member State 1 and one in Member State 2 are two branches.
#guard branchCount [1, 1, 2] == 2
-- Spent export cap: in 1998 the home cover was limited to the host cover.
#guard branchCoverOn ⟨1998, 10, 1⟩ (eur 50000) (eur 20000) == eur 20000
#guard branchCoverOn ⟨2026, 10, 1⟩ (eur 50000) (eur 20000) == eur 50000

/-! ## Time limits (Art. 9) -/

-- Determination on 2 February 2026: a claims period must run at least to Thursday 2 July 2026.
#guard Date.ofDays (claimsPeriodMinEnd [] ⟨2026, 2, 2⟩) == ⟨2026, 7, 2⟩
#guard claimsPeriodValid [] ⟨2026, 2, 2⟩ ⟨2026, 7, 31⟩
#guard !claimsPeriodValid [] ⟨2026, 2, 2⟩ ⟨2026, 6, 30⟩
-- A late claim is barred unless the investor was unable to claim in time.
#guard claimTimeBarred (some ⟨2026, 7, 31⟩) ⟨2026, 9, 1⟩ false
#guard !claimTimeBarred (some ⟨2026, 7, 31⟩) ⟨2026, 9, 1⟩ true
#guard !claimTimeBarred none ⟨2027, 9, 1⟩ false
-- Claim established on 30 November 2026: three months end on Sunday 28 February 2027, moved to
-- Monday 1 March 2027; a three-month extension runs to Tuesday 1 June 2027.
#guard Date.ofDays (paymentDeadline [] ⟨2026, 11, 30⟩) == ⟨2027, 3, 1⟩
#guard Date.ofDays (extendedPaymentDeadline [] ⟨2026, 11, 30⟩ 3) == ⟨2027, 6, 1⟩
#guard extendedPaymentDeadline [] ⟨2026, 11, 30⟩ 6 == extendedPaymentDeadline [] ⟨2026, 11, 30⟩ 3
#guard extensionAllowed true true 3
#guard !extensionAllowed true true 4
#guard !extensionAllowed false true 2
-- Art. 9(3): payment suspended while a money-laundering charge is pending.
#guard paymentMaySuspend true false
#guard !paymentMaySuspend true true

/-! ## Transitional minimum, dates, information, subrogation -/

-- A Member State with ECU 15 000 in 1998; from 2000 the ECU 20 000 minimum.
#guard minimumCoverOn ⟨1998, 10, 1⟩ (some (eur 15000)) == eur 15000
#guard minimumCoverOn ⟨2000, 1, 1⟩ (some (eur 15000)) == eur 20000
#guard minimumCoverOn ⟨1998, 10, 1⟩ (some (eur 10000)) == eur 20000
#guard entryIntoForce == ⟨1997, 3, 26⟩
#guard transpositionDeadline == ⟨1998, 9, 26⟩
#guard (Information.mk true true true true true).compliant
#guard !(Information.mk true false true true true).compliant
#guard thirdCountryBranchMustJoin false true
#guard residualClaim (eur 36000) (eur 20000) == eur 16000

end EuLaw.Finance.InvestorCompensation.Tests
