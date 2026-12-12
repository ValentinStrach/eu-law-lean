import EuLawLean.Banking.Prudential
import EuLawLean.Banking.RetailOutflows

/-!
# Liquidity inflows, special caps and net outflows

[Delegated Regulation (EU) 2015/61](https://eur-lex.europa.eu/eli/reg_del/2015/61/oj/eng),
[consolidation 02015R0061-20220708](https://eur-lex.europa.eu/eli/reg_del/2015/61/2022-07-08/eng),
Arts. 2, 20, 32, 33 and Annex II. Each flow has already been translated to the same
reporting currency and allocated to exactly one category. In the pipeline amounts
are in 1/10000 cent after weighting. The cap calculation works in any common unit.

The receipt types below cover selected ordinary cash claims only. Other operations
(including securities financing, margin lending, promotional credit, intra-group
facilities, derivative netting and rollovers) need separate classification and rates.
Supply their eligible weighted amounts at the aggregation step. Where Art. 32(8)
restricts transfer, apply the matching limit once per country or currency bucket.
-/

namespace EuLaw.Banking.LiquidityFlows

open EuLaw.Time

/-- Art. 32(2), (3)(a),(g),(i). Ordinary non-financial principal excludes
    trade finance, maturing securities and the special collateral cases. A callable
    open-ended loan needs a contractual right to payment within thirty days. -/
inductive Receipt where
  | standard
  | nonFinancialPrincipal
  | openEndedLoan
  | ordinaryUndrawnFacility
  deriving Repr, DecidableEq

/-- Art. 32(1)-(3), (6)-(7). The input for securities held in the buffer is the
    cash payment only. Exclude any value already recognised in the liquid asset.
    For an open-ended loan, days is the time to payment if the right is exercised. -/
structure Claim where
  kind : Receipt
  cents : Nat
  days : Nat
  contractual : Bool := true
  pastDue : Bool := false
  performanceDoubt : Bool := false
  alreadyInBuffer : Bool := false
  newObligation : Bool := false
  deriving Repr

/-- Art. 32. The 50% reduction concerns principal. Enter ordinary interest as
    a separate standard payment. No new credit is inferred from an unused line. -/
def Claim.weighted (c : Claim) : Nat :=
  if c.contractual && decide (c.days ≤ 30) && !c.pastDue && !c.performanceDoubt &&
      !c.alreadyInBuffer && !c.newObligation then
    c.cents * (match c.kind with
      | .standard => 10000
      | .nonFinancialPrincipal => 5000
      | .openEndedLoan => 2000
      | .ordinaryUndrawnFacility => 0)
  else 0

/-- Art. 32(6). An amount already reflected in buffer market value cannot
    generate an additional cash inflow. -/
theorem buffer_exclusion (c : Claim) (h : c.alreadyInBuffer = true) : c.weighted = 0 := by
  simp [Claim.weighted, h]

/-- Art. 32(1), (8). Weighted inflows from one disjoint bucket. For restricted
    transfers or a non-convertible currency, supply the matching outflows in
    the same country or currency. No limit is supplied for unrestricted claims. -/
def receipts (claims : List Claim) (matchedOutflows : Option Nat) : Nat :=
  let amount := (claims.map Claim.weighted).sum
  match matchedOutflows with
  | some limit => min amount limit
  | none => amount

/-- Art. 32(8). A restricted bucket cannot contribute more than local outflows. -/
theorem restricted_bound (claims : List Claim) (limit : Nat) :
    receipts claims (some limit) ≤ limit := by
  exact Nat.min_le_right _ _

/-- Art. 33(3)-(4). The motor and consumer categories take precedence over
    the general leasing and factoring category. Business characterisation is
    an input. An ordinary bank does not get the specialised derogation. -/
inductive Business where
  | other | leasingFactoring | motorFinance | consumerCredit
  deriving Repr, DecidableEq

/-- Art. 33(3)-(5). Use the institution's own balance sheet and own deposit
    funding profile even for a consolidated calculation. For paragraph 4, mainActivity
    may combine eligible motor and consumer finance without counting any asset twice. -/
structure Specialisation where
  business : Business
  mainActivity : Nat
  balanceSheet : Nat
  matchingTiming : Bool
  significantRetailFunding : Bool
  lowRisk : Bool
  annualDisclosure : Bool
  priorApproval : Bool
  deriving Repr

/-- Art. 33(1), (3)-(4). Route eligible amounts into separate Annex II buckets. -/
inductive Cap where
  | ordinary | higher | exempt
  deriving Repr, DecidableEq

/-- Art. 33(5). Read timing and funding as part of the authority's low-risk
    finding. Require the favourable findings in this ordinary decision path.
    Exactly 80% of total assets is insufficient. -/
def Specialisation.qualifies (s : Specialisation) : Bool :=
  s.priorApproval && s.lowRisk && s.matchingTiming && !s.significantRetailFunding &&
    s.annualDisclosure && decide (s.mainActivity ≤ s.balanceSheet ∧
      80 * s.balanceSheet < 100 * s.mainActivity)

/-- Art. 33(3)-(5). A specialist lacking the required findings remains on
    the general cap. Individual flow exemptions are handled first. -/
def Specialisation.cap (s : Specialisation) : Cap :=
  if !s.qualifies then .ordinary else
  match s.business with
  | .other => .ordinary
  | .leasingFactoring => .exempt
  | .motorFinance | .consumerCredit => .higher

/-- Art. 33(5)(b). A specialist derogation implies a strictly greater than
    80% individual balance-sheet share. -/
theorem special_strict (s : Specialisation) (h : s.cap ≠ .ordinary) :
    80 * s.balanceSheet < 100 * s.mainActivity := by
  apply Classical.byContradiction
  intro hn
  have he : s.qualifies = false := by simp [Specialisation.qualifies, hn]
  exact h (by simp [Specialisation.cap, he])

/-- Art. 33(5), last subparagraph. Informing the EBA with reasons and maintaining
    the public list are follow-up duties. A documentation request is discretionary. -/
def specialistDisclosure (informed reasons published maintained : Bool) : Bool :=
  informed && reasons && published && maintained

/-- Art. 33(2). Classify each flow under (a), (b) or (c) before applying the
    approved exemption. A qualifying connection alone does not grant relief. -/
inductive Link where
  | unrelated | linkedUndertaking | qualifyingGroupDeposit | qualifyingPassThrough
  deriving Repr, DecidableEq

/-- Art. 33(2). An approved amount may cover part or all of an eligible flow.
    Reject excess, absent approval or wrong category instead of silently shifting
    the erroneous amount to another bucket. -/
structure Flow where
  amount : Nat
  link : Link := .unrelated
  approvedExemption : Option Nat := none
  deriving Repr

/-- Art. 33(2). None signifies no prior approval, giving zero exempt amount. -/
def Flow.exemptPart (f : Flow) : Option Nat :=
  match f.approvedExemption with
  | none => some 0
  | some n => if f.link != .unrelated && decide (n ≤ f.amount) then some n else none

/-- Art. 20(1), Art. 33(7), Annex II. Disjoint classes of eligible inflows. -/
structure Inflows where
  exempt : Nat := 0
  higher : Nat := 0
  ordinary : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 33(1)-(4). Only the residual of a partially exempt flow is subject to
    the institution's own cap. -/
def Flow.allocate (f : Flow) (cap : Cap) : Option Inflows := do
  let e ← f.exemptPart
  match cap with
  | .ordinary => return { exempt := e, ordinary := f.amount - e }
  | .higher => return { exempt := e, higher := f.amount - e }
  | .exempt => return { exempt := f.amount }

/-- Art. 20 and Annex II. Aggregate disjoint inflows before capping. -/
def Inflows.add (a b : Inflows) : Inflows :=
  ⟨a.exempt + b.exempt, a.higher + b.higher, a.ordinary + b.ordinary⟩

/-- Art. 2(3)(e), Art. 33(6). For each specialised institution on consolidation,
    limit recognition to that undertaking's own outflows. Where the limit binds
    and there are multiple classes, the allocation of the reduction is an input.
    Validate the proposed bucket amounts before pooling them across undertakings. -/
def acceptsOnConsolidation (eligible claimed : Inflows) (ownOutflows : Nat) : Bool :=
  decide (claimed.exempt ≤ eligible.exempt ∧ claimed.higher ≤ eligible.higher ∧
    claimed.ordinary ≤ eligible.ordinary ∧
    claimed.exempt + claimed.higher + claimed.ordinary ≤ ownOutflows)

/-- Art. 2(3)(e). No surplus from a specialised subsidiary can offset the
    parent's shortfall at the recognition stage. -/
theorem consolidated_bound (a c : Inflows) (outflow : Nat)
    (h : acceptsOnConsolidation a c outflow = true) :
    c.exempt + c.higher + c.ordinary ≤ outflow := by
  unfold acceptsOnConsolidation at h
  exact (of_decide_eq_true h).2.2.2

/-- Art. 20(1)-(3), Art. 33(7) and Annex II. Use gross 30-day stressed outflows
    under combined idiosyncratic and market-wide stress. The formula is exact in
    sixtieths of the common unit. The ordinary cap is 75% of the positive residual
    after exempt inflows and the higher-cap inflows divided by 0.9. -/
def Inflows.net60 (i : Inflows) (gross : Nat) : Nat :=
  let rest := gross - i.exempt
  let higher := min (60 * i.higher) (54 * rest)
  let ordinary := min (60 * i.ordinary) (45 * rest - 50 * i.higher)
  60 * rest - higher - ordinary

/-- Art. 20(1) and Annex II. The new formula agrees with the existing Prudential
    calculation on the ordinary 75% portfolio, in the same unit of account. -/
theorem ordinary_agreement (l : Prudential.Liquidity) :
    (Inflows.mk 0 0 l.inflows).net60 l.outflows = 15 * l.netOutflows4 := by
  dsimp only [Inflows.net60, Prudential.Liquidity.netOutflows4]
  omega

/-- Art. 33(4). Even a bank with ample higher-cap inflows retains at least
    10% of the outflow left after the fully exempt inflows. -/
theorem ten_percent_floor (i : Inflows) (gross : Nat) :
    6 * (gross - i.exempt) ≤ i.net60 gross := by
  dsimp only [Inflows.net60]
  omega

/-- Art. 33(7). Increasing ordinary inflows alone cannot make the bank's
    liquidity requirement more onerous. -/
theorem ordinary_monotone (i : Inflows) (gross extra : Nat) :
    ({ i with ordinary := i.ordinary + extra } : Inflows).net60 gross ≤ i.net60 gross := by
  dsimp only [Inflows.net60]
  omega

end EuLaw.Banking.LiquidityFlows
