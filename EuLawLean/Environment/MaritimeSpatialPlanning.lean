import EuLawLean.Environment.MarineStrategy

/-!
# Directive 2014/89/EU establishing a framework for maritime spatial planning

Source: Directive 2014/89/EU of the European Parliament and of the Council of 23 July 2014
establishing a framework for maritime spatial planning, OJ L 257, 28.8.2014, p. 135, ELI
<http://data.europa.eu/eli/dir/2014/89/oj>, CELEX 32014L0089. Version used: the original text
(CELLAR records no amending act and no corrigendum, so it is the text in force).

The Directive is a framework: most of Arts. 4 to 12 are qualitative duties ("take into account",
"aim to promote", "endeavour"). They are modelled as Boolean inputs, so those articles are only
partly covered. The dates, the scope test, the landlocked exemption, the competent authority
information (Art. 13 and the Annex) and the reporting periods (Art. 14) are modelled fully.

Checked figures and rules:
* Art. 1: framework aimed at sustainable growth of maritime economies, sustainable development
  of marine areas and sustainable use of marine resources, contributing to the Art. 5 objectives.
* Art. 2(1): applies to marine waters of Member States; not to coastal waters or parts thereof
  falling under a Member State's town and country planning, provided that this is communicated in
  its maritime spatial plans. Art. 2(2): not to activities whose sole purpose is defence or
  national security. Art. 2(3): no interference with the extent and coverage of plans; not
  applicable to town and country planning. Art. 2(4): no effect on sovereign rights or on the
  delimitation of maritime boundaries.
* Art. 3(3): marine region = Art. 4 of Directive 2008/56/EC (reused from `MarineStrategy`).
  Art. 3(4): marine waters = the waters, seabed and subsoil of Art. 3(1)(a) of Directive
  2008/56/EC plus coastal waters within Art. 2(7) of Directive 2000/60/EC with their seabed and
  subsoil. Unlike Art. 3(1)(b) of Directive 2008/56/EC, coastal waters count without the condition
  that the aspect is not addressed by other legislation (`msfd_marine_imp`, `coastal_converse`).
* Art. 4(1), (2), (6): establish and implement maritime spatial planning, taking into account
  land-sea interactions; existing national mechanisms may be used if they conform.
* Art. 5(2): the four objectives to which plans shall aim to contribute (energy at sea, maritime
  transport, fisheries and aquaculture, environment including climate resilience) and the optional
  ones (sustainable tourism, sustainable extraction of raw materials, others).
* Art. 6(2)(a) to (g): the seven minimum requirements; (b) lists environmental, economic, social
  and safety aspects. Art. 6(3): review at least every ten years.
* Art. 7(1): land-sea interactions through the planning process or through other processes whose
  outcome is reflected in the plans.
* Art. 8(1): plans identify the spatial and temporal distribution of activities and uses;
  Art. 8(2): the eleven possible activities, uses and interests (an indicative list).
* Art. 9: information of all interested parties and early consultation; access to final plans.
* Art. 10: best available data; (a) and (b) are examples.
* Art. 11: cooperation of Member States bordering marine waters through (a), (b) and/or (c).
* Art. 12: endeavour, where possible, to cooperate with third countries.
* Art. 13 and the Annex: designation of competent authorities; list with the five Annex items
  (item (4) only for a coordinating body, item (5) for waters in a shared marine region or
  subregion); changes notified within six months of coming into effect.
* Art. 14(1): copies of plans and updates within three months of publication. Art. 14(2):
  Commission report at the latest one year after the plan deadline (31 March 2022) and every four
  years thereafter.
* Art. 15(1) and (2): transposition and designation of competent authorities by
  18 September 2016. Art. 15(3): plans as soon as possible and at the latest by 31 March 2021.
  Art. 15(4): no obligation to transpose and implement for landlocked Member States.
* Art. 16: entry into force on the twentieth day following publication (28 August 2014), so on
  17 September 2014. Art. 17: addressed to the Member States.

