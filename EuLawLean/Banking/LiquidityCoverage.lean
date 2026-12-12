import EuLawLean.Banking.LiquidityFlows
import EuLawLean.Banking.LiquidityBuffer

/-!
# Liquidity coverage under Delegated Regulation (EU) 2015/61

[Original act](https://eur-lex.europa.eu/eli/reg_del/2015/61/oj/eng). This model uses
[02015R0061-20220708](https://eur-lex.europa.eu/eli/reg_del/2015/61/2022-07-08/eng),
including Regulations 2018/1620 and 2022/786. The proposed changes on securitisations
(Ares(2025)4808223) are outside this model. See also
[CRR Arts. 412, 414 and 415](https://eur-lex.europa.eu/eli/reg/2013/575/2026-06-26/eng).

For a reporting population subject to the requirement, combine current liquid assets,
unwinds of short-term transactions, weighted retail outflows and the Annex II cash-flow
calculation. Inputs include eligible inflows and outflows for categories not modelled
individually, currency conversion, consolidation adjustments and supervisory findings.
Aggregate each position only once. The result is a quantitative test, a stress-use
classification and the reporting trigger. It does not determine sanctions.

The current portfolio calculation starts at the consolidation date. Earlier dates
below implement the introduction of the requirement only. The model does not apply
today's asset classifications retrospectively.
-/

namespace EuLaw.Banking.LiquidityCoverage

open EuLaw.Time
open LiquidityFlows LiquidityBuffer

/-- Art. 39. Publication in OJ L 11 on 17 January 2015, followed by twenty days. -/
def entry : Date := (⟨2015, 1, 17⟩ : Date).addDays 20

/-- Arts. 38 and 39. The binding floor in basis points. The permitted higher
    domestic requirement is bounded by full implementation at 100%. -/
def floorBP (day : Date) (nationalBP : Nat) : Option Nat :=
  if day < (⟨2015, 10, 1⟩ : Date) then none else
    let phase := if day.year = 2015 then 6000 else if day.year = 2016 then 7000
      else if day.year = 2017 then 8000 else 10000
    some (min 10000 (max nationalBP phase))

/-- Art. 2(1)-(2). A waiver is an authority decision pursuant to CRR Arts. 8 or 10.
    A waiver of one obligation does not remove a different obligation. Supply its
    scope separately for each test. -/
def individualDuty (supervisedCreditInstitution obligationWaived : Bool) : Bool :=
  supervisedCreditInstitution && !obligationWaived

/-- Art. 2(3)(a). A subsidiary's local eligible assets failing only the issue-size
    test can only support that subsidiary's stressed net outflows in that currency.
    Use once for the class in that subsidiary and currency, after aggregation. -/
def recognisedAbroad (amount localNet : Nat) (locallyEligible otherConditions issueSize : Bool) : Nat :=
  if !locallyEligible || !otherConditions then 0
  else if issueSize then amount else min amount localNet

/-- Art. 2(3)(b)-(c). For a third-country subsidiary, take the higher outflow rate
    and the lower inflow rate on consolidation. Rates are given in basis points. -/
def consolidatedRates (unionOut localOut unionIn localIn : Nat) : Nat × Nat :=
  (max unionOut localOut, min unionIn localIn)

/-- Art. 4(5) and CRR Art. 415(2)(a)-(b). Separate monitoring of an individual
    non-reporting currency is additional to the overall reporting-currency test.
    A significant host branch can require it even below 5%. Liabilities exclude
    own funds and off-balance-sheet items. -/
def monitorOther (liabilities total : Nat) (significantHostBranch : Bool) : Bool :=
  significantHostBranch || decide (0 < total ∧ total ≤ 20 * liabilities)

/-- Art. 4(5)(b) and CRR Art. 415(2)(c). For the reporting currency subset, the
    5% threshold is on all other currencies combined. -/
def separateDomestic (otherLiabilities : List Nat) (total : Nat) : Bool :=
  decide (0 < total ∧ total ≤ 20 * otherLiabilities.sum)

/-- Art. 4(5). Ordinary reporting to the authority and calculation and monitoring
    in the reporting currency for all items always apply. Check both kinds of
    separate monitoring using one entry per other currency. For each foreign
    currency record the amount of liabilities, the significant-host-branch
    finding and compliance with separate monitoring. -/
def currencyDuties (reported allItems domesticSubset : Bool) (total : Nat)
    (foreign : List (Nat × Bool × Bool)) : Bool :=
  let liabilities := foreign.map Prod.fst
  reported && allItems && decide (liabilities.sum ≤ total) &&
    (!separateDomestic liabilities total || domesticSubset) &&
    foreign.all (fun ⟨amount, host, done⟩ => !monitorOther amount total host || done)

/-- Art. 5(a)-(g). Indicators of potential stress. A downgrade must create
    additional outflows. The list supplies evidence, not an automatic derogation. -/
inductive Indicator where
  | significantRetailRun | unsecuredFundingLoss | securedShortTermLoss
  | downgrade (notches : Nat) (extraOutflows : Bool)
  | collateralVolatility | unscheduledDraws | potentialBuybackOrSupport
  deriving Repr

/-- Art. 5(d). A downgrade beyond three notches falls outside this specific
    illustration. Stress may still be found on other evidence. -/
def Indicator.listed : Indicator → Bool
  | .downgrade n outflow => outflow && decide (0 < n ∧ n ≤ 3)
  | _ => true

/-- Art. 4(1)-(4). The permitted stress drawdown can coexist with the duty
    to notify and take restorative action. -/
inductive Position where
  | covered | stressDrawdown | belowMinimum
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 4(1)-(4). The buffer and net 30-day requirement are in
    exact cents. No percentage is reported on a zero denominator. -/
structure Calculation where
  buffer : Rat
  requirement : Rat
  deriving Repr

/-- Art. 4(1). The numerical percentage is separate from the comparison with
    the minimum. No division by zero or rounding to a whole percent. -/
def Calculation.percent (c : Calculation) : Option Rat :=
  if c.requirement = 0 then none else some (100 * c.buffer / c.requirement)

/-- Art. 4(2)-(3). The stress argument requires an actual use of liquid assets
    to cover net outflows in stress. Stress alone cannot authorise an unrelated
    deficiency. The comparison also covers a fully offset outflow. -/
def Calculation.position (c : Calculation) (qualifyingDrawdown : Bool) : Position :=
  if c.requirement ≤ c.buffer then .covered
  else if qualifyingDrawdown then .stressDrawdown else .belowMinimum

/-- Art. 4(4) and CRR Art. 414. Trigger immediate notice and a restoration plan
    without undue delay on an actual or reasonably expected shortfall. This also
    applies during stress. -/
def Calculation.trigger (c : Calculation) (expectedShortfall : Bool) : Bool :=
  expectedShortfall || decide (c.buffer < c.requirement)

/-- Art. 4(4) and CRR Art. 414. While the duty persists, daily reporting by
    close of business is the default, with less frequent or later reporting
    subject to an individual authorisation. -/
inductive FollowUp where
  | ordinary | daily | authorisedSchedule
  deriving DecidableEq, Repr

/-- Art. 4(4). The restoration regime ends on restoration. The competent
    authority's individual permission is a finding, not the bank's own choice. -/
def followUp (triggered restored scheduleAuthorised : Bool) : FollowUp :=
  if !triggered || restored then .ordinary
  else if scheduleAuthorised then .authorisedSchedule else .daily

/-- Art. 4(3)-(4). A qualifying drawdown never switches off reporting. -/
theorem stress_still_triggers (c : Calculation) (use expected : Bool)
    (h : c.position use = .stressDrawdown) : c.trigger expected = true := by
  unfold Calculation.position at h
  split at h
  · contradiction
  · rename_i hbelow
    have low : c.buffer < c.requirement := Rat.not_le.mp hbelow
    simp [Calculation.trigger, low]

/-- Art. 4(4). Expected breaches trigger action before any shortfall is observed. -/
theorem anticipation (c : Calculation) : c.trigger true = true := rfl

/-- Art. 17(5). The EBA's report to the Commission must address technical
    suitability, the listed possible detriments and whether to change the mechanism.
    In adverse cases the text says the EBA should also recommend alternatives
    and evaluate their impact. Keep this separate from the bank's own calculation. -/
structure UnwindReport where
  sent : Date
  assessedSuitability : Bool
  assessedBusinessAndRisk : Bool
  assessedMarkets : Bool
  assessedEconomy : Bool
  assessedMonetaryTransmission : Bool
  assessedChange : Bool
  adverseFinding : Bool
  alternativesRecommended : Bool
  alternativesEvaluated : Bool
  deriving Repr

/-- Art. 17(5). Check the report against both the mandatory coverage and the
    conditional recommendation. The Commission must take it into account when
    preparing any further delegated act under CRR Art. 460. -/
def UnwindReport.followsProvision (r : UnwindReport) (furtherDelegatedAct reportConsidered : Bool) : Bool :=
  decide (r.sent ≤ Date.mk 2020 11 19) && r.assessedSuitability && r.assessedBusinessAndRisk &&
    r.assessedMarkets && r.assessedEconomy && r.assessedMonetaryTransmission && r.assessedChange &&
    (!r.adverseFinding || (r.alternativesRecommended && r.alternativesEvaluated)) &&
    (!furtherDelegatedAct || reportConsidered)

/-- Arts. 4(6), 17, 20, 24-25, 32-33. Each line in the cash-flow ledger has
    already been checked for currency and bucket matching. Other gross outflows,
    and the amounts supplied to the cap formula, use 1/10000 cent units. For
    consolidated data, first check each specialist with acceptsOnConsolidation.
    The input flag records reconciliation across liquid assets and both sides of
    the cash-flow ledger. -/
structure Portfolio where
  current : Stock
  transactions : List Unwind := []
  retail : List RetailOutflows.Slice := []
  otherGross : Nat := 0
  inflows : Inflows := {}
  reconciledWithoutDuplicates : Bool
  deriving Repr

/-- Arts. 4(1), (6), 17, 20, 24-25, 33 and Annexes I-II. The net requirement
    is in sixtieths of 1/10000 cent. Reject invalid unwind or retail choices and
    unverified reconciliation. Compare the exact outputs of the two Annexes. -/
def Portfolio.calculate (p : Portfolio) (day : Date) : Option Calculation := do
  guard (Date.mk 2022 7 8 ≤ day ∧ p.reconciledWithoutDuplicates = true)
  let buffer ← computedBufferCents p.current p.transactions
  let retail ← RetailOutflows.outflows day p.retail
  let net := p.inflows.net60 (p.otherGross + retail)
  return ⟨buffer, (net : Rat) / 600000⟩

end EuLaw.Banking.LiquidityCoverage
