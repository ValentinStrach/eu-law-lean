import EuLawLean.CivilJustice.LisPendens

/-!
# Brussels Ia: theorems

Properties of the decision procedure `EuLaw.CivilJustice.BrusselsIa.jurisdiction` and of the lis
pendens rule `Dispute.proceeding`.
-/

namespace EuLaw.CivilJustice.BrusselsIa

open Country

/-! ## Helper lemmas -/

theorem fullAt_states (l : List Country) :
    (fullAt l).map (·.state) = l.filter Country.isMS := by
  simp [fullAt, Function.comp_def]

theorem mem_fullAt {c : Country} {l : List Country} (h : c ∈ l) (hc : c.isMS = true) :
    ({ state := c } : Forum) ∈ fullAt l := by
  simp [fullAt]; exact ⟨h, hc⟩

theorem fullAt_ne_nil {l : List Country} (h : l.filter Country.isMS ≠ []) : fullAt l ≠ [] := by
  simpa [fullAt] using h

theorem euDomiciles_ne_nil {p : Person} (h : p.euDomiciled = true) : p.euDomiciles ≠ [] := by
  simpa [Person.euDomiciled] using h

theorem fullAt_euDomiciles (p : Person) : fullAt p.euDomiciles = fullAt p.domiciles := by
  simp [fullAt, Person.euDomiciles, List.filter_filter]

theorem strongDomiciles_of_eu (d : Dispute) (h : d.defendant.euDomiciled = true) :
    d.strongDomiciles = d.defendant.euDomiciles := by
  simp [Dispute.strongDomiciles, h]

/-- An agreement that is not permitted by the protective sections removes no forum. -/
theorem withAgreement_superset (d : Dispute) (base : List Forum)
    (h : ∀ a, d.agreement = some a → d.agreementPermitted a = false) :
    ∀ f ∈ base, f ∈ d.withAgreement base := by
  intro f hf
  unfold Dispute.withAgreement
  cases ha : d.agreement with
  | none => exact hf
  | some a =>
    have hp := h a ha
    simp only [hp]
    split <;> (try split) <;> (try split) <;> simp_all

theorem exclusiveChoice_none (d : Dispute)
    (h : ∀ a, d.agreement = some a → d.agreementPermitted a = false) :
    d.exclusiveChoice = none := by
  unfold Dispute.exclusiveChoice
  cases ha : d.agreement with
  | none => rfl
  | some a => simp [h a ha]

theorem withAgreement_ne_nil (d : Dispute) (base : List Forum) (h : base ≠ []) :
    d.withAgreement base ≠ [] := by
  unfold Dispute.withAgreement
  cases d.agreement with
  | none => exact h
  | some a => split <;> (try split) <;> (try split) <;> (try split) <;> simp_all

/-! ## Art. 24 overrides everything -/

/-- Art. 24 and Art. 27: when the matter falls within Art. 24 for a Member State, the outcome is
    exclusive jurisdiction of that State. -/
theorem jurisdiction_of_exclusive (d : Dispute) (hs : d.matter = .civilCommercial)
    (he : d.exclusiveStates ≠ []) : jurisdiction d = .exclusive d.exclusiveStates := by
  simp [jurisdiction, hs, Matter.inScope, he]

