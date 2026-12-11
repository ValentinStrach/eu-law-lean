import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# European Climate Law: Regulation (EU) 2021/1119

Regulation (EU) 2021/1119 of the European Parliament and of the Council of 30 June 2021
establishing the framework for achieving climate neutrality and amending Regulations (EC) No
401/2009 and (EU) 2018/1999 ('European Climate Law') (OJ L 243, 9.7.2021, p. 1,
CELEX 32021R1119, ELI <https://eur-lex.europa.eu/eli/reg/2021/1119/oj>), as corrected by
corrigendum 32021R1119R(01) and amended by Regulation (EU) 2026/667 of the European Parliament and
of the Council of 11 March 2026 (OJ L, 2026/667, 18.3.2026, ELI
<https://eur-lex.europa.eu/eli/reg/2026/667/oj>, entered into force 7 April 2026).

Source: consolidated version `02021R1119-20260407` retrieved from CELLAR on 11 December 2026
(Articles 1 to 14). Note that Art. 2 of Regulation (EU) 2026/667 (stand-alone postponement of
ETS2 to 2028) is modelled separately in `EuLaw.Climate.ETS2`.

## Articles covered (Articles 1 to 14)

* Art. 1: subject matter, binding pillars (2050 neutrality, adaptation, 2030 and 2040 targets),
  and scope over anthropogenic emissions and removals of the seven GHG groups in Part 2 of
  Annex V to Regulation (EU) 2018/1999 (`02018R1999-20231120`).
* Art. 2: Union-wide climate-neutrality objective by 2050, negative emissions thereafter, and the
  Union and Member State duty considering fairness, solidarity and cost-effectiveness.
* Art. 3: European Scientific Advisory Board on Climate Change tasks, evidence/transparency rules,
  and invitation for Member States to establish national climate advisory bodies (with EEA notice).
* Art. 4: 2030 binding net domestic target (at least 55 % reduction below 1990 levels, net removals
  capped at 225 Mt CO2e), 30 June 2021 review and legislative monitoring, 2040 binding target
  (90 % net reduction below 1990 levels, inserted by Reg 2026/667), 20 review elements (a) to (t)
  including up to 5 % Paris Art. 6 international credits from 2036 (85 % domestic floor, 2031 to
  2035 pilot), six-month post-second-stocktake revision window, and biennial implementation reports
  starting 6 March 2027.
* Art. 5: continuous progress on adaptation (Paris Art. 7), Union adaptation strategy and review,
  policy coherence, national adaptation strategies/plans, and physical climate risk guidelines by
  30 July 2022.
* Art. 6: five-year assessments of collective progress and Union measures from 30 September 2023,
  mandatory corrective action when inconsistent or insufficient, and pre-adoption climate
  consistency checks on draft measures, legislative proposals and budgetary proposals.
* Art. 7: five-year assessments of national measures from 30 September 2023, public Commission
  recommendations, six-month Member State notification (under Regulation 1182/71), following-year
  NECP progress reporting with reasoning if unaddressed, and European Semester complementarity.
* Art. 8: indicative linear trajectories (two-segment 2030-2040-2050 pathway for the first two
  assessments, post-2040 segment thereafter), five-item evidence base, and EEA assistance.
* Art. 9: inclusive public participation across governance levels, multilevel dialogues, European
  Climate Pact, and science-based communication including social and gender equality aspects.
* Art. 10: voluntary indicative sectoral roadmaps towards climate neutrality and Commission dialogue.
* Art. 11: review within six months of each Paris Agreement Art. 14 global stocktake, nine review
  factors (a) to (i), 2040 natural-removals shortfall adjustment bounds (not at the expense of
  other sectors), and accompanying legislative proposals.
* Art. 12: amendments to Regulation (EC) No 401/2009 establishing the 15-member Advisory Board
  (Art. 10a: max 2 per Member State, 4-year term renewable once, independence, 4-year chair,
  work programme) and adding Advisory Board expenditure to the EEA budget (Art. 11(5)).
* Art. 13: eleven amendments to Regulation (EU) 2018/1999, including the six-year projection
  sequence ending in 0 or 5 (Art. 2(7)), 30-year national long-term strategies starting 1 January
  2020 then 1 January 2029 every ten years (Art. 15(1)), and Art. 45 global stocktake review.
* Art. 14: entry into force on the twentieth day following OJ publication (29 July 2021 for
  Regulation 2021/1119; 7 April 2026 for amending Regulation 2026/667), binding and directly
  applicable.

## Assumptions

* Greenhouse gas quantities (emissions, removals, 1990 baseline, international credits) are whole
  tonnes of CO2 equivalent (`tCO2e`), and trajectory shares are integer basis points (`bp`, where
  `10000 = 100 %`).
* Percent-based ceilings and international-credit caps are checked using exact cross-multiplication
  in natural numbers (`100 * net <= 45 * base1990`), and `maxIntlCredits2040` rounds down
  (`base1990 * 5 / 100`) so credited international units never exceed 5 % of 1990 net emissions.
* Annex V Part 2 of Regulation (EU) 2018/1999 lists CO2, CH4, N2O, SF6, NF3, plus enumerated
  individual HFCs and PFCs; this model groups individual HFC and PFC species under `.hfcs` and
  `.pfcs`.
* Six-month deadlines relative to an event (Art. 4(6), Art. 7(3)(a), Art. 11, Art. 13(9)) use
  Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71.periodEndDate`), with Member State or
  institution public holidays passed as a parameter `hol`.
* Entry-into-force dates under Art. 14 (and Art. 3 of Regulation 2026/667) use `OfficialJournal`
  default twentieth-day calculation without working-day extension, matching institutional practice.
* The indicative linear trajectory of Art. 8 (`trajectoryBp`) links 45 % of 1990 net emissions in
  2030 (55 % reduction, Art. 4(1)), 10 % in 2040 (90 % reduction, Art. 4(3)), and 0 % in 2050
  (net zero, Art. 2(1)) linearly within each decade (350 bp/year for 2030 to 2040; 100 bp/year
  for 2040 to 2050). For comparison, the pre-2026 single segment (`pre2026TrajectoryBp`) drops by
  225 bp/year from 45 % in 2030 to 0 % in 2050.
* Qualitative legal criteria (e.g. scientific independence, fairness, credit safeguards,
  significant divergence of natural removals) are modelled as structured Boolean fields/inputs.
-/

namespace EuLaw.Climate.ClimateLaw

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: Subject matter and scope -/

/-- Art. 1, third paragraph: the seven greenhouse gas categories listed in Part 2 of Annex V to
    Regulation (EU) 2018/1999 (`02018R1999-20231120`). -/
inductive GreenhouseGas where
  /-- Carbon dioxide (CO2). -/
  | co2
  /-- Methane (CH4). -/
  | ch4
  /-- Nitrous Oxide (N2O). -/
  | n2o
  /-- Sulphur hexafluoride (SF6). -/
  | sf6
  /-- Nitrogen trifluoride (NF3). -/
  | nf3
  /-- Hydrofluorocarbons (HFCs listed in Annex V Part 2). -/
  | hfcs
  /-- Perfluorocarbons (PFCs listed in Annex V Part 2). -/
  | pfcs
  deriving DecidableEq, Repr

/-- Complete list of the seven GHG categories in Part 2 of Annex V to Regulation 2018/1999. -/
def allGreenhouseGases : List GreenhouseGas :=
  [.co2, .ch4, .n2o, .sf6, .nf3, .hfcs, .pfcs]

/-- Every `GreenhouseGas` constructor is in `allGreenhouseGases`. -/
theorem mem_allGreenhouseGases (g : GreenhouseGas) : g ∈ allGreenhouseGases := by
  cases g <;> decide

/-- Art. 1, second paragraph: the four core pillars of the Regulation (2050 neutrality,
    adaptation, 2030 domestic target, and 2040 target inserted by Regulation 2026/667). -/
inductive Pillar where
  | neutrality2050
  | adaptation
  | target2030
  | target2040
  deriving DecidableEq, Repr

/-- Art. 1, first and third paragraphs: an emission or removal flow tested for scope. -/
structure ScopeItem where
  /-- Whether the emission by sources or removal by sinks is anthropogenic. -/
  anthropogenic : Bool
  /-- Whether the emission or removal is regulated in Union law (Art. 1, first para; Art. 2(1)). -/
  regulatedInUnionLaw : Bool
  /-- Greenhouse gas category (Part 2 of Annex V to Regulation 2018/1999). -/
  gas : GreenhouseGas
  deriving DecidableEq, Repr

/-- Art. 1: an item falls within the scope of the Regulation when it is anthropogenic, regulated
    in Union law, and concerns a listed Annex V Part 2 greenhouse gas. -/
def inScope (item : ScopeItem) : Bool :=
  item.anthropogenic && item.regulatedInUnionLaw

theorem nonAnthropogenic_excluded (item : ScopeItem) (h : item.anthropogenic = false) :
    inScope item = false := by
  simp [inScope, h]

theorem unregulated_excluded (item : ScopeItem) (h : item.regulatedInUnionLaw = false) :
    inScope item = false := by
  simp [inScope, h]

/-! ## Art. 2: Climate-neutrality objective -/

/-- Art. 2(1): target year by which Union-wide regulated GHG emissions and removals must be
    balanced within the Union. -/
def climateNeutralityYear : Nat := 2050

/-- Art. 2(1): Union-wide regulated emissions (`emissions`) and removals (`removals`) in tCO2e
    are balanced when net emissions are at most zero (`emissions <= removals`). -/
def isClimateNeutral (emissions removals : Nat) : Bool :=
  decide (emissions ≤ removals)

/-- Art. 2(1): negative emissions are achieved when removals strictly exceed emissions. -/
def isNetNegative (emissions removals : Nat) : Bool :=
  decide (emissions < removals)

/-- Art. 2(1): achieving net-negative emissions implies achieving climate neutrality. -/
theorem netNegative_implies_climateNeutral {emissions removals : Nat}
    (h : isNetNegative emissions removals = true) :
    isClimateNeutral emissions removals = true := by
  simp only [isNetNegative, decide_eq_true_eq] at h
  simp only [isClimateNeutral, decide_eq_true_eq]
  omega

/-- Lowering emissions preserves climate neutrality. -/
theorem climateNeutral_mono_emissions {e₁ e₂ r : Nat} (hle : e₁ ≤ e₂)
    (h : isClimateNeutral e₂ r = true) :
    isClimateNeutral e₁ r = true := by
  simp only [isClimateNeutral, decide_eq_true_eq] at h ⊢
  omega

/-- Increasing removals preserves climate neutrality. -/
theorem climateNeutral_mono_removals {e r₁ r₂ : Nat} (hle : r₁ ≤ r₂)
    (h : isClimateNeutral e r₁ = true) :
    isClimateNeutral e r₂ = true := by
  simp only [isClimateNeutral, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 2(2): Union institutions and Member States duty to take necessary measures enabling
    collective achievement of climate neutrality, taking account of fairness, solidarity, and
    cost-effectiveness. -/
structure NeutralityDuty where
  unionMeasuresTaken : Bool
  nationalMeasuresTaken : Bool
  considersFairnessAndSolidarity : Bool
  considersCostEffectiveness : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): compliance with the joint enabling-measures duty. -/
def satisfiesArt2_2 (d : NeutralityDuty) : Bool :=
  d.unionMeasuresTaken && d.nationalMeasuresTaken &&
    d.considersFairnessAndSolidarity && d.considersCostEffectiveness

/-! ## Art. 3 and Art. 12: Scientific advice and the Advisory Board (Reg 401/2009) -/

/-- Art. 3(2)(a) to (e): statutory tasks of the European Scientific Advisory Board on Climate
    Change. -/
inductive AdvisoryBoardTask where
  /-- Art. 3(2)(a): latest IPCC findings and scientific climate data. -/
  | ipccAndClimateData
  /-- Art. 3(2)(b): scientific advice and reports on Union measures, targets and GHG budgets. -/
  | adviceAndReports
  /-- Art. 3(2)(c): exchange of independent scientific knowledge (modelling, monitoring, R&I). -/
  | knowledgeExchange
  /-- Art. 3(2)(d): identifying actions and opportunities needed for Union climate targets. -/
  | identifyActions
  /-- Art. 3(2)(e): raising awareness and stimulating dialogue between Union scientific bodies. -/
  | awarenessAndDialogue
  deriving DecidableEq, Repr

/-- Complete list of the five Art. 3(2) Advisory Board tasks. -/
def allAdvisoryBoardTasks : List AdvisoryBoardTask :=
  [.ipccAndClimateData, .adviceAndReports, .knowledgeExchange, .identifyActions,
   .awarenessAndDialogue]

theorem mem_allAdvisoryBoardTasks (t : AdvisoryBoardTask) : t ∈ allAdvisoryBoardTasks := by
  cases t <;> decide

/-- Art. 3(3): procedural and evidentiary standards guiding the Advisory Board. -/
structure AdvisoryBoardStandards where
  bestAvailableScience : Bool
  transparentProcess : Bool
  reportsPubliclyAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3): the Advisory Board satisfies its scientific and transparency duties. -/
def meetsArt3_3 (s : AdvisoryBoardStandards) : Bool :=
  s.bestAvailableScience && s.transparentProcess && s.reportsPubliclyAvailable

/-- Art. 3(4): Member State status regarding a national climate advisory body. Establishing one
    is voluntary ("invited to"), but if established, the Member State must inform the EEA. -/
structure NationalAdvisoryBodyStatus where
  established : Bool
  eeaInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): compliant when either no national advisory body is established or the EEA has been
    informed. -/
def nationalBodyCompliant (s : NationalAdvisoryBodyStatus) : Bool :=
  !s.established || s.eeaInformed

theorem unestablished_always_compliant (informed : Bool) :
    nationalBodyCompliant ⟨false, informed⟩ = true := by
  simp [nationalBodyCompliant]

theorem established_requires_eea_notice (s : NationalAdvisoryBodyStatus)
    (he : s.established = true) (hc : nationalBodyCompliant s = true) :
    s.eeaInformed = true := by
  simp [nationalBodyCompliant, he] at hc
  exact hc

/-- Art. 12(1) inserting Art. 10a(2) of Regulation (EC) No 401/2009: number of senior scientific
    experts composing the Advisory Board. -/
def advisoryBoardSize : Nat := 15

/-- Art. 12(1) (Reg 401/2009 Art. 10a(2)): maximum number of Advisory Board members holding the
    nationality of the same Member State. -/
def maxPerMemberState : Nat := 2

/-- Art. 12(1) (Reg 401/2009 Art. 10a(3)): duration of one member term in years. -/
def memberTermYears : Nat := 4

/-- Art. 12(1) (Reg 401/2009 Art. 10a(3)): term is renewable once (maximum 2 terms). -/
def maxMemberTerms : Nat := 2

/-- Art. 12(1) (Reg 401/2009 Art. 10a(3)): maximum total years a member may serve. -/
def maxMemberYears : Nat := memberTermYears * maxMemberTerms

/-- Art. 12(1) (Reg 401/2009 Art. 10a(4)): term of the Advisory Board chairperson in years. -/
def chairTermYears : Nat := 4

/-- Art. 12(1) (Reg 401/2009 Art. 10a(3)(a) to (d)): selection criteria for members. -/
inductive SelectionCriterion where
  /-- (a) scientific excellence. -/
  | scientificExcellence
  /-- (b) experience in scientific assessments and advice. -/
  | assessmentExperience
  /-- (c) broad expertise in climate, environment or relevant sciences. -/
  | climateExpertise
  /-- (d) professional experience in an inter-disciplinary international context. -/
  | interdisciplinaryInternational
  deriving DecidableEq, Repr

/-- Art. 12(1) (Reg 401/2009 Art. 10a(2)): checks that the list of member nationalities has
    size 15 and at most 2 members hold the nationality of any single Member State. -/
def boardCompositionValid (nationalities : List MemberState) : Bool :=
  (nationalities.length == advisoryBoardSize) &&
    nationalities.all (fun ms => decide (nationalities.count ms ≤ maxPerMemberState))

/-- Member States represented among a list of member nationalities. -/
def representedStates (nationalities : List MemberState) : List MemberState :=
  allStates.filter (fun ms => nationalities.contains ms)

private theorem mem_allStates (ms : MemberState) : ms ∈ allStates := by
  cases ms <;> decide

private theorem sum_map_add (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih]; omega

private theorem sum_map_eq_count [DecidableEq α] (s : List α) (x : α) :
    (s.map (fun a => if a = x then 1 else 0)).sum = s.count x := by
  induction s with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    by_cases h : a = x
    · subst h; simp; omega
    · simp [h]

private theorem length_le_sum_count [DecidableEq α] (l s : List α)
    (hsub : ∀ x ∈ l, x ∈ s) :
    l.length ≤ (s.map (fun a => l.count a)).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hxs : ∀ a ∈ xs, a ∈ s := fun a ha => hsub a (by simp [ha])
    have ih' := ih hxs
    have hx : x ∈ s := hsub x (by simp)
    have hcnt : 1 ≤ s.count x := List.count_pos_iff.mpr hx
    have hstep : (s.map (fun a => (x :: xs).count a)).sum =
        (s.map (fun a => xs.count a)).sum + s.count x := by
      have heq : (s.map (fun a => (x :: xs).count a)) =
          (s.map (fun a => xs.count a + (if a = x then 1 else 0))) := by
        apply List.map_congr_left
        intro a _
        by_cases hax : a = x
        · subst hax; simp
        · have hne : (x == a) = false := beq_false_of_ne (Ne.symm hax)
          simp [List.count_cons, hax, hne]
      rw [heq, sum_map_add, sum_map_eq_count]
    simp only [List.length_cons, hstep]
    omega

private theorem sum_map_le_mul (s : List α) (f : α → Nat) (k : Nat)
    (hle : ∀ x ∈ s, f x ≤ k) :
    (s.map f).sum ≤ k * s.length := by
  induction s with
  | nil => simp
  | cons a t ih =>
    have ha : f a ≤ k := hle a (by simp)
    have ht : (t.map f).sum ≤ k * t.length := ih (fun x hx => hle x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [Nat.mul_succ]
    omega

/-- Art. 12(1) (Reg 401/2009 Art. 10a(2)): any valid 15-member Advisory Board must draw from at
    least 8 distinct Member States (since at most 2 members may share a nationality). -/
theorem advisoryBoard_min_eight_member_states (nationalities : List MemberState)
    (h : boardCompositionValid nationalities = true) :
    8 ≤ (representedStates nationalities).length := by
  simp only [boardCompositionValid, Bool.and_eq_true, beq_iff_eq, List.all_eq_true,
    decide_eq_true_eq] at h
  obtain ⟨hlen, hbound⟩ := h
  have hsub : ∀ x ∈ nationalities, x ∈ representedStates nationalities := by
    intro x hx
    simp only [representedStates, List.mem_filter, List.contains_eq_mem, decide_eq_true_eq]
    exact ⟨mem_allStates x, hx⟩
  have hle1 : nationalities.length ≤
      ((representedStates nationalities).map (fun ms => nationalities.count ms)).sum :=
    length_le_sum_count nationalities (representedStates nationalities) hsub
  have hle2 : ((representedStates nationalities).map (fun ms => nationalities.count ms)).sum ≤
      maxPerMemberState * (representedStates nationalities).length := by
    apply sum_map_le_mul
    intro ms hms
    simp only [representedStates, List.mem_filter, List.contains_eq_mem, decide_eq_true_eq] at hms
    exact hbound ms hms.2
  simp only [advisoryBoardSize, maxPerMemberState] at hlen hle2
  omega

/-- Art. 12(1) and (2): governance, independence, term limits and EEA budget inclusion under
    Articles 10a(3) to (5) and 11(5) of Regulation (EC) No 401/2009. -/
structure AdvisoryBoardGovernance where
  nationalities : List MemberState
  memberTerm : Nat
  termsServed : Nat
  independenceBeyondDoubt : Bool
  openFairTransparentSelection : Bool
  actsInPersonalCapacity : Bool
  independentWorkProgrammeAfterConsultingMB : Bool
  /-- Art. 12(2) inserting Art. 11(5) of Regulation 401/2009: EEA budget covers the Board. -/
  includedInEEABudget : Bool
  deriving DecidableEq, Repr

/-- Art. 12: checks full institutional compliance under Articles 10a and 11(5) of Regulation (EC)
    No 401/2009. -/
def advisoryBoardGovernanceValid (g : AdvisoryBoardGovernance) : Bool :=
  boardCompositionValid g.nationalities &&
    decide (g.memberTerm = memberTermYears) &&
    decide (1 ≤ g.termsServed ∧ g.termsServed ≤ maxMemberTerms) &&
    g.independenceBeyondDoubt &&
    g.openFairTransparentSelection &&
    g.actsInPersonalCapacity &&
    g.independentWorkProgrammeAfterConsultingMB &&
    g.includedInEEABudget

/-! ## Art. 4: Intermediate Union climate targets (2030 and 2040) -/

/-- Art. 4(1): 2030 target year. -/
def target2030Year : Nat := 2030

/-- Art. 4(1): binding Union 2030 net domestic GHG reduction target (at least 55 % below 1990). -/
def target2030ReductionPct : Nat := 55

/-- Art. 4(1), third subparagraph: maximum contribution of net removals to the Union 2030 climate
    target, in tonnes of CO2 equivalent (225 million tCO2e). -/
def maxNetRemovals2030 : Nat := 225000000

/-- Art. 4(1): net removals credited towards the 2030 target, capped at 225 Mt CO2e. -/
def creditedRemovals2030 (netRemovals : Nat) : Nat :=
  min netRemovals maxNetRemovals2030

/-- Art. 4(1): domestic net emissions counted for the 2030 target (gross emissions minus capped
    net removals). -/
def countedNet2030 (grossEmissions netRemovals : Nat) : Nat :=
  grossEmissions - creditedRemovals2030 netRemovals

/-- Art. 4(1): compliance with the 55 % net domestic reduction target relative to 1990 net
    emissions `base1990` (counted net emissions at most 45 % of `base1990`). -/
def meets2030Target (base1990 grossEmissions netRemovals : Nat) : Bool :=
  decide (100 * countedNet2030 grossEmissions netRemovals ≤ 45 * base1990)

/-- Actual uncapped net emissions never exceed the 2030 counted net emissions (because credited
    removals cannot exceed actual removals). -/
theorem actualNet_le_countedNet2030 (grossEmissions netRemovals : Nat) :
    grossEmissions - netRemovals ≤ countedNet2030 grossEmissions netRemovals := by
  simp only [countedNet2030, creditedRemovals2030]
  omega

/-- Lowering gross emissions preserves compliance with the Art. 4(1) 2030 target. -/
theorem meets2030Target_mono_emissions {base g₁ g₂ r : Nat} (hle : g₁ ≤ g₂)
    (h : meets2030Target base g₂ r = true) :
    meets2030Target base g₁ r = true := by
  unfold meets2030Target at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  have hc : countedNet2030 g₁ r ≤ countedNet2030 g₂ r := by
    simp only [countedNet2030]
    omega
  exact Nat.le_trans (Nat.mul_le_mul_left 100 hc) h

/-- Higher net removals preserve compliance with the Art. 4(1) 2030 target. -/
theorem meets2030Target_mono_removals {base g r₁ r₂ : Nat} (hle : r₁ ≤ r₂)
    (h : meets2030Target base g r₁ = true) :
    meets2030Target base g r₂ = true := by
  unfold meets2030Target at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  have hc : countedNet2030 g r₂ ≤ countedNet2030 g r₁ := by
    simp only [countedNet2030, creditedRemovals2030]
    omega
  exact Nat.le_trans (Nat.mul_le_mul_left 100 hc) h

/-- Above the 225 Mt CO2e statutory cap, extra net removals do not lower counted 2030 net
    emissions (without prejudice to the Art. 4(2) legislative review). -/
theorem removals_above_cap_eq (g r₁ r₂ : Nat)
    (h₁ : maxNetRemovals2030 ≤ r₁) (h₂ : maxNetRemovals2030 ≤ r₂) :
    countedNet2030 g r₁ = countedNet2030 g r₂ := by
  simp only [countedNet2030, creditedRemovals2030]
  have e1 : min r₁ maxNetRemovals2030 = maxNetRemovals2030 := Nat.min_eq_right h₁
  have e2 : min r₂ maxNetRemovals2030 = maxNetRemovals2030 := Nat.min_eq_right h₂
  rw [e1, e2]

/-- Counterexample showing the Art. 4(1) 225 Mt cap bites: with a 4 800 Mt CO2e 1990 baseline,
    2 450 Mt gross emissions and 310 Mt removals, uncapped net emissions (2 140 Mt) are below
    45 % (2 160 Mt), yet the 225 Mt cap gives 2 225 Mt counted net emissions and fails the test. -/
theorem removals_cap_counterexample :
    100 * (2450000000 - 310000000) ≤ 45 * 4800000000 ∧
      meets2030Target 4800000000 2450000000 310000000 = false := by
  decide

/-- Art. 4(2): deadline by which the Commission had to review relevant Union legislation for the
    2030 target and climate-neutrality objective (30 June 2021). -/
def review2030Deadline : Date := ⟨2021, 6, 30⟩

theorem review2030Deadline_valid : review2030Deadline.Valid := by decide

/-- Art. 4(2), third subparagraph: Commission legislative monitoring and corrective action flag
    where the foreseen combined outcome of legislative procedures would miss the 2030 target. -/
def legislativeCorrectiveActionNeeded (foreseenOutcomeMeets2030 : Bool) : Bool :=
  !foreseenOutcomeMeets2030

/-- Art. 4(3) (inserted by Regulation 2026/667): 2040 target year. -/
def target2040Year : Nat := 2040

/-- Art. 4(3) (Regulation 2026/667): binding Union 2040 climate target (90 % reduction of net GHG
    emissions compared to 1990 levels). -/
def target2040ReductionPct : Nat := 90

/-- Art. 4(5)(a) (Regulation 2026/667): domestic net reduction floor corresponding to full 5 % use
    of high-quality international credits (85 % domestic reduction compared to 1990 levels). -/
def target2040DomesticFloorPct : Nat := 85

/-- Art. 4(5)(a) (Regulation 2026/667): maximum share of 1990 Union net emissions that may be
    met through high-quality Paris Agreement Art. 6 international credits (5 %). -/
def maxIntlCreditsPct : Nat := 5

/-- Art. 4(5)(a): temporal regime for international credits under Article 6 of the Paris
    Agreement (pilot period 2031 to 2035 may be considered; contribution towards 2040 target from
    2036). -/
inductive IntlCreditPeriod where
  | prePilot
  | pilotMayBeConsidered
  | contributionFrom2036
  deriving DecidableEq, Repr

/-- Art. 4(5)(a): international-credit regime applicable in calendar year `y`. -/
def intlCreditPeriod (y : Nat) : IntlCreditPeriod :=
  if y < 2031 then .prePilot
  else if y ≤ 2035 then .pilotMayBeConsidered
  else .contributionFrom2036

/-- Art. 4(5)(a): maximum international credits usable towards the 2040 target in tCO2e, rounded
    down so credited units never exceed 5 % of 1990 Union net emissions. -/
def maxIntlCredits2040 (base1990 : Nat) : Nat :=
  base1990 * maxIntlCreditsPct / 100

/-- Art. 4(5)(a): international credits recognised in year `y` (zero before 2036; capped at 5 % of
    1990 Union net emissions from 2036 on). -/
def creditedIntl2040 (year base1990 intlCredits : Nat) : Nat :=
  if year < 2036 then 0 else min intlCredits (maxIntlCredits2040 base1990)

/-- Art. 4(3) and Art. 4(5)(a): compliance with the binding 90 % 2040 target using domestic net
    emissions `domesticNet` and international credits `intlCredits` (net counted emissions at most
    10 % of 1990 levels). -/
def meets2040Target (base1990 domesticNet intlCredits : Nat) : Bool :=
  decide (100 * (domesticNet - creditedIntl2040 2040 base1990 intlCredits) ≤ 10 * base1990)

/-- Art. 4(5)(a): domestic 85 % reduction floor (domestic net emissions at most 15 % of 1990
    levels). -/
def meets2040DomesticFloor (base1990 domesticNet : Nat) : Bool :=
  decide (100 * domesticNet ≤ 15 * base1990)

/-- Art. 4(5)(a): because international credits are capped at 5 % of 1990 net emissions, meeting
    the 90 % 2040 target mathematically forces at least an 85 % domestic reduction. -/
theorem meets2040Target_implies_domestic85 {base1990 domesticNet intlCredits : Nat}
    (h : meets2040Target base1990 domesticNet intlCredits = true) :
    meets2040DomesticFloor base1990 domesticNet = true := by
  unfold meets2040Target at h
  unfold meets2040DomesticFloor
  simp only [decide_eq_true_eq] at h ⊢
  have hc : creditedIntl2040 2040 base1990 intlCredits ≤ maxIntlCredits2040 base1990 := by
    simp only [creditedIntl2040]
    split
    · exact Nat.zero_le _
    · exact Nat.min_le_right _ _
  have hm : 100 * maxIntlCredits2040 base1990 ≤ 5 * base1990 := by
    simp only [maxIntlCredits2040, maxIntlCreditsPct]
    omega
  have hmul : 100 * domesticNet ≤
      100 * (domesticNet - creditedIntl2040 2040 base1990 intlCredits) +
        100 * creditedIntl2040 2040 base1990 intlCredits := by
    omega
  omega

/-- Achieving the 85 % domestic floor for 2040 implies meeting the uncapped 55 % 2030 level. -/
theorem meets2040Domestic85_implies_meets2030Uncapped {base1990 net : Nat}
    (h : meets2040DomesticFloor base1990 net = true) :
    100 * net ≤ 45 * base1990 := by
  simp only [meets2040DomesticFloor, decide_eq_true_eq] at h
  omega

/-- Climate neutrality (zero net domestic emissions) satisfies the 2040 target for any credit
    level. -/
theorem climateNeutral_meets2040Target {base1990 gross rem credits : Nat}
    (h : isClimateNeutral gross rem = true) :
    meets2040Target base1990 (gross - rem) credits = true := by
  simp only [isClimateNeutral, decide_eq_true_eq] at h
  unfold meets2040Target
  simp only [decide_eq_true_eq]
  have hzero : gross - rem = 0 := Nat.sub_eq_zero_of_le h
  simp [hzero]

/-- International credits are never credited before 2036 under Art. 4(5)(a). -/
theorem intlCredits_zero_before_2036 {year base1990 c : Nat} (hy : year < 2036) :
    creditedIntl2040 year base1990 c = 0 := by
  simp [creditedIntl2040, hy]

/-- Offering international credits beyond 5 % of 1990 net emissions yields no extra credit. -/
theorem intlCredits_above_cap_eq (year base1990 c₁ c₂ : Nat)
    (h₁ : maxIntlCredits2040 base1990 ≤ c₁) (h₂ : maxIntlCredits2040 base1990 ≤ c₂) :
    creditedIntl2040 year base1990 c₁ = creditedIntl2040 year base1990 c₂ := by
  simp only [creditedIntl2040]
  split
  · rfl
  · rw [Nat.min_eq_right h₁, Nat.min_eq_right h₂]

/-- Counterexample: 84 % domestic cut (16 % domestic net) plus 7 % international credits misses
    the 2040 target because international credits are capped at 5 % (leaving 11 % > 10 %). -/
theorem intlCredits_cap_counterexample :
    100 * (160 - 70) ≤ 10 * 1000 ∧
      meets2040Target 1000 160 70 = false := by
  decide

/-- Art. 4(5)(a): quality and integrity safeguards required for international credits. -/
structure IntlCreditSafeguards where
  parisCompatibleTrajectories : Bool
  environmentalIntegrity : Bool
  noDoubleCounting : Bool
  additionality : Bool
  permanence : Bool
  transparentGovernance : Bool
  strongMRV : Bool
  economicSocialEnvCoBenefits : Bool
  humanRightsSafeguards : Bool
  highAdaptationProceedsShare : Bool
  mitigationBenefitsSharing : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5)(a): all quality criteria for international credits are satisfied. -/
def satisfiesCreditSafeguards (s : IntlCreditSafeguards) : Bool :=
  s.parisCompatibleTrajectories && s.environmentalIntegrity && s.noDoubleCounting &&
    s.additionality && s.permanence && s.transparentGovernance && s.strongMRV &&
    s.economicSocialEnvCoBenefits && s.humanRightsSafeguards &&
    s.highAdaptationProceedsShare && s.mitigationBenefitsSharing

/-- Art. 4(5)(a) to (t) (Regulation 2026/667): the twenty elements that the Commission must
    ensure are appropriately reflected in post-2030 legislative proposals. -/
inductive Art4_5Element where
  | intlCreditsUpTo5PctFrom2036
  | domesticPermanentRemovalsETS
  | crossSectorFlexibility
  | realisticCarbonRemovalsContribution
  | naturalSinksAndBiodiversity
  | costEfficiencyAndSolidarityPost2030
  | bestAvailableScienceIPCCAdvisoryBoard
  | socialEconomicEnvImpactsCompetitiveness
  | costOfInactionVsAction
  | fairJustSociallyBalancedTransition
  | simplificationTechNeutralityCostEffectiveness
  | climateActionDriverForInvestmentInnovation
  | resilienceAndCarbonLeakageProtection
  | bestAvailableScalableTechnologies
  | energyAffordabilitySecurityEfficiencyFirst
  | zeroLowCarbonTransportAndHeavyDuty
  | fairnessAndSolidarityBetweenWithinMS
  | environmentalEffectivenessAndFoodSecurity
  | investmentNeedsPublicPrivateFinance
  | internationalDevelopmentsParisUNFCCC
  deriving DecidableEq, Repr

/-- Complete list of the 20 review elements in Art. 4(5)(a) to (t). -/
def allArt4_5Elements : List Art4_5Element :=
  [.intlCreditsUpTo5PctFrom2036, .domesticPermanentRemovalsETS, .crossSectorFlexibility,
   .realisticCarbonRemovalsContribution, .naturalSinksAndBiodiversity,
   .costEfficiencyAndSolidarityPost2030, .bestAvailableScienceIPCCAdvisoryBoard,
   .socialEconomicEnvImpactsCompetitiveness, .costOfInactionVsAction,
   .fairJustSociallyBalancedTransition, .simplificationTechNeutralityCostEffectiveness,
   .climateActionDriverForInvestmentInnovation, .resilienceAndCarbonLeakageProtection,
   .bestAvailableScalableTechnologies, .energyAffordabilitySecurityEfficiencyFirst,
   .zeroLowCarbonTransportAndHeavyDuty, .fairnessAndSolidarityBetweenWithinMS,
   .environmentalEffectivenessAndFoodSecurity, .investmentNeedsPublicPrivateFinance,
   .internationalDevelopmentsParisUNFCCC]

theorem mem_allArt4_5Elements (e : Art4_5Element) : e ∈ allArt4_5Elements := by
  cases e <;> decide

/-- Art. 4(6): deadline within six months of the second global stocktake under Art. 14 of the
    Paris Agreement for any Commission proposal to revise the 2040 target (Regulation 1182/71). -/
def target2040RevisionDeadline (hol : List Date) (secondStocktake : Date) : Date :=
  periodEndDate hol secondStocktake (.months 6)

/-- Art. 4(7): international developments and Paris NDC common-time-frame review context. -/
structure InternationalReviewContext where
  parisAlignmentAssessed : Bool
  ndcCommonTimeFramesConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 4(8) (inserted by Regulation 2026/667): date of the `k`-th biennial Commission
    assessment and report on intermediate targets and decarbonisation trajectories (6 March 2027
    and every two years thereafter). -/
def biennialImplementationReportDate (k : Nat) : Date :=
  ⟨2027 + 2 * k, 3, 6⟩

theorem biennialImplementationReportDate_valid (k : Nat) :
    (biennialImplementationReportDate k).Valid := by
  have hd : daysInMonth (2027 + 2 * k) 3 = 31 := by simp [daysInMonth]
  simp only [biennialImplementationReportDate, Date.Valid, hd]
  omega

/-- Each subsequent biennial implementation report under Art. 4(8) falls strictly later. -/
theorem biennialImplementationReportDate_strictMono {a b : Nat} (h : a < b) :
    biennialImplementationReportDate a < biennialImplementationReportDate b := by
  apply Date.toDays_lt_of_key_lt (biennialImplementationReportDate_valid a)
    (biennialImplementationReportDate_valid b)
  simp only [biennialImplementationReportDate, Date.key]
  omega

/-! ## Art. 5: Adaptation to climate change -/

/-- Art. 5(5): deadline by which the Commission shall adopt guidelines on material physical
    climate risks (30 July 2022). -/
def physicalRiskGuidelinesDeadline : Date := ⟨2022, 7, 30⟩

theorem physicalRiskGuidelinesDeadline_valid : physicalRiskGuidelinesDeadline.Valid := by decide

/-- Art. 5(1) to (3): Union and Member State adaptation coherence and Union strategy duties. -/
structure UnionAdaptationDuty where
  continuousProgressParisArt7 : Bool
  unionStrategyAdopted : Bool
  regularlyReviewedWithArt6_2b : Bool
  coherentAndIntegratedAcrossPolicies : Bool
  focusOnVulnerableWithCivilSociety : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): checks the Union-level adaptation obligations. -/
def satisfiesUnionAdaptationDuty (u : UnionAdaptationDuty) : Bool :=
  u.continuousProgressParisArt7 && u.unionStrategyAdopted && u.regularlyReviewedWithArt6_2b &&
    u.coherentAndIntegratedAcrossPolicies && u.focusOnVulnerableWithCivilSociety

/-- Art. 5(4): Member State national adaptation strategy and plan requirements. -/
structure NationalAdaptationDuty where
  adoptedAndImplemented : Bool
  considersUnionStrategy : Bool
  robustVulnerabilityAnalysesAndIndicators : Bool
  bestAvailableScience : Bool
  coversAgricultureWaterFoodSecurity : Bool
  promotesNatureBasedAndEcosystemAdaptation : Bool
  regularlyUpdated : Bool
  reportedUnderGovernanceArt19_1 : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): checks compliance with national adaptation strategy obligations. -/
def satisfiesArt5_4 (d : NationalAdaptationDuty) : Bool :=
  d.adoptedAndImplemented && d.considersUnionStrategy &&
    d.robustVulnerabilityAnalysesAndIndicators && d.bestAvailableScience &&
    d.coversAgricultureWaterFoodSecurity && d.promotesNatureBasedAndEcosystemAdaptation &&
    d.regularlyUpdated && d.reportedUnderGovernanceArt19_1

/-! ## Art. 6: Assessment of Union progress and measures -/

/-- Art. 6(1), Art. 6(2) and Art. 7(1): deadline for the `k`-th five-year Commission assessment
    (30 September 2023 for `k = 0`, and every five years thereafter). -/
def fiveYearAssessmentDeadline (k : Nat) : Date :=
  ⟨2023 + 5 * k, 9, 30⟩

theorem fiveYearAssessmentDeadline_valid (k : Nat) :
    (fiveYearAssessmentDeadline k).Valid := by
  have hd : daysInMonth (2023 + 5 * k) 9 = 30 := by simp [daysInMonth]
  simp only [fiveYearAssessmentDeadline, Date.Valid, hd]
  omega

/-- Each subsequent five-year assessment deadline under Arts. 6 and 7 falls strictly later. -/
theorem fiveYearAssessmentDeadline_strictMono {a b : Nat} (h : a < b) :
    fiveYearAssessmentDeadline a < fiveYearAssessmentDeadline b := by
  apply Date.toDays_lt_of_key_lt (fiveYearAssessmentDeadline_valid a)
    (fiveYearAssessmentDeadline_valid b)
  simp only [fiveYearAssessmentDeadline, Date.key]
  omega

/-- Art. 6(1) and (2): scope of the five-yearly Union assessment submitted alongside the State of
    the Energy Union report (Art. 35 of Regulation 2018/1999) to Parliament and Council. -/
structure UnionAssessmentFindings where
  progressMitigationSufficient : Bool
  progressAdaptationSufficient : Bool
  unionMeasuresMitigationConsistent : Bool
  unionMeasuresAdaptationConsistent : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the Commission must take necessary measures in accordance with the Treaties
    whenever Union measures are inconsistent with Art. 2(1) or Art. 5, or progress on either is
    insufficient. -/
def unionActionRequired (f : UnionAssessmentFindings) : Bool :=
  !f.progressMitigationSufficient || !f.progressAdaptationSufficient ||
    !f.unionMeasuresMitigationConsistent || !f.unionMeasuresAdaptationConsistent

theorem allSatisfactory_no_union_action :
    unionActionRequired ⟨true, true, true, true⟩ = false := by decide

/-- Art. 6(4): pre-adoption climate consistency assessment for every Commission draft measure or
    legislative proposal, including budgetary proposals. -/
structure DraftMeasureCheck where
  assessedBeforeAdoption : Bool
  checkedAgainstNeutrality2050 : Bool
  checkedAgainst2030And2040Targets : Bool
  checkedAgainstAdaptationArt5 : Bool
  includedInImpactAssessment : Bool
  publishedAtAdoption : Bool
  alignedWithRegulation : Bool
  reasonsForNonAlignmentProvided : Bool
  deriving DecidableEq, Repr

/-- Art. 6(4): a draft measure or proposal complies when assessed before adoption, included in any
    impact assessment, published at adoption, and either aligned or accompanied by reasons for
    non-alignment. -/
def draftMeasureCompliant (c : DraftMeasureCheck) : Bool :=
  c.assessedBeforeAdoption && c.checkedAgainstNeutrality2050 &&
    c.checkedAgainst2030And2040Targets && c.checkedAgainstAdaptationArt5 &&
    c.includedInImpactAssessment && c.publishedAtAdoption &&
    (c.alignedWithRegulation || c.reasonsForNonAlignmentProvided)

/-- Art. 6(4): non-alignment without reasons fails compliance. -/
theorem nonAligned_without_reasons_fails (c : DraftMeasureCheck)
    (hna : c.alignedWithRegulation = false) (hnr : c.reasonsForNonAlignmentProvided = false) :
    draftMeasureCompliant c = false := by
  simp [draftMeasureCompliant, hna, hnr]

/-! ## Art. 7: Assessment of national measures -/

/-- Art. 7(1): national assessment sources (NECPs, national long-term strategies, biennial progress
    reports under Regulation 2018/1999) checked for consistency with Arts. 2(1) and 5. -/
structure NationalMeasureAssessment where
  collectiveProgressConsidered : Bool
  nationalMitigationConsistent : Bool
  nationalAdaptationConsistent : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the Commission may issue public recommendations to a Member State when, after
    considering Art. 6(1) collective progress, national measures are inconsistent with Art. 2(1)
    or Art. 5. -/
def mayIssueRecommendation (a : NationalMeasureAssessment) : Bool :=
  a.collectiveProgressConsidered &&
    (!a.nationalMitigationConsistent || !a.nationalAdaptationConsistent)

/-- Art. 7(3)(a): deadline within six months of receipt for a Member State to notify the
    Commission how it intends to take due account of recommendations (Regulation 1182/71). -/
def memberStateNotificationDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 6)

/-- A six-month Member State notification deadline never falls before receipt of the
    recommendations. -/
theorem receipt_le_memberStateNotificationDeadline (hol : List Date) {receipt : Date}
    (hr : receipt.Valid) :
    receipt ≤ memberStateNotificationDeadline hol receipt := by
  change receipt.toDays ≤ (periodEndDate hol receipt (.months 6)).toDays
  simp only [periodEndDate, Date.toDays_ofDays]
  have h1 : receipt.toDays ≤ (receipt.addMonths 6).toDays := Date.toDays_le_addMonths hr 6
  have h2 : Period.lastDay receipt (.months 6) ≤ periodEnd hol receipt (.months 6) :=
    lastDay_le_periodEnd hol receipt (.months 6)
  exact Nat.le_trans h1 h2

/-- A later receipt date never yields an earlier notification deadline (Art. 7(3)(a)). -/
theorem memberStateNotificationDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) (hol : List Date) :
    memberStateNotificationDeadline hol a ≤ memberStateNotificationDeadline hol b := by
  change (periodEndDate hol a (.months 6)).toDays ≤ (periodEndDate hol b (.months 6)).toDays
  simp only [periodEndDate, Date.toDays_ofDays]
  exact periodEnd_mono ha hb h hol (.months 6)

/-- Art. 7(3)(b): calendar year of the following NECP progress report in which the Member State
    must report on how it took due account of recommendations (year following issue). -/
def memberStateProgressReportYear (issueYear : Nat) : Nat :=
  issueYear + 1

/-- Art. 7(3)(a) to (c): Member State follow-up obligations on Commission recommendations. -/
structure RecommendationFollowUp where
  notifiedWithinSixMonths : Bool
  solidarityObserved : Bool
  reportedInFollowingYearNECPReport : Bool
  addressedOrSubstantiallyAddressed : Bool
  reasoningProvidedIfUnaddressed : Bool
  complementaryToEuropeanSemesterCSR : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3): compliance with recommendation follow-up duties. -/
def followUpCompliant (f : RecommendationFollowUp) : Bool :=
  f.notifiedWithinSixMonths && f.solidarityObserved &&
    f.reportedInFollowingYearNECPReport &&
    (f.addressedOrSubstantiallyAddressed || f.reasoningProvidedIfUnaddressed) &&
    f.complementaryToEuropeanSemesterCSR

/-- Art. 7(3)(b): failing to address recommendations (or a substantial part thereof) without
    providing reasoning fails compliance. -/
theorem unaddressed_requires_reasoning (f : RecommendationFollowUp)
    (h1 : f.addressedOrSubstantiallyAddressed = false)
    (h2 : f.reasoningProvidedIfUnaddressed = false) :
    followUpCompliant f = false := by
  simp [followUpCompliant, h1, h2]

/-! ## Art. 8: Common provisions on Commission assessment -/

/-- Art. 8(1) and (2): trajectory regime for the `k`-th five-year assessment (`k = 0` is 2023,
    `k = 1` is 2028, `k >= 2` is 2033 onwards). -/
inductive TrajectoryRegime where
  /-- Art. 8(1): first and second assessments link 2030, 2040 (now adopted) and 2050. -/
  | twoSegment2030_2040_2050
  /-- Art. 8(2): subsequent assessments link 2040 and 2050. -/
  | post2040Segment
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): regime governing the `k`-th assessment (0-based). -/
def assessmentTrajectoryRegime (k : Nat) : TrajectoryRegime :=
  if k < 2 then .twoSegment2030_2040_2050 else .post2040Segment

/-- Art. 8(1) and (2): indicative linear trajectory of Union net GHG emissions as a share of 1990
    net emissions in basis points (`10000 bp = 100 %`), linking 4500 bp (2030, Art. 4(1)),
    1000 bp (2040, Art. 4(3)), and 0 bp (2050, Art. 2(1)). -/
def trajectoryBp (y : Nat) : Nat :=
  if y ≤ 2030 then 4500
  else if y ≤ 2040 then 4500 - 350 * (y - 2030)
  else if y ≤ 2050 then 1000 - 100 * (y - 2040)
  else 0

/-- Pre-2026 single linear trajectory linking 4500 bp (2030) directly to 0 bp (2050) without an
    adopted 2040 target (225 bp/year). -/
def pre2026TrajectoryBp (y : Nat) : Nat :=
  if y ≤ 2030 then 4500
  else if y ≤ 2050 then 4500 - 225 * (y - 2030)
  else 0

/-- Key statutory anchor points on the indicative linear trajectory. -/
theorem trajectoryBp_anchors :
    trajectoryBp 2030 = 4500 ∧ trajectoryBp 2040 = 1000 ∧ trajectoryBp 2050 = 0 := by
  decide

/-- The indicative linear trajectory never increases over time. -/
theorem trajectoryBp_antitone {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    trajectoryBp y₂ ≤ trajectoryBp y₁ := by
  simp only [trajectoryBp]
  repeat (first | omega | split)

/-- Between 2030 and 2050, the indicative linear trajectory decreases strictly each year. -/
theorem trajectoryBp_strictly_decreasing {y₁ y₂ : Nat}
    (h1 : 2030 ≤ y₁) (h12 : y₁ < y₂) (h2 : y₂ ≤ 2050) :
    trajectoryBp y₂ < trajectoryBp y₁ := by
  simp only [trajectoryBp]
  repeat (first | omega | split)

/-- Adding the 90 % 2040 target (Regulation 2026/667) strictly tightens the indicative linear
    pathway for every year strictly between 2030 and 2050 (by 12.5 percentage points at 2040). -/
theorem reg2026_tightens_trajectory {y : Nat} (h1 : 2030 < y) (h2 : y < 2050) :
    trajectoryBp y < pre2026TrajectoryBp y := by
  simp only [trajectoryBp, pre2026TrajectoryBp]
  repeat (first | omega | split)

/-- Art. 8(3)(a) to (e): mandatory minimum evidentiary sources for Arts. 6 and 7 assessments. -/
inductive AssessmentEvidenceSource where
  /-- (a) information submitted under Regulation (EU) 2018/1999. -/
  | governanceReg2018_1999
  /-- (b) reports of the EEA, Advisory Board and Commission Joint Research Centre. -/
  | eeaAdvisoryBoardJRC
  /-- (c) EU/global statistics, Copernicus, climate loss data and costs of inaction. -/
  | statsCopernicusLossesInaction
  /-- (d) best available and most recent scientific evidence (IPCC, IPBES, others). -/
  | bestAvailableScienceIPCCIPBES
  /-- (e) supplementary information on environmentally sustainable investment (incl. Reg 2020/852). -/
  | sustainableInvestmentTaxonomy
  deriving DecidableEq, Repr

def allAssessmentEvidenceSources : List AssessmentEvidenceSource :=
  [.governanceReg2018_1999, .eeaAdvisoryBoardJRC, .statsCopernicusLossesInaction,
   .bestAvailableScienceIPCCIPBES, .sustainableInvestmentTaxonomy]

theorem mem_allAssessmentEvidenceSources (s : AssessmentEvidenceSource) :
    s ∈ allAssessmentEvidenceSources := by
  cases s <;> decide

/-- Art. 8(4): the EEA assists the Commission in preparing Arts. 6 and 7 assessments in
    accordance with its annual work programme. -/
def eeaAssistsAssessments (inAnnualWorkProgramme : Bool) : Bool :=
  inAnnualWorkProgramme

/-! ## Art. 9 and Art. 10: Public participation and sectoral roadmaps -/

/-- Art. 9(1) and (2): Commission public participation and Climate Pact duties. -/
structure PublicParticipationProcess where
  inclusiveAndAccessibleAllLevels : Bool
  engagesSocialPartnersAcademiaBusinessCitizensCivilSociety : Bool
  usesClimatePactAndInstruments : Bool
  diffusesScienceBasedInfoSocialAndGenderEquality : Bool
  deriving DecidableEq, Repr

/-- Art. 9: checks compliance with public participation obligations. -/
def satisfiesArt9 (p : PublicParticipationProcess) : Bool :=
  p.inclusiveAndAccessibleAllLevels &&
    p.engagesSocialPartnersAcademiaBusinessCitizensCivilSociety &&
    p.usesClimatePactAndInstruments &&
    p.diffusesScienceBasedInfoSocialAndGenderEquality

/-- Art. 10: voluntary sectoral roadmaps towards the Art. 2(1) climate-neutrality objective. -/
structure SectoralRoadmap where
  sectorChoosesToPrepare : Bool
  indicativeAndVoluntary : Bool
  towardsClimateNeutralityArt2_1 : Bool
  commissionMonitorsAndFacilitatesDialogue : Bool
  deriving DecidableEq, Repr

/-- Art. 10: a sector's choice not to prepare a roadmap never creates non-compliance; when a
    sector chooses to prepare one, it must be indicative/voluntary towards Art. 2(1) with
    Commission monitoring and dialogue. -/
def sectoralRoadmapCompliant (r : SectoralRoadmap) : Bool :=
  !r.sectorChoosesToPrepare ||
    (r.indicativeAndVoluntary && r.towardsClimateNeutralityArt2_1 &&
      r.commissionMonitorsAndFacilitatesDialogue)

theorem sectoralRoadmap_voluntary (r : SectoralRoadmap) (h : r.sectorChoosesToPrepare = false) :
    sectoralRoadmapCompliant r = true := by
  simp [sectoralRoadmapCompliant, h]

/-! ## Art. 11: Review -/

/-- Art. 11 (and Art. 13(9)): deadline within six months of each global stocktake under Art. 14
    of the Paris Agreement for the Commission's review report (Regulation 1182/71). -/
def stocktakeReviewDeadline (hol : List Date) (stocktakeDate : Date) : Date :=
  periodEndDate hol stocktakeDate (.months 6)

theorem stocktakeReviewDeadline_eq_revision (hol : List Date) (d : Date) :
    stocktakeReviewDeadline hol d = target2040RevisionDeadline hol d := rfl

/-- Art. 11(a) to (i) (as amended by Regulation 2026/667): mandatory review considerations. -/
inductive ReviewFactor where
  /-- (a) best available and most recent scientific evidence (IPCC and Advisory Board). -/
  | scientificEvidenceIPCCAdvisoryBoard
  /-- (b) international developments and Paris Agreement long-term objectives. -/
  | internationalDevelopmentsParis
  /-- (c) global competitiveness of European industries (energy-intensive and SMEs). -/
  | globalCompetitivenessIndustrySMEs
  /-- (d) evolution of energy prices and impact on industries and households. -/
  | energyPricesImpact
  /-- (e) socioeconomic impacts including effects on employment. -/
  | socioeconomicAndEmployment
  /-- (f) technological advances and deployment of innovative technologies. -/
  | technologicalAdvances
  /-- (g) estimated net removals at Union level and 2040 target adjustment safeguards. -/
  | netRemovalsShortfallCheck
  /-- (h) progress towards intermediate targets. -/
  | intermediateTargetProgress
  /-- (i) flexibility for Member States to use high-quality international credits up to 5 %. -/
  | internationalCreditsFlexibility
  deriving DecidableEq, Repr

def allReviewFactors : List ReviewFactor :=
  [.scientificEvidenceIPCCAdvisoryBoard, .internationalDevelopmentsParis,
   .globalCompetitivenessIndustrySMEs, .energyPricesImpact, .socioeconomicAndEmployment,
   .technologicalAdvances, .netRemovalsShortfallCheck, .intermediateTargetProgress,
   .internationalCreditsFlexibility]

theorem mem_allReviewFactors (f : ReviewFactor) : f ∈ allReviewFactors := by
  cases f <;> decide

/-- Art. 11(g) (Regulation 2026/667): shortfall in estimated 2040 net natural removals relative to
    the level required for the 2040 target (`expected - actual`, zero if no shortfall). -/
def naturalRemovalsShortfall (expectedRemovals actualRemovals : Nat) : Nat :=
  expectedRemovals - actualRemovals

/-- Art. 11(g): a proposed adjustment to the 2040 intermediate target is lawful only if it stays
    within the limits of the removals shortfall and does not come at the expense of other
    economic sectors. -/
def shortfallAdjustmentLawful (expectedRemovals actualRemovals proposedAdjustment : Nat)
    (burdensOtherSectors : Bool) : Bool :=
  decide (proposedAdjustment ≤ naturalRemovalsShortfall expectedRemovals actualRemovals) &&
    !burdensOtherSectors

/-- Art. 11(g): without a shortfall in net natural removals, no downward target adjustment is
    permitted. -/
theorem no_shortfall_no_adjustment {expected actual adj : Nat} {b : Bool}
    (hne : expected ≤ actual) (hlaw : shortfallAdjustmentLawful expected actual adj b = true) :
    adj = 0 := by
  unfold shortfallAdjustmentLawful at hlaw
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hlaw
  simp only [naturalRemovalsShortfall] at hlaw
  omega

/-- Art. 11(g): a shortfall adjustment may never shift extra burden onto other economic sectors. -/
theorem adjustment_cannot_burden_other_sectors (expected actual adj : Nat) :
    shortfallAdjustmentLawful expected actual adj true = false := by
  simp [shortfallAdjustmentLawful]

/-- Art. 11, second paragraph: accompanying legislative proposals and enabling-framework measures. -/
structure ReviewPackage where
  reportSubmittedInTime : Bool
  allNineFactorsConsidered : Bool
  enablingFrameworkMeasuresIncludedWhenAppropriate : Bool
  securesCompetitivenessProsperityCohesion : Bool
  deriving DecidableEq, Repr

/-! ## Art. 13: Amendments to Regulation (EU) 2018/1999 -/

/-- Art. 13(1) to (11): the eleven amending provisions modifying Regulation (EU) 2018/1999. -/
inductive GovernanceAmendment where
  /-- (1) Art. 1(1)(a): reference to Art. 2(1) climate-neutrality objective. -/
  | art1_1_a_climateNeutrality
  /-- (2) Art. 2(7): projections for six future years ending in 0 or 5 after reporting year. -/
  | art2_7_projections
  /-- (3) Art. 3(2)(f): NECP impact assessment consistency with Art. 2(1). -/
  | art3_2_f_necpImpact
  /-- (4) Art. 8(2)(e): contribution of existing/planned measures to Art. 2(1). -/
  | art8_2_e_measuresContribution
  /-- (5) Art. 11: multilevel climate and energy dialogue. -/
  | art11_multilevelDialogue
  /-- (6) Art. 15(1) and (3)(c): national long-term strategies (2020, 2029, every 10 years). -/
  | art15_longTermStrategies
  /-- (7) Art. 17(2)(a) and (4): biennial progress reports and fossil-fuel subsidy methodology. -/
  | art17_progressReports
  /-- (8) Art. 29(1)(b): Commission assessment of Member State progress towards Art. 2(1). -/
  | art29_1_b_progressAssessment
  /-- (9) Art. 45: Governance review within six months of each Paris global stocktake. -/
  | art45_review
  /-- (10) Annex I Part 1, Section A point 3.1.1(i) and Section B point 5.5. -/
  | annexI_part1
  /-- (11) Annex VI point (c)(viii): policy/measure contribution to Art. 2(1). -/
  | annexVI_c_viii
  deriving DecidableEq, Repr

def allGovernanceAmendments : List GovernanceAmendment :=
  [.art1_1_a_climateNeutrality, .art2_7_projections, .art3_2_f_necpImpact,
   .art8_2_e_measuresContribution, .art11_multilevelDialogue, .art15_longTermStrategies,
   .art17_progressReports, .art29_1_b_progressAssessment, .art45_review,
   .annexI_part1, .annexVI_c_viii]

theorem mem_allGovernanceAmendments (a : GovernanceAmendment) : a ∈ allGovernanceAmendments := by
  cases a <;> decide

/-- Art. 13(2) (amending Art. 2(7) of Regulation 2018/1999): first year strictly after
    `reportingYear` ending in `0` or `5`. -/
def firstProjectionYear (reportingYear : Nat) : Nat :=
  ((reportingYear / 5) + 1) * 5

/-- Art. 13(2) (amending Art. 2(7) of Regulation 2018/1999): minimum sequence of six future
    projection years ending in `0` or `5`, immediately following `reportingYear`. -/
def projectionYears (reportingYear : Nat) : List Nat :=
  (List.range 6).map (fun i => firstProjectionYear reportingYear + 5 * i)

/-- Art. 13(2): the statutory projection sequence contains six years. -/
theorem projectionYears_length (reportingYear : Nat) :
    (projectionYears reportingYear).length = 6 := by
  simp [projectionYears]

/-- Art. 13(2): every year in `projectionYears` ends with `0` or `5`. -/
theorem projectionYears_ends_0_or_5 (reportingYear yr : Nat)
    (h : yr ∈ projectionYears reportingYear) : yr % 5 = 0 := by
  simp only [projectionYears, firstProjectionYear, List.mem_map, List.mem_range] at h
  obtain ⟨i, _, rfl⟩ := h
  omega

/-- Art. 13(2): every year in `projectionYears` strictly follows the reporting year. -/
theorem projectionYears_gt_reporting (reportingYear yr : Nat)
    (h : yr ∈ projectionYears reportingYear) : reportingYear < yr := by
  simp only [projectionYears, firstProjectionYear, List.mem_map, List.mem_range] at h
  obtain ⟨i, _, rfl⟩ := h
  omega

/-- Art. 13(6)(a) (amending Art. 15(1) of Regulation 2018/1999): minimum perspective in years
    for national long-term strategies (30 years). -/
def longTermStrategyHorizonYears : Nat := 30

/-- Art. 13(6)(a) (amending Art. 15(1) of Regulation 2018/1999): recommended update cadence in
    years where necessary (5 years). -/
def longTermStrategyUpdateYears : Nat := 5

/-- Art. 13(6)(a) (amending Art. 15(1) of Regulation 2018/1999): submission deadline for the
    `k`-th national long-term strategy (1 January 2020, then 1 January 2029 and every 10 years
    thereafter). -/
def longTermStrategyDeadline : Nat → Date
  | 0 => ⟨2020, 1, 1⟩
  | k + 1 => ⟨2029 + 10 * k, 1, 1⟩

theorem longTermStrategyDeadline_valid (k : Nat) : (longTermStrategyDeadline k).Valid := by
  cases k with
  | zero => decide
  | succ k =>
    have hd : daysInMonth (2029 + 10 * k) 1 = 31 := by simp [daysInMonth]
    simp only [longTermStrategyDeadline, Date.Valid, hd]
    omega

theorem longTermStrategyDeadline_strictMono {a b : Nat} (h : a < b) :
    longTermStrategyDeadline a < longTermStrategyDeadline b := by
  apply Date.toDays_lt_of_key_lt (longTermStrategyDeadline_valid a)
    (longTermStrategyDeadline_valid b)
  cases a with
  | zero =>
    cases b with
    | zero => omega
    | succ b => simp only [longTermStrategyDeadline, Date.key]; omega
  | succ a =>
    cases b with
    | zero => omega
    | succ b => simp only [longTermStrategyDeadline, Date.key]; omega

/-- Art. 13(9) (amending Art. 45 of Regulation 2018/1999): Governance review deadline matches the
    six-month global stocktake review deadline of Art. 11. -/
theorem governanceReview_eq_stocktakeReview (hol : List Date) (stocktakeDate : Date) :
    stocktakeReviewDeadline hol stocktakeDate = periodEndDate hol stocktakeDate (.months 6) := rfl

/-! ## Art. 14: Entry into force -/

/-- Art. 14: Official Journal publication date of Regulation (EU) 2021/1119 (9 July 2021). -/
def publishedDate : Date := ⟨2021, 7, 9⟩

/-- Art. 14: entry into force on the twentieth day following OJ publication. -/
def entryIntoForceDate : Date :=
  entryIntoForce publishedDate none

/-- Art. 14: Regulation (EU) 2021/1119 entered into force on 29 July 2021. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2021, 7, 29⟩ := by decide

/-- Art. 3 of amending Regulation (EU) 2026/667: Official Journal publication date (18 March 2026). -/
def reg2026_667PublishedDate : Date := ⟨2026, 3, 18⟩

/-- Art. 3 of amending Regulation (EU) 2026/667: entry into force on the twentieth day following
    publication. -/
def reg2026_667EntryIntoForceDate : Date :=
  entryIntoForce reg2026_667PublishedDate none

/-- Amending Regulation (EU) 2026/667 entered into force on 7 April 2026. -/
theorem reg2026_667_entryIntoForce_eq :
    reg2026_667EntryIntoForceDate = ⟨2026, 4, 7⟩ := by decide

/-- Amending Regulation (EU) 2026/667 entered into force after Regulation (EU) 2021/1119. -/
theorem amendment_after_original :
    entryIntoForceDate < reg2026_667EntryIntoForceDate := by decide

/-- Art. 14, second paragraph: Regulation (EU) 2021/1119 is binding in its entirety and directly
    applicable in all Member States. -/
def bindingAndDirectlyApplicable : Bool := true

end EuLaw.Climate.ClimateLaw
