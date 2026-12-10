import EuLawLean.AIAct.GPAI.Compute
import EuLawLean.AIAct.Timeline
import EuLawLean.Time.Reg1182_71

/-!
# AI Act: general-purpose AI models with systemic risk (Arts. 51 and 52, Annex XIII)

Sources as in `EuLaw.AIAct.GPAI` (`Compute.lean`): the consolidated AI Act 02024R1689-20260727
(Arts. 51, 52 and Annex XIII are not amended by Regulation (EU) 2026/1744; its amendment of
Art. 97 keeps the Art. 51(3) and 52(4) delegations, conferred for five years from 1 August 2024)
and the Commission guidelines C(2025) 5045 / 7719.

Status on 10 December 2026:
* No delegated act under Art. 51(3) has amended the 10^25 FLOP threshold: CELLAR lists no
  delegated regulation based on Regulation 2024/1689, and the only consolidated versions are
  02024R1689-20240712 and 02024R1689-20260727, whose Art. 51(2) still reads 10^25. The
  Commission's GPAI page says the threshold "is currently under review". The threshold is
  therefore a parameter (`Thresholds`) with the default 10^25, and results are proved for every
  value.
* No designation decision under Art. 52(4) and no list under Art. 52(6) has been found on the
  Commission's pages or in the Official Journal.

Modelled:
* Art. 51(1)(a): high impact capabilities evaluated with technical tools and benchmarks;
  Art. 51(2): presumption above the threshold, on the cumulative training compute.
* Art. 51(1)(b) and 52(4): designation by the Commission, ex officio or after a qualified alert
  of the scientific panel, having regard to the Annex XIII criteria (a) to (g); point (f)
  presumes a high impact on the internal market from 10 000 registered business users
  established in the Union. Art. 52(1), last sentence: designation of a model that was not
  notified.
* Art. 52(1): notification "without delay and in any event within two weeks after that
  requirement is met or it becomes known that it will be met".
* Art. 52(2) and (3): the provider's arguments; guidelines para 40: presenting them does not
  suspend the obligations, and an acceptance does not prevent a later designation.
* Art. 52(5): reassessment of a designation under Art. 52(4), at the earliest six months after
  the designation decision, or after a decision maintaining it.
* Guidelines paras 60 to 63 and 67: a downstream modifier becomes the provider of the modified
  model if the modification compute is greater than a third of the original model's training
  compute, or, if it cannot know or estimate that compute, a third of 10^25 (original with
  systemic risk) or of 10^23 (otherwise). If the original model has systemic risk, the modified
  model is presumed to have high impact capabilities.

Assumptions:
* Regulation 1182/71 is applied to the two-week period of Art. 52(1), as in the rest of this
  project. The AI Act does not refer to it, and its Art. 1 names acts of the Council or the
  Commission; `plainNotificationDeadline` gives the calendar reading (14 days, no extension)
  for comparison. The period runs from the day of the trigger (Art. 3(1)) and, as a period in
  weeks, ends on the same weekday two weeks later (Art. 3(2)(c)), moved to the next working day
  (Art. 3(4)). The public holidays are those of the Commission, a parameter.
* The trigger is the earlier of the day the requirement is met and the day it becomes known
  that it will be met. For a model already over the threshold when Chapter V started to apply,
  the trigger is 2 August 2025 (guidelines para 112).
* Art. 52(5) "at the earliest six months after" the decision: the request may be made from the
  date six months later (same day of the month, or the last day of a shorter month); no
  working-day extension, since this is the start of an option, not a time limit.
* Annex XIII is a list of criteria the Commission takes into account, not a test: the
  designation is an input, and only the reach presumption of point (f) is computed.
* The Commission's decisions (acceptance or rejection, designation, reassessment) are inputs.

Not modelled: the content of the notification (guidelines para 31), the Art. 52(6) list,
qualified alerts as a procedure (Art. 90), the confidentiality rules.
-/

namespace EuLaw.AIAct.GPAI

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Thresholds (Art. 51(3)) -/

/-- Thresholds that a delegated act under Art. 51(3) may amend, and the guidelines' indicative
    general-purpose threshold used by the modification rule. -/
structure Thresholds where
  /-- Art. 51(2): presumption of high impact capabilities. -/
  systemicRisk : Nat := defaultSystemicRiskThreshold
  /-- Guidelines para 17: indicative criterion for a general-purpose AI model. -/
  gpai : Nat := gpaiIndicativeThreshold
  deriving DecidableEq, Repr

