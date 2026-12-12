import EuLawLean.Competition.BlockExemptions

/-!
# Technology transfer agreements under Regulation (EU) 2026/877

Original OJ text of 16 April 2026, published on 21 April, CELEX 32026R0877. CELLAR
lists no later consolidation or amending act as at 12 December 2026.
Source:
<https://eur-lex.europa.eu/eli/reg/2026/877/oj>. The Commission's Technology Transfer
Guidelines, especially paragraphs 107, 111 to 120, 155 and 171 to 176, illustrate the rules
<https://eur-lex.europa.eu/eli/C/2026/2323/oj>.

The existing agreement model supplies the material scope, hardcore restrictions and
excluded clauses. This module derives the market inputs from sales evidence and tests
the applicable protection on a date. At this entry point the dated sales evidence and the
list of rights supply the share histories and rights status of the underlying agreement.
An assessment of one geographic product market requires the product-market evidence
and every applicable technology-market test for that product. Each threshold history has
its own grace period. For a licence covering separate product markets, supply named scopes
and read the result for each. The single-scope interface checks all its rows together. The definition of each market, the counterfactual competitive
relationship, connected undertakings, representativeness and findings about the clauses
are inputs. The result concerns this block exemption and the Art. 10 transition.
An individual assessment under Article 101 TFEU is outside the model.
-/

namespace EuLaw.Competition.TechnologyTransfer

open EuLaw.Time
open EuLaw.Competition.BlockExemptions
open TechTransfer

/-- Art. 1(2)(e) and Art. 8(c). One controlled undertaking's sales outside the
    party's own sales figure. The number of holders of the listed powers includes the
    party to which the share is allocated. The connecting rights are findings. -/
structure JointSales where
  sales : Nat
  controllers : Nat
  deriving Repr

/-- Art. 8(c). Split a jointly controlled undertaking's share equally. Keep fractions
    until after combining the parties' shares and calculating any three-year average. -/
def JointSales.allocation (j : JointSales) : Option Rat :=
  if j.controllers == 0 then none else some ((j.sales : Rat) / j.controllers)

/-- Art. 8(a),(c),(d). Party and market sales use consistent units. Direct sales include
    the relevant connected undertakings, excluding the separately apportioned holdings. -/
structure Sales where
  direct : Nat
  market : Nat
  joint : List JointSales := []
  deriving Repr

/-- Art. 8(d), Guidelines paras. 112 to 118. For a technology market use sales by the
    holder and all its licensees incorporating its technology in that geographic product
    market. The denominator includes all competing products. Supply distinct sales once.
    For a product market use the party's own sales of all competing products instead. -/
def technologySales (holder : Nat) (licensees : List Nat) (market : Nat) : Sales :=
  ⟨holder + licensees.sum, market, []⟩

/-- Art. 8(a),(c),(d). Exact share in basis points. A known zero of sales in an
    established market gives zero (Guidelines para. 114). Missing or inconsistent denominators cannot do so. -/
def Sales.share (s : Sales) : Option Rat := do
  let allocations ← s.joint.mapM JointSales.allocation
  let attributed := (s.direct : Rat) + allocations.sum
  if s.market == 0 || (s.market : Rat) < attributed then none
  else some (10000 * attributed / s.market)

/-- Art. 8(a). Estimates must already be found reliable. The estimate is a substitute
    when value data are unavailable. An inconsistent supplied value does not authorise
    replacing it with a more favourable estimate. -/
structure Evidence where
  value : Option Sales := none
  reliableEstimate : Option Sales := none
  deriving Repr

/-- Art. 8(a). Market sales value has priority over reliable volume or other estimates. -/
def Evidence.share (e : Evidence) : Option Rat :=
  (e.value.orElse fun _ => e.reliableEstimate).bind Sales.share

/-- Art. 3 and Art. 8. Separate sales evidence for both parties in one relevant market. -/
structure Parties where
  licensor : Evidence
  licensee : Evidence
  deriving Repr

/-- Art. 8(b). Usually the preceding calendar year's sales. If unrepresentative, the
    three consecutive preceding calendar years, listed oldest first. -/
