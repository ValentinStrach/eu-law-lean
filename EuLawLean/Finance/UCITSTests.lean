import EuLawLean.Finance.UCITS

/-!
# Tests for the UCITS module (Directive 2009/65/EC, consolidated 16 April 2026)

Realistic cases: authorisation deadlines, the capital of management companies of various
sizes, a diversified equity and bond UCITS under the Art. 52 limits, an index-tracking fund, a
government bond fund, a fund of funds, borrowing, liquidity management tools and the marketing
passport.
-/

namespace EuLaw.Finance.UCITS.Tests

open EuLaw.Time EuLaw.Finance.UCITS

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Authorisation deadlines (Arts. 5(4) and 7(3)) -/

-- Complete UCITS application on 2 March 2026: two months end on Saturday 2 May, moved to Monday.
#guard Date.ofDays (ucitsDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Management company application complete on 15 June 2026: decision by Tuesday 15 December.
#guard Date.ofDays (mgmtCoDecisionDeadline [] ⟨2026, 6, 15⟩) == ⟨2026, 12, 15⟩

/-! ## Capital of a management company (Art. 7(1)(a)) -/

-- EUR 100 million of portfolios: only the initial capital of EUR 125 000.
#guard capitalRequirement (mio 100) == eur 125000
-- EUR 1 billion: 125 000 + 0,02 % of 750 million = EUR 275 000.
#guard capitalRequirement (mio 1000) == eur 275000
-- EUR 2 billion: EUR 475 000.
#guard capitalRequirement (mio 2000) == eur 475000
-- EUR 100 billion: capped at EUR 10 million.
#guard capitalRequirement (mio 100000) == eur 10000000
-- The floor of Regulation 2019/2033 (a quarter of fixed overheads) applies if higher.
#guard ownFundsRequirement (mio 1000) (eur 400000) == eur 400000
#guard ownFundsRequirement (mio 1000) (eur 200000) == eur 275000

/-- Art. 7(1): an applicant management company with EUR 2 billion of portfolios. -/
def applicant : MgmtCoApplication :=
  { portfolios := mio 2000, ownFunds := eur 500000, ifrFloor := eur 300000,
    qualifiedDirectors := 2, programme := true, sameMemberState := true, delegationInfo := true }

#guard applicant.authorisable
-- Only one person conducting the business: refused (Art. 7(1)(b)).
#guard !({ applicant with qualifiedDirectors := 1 }).authorisable
-- Overheads-based floor above own funds: refused (Art. 7(1)(a)(iii)).
#guard !({ applicant with ifrFloor := eur 600000 }).authorisable
-- Head office in another Member State: refused (Art. 7(1)(d)).
#guard !({ applicant with sameMemberState := false }).authorisable
-- Guarantee covering half of the EUR 350 000 additional amount: EUR 310 000 own funds suffice.
/-- Art. 7(1) last subparagraph: the applicant relying on a guarantee. -/
def guaranteed : MgmtCoApplication :=
  { applicant with ownFunds := eur 310000, guarantee := eur 175000, guaranteeOption := true }
#guard guaranteed.authorisable
#guard !({ guaranteed with guaranteeOption := false }).authorisable

-- Withdrawal for non-use (Art. 7(5)(a)).
#guard withdrawableForNonUse ⟨2025, 11, 1⟩ ⟨2026, 12, 11⟩ false none
#guard !withdrawableForNonUse ⟨2025, 11, 1⟩ ⟨2026, 12, 11⟩ true none
#guard withdrawableForNonUse ⟨2020, 1, 1⟩ ⟨2026, 12, 11⟩ true (some ⟨2026, 6, 1⟩)
#guard !withdrawableForNonUse ⟨2020, 1, 1⟩ ⟨2026, 12, 11⟩ true (some ⟨2026, 7, 1⟩)

/-! ## Art. 52: a diversified UCITS of EUR 250 million -/

#guard decide maxOptions.Valid
#guard decide ({} : Options).Valid
#guard !decide ({ issuerLimitBp := 1200 } : Options).Valid

/-- Art. 52(1): an ordinary issuer with EUR `n` million of securities. -/
def issuer (n : Nat) : Body := { securities := mio n }

/-- Art. 52: the exposures of a EUR 250 million UCITS. -/
def bodies : List Body :=
  [issuer 19, issuer 19, issuer 19, issuer 19,
   { securities := mio 8, deposits := mio 20, otcExposure := mio 4, creditInstitution := true },
   { kind := .publicDebt, securities := mio 60 },
   { kind := .coveredBond, securities := mio 40 }]

-- Four issuers at 7,6 % (30,4 % together), a bank at 12,8 % combined, Bunds at 24 %, covered
-- bonds at 16 %: compliant where the Member State uses every option.
#guard art52Ok maxOptions (mio 250) bodies
-- Without the national options, the 7,6 % holdings break the 5 % limit.
#guard !art52Ok {} (mio 250) bodies
-- Two more issuers at 7,6 %: 45,6 % above 5 %, the 40 % limit is broken.
#guard !art52Ok maxOptions (mio 250) (bodies ++ [issuer 19, issuer 19])
-- Uncleared derivatives with a non-bank counterparty at 6 %: above 5 %.
#guard !art52Ok maxOptions (mio 250) [{ otcExposure := mio 15 }]
-- The same exposure to a credit institution: within 10 %.
#guard art52Ok maxOptions (mio 250) [{ otcExposure := mio 15, creditInstitution := true }]
-- Deposits of 21 % with one bank: above 20 %.
#guard !art52Ok maxOptions (mio 100) [{ deposits := mio 21, creditInstitution := true }]
-- Securities 9 %, deposits 10 %, derivatives 3 % with one bank: 22 % combined, above 20 %.
#guard !art52Ok maxOptions (mio 100)
  [{ securities := mio 9, deposits := mio 10, otcExposure := mio 3, creditInstitution := true }]