/-- Art. 24 with Arts. 25(4), 26(1) and 27: once a matter falls within Art. 24 for a Member
    State, no choice-of-court agreement, no appearance and no protective regime can give
    jurisdiction to any other court, and the domicile of the parties is irrelevant ("regardless
    of the domicile"). -/
theorem art24_overrides (d : Dispute) (hs : d.matter = .civilCommercial)
    (he : d.exclusiveStates ≠ []) (a : Option Agreement) (ap : Option Country) (c : Claim)
    (r : Regime) :
    jurisdiction { d with agreement := a, appearance := ap, claim := c, regime := r } =
      .exclusive d.exclusiveStates :=
  jurisdiction_of_exclusive { d with agreement := a, appearance := ap, claim := c, regime := r }
    hs he

/-- Art. 24(1): proceedings on a right in rem in immovable property situated in a Member State
    belong to the courts of that State only. -/
theorem immovable_only_situs (d : Dispute) (s : Country) (hs : d.matter = .civilCommercial)
    (hm : s.isMS = true) (he : d.exclusive = some (.immovable s)) :
    (jurisdiction d).states = [s] := by
  have : d.exclusiveStates = [s] := by simp [Dispute.exclusiveStates, he, Exclusive.states, hm]
  simp [jurisdiction, hs, Matter.inScope, this, Outcome.states]

/-! ## Scope of the consumer section -/

/-- Art. 17(1) and (3): for contracts unrelated to the relevant activity, even targeted
    advertising or an establishment in the consumer's State cannot engage point (c).
    Instalment sales and credit financing goods remain independent grounds. -/
theorem unrelated_contract_qualifies_iff (k : ConsumerContract) (h : k.activityLink = .unrelated) :
    k.qualifies = true ↔ k.nonnegligibleProfessionalUse = false ∧
      k.createdLegitimateBusinessImpression = false ∧ (k.transport = false ∨ k.packageTravel = true) ∧
      (k.instalmentSale = true ∨ k.creditForGoods = true) := by
  simp [ConsumerContract.qualifies, h, and_assoc]

/-- Art. 17(1), C-630/17: even proven targeting of the consumer's State cannot overcome
    a non-negligible business purpose for the contract. -/
theorem professional_use_excludes_consumer_forum (k : ConsumerContract)
    (h : k.nonnegligibleProfessionalUse = true) : k.qualifies = false := by
  simp [ConsumerContract.qualifies, h]

/-! ## Consumer protection cannot be waived before the dispute -/

/-- A pre-dispute agreement (not between parties of the same State designating it) is not
    permitted by Art. 19. -/
theorem consumer_predispute_not_permitted (d : Dispute) (w : Bool) (k : ConsumerContract)
    (heff : d.effRegime = .consumer w k) (a : Agreement)
    (ha : a.afterDispute = false) (hsame : a.sameStateAtConclusion ≠ some a.chosen) :
    d.agreementPermitted a = false := by
  simp [Dispute.agreementPermitted, heff, ha, hsame]

/-- Arts. 18(2) and 19: a consumer domiciled in a Member State can be sued only there, whatever
    choice-of-court clause the trader put in the contract before the dispute (absent Art. 24 and
    appearance). -/
theorem consumer_sued_only_at_home (d : Dispute) (c : Country) (k : ConsumerContract)
    (hc : c.isMS = true) (hs : d.matter = .civilCommercial) (hx : d.exclusive = none)
    (hd : d.defendant = .natural c) (hk : k.qualifies = true)
    (hr : d.regime = .consumer false k)
    (ha : ∀ a, d.agreement = some a →
      a.afterDispute = false ∧ a.sameStateAtConclusion ≠ some a.chosen)
    (hap : d.appearance = none) :
    (jurisdiction d).states = [c] := by
  have heff : d.effRegime = .consumer false k := by simp [Dispute.effRegime, hr, hk, hd, Person.isNatural]
  have hwc : d.weakClaimant = false := by
    simp [Dispute.weakClaimant, Dispute.weakIsClaimant, heff]
  have hbase : d.regulationFora = [{ state := c }] := by
    simp [Dispute.regulationFora, heff, hd, Person.domiciles, fullAt, hc]
  have hw : d.withAgreement d.regulationFora = d.regulationFora := by
    unfold Dispute.withAgreement
    cases hag : d.agreement with
    | none => rfl
    | some a =>
      have ⟨h1, h2⟩ := ha a hag
      have hp := consumer_predispute_not_permitted d false k heff a h1 h2
      simp [hp, hwc]
  have hdom : d.defendantDomiciled = true := by
    simp [Dispute.defendantDomiciled, hwc, hd, Person.euDomiciled, Person.euDomiciles,
      Person.domiciles, hc]
  have hex : d.exclusiveStates = [] := by simp [Dispute.exclusiveStates, hx]
  rw [hbase] at hw
  simp [jurisdiction, hs, Matter.inScope, hex, hw, hbase, hdom, Dispute.appearanceFora, hap,
    Outcome.states]

/-- Arts. 18(1) and 19: a consumer domiciled in a Member State can always sue at home,
    whatever the domicile of the trader (even outside the Union, Art. 6(1)) and whatever
    pre-dispute choice-of-court clause the contract contains. -/
theorem consumer_home_forum (d : Dispute) (c : Country) (k : ConsumerContract)
    (hc : c.isMS = true) (hs : d.matter = .civilCommercial) (hx : d.exclusive = none)
    (hcl : d.claimant = .natural c) (hk : k.qualifies = true)
    (hr : d.regime = .consumer true k)
    (ha : ∀ a, d.agreement = some a →
      a.afterDispute = false ∧ a.sameStateAtConclusion ≠ some a.chosen) :
    c ∈ (jurisdiction d).states := by
  have heff : d.effRegime = .consumer true k := by simp [Dispute.effRegime, hr, hk, hcl, Person.isNatural]
  have hnp : ∀ a, d.agreement = some a → d.agreementPermitted a = false := fun a hag =>
    consumer_predispute_not_permitted d true k heff a (ha a hag).1 (ha a hag).2
  have hmem : ({ state := c } : Forum) ∈ d.regulationFora := by
    simp only [Dispute.regulationFora, heff, ite_true, hcl, Person.domiciles]
    exact List.mem_append_right _ (mem_fullAt (List.mem_singleton_self c) hc)
  have hmem' := withAgreement_superset d _ hnp _ hmem
  have hex : d.exclusiveStates = [] := by simp [Dispute.exclusiveStates, hx]
  have hch := exclusiveChoice_none d hnp
  have hm2 : c ∈ (d.withAgreement d.regulationFora).map (·.state) :=
    List.mem_map.mpr ⟨_, hmem', rfl⟩
  cases hdd : d.defendantDomiciled
  · simpa [jurisdiction, hs, Matter.inScope, hex, hch, hdd, Outcome.states] using hm2
  · have := List.mem_append_left (d.appearanceFora.map (·.state)) hm2
    simpa [jurisdiction, hs, Matter.inScope, hex, hch, hdd, Outcome.states] using this

/-- Art. 31(4) is built in: a pre-dispute exclusive clause in a consumer contract gives the
    designated court no priority under Art. 31(2). -/
theorem consumer_clause_no_priority (d : Dispute) (w : Bool) (k : ConsumerContract)
    (heff : d.effRegime = .consumer w k)
    (ha : ∀ a, d.agreement = some a →
      a.afterDispute = false ∧ a.sameStateAtConclusion ≠ some a.chosen) :
    d.exclusiveChoice = none :=
  exclusiveChoice_none d fun a hag =>
    consumer_predispute_not_permitted d w k heff a (ha a hag).1 (ha a hag).2

/-! ## Some court is always competent against an EU defendant -/

theorem regulationFora_ne_nil (d : Dispute) (h : d.defendant.euDomiciled = true) :
    d.regulationFora ≠ [] := by
  have hd := euDomiciles_ne_nil h
  have hf : fullAt d.defendant.domiciles ≠ [] := by
    rw [← fullAt_euDomiciles]; apply fullAt_ne_nil
    simpa [Person.euDomiciles, List.filter_filter] using hd
  have hs := strongDomiciles_of_eu d h
  unfold Dispute.regulationFora
  split
  · simp [h, hf]
  · split
    · simp [hs, hd, fullAt_euDomiciles, hf]
    · exact hf
  · split
    · simp [hs, hd, fullAt_euDomiciles, hf]
    · exact hf
  · split
    · simp [hs, hd, fullAt_euDomiciles, hf]
    · exact hf

/-- Arts. 4 and 5: when the Regulation applies and the defendant is domiciled in a Member
    State, the courts of at least one Member State have jurisdiction, whatever the regime,
    agreement or appearance. -/
theorem nonempty_of_eu_defendant (d : Dispute) (hs : d.matter = .civilCommercial)
    (h : d.defendant.euDomiciled = true) : (jurisdiction d).states ≠ [] := by
  have hdom : d.defendantDomiciled = true := by
    unfold Dispute.defendantDomiciled
    split
    · simp [strongDomiciles_of_eu d h, euDomiciles_ne_nil h]
    · exact h
  have hne := withAgreement_ne_nil d _ (regulationFora_ne_nil d h)
  by_cases hex : d.exclusiveStates = []
  · simp [jurisdiction, hs, Matter.inScope, hex, hdom, Outcome.states, hne]
  · simp [jurisdiction, hs, Matter.inScope, hex, Outcome.states]

/-! ## Appearance -/

/-- Art. 26(1) (Elefanten Schuh): a defendant domiciled in a Member State who appears without
    contesting jurisdiction confers jurisdiction on that court, even against an exclusive
    choice-of-court agreement for another State, unless Art. 24 applies; a weaker-party
    defendant must have been informed (Art. 26(2)). -/
theorem appearance_confers (d : Dispute) (c : Country) (hs : d.matter = .civilCommercial)
    (hex : d.exclusiveStates = []) (hdom : d.defendantDomiciled = true)
    (hap : d.appearance = some c) (hc : c.isMS = true)
    (hinf : d.informed = true ∨ d.weakDefendant = false) :
    c ∈ (jurisdiction d).states := by
  have : d.appearanceFora = [{ state := c }] := by
    rcases hinf with h | h <;> simp [Dispute.appearanceFora, hap, hc, h]
  simp [jurisdiction, hs, Matter.inScope, hex, hdom, this, Outcome.states]

/-! ## Art. 7(2) -/

/-- Art. 7(2) (Bier, Shevill): adding places of damage never removes a forum. -/
theorem tort_fora_mono (ev : Country) (dmg more : List Country) :
    ∀ c ∈ (Claim.tort ev dmg).fora.map (·.state),
      c ∈ (Claim.tort ev (dmg ++ more)).fora.map (·.state) := by
  intro c hc
  simp [Claim.fora, fullAt] at hc ⊢
  rcases hc with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

/-! ## Lis pendens -/

section LisPendens

variable (d : Dispute)

theorem before_iff (a b : Seisure) :
    d.before a b = true ↔ d.tier a < d.tier b ∨ (d.tier a = d.tier b ∧ a.moment ≤ b.moment) := by
  simp [Dispute.before]

theorem before_total (a b : Seisure) : d.before a b = true ∨ d.before b a = true := by
  rw [before_iff, before_iff]; omega

theorem before_trans {a b c : Seisure} (h1 : d.before a b = true) (h2 : d.before b c = true) :
    d.before a c = true := by
  rw [before_iff] at *; omega

/-- The court that proceeds is one of the courts seised. -/
theorem selectCourt_mem : ∀ (l : List Seisure) (w : Seisure), d.selectCourt l = some w → w ∈ l
  | [], _, h => by simp [Dispute.selectCourt] at h
  | s :: rest, w, h => by
    simp only [Dispute.selectCourt] at h
    split at h
    · cases h; simp
    · rename_i w' hw'
      split at h <;> cases h
      · simp
      · exact List.mem_cons_of_mem _ (selectCourt_mem rest _ hw')

/-- Some court proceeds whenever a court is seised. -/
theorem selectCourt_isSome : ∀ (l : List Seisure), l ≠ [] → (d.selectCourt l).isSome
  | [], h => absurd rfl h
  | s :: rest, _ => by
    simp only [Dispute.selectCourt]
    split
    · rfl
    · split <;> rfl

/-- The court that proceeds has priority over every court seised. -/
theorem selectCourt_min : ∀ (l : List Seisure) (w : Seisure), d.selectCourt l = some w →
    ∀ s ∈ l, d.before w s = true
  | [], _, h => by simp [Dispute.selectCourt] at h
  | s :: rest, w, h => by
    simp only [Dispute.selectCourt] at h
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · split at h
      · cases h; rw [before_iff]; omega
      · split at h <;> cases h
        · rw [before_iff]; omega
        · rcases before_total d x w with h' | h' <;> simp_all
    · split at h
      · rename_i hn
        have := selectCourt_isSome d rest (List.ne_nil_of_mem hx)
        simp [hn] at this
      · rename_i w' hw'
        have hmin := selectCourt_min rest w' hw' x hx
        split at h <;> cases h
        · exact before_trans d (by assumption) hmin
        · exact hmin

/-- Lis pendens determinism (Arts. 29, 31): if no two courts seised share both tier and moment
    of seising, the court that proceeds does not depend on the order in which the courts are
    listed: any two lists of the same courts give the same court. -/
theorem selectCourt_deterministic (l l' : List Seisure) (hperm : ∀ s, s ∈ l ↔ s ∈ l')
    (hinj : ∀ a ∈ l, ∀ b ∈ l, d.tier a = d.tier b → a.moment = b.moment → a = b) :
    d.selectCourt l = d.selectCourt l' := by
  cases hl : d.selectCourt l with
  | none =>
    cases l with
    | nil =>
      cases l' with
      | nil => rfl
      | cons x xs => exact absurd ((hperm x).mpr (by simp)) (by simp)
    | cons x xs => have := selectCourt_isSome d (x :: xs) (by simp); simp [hl] at this
  | some w =>
    have hw := selectCourt_mem d l w hl
    have hne : l' ≠ [] := List.ne_nil_of_mem ((hperm w).mp hw)
    obtain ⟨w', hw'⟩ := Option.isSome_iff_exists.mp (selectCourt_isSome d l' hne)
    have hw'l := (hperm w').mpr (selectCourt_mem d l' w' hw')
    have h1 := selectCourt_min d l w hl w' hw'l
    have h2 := selectCourt_min d l' w' hw' w ((hperm w).mp hw)
    rw [before_iff] at h1 h2
    rw [hw', hinj w hw w' hw'l (by omega) (by omega)]

/-- Art. 31(2) reserving Art. 26: the exception requires submission strictly before
    seising of the court designated in the agreement. -/
theorem submission_precedes_chosen_seising (l : List Seisure) (chosen : Seisure) (moment : Nat)
    (hin : chosen ∈ l) (hc : d.exclusiveChoice = some chosen.state)
    (hm : d.appearanceMoment = some moment) (hsub : d.priorSubmission l = true) :
    moment < chosen.moment := by
  simp only [Dispute.priorSubmission, hm, hc, Bool.and_eq_true] at hsub
  have h := List.all_eq_true.mp hsub.1.2 chosen hin
  simpa using h

/-- Art. 29 and Art. 31(2): prior submission depends on the recorded events, not on the
    order in which the concurrent proceedings were supplied. -/
theorem priorSubmission_congr (l l' : List Seisure) (hmem : ∀ s, s ∈ l ↔ s ∈ l') :
    d.priorSubmission l = d.priorSubmission l' := by
  apply Bool.eq_iff_iff.mpr
  cases hm : d.appearanceMoment <;> cases hc : d.exclusiveChoice <;>
    simp [Dispute.priorSubmission, hm, hc, List.any_eq_true, List.all_eq_true, hmem]

/-- Arts. 26, 29 and 31: the proceeding court belongs to the set seised. -/
theorem proceeding_mem (l : List Seisure) (w : Seisure) :
    d.proceeding l = some w → w ∈ l :=
  selectCourt_mem (d.priorityContext l) l w

/-- Arts. 29 and 31: some court proceeds if at least one is seised. -/
theorem proceeding_isSome (l : List Seisure) : l ≠ [] → (d.proceeding l).isSome :=
  selectCourt_isSome (d.priorityContext l) l

/-- Arts. 26, 29 and 31: the selected court has priority in the full procedural context. -/
theorem proceeding_min (l : List Seisure) (w : Seisure) (hw : d.proceeding l = some w) :
    ∀ s ∈ l, (d.priorityContext l).before w s = true :=
  selectCourt_min (d.priorityContext l) l w hw

/-- Arts. 26, 29 and 31: with distinct keys, rearranging the list changes neither the effect
    of the appearance nor the court which proceeds. -/
theorem proceeding_deterministic (l l' : List Seisure) (hperm : ∀ s, s ∈ l ↔ s ∈ l')
    (hinj : ∀ a ∈ l, ∀ b ∈ l, (d.priorityContext l).tier a = (d.priorityContext l).tier b →
      a.moment = b.moment → a = b) : d.proceeding l = d.proceeding l' := by
  have hc : d.priorityContext l = d.priorityContext l' := by
    simp only [Dispute.priorityContext, priorSubmission_congr d l l' hperm]
  unfold Dispute.proceeding
  rw [← hc]
  exact selectCourt_deterministic _ l l' hperm hinj

/-- Art. 31(2) (reversing Gasser): absent Art. 24, the court designated by an exclusive
    choice-of-court agreement proceeds even if seised after the others, unless a prior
    submission in the first court displaced its priority under Art. 26. -/
theorem chosen_court_priority (l : List Seisure) (c : Country) (m : Nat)
    (hex : d.exclusiveStates = []) (hch : d.exclusiveChoice = some c)
    (hin : ⟨c, m⟩ ∈ l) (hsub : d.priorSubmission l = false) : (d.proceeding l).map (·.state) = some c := by
  obtain ⟨w, hw⟩ := Option.isSome_iff_exists.mp (proceeding_isSome d l (List.ne_nil_of_mem hin))
  have h := proceeding_min d l w hw _ hin
  simp only [Dispute.priorityContext, hsub, Bool.false_eq_true, ite_false] at h
  rw [before_iff] at h
  have ht : d.tier ⟨c, m⟩ = 1 := by simp [Dispute.tier, hex, hch]
  have hw1 : d.tier w = 1 := by
    have : d.tier w ≠ 0 := by simp [Dispute.tier, hex]; split <;> simp
    omega
  have : d.exclusiveChoice = some w.state := by
    simpa [Dispute.tier, hex] using hw1
  rw [hw]; simp_all

/-- Arts. 27 and 31(1) (Weber): a court with exclusive jurisdiction under Art. 24 proceeds over
    any other court, whenever seised. -/
theorem art24_court_priority (l : List Seisure) (s : Seisure) (hin : s ∈ l)
    (hs : s.state ∈ d.exclusiveStates) :
    ∃ w, d.proceeding l = some w ∧ w.state ∈ d.exclusiveStates := by
  obtain ⟨w, hw⟩ := Option.isSome_iff_exists.mp (proceeding_isSome d l (List.ne_nil_of_mem hin))
  have h := proceeding_min d l w hw s hin
  have hex : d.exclusiveStates.isEmpty = false := List.isEmpty_eq_false_iff.mpr (List.ne_nil_of_mem hs)
  have hsub : d.priorSubmission l = false := by
    cases hm : d.appearanceMoment <;> cases hc : d.exclusiveChoice <;>
      simp [Dispute.priorSubmission, hm, hc, hex]
  simp only [Dispute.priorityContext, hsub, Bool.false_eq_true, ite_false] at h
  rw [before_iff] at h
  have ht : d.tier s = 0 := by simp [Dispute.tier, hs]
  have hw0 : d.tier w = 0 := by omega
  refine ⟨w, hw, ?_⟩
  by_cases hm : w.state ∈ d.exclusiveStates
  · exact hm
  · have : d.tier w ≠ 0 := by simp [Dispute.tier, hm]; split <;> simp
    exact absurd hw0 this

/-- Art. 29(1): with no exclusive court involved, the court first seised proceeds. -/
theorem first_seised_proceeds (l : List Seisure) (w : Seisure)
    (hall : ∀ s ∈ l, (d.priorityContext l).tier s = 2) (hw : d.proceeding l = some w) :
    ∀ s ∈ l, w.moment ≤ s.moment := by
  intro s hs
  have h := proceeding_min d l w hw s hs
  have := hall s hs
  have := hall w (proceeding_mem d l w hw)
  rw [before_iff] at h; omega

/-- Art. 31(2) reserving Art. 26: once submission in the first court displaces the
    choice-of-court priority, the first seising controls under Art. 29(1). -/
theorem prior_submission_first_seised (l : List Seisure) (w : Seisure)
    (hex : d.exclusiveStates = []) (hsub : d.priorSubmission l = true)
    (hw : d.proceeding l = some w) : ∀ s ∈ l, w.moment ≤ s.moment := by
  apply first_seised_proceeds d l w _ hw
  intro s _
  have hx : ({ d with agreement := none } : Dispute).exclusiveStates = [] := hex
  simp [Dispute.priorityContext, hsub, Dispute.tier, hx, Dispute.exclusiveChoice]

end LisPendens

/-! ## Recognition -/

/-- Art. 45(3): outside Sections 3 to 6, a judgment is recognised even if the court of origin
    had no jurisdiction under the Regulation, when no other ground applies. -/
theorem no_review_of_jurisdiction (d : Dispute) (origin : Country)
    (hw : d.weakDefendant = false) (hex : d.exclusiveStates = []) :
    refused d origin {} = false := by
  simp [refused, refusalGrounds, hw, hex]

/-- Art. 45(1)(e)(ii): a judgment of a State other than the Art. 24 State is always refused
    recognition on application, whatever the other facts. -/
theorem art24_judgment_refused (d : Dispute) (origin : Country) (f : RecognitionFacts)
    (hne : d.exclusiveStates ≠ []) (ho : origin ∉ d.exclusiveStates) :
    refused d origin f = true := by
  simp [refused, refusalGrounds, List.isEmpty_iff, hne, ho]

end EuLaw.CivilJustice.BrusselsIa