Case law: in C-457/18 Slovenia v Croatia (31 January 2020) Slovenia relied, among others, on
Arts. 2(4) and 11(1); the Court held (operative part, point 2; paragraphs 100 to 108) that it
lacks jurisdiction, because the alleged infringements were ancillary to a border arbitration
outside EU law. The judgment does not interpret the Directive and no rule is derived from it.

Pending proposals were not checked against their text; none is modelled.

Difference from the figures given with the task: the Art. 2(1) exclusion of coastal waters under
town and country planning applies only if it is communicated in the maritime spatial plans
(`excludedCoastal`). All the dates given (18 September 2016 twice, 31 March 2021, ten-year review
in Art. 6(3)) were confirmed.

Assumptions:
* Fixed calendar dates (18 September 2016, a Sunday; 31 March 2021) are not rolled forward under
  Regulation 1182/71: the Directive sets them as dates, not as periods.
* Art. 6(3): the ten years run from the establishment of the plan or its last review, counted as
  120 calendar months (`Date.addMonths`), without working-day extension.
* Art. 13(3) refers to "the information provided pursuant to paragraph 1"; the information is in
  fact provided under paragraph 2. It is read as covering the designation (paragraph 1) and the
  list with the Annex items (paragraph 2). The six months are computed under Regulation 1182/71.
* Art. 14(1): the three months are computed under Regulation 1182/71 from the publication of
  the plan or update.
* Art. 15(4): whether a Member State is landlocked is a geographic fact, taken as an input; the
  Directive lists no States.
* Art. 2(1): only waters that are coastal waters under Directive 2000/60/EC can be excluded as
  falling under town and country planning.
* Annex, point (5): required only where the waters fall within a marine region or subregion
  shared with another Member State (`sharesRegion`).
* Art. 14(2): the report dates are fixed calendar dates (31 March), not periods under
  Regulation 1182/71.
* Art. 15: a step done after its deadline stays reported as late in `breaches`; later compliance
  does not cure the past breach.
-/

namespace EuLaw.Environment.MaritimeSpatialPlanning

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 14 to 16) -/

/-- Art. 16: publication in OJ L 257 of 28 August 2014. -/
def published : Date := ⟨2014, 8, 28⟩

/-- Art. 16: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 16: the Directive entered into force on 17 September 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 9, 17⟩ := by decide

/-- Art. 15(1): transposition by 18 September 2016. -/
def transpositionDeadline : Date := ⟨2016, 9, 18⟩

/-- Art. 15(2): the competent authorities of Art. 13(1) designated by 18 September 2016. -/
def authorityDesignationDeadline : Date := ⟨2016, 9, 18⟩

/-- Art. 15(3): maritime spatial plans established at the latest by 31 March 2021. -/
def planDeadline : Date := ⟨2021, 3, 31⟩

/-- Art. 14(2): the k-th Commission progress report, due one year after the plan deadline of
    Art. 15(3) (31 March 2022) and every four years thereafter. -/
def commissionReport (k : Nat) : Date := ⟨planDeadline.year + 1 + 4 * k, 3, 31⟩

/-- Art. 15(1) and (2): both deadlines are the same day. -/
theorem designation_eq_transposition : authorityDesignationDeadline = transpositionDeadline := rfl

/-- Arts. 14 to 16: entry into force, transposition, plans and the first report come in order. -/
theorem dates_ordered :
    published < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline < planDeadline ∧ planDeadline < commissionReport 0 := by
  decide

/-- Arts. 15(1) and 16: counterexample to a natural guess, the transposition deadline is not
    the second anniversary of entry into force (it is one day later). -/
theorem transposition_not_anniversary :
    transpositionDeadline ≠ ⟨entryIntoForce.year + 2, entryIntoForce.month, entryIntoForce.day⟩ ∧
      transpositionDeadline = (⟨2016, 9, 17⟩ : Date).addDays 1 := by
  decide

/-- Art. 15(1): 18 September 2016 is a Sunday (see Assumptions: not rolled forward). -/
theorem transposition_sunday : transpositionDeadline.weekday = .sunday := by decide

