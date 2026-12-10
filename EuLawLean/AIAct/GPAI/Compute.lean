/-!
# AI Act: training compute of general-purpose AI models

Sources:
* Regulation (EU) 2024/1689 (AI Act), consolidated version 02024R1689-20260727 (as amended by
  Regulation (EU) 2026/1744), read through CELLAR on 10 December 2026. Art. 51(2): a model is
  presumed to have high impact capabilities "when the cumulative amount of computation used for
  its training measured in floating point operations is greater than 10^25". Art. 3(67): a
  floating-point operation is any mathematical operation or assignment involving floating-point
  numbers. Recital 111: the cumulative amount includes the computation "used across the
  activities and methods that are intended to enhance the capabilities of the model prior to
  deployment, such as pre-training, synthetic data generation and fine-tuning".
* Commission Guidelines on the scope of the obligations for providers of general-purpose AI
  models established by Regulation (EU) 2024/1689, content approved by C(2025) 5045 final of
  18 July 2025; the English PDF now served by the Commission is the version C(2025) 7719 final of
  19 November 2025
  (<https://digital-strategy.ec.europa.eu/en/library/guidelines-scope-obligations-providers-general-purpose-ai-models-under-ai-act>).
  Guidelines are not binding; they give the Commission's interpretation.

What is modelled (paragraph numbers of the guidelines):
* para 17: indicative criterion for a general-purpose AI model: training compute greater than
  10^23 FLOP and the ability to generate language (text, including code, or audio, including
  speech), text-to-image or text-to-video;
* para 115: "training compute" means the compute directly contributing to parameter updates,
  except when assessing systemic risk, where it means the cumulative training compute;
* paras 116 to 119: what the cumulative training compute includes (all compute that contributed
  to capabilities, forward passes to generate non-public synthetic data including discarded
  samples, the training of merged or initialising weights) and excludes (public synthetic data,
  evaluations and red-teaming, exploratory research, training of distillation parents or of
  auxiliary models such as reward models, recomputation of activations);
* paras 17 to 20 and the examples after para 17: the criterion is indicative; a model meeting it
  that can only competently perform a narrow set of tasks is not a general-purpose AI model, and
  conversely;
* para 120: any estimation method is acceptable if accurate within 30 % of the reported estimate;
* paras 123 to 125: hardware-based approach C = N * L * H * U, summed over periods with a
  constant number of hardware units;
* para 128: architecture-based approach C = number of full passes * operations per full pass;
* para 129: for large dense transformers C ~ 6 * P * D (P parameters, D training tokens);
* Annex A.3 examples (checked below).

Assumptions:
* FLOP counts are natural numbers; utilisation is a whole percentage, and the product is rounded
  down.
* The training of merged or initialising weights (para 118) is counted in both measures of
  para 115, as it contributed parameter updates to the weights that became the model's.
* The hardware peak performance H is an input; for mixed hardware the guidelines take the
  weighted average (para 123), which the caller computes.
-/

namespace EuLaw.AIAct.GPAI

/-! ## Thresholds -/

/-- Art. 51(2), as adopted and not amended (no delegated act under Art. 51(3) as of
    10 December 2026): 10^25 FLOP. -/
def defaultSystemicRiskThreshold : Nat := 10 ^ 25

/-- Guidelines para 17: indicative training compute for a general-purpose AI model. -/
def gpaiIndicativeThreshold : Nat := 10 ^ 23

/-! ## Estimation methods (guidelines Annex A.2) -/

/-- Para 129: C ~ 6 * P * D for large dense transformers. -/
def denseTransformerFlops (params tokens : Nat) : Nat := 6 * params * tokens

/-- Para 128: number of full passes (forward and backward) times operations per full pass. -/
def passFlops (passes opsPerPass : Nat) : Nat := passes * opsPerPass

/-- Para 123: a period during which a constant number of hardware units is used. -/
structure HardwarePeriod where
  /-- N: number of GPUs or other hardware units. -/
  units : Nat
  /-- L: duration of use, in seconds. -/
  seconds : Nat
  /-- H: peak theoretical performance, in FLOP per second. -/
  peakFlopPerSecond : Nat
  /-- U: average utilisation, in percent. -/
  utilisationPercent : Nat
  deriving DecidableEq, Repr

/-- Para 124: C = N * L * H * U. -/
def HardwarePeriod.flops (p : HardwarePeriod) : Nat :=
  p.units * p.seconds * p.peakFlopPerSecond * p.utilisationPercent / 100

/-- Para 125: the estimates of each period are summed. -/
def hardwareFlops : List HardwarePeriod → Nat
  | [] => 0
  | p :: ps => p.flops + hardwareFlops ps

/-- Para 120: an estimate is acceptable if the actual amount is within 30 % of it. -/
def withinErrorMargin (estimate actual : Nat) : Bool :=
  decide (10 * actual ≤ 13 * estimate) && decide (7 * estimate ≤ 10 * actual)

/-! ## Training phases and cumulative compute (paras 115 to 119) -/

/-- Kinds of compute spent on or around the training of a model. -/
inductive PhaseKind where
  /-- The large pre-training run (para 22, footnote 6). -/
  | preTraining
  /-- Fine-tuning and other post-training (recital 111). -/
  | fineTuning
  /-- Reinforcement learning updating the model's parameters. -/
  | reinforcementLearning
  /-- Para 117: forward passes generating synthetic data that is not publicly accessible,
      including discarded samples. -/
  | privateSyntheticData
  /-- Para 118: training of weights merged, averaged or used for initialisation. -/
  | mergedWeights
  /-- Para 119: generating synthetic data that is publicly accessible. -/
  | publicSyntheticData
  /-- Para 119: purely diagnostic processes, such as evaluations or red-teaming. -/
  | evaluation
  /-- Para 119: exploratory research, failed and discarded synthetic data experiments. -/
  | exploratoryResearch
  /-- Para 119: training of parent models used in distillation. -/
  | distillationParent
  /-- Para 119: training of auxiliary models, such as value functions or reward models. -/
  | auxiliaryModel
  /-- Para 119: recomputation of activations to save memory. -/
  | recomputation
  deriving DecidableEq, Repr

/-- Paras 116 to 119: counted in the cumulative training compute (Art. 51(2)). -/
def PhaseKind.cumulative : PhaseKind → Bool
  | .preTraining | .fineTuning | .reinforcementLearning | .privateSyntheticData
  | .mergedWeights => true
  | _ => false

/-- Para 115, first point: directly contributes to parameter updates. -/
def PhaseKind.parameterUpdate : PhaseKind → Bool
  | .preTraining | .fineTuning | .reinforcementLearning | .mergedWeights => true
  | _ => false

theorem PhaseKind.cumulative_of_parameterUpdate {k : PhaseKind}
    (h : k.parameterUpdate = true) : k.cumulative = true := by
  cases k <;> simp_all [parameterUpdate, cumulative]

/-- A training phase and the FLOP it used. -/
structure Phase where
  kind : PhaseKind
  flops : Nat
  deriving DecidableEq, Repr

/-- Art. 51(2) and paras 116 to 119: cumulative training compute. -/
def cumulativeFlops : List Phase → Nat
  | [] => 0
  | p :: ps => (if p.kind.cumulative then p.flops else 0) + cumulativeFlops ps

/-- Para 115, first point: compute directly contributing to parameter updates (used for the
    indicative general-purpose criterion and the modification criterion). -/
def updateFlops : List Phase → Nat
  | [] => 0
  | p :: ps => (if p.kind.parameterUpdate then p.flops else 0) + updateFlops ps

/-! ## Indicative criterion for a general-purpose AI model (para 17) -/

/-- What a model can generate. -/
inductive Generation where
  /-- Language, as text (including code) or audio (including speech): footnotes 3 and 4. -/
  | language
  | textToImage
  | textToVideo
  /-- Anything else (e.g. sound effects only, game moves, weather forecasts). -/
  | other
  deriving DecidableEq, Repr

def Generation.qualifies : Generation → Bool
  | .other => false
  | _ => true

/-- Para 17: indicative criterion, with the compute threshold as a parameter. -/
def indicativeGpai (threshold flops : Nat) (gens : List Generation) : Bool :=
  decide (threshold < flops) && gens.any (·.qualifies)

/-- Paras 17 to 20: the criterion is only indicative. `wideRange` is the finding, if made,
    that the model does (`some true`) or does not (`some false`) competently perform a wide range
    of distinct tasks (Art. 3(63)); it prevails over the criterion. -/
def isGpai (threshold flops : Nat) (gens : List Generation) (wideRange : Option Bool) : Bool :=
  wideRange.getD (indicativeGpai threshold flops gens)

/-! ## Theorems -/

/-- More parameters never lower the estimate. -/
theorem denseTransformerFlops_mono_params {p₁ p₂ : Nat} (h : p₁ ≤ p₂) (d : Nat) :
    denseTransformerFlops p₁ d ≤ denseTransformerFlops p₂ d :=
  Nat.mul_le_mul_right d (Nat.mul_le_mul_left 6 h)

/-- More training tokens never lower the estimate. -/
theorem denseTransformerFlops_mono_tokens (p : Nat) {d₁ d₂ : Nat} (h : d₁ ≤ d₂) :
    denseTransformerFlops p d₁ ≤ denseTransformerFlops p d₂ :=
  Nat.mul_le_mul_left (6 * p) h

theorem denseTransformerFlops_mono {p₁ p₂ d₁ d₂ : Nat} (hp : p₁ ≤ p₂) (hd : d₁ ≤ d₂) :
    denseTransformerFlops p₁ d₁ ≤ denseTransformerFlops p₂ d₂ :=
  Nat.le_trans (denseTransformerFlops_mono_params hp d₁) (denseTransformerFlops_mono_tokens p₂ hd)

/-- More hardware time never lowers the hardware-based estimate. -/
theorem HardwarePeriod.flops_mono_seconds (p : HardwarePeriod) {s : Nat} (h : p.seconds ≤ s) :
    p.flops ≤ { p with seconds := s }.flops := by
  unfold HardwarePeriod.flops
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))