-- Government bonds 35 % is the ceiling; 36 % is not allowed.
#guard art52Ok maxOptions (mio 100) [{ kind := .publicDebt, securities := mio 35 }]
#guard !art52Ok maxOptions (mio 100) [{ kind := .publicDebt, securities := mio 36 }]
-- Covered bonds: four issuers at 22 % = 88 % above 5 %, the 80 % limit is broken.
#guard !art52Ok maxOptions (mio 100) (List.replicate 4 { kind := .coveredBond, securities := mio 22 })
#guard art52Ok maxOptions (mio 100) (List.replicate 3 { kind := .coveredBond, securities := mio 25 })
-- Optional group limit of 20 %.
#guard groupOk { maxOptions with groupLimitBp := some 2000 } (mio 100) [mio 18, mio 20]
#guard !groupOk { maxOptions with groupLimitBp := some 2000 } (mio 100) [mio 21]

-- The 5/10/40 rule on weights.
#guard fiveTenForty 100 [10, 10, 10, 10, 5, 5, 5]
#guard !fiveTenForty 100 [10, 10, 10, 10, 6]
#guard !fiveTenForty 100 [11]

/-! ## Art. 53: index tracking; Art. 54: public debt -/

#guard indexTrackingOk false 100 [20, 15, 10]
#guard !indexTrackingOk false 100 [21, 15]
#guard indexTrackingOk true 100 [35, 20, 10]
#guard !indexTrackingOk true 100 [36]
#guard publicDebtOk 100 [20, 20, 15, 15, 15, 15]
#guard !publicDebtOk 100 [31, 15, 15, 15, 14, 10]

/-! ## Arts. 50, 55 and 56: other assets and funds of funds -/

#guard otherAssetsOk (mio 100) { ineligibleSecurities := mio 10 }
#guard !otherAssetsOk (mio 100) { preciousMetals := true }

/-- Art. 55(1): a holding of EUR `v` million in a UCITS. -/
def ucitsTarget (v : Nat) : FundHolding :=
  { value := mio v, isUcits := true, targetOtherFundsBp := 1000, unitsHeldBp := 500 }
/-- Art. 55(2): a holding of EUR `v` million in a non-UCITS fund. -/
def aifTarget (v : Nat) : FundHolding := { ucitsTarget v with isUcits := false }

-- 15 % in one UCITS: allowed where raised to 20 %, not under the default 10 %.
#guard fundsOk maxOptions (mio 100) [ucitsTarget 15]
#guard !fundsOk {} (mio 100) [ucitsTarget 15]
-- Three non-UCITS funds at 11 %: 33 % in aggregate, above 30 %.
#guard !fundsOk maxOptions (mio 100) [aifTarget 11, aifTarget 11, aifTarget 11]
#guard fundsOk maxOptions (mio 100) [aifTarget 10, aifTarget 10, aifTarget 10, ucitsTarget 20]
-- Target fund whose rules allow 20 % in other funds: not eligible (Art. 50(1)(e)(iv)).
#guard !fundsOk maxOptions (mio 100) [{ ucitsTarget 5 with targetOtherFundsBp := 2000 }]
-- 30 % of the units of a single fund: above 25 % (Art. 56(2)(c)).
#guard !fundsOk maxOptions (mio 100) [{ ucitsTarget 5 with unitsHeldBp := 3000 }]

/-! ## Art. 57: start-up derogation -/

#guard startupDerogation true ⟨2026, 6, 1⟩ ⟨2026, 11, 30⟩
#guard !startupDerogation true ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩
#guard !startupDerogation false ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩

/-! ## Art. 83: borrowing -/

#guard borrowingOk true (mio 100) { temporary := mio 8 }
#guard borrowingOk true (mio 100) { temporary := mio 10, property := mio 5, investmentCompany := true }
#guard !borrowingOk true (mio 100) { temporary := mio 10, property := mio 6, investmentCompany := true }
#guard !borrowingOk true (mio 100) { property := mio 5 }
#guard !borrowingOk false (mio 100) { temporary := mio 1 }
#guard borrowingOk false (mio 100) {}

/-! ## Liquidity management tools (Arts. 18a and 84) -/

#guard selectionOk false [2, 5]
#guard !selectionOk false [5, 6, 5]
#guard !selectionOk false [9, 2]
#guard selectionOk true [5]
#guard selectionCompliant ⟨2026, 1, 15⟩ false []
#guard !selectionCompliant ⟨2026, 12, 11⟩ false []
#guard selectionCompliant ⟨2026, 12, 11⟩ false [3, 7]
#guard inKindAllowed true true false false
#guard inKindAllowed true false false true
#guard !inKindAllowed true false false false
#guard notifyWithoutDelay 1 true
#guard notifyWithoutDelay 3 false
#guard !notifyWithoutDelay 3 true
#guard notifyInAdvance 9

/-! ## Art. 93: marketing passport -/

/-- Helper for Art. 93: public holidays around the end of 2026. -/
def hol2026 : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- Complete notification received Monday 7 December 2026: transmission by Monday 21 December.
#guard Date.ofDays (transmissionDeadline hol2026 ⟨2026, 12, 7⟩) == ⟨2026, 12, 21⟩
-- Objection to a change received the same day: by Tuesday 29 December (25 December skipped).
#guard Date.ofDays (objectionDeadline hol2026 ⟨2026, 12, 7⟩) == ⟨2026, 12, 29⟩
#guard changeNoticeTimely ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩
#guard !changeNoticeTimely ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩

end EuLaw.Finance.UCITS.Tests