/-- The thresholds in force on 10 December 2026. -/
def Thresholds.current : Thresholds := {}

theorem Thresholds.current_systemicRisk : Thresholds.current.systemicRisk = 10 ^ 25 := rfl

/-! ## Annex XIII and designation -/

/-- Annex XIII(d): input and output modalities. -/
inductive Modality where
  | textToText
  | textToImage
  | multimodal
  /-- A specific type of input or output, e.g. biological sequences. -/
  | biologicalSequences
  | other
  deriving DecidableEq, Repr

/-- Annex XIII: the facts the Commission takes into account. -/
structure AnnexXIII where
  /-- (a) number of parameters. -/
  parameters : Nat := 0
  /-- (b) size of the data set, in tokens. -/
  datasetTokens : Nat := 0
  /-- (c) training compute, in FLOP. -/
  trainingFlops : Nat := 0
  /-- (d) modalities. -/
  modalities : List Modality := []
  /-- (e) benchmarks and evaluations show capabilities equivalent to high impact. -/
  benchmarksEquivalent : Bool := false
  /-- (f) registered business users established in the Union. -/
  registeredEuBusinessUsers : Nat := 0
  /-- (g) registered end-users. -/
  registeredEndUsers : Nat := 0
  deriving DecidableEq, Repr

/-- Annex XIII(f): the number of registered business users from which a high impact on the
    internal market due to reach is presumed. -/
def reachPresumptionUsers : Nat := 10000

/-- Annex XIII(f): high impact on the internal market due to reach is presumed. -/
def AnnexXIII.reachPresumed (a : AnnexXIII) : Bool :=
  decide (reachPresumptionUsers ≤ a.registeredEuBusinessUsers)

theorem AnnexXIII.reachPresumed_mono {a : AnnexXIII} (h : a.reachPresumed = true) {n : Nat}
    (hn : a.registeredEuBusinessUsers ≤ n) :
    ({ a with registeredEuBusinessUsers := n } : AnnexXIII).reachPresumed = true := by
  simp only [AnnexXIII.reachPresumed, decide_eq_true_eq] at *
  exact Nat.le_trans h hn

/-- The procedure leading to a designation. -/
inductive DesignationBasis where
  /-- Art. 52(4): ex officio, on the Annex XIII criteria. -/
  | exOfficio
  /-- Art. 52(4) and 90(1)(a): following a qualified alert from the scientific panel. -/
  | qualifiedAlert
  /-- Art. 52(1), last sentence: a model presenting systemic risks that was not notified. -/
  | notNotified
  deriving DecidableEq, Repr

/-- A designation decision of the Commission (Art. 51(1)(b)). -/
structure Designation where
  basis : DesignationBasis
  /-- Date of the designation decision. -/
  decidedOn : Date
  /-- Art. 52(5): date of the last decision maintaining the designation after reassessment. -/
  maintainedOn : Option Date := none
  /-- Art. 52(5): the Commission decided, after reassessment, that the model no longer presents
      systemic risks. -/
  lifted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 52(5): only designations under Art. 52(4) can be reassessed on request. -/
def DesignationBasis.reassessable : DesignationBasis → Bool
  | .exOfficio | .qualifiedAlert => true
  | .notNotified => false

/-- Art. 52(5): the decision from which the six months run. -/
def Designation.lastDecision (d : Designation) : Date := d.maintainedOn.getD d.decidedOn

/-- Art. 52(5): the earliest date of a reassessment request. -/
def Designation.earliestRequest (d : Designation) : Date := d.lastDecision.addMonths 6

/-- Art. 52(5): a reasoned request on `day`, with objective, detailed and new reasons, is
    admissible. -/
def Designation.requestAdmissible (d : Designation) (day : Date) (newReasons : Bool) : Bool :=
  d.basis.reassessable && !d.lifted && newReasons && decide (d.earliestRequest ≤ day)

/-! ## The model and its classification -/

/-- Art. 52(2) and (3): the provider's arguments that the model does not present systemic
    risks. -/
inductive Rebuttal where
  | notPresented
  /-- Presented, no decision yet: the obligations are not suspended (guidelines para 40). -/
  | pending
  | accepted
  | rejected
  deriving DecidableEq, Repr

def Rebuttal.isAccepted : Rebuttal → Bool
  | .accepted => true
  | _ => false