theorem cumulativeFlops_append (a b : List Phase) :
    cumulativeFlops (a ++ b) = cumulativeFlops a + cumulativeFlops b := by
  induction a with
  | nil => simp [cumulativeFlops]
  | cons p ps ih => simp only [List.cons_append, cumulativeFlops, ih]; omega

/-- Recital 111: compute is cumulative, so a further training phase never lowers it. -/
theorem cumulativeFlops_le_append (a b : List Phase) :
    cumulativeFlops a ≤ cumulativeFlops (a ++ b) := by
  rw [cumulativeFlops_append]; exact Nat.le_add_right _ _

/-- Excluded compute (para 119) never changes the cumulative amount. -/
theorem cumulativeFlops_cons_excluded (p : Phase) (ps : List Phase)
    (h : p.kind.cumulative = false) : cumulativeFlops (p :: ps) = cumulativeFlops ps := by
  simp [cumulativeFlops, h]

/-- Para 115: compute contributing to parameter updates is part of the cumulative compute. -/
theorem updateFlops_le_cumulativeFlops (ps : List Phase) : updateFlops ps ≤ cumulativeFlops ps := by
  induction ps with
  | nil => exact Nat.le_refl _
  | cons p ps ih =>
    simp only [updateFlops, cumulativeFlops]
    cases hu : p.kind.parameterUpdate
    · simp only [Bool.false_eq_true, ite_false]; omega
    · simp only [PhaseKind.cumulative_of_parameterUpdate hu, ite_true]; omega