inductive ReferenceYears where
  | preceding (year : Parties)
  | three (oldest middle latest : Parties)
  deriving Repr

/-- Art. 8(b). The three-year alternative averages each party's annual shares with
    equal weights, even when total annual market sales differ. -/
def ReferenceYears.share (years : ReferenceYears) (party : Parties → Evidence) : Option Rat := do
  match years with
  | .preceding year => (party year).share
  | .three oldest middle latest =>
    let x ← (party oldest).share
    let y ← (party middle).share
    let z ← (party latest).share
    return (x + y + z) / 3

/-- Art. 3(1),(2) and Art. 8(b). Combine the exact shares of competitors. Both
    non-competitors must pass separately, so use the larger of their two shares after
    averaging each party. Round up once for comparison with whole-basis-point ceilings. -/
def ReferenceYears.thresholdInput (years : ReferenceYears) (competitors : Bool) : Option Nat := do
  let a ← years.share Parties.licensor
  let b ← years.share Parties.licensee
  let relevant := if competitors then a + b else max a b
  return relevant.ceil.toNat

/-- Art. 3 and Art. 8(b),(e). The rows are the tests needed for one geographic product
    market, starting in the first
    assessment year under the applicable threshold (at conclusion if unchanged). When
    the parties become competitors apply the 20% test at the change (Guidelines para. 111).
    Sales used for an assessment year precede that year. -/
structure MarketHistory where
  firstAssessmentYear : Nat
  markets : List (List ReferenceYears)
  deriving Repr

/-- Art. 3 and Art. 8. Missing markets, missing years, stale observations and unusable
    evidence give no numerical decision. Earlier years cannot silently be discarded. -/
def MarketHistory.rows (h : MarketHistory) (year : Nat) (competitors : Bool) :
    Option (List (List Nat)) := do
  if h.markets.isEmpty || year < h.firstAssessmentYear ||
      !h.markets.all (fun m => h.firstAssessmentYear + m.length == year + 1) then none
  else h.markets.mapM (fun m => m.mapM (fun y => y.thresholdInput competitors))

/-- Art. 3 and Art. 8(d)-(e), Guidelines paras. 107 and 117. Identify one geographic
    product market and its required tests. Each applicable technology row concerns rights
    used in products sold in this market. Its first excess is tracked separately. -/
structure ProductMarket where
  name : String
  firstAssessmentYear : Nat
  product : List ReferenceYears
  technologies : List (List ReferenceYears)
  deriving Repr

/-- Art. 3 and Art. 8. The product test and all relevant technology tests for this product
    must pass. An empty product row leaves the evidence incomplete. -/
def ProductMarket.history (m : ProductMarket) : MarketHistory :=
  ⟨m.firstAssessmentYear, m.product :: m.technologies⟩

/-- Art. 2(2). The technology rights at the date of assessment. Disclosure caused by
    the licensee preserves the exemption for the agreement's remaining duration. -/
inductive RightState where
  | protectedRight | secretKnowHow | knowHowMadePublicByLicensee | expiredInvalidOrPublic
  deriving BEq, Repr

/-- Art. 2(2). At least one licensed technology right still supports the exemption.
    The agreement's own duration is checked separately (Guidelines paras. 93 and 94). -/
def rightsSubsist (rights : List RightState) : Bool :=
  rights.any (· != .expiredInvalidOrPublic)

/-- Art. 6(1),(2). An actual Commission or national decision with its effective date.
    For a national decision both the distinct market and territorial reach must be found. -/
inductive Withdrawal where
  | commission (effectiveFrom : Date)
  | national (effectiveFrom : Date) (distinctMarket assessedTerritoryAffected : Bool)
  deriving Repr

/-- Art. 6. The incompatible effects must be found in the decision's territory.
    Foreclosure of technology owners or potential licensees are illustrative grounds.
    The decision has prospective effect (Guidelines para. 172). -/