/-- Art. 14(2): the first report falls on 31 March 2022, the second on 31 March 2026. -/
theorem commissionReport_first : commissionReport 0 = ⟨2022, 3, 31⟩ ∧
    commissionReport 1 = ⟨2026, 3, 31⟩ := by decide

/-- Helper for Art. 14(2): 31 March of a year from 1 on is an existing date. -/
theorem mar31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 3, 31⟩ : Date).Valid := by
  simp [Date.Valid, daysInMonth, hy]

/-- Art. 14(2): the reports are strictly increasing in time. -/
theorem commissionReport_lt (k : Nat) : commissionReport k < commissionReport (k + 1) :=
  Date.toDays_lt_of_key_lt (mar31_valid _ (by simp only [planDeadline]; omega))
    (mar31_valid _ (by simp only [planDeadline]; omega))
    (by simp only [commissionReport, planDeadline, Date.key]; omega)

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(4): marine waters for maritime spatial planning: the waters, seabed and subsoil of
    Art. 3(1)(a) of Directive 2008/56/EC plus coastal waters within Art. 2(7) of Directive
    2000/60/EC (the facts are those of `MarineStrategy.Waters`). -/
def marineWaters (w : MarineStrategy.Waters) : Bool :=
  (w.seawardOfBaseline && w.withinJurisdiction && !w.adjacentToOverseas) || w.coastalWFD

/-- Art. 2(1): an area of water with the facts relevant to the town and country planning
    exclusion. -/
structure Area where
  /-- Art. 3(4): the physical and legal facts of the waters. -/
  waters : MarineStrategy.Waters
  /-- Art. 2(1): the area falls under the Member State's town and country planning. -/
  townAndCountryPlanning : Bool
  /-- Art. 2(1): that is communicated in the Member State's maritime spatial plans. -/
  communicatedInPlan : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1), second sentence: coastal waters (or parts) under town and country planning are
    excluded, provided that this is communicated in the maritime spatial plans. -/
def excludedCoastal (a : Area) : Bool :=
  a.waters.coastalWFD && a.townAndCountryPlanning && a.communicatedInPlan

/-- Art. 2(1) and (2): the Directive applies to the area and activity if the area is marine
    water, not excluded under Art. 2(1), and the activity is not solely for defence or national
    security. -/
def applies (a : Area) (soleDefenceOrSecurity : Bool) : Bool :=
  marineWaters a.waters && !excludedCoastal a && !soleDefenceOrSecurity

/-- Art. 3(4): every marine water under Directive 2008/56/EC is marine water here. -/
theorem msfd_marine_imp (w : MarineStrategy.Waters) (h : w.marine = true) :
    marineWaters w = true := by
  cases h1 : w.seawardOfBaseline <;> cases h2 : w.withinJurisdiction <;>
    cases h3 : w.adjacentToOverseas <;> cases h4 : w.coastalWFD <;>
    cases h5 : w.aspectAddressedElsewhere <;>
    simp_all [MarineStrategy.Waters.marine, marineWaters]

/-- Helper for Art. 3(4): coastal waters whose aspect is addressed by Directive 2000/60/EC. -/
def coastalAddressed : MarineStrategy.Waters := ⟨false, true, false, true, true⟩

/-- Art. 3(4): the converse fails, coastal waters are always marine waters here but not under
    Art. 3(1)(b) of Directive 2008/56/EC when the aspect is addressed elsewhere. -/
theorem coastal_converse :
    marineWaters coastalAddressed = true ∧ coastalAddressed.marine = false := by decide

/-- Art. 2(2): an activity solely for defence or national security is outside the Directive. -/
theorem defence_excluded (a : Area) : applies a true = false := by
  simp [applies]

/-- Art. 2(1): the town and country planning exclusion needs the communication in the plan. -/
theorem exclusion_needs_communication (a : Area) (h : a.communicatedInPlan = false) :
    excludedCoastal a = false := by
  simp [excludedCoastal, h]