/-- A higher threshold never makes more models general-purpose. -/
theorem indicativeGpai_antitone {t₁ t₂ : Nat} (ht : t₁ ≤ t₂) {f : Nat} {gs : List Generation}
    (h : indicativeGpai t₂ f gs = true) : indicativeGpai t₁ f gs = true := by
  simp only [indicativeGpai, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨Nat.lt_of_le_of_lt ht h.1, h.2⟩

/-! ## Examples -/

-- A 70-billion-parameter dense model on 15 trillion tokens: 6.3 x 10^24 FLOP, below 10^25.
theorem flops_70B_15T : denseTransformerFlops (70 * 10 ^ 9) (15 * 10 ^ 12) = 63 * 10 ^ 23 := by
  decide
theorem below_70B_15T :
    denseTransformerFlops (70 * 10 ^ 9) (15 * 10 ^ 12) < defaultSystemicRiskThreshold := by
  decide
-- A 400-billion-parameter dense model on 15 trillion tokens: 3.6 x 10^25 FLOP, above.
theorem flops_400B_15T : denseTransformerFlops (400 * 10 ^ 9) (15 * 10 ^ 12) = 36 * 10 ^ 24 := by
  decide
theorem above_400B_15T :
    defaultSystemicRiskThreshold < denseTransformerFlops (400 * 10 ^ 9) (15 * 10 ^ 12) := by
  decide

-- Annex A.3, Model A: 6 x 3.8e9 x 3.3e12 = 7.524e22 (the guidelines round to 7.5e22).
#guard denseTransformerFlops (38 * 10 ^ 8) (33 * 10 ^ 11) == 7524 * 10 ^ 19
-- Model D: 6 x 1.54e9 x 18e12 = 1.6632e23 (rounded to 1.7e23).
#guard denseTransformerFlops (154 * 10 ^ 7) (18 * 10 ^ 12) == 16632 * 10 ^ 19
-- Model B: 200,000 GPU hours at 300 TFLOP/s and 50 % utilisation: 1.08e23 (rounded to 1e23).
def modelB : HardwarePeriod :=
  { units := 200000, seconds := 3600, peakFlopPerSecond := 3 * 10 ^ 14, utilisationPercent := 50 }
#guard hardwareFlops [modelB] == 108 * 10 ^ 21
-- Model H: 370,000 H100 hours at 989 TFLOP/s and 50 %: 6.58674e23 (rounded to 6.6e23).
def modelH : HardwarePeriod :=
  { units := 370000, seconds := 3600, peakFlopPerSecond := 989 * 10 ^ 12,
    utilisationPercent := 50 }
#guard hardwareFlops [modelH] == 658674 * 10 ^ 18
-- Para 17: Model A (7.5e22) is below the indicative 10^23; Model B (image generation) is above.
#guard !indicativeGpai gpaiIndicativeThreshold (7524 * 10 ^ 19) [.language]
#guard indicativeGpai gpaiIndicativeThreshold (108 * 10 ^ 21) [.textToImage]
-- A model trained only to play chess at 10^24 FLOP does not meet the criterion.
#guard !indicativeGpai gpaiIndicativeThreshold (10 ^ 24) [.other]
-- A speech transcription model at 10^24 FLOP meets it, but if it can only competently perform
-- that narrow task it is not a general-purpose AI model (examples after para 17).
#guard indicativeGpai gpaiIndicativeThreshold (10 ^ 24) [.language]
#guard !isGpai gpaiIndicativeThreshold (10 ^ 24) [.language] (some false)
-- Para 120: 1.2e25 estimated, 1.5e25 actual is within 30 %; 1.6e25 is not.
#guard withinErrorMargin (12 * 10 ^ 24) (15 * 10 ^ 24)
#guard !withinErrorMargin (12 * 10 ^ 24) (16 * 10 ^ 24)

end EuLaw.AIAct.GPAI
