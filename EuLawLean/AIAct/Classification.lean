/-!
# Regulation (EU) 2024/1689 (AI Act): risk classification

Source: OJ L, 2024/1689, 12.7.2024,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R1689>, as amended by
Regulation (EU) 2026/1744 of 8 July 2026 (Digital Omnibus on AI), OJ L, 2026/1744, 24.7.2026,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026R1744>, in force since
27 July 2026 (Art. 4 of 2026/1744: third day after publication). EUR-Lex lists the consolidated
version 02024R1689-20260727. Texts read through CELLAR on 10 December 2026.

This file models the classification rules as amended. The application dates (original and
amended) are in `EuLaw.AIAct.Timeline`.

* Art. 5(1)(a) to (h): prohibited practices, with the exceptions that are facts: (d) support of a
  human assessment based on objective and verifiable facts; (f) medical or safety reasons;
  (g) labelling or filtering of lawfully acquired biometric datasets, or categorising in the area
  of law enforcement; (h) the three objectives of (h)(i) to (iii), with the authorisation of
  Art. 5(2), (3) and (5).
* Art. 5(1)(ba) and (bb), inserted by 2026/1744: non-consensual realistic intimate imagery of an
  identifiable person, and child sexual abuse material within Directive 2011/93/EU, Art. 2(c) and
  (e), save a "without right" defence under national law. Art. 5(1a): placing on the market is
  prohibited only if that generation is the intended purpose, or a reasonably foreseeable and
  reproducible outcome without reasonable and adequate safeguards; use is prohibited only if the
  deployer uses the system for that purpose.
* Art. 6(1): a safety component of an Annex I product (or the product itself) that requires a
  third-party conformity assessment. Art. 3(14) as amended and Art. 6(1a), (1b): a safety component
  fulfils a safety function (its intended purpose is to prevent or mitigate risks to health and
  safety) or its failure endangers health and safety; a system used solely for non-safety user
  assistance, optimisation, efficiency, automation, convenience or quality control is not one,
  unless its failure endangers health and safety. Art. 6(1c): a third-party assessment required
  solely for risks other than health and safety (e.g. radio spectrum) does not count.
* Art. 6(2) and Annex III, areas 1 to 8.
* Art. 6(3): an Annex III system is not high-risk if one of conditions (a) to (d) is met, except
  that a system performing profiling of natural persons is always high-risk (last subparagraph).
* Art. 50(1) to (4): transparency duties, with their exceptions. Art. 50(6): they apply in
  addition to Chapter III, so a high-risk system can also carry them.
* Arts. 51 to 55: general-purpose AI models, systemic risk presumed above 10^25 FLOPs
  (Art. 51(2)), the Art. 52(2) and (3) rebuttal, and the obligations of Arts. 53, 54 and 55, with
  the open-source exceptions of Arts. 53(2) and 54(6).

`classify` gives the single most severe class: prohibited, then high-risk, then transparency,
then minimal. `assess` adds the Art. 50 duties, which stack on the class.

Assumptions:
* Every flag is a finding of fact (or of a competent authority) made outside the model: for
  example "significant harm" in Art. 5(1)(a), "profiling" in the sense of Art. 4(4) GDPR.
* Art. 6(3): meeting one of conditions (a) to (d) is taken to establish that the system does not
  pose a significant risk (first subparagraph); the provider's documented assessment (Art. 6(4))
  is not checked.
* Art. 5(1)(h): the exception holds when the use pursues one of the three objectives and is
  authorised under Art. 5(3) and national law under Art. 5(5) (including the urgency procedure,
  provided authorisation is requested within 24 hours); the proportionality elements of Art. 5(2)
  are folded into the authorisation.
* Art. 5(1)(ba): consent of the depicted person and Art. 5(1b) (manipulation that does not
  increase exposure) are encoded by leaving the field empty.
* A system that is both an Art. 6(1) system and in Annex III has basis `both`.

