/-!
# Union certification of carbon removals: quantification and additionality

Regulation (EU) 2024/3012, OJ L of 6 December 2024, CELEX 32024R3012.
<https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng>
English text checked on 12 December 2026. Corrigenda (01) to (04) concern other languages.

The inputs are signed quantities of CO2 equivalent, in thousandths of a metric tonne
(kg CO2e). A net removal is negative. Expressing the formula in the same fixed unit on
both sides preserves signs, differences and the strict test against zero. No rounding
to whole units precedes that test. Use verified, conservatively adjusted values, with
the gases converted to CO2e individually. Physical measurements, statistical estimates,
inventory boundaries and the allocation of joint costs come from the applicable method.
-/

namespace EuLaw.Climate.CarbonRemovals

/-- Art. 2(19), (20), (22), (23) and Art. 12(4). The four unit classes remain distinct. -/
inductive Kind where
  | permanent | sequestration | product | soil
  deriving DecidableEq, Repr

/-- Art. 2(9)-(11), Art. 4(2). Only two classes arise from carbon farming. -/
def Kind.isFarming : Kind → Bool
  | .sequestration | .soil => true
  | .permanent | .product => false

/-- Art. 4(1), (2)(a), (5), (6). Baseline and activity are signed carbon balances.
Associated direct and indirect lifecycle increases include indirect land use change.
A saving elsewhere cannot be entered as a negative cost (recital 15). -/
structure Removal where
  baseline : Int
  activity : Int
  associated : Nat
  deriving Repr

/-- Art. 4(1), (2)(a) and (5). Keep a non-positive result visible for assessment. -/
def Removal.net (r : Removal) : Int := r.baseline - r.activity - r.associated

/-- Art. 4(1), (2)(a), (5). A strict gain requires an improvement over the baseline
large enough to cover every attributable increase. -/
theorem positive_iff (r : Removal) :
    0 < r.net ↔ r.activity + r.associated < r.baseline := by
  unfold Removal.net
  omega

/-- Art. 4(1), (5). Increasing the lifecycle burden cannot increase the benefit. -/
theorem cost_monotone (r : Removal) {c : Nat} (h : r.associated ≤ c) :
    ({r with associated := c} : Removal).net ≤ r.net := by
  simp only [Removal.net]
  omega

/-- Art. 4(2), (3), (6). Farm quantities retain the gas breakdown. Identify
other gases within the methodology rather than netting them into a single entry. -/
structure Gases where
  co2 : Int := 0
  methane : Int := 0
  nitrousOxide : Int := 0
  other : List (String × Int) := []
  deriving Repr

/-- Art. 4(3), (6). Add amounts already expressed in the same CO2e units. -/
def Gases.total (g : Gases) : Int :=
  g.co2 + g.methane + g.nitrousOxide + (g.other.map Prod.snd).sum

/-- Art. 4(2)(a)(iii), (b)(v) and recital 15. For lifecycle costs supply only
attributable increases, pre-screened by source. Reject a negative gas component
even if another gas masks the saving in the total. Benefits for agricultural soils
are handled separately in the soil comparison. -/
def Gases.increasesOnly (g : Gases) : Bool :=
  0 ≤ g.co2 && 0 ≤ g.methane && 0 ≤ g.nitrousOxide && g.other.all (fun e => 0 ≤ e.2)

/-- Art. 4(2)-(4). The same gas can appear in the baseline and in the activity. -/
structure Comparison where
  baseline : Gases
  activity : Gases
  deriving Repr

/-- Art. 4(2). Positive for decreased emissions or greater net removals. -/
def Comparison.gain (q : Comparison) : Int := q.baseline.total - q.activity.total

/-- Art. 4(2)(b), (3), (6). LSE is the soil pools in Annex I B(e)-(f) of
Regulation 2018/841, ASE is IPCC agriculture 3.D. In a soil-only calculation
both changes enter with their own signs, without truncating an adverse one. -/
structure Soil where
  land : Comparison
  agricultural : Comparison
  deriving Repr

/-- Art. 4(2)(b). Quantification before the separate Art. 2(2)-(3) scope test. -/
def Soil.net (s : Soil) (associated : Nat) : Int :=
  s.land.gain + s.agricultural.gain - associated

/-- Art. 2(2)-(3). An agricultural saving on its own does not qualify if
the activity as a whole neither reduces soil carbon emissions nor increases
removals in biogenic carbon pools. Assess both on the applicable boundaries. -/
def Soil.withinScope (s : Soil) (biogenicRemovals : Comparison) : Bool :=
  0 < s.land.gain || 0 < biogenicRemovals.gain

/-- Art. 4(2)-(4). Separate quantities for a temporary removal activity. The
removals input excludes the additional soil emissions dealt with in paragraph 4.
The two shares are the method's partition of attributable increases, excluding
those same soil increases. Use zero for a share allocated to no benefit. -/
structure Farming where
  removals : Comparison
  soil : Soil
  lifecycle : Gases
  shareForRemovals : Nat
  shareForSoil : Nat
  deriving Repr

/-- Art. 4(4), first subparagraph. Increased LULUCF soil emissions enter CRtotal.
Increased agricultural soil emissions enter GHGassociated. A reduction in either
does not inflate this removal benefit. -/
def Farming.account (f : Farming) : Removal where
  baseline := f.removals.baseline.total
  activity := f.removals.activity.total + (-f.soil.land.gain).toNat
  associated := f.shareForRemovals + (-f.soil.agricultural.gain).toNat