/-- Art. 2(1): only coastal waters can be excluded as falling under town and country planning. -/
theorem exclusion_only_coastal (a : Area) (h : a.waters.coastalWFD = false) :
    excludedCoastal a = false := by
  simp [excludedCoastal, h]

/-- Art. 2(1) and 3(4): the Directive applies only within marine waters. -/
theorem applies_marine (a : Area) (d : Bool) (h : applies a d = true) :
    marineWaters a.waters = true := by
  simp only [applies, Bool.and_eq_true] at h
  exact h.1.1

/-! ## Landlocked Member States (Art. 15(4)) -/

/-- Art. 15(4) and Art. 17: the Directive is addressed to all Member States, but the obligation
    to transpose and implement it does not apply to landlocked Member States. -/
def mustTransposeAndImplement (landlocked : Bool) : Bool := !landlocked

/-- Art. 15(4): a landlocked Member State has no obligation at all, whereas a Member State
    without marine waters must still transpose Arts. 6 and 7 of Directive 2008/56/EC
    (Art. 26(3) of that Directive). -/
theorem landlocked_vs_msfd :
    mustTransposeAndImplement true = false ∧ MarineStrategy.mustTranspose false 6 = true := by
  decide

/-! ## Objectives (Arts. 1 and 5) -/

/-- Art. 1(2) and Art. 5(2): the objectives to which maritime spatial plans contribute. -/
inductive Objective where
  /-- Art. 5(2): sustainable development of energy sectors at sea. -/
  | energyAtSea
  /-- Art. 5(2): maritime transport. -/
  | maritimeTransport
  /-- Art. 5(2): fisheries and aquaculture. -/
  | fisheriesAquaculture
  /-- Art. 5(2): preservation, protection and improvement of the environment, including
      resilience to climate change impacts. -/
  | environment
  /-- Art. 5(2), second sentence: sustainable tourism (optional). -/
  | sustainableTourism
  /-- Art. 5(2), second sentence: sustainable extraction of raw materials (optional). -/
  | rawMaterials
  /-- Art. 5(2), second sentence: "other objectives such as" (optional). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(2): the four objectives plans "shall aim to contribute" to. -/
def mandatoryObjectives : List Objective :=
  [.energyAtSea, .maritimeTransport, .fisheriesAquaculture, .environment]

/-- Art. 5(2) and (3): the plans aim at the four mandatory objectives; their weighting is left to
    the Member State, and optional objectives may be added. -/
def objectivesOk (pursued : List Objective) : Bool :=
  mandatoryObjectives.all (· ∈ pursued)

/-- Art. 5(2): adding an optional objective never breaks compliance. -/
theorem objectivesOk_cons (o : Objective) (l : List Objective) (h : objectivesOk l = true) :
    objectivesOk (o :: l) = true := by
  simp only [objectivesOk, List.all_eq_true, decide_eq_true_eq] at *
  intro x hx
  exact List.mem_cons_of_mem _ (h x hx)

/-- Art. 5(2): tourism alone, without the mandatory objectives, is not enough. -/
theorem tourism_alone_not_ok : objectivesOk [.sustainableTourism] = false := by decide

/-! ## Minimum requirements (Arts. 4, 6 and 7) -/

/-- Art. 6(2): the procedural steps of a Member State, each a Boolean input. -/
structure Process where
  /-- Art. 6(2)(a), with Arts. 4(2) and 7: land-sea interactions taken into account. -/
  landSea : Bool
  /-- Art. 6(2)(b): environmental aspects. -/
  environmental : Bool
  /-- Art. 6(2)(b): economic aspects. -/
  economic : Bool
  /-- Art. 6(2)(b): social aspects. -/
  social : Bool
  /-- Art. 6(2)(b): safety aspects. -/
  safety : Bool
  /-- Art. 6(2)(c): aim to promote coherence with other processes (e.g. integrated coastal
      management). -/
  coherence : Bool
  /-- Art. 6(2)(d): stakeholder involvement under Art. 9. -/
  stakeholders : Bool
  /-- Art. 6(2)(e): best available data under Art. 10. -/
  bestData : Bool
  /-- Art. 6(2)(f): trans-boundary cooperation between Member States under Art. 11. -/
  transboundary : Bool
  /-- Art. 6(2)(g): promote cooperation with third countries under Art. 12. -/
  thirdCountries : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): all minimum requirements are met. -/
