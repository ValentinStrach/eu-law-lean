import EuLawLean.AIAct.Timeline

/-!
# AI Act: concrete cases checked at build time

Each case gives the facts as inputs; the comments say which provision decides it.
-/

namespace EuLaw.AIAct.Tests

open EuLaw.Time EuLaw.AIAct

/-! ## Classification -/

/-- A municipal social scoring system that cuts benefits for behaviour in unrelated contexts:
    Art. 5(1)(c)(i). -/
def socialScoring : System :=
  { practices := { c_socialScoring := true, c_unrelatedContext := true },
    annexIII := some .essentialServices, profiling := true }
#guard classify socialScoring == .prohibited .c

/-- Emotion recognition of employees in the workplace: Art. 5(1)(f). -/
def workplaceEmotion : System :=
  { practices := { f_emotionWorkplaceEducation := true }, annexIII := some .biometrics,
    transparency := { emotionOrBiometricCategorisation := true } }
#guard classify workplaceEmotion == .prohibited .f
#guard (assess workplaceEmotion).art50 == []
-- The same system for detecting driver fatigue (safety reasons): not prohibited, Annex III
-- point 1(c) high-risk, plus the Art. 50(3) duty (Art. 50(6)).
def fatigueDetection : System :=
  { workplaceEmotion with
    practices := { f_emotionWorkplaceEducation := true, f_medicalOrSafety := true } }
#guard classify fatigueDetection == .highRisk .annexIII
#guard (assess fatigueDetection).art50 == [.informExposure]

/-- A CV screening tool filtering job applications: Annex III point 4(a); it profiles candidates,
    so the Art. 6(3) derogation is unavailable. -/
def cvScreening : System :=
  { annexIII := some .employment, profiling := true, art6_3 := [.d_preparatoryTask] }
#guard classify cvScreening == .highRisk .annexIII
-- Without profiling, a merely preparatory task falls under Art. 6(3)(d).
#guard classify { cvScreening with profiling := false } == .minimal

/-- A customer-service chatbot: Art. 50(1) and, as it generates text, Art. 50(2). -/
def chatbot : System :=
  { transparency := { interactsWithPersons := true, generatesSyntheticContent := true } }
#guard classify chatbot == .transparency
#guard (assess chatbot).art50 == [.informInteraction, .markSyntheticOutput]
-- Obvious interaction and assistive editing only: no duty, minimal risk.
def spellChecker : TransparencyFacts :=
  { interactsWithPersons := true, interactionObvious := true, generatesSyntheticContent := true,
    assistiveEditingOnly := true }
#guard classify { transparency := spellChecker } == .minimal

/-- AI software that is itself a class IIa medical device (Regulation (EU) 2017/745, Annex I
    Section A point 11), requiring a notified body: Art. 6(1). -/
def medicalDeviceAI : System :=
  { annexI := some { isProduct := true, thirdPartyAssessment := true },
    art6_3 := [.a_narrowProceduralTask] }
#guard classify medicalDeviceAI == .highRisk .annexI
-- A component used solely for convenience, whose failure endangers no one: Art. 6(1a).
def convenience : AnnexIProduct :=
  { safetyFunction := true, solelyNonSafetyUse := true, thirdPartyAssessment := true }
#guard classify { annexI := some convenience } == .minimal
-- Art. 6(1b): if its failure would endanger health and safety, it is a safety component.
#guard classify { annexI := some { convenience with failureEndangersSafety := true } }
  == .highRisk .annexI
-- Art. 6(1c): third-party assessment only for radio spectrum reasons.
def radioOnly : AnnexIProduct :=
  { safetyFunction := true, thirdPartyAssessment := true, assessmentSolelyNonSafety := true }
#guard classify { annexI := some radioOnly } == .minimal

/-- Real-time remote biometric identification by the police in a station. -/
def stationRbi (r : RealTimeRbi) : System :=
  { practices := { h_realTimeRbi := some r }, annexIII := some .biometrics }
#guard classify (stationRbi {}) == .prohibited .h
-- Authorised search for a missing child, Art. 5(1)(h)(i): Annex III point 1(a) high-risk.
#guard classify (stationRbi { objective := some .i_victimsOrMissing, authorised := true })
  == .highRisk .annexIII
-- Same objective, no authorisation: prohibited.
#guard classify (stationRbi { objective := some .i_victimsOrMissing }) == .prohibited .h

/-- A "nudification" application: Art. 5(1)(ba), inserted by 2026/1744. -/
def nudifier : System :=
  { practices := { ba_intimateImagery := some { intendedPurpose := true } } }
#guard classify nudifier == .prohibited .ba
-- A general image generator where such output is foreseeable but adequate safeguards exist, and
-- the deployer does not seek it: not prohibited (Art. 5(1a)(a)(ii) and (b)).
def safeguardedGenerator : HarmfulGeneration :=
  { foreseeableOutcome := true, adequateSafeguards := true }
#guard classify { practices := { ba_intimateImagery := some safeguardedGenerator } } == .minimal

/-! ## General-purpose AI models -/

/-- A closed model trained with 3 x 10^25 FLOPs by a provider outside the Union. -/
def frontierModel : Model := { trainingFlops := 3 * 10 ^ 25, thirdCountryProvider := true }
#guard frontierModel.systemicRisk
#guard gpaiObligations frontierModel ==
  { technicalDocumentation := true, downstreamInformation := true, copyrightPolicy := true,
    trainingSummary := true, authorisedRepresentative := true, systemicRiskDuties := true }
