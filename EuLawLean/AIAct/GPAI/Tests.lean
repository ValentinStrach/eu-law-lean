import EuLawLean.AIAct.GPAI.Obligations

/-!
# AI Act, general-purpose AI models: concrete cases checked at build time

The models are realistic but fictitious; compute is estimated with 6 * P * D (guidelines
para 129). Public holiday lists are illustrative.
-/

namespace EuLaw.AIAct.GPAI.Tests

open EuLaw.Time EuLaw.AIAct EuLaw.AIAct.GPAI

/-! ## An open-weight 8B model -/

/-- 8 billion parameters, 15 trillion tokens: 7.2 x 10^23 FLOP, then a small fine-tune. -/
def openPhases : List Phase :=
  [{ kind := .preTraining, flops := denseTransformerFlops (8 * 10 ^ 9) (15 * 10 ^ 12) },
   { kind := .fineTuning, flops := 10 ^ 21 },
   { kind := .evaluation, flops := 10 ^ 22 }]
#guard cumulativeFlops openPhases == 721 * 10 ^ 21
-- A general-purpose AI model under the indicative criterion (para 17), far below 10^25.
#guard indicativeGpai gpaiIndicativeThreshold (updateFlops openPhases) [.language]
def openModel : GpaiModel := { phases := openPhases }
#guard !openModel.systemicRisk .current
-- Released under Apache 2.0 with weights, by a provider outside the Union: only Art. 53(1)(c)
-- and (d); no authorised representative (Art. 54(6)).
def openProvider : Provider := { openSource := some {}, thirdCountry := true }
#guard obligations openProvider false == [.copyrightPolicy, .trainingSummary]
-- Weights public but access sold under a paid licence: monetised, no exception
-- (guidelines section 4.2.2).
#guard obligations { openProvider with openSource := some { notMonetised := false } } false ==
  [.technicalDocumentation, .downstreamInformation, .copyrightPolicy, .trainingSummary,
   .authorisedRepresentative]

/-! ## A frontier model at 5 x 10^25 FLOP -/

def frontierPhases : List Phase :=
  [{ kind := .preTraining, flops := 45 * 10 ^ 24 },
   { kind := .reinforcementLearning, flops := 4 * 10 ^ 24 },
   { kind := .privateSyntheticData, flops := 10 ^ 24 },
   -- Para 119: the reward model and the red-teaming are not counted.
   { kind := .auxiliaryModel, flops := 3 * 10 ^ 24 },
   { kind := .evaluation, flops := 10 ^ 23 }]
#guard cumulativeFlops frontierPhases == 5 * 10 ^ 25
def frontier : GpaiModel := { phases := frontierPhases }
#guard frontier.systemicRisk .current
-- Released with open weights, it still has every obligation (Arts. 53(2), 54(6)).
#guard obligations openProvider true ==
  [.technicalDocumentation, .downstreamInformation, .copyrightPolicy, .trainingSummary,
   .authorisedRepresentative, .modelEvaluation, .systemicRiskMitigation, .incidentReporting,
   .cybersecurity]
-- Arguments pending (Art. 52(2)): still systemic risk; accepted: not; then designated: again.
#guard ({ frontier with rebuttal := .pending } : GpaiModel).systemicRisk .current
#guard !({ frontier with rebuttal := .accepted } : GpaiModel).systemicRisk .current
def rebuttedThenDesignated : GpaiModel :=
  { frontier with rebuttal := .accepted,
                  designation := some { basis := .exOfficio, decidedOn := ⟨2026, 9, 15⟩ } }
#guard rebuttedThenDesignated.systemicRisk .current
-- A hypothetical delegated act raising the threshold to 10^26 (Art. 51(3)) would remove the
-- presumption for this model.
#guard !frontier.systemicRisk { systemicRisk := 10 ^ 26 }

-- Art. 52(1): the provider plans the run on Monday 2 March 2026 and knows it will exceed
-- 10^25: notify by Monday 16 March 2026.
#guard notificationDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 16⟩
-- Known on Friday 18 December 2026: two weeks end on Friday 1 January 2027, a holiday, then the
-- weekend, so Monday 4 January 2027 under Regulation 1182/71 Art. 3(4); 1 January on the
-- calendar reading.
#guard notificationDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 18⟩ == ⟨2027, 1, 4⟩
#guard plainNotificationDeadline ⟨2026, 12, 18⟩ == ⟨2027, 1, 1⟩
-- Guidelines para 112: a model already planned on 2 August 2025 (a Saturday): the two weeks
-- run from that date and end on Saturday 16 August, moved to Monday 18 August 2025.
def plannedEarly : Trigger := { knownOn := some ⟨2025, 6, 1⟩ }
#guard plannedEarly.start == some ⟨2025, 8, 2⟩
#guard notifiedInTime [] plannedEarly ⟨2025, 8, 18⟩
#guard !notifiedInTime [] plannedEarly ⟨2025, 8, 19⟩
-- The earlier of the two events counts.
#guard ({ metOn := some ⟨2026, 5, 20⟩, knownOn := some ⟨2026, 4, 1⟩ } : Trigger).start ==
  some ⟨2026, 4, 1⟩