Not modelled: the definition of an AI system (Art. 3(1)) and the scope and exclusions of Art. 2
(military, research, personal use, open-source systems under Art. 2(12)); the Annex III sub-points
(only the eight areas), the "in so far as permitted" qualifiers of points 1, 6 and 7, and Commission
amendments under Art. 7; the sections of Annex I (Section B legislation is subject only to the
articles listed in Art. 2(2)) and the Art. 2(13) limitation of requirements for Art. 6(1) systems;
Art. 4 (AI literacy); Art. 52 notification deadlines; the obligations of operators other than
providers and deployers; penalties.
-/

namespace EuLaw.AIAct

/-! ## Article 5: prohibited practices -/

/-- Art. 5(1)(h)(i) to (iii): objectives for which real-time remote biometric identification in
    publicly accessible spaces may be used for law enforcement. -/
inductive RbiObjective where
  /-- (i) targeted search for victims of abduction, trafficking or sexual exploitation, or for
      missing persons. -/
  | i_victimsOrMissing
  /-- (ii) prevention of a specific, substantial and imminent threat to life or physical safety,
      or of a genuine and present or foreseeable threat of a terrorist attack. -/
  | ii_imminentThreat
  /-- (iii) localisation or identification of a suspect of an Annex II offence punishable by at
      least four years. -/
  | iii_annexIIOffence
  deriving DecidableEq, Repr

/-- Art. 5(1)(h): a use of a real-time remote biometric identification system in a publicly
    accessible space for the purposes of law enforcement. -/
structure RealTimeRbi where
  /-- The objective pursued, if it is one of (h)(i) to (iii). -/
  objective : Option RbiObjective := none
  /-- Art. 5(3) and (5): national law provides for the use, and prior authorisation was granted
      (or, in urgency, requested within 24 hours and not rejected). -/
  authorised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1)(h): the use falls within the exception. -/
def RealTimeRbi.excepted (r : RealTimeRbi) : Bool := r.objective.isSome && r.authorised

/-- Art. 5(1a): facts that decide whether a system generating material of Art. 5(1)(ba) or (bb)
    is prohibited. -/
structure HarmfulGeneration where
  /-- (a)(i) that generation or manipulation is the intended purpose of the system. -/
  intendedPurpose : Bool := false
  /-- (a)(ii) it is a reasonably foreseeable and reproducible outcome, without significant
      technical modification. -/
  foreseeableOutcome : Bool := false
  /-- (a)(ii) the system has reasonable and adequate safeguards to reliably prevent it and to
      correct observed or reported misuse. -/
  adequateSafeguards : Bool := false
  /-- (b) the deployer uses the system for the purpose of generating such material. -/
  deployerPurpose : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1a)(a) (placing on the market, putting into service) and (b) (use). -/
def HarmfulGeneration.prohibited (g : HarmfulGeneration) : Bool :=
  g.intendedPurpose || (g.foreseeableOutcome && !g.adequateSafeguards) || g.deployerPurpose

/-- The facts relevant to Art. 5(1). -/
structure Practices where
  /-- (a) subliminal, manipulative or deceptive techniques materially distorting behaviour and
      causing (or reasonably likely to cause) significant harm. -/
  a_manipulation : Bool := false
  /-- (b) exploitation of vulnerabilities due to age, disability or a specific social or economic
      situation, materially distorting behaviour and causing significant harm. -/
  b_exploitsVulnerabilities : Bool := false
  /-- (ba) generates or manipulates realistic intimate imagery (or sexually explicit activity) of
      an identifiable natural person without that person's explicit consent. -/
  ba_intimateImagery : Option HarmfulGeneration := none
  /-- (bb) generates or manipulates child sexual abuse material (Directive 2011/93/EU, Art. 2(c)
      and (e)). -/
  bb_childAbuseMaterial : Option HarmfulGeneration := none
  /-- (bb) a "without right" defence applies under national law. -/
  bb_withoutRightDefence : Bool := false
  /-- (c) evaluation or classification of persons over time based on social behaviour or
      personal characteristics (social scoring). -/
  c_socialScoring : Bool := false
  /-- (c)(i) the score leads to detrimental treatment in unrelated social contexts. -/
  c_unrelatedContext : Bool := false
  /-- (c)(ii) the score leads to unjustified or disproportionate detrimental treatment. -/
  c_disproportionate : Bool := false
  /-- (d) risk assessment of a person committing a criminal offence, based solely on profiling
      or personality traits. -/
  d_crimePrediction : Bool := false
  /-- (d) exception: supports a human assessment already based on objective and verifiable facts
      directly linked to a criminal activity. -/
  d_supportsFactBasedAssessment : Bool := false
  /-- (e) untargeted scraping of facial images from the internet or CCTV to build facial
      recognition databases. -/
  e_faceScraping : Bool := false
  /-- (f) inference of emotions of a natural person in the workplace or education. -/
  f_emotionWorkplaceEducation : Bool := false
  /-- (f) exception: intended for medical or safety reasons. -/
  f_medicalOrSafety : Bool := false
  /-- (g) biometric categorisation to infer race, political opinions, trade union membership,
      religious or philosophical beliefs, sex life or sexual orientation. -/
  g_sensitiveCategorisation : Bool := false
  /-- (g) exception: labelling or filtering of lawfully acquired biometric datasets, or
      categorising of biometric data in the area of law enforcement. -/
  g_datasetLabelling : Bool := false
  /-- (h) use of real-time remote biometric identification in publicly accessible spaces for law
      enforcement. -/
  h_realTimeRbi : Option RealTimeRbi := none
  deriving DecidableEq, Repr

