/-!
# Regulation (EU) No 269/2014: ownership and control, Art. 1(i), (j) and Art. 2

Source: consolidated version 02014R0269-20261116 (16 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02014R0269-20261116>). Since Council Regulation
(EU) 2025/2037 of 23 October 2025 (19th package, M111 in the consolidated text) the
Regulation itself defines owning and controlling; before, the definitions were only in the
Council's Best Practices and the Commission's FAQ.

* Art. 1(i): "owning" a legal person, entity or body means being in possession of 50 % or more of
  its proprietary rights, or having a majority interest therein.
* Art. 1(j): "controlling" means, but is not limited to: (i) the right or power to appoint or
  remove a majority of the members of the administrative, management or supervisory body;
  (ii) having appointed, solely by exercising one's voting rights, a majority of those members
  in office during the present and previous financial year; (iii) controlling alone, under an
  agreement with other shareholders or members, a majority of the voting rights; (iv) the right
  to exercise a dominant influence under an agreement with the entity or a provision in its
  memorandum or articles; (v) the de facto power to exercise such dominant influence;
  (vi) the right to use all or part of its assets; (vii) managing it on a unified basis while
  publishing consolidated accounts; (viii) sharing jointly and severally its financial
  liabilities, or guaranteeing them.
* Art. 2(1): all funds and economic resources belonging to, owned, held or controlled by a
  person, entity or body listed in Annex I are frozen.
* Art. 2(2): no funds or economic resources are made available, directly or indirectly, to or
  for the benefit of a listed person.

## Commission guidance