def meetsMinimum (p : Process) : Bool :=
  p.landSea && p.environmental && p.economic && p.social && p.safety && p.coherence &&
    p.stakeholders && p.bestData && p.transboundary && p.thirdCountries

/-- Art. 6(2): a process meeting every requirement (non-vacuity witness). -/
def fullProcess : Process := ⟨true, true, true, true, true, true, true, true, true, true⟩

/-- Art. 6(2): the full process meets the minimum requirements. -/
theorem fullProcess_meets : meetsMinimum fullProcess = true := by decide

/-- Art. 6(2)(b): leaving out safety aspects alone breaks the minimum requirements. -/
theorem safety_needed : meetsMinimum { fullProcess with safety := false } = false := by decide

/-- Art. 6(2)(f): leaving out trans-boundary cooperation alone breaks the minimum
    requirements. -/
theorem transboundary_needed :
    meetsMinimum { fullProcess with transboundary := false } = false := by decide

/-- Art. 6(2)(a) and (b): meeting the minimum implies the land-sea and the four aspects. -/
theorem meetsMinimum_aspects (p : Process) (h : meetsMinimum p = true) :
    p.landSea = true ∧ p.environmental = true ∧ p.economic = true ∧ p.social = true ∧
      p.safety = true := by
  simp only [meetsMinimum, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1.1.1.1.1, h.1.1.1.1.1.1.1.1.2, h.1.1.1.1.1.1.1.2, h.1.1.1.1.1.1.2,
    h.1.1.1.1.1.2⟩

/-- Art. 7(1): land-sea interactions are taken into account either in the planning process or
    through other formal or informal processes whose outcome is reflected in the plans. -/
def landSeaOk (inPlanningProcess viaOtherProcess reflectedInPlan : Bool) : Bool :=
  inPlanningProcess || (viaOtherProcess && reflectedInPlan)

/-- Art. 7(1): an other process (such as integrated coastal management) is not enough unless
    its outcome is reflected in the plans. -/
theorem otherProcess_needs_reflection : landSeaOk false true false = false := by decide

/-- Art. 4(6): existing national policies, regulations or mechanisms may be used or built on if
    they conform to the Directive. -/
def mayBuildOnExisting (conformsToDirective : Bool) : Bool := conformsToDirective

/-! ## Review (Art. 6(3)) -/

/-- Art. 6(3): the longest review interval, ten years, in months. -/
def maxReviewMonths : Nat := 120

/-- Art. 6(3): the interval decided by the Member State, capped at ten years. -/
def reviewInterval (chosenMonths : Nat) : Nat := min chosenMonths maxReviewMonths

/-- Art. 6(3): whatever the Member State decides, the interval never exceeds ten years. -/
theorem reviewInterval_le (c : Nat) : reviewInterval c ≤ 120 := by
  simp only [reviewInterval, maxReviewMonths]; omega

/-- Art. 6(3): a shorter interval chosen by the Member State is respected. -/
theorem reviewInterval_of_le (c : Nat) (h : c ≤ 120) : reviewInterval c = c := by
  simp only [reviewInterval, maxReviewMonths]; omega

/-- Art. 6(3): the latest date of the next review of a plan established or reviewed on `last`. -/
def reviewDeadline (last : Date) : Date := last.addMonths maxReviewMonths

/-- Art. 6(3): a sequence of establishment and review dates complies if each step comes after
    the previous one and at most ten years later. -/
def reviewsCompliant : List Date → Bool
  | a :: b :: rest => decide (a ≤ b) && decide (b ≤ reviewDeadline a) && reviewsCompliant (b :: rest)
  | _ => true

/-- Arts. 6(3) and 15(3): a plan established by 31 March 2021 must first be reviewed by
    31 March 2031 at the latest. -/
theorem firstReview_by_2031 (d : Date) (hd : d.Valid) (h : d ≤ planDeadline) :
    reviewDeadline d ≤ ⟨2031, 3, 31⟩ := by
  have hm := Date.addMonths_mono hd (by decide : planDeadline.Valid) h maxReviewMonths
  have he : planDeadline.addMonths maxReviewMonths = ⟨2031, 3, 31⟩ := by decide
  unfold reviewDeadline
  rw [← he]
  exact hm

/-! ## Activities and uses (Art. 8) -/

/-- Art. 8(2): the possible activities, uses and interests (an indicative list). -/
inductive Use where
  /-- Art. 8(2), first indent. -/
  | aquaculture
  /-- Art. 8(2), second indent. -/
  | fishing
  /-- Art. 8(2), third indent: oil, gas, other energy, minerals, aggregates, renewables. -/
  | energyAndExtractionInstallations
  /-- Art. 8(2), fourth indent. -/
  | maritimeTransportRoutes
  /-- Art. 8(2), fifth indent. -/
  | militaryTraining
  /-- Art. 8(2), sixth indent. -/
  | natureConservation
  /-- Art. 8(2), seventh indent. -/
  | rawMaterialExtraction
  /-- Art. 8(2), eighth indent. -/
  | scientificResearch
  /-- Art. 8(2), ninth indent. -/
  | cablesAndPipelines
  /-- Art. 8(2), tenth indent. -/
  | tourism
  /-- Art. 8(2), eleventh indent. -/
  | underwaterCulturalHeritage
  deriving DecidableEq, Repr

/-- Art. 8(2): the eleven indents. -/
def allUses : List Use :=
  [.aquaculture, .fishing, .energyAndExtractionInstallations, .maritimeTransportRoutes,
   .militaryTraining, .natureConservation, .rawMaterialExtraction, .scientificResearch,
   .cablesAndPipelines, .tourism, .underwaterCulturalHeritage]

/-- Art. 8(2): there are eleven indents. -/
theorem allUses_length : allUses.length = 11 := by decide

/-- Art. 8(1): the content of a maritime spatial plan. -/
structure Plan where
  /-- Art. 8(1): spatial distribution of relevant existing and future activities and uses. -/
  spatial : Bool
  /-- Art. 8(1): temporal distribution of those activities and uses. -/
  temporal : Bool
  /-- Art. 8(2): the activities and uses covered. -/
  uses : List Use
  deriving DecidableEq, Repr

/-- Art. 8(1): the plan identifies both the spatial and the temporal distribution. The list of
    Art. 8(2) is indicative ("may include"), so no particular use is required. -/
def meetsArt8 (p : Plan) : Bool := p.spatial && p.temporal

/-- Art. 8(2): a plan covering none of the listed uses may still comply (the list is
    indicative). -/
theorem art8_list_indicative : meetsArt8 ⟨true, true, []⟩ = true := by decide

/-- Art. 8(1): a purely spatial plan without the temporal distribution does not comply. -/
theorem art8_temporal_needed : meetsArt8 ⟨true, false, allUses⟩ = false := by decide

/-! ## Participation, data and cooperation (Arts. 9 to 12) -/

/-- Art. 9: the public participation steps. -/
structure Participation where
  /-- Art. 9(1): all interested parties informed. -/
  informed : Bool
  /-- Art. 9(1): relevant stakeholders, authorities and the public concerned consulted. -/
  consulted : Bool
  /-- Art. 9(1): at an early stage in the development of the plans. -/
  earlyStage : Bool
  /-- Art. 9(2): access to the plans once finalised. -/
  accessToFinal : Bool
  deriving DecidableEq, Repr

/-- Art. 9: all participation steps are met. -/
def participationOk (p : Participation) : Bool :=
  p.informed && p.consulted && p.earlyStage && p.accessToFinal

/-- Art. 9(1): consultation only at a late stage does not comply. -/
theorem late_consultation : participationOk ⟨true, true, false, true⟩ = false := by decide

/-- Art. 10(2): the kinds of data that may be used (examples). -/
inductive DataKind where
  /-- Art. 10(2)(a): environmental, social and economic data on the Art. 8 activities. -/
  | activityData
  /-- Art. 10(2)(b): marine physical data. -/
  | physicalData
  /-- Art. 10(2): "inter alia", other data. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1): the Member State organises the use of the best available data and decides how
    to share it; the kinds used are its choice (Art. 10(2) is indicative). -/