def Withdrawal.applies (w : Withdrawal) (day : Date) (incompatibleEffects : Bool) : Bool :=
  incompatibleEffects && match w with
    | .commission d => decide (d ≤ day)
    | .national d distinct affected => decide (d ≤ day) && distinct && affected

/-- Art. 7. A Commission regulation targeting specific restraints on a market with
    parallel networks of similar agreements. The scope finding concerns this agreement. -/
structure Disapplication where
  networkCoverageBP : Nat
  adopted : Date
  applicableFrom : Date
  targetedRestraintInMarket : Bool
  deriving Repr

/-- Art. 7(1),(2). More than half the market, a minimum of six months between adoption
    and application, and actual application on the assessment date. -/
def Disapplication.applies (r : Disapplication) (day : Date) : Bool :=
  r.targetedRestraintInMarket && decide (r.networkCoverageBP ≤ 10000) &&
    disapplicationLawful r.networkCoverageBP r.adopted r.applicableFrom && decide (r.applicableFrom ≤ day)

/-- Art. 2, Art. 5, Art. 6, Art. 7 and Art. 10. Grounds for protection are distinguished
    from unavailable evidence and from the need for individual assessment. -/
inductive Result where
  | outsidePeriod | outsideArticle101_1 | noBlockExemption | insufficientEvidence
  | ordinary | remainder (excludedClauses : Nat) | transitional | currentOrTransitional
  | variesByProductMarket
  deriving BEq, DecidableEq, Repr

/-- Art. 2(1),(2), Arts. 6, 7 and 10. Prior-law compliance is assessed on 30 April
    2026. A withdrawal or disapplication must be in effect for the area and agreement. -/
structure Case where
  agreement : Agreement
  restrictsUnderArticle101_1 : Bool
  licensedRights : List RightState
  /-- Single-scope input when no named product markets are supplied. -/
  history : MarketHistory := ⟨0, []⟩
  inForce30Apr2026 : Bool := false
  met316On30Apr2026 : Bool := false
  withdrawal : Option Withdrawal := none
  incompatibleEffectsInDecisionTerritory : Bool := false
  disapplication : Option Disapplication := none
  /-- Alternative to the single-scope history for agreements covering multiple product markets.
      All other findings in this case, including the reach of any intervention, must apply
      to each named market. Assess separate cases where those findings differ. -/
  productMarkets : List ProductMarket := []
  deriving Repr

/-- Art. 2 with Arts. 3 to 11. Assess a live agreement on a date. Where evidence for
    current shares is unavailable but grandfathering is established, protection is known
    without classifying it as ordinary or transitional. An intervention can still remove
    ordinary protection. Absence of the safe harbour leaves Article 101 assessment open. -/
private def Case.assessHistory (c : Case) (history : MarketHistory) (day : Date) : Result := Id.run do
  if !BER.ttber2026_877.inForce day then return .outsidePeriod
  if !c.agreement.agreementInForce then return .noBlockExemption
  if !c.restrictsUnderArticle101_1 then return .outsideArticle101_1
  let a := { c.agreement with rightsSubsist := rightsSubsist c.licensedRights }
  let legacy := a.transitional day c.inForce30Apr2026 c.met316On30Apr2026
  -- An Art. 7 regulation excludes these agreements from this Regulation in its specified market.
  if c.disapplication.any (fun r => r.applies day) then return .noBlockExemption
  let withdrawn := c.withdrawal.any (fun w => w.applies day c.incompatibleEffectsInDecisionTerritory)
  if !a.eligibleAsideFromShares then
    return if legacy then .transitional else .noBlockExemption
  let some rows := history.rows day.year a.competitorsNow
    | if withdrawn && !legacy then return .noBlockExemption
      return if legacy && !withdrawn then .currentOrTransitional else .insufficientEvidence
  let tested := { a with combinedShares := rows, individualShares := rows }
  if !tested.exempt then return if legacy then .transitional else .noBlockExemption
  if withdrawn then return .noBlockExemption
  if tested.severedCount == 0 then return .ordinary else return .remainder tested.severedCount

