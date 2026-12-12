import EuLawLean.Time.Calendar

/-!
# Liquidity outflows from retail deposits

[Delegated Regulation (EU) 2015/61](https://eur-lex.europa.eu/eli/reg_del/2015/61/oj/eng),
[consolidation 02015R0061-20220708](https://eur-lex.europa.eu/eli/reg_del/2015/61/2022-07-08/eng),
Arts. 24 and 25. Monetary amounts are euro cents. Rates are in basis points.
One unit of weighted cash flow is 1/10000 cent. Never round individual accounts.

Split the balance into non-overlapping slices with the same guarantee, withdrawal and
rate treatment. Supply the *whole* client balance across the institution or group for
each slice. In particular allocate the EUR 100,000 allowance once per eligible depositor
and institution. Coverage under deposit guarantee law and valuation of foreign
currency are external. The report concerns the institution holding the deposit.
-/

namespace EuLaw.Banking.RetailOutflows

open EuLaw.Time

/-- Art. 24(1)-(3). A sufficiently old active contract, a qualifying borrowing
    relationship or another active non-loan product can establish the relationship.
    The alternative route through regular transactions is independent. -/
structure Relationship where
  activeMonths : Nat := 0
  residentialOrLongLoan : Bool := false
  otherActiveNonLoan : Bool := false
  regularAccountActivity : Bool := false
  deriving Repr

/-- Art. 24(2)-(3). Regular activity means salary, income or transaction
    credits and debits meeting paragraph 3. -/
def Relationship.qualifies (r : Relationship) : Bool :=
  decide (12 ≤ r.activeMonths) || r.residentialOrLongLoan || r.otherActiveNonLoan ||
    r.regularAccountActivity

/-- Art. 24(4)-(5). The notification supplies evidence for the stress scenarios
    in Art. 5. The seven-working-day repayment period must apply from use of the
    lower rate. Whether approval came before authorisation is established here by
    the recorded sequence, which can include two actions on the same day. -/
structure Approval where
  notified : Date
  effective : Date
  annualExAnteFunding : Bool
  adequateAdditionalFunding : Bool
  sevenWorkingDayRepayment : Bool
  reasonedBelowThreeEvidence : Bool
  ebaOpinionSought : Bool
  commissionConfirmation : Bool
  priorCommissionApproval : Bool
  authorityAuthorised : Bool
  deriving Repr

/-- Art. 24(4)-(5). The conditions on the scheme and the opinion procedure
    govern Commission approval. Compelling internal-market grounds can prevent it. -/
def Approval.approvalDue (a : Approval) (overridingGrounds : Bool) : Bool :=
  a.annualExAnteFunding && a.adequateAdditionalFunding && a.sevenWorkingDayRepayment &&
    a.reasonedBelowThreeEvidence && a.ebaOpinionSought && !overridingGrounds &&
    decide (a.notified.addMonths 3 ≤ a.effective)

/-- Art. 24(4)-(5). An actual authorisation requires prior Commission approval.
    This checks the ordinary authorisation route and the earliest possible date. -/
def Approval.usable (a : Approval) (day : Date) : Bool :=
  a.approvalDue false && a.commissionConfirmation && a.priorCommissionApproval &&
    a.authorityAuthorised && decide (Date.mk 2019 1 1 ≤ a.effective ∧ a.effective ≤ day)

/-- Art. 24(1), (4)-(6). Classify the covered part separately from any excess.
    For the 2014/49/EU route, give the amount of the EUR 100,000 allowance used
    on other slices. Only the equivalent third-country route needs local permission. -/
inductive Guarantee where
  | none
  | covered
  | unionScheme (alreadyAllocated : Nat) (approval : Approval)
  | equivalentAbroad (localPermission authorityAuthorised : Bool)
  deriving Repr

/-- Art. 25(2). The place of the institution or branch determines the relevant
    residence and currency tests. These are findings under point (e). -/
structure Risk where
  totalClientBalance : Nat
  internetOnly : Bool := false
  significantlyHighRate : Bool := false
  indexLinked : Bool := false
  marketReturnOtherThanFloating : Bool := false
  fixedTermRemaining : Option Nat := none
  noticeDays : Option Nat := none
  residenceRisk : Bool := false
  currencyRisk : Bool := false
  assessed : Bool := true
  deriving Repr

/-- Art. 25(2)(b)-(e). Count criteria, not subconditions. An originally
    fixed-term deposit can mature on day 30. The notice test is strictly shorter.
    Point (d) excludes a slice qualifying for the paragraph 4 treatment. -/
def Risk.otherCount (r : Risk) (qualifiesForExclusion : Bool) : Nat :=
  [r.internetOnly,
   r.significantlyHighRate || r.indexLinked || r.marketReturnOtherThanFloating,
   !qualifiesForExclusion &&
      (r.fixedTermRemaining.any (fun n => decide (n ≤ 30)) ||
        r.noticeDays.any (fun n => decide (n < 30))),
   r.residenceRisk || r.currencyRisk].count true

/-- Art. 25(3). A higher band supersedes the lower one in overlapping cases. -/
inductive RiskBand where
  | ordinary | tenToFifteen | fifteenToTwenty
  deriving Repr, DecidableEq

/-- Art. 25(2)-(3). Test EUR 500,000 strictly. An absent or incomplete
    assessment attracts the upper band even for an otherwise stable deposit. -/
def Risk.band (r : Risk) (qualifiesForExclusion : Bool) : RiskBand :=
  let large := decide (50000000 < r.totalClientBalance)
  let others := r.otherCount qualifiesForExclusion
  if !r.assessed || (large && decide (1 ≤ others)) || decide (3 ≤ others) then
    .fifteenToTwenty
  else if large || decide (2 ≤ others) then .tenToFifteen
  else .ordinary

/-- Art. 25(3), last subparagraph. Missing evidence cannot yield the ordinary rate. -/
theorem incomplete_upper (r : Risk) (excluded : Bool) (h : r.assessed = false) :
    r.band excluded = .fifteenToTwenty := by
  simp [Risk.band, h]

/-- Art. 25(4). The exception applies to a clearly defined category, enforced in
    every case apart from justified hardship. Split any penalty-free portion out
    as a separate demand slice. The loss of interest alone is insufficient. -/
structure Withdrawal where
  categoryEnforced : Bool := false
  barredWithinThirty : Bool := false
  remainingInterestLost : Bool := false
  additionalMaterialPenalty : Bool := false
  cancelledPayableToOtherBankInDays : Option Nat := none
  deriving Repr

/-- Art. 25(4)(a)-(b). The exclusion is optional if these conditions are met. -/
def Withdrawal.canExclude (w : Withdrawal) : Bool :=
  w.categoryEnforced &&
    (w.barredWithinThirty || (w.remainingInterestLost && w.additionalMaterialPenalty))

/-- Art. 25(4). Cancellation with agreed payment to another credit institution
    within strictly fewer than thirty days attracts full run-off. -/
def Withdrawal.full (w : Withdrawal) : Bool :=
  w.cancelledPayableToOtherBankInDays.any (fun n => decide (n < 30))

/-- Arts. 24-25. The institution chooses a value within a prescribed band. A
    higher individual supervisory rate and a higher binding third-country rate
    are supplied only where applicable, each bounded by full withdrawal. -/
structure Slice where
  cents : Nat
  risk : Risk
  relationship : Relationship := {}
  guarantee : Guarantee := .none
  withdrawal : Withdrawal := {}
  electExclusion : Bool := false
  chosenBandRate : Option Nat := none
  supervisoryFloor : Nat := 0
  foreignFloor : Nat := 0
  deriving Repr

/-- Arts. 24(1), (4)-(6) and 25(1). The third-country option is applied to
    stable covered deposits. The 3% Union rate only applies to the remaining
    allowance. A slice crossing its limit must first be split by the caller. -/
def Slice.ordinaryRate (s : Slice) (day : Date) : Option Nat :=
  if !s.relationship.qualifies then some 1000 else
  match s.guarantee with
  | .none => some 1000
  | .covered => some 500
  | .equivalentAbroad localPermission authorised =>
    some (if localPermission && authorised then 300 else 500)
  | .unionScheme used a =>
    if !a.usable day || 10000000 ≤ used then some 500
    else if used + s.cents ≤ 10000000 then some 300 else none

/-- Art. 25(3),(5). The prescribed bands are read as closed intervals. When
    the binding rate already dominates the entire band, an absent selection
    cannot change the final rate. Explicit out-of-band selections still fail. -/
def Slice.bandRate (s : Slice) (lo hi : Nat) : Option Nat :=
  match s.chosenBandRate with
  | some r => if lo ≤ r ∧ r ≤ hi then some r else none
  | none =>
    let floor := max s.supervisoryFloor s.foreignFloor
    if hi ≤ floor then some floor else none

/-- Arts. 24 and 25(1)-(4). Return none if a required choice is absent,
    out of range, or the submitted exclusion is unavailable. -/
def Slice.baseRate (s : Slice) (day : Date) : Option Nat :=
  if s.withdrawal.full then some 10000
  else if s.electExclusion then
    if s.withdrawal.canExclude then some 0 else none
  else match s.risk.band s.withdrawal.canExclude with
    | .ordinary => s.ordinaryRate day
    | .tenToFifteen => s.bandRate 1000 1500
    | .fifteenToTwenty => s.bandRate 1500 2000

/-- Art. 25(3)-(5). A higher national rate also overrides an elected exclusion.
    An inconsistent slice, rate or balance fails validation. -/
def Slice.rate (s : Slice) (day : Date) : Option Nat :=
  if s.cents ≤ s.risk.totalClientBalance ∧ s.supervisoryFloor ≤ 10000 ∧ s.foreignFloor ≤ 10000 then
    (s.baseRate day).map (fun r => max s.foreignFloor (max s.supervisoryFloor r))
  else none

/-- Art. 25(5). Every accepted choice respects the binding foreign floor. -/
theorem respects_foreign_rate (s : Slice) (day : Date) (r : Nat) (h : s.rate day = some r) :
    s.foreignFloor ≤ r := by
  unfold Slice.rate at h
  split at h
  · cases e : s.baseRate day <;> simp [e] at h
    rw [← h]
    exact Nat.le_max_left _ _
  · contradiction

/-- Art. 25(4). Full run-off takes precedence over an optional exclusion. -/
theorem full_over_exclusion (s : Slice) (d : Date) (h : s.withdrawal.full = true) :
    s.baseRate d = some 10000 := by
  simp [Slice.baseRate, h]

/-- Arts. 24-25. Compute exact weighted outflows from disjoint retail slices.
    A single invalid or incomplete rate choice invalidates the batch. -/
def outflows (day : Date) (slices : List Slice) : Option Nat := do
  let amounts ← slices.mapM fun s => do
    let r ← s.rate day
    return s.cents * r
  return amounts.sum

end EuLaw.Banking.RetailOutflows