/-- The prohibited practices of Art. 5(1), first subparagraph. -/
inductive Practice where
  | a | b | ba | bb | c | d | e | f | g | h
  deriving DecidableEq, Repr

/-- All practices, in the order of Art. 5(1). -/
def Practice.all : List Practice := [.a, .b, .ba, .bb, .c, .d, .e, .f, .g, .h]

theorem Practice.mem_all (p : Practice) : p ∈ Practice.all := by cases p <;> decide

/-- Practices inserted by Regulation (EU) 2026/1744. -/
def Practice.isNew : Practice → Bool
  | .ba | .bb => true
  | _ => false

/-- Art. 5(1) and (1a): practice `p` is engaged on the facts, after its exceptions. -/
def Practices.engages (s : Practices) : Practice → Bool
  | .a => s.a_manipulation
  | .b => s.b_exploitsVulnerabilities
  | .ba => s.ba_intimateImagery.any (·.prohibited)
  | .bb => s.bb_childAbuseMaterial.any (·.prohibited) && !s.bb_withoutRightDefence
  | .c => s.c_socialScoring && (s.c_unrelatedContext || s.c_disproportionate)
  | .d => s.d_crimePrediction && !s.d_supportsFactBasedAssessment
  | .e => s.e_faceScraping
  | .f => s.f_emotionWorkplaceEducation && !s.f_medicalOrSafety
  | .g => s.g_sensitiveCategorisation && !s.g_datasetLabelling
  | .h => s.h_realTimeRbi.any (!·.excepted)

/-- Facts that engage practice `p`, whatever the other facts: the practice flag set, its
    exceptions removed. -/
def Practices.add (s : Practices) : Practice → Practices
  | .a => { s with a_manipulation := true }
  | .b => { s with b_exploitsVulnerabilities := true }
  | .ba => { s with ba_intimateImagery := some { intendedPurpose := true } }
  | .bb => { s with bb_childAbuseMaterial := some { intendedPurpose := true },
                    bb_withoutRightDefence := false }
  | .c => { s with c_socialScoring := true, c_unrelatedContext := true }
  | .d => { s with d_crimePrediction := true, d_supportsFactBasedAssessment := false }
  | .e => { s with e_faceScraping := true }
  | .f => { s with f_emotionWorkplaceEducation := true, f_medicalOrSafety := false }
  | .g => { s with g_sensitiveCategorisation := true, g_datasetLabelling := false }
  | .h => { s with h_realTimeRbi := some {} }

theorem Practices.engages_add (s : Practices) (p : Practice) : (s.add p).engages p = true := by
  cases p <;> simp [add, engages, HarmfulGeneration.prohibited, RealTimeRbi.excepted]

/-! ## Article 6: high-risk systems -/

/-- Art. 6(1): an AI system related to a product covered by the Union harmonisation legislation
    listed in Annex I. -/