/-! ## Fine-tuning a model with systemic risk -/

/-- A fine-tune using 10^24 FLOP on a base model trained with 3 x 10^25 FLOP. -/
def fineTune : Modification :=
  { modificationFlops := 10 ^ 24, originalFlops := some (3 * 10 ^ 25), originalSystemicRisk := true }
-- 10^24 is not more than a third of 3 x 10^25 (10^25): the modifier is not a provider.
#guard !fineTune.makesProvider .current
-- Same if the base compute is unknown: a third of 10^25 is about 3.3 x 10^24 (para 61).
#guard !({ fineTune with originalFlops := none } : Modification).makesProvider .current
-- 4 x 10^24 with unknown base compute: provider of a model with systemic risk (para 67).
def bigFineTune : Modification := { fineTune with modificationFlops := 4 * 10 ^ 24, originalFlops := none }
#guard bigFineTune.makesSystemicRiskProvider .current
#guard (bigFineTune.result .current).any (·.systemicRisk .current)
-- With the base compute known, 4 x 10^24 is below 10^25: not a provider.
#guard !({ bigFineTune with originalFlops := some (3 * 10 ^ 25) } : Modification).makesProvider .current
-- Its obligations under Art. 53(1) are limited to the modification (para 65), not Art. 55.
def modifierProvider : Provider := { modifier := true }
#guard Obligation.scope modifierProvider .technicalDocumentation == .modificationOnly
#guard Obligation.scope modifierProvider .modelEvaluation == .wholeModel
-- A fine-tune of a model without systemic risk, compute unknown: a third of 10^23.
#guard ({ modificationFlops := 4 * 10 ^ 22 } : Modification).makesProvider .current
#guard !({ modificationFlops := 3 * 10 ^ 22 } : Modification).makesProvider .current

/-! ## A non-EU provider of a closed model -/

def closedModel : GpaiModel :=
  { phases := [{ kind := .preTraining, flops := denseTransformerFlops (30 * 10 ^ 9) (10 ^ 13) }] }
#guard cumulativeFlops closedModel.phases == 18 * 10 ^ 23
#guard !closedModel.systemicRisk .current
#guard obligations { thirdCountry := true } false ==
  [.technicalDocumentation, .downstreamInformation, .copyrightPolicy, .trainingSummary,
   .authorisedRepresentative]
#guard obligations {} false ==
  [.technicalDocumentation, .downstreamInformation, .copyrightPolicy, .trainingSummary]

/-! ## A model placed on the market in June 2025 -/

def june2025 : Placement := { placedOn := ⟨2025, 6, 15⟩ }
-- Art. 111(3): no obligation until 2 August 2027, then all of them.
#guard obligationsOn ⟨2026, 9, 1⟩ june2025 {} false == []
#guard obligationsOn ⟨2027, 8, 2⟩ june2025 {} false ==
  [.technicalDocumentation, .downstreamInformation, .copyrightPolicy, .trainingSummary]
-- A model placed in September 2025 is bound from placing.
#guard (obligationsOn ⟨2025, 9, 1⟩ { placedOn := ⟨2025, 9, 1⟩ } {} false).length == 4

/-! ## Designation, reassessment and fines -/

-- Annex XIII(f): 12 000 registered business users in the Union: reach presumed.
#guard ({ registeredEuBusinessUsers := 12000 } : AnnexXIII).reachPresumed
#guard !({ registeredEuBusinessUsers := 9999, registeredEndUsers := 10 ^ 7 } : AnnexXIII).reachPresumed
-- Art. 52(5): designated on 15 September 2026; a request is admissible from 15 March 2027.
def designation : Designation := { basis := .exOfficio, decidedOn := ⟨2026, 9, 15⟩ }
#guard designation.earliestRequest == ⟨2027, 3, 15⟩
#guard !designation.requestAdmissible ⟨2027, 3, 14⟩ true
#guard designation.requestAdmissible ⟨2027, 3, 15⟩ true
-- Designation maintained on 31 August 2027: next request from 29 February 2028 (leap year).
#guard ({ designation with maintainedOn := some ⟨2027, 8, 31⟩ } : Designation).earliestRequest ==
  ⟨2028, 2, 29⟩
-- Designation of a non-notified model (Art. 52(1)): Art. 52(5) does not apply.
#guard !({ designation with basis := .notNotified } : Designation).requestAdmissible ⟨2028, 1, 1⟩ true

-- Art. 101: turnover EUR 2 billion: up to EUR 60 million; EUR 100 million: EUR 15 million.
#guard fineCap 2000000000 == 60000000
#guard fineCap 100000000 == 15000000
-- Fines from 2 August 2026 only.
#guard !finesApplicable ⟨2026, 8, 1⟩
#guard finesApplicable ⟨2026, 8, 2⟩

-- Consistency with `Classification.lean` (see also `systemicRisk_ofModel`).
def legacyModel : EuLaw.AIAct.Model := { trainingFlops := 3 * 10 ^ 25, thirdCountryProvider := true }
#guard (ofModel legacyModel).systemicRisk .current == legacyModel.systemicRisk

end EuLaw.AIAct.GPAI.Tests