/-- A general-purpose AI model, with the facts relevant to Arts. 51 and 52. -/
structure GpaiModel where
  /-- Training phases; Art. 51(2) uses their cumulative compute. -/
  phases : List Phase := []
  /-- Art. 51(1)(a): high impact capabilities evaluated with appropriate technical tools and
      methodologies, including indicators and benchmarks. -/
  highImpactEvaluated : Bool := false
  /-- Guidelines para 67: the model results from a modification of a model with systemic risk
      by a downstream modifier who became its provider. -/
  modifiedFromSystemicRisk : Bool := false
  designation : Option Designation := none
  rebuttal : Rebuttal := .notPresented
  deriving DecidableEq, Repr

def GpaiModel.cumulativeFlops (m : GpaiModel) : Nat := GPAI.cumulativeFlops m.phases

/-- Art. 51(2): presumption of high impact capabilities. -/
def GpaiModel.presumed (th : Thresholds) (m : GpaiModel) : Bool :=
  decide (th.systemicRisk < m.cumulativeFlops)

/-- Art. 51(1)(a), with the presumption of Art. 51(2) and guidelines para 67. -/
def GpaiModel.meets51_1a (th : Thresholds) (m : GpaiModel) : Bool :=
  m.highImpactEvaluated || m.presumed th || m.modifiedFromSystemicRisk

/-- Art. 51(1)(b): a designation in force. -/
def GpaiModel.designated (m : GpaiModel) : Bool := m.designation.any (!·.lifted)

/-- Arts. 51(1) and 52(3): the model is a general-purpose AI model with systemic risk. -/
def GpaiModel.systemicRisk (th : Thresholds) (m : GpaiModel) : Bool :=
  m.designated || (m.meets51_1a th && !m.rebuttal.isAccepted)

/-! ## Notification (Art. 52(1)) -/

/-- When the Art. 51(1)(a) requirement was met, and when it became known that it would be. -/
structure Trigger where
  metOn : Option Date := none
  knownOn : Option Date := none
  deriving DecidableEq, Repr

/-- The earlier of two optional dates. -/
def earlier : Option Date → Option Date → Option Date
  | some a, some b => some (if a ≤ b then a else b)
  | some a, none => some a
  | none, b => b

/-- The day from which the two weeks run; not before Chapter V applied (2 August 2025). -/
def Trigger.start (t : Trigger) : Option Date :=
  (earlier t.metOn t.knownOn).map fun d => if d < gpaiAndGovernance then gpaiAndGovernance else d

/-- Art. 52(1) with Regulation 1182/71: the last day for notifying. -/
def notificationDeadline (hol : List Date) (start : Date) : Date :=
  periodEndDate hol start (.weeks 2)

/-- The calendar reading: fourteen days, no extension. -/
def plainNotificationDeadline (start : Date) : Date := start.addDays 14

/-- Art. 52(1): a notification on `day` is in time. -/
def notifiedInTime (hol : List Date) (t : Trigger) (day : Date) : Bool :=
  t.start.any fun s => decide (day ≤ notificationDeadline hol s)

/-! ## Downstream modifiers (guidelines paras 60 to 67) -/

/-- A modification of a general-purpose AI model by a downstream actor. -/
structure Modification where
  /-- Training compute used for the modification (para 115). -/
  modificationFlops : Nat
  /-- Training compute of the original model, if the modifier knows it or can estimate it
      (para 61). -/
  originalFlops : Option Nat := none
  /-- The original model is a general-purpose AI model with systemic risk. -/
  originalSystemicRisk : Bool := false
  deriving DecidableEq, Repr

/-- Paras 60 and 61: the compute of which a third is the threshold. -/
def Modification.reference (th : Thresholds) (m : Modification) : Nat :=
  m.originalFlops.getD (if m.originalSystemicRisk then th.systemicRisk else th.gpai)

/-- Para 60: the modification compute is greater than a third of the reference. -/
def Modification.makesProvider (th : Thresholds) (m : Modification) : Bool :=
  decide (m.reference th < 3 * m.modificationFlops)

/-- Para 67: the modifier becomes the provider of a model with systemic risk. -/
def Modification.makesSystemicRiskProvider (th : Thresholds) (m : Modification) : Bool :=
  m.makesProvider th && m.originalSystemicRisk

/-- The modified model, if the modifier becomes its provider. -/
def Modification.result (th : Thresholds) (m : Modification) : Option GpaiModel :=
  if m.makesProvider th then
    some { phases := [{ kind := .fineTuning, flops := m.modificationFlops }],
           modifiedFromSystemicRisk := m.originalSystemicRisk }
  else none

