import EuLawLean.Banking.RetailOutflows

/-! Examples under Arts. 24 and 25 of Delegated Regulation 2015/61. -/

namespace EuLaw.Banking.RetailOutflows.Tests
open EuLaw.Time

private def today : Date := ⟨2026, 12, 12⟩
private def regular : Slice := {
  cents := 10000000, risk := { totalClientBalance := 10000000 }
  relationship := { activeMonths := 12 }, guarantee := .covered }

-- Art. 24(1)-(3). Coverage alone and stability alone are insufficient.
#guard regular.rate today == some 500
#guard { regular with relationship := { activeMonths := 11 } }.rate today == some 1000
#guard { regular with relationship := { residentialOrLongLoan := true } }.rate today == some 500
#guard { regular with relationship := { otherActiveNonLoan := true } }.rate today == some 500
#guard { regular with relationship := { regularAccountActivity := true } }.rate today == some 500
#guard { regular with guarantee := .none }.rate today == some 1000
#guard { regular with guarantee := .equivalentAbroad true true }.rate today == some 300
#guard { regular with guarantee := .equivalentAbroad false true }.rate today == some 500
#guard { regular with guarantee := .equivalentAbroad true false }.rate today == some 500

-- Art. 24(4)-(5). A hypothetical authorised scheme, with three months' notice.
private def approved : Approval := {
  notified := ⟨2018, 10, 1⟩, effective := ⟨2019, 1, 1⟩, annualExAnteFunding := true
  adequateAdditionalFunding := true, sevenWorkingDayRepayment := true
  reasonedBelowThreeEvidence := true, ebaOpinionSought := true
  commissionConfirmation := true, priorCommissionApproval := true, authorityAuthorised := true }
private def reduced : Slice := { regular with guarantee := .unionScheme 0 approved }

#guard !approved.approvalDue true
#guard !{ approved with notified := ⟨2018, 10, 2⟩ }.approvalDue false
#guard !{ approved with annualExAnteFunding := false }.usable today
#guard !{ approved with adequateAdditionalFunding := false }.usable today
#guard !{ approved with sevenWorkingDayRepayment := false }.usable today
#guard !{ approved with priorCommissionApproval := false }.usable today
#guard !{ approved with reasonedBelowThreeEvidence := false }.usable today
#guard !{ approved with authorityAuthorised := false }.usable today
#guard !{ approved with ebaOpinionSought := false }.usable today
#guard reduced.rate ⟨2018, 12, 31⟩ == some 500
#guard reduced.rate ⟨2019, 1, 1⟩ == some 300
#guard { reduced with guarantee := .unionScheme 1 approved }.rate today == none
private def additional : Slice := {
  reduced with cents := 1, risk := { totalClientBalance := 10000001 }
               guarantee := .unionScheme 10000000 approved }
#guard additional.rate today == some 500
#guard outflows today [{ reduced with risk := additional.risk }, additional] ==
  some (300 * 10000000 + 500)

-- Art. 25(2)-(3). Count the group balance, not only the covered slice.
private def edge : Risk := { totalClientBalance := 50000000 }
private def large : Risk := { totalClientBalance := 50000001 }
private def high : Risk := { large with internetOnly := true }
#guard edge.band false == .ordinary
#guard large.band false == .tenToFifteen
#guard high.band false == .fifteenToTwenty
#guard { edge with internetOnly := true }.band false == .ordinary
#guard { edge with indexLinked := true, significantlyHighRate := true }.otherCount false == 1
#guard { edge with residenceRisk := true, currencyRisk := true }.otherCount false == 1
#guard { edge with noticeDays := some 30 }.otherCount false == 0
#guard { edge with noticeDays := some 29 }.otherCount false == 1
#guard { edge with fixedTermRemaining := some 30 }.otherCount false == 1
#guard { edge with fixedTermRemaining := some 30 }.otherCount true == 0
#guard { edge with fixedTermRemaining := some 31 }.otherCount false == 0
#guard { edge with internetOnly := true, indexLinked := true }.band false == .tenToFifteen
#guard { edge with internetOnly := true, indexLinked := true, currencyRisk := true }.band false ==
  .fifteenToTwenty
#guard { regular with risk := large }.rate today == none
#guard { regular with risk := large, chosenBandRate := some 999 }.rate today == none
#guard { regular with risk := large, chosenBandRate := some 1300 }.rate today == some 1300
#guard { regular with risk := high, chosenBandRate := some 1499 }.rate today == none
#guard { regular with risk := high, chosenBandRate := some 1500 }.rate today == some 1500
#guard { regular with risk := high, chosenBandRate := some 2000 }.rate today == some 2000
#guard { regular with risk := high, chosenBandRate := some 2001 }.rate today == none
#guard { regular with
  risk := { edge with assessed := false }, chosenBandRate := some 1800 }.rate today == some 1800
#guard { regular with
  risk := high, chosenBandRate := some 1800, supervisoryFloor := 2200 }.rate today == some 2200

-- Art. 25(4). The depositor can take a quarter without penalty. Only the
-- remaining three quarters enjoy the elected exclusion.
private def locked : Slice := {
  regular with cents := 7500000, electExclusion := true
               withdrawal := { categoryEnforced := true, remainingInterestLost := true
                               additionalMaterialPenalty := true } }
#guard locked.rate today == some 0
#guard outflows today [locked, { regular with cents := 2500000 }] == some (2500000 * 500)
#guard { locked with
  withdrawal := { locked.withdrawal with additionalMaterialPenalty := false } }.rate today == none
#guard { locked with
  withdrawal := { locked.withdrawal with categoryEnforced := false } }.rate today == none
#guard { locked with
  withdrawal := { categoryEnforced := true, barredWithinThirty := true } }.rate today == some 0
private def cancelled (days : Nat) : Slice := {
  regular with withdrawal := { cancelledPayableToOtherBankInDays := some days } }
#guard (cancelled 29).rate today == some 10000
#guard (cancelled 30).rate today == some 500

-- Art. 25(5). A higher local rate overrides even an elected exclusion.
#guard { regular with risk := high, foreignFloor := 2500 }.rate today == some 2500
#guard { regular with risk := high, foreignFloor := 1999 }.rate today == none
#guard { regular with risk := high, foreignFloor := 2000 }.rate today == some 2000
#guard { regular with risk := large, supervisoryFloor := 1600 }.rate today == some 1600
#guard { regular with risk := high, chosenBandRate := some 900, foreignFloor := 2500 }.rate today == none
#guard { cancelled 29 with foreignFloor := 2500 }.rate today == some 10000
#guard { locked with foreignFloor := 700 }.rate today == some 700
#guard { regular with foreignFloor := 400 }.rate today == some 500
#guard { regular with foreignFloor := 10001 }.rate today == none
#guard outflows today [regular, { regular with risk := high }] == none
#guard { regular with cents := 10000001 }.rate today == none

end EuLaw.Banking.RetailOutflows.Tests