Commission FAQ "Asset freeze and prohibition to make funds or economic resources available"
(consolidated FAQ on Council Regulation 269/2014, last version consulted on the Commission's
finance site; the EU Sanctions Compliance Helpdesk page "Why are ownership and control
important?"):

* Assets of a non-listed entity owned or controlled by a listed person are, in principle, also
  frozen, since they are held or controlled by the listed person; making funds available to
  such an entity is in principle an indirect making available to the listed person, unless it
  can reasonably be determined, case by case, that the funds will not benefit the listed
  person (see `makingAvailableProhibited`).
* Aggregation: where several listed persons each hold a minority stake but together hold 50 %
  or more, their holdings are combined ("you should combine the individual shareholdings of
  each Listed Person to determine whether the 50 % threshold is reached").
* Indirect ownership: ownership passes along a chain in which each link meets the test; the
  shares are not multiplied (a listed person owning 60 % of B, which owns 60 % of C, owns C
  although its economic interest in C is 36 %).
* Control under Art. 1(j) is a case-by-case assessment; an indicator raises a presumption
  that the operator may rebut (`ControlLink.rebutted`).

## The model

An ownership network is a list of holdings (holder, target, share in basis points, 10 000 =
100 %) and a list of control links (controller, target, indicator of Art. 1(j)). The set of
"tainted" persons (listed, or owned or controlled by tainted persons) is computed by iteration
from the listed persons: at each step a person joins if the aggregated share held in it by
tainted persons is at least 5 000 basis points, or a tainted person controls it (unrebutted).
Aggregating over tainted holders, and not only over listed ones, combines the Commission's
aggregation rule with its chain rule.

Fuel: each step that changes the set adds at least one target of some holding or control
link, so `holdings.length + controls.length + 1` steps reach the fixpoint; the theorems below
only use that more steps never remove anyone (`reach_mono_fuel`).

Assumptions:
* "Majority interest" (Art. 1(i), second limb) is not modelled separately; shares are
  proprietary rights in basis points, rounded by the user.
* Holdings and control links are inputs, as established by the operator's due diligence.
* The case-by-case exception of the FAQ for making funds available to an owned or controlled
  entity is an input (`noBenefit`).

Not modelled: the economic-resource test (Art. 1(d), (e)), the assessment of evidence.
-/

namespace EuLaw.Sanctions.Ownership

/-! ## Networks -/

/-- Art. 1(i): the ownership threshold, 50 %, in basis points. -/
def ownershipThreshold : Nat := 5000

/-- A holding of proprietary rights: `holder` holds `share` basis points of `target`. -/
structure Holding where
  holder : Nat
  target : Nat
  /-- In basis points (10 000 = 100 %). -/
  share : Nat
  deriving DecidableEq, Repr

/-- Art. 1(j)(i) to (viii): the indicators of control. -/
inductive ControlIndicator where
  /-- (i) right or power to appoint or remove a majority of the board. -/
  | appointRemoveMajority
  /-- (ii) majority of the board appointed by exercising voting rights alone. -/
  | appointedByVotes
  /-- (iii) majority of voting rights under a shareholders' agreement. -/
  | votingAgreement
  /-- (iv) dominant influence under an agreement or the articles. -/
  | dominantInfluenceRight
  /-- (v) de facto power to exercise a dominant influence. -/
  | dominantInfluenceDeFacto
  /-- (vi) right to use all or part of the assets. -/
  | useOfAssets
  /-- (vii) unified management with consolidated accounts. -/
  | unifiedManagement
  /-- (viii) joint and several liability for, or guarantee of, its financial liabilities. -/
  | liabilitySharing
  deriving DecidableEq, Repr

/-- A control link: `controller` controls `target` on the basis of `indicator`. -/
structure ControlLink where
  controller : Nat
  target : Nat
  indicator : ControlIndicator
  /-- The presumption of control has been rebutted (Commission FAQ, case by case). -/
  rebutted : Bool := false
  deriving DecidableEq, Repr

/-- An ownership and control network, with the persons listed in Annex I. -/
structure Network where
  /-- Persons listed in Annex I (Art. 2, Art. 14(1)). -/
  listed : Nat → Bool
  holdings : List Holding
  controls : List ControlLink := []

/-- The aggregated share of `e` held by persons in `S` (Commission FAQ: aggregation). -/
def heldShare (S : Nat → Bool) (e : Nat) : List Holding → Nat
  | [] => 0
  | h :: hs => (if h.target = e ∧ S h.holder = true then h.share else 0) + heldShare S e hs

/-- `e` is controlled, on an unrebutted indicator, by a person in `S` (Art. 1(j)). -/
def controlledBy (S : Nat → Bool) (e : Nat) : List ControlLink → Bool
  | [] => false
  | c :: cs => (c.target == e && S c.controller && !c.rebutted) || controlledBy S e cs

/-- One step: `e` is tainted if it was, or persons in `S` own (Art. 1(i)) or control
    (Art. 1(j)) it. -/
def step (N : Network) (S : Nat → Bool) (e : Nat) : Bool :=
  S e || decide (ownershipThreshold ≤ heldShare S e N.holdings) || controlledBy S e N.controls

/-- The persons tainted after `k` steps, starting from the listed persons. -/
def reach (N : Network) : Nat → Nat → Bool
  | 0 => N.listed
  | k + 1 => step N (reach N k)

/-- Enough steps to reach the fixpoint. -/
def Network.fuel (N : Network) : Nat := N.holdings.length + N.controls.length + 1

/-- Art. 2(1): the funds and economic resources of `e` are frozen: `e` is listed, or owned or
    controlled, directly or indirectly, by listed persons. -/
def frozen (N : Network) (e : Nat) : Bool := reach N N.fuel e

/-- Art. 2(2) with the Commission FAQ: making funds available to `e` is prohibited if `e` is
    listed; if `e` is only owned or controlled by listed persons, unless it is established
    case by case that the funds will not benefit the listed persons (`noBenefit`). -/
def makingAvailableProhibited (N : Network) (e : Nat) (noBenefit : Bool := false) : Bool :=
  N.listed e || (frozen N e && !noBenefit)

/-- The test without aggregation (for comparison): some single listed person holds 50 %. -/
def singleOwner (N : Network) (e : Nat) : Bool :=
  N.holdings.any (fun h => h.target == e && N.listed h.holder && ownershipThreshold ≤ h.share)

/-! ## Basic lemmas -/

/-- Sets of persons, as Boolean predicates, ordered by inclusion. -/
def Subset (S T : Nat → Bool) : Prop := ∀ x, S x = true → T x = true

theorem heldShare_append (S : Nat → Bool) (e : Nat) (a b : List Holding) :
    heldShare S e (a ++ b) = heldShare S e a + heldShare S e b := by
  induction a with
  | nil => simp [heldShare]
  | cons h t ih => simp only [List.cons_append, heldShare, ih]; omega

theorem heldShare_mono_set {S T : Nat → Bool} (hST : Subset S T) (e : Nat) :
    ∀ hs : List Holding, heldShare S e hs ≤ heldShare T e hs
  | [] => Nat.le_refl _
  | h :: hs => by
    have ih := heldShare_mono_set hST e hs
    simp only [heldShare]
    by_cases h1 : h.target = e ∧ S h.holder = true
    · have h2 : h.target = e ∧ T h.holder = true := ⟨h1.1, hST _ h1.2⟩
      simp only [h1, h2, and_self, ↓reduceIte]; omega
    · simp only [h1, ↓reduceIte]; omega

theorem heldShare_sublist {S : Nat → Bool} {e : Nat} :
    ∀ {l₁ l₂ : List Holding}, l₁.Sublist l₂ → heldShare S e l₁ ≤ heldShare S e l₂
  | _, _, .slnil => Nat.le_refl _
  | _, _, .cons _ h => by
    have := heldShare_sublist (S := S) (e := e) h
    simp only [heldShare]; omega
  | _, _, .cons_cons _ h => by
    have := heldShare_sublist (S := S) (e := e) h
    simp only [heldShare]; omega

theorem controlledBy_mono {S T : Nat → Bool} (hST : Subset S T) (e : Nat) :
    ∀ {l₁ l₂ : List ControlLink}, l₁.Sublist l₂ →
      controlledBy S e l₁ = true → controlledBy T e l₂ = true
  | _, _, .slnil, h => h
  | _, _, .cons c hs, h => by
    simp only [controlledBy, Bool.or_eq_true]
    exact Or.inr (controlledBy_mono hST e hs h)
  | _, _, .cons_cons c hs, h => by
    simp only [controlledBy, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
    rcases h with ⟨⟨h1, h2⟩, h3⟩ | h
    · exact Or.inl ⟨⟨h1, hST _ h2⟩, h3⟩
    · exact Or.inr (controlledBy_mono hST e hs h)

/-- Network `N` is contained in `N'`: fewer listed persons, holdings and control links. -/
def Network.Le (N N' : Network) : Prop :=
  Subset N.listed N'.listed ∧ N.holdings.Sublist N'.holdings ∧ N.controls.Sublist N'.controls

theorem step_mono {N N' : Network} (hN : N.Le N') {S T : Nat → Bool} (hST : Subset S T) :
    Subset (step N S) (step N' T) := by
  intro e h
  simp only [step, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl (hST _ h))
  · refine Or.inl (Or.inr ?_)
    have := heldShare_mono_set hST e N.holdings
    have := heldShare_sublist (S := T) (e := e) hN.2.1
    omega
  · exact Or.inr (controlledBy_mono hST e hN.2.2 h)

theorem step_inflationary (N : Network) (S : Nat → Bool) : Subset S (step N S) := by
  intro e h; simp [step, h]

theorem reach_succ (N : Network) (k : Nat) : Subset (reach N k) (reach N (k + 1)) :=
  step_inflationary N _

/-- More iterations never remove a person. -/
theorem reach_mono_fuel (N : Network) {k k' : Nat} (h : k ≤ k') :
    Subset (reach N k) (reach N k') := by
  induction h with
  | refl => exact fun _ h => h
  | step _ ih => exact fun x hx => reach_succ N _ x (ih x hx)

theorem reach_mono_network {N N' : Network} (hN : N.Le N') :
    ∀ k, Subset (reach N k) (reach N' k)
  | 0 => hN.1
  | k + 1 => step_mono hN (reach_mono_network hN k)

theorem fuel_mono {N N' : Network} (hN : N.Le N') : N.fuel ≤ N'.fuel := by
  have := hN.2.1.length_le; have := hN.2.2.length_le
  simp only [Network.fuel]; omega

theorem frozen_of_reach (N : Network) {k : Nat} (hk : k ≤ N.fuel) {e : Nat}
    (h : reach N k e = true) : frozen N e = true :=
  reach_mono_fuel N hk e h

/-! ## Theorems -/

/-- Art. 2(1): the assets of a listed person are frozen. -/
theorem listed_frozen (N : Network) {e : Nat} (h : N.listed e = true) : frozen N e = true :=
  frozen_of_reach N (Nat.zero_le _) h

/-- Monotonicity: adding holdings or control links, or listing more persons, never unfreezes
    anyone. In particular, owned-or-controlled is monotone in the holdings. -/
theorem frozen_mono {N N' : Network} (hN : N.Le N') {e : Nat} (h : frozen N e = true) :
    frozen N' e = true :=
  reach_mono_fuel N' (fuel_mono hN) e (reach_mono_network hN N.fuel e h)

/-- Monotonicity in the holdings alone: a new holding never unfreezes anyone. -/
theorem frozen_add_holding (N : Network) (h : Holding) {e : Nat} (he : frozen N e = true) :
    frozen { N with holdings := h :: N.holdings } e = true :=
  frozen_mono (N := N) (N' := { N with holdings := h :: N.holdings }) ⟨fun _ x => x, List.Sublist.cons h (List.Sublist.refl _),
    List.Sublist.refl _⟩ he

/-- Monotonicity in the listings: listing one more person never unfreezes anyone. -/
theorem frozen_list_more (N : Network) (p : Nat) {e : Nat} (he : frozen N e = true) :
    frozen { N with listed := fun x => x == p || N.listed x } e = true :=
  frozen_mono (N := N) (N' := { N with listed := fun x => x == p || N.listed x }) ⟨fun x hx => by simp [hx], List.Sublist.refl _, List.Sublist.refl _⟩ he

/-- Art. 1(i) and Art. 2(1): an entity in which listed persons hold, together, 50 % or more is
    frozen. -/
theorem frozen_of_listed_majority (N : Network) {e : Nat}
    (h : ownershipThreshold ≤ heldShare N.listed e N.holdings) : frozen N e = true := by
  apply frozen_of_reach N (k := 1) (by simp [Network.fuel])
  simp [reach, step, h]

/-- Aggregation (Commission FAQ): two listed persons holding together 50 % or more of `e`
    freeze `e`, whatever each one holds. -/
theorem frozen_of_aggregate (N : Network) {a b e sa sb : Nat} (rest : List Holding)
    (hN : N.holdings = ⟨a, e, sa⟩ :: ⟨b, e, sb⟩ :: rest)
    (ha : N.listed a = true) (hb : N.listed b = true) (hs : ownershipThreshold ≤ sa + sb) :
    frozen N e = true := by
  apply frozen_of_listed_majority
  rw [hN]; simp [heldShare, ha, hb]; omega

/-- Indirect ownership (Commission FAQ): if a listed person owns `b` and `b` owns `c`, `c` is
    frozen; the shares are not multiplied. -/
theorem frozen_of_chain (N : Network) {a b c sab sbc : Nat} (rest : List Holding)
    (hN : N.holdings = ⟨a, b, sab⟩ :: ⟨b, c, sbc⟩ :: rest) (ha : N.listed a = true)
    (h1 : ownershipThreshold ≤ sab) (h2 : ownershipThreshold ≤ sbc) : frozen N c = true := by
  have hb : reach N 1 b = true := by
    have : ownershipThreshold ≤ heldShare N.listed b N.holdings := by
      rw [hN]; simp [heldShare, ha]; omega
    simp [reach, step, this]
  have hc : reach N 2 c = true := by
    have h3 : ownershipThreshold ≤ heldShare (reach N 1) c N.holdings := by
      rw [hN]; simp only [heldShare]; simp [hb]; omega
    show step N (reach N 1) c = true
    simp [step, h3]
  have hf : 2 ≤ N.fuel := by simp only [Network.fuel, hN, List.length_cons]; omega
  exact frozen_of_reach N hf hc

/-- Art. 1(j): an entity controlled by a listed person on an unrebutted indicator is frozen. -/
theorem frozen_of_control (N : Network) {a e : Nat} (i : ControlIndicator)
    (hc : ⟨a, e, i, false⟩ ∈ N.controls) (ha : N.listed a = true) : frozen N e = true := by
  apply frozen_of_reach N (k := 1) (by simp [Network.fuel])
  have : controlledBy N.listed e N.controls = true := by
    have hsub : [(⟨a, e, i, false⟩ : ControlLink)].Sublist N.controls :=
      List.singleton_sublist.mpr hc
    exact controlledBy_mono (fun _ x => x) e hsub (by simp [controlledBy, ha])
  simp [reach, step, this]

/-- The aggregated test catches everything the single-owner test catches. -/
theorem singleOwner_frozen (N : Network) {e : Nat} (h : singleOwner N e = true) :
    frozen N e = true := by
  simp only [singleOwner, List.any_eq_true, Bool.and_eq_true, beq_iff_eq,
    decide_eq_true_eq] at h
  obtain ⟨⟨hd, t, s⟩, hmem, ⟨rfl, hl⟩, hs⟩ := h
  apply frozen_of_listed_majority
  have hsub : [(⟨hd, t, s⟩ : Holding)].Sublist N.holdings := List.singleton_sublist.mpr hmem
  have := heldShare_sublist (S := N.listed) (e := t) hsub
  dsimp only at this hs; simp [heldShare, hl] at this
  show ownershipThreshold ≤ heldShare N.listed t N.holdings
  omega

/-- Art. 2(2): making funds available to a listed person is always prohibited (absent an
    exemption or authorisation), whatever its benefit. -/
theorem makingAvailable_listed (N : Network) {e : Nat} (h : N.listed e = true) (nb : Bool) :
    makingAvailableProhibited N e nb = true := by
  simp [makingAvailableProhibited, h]

/-- Art. 2(2): the prohibition reaches only frozen persons. -/
theorem makingAvailable_only_frozen (N : Network) {e : Nat} (nb : Bool)
    (h : makingAvailableProhibited N e nb = true) : frozen N e = true := by
  simp only [makingAvailableProhibited, Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with h | ⟨h, _⟩
  · exact listed_frozen N h
  · exact h

end EuLaw.Sanctions.Ownership