/-! ## Theorems -/

/-- Art. 51(2), for every threshold: above it, a model has systemic risk unless the Commission
    accepted the provider's arguments. -/
theorem systemicRisk_of_presumed (th : Thresholds) (m : GpaiModel)
    (h : th.systemicRisk < m.cumulativeFlops) (hr : m.rebuttal ≠ .accepted) :
    m.systemicRisk th = true := by
  cases hm : m.rebuttal <;> simp_all [GpaiModel.systemicRisk, GpaiModel.meets51_1a,
    GpaiModel.presumed, Rebuttal.isAccepted]

/-- At or below the threshold, with no evaluation, modification or designation, a model has no
    systemic risk. -/
theorem not_systemicRisk_below (th : Thresholds) (m : GpaiModel)
    (h : m.cumulativeFlops ≤ th.systemicRisk) (he : m.highImpactEvaluated = false)
    (hm : m.modifiedFromSystemicRisk = false) (hd : m.designation = none) :
    m.systemicRisk th = false := by
  have : ¬ th.systemicRisk < m.cumulativeFlops := Nat.not_lt.mpr h
  simp [GpaiModel.systemicRisk, GpaiModel.meets51_1a, GpaiModel.presumed, GpaiModel.designated,
    this, he, hm, hd]

/-- Art. 51(3): lowering the threshold never removes systemic risk. -/
theorem systemicRisk_threshold_antitone {th₁ th₂ : Thresholds}
    (ht : th₁.systemicRisk ≤ th₂.systemicRisk) {m : GpaiModel}
    (h : m.systemicRisk th₂ = true) : m.systemicRisk th₁ = true := by
  simp only [GpaiModel.systemicRisk, GpaiModel.meets51_1a, GpaiModel.presumed, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq] at *
  rcases h with h | ⟨h, hr⟩
  · exact Or.inl h
  · refine Or.inr ⟨?_, hr⟩
    rcases h with (h | h) | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (Nat.lt_of_le_of_lt ht h))
    · exact Or.inr h

/-- Recital 111: further training never removes systemic risk. -/
theorem systemicRisk_more_training (th : Thresholds) {m : GpaiModel} (more : List Phase)
    (h : m.systemicRisk th = true) :
    ({ m with phases := m.phases ++ more } : GpaiModel).systemicRisk th = true := by
  have hc := cumulativeFlops_le_append m.phases more
  have hp : m.presumed th = true →
      ({ m with phases := m.phases ++ more } : GpaiModel).presumed th = true :=
    fun h => decide_eq_true (Nat.lt_of_lt_of_le (of_decide_eq_true h) hc)
  have e1 : ({ m with phases := m.phases ++ more } : GpaiModel).systemicRisk th =
      (m.designated || ((m.highImpactEvaluated ||
        ({ m with phases := m.phases ++ more } : GpaiModel).presumed th ||
        m.modifiedFromSystemicRisk) && !m.rebuttal.isAccepted)) := rfl
  have e2 : m.systemicRisk th = (m.designated || ((m.highImpactEvaluated || m.presumed th ||
      m.modifiedFromSystemicRisk) && !m.rebuttal.isAccepted)) := rfl
  rw [e1]; rw [e2] at h
  revert h hp
  cases m.designated <;> cases m.highImpactEvaluated <;> cases m.presumed th <;>
    cases ({ m with phases := m.phases ++ more } : GpaiModel).presumed th <;>
    cases m.modifiedFromSystemicRisk <;> cases m.rebuttal.isAccepted <;> simp

/-- Guidelines para 40: an accepted rebuttal does not prevent a designation. -/
theorem designation_overrides_rebuttal (th : Thresholds) (m : GpaiModel) (d : Designation)
    (hd : d.lifted = false) :
    ({ m with designation := some d, rebuttal := .accepted } : GpaiModel).systemicRisk th = true := by
  simp [GpaiModel.systemicRisk, GpaiModel.designated, hd]

/-- Guidelines para 40: pending arguments do not suspend the classification. -/
theorem pending_rebuttal_no_effect (th : Thresholds) (m : GpaiModel) :
    ({ m with rebuttal := .pending } : GpaiModel).systemicRisk th =
      ({ m with rebuttal := .notPresented } : GpaiModel).systemicRisk th := rfl

/-- The model of `Classification.lean` is the special case of one training phase and the
    current threshold. -/
