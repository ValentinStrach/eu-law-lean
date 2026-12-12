import EuLawLean.Banking.Funding
import EuLawLean.Time.Reg1182_71

/-!
# Extraordinary ex post contributions to the Single Resolution Fund

[Delegated Regulation (EU) 2017/747](https://eur-lex.europa.eu/eli/reg_del/2017/747/oj/eng),
original text (32017R0747), Arts. 1, 2 and 6 to 9. See also
[Regulation 806/2014, Art. 71](https://eur-lex.europa.eu/eli/reg/2014/806/2026-06-11/eng)
and [Regulation 2015/61](https://eur-lex.europa.eu/eli/reg_del/2015/61/2022-07-08/eng).
The annual cap in Banking.Funding concerns the aggregate call. Here the amount is the
institution's individual payment after allocation. Deferral leaves that debt outstanding.

Money is in cents. The assessment uses projections found likely by the Board. Supply
every relevant observation over the horizon. Capital tests are the applicable Art. 92
requirements expressed as amounts for each class of own funds. The forecast, allocation
of losses between capital classes, national supervisory findings and the necessity of
relief are external. The liquidity threshold includes the 2017 phase-in.
Use the applicable net outflow rules for the observation date. Special supervisory
requirements are assessed separately, including when a buffer drawdown is lawful.
-/

namespace EuLaw.Banking.FundDeferral

open EuLaw.Time

/-- Art. 9. The publication date (OJ L 113, 29 April 2017) differs from adoption.
    The twentieth day after publication is 19 May 2017. -/
def entry : Date := (⟨2017, 4, 29⟩ : Date).addDays 20

/-- Arts. 7(3) and 8(4). The references to Regulation 680/2014 now lead through
    2021/451 to [Regulation 2024/3117, Art. 3](https://eur-lex.europa.eu/eli/reg_impl/2024/3117/2025-12-29/eng).
    Shift a non-working deadline to the next working day in the competent authority's State. -/
def remittance (holidays : List Date) (nominal : Date) : Date :=
  Date.ofDays (Reg1182_71.nextWorkingDay holidays nominal.toDays)

/-- Art. 7(3). Standard quarterly own-funds remittances, indexed by reference year
    and quarter. A special adjusted reporting calendar can be supplied directly. -/
def capitalReport (holidays : List Date) (year : Nat) (quarter : Fin 4) : Date :=
  remittance holidays (match quarter.val with
    | 0 => ⟨year, 5, 12⟩
    | 1 => ⟨year, 8, 11⟩
    | 2 => ⟨year, 11, 11⟩
    | _ => ⟨year + 1, 2, 11⟩)

/-- Art. 8(4). The standard monthly LCR remittance day is the fifteenth calendar
    day after the reporting reference date, adjusted for non-working days. -/
def liquidityReport (holidays : List Date) (reference : Date) : Date :=
  remittance holidays (reference.addDays 15)

/-- Arts. 7(1)-(2). Project the payment as a loss at the due date. A shortfall
    is strict. Compare by addition so a loss exceeding own funds is not truncated. -/
structure CapitalTest where
  ownFunds : Nat
  required : Nat
  deriving Repr

/-- Art. 7(2). The own-funds position can be negative after the deduction. -/
def CapitalTest.remaining (c : CapitalTest) (payment : Nat) : Int :=
  (c.ownFunds : Int) - payment

/-- Art. 6(4)(a) and Art. 7. A likely breach of a minimum own-funds requirement. -/
def CapitalTest.below (c : CapitalTest) (payment : Nat) : Bool :=
  decide (c.remaining payment < (c.required : Int))

/-- Art. 7(2). Deducting a greater payment cannot cure a projected shortfall. -/
theorem capital_shortfall_mono (c : CapitalTest) (p q : Nat) (h : p ≤ q)
    (b : c.below p = true) : c.below q = true := by
  unfold CapitalTest.below at b ⊢
  rw [decide_eq_true_iff] at b ⊢
  unfold CapitalTest.remaining at b ⊢
  omega

/-- Art. 8(1)-(2). Thirty-day stressed flows before the call, classified under
    Regulation 2015/61 Art. 33. Include only eligible, appropriately weighted amounts. -/
structure Liquidity where
  buffer : Nat
  outflows : Nat
  exempt : Nat := 0
  higherCap : Nat := 0
  ordinary : Nat := 0
  deriving Repr

/-- Art. 8(2), Regulation 2015/61 Art. 20(1) and Annex II. Add the entire amount to
    gross outflows before recalculating the caps. Scale by 60 for exact cents:
    60 * 90% = 54, 60 * 75% = 45 and 60 * 75% / 90% = 50. Truncated subtraction
    inside the cap formula implements its positive parts. -/
def Liquidity.net60 (l : Liquidity) (payment : Nat) : Nat :=
  let residual := l.outflows + payment - l.exempt
  let higher := min (60 * l.higherCap) (54 * residual)
  let ordinary := min (60 * l.ordinary) (45 * residual - 50 * l.higherCap)
  60 * residual - higher - ordinary

/-- Art. 8(2). The net amount never exceeds the new gross outflow. -/
theorem net_bounded (l : Liquidity) (p : Nat) :
    l.net60 p ≤ 60 * (l.outflows + p) := by
  dsimp only [Liquidity.net60]
  omega

/-- Art. 8(2). With the same inflow classes, a larger call never reduces the
    net outflow, even where an inflow cap changes. -/
theorem net_mono (l : Liquidity) (p q : Nat) (h : p ≤ q) :
    l.net60 p ≤ l.net60 q := by
  dsimp only [Liquidity.net60]
  omega

/-- Art. 8(2). In the absence of recognised inflows, each extra cent adds
    exactly one cent to the net liquidity requirement. -/
theorem no_inflows (buf gross p : Nat) :
    (Liquidity.net60 {buffer := buf, outflows := gross} p) = 60 * (gross + p) := by
  simp [Liquidity.net60]

/-- Art. 8(1), Regulation 2015/61 Arts. 4 and 38. In 2017 the 80% floor
    could be increased nationally up to 100%. For dates in the life of this
    Regulation, choose the applicable rate in basis points. -/
def lcrFloor (day : Date) (nationalFloor2017 : Nat) : Nat :=
  if day.year = 2017 then min 10000 (max 8000 nationalFloor2017) else 10000

/-- Art. 8(1), Regulation 2015/61 Art. 4. A permitted use of the buffer in
    stress is a separate finding. Compare without rounding the required buffer. -/
def Liquidity.below (l : Liquidity) (payment rateBP : Nat) (permittedStressUse : Bool) : Bool :=
  !permittedStressUse && decide (600000 * l.buffer < rateBP * l.net60 payment)

/-- Art. 6(4), Arts. 7 and 8. The payment's projected effects at one date.
    Capital is the counterfactual position without the loss at every observation.
    Liquidity at maturity excludes the call. Later snapshots already reflect its
    consequences, including any depletion of the buffer. Do not book the same
    outflow again. The Board assesses likelihood and causation separately.
    The specific Art. 105 CRD test depends on the individual supervisory measure. -/
structure Projection where
  onDate : Date
  capital : List CapitalTest
  liquidity : Liquidity
  capitalRiskCausedByPayment : Bool
  lcrRiskCausedByPayment : Bool
  nationalFloor2017 : Nat := 8000
  permittedStressUse : Bool := false
  specificBreachFromOutflow : Bool := false
  deriving Repr

/-- Art. 6(4)(a)-(c). Use the date on which the call falls due as the origin of
    the six-month forecast. Include immediate distress and the six-month boundary.
    This is a risk horizon, with no adjustment for a non-working last day. -/
def Projection.ground (p : Projection) (due : Date) (amount : Nat) : Bool :=
  decide (due ≤ p.onDate ∧ p.onDate ≤ due.addMonths 6) &&
    ((p.capitalRiskCausedByPayment && p.capital.any (fun c => c.below amount)) ||
     (p.lcrRiskCausedByPayment && p.liquidity.below (if p.onDate == due then amount else 0)
       (lcrFloor p.onDate p.nationalFloor2017) p.permittedStressUse) ||
     p.specificBreachFromOutflow)

/-- Art. 6(4). A forecast beyond the risk horizon cannot justify relief. -/
theorem late_forecast (p : Projection) (d : Date) (amount : Nat)
    (h : d.addMonths 6 < p.onDate) : p.ground d amount = false := by
  have hn : ¬ p.onDate ≤ d.addMonths 6 := Nat.not_le.mpr h
  simp [Projection.ground, hn]

/-- Arts. 6(1)-(3), 7(3) and 8(4). The next remittances are inputs for the
    reporting schedule under assessment. For a group, both dimensions are required. -/
structure Review where
  nextCapital : Date
  nextLiquidity : Date
  capitalThrough : Date
  liquidityThrough : Date
  allAuthorityInformationUsed : Bool
  institutionAssessed : Bool
  groupMember : Bool := false
  groupSolvencyAssessed : Bool := false
  groupLiquidityAssessed : Bool := false
  deriving Repr

/-- Art. 6(2)-(3), Art. 7(3) and Art. 8(4). Each analysis has its own minimum
    horizon. A group-level finding cannot by itself supply an institutional ground. -/
def Review.complete (r : Review) (asOf : Date) : Bool :=
  r.allAuthorityInformationUsed && r.institutionAssessed &&
    (!r.groupMember || (r.groupSolvencyAssessed && r.groupLiquidityAssessed)) &&
    decide (asOf ≤ r.nextCapital ∧ asOf ≤ r.nextLiquidity ∧
      r.nextCapital ≤ r.capitalThrough ∧ r.nextLiquidity ≤ r.liquidityThrough)

/-- Art. 6(1)-(2). A bank request can initiate the process. The Board acts
    after national consultation on its own initiative or on a national proposal. -/
structure Procedure where
  nationalProposal : Bool
  nationalAuthorityConsulted : Bool
  institutionRequest : Bool
  requestedInformationGiven : Bool
  deriving Repr

/-- Art. 6(1)-(2). An institution requesting relief must supply the information
    required by the Board. An initial request is not a prerequisite for Board action. -/
def Procedure.ready (p : Procedure) : Bool :=
  (p.nationalProposal || p.nationalAuthorityConsulted) &&
    (!p.institutionRequest || p.requestedInformationGiven)

/-- Arts. 2(2), 6(1), (4)-(6). For renewal, use the unpaid balance and the new
    assessment at the start of the proposed renewal. A fresh necessity finding
    bounds the period independently of the six-month ceiling. -/
structure Decision where
  startDate : Date
  endDate : Date
  necessaryUntil : Date
  outstanding : Nat
  deferred : Nat
  procedure : Procedure
  review : Review
  likelyEffects : List Projection
  protectionNecessary : Bool
  /-- Art. 6(1), (5). The Board establishes what part can safely be paid now,
      including supervisory requirements and group exposures. This finding
      concerns the actual proposal and can depend on the proposed duration. -/
  safeImmediatePayment : Nat
  renewal : Bool := false
  deriving Repr

/-- Art. 6(1), (4)-(6). The Board must act when necessary. Check the proposed
    amount, the procedure and the time limit. Assess at the start of the term
    (the payment date for this scenario). Renewal requires a request and
    continuing grounds. No total limit on successive renewals is assumed. The
    maximum duration is a calendar cap, not a deadline for filing a document. -/
def Decision.compliant (d : Decision) : Bool :=
  decide (d.outstanding - d.deferred ≤ d.safeImmediatePayment) &&
    d.procedure.ready && d.review.complete d.startDate && d.protectionNecessary &&
    (!d.renewal || d.procedure.institutionRequest) &&
    d.likelyEffects.any (fun p => p.ground d.startDate d.outstanding) &&
    decide (entry ≤ d.startDate ∧ 0 < d.deferred ∧ d.deferred ≤ d.outstanding ∧
      d.startDate < d.endDate ∧ d.endDate ≤ d.necessaryUntil ∧
      d.endDate ≤ d.startDate.addMonths 6)

/-- Arts. 2(2) and 6(5)-(6). Even a renewed deferral cannot run past the
    corresponding six-month limit or past the necessary period. -/
theorem decision_limits (d : Decision) (ok : d.compliant = true) :
    d.endDate ≤ d.startDate.addMonths 6 ∧ d.endDate ≤ d.necessaryUntil := by
  unfold Decision.compliant at ok
  rw [Bool.and_eq_true, decide_eq_true_iff] at ok
  exact ⟨ok.2.2.2.2.2.2, ok.2.2.2.2.2.1⟩

/-- Art. 6(6). The Board cannot renew relief on its own initiative alone. -/
theorem renewal_requires_request (d : Decision) (ok : d.compliant = true)
    (renewed : d.renewal = true) : d.procedure.institutionRequest = true := by
  simp [Decision.compliant, renewed] at ok
  exact ok.1.1.2

/-- Art. 6(1). The immediately payable balance after partial or total deferral. -/
def Decision.payNow (d : Decision) : Nat := d.outstanding - d.deferred

/-- Art. 6(1). The immediately payable balance cannot exceed the finding of safety. -/
theorem protects_balance (d : Decision) (ok : d.compliant = true) :
    d.payNow ≤ d.safeImmediatePayment := by
  simp only [Decision.compliant, Bool.and_eq_true] at ok
  exact of_decide_eq_true ok.1.1.1.1.1.1

/-- Art. 6(1) and Regulation 806/2014 Art. 71(2). Relief never extinguishes debt. -/
theorem debt_preserved (d : Decision) (ok : d.compliant = true) :
    d.payNow + d.deferred = d.outstanding := by
  unfold Decision.compliant at ok
  rw [Bool.and_eq_true, decide_eq_true_iff] at ok
  exact Nat.sub_add_cancel ok.2.2.2.1

/-- Art. 6(5), (6) and Regulation 806/2014 Art. 71(2). Regular monitoring is
    mandatory. When safe, the balance is due. At expiry a continuing need requires
    a fresh decision. The provision gives no fixed review frequency. -/
inductive FollowUp where
  | payBalance | monitor | freshDecisionNeeded
  deriving Repr, DecidableEq

/-- Art. 6(5)-(6). A deferred amount becomes payable once the danger passes. -/
def Decision.followUp (d : Decision) (day : Date) (paymentNowSafe : Bool) : FollowUp :=
  if paymentNowSafe then .payBalance
  else if day < d.endDate then .monitor else .freshDecisionNeeded

end EuLaw.Banking.FundDeferral