/-- Art. 3 and Art. 8, Guidelines para. 107. A licence may retain its block exemption
    on one product market after losing it on another. Keep the results in input order,
    with one name identifying each geographic product market. -/
def Case.outcomesByProductMarket (c : Case) (day : Date) : List (String × Result) :=
  c.productMarkets.map (fun m => (m.name, c.assessHistory m.history day))

/-- Arts. 2-11, Guidelines para. 107. For a single supplied scope, assess all applicable
    market tests. For named product markets return their common result, or expose a
    difference via `outcomesByProductMarket`. Give each named scope a distinct label. -/
def Case.assess (c : Case) (day : Date) : Result :=
  match c.outcomesByProductMarket day with
  | [] => c.assessHistory c.history day
  | (_, first) :: rest =>
    if rest.all (fun (_, outcome) => outcome == first) then first else .variesByProductMarket

/-- Art. 3 and Art. 8(e), Guidelines para. 107. Adding another product market cannot
    change a previously listed market's result or consume its grace period. -/
theorem product_market_outcomes_append (c : Case) (day : Date) (first more : List ProductMarket) :
    ({ c with productMarkets := first ++ more } : Case).outcomesByProductMarket day =
      ({ c with productMarkets := first } : Case).outcomesByProductMarket day ++
      ({ c with productMarkets := more } : Case).outcomesByProductMarket day := by
  simp only [Case.outcomesByProductMarket, List.map_append]
  rfl

/-- Art. 2(3). For purchases by the licensee or ancillary IP/know-how transfers to
    it, coverage extends only to the part directly related to producing or selling the
    contract products. The clause itself must survive the Arts. 4 and 5 analysis. When
    market results differ, apply this test to the outcome for the market concerned. -/
def ancillaryUnderArticle2 (outcome : Result) (directlyRelated clauseItselfCovered : Bool) : Bool :=
  match outcome with
  | .ordinary | .remainder _ => directlyRelated && clauseItselfCovered
  | _ => false

/-- Art. 5, Guidelines para. 155. No amount of market-share headroom can save an
    agreement with at least one excluded clause that cannot be severed from the rest. -/
theorem inseparable_loses_exemption (a : Agreement) (excluded : a.severedCount ≠ 0)
    (inseparable : a.excludedClausesSeverable = false) : a.exempt = false := by
  simp [Agreement.exempt, Agreement.eligibleAsideFromShares, excluded, inseparable]

/-- Art. 8(a). Once sales value is available, changing the alternative estimate cannot
    affect the market share. -/
theorem value_has_priority (s : Sales) (x y : Option Sales) :
    (Evidence.mk (some s) x).share = (Evidence.mk (some s) y).share := rfl

/-- Art. 8(e), Guidelines para. 120, Example 2. A share initially at or below the
    ceiling followed by persistent excess remains protected for the first above-threshold
    assessment and three further years. The next assessment falls outside the grace. -/
theorem end_of_grace (t initial high : Nat) (start : initial ≤ t) (excess : t < high) :
    marketsWithin t [[initial, high, high, high, high]] = true ∧
    marketsWithin t [[initial, high, high, high, high, high]] = false := by
  simp [marketsWithin, withinThreshold, List.findIdx?, List.findIdx?.go, start,
    Nat.not_lt.mpr start, excess, Nat.not_le.mpr excess]

/-- Art. 6(2). Even a decision in force finding incompatible effects cannot withdraw
    protection for an agreement assessed outside its affected territory. -/
theorem national_withdrawal_territorial (effective day : Date) (distinct effects : Bool) :
    (Withdrawal.national effective distinct false).applies day effects = false := by
  simp [Withdrawal.applies]

/-- Art. 7(1),(2). Effective disapplication implies a strictly greater than 50% network
    and an application date at least six months after adoption. -/
theorem disapplication_limits (r : Disapplication) (day : Date) (h : r.applies day = true) :
    5000 < r.networkCoverageBP ∧ r.adopted.addMonths 6 ≤ r.applicableFrom := by
  simp [Disapplication.applies, disapplicationLawful] at h
  exact h.1.2

end EuLaw.Competition.TechnologyTransfer