def ofModel (m : EuLaw.AIAct.Model) : GpaiModel where
  phases := [{ kind := .preTraining, flops := m.trainingFlops }]
  highImpactEvaluated := m.highImpactEvaluated
  designation := if m.designated then some { basis := .exOfficio, decidedOn := gpaiAndGovernance }
    else none
  rebuttal := if m.rebuttalAccepted then .accepted else .notPresented

theorem systemicRisk_ofModel (m : EuLaw.AIAct.Model) :
    (ofModel m).systemicRisk .current = m.systemicRisk := by
  have hc : cumulativeFlops (ofModel m).phases = m.trainingFlops := by
    simp [ofModel, GPAI.cumulativeFlops, PhaseKind.cumulative]
  have hp : (ofModel m).presumed .current = decide (systemicRiskFlops < m.trainingFlops) := by
    unfold GpaiModel.presumed GpaiModel.cumulativeFlops; rw [hc]; rfl
  unfold GpaiModel.systemicRisk GpaiModel.meets51_1a EuLaw.AIAct.Model.systemicRisk
  rw [hp]
  cases hd : m.designated <;> cases hr : m.rebuttalAccepted <;>
    simp [ofModel, GpaiModel.designated, Rebuttal.isAccepted, hd, hr]

/-- Art. 52(1) with Regulation 1182/71 Art. 3(4): the deadline is a working day. -/
theorem notificationDeadline_isWorking (hol : List Date) (s : Date) :
    isWorkingDay hol (notificationDeadline hol s).toDays = true := by
  simp only [notificationDeadline, periodEndDate, Date.toDays_ofDays]
  exact periodEnd_isWorking hol s _

/-- Regulation 1182/71 only extends the calendar reading. -/
theorem plain_le_notificationDeadline (hol : List Date) (s : Date) :
    plainNotificationDeadline s ≤ notificationDeadline hol s := by
  show (s.addDays 14).toDays ≤ (Date.ofDays _).toDays
  simp only [Date.toDays_addDays, Date.toDays_ofDays]
  exact lastDay_le_periodEnd hol s (.weeks 2)

/-- An earlier trigger never gives a later deadline. -/
theorem notificationDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    notificationDeadline hol a ≤ notificationDeadline hol b := by
  have h' : a.toDays ≤ b.toDays := h
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  simp only [Date.toDays_ofDays, periodEnd, Period.twoDaysOrMore, Period.lastDay]
  have h1 := nextWorkingDay_mono hol (show a.toDays + 7 * 2 ≤ b.toDays + 7 * 2 by omega)
  have h2 := secondWorkingDay_mono hol h
  simp only [show decide (2 ≥ 1) = true from rfl, ite_true]
  omega

/-- Para 60: more modification compute never stops the modifier from being a provider. -/
theorem makesProvider_mono (th : Thresholds) {m : Modification} {f : Nat}
    (hf : m.modificationFlops ≤ f) (h : m.makesProvider th = true) :
    ({ m with modificationFlops := f } : Modification).makesProvider th = true := by
  exact decide_eq_true (show m.reference th < 3 * f by have := of_decide_eq_true h; omega)

/-- Para 60: a modification using at most a third of the original compute does not make the
    modifier a provider. -/
theorem not_makesProvider_of_third (th : Thresholds) (m : Modification) (c : Nat)
    (hc : m.originalFlops = some c) (h : 3 * m.modificationFlops ≤ c) :
    m.makesProvider th = false := by
  simp only [Modification.makesProvider, Modification.reference, hc, Option.getD_some,
    decide_eq_false_iff_not]
  omega

/-- Para 67: a modifier who becomes the provider of a modified model with systemic risk has a
    model with systemic risk unless the Commission accepts its arguments, whatever the
    threshold and the modification compute. -/
theorem result_systemicRisk (th th' : Thresholds) (m : Modification) (r : GpaiModel)
    (hr : m.result th = some r) (hs : m.originalSystemicRisk = true) : r.systemicRisk th' = true := by
  unfold Modification.result at hr
  split at hr
  · cases hr; simp [GpaiModel.systemicRisk, GpaiModel.meets51_1a, Rebuttal.isAccepted, hs]
  · contradiction

/-- Art. 52(5): no reassessment request is admissible within six months of the decision. -/
theorem not_admissible_before (d : Designation) (day : Date) (r : Bool)
    (h : day < d.earliestRequest) : d.requestAdmissible day r = false := by
  have : ¬ d.earliestRequest ≤ day := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [Designation.requestAdmissible, this]

end EuLaw.AIAct.GPAI