structure AnnexIProduct where
  /-- Art. 6(1)(a): the AI system is itself the product. -/
  isProduct : Bool := false
  /-- Art. 3(14): its intended purpose is to prevent or mitigate risks to the health and safety of
      persons or property (safety function). -/
  safetyFunction : Bool := false
  /-- Art. 6(1a): it is used solely for non-safety aspects of user assistance, performance
      optimisation, service efficiency, automation, convenience or quality control. -/
  solelyNonSafetyUse : Bool := false
  /-- Art. 3(14) and 6(1b): its failure or malfunctioning would endanger health and safety. -/
  failureEndangersSafety : Bool := false
  /-- Art. 6(1)(b): the product must undergo a third-party conformity assessment. -/
  thirdPartyAssessment : Bool := false
  /-- Art. 6(1c): that assessment is required solely for risks other than health and safety. -/
  assessmentSolelyNonSafety : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(14), 6(1a) and 6(1b): the system is a safety component. -/
def AnnexIProduct.safetyComponent (p : AnnexIProduct) : Bool :=
  p.failureEndangersSafety || (p.safetyFunction && !p.solelyNonSafetyUse)

/-- Art. 6(1)(a) and (b), with Art. 6(1c). -/
def AnnexIProduct.highRisk (p : AnnexIProduct) : Bool :=
  (p.isProduct || p.safetyComponent) && p.thirdPartyAssessment && !p.assessmentSolelyNonSafety

/-- Annex III, areas 1 to 8. -/
inductive AnnexIIIArea where
  /-- 1. Biometrics: remote identification, categorisation, emotion recognition. -/
  | biometrics
  /-- 2. Critical infrastructure. -/
  | criticalInfrastructure
  /-- 3. Education and vocational training. -/
  | education
  /-- 4. Employment, workers' management and access to self-employment. -/
  | employment
  /-- 5. Access to essential private and public services and benefits. -/
  | essentialServices
  /-- 6. Law enforcement. -/
  | lawEnforcement
  /-- 7. Migration, asylum and border control management. -/
  | migration
  /-- 8. Administration of justice and democratic processes. -/
  | justiceAndDemocracy
  deriving DecidableEq, Repr

/-- Art. 6(3), second subparagraph: conditions under which an Annex III system is not
    high-risk. -/
inductive Art6_3Condition where
  /-- (a) a narrow procedural task. -/
  | a_narrowProceduralTask
  /-- (b) improving the result of a previously completed human activity. -/
  | b_improvesHumanActivity
  /-- (c) detecting decision-making patterns, not replacing or influencing the human assessment
      without proper human review. -/
  | c_detectsPatterns
  /-- (d) a preparatory task to an assessment relevant to an Annex III use case. -/
  | d_preparatoryTask
  deriving DecidableEq, Repr

/-! ## Article 50: transparency -/

/-- Facts relevant to Art. 50(1) to (4). -/
structure TransparencyFacts where
  /-- Art. 50(1): intended to interact directly with natural persons. -/
  interactsWithPersons : Bool := false
  /-- Art. 50(1): the interaction with an AI system is obvious to a reasonably well-informed,
      observant and circumspect person. -/
  interactionObvious : Bool := false
  /-- Art. 50(2): generates synthetic audio, image, video or text content. -/
  generatesSyntheticContent : Bool := false
  /-- Art. 50(2): performs an assistive function for standard editing, or does not substantially
      alter the input data or its semantics. -/
  assistiveEditingOnly : Bool := false
  /-- Art. 50(3): an emotion recognition or biometric categorisation system. -/
  emotionOrBiometricCategorisation : Bool := false
  /-- Art. 50(4), first subparagraph: generates or manipulates deep fake image, audio or video. -/
  deepFake : Bool := false
  /-- Art. 50(4), second subparagraph: generates or manipulates text published to inform the
      public on matters of public interest. -/
  publicInterestText : Bool := false
  /-- Art. 50(4), second subparagraph: the text underwent human review or editorial control, with
      editorial responsibility. -/
  editorialControl : Bool := false
  /-- Art. 50(1) to (4): use authorised (or permitted) by law to detect, prevent, investigate or
      prosecute criminal offences. -/
  lawEnforcement : Bool := false
  /-- Art. 50(1): the system is available for the public to report a criminal offence. -/
  publicReporting : Bool := false
  deriving DecidableEq, Repr