/-- Art. 4(4), second subparagraph. Decreases are reported in the soil
benefit only. Any increases have already been charged to the removal account. -/
def Farming.soilNet (f : Farming) : Int :=
  (f.soil.land.gain.toNat : Int) + f.soil.agricultural.gain.toNat - f.shareForSoil

/-- Art. 4(4), final subparagraph. Check the arithmetic of the method's split.
Without a soil decrease the removal account must carry the entire lifecycle cost.
The choice of weights in a joint activity is a methodology input. -/
def Farming.balanced (f : Farming) : Bool :=
  f.lifecycle.increasesOnly && decide ((f.shareForRemovals : Int) + f.shareForSoil = f.lifecycle.total ∧
    (f.shareForSoil = 0 ∨ 0 < f.soil.land.gain ∨ 0 < f.soil.agricultural.gain))

/-- Art. 4(2)-(4). No soil change or shared cost is counted twice or lost,
even when the two soil components move in opposite directions. -/
theorem farming_conservation (f : Farming) (h : f.balanced = true) :
    f.account.net + f.soilNet =
      f.removals.gain + f.soil.land.gain + f.soil.agricultural.gain - f.lifecycle.total := by
  simp only [Farming.balanced, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Removal.net, Farming.account, Farming.soilNet, Comparison.gain] at *
  omega

/-- Art. 4(4). With no decrease in either soil category a temporary removal
cannot generate a positive separate soil benefit. -/
theorem no_soil_credit_from_increases (f : Farming) (l : f.soil.land.gain ≤ 0)
    (a : f.soil.agricultural.gain ≤ 0) : f.soilNet ≤ 0 := by
  unfold Farming.soilNet
  omega

/-- Art. 2(19)-(23) and Art. 4(1)-(6). One requested class of certified result.
A joint activity can support two distinct assessments with the same accounts. -/
inductive Claim where
  | permanent (r : Removal)
  | product (r : Removal)
  | sequestration (f : Farming)
  | jointSoil (f : Farming)
  | soilOnly (s : Soil) (biogenicRemovals : Comparison) (associated : Gases)
  deriving Repr

/-- Art. 2(19)-(23). The two soil calculations lead to the same class of unit. -/
def Claim.kind : Claim → Kind
  | .permanent _ => .permanent
  | .product _ => .product
  | .sequestration _ => .sequestration
  | .jointSoil _ | .soilOnly .. => .soil

/-- Art. 2(2)-(3) and Art. 4(1)-(6). Reject inconsistent accounts or an
inapplicable soil route. Paragraph 4 presupposes a temporary removal, represented
by a negative actual removal balance before attributing additional soil emissions.
A valid calculation may still yield a loss. -/
def Claim.net : Claim → Option Int
  | .permanent r | .product r => some r.net
  | .sequestration f =>
    if f.balanced && f.removals.activity.total < 0 then some f.account.net else none
  | .jointSoil f =>
    if f.balanced && f.removals.activity.total < 0 && f.soil.withinScope f.removals then
      some f.soilNet
    else none
  | .soilOnly s biogenic cost =>
    if s.withinScope biogenic && cost.increasesOnly then some (s.net cost.total.toNat) else none

/-- Art. 4(4). A soil-only project cannot shift rising emissions into a
fictitious removal account to increase the soil benefit. -/
theorem joint_needs_removal (f : Farming) (h : 0 ≤ f.removals.activity.total) :
    (Claim.jointSoil f).net = none := by
  simp [Claim.net, Int.not_lt.mpr h]

/-- Art. 4(1), (2), (5). Exactly zero is insufficient, even with a valid computation. -/
def Claim.positive (c : Claim) : Bool := c.net.any fun amount => decide (0 < amount)

/-- Art. 4(8)-(11). The specific route requires justification by the methodology,
and a new baseline at each activity period unless that method provides otherwise. -/
inductive Baseline where
  | standardised (representative commissionMethod : Bool)
  | specific (justified updatedAtStart methodException : Bool)
  deriving Repr

/-- Art. 4(8)-(11). Representativeness includes comparable circumstances,
geographical context and local pedoclimatic and regulatory conditions. -/
def Baseline.valid : Baseline → Bool
  | .standardised representative established => representative && established
  | .specific justified updated exception => justified && (updated || exception)

/-- Art. 5(1)-(2). A valid standardised baseline establishes additionality.
For a specific one, both tests must be demonstrated under the applicable method. -/
def Baseline.additional (b : Baseline) (beyondStatutory needsIncentive : Bool) : Bool :=
  b.valid && match b with
    | .standardised .. => true
    | .specific .. => beyondStatutory && needsIncentive

/-- Art. 5(2). A standardised baseline dispenses with the individual tests. -/
theorem standard_additional (legal financial : Bool) :
    (Baseline.standardised true true).additional legal financial = true := by rfl

/-- Art. 5(1)-(2). A methodology exception to updating a specific baseline
does not waive the additionality tests. -/
theorem specific_needs_both (j u e l f : Bool)
    (h : (Baseline.specific j u e).additional l f = true) : l = true ∧ f = true := by
  simp only [Baseline.additional, Bool.and_eq_true] at h
  exact h.2

end EuLaw.Climate.CarbonRemovals