def dataOk (bestAvailableUsed sharingOrganised : Bool) (_kinds : List DataKind) : Bool :=
  bestAvailableUsed && sharingOrganised

/-- Art. 11(2): the channels of cooperation between Member States. -/
inductive Channel where
  /-- Art. 11(2)(a): existing regional structures such as Regional Sea Conventions. -/
  | regionalStructure
  /-- Art. 11(2)(b): networks or structures of competent authorities. -/
  | authorityNetwork
  /-- Art. 11(2)(c): any other method meeting Art. 11(1), e.g. sea-basin strategies. -/
  | otherMethod
  deriving DecidableEq, Repr

/-- Art. 11: a Member State bordering marine waters cooperates through at least one channel
    ("and/or"). -/
def cooperationOk (bordersMarineWaters : Bool) (channels : List Channel) : Bool :=
  !bordersMarineWaters || !channels.isEmpty

/-- Art. 11(2): any single channel is enough. -/
theorem single_channel (c : Channel) : cooperationOk true [c] = true := by
  cases c <;> decide

/-- Art. 11(1): no channel at all does not comply. -/
theorem no_channel : cooperationOk true [] = false := by decide

/-- Art. 12: the duty to endeavour to cooperate with third countries arises only where
    possible. -/
def thirdCountryDuty (possible : Bool) : Bool := possible