/-- The transparency duties of Art. 50. -/
inductive Art50Duty where
  /-- Art. 50(1), provider: inform persons that they interact with an AI system. -/
  | informInteraction
  /-- Art. 50(2), provider: mark outputs as artificially generated, machine-readably. -/
  | markSyntheticOutput
  /-- Art. 50(3), deployer: inform persons exposed to the system. -/
  | informExposure
  /-- Art. 50(4), first subparagraph, deployer: disclose deep fakes. -/
  | discloseDeepFake
  /-- Art. 50(4), second subparagraph, deployer: disclose generated public-interest text. -/
  | disclosePublicInterestText
  deriving DecidableEq, Repr

/-- Art. 50(1) to (4): the duties that apply, after their exceptions. -/
def TransparencyFacts.duties (t : TransparencyFacts) : List Art50Duty :=
  (if t.interactsWithPersons && !t.interactionObvious && (!t.lawEnforcement || t.publicReporting)
    then [.informInteraction] else []) ++
  (if t.generatesSyntheticContent && !t.assistiveEditingOnly && !t.lawEnforcement
    then [.markSyntheticOutput] else []) ++
  (if t.emotionOrBiometricCategorisation && !t.lawEnforcement then [.informExposure] else []) ++
  (if t.deepFake && !t.lawEnforcement then [.discloseDeepFake] else []) ++
  (if t.publicInterestText && !t.lawEnforcement && !t.editorialControl
    then [.disclosePublicInterestText] else [])

/-! ## The AI system and its class -/

/-- An AI system, described by the facts relevant to its classification. -/
structure System where
  practices : Practices := {}
  /-- Art. 6(1): relation to an Annex I product, if any. -/
  annexI : Option AnnexIProduct := none
  /-- Art. 6(2): the Annex III area of its intended use, if any. -/
  annexIII : Option AnnexIIIArea := none
  /-- Art. 6(3): the derogation conditions met. -/
  art6_3 : List Art6_3Condition := []
  /-- Art. 6(3), last subparagraph: performs profiling of natural persons. -/
  profiling : Bool := false
  transparency : TransparencyFacts := {}
  deriving Repr

/-- The legal basis of a high-risk classification. -/
inductive HighRiskBasis where
  /-- Art. 6(1) and Annex I. -/
  | annexI
  /-- Art. 6(2) and Annex III. -/
  | annexIII
  /-- Both. -/
  | both
  deriving DecidableEq, Repr

/-- Risk classes, from the least to the most severe. -/
inductive RiskClass where
  | minimal
  /-- Only Art. 50 duties. -/
  | transparency
  | highRisk (basis : HighRiskBasis)
  /-- Prohibited under Art. 5; `p` is the first practice engaged, in the order of Art. 5(1). -/
  | prohibited (p : Practice)
  deriving DecidableEq, Repr

/-- Severity rank: 0 to 3. -/
def RiskClass.rank : RiskClass → Nat
  | .minimal => 0
  | .transparency => 1
  | .highRisk _ => 2
  | .prohibited _ => 3

instance : LE RiskClass := ⟨fun a b => a.rank ≤ b.rank⟩
instance (a b : RiskClass) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))

def RiskClass.isProhibited (c : RiskClass) : Bool := c.rank == 3
def RiskClass.isHighRisk (c : RiskClass) : Bool := c.rank == 2

/-- Art. 5(1): the first practice engaged, if any. -/
def System.prohibitedPractice (s : System) : Option Practice :=
  Practice.all.find? s.practices.engages

/-- Art. 6(1). -/
def System.art6_1 (s : System) : Bool := s.annexI.any (·.highRisk)

/-- Art. 6(2) and (3): in Annex III, and the derogation does not apply. -/
def System.art6_2 (s : System) : Bool := s.annexIII.isSome && (s.profiling || s.art6_3.isEmpty)

