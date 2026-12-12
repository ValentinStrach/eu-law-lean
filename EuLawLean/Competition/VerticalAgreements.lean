import EuLawLean.Competition.BlockExemptions

/-!
# Vertical agreements under Commission Regulation (EU) 2022/720

Source <https://eur-lex.europa.eu/eli/reg/2022/720/2024-02-11/eng>, consolidated
02022R0720-20240211 including Regulation 2024/323. See also the Vertical Guidelines,
OJ C 248, 30 June 2022, p. 28 on information exchange in dual distribution
(<https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A52022XC0630%2801%29#page=28>).

Use the agreement, restrictions, severable obligations and grace periods of
`BlockExemptions.Vertical`. Here we derive the amounts used there and distinguish a covered
agreement from a covered exchange of information. The parties' vertical relationship, scope
of the relevant markets, links between undertakings, competitive effects, reliable estimates
and legally effective decisions are findings. A failure to qualify for the block exemption
leaves individual assessment under Art. 101 TFEU open.

Art. 6 incorporates Art. 29 of Regulation 1/2003
(<https://eur-lex.europa.eu/eli/reg/2003/1/2009-07-01/eng>). For Art. 7 see Art. 1a of
Regulation 19/65/EEC (<https://eur-lex.europa.eu/eli/reg/1965/19/2004-05-01/eng>).
-/

namespace EuLaw.Competition.BlockExemptions.Vertical

open EuLaw.Time

/-! ## Sales and purchases under Arts. 3 and 8 -/

/-- Art. 1(2)(e) and Art. 8(e). Count each jointly controlled undertaking once. Its
    relevant sales or purchases are allocated equally among all holders of the rights
    or powers, including relevant third parties. The other holders exclude the assessed party. -/
structure JointActivity where
  amount : Nat
  otherHolders : Nat
  deriving Repr

/-- Art. 8(a), (c) and (e). Amounts are comparable values in cents, or comparable
    units for an estimate. The direct amount includes connected undertakings' activity
    other than the separately listed joint amounts and deliveries for resale. The market
    total already includes all relevant supplies or purchases. -/
structure MarketData where
  direct : Nat
  toIntegratedDistributorsForResale : Nat := 0
  joint : List JointActivity := []
  totalMarket : Nat
  deriving Repr

/-- Art. 8(e). The accumulator is a numerator and a positive denominator. Add a joint
    allocation without rounding it to a whole cent or unit. -/
def addAllocation (acc : Nat × Nat) (j : JointActivity) : Nat × Nat :=
  (acc.1 * (j.otherHolders + 1) + j.amount * acc.2, acc.2 * (j.otherHolders + 1))

/-- Art. 3(1) and Art. 8(a), (c). The supplier adds internal deliveries for resale.
    The buyer uses purchases on the buying market. -/
inductive MarketSide where
  | supplier
  | buyer
  deriving Repr, DecidableEq

/-- Arts. 3 and 8. Round *up* once to a basis point for the threshold comparison.
    The result is a decision input, not a quoted market share. -/
def upperBasisPoints (part total : Nat) : Nat :=
  (part * 10000 + total - 1) / total

/-- Arts. 3 and 8. A positive denominator and upward rounding preserve the exact
    inclusive 30 percent test even when the excess is less than one basis point. -/
theorem upperBasisPoints_le_iff (part total : Nat) (h : 0 < total) :
    upperBasisPoints part total ≤ 3000 ↔ part * 10 ≤ total * 3 := by
  unfold upperBasisPoints
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul h]
  omega

/-- Art. 8(a), (c), (e). Reject an empty denominator or a share above 100 percent.
    Inputs for the buyer omit the supplier's deliveries. -/
def MarketData.basisPoints (m : MarketData) (side : MarketSide) : Option Nat :=
  let integrated := if side == .supplier then m.toIntegratedDistributorsForResale else 0
  let (num, den) := m.joint.foldl addAllocation (m.direct + integrated, 1)
  let total := m.totalMarket * den
  if total = 0 ∨ total < num ∨ m.joint.any (·.otherHolders == 0) then none
  else some (upperBasisPoints num total)

/-- Art. 8(a) and (b). A record for one calendar year. Use an estimate based on other
    reliable information only where market value data are unavailable. -/
structure MarketYear where
  values : Option MarketData := none
  reliableEstimate : Option MarketData := none
  deriving Repr

/-- Art. 8(a). Invalid reported values do not justify substituting a favourable estimate. -/
def MarketYear.share (y : MarketYear) (side : MarketSide) : Option Nat :=
  (y.values.orElse (fun _ => y.reliableEstimate)).bind (·.basisPoints side)

/-- Art. 8(a). Published values take priority over any alternative estimate. -/
theorem value_precedence (m : MarketData) (alt : Option MarketData) (s : MarketSide) :
    (MarketYear.mk (some m) alt).share s = m.basisPoints s := rfl

/-- Arts. 3 and 8(b), (d). Consecutive calendar years, oldest first, ending in the
    preceding calendar year. Missing measurements prevent a determination. The common
    grace rule in `Agreement.sharesOk` is applied to the resulting history. -/
def marketHistory (side : MarketSide) (years : List MarketYear) : Option (List Nat) :=
  if years.isEmpty then none else years.mapM (·.share side)

/-- Art. 3(1) and (2). Build the two histories for the contracting parties and both
    histories of each intermediate buyer-reseller. Preserve all non-share findings. -/
def Agreement.withMarketData (a : Agreement) (sales purchases : List MarketYear)
    (middle : List (List MarketYear × List MarketYear) := []) : Option Agreement := do
  let seller ← marketHistory .supplier sales
  let buyer ← marketHistory .buyer purchases
  let intermediates ← middle.mapM fun (buys, sells) => do
    let b ← marketHistory .buyer buys
    let s ← marketHistory .supplier sells
    return (b, s)
  return { a with supplierShares := seller, buyerShares := buyer, intermediates }

/-! ## Turnover of members of a retail association -/

/-- Art. 9(1). Ledger for a single association member and its connected undertakings.
    Each receipt covers goods or services supplied by one group undertaking. The amount
    is net of taxes and duties, in cents. -/
structure Receipt where
  netCents : Nat
  customerInGroup : Bool
  deriving Repr

/-- Art. 9(1). Disregard internal dealings, including those between affiliates. -/
def groupTurnover (receipts : List Receipt) : Nat :=
  (receipts.filter (fun r => !r.customerInGroup)).map (·.netCents) |>.sum

/-- Art. 9(1). Internal sales cannot increase the turnover relevant to Art. 2(2). -/
theorem internal_dealing_irrelevant (amount : Nat) (rs : List Receipt) :
    groupTurnover (⟨amount, true⟩ :: rs) = groupTurnover rs := rfl

/-- Art. 2(2) and Art. 9. Round the annual total up to whole euros for comparison with
    integer ceilings. Unlike rounding individual receipts this preserves both ceilings. -/
def turnoverEuros (receipts : List Receipt) : Nat := (groupTurnover receipts + 99) / 100

/-- Art. 9. One cent above either ceiling exceeds it. -/
theorem turnover_limit_iff (rs : List Receipt) (limit : Nat) :
    turnoverEuros rs ≤ limit ↔ groupTurnover rs ≤ 100 * limit := by
  unfold turnoverEuros
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul (by decide : 0 < 100)]
  omega

/-- Art. 2(2) and Art. 9(1), (2). One complete history for each member, through the
    previous financial year. Missing histories prevent a determination. An empty ledger
    within a known year records zero turnover. -/
def associationFromLedgers (retailersOfGoods : Bool) (members : List (List (List Receipt))) :
    Option Association :=
  if members.isEmpty || members.any (·.isEmpty) then none
  else some ⟨retailersOfGoods, members.map (·.map turnoverEuros)⟩

/-! ## Scope and effect -/

/-- Art. 5 and Vertical Guidelines (2022/C 248/01), para 246. An excluded obligation
    can leave a protected remainder only if it can be severed from that remainder.
    The input concerns all excluded obligations. When no such obligation exists
    severability is immaterial. -/
def Agreement.eligibleRemainder (a : Agreement) (severable : Bool) : Bool :=
  a.exempt && (severable || !a.obligations.any Obligation.excluded)

/-- Art. 5. Even a single inseparable excluded obligation removes the ordinary
    exemption of the remainder without a separate hardcore restriction. -/
theorem inseparable_blocks (a : Agreement) (o : Obligation) (hm : o ∈ a.obligations)
    (he : o.excluded = true) : a.eligibleRemainder false = false := by
  have ha : a.obligations.any Obligation.excluded = true := List.any_eq_true.mpr ⟨o, hm, he⟩
  simp [Agreement.eligibleRemainder, ha]

/-- Art. 2(5). Both findings concern this particular information exchange. -/
structure Exchange where
  directlyRelatedToImplementation : Bool
  necessaryToImproveProductionOrDistribution : Bool
  deriving Repr

/-- Art. 2(4) to (6). In dual distribution check the exchange separately. A failure
    here leaves the assessment of the other terms of the agreement unchanged. -/
def Agreement.dualExchangeCovered (a : Agreement) (x : Exchange)
    (severable := false) : Bool :=
  a.competitors && a.eligibleRemainder severable && x.directlyRelatedToImplementation &&
    x.necessaryToImproveProductionOrDistribution

/-- Art. 2(5). For otherwise exempt competing parties both conditions are necessary
    and together sufficient for coverage of an exchange under the exception. -/
theorem exchange_iff (a : Agreement) (x : Exchange) (hc : a.competitors = true)
    (severable : Bool) (he : a.eligibleRemainder severable = true) :
    a.dualExchangeCovered x severable = true ↔ x.directlyRelatedToImplementation = true ∧
      x.necessaryToImproveProductionOrDistribution = true := by
  simp [Agreement.dualExchangeCovered, hc, he]

/-- Art. 6 and Regulation 1/2003 Art. 29. For a national authority assess the particular
    territory of its Member State where the incompatible effects were found. -/
inductive Authority where
  | commission
  | national (territoryIsDistinctGeographicMarket : Bool)
  deriving DecidableEq, Repr

/-- Art. 6. A power to withdraw requires a finding of effects incompatible with
    Art. 101(3) TFEU. Market concentration alone is insufficient. -/
def mayWithdraw (otherwiseExempt incompatibleEffects : Bool) (authority : Authority) : Bool :=
  otherwiseExempt && incompatibleEffects &&
    match authority with
    | .commission => true
    | .national distinct => distinct

/-- Art. 6(2). National withdrawal is confined to a distinct geographic market. -/
theorem national_requires_distinct (covered effects : Bool) :
    mayWithdraw covered effects (.national false) = false := by
  simp [mayWithdraw]

/-- Art. 7 and Regulation 19/65 Art. 1a. A Commission regulation identifying specific
    restraints and a market. The coverage of parallel networks is in basis points. -/
structure NetworkMeasure where
  coverage : Nat
  adopted : Date
  appliesFrom : Date
  matchesMarketAndRestraint : Bool
  deriving Repr

/-- Art. 7. Check the strict majority and six-month delay on the adopted measure.
    An adopted measure is assumed still in force once applicable. -/
def NetworkMeasure.applies (m : NetworkMeasure) (day : Date) : Bool :=
  m.matchesMarketAndRestraint && disapplicationLawful m.coverage m.adopted m.appliesFrom &&
    decide (m.appliesFrom ≤ day)

/-- Art. 7. Parallel networks covering exactly half the market never suffice. -/
theorem network_half_insufficient (m : NetworkMeasure) (day : Date)
    (h : m.coverage ≤ 5000) : m.applies day = false := by
  simp [NetworkMeasure.applies, disapplicationLawful, Nat.not_lt.mpr h]

/-- Arts. 6 and 7. The individual decision must be effective for the territory and date
    assessed. The network regulation, if any, is tested separately. -/
structure Measures where
  withdrawal : Option Authority := none
  incompatibleEffects : Bool := false
  network : Option NetworkMeasure := none
  deriving Repr

/-- Arts. 2 to 9 and Art. 11. Neither the possibility of withdrawal nor market coverage
    alone ends the exemption. This is the ordinary route, excluding transitional relief. -/
def Agreement.protectedOn (a : Agreement) (day : Date) (m : Measures)
    (severable := false) : Bool :=
  BER.vber2022_720.inForce day && a.eligibleRemainder severable &&
    !(m.withdrawal.any (mayWithdraw true m.incompatibleEffects)) &&
    !(m.network.any (·.applies day))

/-- Art. 10. Only agreements which need the old regime use the transitional route.
    The two facts about Regulation 330/2010 are assessed at 31 May 2022. -/
def Agreement.transitionOnly (a : Agreement) (day : Date)
    (inForceAtCutoff metOldRules : Bool) (severable := false) : Bool :=
  !a.eligibleRemainder severable && transitional inForceAtCutoff metOldRules day

/-- Arts. 10 and 11. The ordinary route and transitional relief are disjoint. -/
theorem no_transition_when_protected (a : Agreement) (day : Date) (m : Measures)
    (severable : Bool) (h : a.protectedOn day m severable = true) (old met : Bool) :
    a.transitionOnly day old met severable = false := by
  simp [Agreement.protectedOn] at h
  simp [Agreement.transitionOnly, h.1.1.2]

end EuLaw.Competition.BlockExemptions.Vertical