-- Exactly 10^25 is not "greater than" 10^25 (Art. 51(2)).
#guard !({ trainingFlops := 10 ^ 25 } : Model).systemicRisk
-- Art. 52(2) and (3): the Commission accepted the provider's arguments.
#guard !({ frontierModel with rebuttalAccepted := true }).systemicRisk
/-- An open-source model at 10^24 FLOPs: Art. 53(2) and 54(6) exceptions. -/
def openModel : Model :=
  { trainingFlops := 10 ^ 24, openSource := true, thirdCountryProvider := true }
#guard gpaiObligations openModel ==
  { technicalDocumentation := false, downstreamInformation := false, copyrightPolicy := true,
    trainingSummary := true, authorisedRepresentative := false, systemicRiskDuties := false }
-- Open source does not help at 3 x 10^25 FLOPs.
#guard (gpaiObligations { openModel with trainingFlops := 3 * 10 ^ 25 }).technicalDocumentation

/-! ## Timeline -/

-- A CV screening tool placed on the market on 1 September 2026.
def cvPlacement : Placement := { placedOn := ⟨2026, 9, 1⟩ }
-- Original text: high-risk rules apply from 2 August 2026.
#guard obligationsApply .original (classify cvScreening) ⟨2026, 9, 1⟩ cvPlacement
-- As amended: not before 2 December 2027, and then only after a significant change, because the
-- tool was placed on the market before that date (Art. 111(2) as amended).
#guard !obligationsApply .omnibus (classify cvScreening) ⟨2027, 12, 2⟩ cvPlacement
#guard obligationsApply .omnibus (classify cvScreening) ⟨2028, 3, 1⟩
  { cvPlacement with significantChangeOn := some ⟨2028, 1, 15⟩ }
-- A new tool placed on 1 January 2028 is bound from placing.
#guard obligationsApply .omnibus (classify cvScreening) ⟨2028, 1, 1⟩ { placedOn := ⟨2028, 1, 1⟩ }
#guard !obligationsApply .omnibus (classify cvScreening) ⟨2027, 12, 1⟩ { placedOn := ⟨2027, 1, 1⟩ }
-- Public authority use: bound by 2 August 2030 even without change.
#guard obligationsApply .omnibus (classify cvScreening) ⟨2030, 8, 2⟩
  { cvPlacement with publicAuthority := true }

-- Medical device AI: Art. 6(1) from 2 August 2027 (original), 2 August 2028 (amended).
#guard obligationsApply .original (classify medicalDeviceAI) ⟨2027, 8, 2⟩
  { placedOn := ⟨2027, 8, 2⟩ }
#guard !obligationsApply .omnibus (classify medicalDeviceAI) ⟨2027, 8, 2⟩
  { placedOn := ⟨2027, 8, 2⟩ }
#guard obligationsApply .omnibus (classify medicalDeviceAI) ⟨2028, 8, 2⟩
  { placedOn := ⟨2028, 8, 2⟩ }
-- Original Art. 111(2): an Annex I system placed in September 2026 is not a legacy system (the
-- cutoff was 2 August 2026 for every high-risk system).
#guard obligationsApply .original (classify medicalDeviceAI) ⟨2027, 8, 2⟩ cvPlacement

-- Prohibitions: social scoring from 2 February 2025, also for systems placed earlier.
#guard !obligationsApply .omnibus (classify socialScoring) ⟨2025, 2, 1⟩ { placedOn := ⟨2023, 1, 1⟩ }
#guard obligationsApply .omnibus (classify socialScoring) ⟨2025, 2, 2⟩ { placedOn := ⟨2023, 1, 1⟩ }
-- Nudification: from 2 December 2026, and not in the original text.
#guard !obligationsApply .omnibus (classify nudifier) ⟨2026, 12, 1⟩ { placedOn := ⟨2026, 1, 1⟩ }
#guard obligationsApply .omnibus (classify nudifier) ⟨2026, 12, 2⟩ { placedOn := ⟨2026, 1, 1⟩ }
#guard !obligationsApply .original (classify nudifier) ⟨2030, 1, 1⟩ { placedOn := ⟨2026, 1, 1⟩ }

-- Chatbot: Art. 50 from 2 August 2026. A legacy generator (placed 2025) has until
-- 2 December 2026 for the Art. 50(2) marking under the amended text (Art. 111(4)).
#guard !obligationsApply .omnibus (classify chatbot) ⟨2026, 8, 1⟩ { placedOn := ⟨2026, 1, 1⟩ }
#guard obligationsApply .omnibus (classify chatbot) ⟨2026, 8, 2⟩ { placedOn := ⟨2026, 1, 1⟩ }
#guard !art50Applies .omnibus .markSyntheticOutput ⟨2026, 9, 1⟩ { placedOn := ⟨2025, 6, 1⟩ }
#guard art50Applies .original .markSyntheticOutput ⟨2026, 9, 1⟩ { placedOn := ⟨2025, 6, 1⟩ }
#guard art50Applies .omnibus .markSyntheticOutput ⟨2026, 12, 2⟩ { placedOn := ⟨2025, 6, 1⟩ }

-- GPAI: a model placed in March 2025 has until 2 August 2027 (Art. 111(3)); a model placed in
-- September 2025 is bound from placing.
#guard !gpaiApplies ⟨2026, 1, 1⟩ { placedOn := ⟨2025, 3, 1⟩ }
#guard gpaiApplies ⟨2027, 8, 2⟩ { placedOn := ⟨2025, 3, 1⟩ }
#guard gpaiApplies ⟨2025, 9, 1⟩ { placedOn := ⟨2025, 9, 1⟩ }

-- Key dates.
#guard (⟨2024, 7, 12⟩ : Date).addDays 20 == entryIntoForce
#guard (⟨2026, 7, 24⟩ : Date).addDays 3 == omnibusEntryIntoForce

end EuLaw.AIAct.Tests