/-- Art. 6: the basis of the high-risk classification, if any. -/
def System.highRiskBasis (s : System) : Option HighRiskBasis :=
  match s.art6_1, s.art6_2 with
  | true, true => some .both
  | true, false => some .annexI
  | false, true => some .annexIII
  | false, false => none

/-- Arts. 5, 6 and 50: the most severe class. -/
def classify (s : System) : RiskClass :=
  match s.prohibitedPractice with
  | some p => .prohibited p
  | none =>
    match s.highRiskBasis with
    | some b => .highRisk b
    | none => if s.transparency.duties.isEmpty then .minimal else .transparency

/-- The class and, under Art. 50(6), the transparency duties that stack on it. A prohibited
    system has no duties (it may not be placed on the market or used). -/
structure Assessment where
  riskClass : RiskClass
  art50 : List Art50Duty
  deriving DecidableEq, Repr

def assess (s : System) : Assessment where
  riskClass := classify s
  art50 := if (classify s).isProhibited then [] else s.transparency.duties

/-! ## General-purpose AI models (Arts. 51 to 55) -/

/-- A general-purpose AI model. -/
structure Model where
  /-- Cumulative training compute, in floating point operations. -/
  trainingFlops : Nat
  /-- Art. 51(1)(a): high impact capabilities, evaluated with technical tools and benchmarks. -/
  highImpactEvaluated : Bool := false
  /-- Art. 51(1)(b) and 52(4): designated by the Commission. -/
  designated : Bool := false
  /-- Art. 52(2) and (3): the provider's arguments that the model does not present systemic
      risks were accepted by the Commission. -/
  rebuttalAccepted : Bool := false
  /-- Arts. 53(2) and 54(6): released under a free and open-source licence with public weights,
      architecture and usage information. -/
  openSource : Bool := false
  /-- Art. 54(1): the provider is established in a third country. -/
  thirdCountryProvider : Bool := false
  deriving DecidableEq, Repr

/-- Art. 51(2): presumption threshold, 10^25 FLOPs. -/
def systemicRiskFlops : Nat := 10 ^ 25

/-- Art. 51(1) and (2), with Art. 52(2) to (4). -/
def Model.systemicRisk (m : Model) : Bool :=
  m.designated ||
    ((m.highImpactEvaluated || decide (systemicRiskFlops < m.trainingFlops)) && !m.rebuttalAccepted)

/-- Obligations of the provider of a general-purpose AI model. -/
structure GpaiObligations where
  /-- Art. 53(1)(a): technical documentation for the AI Office (Annex XI). -/
  technicalDocumentation : Bool
  /-- Art. 53(1)(b): information for downstream providers (Annex XII). -/
  downstreamInformation : Bool
  /-- Art. 53(1)(c): copyright policy. -/
  copyrightPolicy : Bool
  /-- Art. 53(1)(d): public summary of training content. -/
  trainingSummary : Bool
  /-- Art. 54(1): authorised representative in the Union. -/
  authorisedRepresentative : Bool
  /-- Art. 55(1): evaluation, systemic risk mitigation, incident reporting, cybersecurity. -/
  systemicRiskDuties : Bool
  deriving DecidableEq, Repr

/-- Arts. 53 to 55. -/
def gpaiObligations (m : Model) : GpaiObligations where
  technicalDocumentation := !m.openSource || m.systemicRisk
  downstreamInformation := !m.openSource || m.systemicRisk
  copyrightPolicy := true
  trainingSummary := true
  authorisedRepresentative := m.thirdCountryProvider && (!m.openSource || m.systemicRisk)
  systemicRiskDuties := m.systemicRisk

/-! ## Theorems -/

theorem prohibitedPractice_isSome {s : System} {p : Practice}
    (h : s.practices.engages p = true) : s.prohibitedPractice.isSome = true := by
  unfold System.prohibitedPractice
  cases hf : Practice.all.find? s.practices.engages with
  | some _ => rfl
  | none =>
    rw [List.find?_eq_none] at hf
    exact absurd h (by simpa using hf p (Practice.mem_all p))

/-- Art. 5: a system engaging a prohibited practice is classified prohibited, whatever its other
    facts (Annex I, Annex III, Art. 6(3) conditions, profiling, transparency). -/