/-! ## Marine regions (Arts. 3(3) and 11(1)) -/

/-- Art. 3(3): marine region as in Art. 4 of Directive 2008/56/EC. -/
abbrev MarineRegion := MarineStrategy.Region

/-- Art. 11(1) and Annex, point (5): two Member States share a marine region if one of the
    regions of the first is among those of the second. -/
def sharesRegion (a b : List MarineRegion) : Bool := a.any (· ∈ b)

/-! ## Competent authorities (Art. 13 and the Annex) -/

/-- Annex: the items of information on the competent authorities. -/
inductive AnnexItem where
  /-- Annex, point (1): name and address. -/
  | nameAndAddress
  /-- Annex, point (2): legal status. -/
  | legalStatus
  /-- Annex, point (3): responsibilities. -/
  | responsibilities
  /-- Annex, point (4): membership, when acting as coordinating body for other authorities. -/
  | membership
  /-- Annex, point (5): regional coordination with Member States in the same marine region or
      subregion. -/
  | regionalCoordination
  deriving DecidableEq, Repr

/-- Art. 13(2) and the Annex: the items required, depending on whether the authority acts as a
    coordinating body (point (4)) and whether the waters fall in a marine region or subregion
    shared with another Member State (point (5)). -/
def requiredItems (coordinatingBody sharedRegion : Bool) : List AnnexItem :=
  [.nameAndAddress, .legalStatus, .responsibilities] ++
    (if coordinatingBody then [.membership] else []) ++
    (if sharedRegion then [.regionalCoordination] else [])

/-- Art. 13(2): the list sent to the Commission contains every required item. -/
def listComplete (coordinatingBody sharedRegion : Bool) (provided : List AnnexItem) : Bool :=
  (requiredItems coordinatingBody sharedRegion).all (· ∈ provided)

/-- Annex: points (1) to (3) are always required. -/
theorem basic_items_required (c s : Bool) :
    AnnexItem.nameAndAddress ∈ requiredItems c s ∧ AnnexItem.legalStatus ∈ requiredItems c s ∧
      AnnexItem.responsibilities ∈ requiredItems c s := by
  cases c <;> cases s <;> decide

/-- Annex, point (4): membership is required only for a coordinating body. -/
theorem membership_iff (c s : Bool) :
    (AnnexItem.membership ∈ requiredItems c s) ↔ c = true := by
  cases c <;> cases s <;> decide