theorem classify_prohibited {s : System} {p : Practice} (h : s.practices.engages p = true) :
    (classify s).isProhibited = true := by
  have := prohibitedPractice_isSome h
  unfold classify
  cases hp : s.prohibitedPractice with
  | none => rw [hp] at this; contradiction
  | some q => rfl

/-- A prohibited class is the top of the order. -/
theorem le_prohibited (c : RiskClass) (p : Practice) : c ≤ .prohibited p := by
  cases c <;> show _ ≤ 3 <;> simp [RiskClass.rank]

theorem isProhibited_iff (c : RiskClass) : c.isProhibited = true ↔ ∃ p, c = .prohibited p := by
  cases c <;> simp [RiskClass.isProhibited, RiskClass.rank]

/-- Monotonicity: adding the facts of a prohibited practice never lowers the class. -/
theorem classify_le_add (s : System) (p : Practice) :
    classify s ≤ classify { s with practices := s.practices.add p } := by
  obtain ⟨q, hq⟩ := (isProhibited_iff _).mp
    (classify_prohibited (s := { s with practices := s.practices.add p })
      (Practices.engages_add s.practices p))
  rw [hq]; exact le_prohibited _ _

/-- Art. 6(1) and (2): a high-risk basis means at least high-risk. -/
theorem highRisk_le_classify {s : System} {b : HighRiskBasis}
    (h : s.highRiskBasis = some b) : RiskClass.highRisk b ≤ classify s := by
  unfold classify
  cases s.prohibitedPractice with
  | some q => exact le_prohibited _ _
  | none => simp only [h]; exact Nat.le_refl _

theorem highRiskBasis_isSome {s : System} (h : s.art6_1 = true ∨ s.art6_2 = true) :
    s.highRiskBasis.isSome = true := by
  unfold System.highRiskBasis
  rcases h with h | h <;> rw [h] <;> split <;> simp_all

/-- Art. 6(3), last subparagraph: an Annex III system that profiles natural persons is always at
    least high-risk, whatever derogation conditions it meets. -/
theorem profiling_annexIII_highRisk (s : System) (a : AnnexIIIArea) (conds : List Art6_3Condition)
    (h : s.annexIII = some a) (hp : s.profiling = true) :
    RiskClass.highRisk .annexIII ≤ classify { s with art6_3 := conds } := by
  have h2 : System.art6_2 { s with art6_3 := conds } = true := by
    simp [System.art6_2, h, hp]
  obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp (highRiskBasis_isSome (Or.inr h2))
  exact Nat.le_trans (Nat.le_refl 2) (highRisk_le_classify hb)

/-- Art. 6(3) derogates only from Art. 6(2): an Art. 6(1) system stays at least high-risk
    whatever derogation conditions it meets. -/
theorem art6_3_not_for_art6_1 (s : System) (conds : List Art6_3Condition)
    (h : s.art6_1 = true) :
    RiskClass.highRisk .annexI ≤ classify { s with art6_3 := conds } := by
  have h1 : System.art6_1 { s with art6_3 := conds } = true := h
  obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp (highRiskBasis_isSome (Or.inl h1))
  exact Nat.le_trans (Nat.le_refl 2) (highRisk_le_classify hb)

/-- Art. 51(2): above 10^25 FLOPs a model has systemic risk unless the Commission accepted the
    provider's rebuttal. -/
theorem systemicRisk_of_flops (m : Model) (h : systemicRiskFlops < m.trainingFlops)
    (hr : m.rebuttalAccepted = false) : m.systemicRisk = true := by
  simp [Model.systemicRisk, h, hr]

/-- Art. 53(2) and 54(6): the open-source exceptions never benefit a model with systemic risk. -/
theorem systemicRisk_full_obligations (m : Model) (h : m.systemicRisk = true) :
    (gpaiObligations m).technicalDocumentation = true ∧
      (gpaiObligations m).downstreamInformation = true ∧
      (gpaiObligations m).systemicRiskDuties = true := by
  simp [gpaiObligations, h]

end EuLaw.AIAct