/-- Art. 13(1) and Art. 15(2): designation of the competent authorities on time. -/
def designationTimely (designated : Date) : Bool := decide (designated ≤ authorityDesignationDeadline)

/-- Art. 13(3): changes notified to the Commission within six months of coming into effect. -/
def changeNotificationDeadline (hol : List Date) (effective : Date) : Date :=
  periodEndDate hol effective (.months 6)

/-! ## Monitoring and reporting (Art. 14) -/

/-- Art. 14(1): copies of plans and updates sent to the Commission and the Member States
    concerned within three months of publication. -/
def copiesDeadline (hol : List Date) (publication : Date) : Date :=
  periodEndDate hol publication (.months 3)

/-! ## Implementation status (Arts. 4, 13 and 15) -/

/-- Art. 15: the deadlines a Member State can miss. -/
inductive Breach where
  /-- Art. 15(1): no transposition by 18 September 2016. -/
  | lateTransposition
  /-- Art. 15(2): no competent authority designated by 18 September 2016. -/
  | lateDesignation
  /-- Art. 15(3) with Art. 4(1): no plan established by 31 March 2021. -/
  | latePlan
  deriving DecidableEq, Repr

/-- Art. 15: what a Member State has done, with the dates (none if not yet done). -/
structure Implementation where
  /-- Art. 15(4): the Member State is landlocked. -/
  landlocked : Bool
  /-- Art. 15(1): date of the transposing measures. -/
  transposed : Option Date
  /-- Arts. 13(1) and 15(2): date of designation of the competent authorities. -/
  designated : Option Date
  /-- Arts. 4(1) and 15(3): date of establishment of the maritime spatial plans. -/
  planEstablished : Option Date
  deriving DecidableEq, Repr

/-- Art. 15: a step is late at `asOf` if the deadline has passed and the step was not done by
    the deadline. -/
def late (deadline asOf : Date) : Option Date → Bool
  | none => decide (deadline < asOf)
  | some d => decide (deadline < asOf) && decide (deadline < d)

/-- Art. 15(1) to (4): the breaches of a Member State at `asOf`; none for a landlocked one. -/
def breaches (i : Implementation) (asOf : Date) : List Breach :=
  if i.landlocked then [] else
    (if late transpositionDeadline asOf i.transposed then [.lateTransposition] else []) ++
    (if late authorityDesignationDeadline asOf i.designated then [.lateDesignation] else []) ++
    (if late planDeadline asOf i.planEstablished then [.latePlan] else [])

/-- Art. 15(4): a landlocked Member State is never in breach. -/
theorem landlocked_no_breach (i : Implementation) (h : i.landlocked = true) (d : Date) :
    breaches i d = [] := by
  simp [breaches, h]

/-- Art. 15: nothing can be late on or before the deadline. -/
theorem not_late_before (deadline asOf : Date) (o : Option Date) (h : asOf ≤ deadline) :
    late deadline asOf o = false := by
  have h' : ¬ deadline < asOf := by
    show ¬ deadline.toDays < asOf.toDays
    have : asOf.toDays ≤ deadline.toDays := h
    omega
  cases o <;> simp [late, h']

/-- Art. 15: a step done on time is never late, whatever the date of assessment. -/
theorem done_on_time (deadline asOf d : Date) (h : d ≤ deadline) :
    late deadline asOf (some d) = false := by
  have h' : ¬ deadline < d := by
    show ¬ deadline.toDays < d.toDays
    have : d.toDays ≤ deadline.toDays := h
    omega
  simp [late, h']

/-- Art. 15(3): no plan breach can be found before 1 April 2021. -/
theorem no_plan_breach_before (i : Implementation) (asOf : Date) (h : asOf ≤ planDeadline) :
    Breach.latePlan ∉ breaches i asOf := by
  have hl := not_late_before planDeadline asOf i.planEstablished h
  unfold breaches
  split
  · simp
  · simp only [hl]
    split <;> split <;> simp

end EuLaw.Environment.MaritimeSpatialPlanning
