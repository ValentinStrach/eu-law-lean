import EuLawLean.Time.Calendar

/-!
# Directive 2011/92/EU: environmental impact assessment, nuclear project categories

Source: <https://eur-lex.europa.eu/eli/dir/2011/92/oj>, consolidated text
02011L0092-20140515 (<https://eur-lex.europa.eu/eli/dir/2011/92/2014-05-15/eng>).
The version selectors implement Directive 2014/52/EU, Art. 3
(<https://eur-lex.europa.eu/eli/dir/2014/52/oj>). The procedural rules below use the amended text.
The proposal COM(2025) 984, procedure 2025/0391(COD), is pending and outside this model.

Scope: nuclear entries in Annex I(2)(b), (3) and Annex II(2)(d), (3)(a), (3)(g), (11)(f), plus changes and
pilot projects under Annexes I(24) and II(13) in this scope. General procedural rules are shared by
projects on the routes identified here. Other sectors, full national transposition, the substance of
environmental findings and the historical procedure are outside the coverage. Arts. 9a, 10, 10a and
12 to 16 are outside the coverage. Arts. 2(2)-(3), 5, 6, 8a, 9 and 11 are represented at the level
of the procedural obligations stated below. Scientific evidence, reasonable time, significance,
relevance, national rules and legal qualifications are inputs. A report heading marked present is
evidence of presence only. Project inputs record qualifications for the whole project, including
inseparably linked works, and may match several categories.
-/

namespace EuLaw.Environment.EIA

open EuLaw.Time

/-- Art. 1(2)(a) and Art. 4: a finding may be established, ruled out, or unresolved. -/
inductive Finding where
  | yes | no | unknown
  deriving DecidableEq, Repr

private def Finding.and (a b : Finding) : Finding :=
  match a, b with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

private def Finding.or (a b : Finding) : Finding :=
  match a, b with
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

private def Finding.neg : Finding → Finding
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

private def checkFact (value : Option α) (test : α → Bool) : Finding :=
  match value with
  | none => .unknown
  | some value => if test value then .yes else .no

/-- Art. 1(2)(a): qualifications on the proposed activity, separate from its Annex category. -/
structure ProjectFacts where
  constructionOrPhysicalWorks : Finding := .unknown
  interventionInNaturalSurroundingsOrLandscape : Finding := .unknown
  deriving Repr

/-- Art. 1(2)(a), C-411/17, paras. 61-72: either statutory limb qualifies as a project.
    A renewal decision alone does not establish physical works. The works and an inseparably
    linked extension are evaluated as a single project when the facts establish that link. -/
def ProjectFacts.isProject (p : ProjectFacts) : Finding :=
  p.constructionOrPhysicalWorks.or p.interventionInNaturalSurroundingsOrLandscape

/-- Annex I(2)(b) and its footnote: facts relevant to reactor projects. The thermal load,
    when known, is a nonnegative rational number in watts, without rounding at 1 kW. -/
structure ReactorFacts where
  powerStationOrOtherReactor : Finding := .unknown
  qualifyingResearchPurpose : Finding := .unknown
  maxContinuousThermalWatts : Option {w : Rat // 0 ≤ w} := none
  allFuelPermanentlyRemoved : Finding := .unknown
  allOtherContaminatedElementsPermanentlyRemoved : Finding := .unknown

/-- Annex I(2)(b): the purpose finding concerns research installations for the production
    and conversion of fissionable and fertile materials. Low power alone is insufficient. -/
def ReactorFacts.researchException (r : ReactorFacts) : Finding :=
  r.qualifyingResearchPurpose.and
    (checkFact r.maxContinuousThermalWatts (fun w => decide (w.val ≤ 1000)))

/-- Annex I(2)(b), footnote: both kinds of material must have been permanently removed
    from the installation site. An operational shutdown is not this finding. -/
def ReactorFacts.hasCeasedToBeReactor (r : ReactorFacts) : Finding :=
  r.allFuelPermanentlyRemoved.and r.allOtherContaminatedElementsPermanentlyRemoved

/-- Annex I(2)(b): includes dismantling and decommissioning while the site is still such
    an installation, subject to the stated research exception. -/
def ReactorFacts.annexI2b (r : ReactorFacts) : Finding :=
  r.powerStationOrOtherReactor.and
    (r.hasCeasedToBeReactor.neg.and r.researchException.neg)

/-- Annex I(3)(b)(v): planned dates and findings about the purpose, material and site.
    Use existing Gregorian dates. The end is compared with the tenth calendar anniversary
    using the upstream calendar convention for a starting date of 29 February. -/
structure StorageFacts where
  solelyStorageOfIrradiatedFuelOrRadioactiveWaste : Finding := .unknown
  distinctFromProductionSite : Finding := .unknown
  plannedStart : Option Date := none
  plannedEnd : Option Date := none
  deriving Repr

/-- Annex I(3)(b)(v): exactly ten calendar years does not exceed the threshold. Invalid
    dates or an end before the start leave the duration unresolved. -/
def StorageFacts.overTenYears (s : StorageFacts) : Finding :=
  match s.plannedStart, s.plannedEnd with
  | some start, some finish =>
    if start.Valid ∧ finish.Valid ∧ start ≤ finish then
      if start.addMonths 120 < finish then .yes else .no
    else .unknown
  | _, _ => .unknown

/-- Annex I(3)(b)(v): the storage category requires sole storage purpose, a separate site
    and a planned duration exceeding ten years. -/
def StorageFacts.annexI3bv (s : StorageFacts) : Finding :=
  s.solelyStorageOfIrradiatedFuelOrRadioactiveWaste.and
    (s.distinctFromProductionSite.and s.overTenYears)

/-- Annex I(3)(a) and (b)(i)-(v): findings about the design of the installation. -/
structure FuelCycleFacts where
  reprocessingIrradiatedFuel : Finding := .unknown
  productionOrEnrichmentOfFuel : Finding := .unknown
  processingIrradiatedFuelOrHighLevelWaste : Finding := .unknown
  finalDisposalOfIrradiatedFuel : Finding := .unknown
  solelyFinalDisposalOfRadioactiveWaste : Finding := .unknown
  storage : StorageFacts := {}
  deriving Repr

/-- Annex I(3)(a) and (b): the listed purposes are alternative routes to Annex I. -/
def FuelCycleFacts.annexI3 (f : FuelCycleFacts) : Finding :=
  f.reprocessingIrradiatedFuel.or
    (f.productionOrEnrichmentOfFuel.or
      (f.processingIrradiatedFuelOrHighLevelWaste.or
        (f.finalDisposalOfIrradiatedFuel.or
          (f.solelyFinalDisposalOfRadioactiveWaste.or f.storage.annexI3bv))))

/-- Annex I(24) and Annex II(13)(a): qualifications for a change to an existing project.
    The Annex I test concerns the change itself, including any applicable thresholds.
    The status of the underlying project and possible significant adverse effects are
    separate findings. -/
structure ChangeFacts where
  changeOrExtension : Finding := .unknown
  underlyingAnnexIProject : Finding := .unknown
  underlyingAnnexIIProject : Finding := .unknown
  changeItselfQualifiesUnderAnnexI24 : Finding := .unknown
  alreadyAuthorisedExecutedOrUnderExecution : Finding := .unknown
  mayHaveSignificantAdverseEffects : Finding := .unknown
  deriving Repr

/-- Annex I(24): a change or extension of an Annex I project must itself qualify.
    C-411/17, paras. 73-82 (pre-amendment regime), treats inseparably linked major works and
    the Doel measures together, with comparable environmental risks to initial commissioning.
    Its reasoning informs the unchanged Annex headings. The judgment does not interpret the amended
    exemption procedure. These qualifications are inputs, independent of any fixed extension length. -/
def ChangeFacts.annexI24 (c : ChangeFacts) : Finding :=
  c.changeOrExtension.and (c.underlyingAnnexIProject.and c.changeItselfQualifiesUnderAnnexI24)

/-- Annex II(13)(a): residual change or extension category. Pass the Annex I finding
    for the whole change, including any applicable heading in addition to point (24). -/
def ChangeFacts.annexII13a (c : ChangeFacts) (coveredByAnnexI : Finding) : Finding :=
  c.changeOrExtension.and
    ((c.underlyingAnnexIProject.or c.underlyingAnnexIIProject).and
      (c.alreadyAuthorisedExecutedOrUnderExecution.and
        (c.mayHaveSignificantAdverseEffects.and coveredByAnnexI.neg)))

/-- Annex II(13)(b): an Annex I project undertaken exclusively or mainly for developing
    and testing new methods or products and used for at most two years goes to Annex II.
    Annex I membership here is the classification before applying the pilot provision. -/
structure PilotFacts where
  exclusivelyOrMainlyDevelopingAndTestingNewMethodsOrProducts : Finding := .unknown
  useDoesNotExceedTwoYears : Finding := .unknown
  deriving Repr

/-- Annex II(13)(b): both the qualifying purpose and the duration are required. -/
def PilotFacts.qualifies (p : PilotFacts) : Finding :=
  p.exclusivelyOrMainlyDevelopingAndTestingNewMethodsOrProducts.and p.useDoesNotExceedTwoYears

/-- Annex I and Annex II, nuclear categories within the scope of this module.
    Direct headings describe the proposed works, not merely the installation hosting them. -/
structure NuclearFacts where
  reactor : ReactorFacts := {}
  fuelCycle : FuelCycleFacts := {}
  change : ChangeFacts := {}
  pilot : PilotFacts := {}
  deepDrillingForNuclearWasteStorage : Finding := .unknown
  industrialElectricitySteamOrHotWater : Finding := .unknown
  /-- A qualification under Annex II(3)(g) for radioactive waste processing and storage. -/
  radioactiveWasteFacilityUnderAnnexII3g : Finding := .unknown
  testBenchForNuclearReactors : Finding := .unknown

/-- Annex I(2)(b), (3) and (24): any positive finding establishes an Annex I heading. -/
def NuclearFacts.annexI (p : NuclearFacts) : Finding :=
  p.reactor.annexI2b.or (p.fuelCycle.annexI3.or p.change.annexI24)

/-- Art. 4(1)-(2): a classification under modelled headings, before screening and exemptions.
    No modelled heading found does not decide the applicability of the whole Directive. -/
inductive AnnexRoute where
  | annexI | annexII | noModelledHeading | unresolved
  deriving DecidableEq, Repr

/-- Annex II(2)(d), (3)(a), (3)(g), (11)(f) and (13): determine the nuclear route with Annex I
    precedence, subject to the pilot provision of Annex II(13)(b).
    The drilling input concerns actual storage drilling, excluding soil stability investigations.
    Where the project could also fall under an unmodelled Annex I heading, this result is
    limited to the headings checked here. -/
def NuclearFacts.annexRoute (p : NuclearFacts) : AnnexRoute :=
  match p.annexI with
  | .yes =>
    match p.pilot.qualifies with
    | .yes => .annexII
    | .no => .annexI
    | .unknown => .unresolved
  | .unknown => .unresolved
  | .no =>
    let annexII := p.deepDrillingForNuclearWasteStorage.or
      (p.industrialElectricitySteamOrHotWater.or
        (p.radioactiveWasteFacilityUnderAnnexII3g.or
          (p.testBenchForNuclearReactors.or (p.change.annexII13a .no))))
    match annexII with
    | .yes => .annexII
    | .no => .noModelledHeading
    | .unknown => .unresolved

/-- Annex I(2)(b), footnote: permanent removal of all fuel cannot alone end reactor status
    when contaminated elements remain on site. -/
theorem fuelRemovalAloneDoesNotEndReactorStatus (r : ReactorFacts)
    (h : r.allOtherContaminatedElementsPermanentlyRemoved = .no) :
    r.hasCeasedToBeReactor = .no := by
  cases hf : r.allFuelPermanentlyRemoved <;> simp [ReactorFacts.hasCeasedToBeReactor, hf, h, Finding.and]

/-- Annex I(3)(b)(v): even an arbitrarily long storage project at the production site
    cannot qualify under this storage heading. -/
theorem storageAtProductionSiteOutsideAnnexI3bv (s : StorageFacts)
    (h : s.distinctFromProductionSite = .no) : s.annexI3bv = .no := by
  cases hs : s.solelyStorageOfIrradiatedFuelOrRadioactiveWaste <;>
    simp [StorageFacts.annexI3bv, hs, h, Finding.and]

/-- Annex I(24) and Annex II(13)(a): a positive Annex I finding precludes the residual
    change category even when possible significant adverse effects have been established. -/
theorem annexIChangeExcludesResidualChange (c : ChangeFacts) :
    c.annexII13a .yes = .no := by
  cases hc : c.changeOrExtension <;>
    cases hi : (c.underlyingAnnexIProject.or c.underlyingAnnexIIProject) <;>
    cases hs : c.alreadyAuthorisedExecutedOrUnderExecution <;>
    cases he : c.mayHaveSignificantAdverseEffects <;>
    simp [ChangeFacts.annexII13a, hc, hi, hs, he, Finding.neg, Finding.and]


/-- Art. 1(3): the amended defence and civil emergency exclusion. -/
structure PurposeExclusion where
  caseSpecificDecision : Bool := false
  providedUnderNationalLaw : Bool := false
  soleDefenceOrCivilEmergencyResponse : Bool := false
  authorityFindsApplicationAdverseToThatPurpose : Bool := false
  deriving Repr

/-- Art. 1(3): both the sole-purpose test and an affirmative case-specific decision are
    required. Apply this to the project or the part specified in that decision. -/
def PurposeExclusion.applies (e : PurposeExclusion) : Bool :=
  e.caseSpecificDecision && e.providedUnderNationalLaw &&
    e.soleDefenceOrCivilEmergencyResponse && e.authorityFindsApplicationAdverseToThatPurpose

/-- Art. 2(4)(a)-(c): evidence for an exceptional exemption which covers the regular
    assessment or screening procedure. Narrower exemptions need provision-by-provision analysis. -/
structure ExceptionalExemption where
  caseSpecificDecision : Bool := false
  coversOrdinaryAssessment : Bool := false
  coversScreeningDetermination : Bool := false
  exceptionalCase : Bool := false
  applicationWouldAdverselyAffectProjectPurpose : Bool := false
  directiveObjectivesMet : Bool := false
  alternativeAssessmentConsidered : Bool := false
  publicInformedOfDecisionReasonsAndAnyAlternativeAssessment : Bool := false
  commissionInformedOfReasonsAndApplicableInformationBeforeConsent : Bool := false
  deriving Repr

/-- Art. 2(4): conditions and national safeguards for lifting the ordinary assessment route.
    Coverage of the relevant procedure is checked separately. Commission forwarding and annual
    reporting duties are separate. Article 7 is preserved. -/
def ExceptionalExemption.applies (e : ExceptionalExemption) : Bool :=
  e.caseSpecificDecision && e.exceptionalCase &&
    e.applicationWouldAdverselyAffectProjectPurpose && e.directiveObjectivesMet &&
    e.alternativeAssessmentConsidered && e.publicInformedOfDecisionReasonsAndAnyAlternativeAssessment &&
    e.commissionInformedOfReasonsAndApplicableInformationBeforeConsent

/-- Art. 2(5): evidence for a Member State decision to waive ordinary public consultation. -/
structure LegislativeWaiver where
  projectAdoptedBySpecificNationalLegislativeAct : Bool := false
  stateDecidedToWaivePublicConsultation : Bool := false
  directiveObjectivesMet : Bool := false
  deriving Repr

/-- Art. 2(5): public consultation can be waived within the scope of the decision.
    The model treats a waiver of the full ordinary domestic public consultation.
    Reporting on applications to the Commission every two years is a separate duty. -/
def LegislativeWaiver.applies (w : LegislativeWaiver) : Bool :=
  w.projectAdoptedBySpecificNationalLegislativeAct && w.stateDecidedToWaivePublicConsultation &&
    w.directiveObjectivesMet

/-- Art. 4(2)-(5): routes under the applicable national screening rules.
    Direct positive and negative outcomes are reserved for lawful thresholds or criteria
    under Art. 4(3). A determination is a separate step, including where both methods are used. -/
inductive ScreeningRoute where
  | assessmentByCriteria | excludedByCriteria | determination | undetermined
  deriving DecidableEq, Repr

/-- Art. 4(5): the authority's outcome or an outstanding determination. -/
inductive Determination where
  | assessmentRequired | assessmentNotRequired | pending
  deriving DecidableEq, Repr

/-- Arts. 1, 2 and 4: outcome for the amended domestic assessment route.
    A negative screening outcome differs from the absence of a modelled heading. -/
inductive AssessmentRoute where
  | assessmentRequired | screeningRequired | screenedOut | exemptUnderArt2_4
  | excludedUnderArt1_3 | notAProject | noModelledHeading | unresolved
  deriving DecidableEq, Repr

/-- Arts. 1(2)(a), 1(3), 2(4) and 4: combine project qualification, nuclear classification,
    established exemptions and the authority's screening outcome.
    Use Art. 2(4) only when an ordinary assessment or screening requirement is established
    and the exemption decision covers the relevant provisions.
    An incomplete exemption record leaves the ordinary route in place in this checker. -/
def assessmentRoute (project : ProjectFacts) (category : AnnexRoute)
    (purpose : PurposeExclusion) (exemption : ExceptionalExemption)
    (screen : ScreeningRoute) (result : Determination) : AssessmentRoute :=
  match project.isProject with
  | .no => .notAProject
  | .unknown => .unresolved
  | .yes =>
    if purpose.applies then .excludedUnderArt1_3 else
      let ordinary : AssessmentRoute :=
        match category with
        | .annexI => .assessmentRequired
        | .noModelledHeading => .noModelledHeading
        | .unresolved => .unresolved
        | .annexII =>
          match screen with
          | .assessmentByCriteria => .assessmentRequired
          | .excludedByCriteria => .screenedOut
          | .undetermined => .unresolved
          | .determination =>
            match result with
            | .assessmentRequired => .assessmentRequired
            | .assessmentNotRequired => .screenedOut
            | .pending => .screeningRequired
      match ordinary with
      | .assessmentRequired =>
        if exemption.applies && exemption.coversOrdinaryAssessment then .exemptUnderArt2_4 else ordinary
      | .screeningRequired =>
        if exemption.applies && exemption.coversScreeningDetermination then .exemptUnderArt2_4 else ordinary
      | _ => ordinary

/-- Art. 4(1): no negative Annex II screening outcome can displace an Annex I duty. -/
theorem annexIAssessmentIndependentOfScreening (p : ProjectFacts) (purpose : PurposeExclusion)
    (e : ExceptionalExemption) (screen : ScreeningRoute) (result : Determination)
    (hp : p.isProject = .yes) (hd : purpose.applies = false) (he : e.applies = false) :
    assessmentRoute p .annexI purpose e screen result = .assessmentRequired := by
  simp [assessmentRoute, hp, hd, he]

/-- Art. 2(4)(c), Art. 4(1): a Member State which did not inform the Commission as required
    cannot establish an exemption from the Annex I assessment route in this model. -/
theorem noCommissionNoticeLeavesAnnexIAssessment (p : ProjectFacts) (purpose : PurposeExclusion)
    (e : ExceptionalExemption) (screen : ScreeningRoute) (result : Determination)
    (hp : p.isProject = .yes) (hd : purpose.applies = false)
    (hn : e.commissionInformedOfReasonsAndApplicableInformationBeforeConsent = false) :
    assessmentRoute p .annexI purpose e screen result = .assessmentRequired := by
  apply annexIAssessmentIndependentOfScreening p purpose e screen result hp hd
  simp [ExceptionalExemption.applies, hn]

/-- Annex III(1)-(3): criteria relevant to both case-by-case screening and setting
    national thresholds. Location includes the full list of sensitive area types. -/
inductive ScreeningCriterion where
  | sizeAndDesign | projectCumulation | resourceUse | waste | pollutionAndNuisances
  | accidentsDisastersAndClimate | humanHealth | landUse | resourcesAndRegeneration
  | wetlandsRiparianRiverMouths | coastAndMarine | mountainsAndForests | reservesAndParks
  | protectedAreasAndNatura2000 | unmetEnvironmentalStandards | populationDensity
  | historicCulturalArchaeologicalSites | magnitudeAndExtent | nature | transboundary
  | intensityAndComplexity | probability | onsetDurationFrequencyReversibility
  | impactCumulation | potentialReduction
  deriving DecidableEq, Repr

private def allPresent [DecidableEq α] (required supplied : List α) : Bool :=
  required.all (fun item => supplied.contains item)

/-- Art. 4(3), Annex III: checks that each criterion established as relevant was
    considered. Relevance is supplied, independently of the submitted record. -/
def annexIIICriteriaConsidered (relevant considered : List ScreeningCriterion) : Bool :=
  allPresent relevant considered

/-- Annex IIA(1)-(3): developer's information categories for a determination. -/
inductive ScreeningItem where
  | wholeProjectPhysicalCharacteristics | relevantDemolition | locationAndSensitivity
  | environmentalAspects | residuesEmissionsAndWaste | naturalResourceEffects
  deriving DecidableEq, Repr

/-- Art. 4(4), Annex IIA: completeness at heading level for the information available
    and relevant. Avoidance and prevention measures are optional developer inputs. -/
def screeningInformationCovered (supplied : List ScreeningItem)
    (demolitionRelevant emissionsInformationAvailable resourceInformationAvailable
      otherUnionAssessmentsTakenIntoAccountWhenRelevant : Bool)
    (relevantCriteria consideredCriteria : List ScreeningCriterion) : Bool :=
  allPresent ([.wholeProjectPhysicalCharacteristics, .locationAndSensitivity, .environmentalAspects] ++
    (if demolitionRelevant then [.relevantDemolition] else []) ++
    (if emissionsInformationAvailable then [.residuesEmissionsAndWaste] else []) ++
    (if resourceInformationAvailable then [.naturalResourceEffects] else [])) supplied &&
    otherUnionAssessmentsTakenIntoAccountWhenRelevant &&
    annexIIICriteriaConsidered relevantCriteria consideredCriteria

/-- Art. 4(6): conditions for extending the determination deadline. Calendar accounting
    and whether a decision was taken as soon as possible are supplied separately. -/
structure ScreeningExtension where
  exceptionalCircumstances : Bool := false
  writtenReasonsGivenToDeveloper : Bool := false
  expectedDateGivenToDeveloper : Bool := false
  deriving Repr

/-- Art. 4(6): the ordinary limit is 90 days from submission of all required information.
    An extension requires exceptional circumstances and written notice of reasons and date. -/
def screeningWithinTime (elapsedDays : Nat) (asSoonAsPossible : Bool)
    (extension : ScreeningExtension) : Bool :=
  asSoonAsPossible &&
    (decide (elapsedDays ≤ 90) ||
      (extension.exceptionalCircumstances && extension.writtenReasonsGivenToDeveloper &&
        extension.expectedDateGivenToDeveloper))

/-- Art. 4(5): a screening determination must be public and reasoned whichever way it
    goes. A negative decision must record the developer's proposed avoidance or prevention
    features and measures, when proposed. -/
def screeningDecisionDocumented (outcome : Determination)
    (publicDecision reasonsReferToRelevantAnnexIII usedDeveloperInformationAndRelevantUnionResults
      avoidanceOrPreventionProposed proposalsRecorded : Bool) : Bool :=
  publicDecision && reasonsReferToRelevantAnnexIII && usedDeveloperInformationAndRelevantUnionResults &&
    (match outcome with
    | .pending => false
    | .assessmentRequired => true
    | .assessmentNotRequired => !avoidanceOrPreventionProposed || proposalsRecorded)

/-- Art. 4(6): above 90 days, giving an expected date without written reasons
    fails the extended-deadline requirements. -/
theorem lateScreeningWithoutWrittenReasons (days : Nat) (prompt : Bool)
    (e : ScreeningExtension) (hd : 90 < days) (hr : e.writtenReasonsGivenToDeveloper = false) :
    screeningWithinTime days prompt e = false := by
  simp [screeningWithinTime, Nat.not_le_of_lt hd, hr]


/-- Art. 2(3): the coordination duty for concurrent Habitats or Birds assessments
    applies where coordination or a joint procedure is appropriate. -/
def coordinatedOrJointProcedureRequired
    (eiaRequired habitatsOrBirdsAssessmentAlsoRequired appropriate : Bool) : Bool :=
  eiaRequired && habitatsOrBirdsAssessmentAlsoRequired && appropriate

/-- Art. 3(1)-(2): environmental factors and project vulnerability to relevant risks. -/
inductive EnvironmentalFactor where
  | populationAndHumanHealth | biodiversity | landSoilWaterAirAndClimate
  | materialAssetsCulturalHeritageAndLandscape | interactions
  deriving DecidableEq, Repr

/-- Art. 3: check coverage of direct and indirect significant effects for the listed
    factors, including expected effects from vulnerability when relevant. -/
def impactAssessmentCovered (direct indirect : List EnvironmentalFactor)
    (relevantMajorAccidentOrDisasterRisks vulnerabilityEffectsAssessed : Bool) : Bool :=
  let factors := [.populationAndHumanHealth, .biodiversity, .landSoilWaterAirAndClimate,
    .materialAssetsCulturalHeritageAndLandscape, .interactions]
  allPresent factors direct && allPresent factors indirect &&
    (!relevantMajorAccidentOrDisasterRisks || vulnerabilityEffectsAssessed)

/-- Art. 5(1)(a)-(f), Annex IV: heading-level categories for an assessment report.
    The minimum headings and the relevance of additional detail are checked separately. -/
inductive ReportItem where
  | projectDescription | likelySignificantEffects | mitigationAndPossibleOffset
  | reasonableAlternativesAndReasons | nonTechnicalSummary
  | constructionAndOperationalCharacteristics | residuesEmissionsAndWaste
  | comparisonOfAlternatives | baselineAndNoProjectEvolution | affectedFactors
  | effectsBySourceAndType | forecastingMethodsAndUncertainty
  | measuresByPhaseAndMonitoring | accidentDisasterVulnerabilityAndResponse | references
  deriving DecidableEq, Repr

/-- Art. 5(1), Annex IV: the mandatory headings plus Annex IV detail relevant to the
    project. The caller establishes the relevant Annex IV items and the quality of the data. -/
def reportHeadingsCovered (annexIVRelevant supplied : List ReportItem) : Bool :=
  allPresent ([.projectDescription, .likelySignificantEffects, .mitigationAndPossibleOffset,
    .reasonableAlternativesAndReasons, .nonTechnicalSummary] ++ annexIVRelevant) supplied

/-- Art. 5(1)-(4): procedural and quality safeguards for the assessment report.
    An opinion can be issued even when it was not required by the inputs below. -/
structure ReportProcedure where
  developerRequestsScopingOpinion : Bool := false
  stateRequiresScopingOpinion : Bool := false
  scopingOpinionIssued : Bool := false
  authoritiesConsultedBeforeOpinion : Bool := false
  reportBasedOnOpinion : Bool := false
  includesReasonablyRequiredInformation : Bool := false
  relevantPriorAssessmentsUsed : Bool := false
  preparedByCompetentExperts : Bool := false
  authorityHasAccessToSufficientExpertise : Bool := false
  supplementaryInformationSoughtWhenNecessary : Bool := false
  relevantAuthorityInformationMadeAvailableWhenNecessary : Bool := false
  deriving Repr

/-- Art. 5(1)-(4), Art. 6(1): an opinion is required on request or under the applicable
    national rule. An issued opinion requires prior consultation and use in the report. -/
def ReportProcedure.safeguardsMet (r : ReportProcedure) : Bool :=
  (!(r.developerRequestsScopingOpinion || r.stateRequiresScopingOpinion) || r.scopingOpinionIssued) &&
    (!r.scopingOpinionIssued || (r.authoritiesConsultedBeforeOpinion && r.reportBasedOnOpinion)) &&
    r.includesReasonablyRequiredInformation && r.relevantPriorAssessmentsUsed &&
    r.preparedByCompetentExperts && r.authorityHasAccessToSufficientExpertise &&
    r.supplementaryInformationSoughtWhenNecessary &&
    r.relevantAuthorityInformationMadeAvailableWhenNecessary

/-- Art. 6(1)-(7): record of the domestic consultation process. The content of notices and
    accessibility requirements is represented by evidence about the corresponding duties. -/
structure DomesticConsultation where
  authoritiesGivenOpportunity : Bool := false
  article5InformationForwardedToAuthorities : Bool := false
  publicInformedEarlyElectronicallyAndByAppropriateOtherMeans : Bool := false
  publicNoticeIncludesArt6_2Information : Bool := false
  informationMadeAvailableWithElectronicAccess : Bool := false
  publicParticipationEffectiveBeforeDecisionWithOptionsOpen : Bool := false
  reasonableTimeForAuthorities : Bool := false
  reasonableTimeForPublic : Bool := false
  reportConsultationDays : Nat := 0
  deriving Repr

/-- Art. 6(1)-(7), Art. 2(5): a valid legislative waiver of ordinary public consultation
    leaves consultation of the designated authorities in place. Article 7 is checked separately. -/
def DomesticConsultation.safeguardsMet (c : DomesticConsultation) (w : LegislativeWaiver) : Bool :=
  c.authoritiesGivenOpportunity && c.article5InformationForwardedToAuthorities &&
    c.reasonableTimeForAuthorities &&
    (w.applies ||
      (c.publicInformedEarlyElectronicallyAndByAppropriateOtherMeans &&
        c.publicNoticeIncludesArt6_2Information && c.informationMadeAvailableWithElectronicAccess &&
        c.publicParticipationEffectiveBeforeDecisionWithOptionsOpen &&
        c.reasonableTimeForPublic && decide (30 ≤ c.reportConsultationDays)))

/-- Art. 7(1): trigger findings for one other Member State.
    A request under the second limb must come from a Member State likely to be significantly affected. -/
structure TransboundaryFacts where
  originStateAwareOfLikelySignificantEffects : Finding := .unknown
  requestByStateLikelyToBeSignificantlyAffected : Finding := .unknown
  deriving Repr

/-- Art. 7(1), Art. 2(4)-(5): once in the scope of Art. 7, either limb triggers notification.
    An Art. 2(4) exemption or Art. 2(5) waiver does not alter this trigger. -/
def TransboundaryFacts.notificationRequired (f : TransboundaryFacts) : Finding :=
  f.originStateAwareOfLikelySignificantEffects.or f.requestByStateLikelyToBeSignificantlyAffected

/-- Art. 7(1)-(5): records for one affected Member State, including its response.
    The authority must establish the trigger and the relevant procedural facts. -/
structure TransboundaryConsultation where
  descriptionAndAvailableImpactSent : Bool := false
  natureOfPotentialDecisionSent : Bool := false
  sentAsSoonAsPossibleAndNoLaterThanDomesticNoticeIfAny : Bool := false
  reasonableTimeToIndicateParticipation : Bool := false
  participation : Finding := .unknown
  article6InformationSentWhenParticipationChosen : Bool := false
  informationAvailableInAffectedState : Bool := false
  affectedAuthoritiesAndPublicCanCommentBeforeConsent : Bool := false
  consultedOnEffectsAndMitigationWithAgreedReasonablePeriod : Bool := false
  arrangementsEnableEffectiveParticipation : Bool := false
  deriving Repr

/-- Art. 7(1)-(5): initial notification and, for an affected State taking part, the
    additional disclosure and consultation duties. An unresolved trigger or response cannot
    certify completion. Rules on adequacy of the time periods remain fact inputs. -/
def TransboundaryConsultation.safeguardsMet
    (f : TransboundaryFacts) (c : TransboundaryConsultation) : Bool :=
  match f.notificationRequired with
  | .unknown => false
  | .no => true
  | .yes =>
    c.descriptionAndAvailableImpactSent && c.natureOfPotentialDecisionSent &&
      c.sentAsSoonAsPossibleAndNoLaterThanDomesticNoticeIfAny &&
      c.reasonableTimeToIndicateParticipation &&
      (match c.participation with
      | .no => true
      | .unknown => false
      | .yes =>
        c.article6InformationSentWhenParticipationChosen && c.informationAvailableInAffectedState &&
          c.affectedAuthoritiesAndPublicCanCommentBeforeConsent &&
          c.consultedOnEffectsAndMitigationWithAgreedReasonablePeriod &&
          c.arrangementsEnableEffectiveParticipation)

/-- Art. 7, Art. 2(4)-(5): evaluate the Art. 7 track for every potentially affected State,
    including on a route exempted under Art. 2(4). The caller must establish that all
    potentially affected Member States and qualifying requests are represented. -/
def transboundarySafeguardsMet (otherStates : List
    (TransboundaryFacts × TransboundaryConsultation)) : Bool :=
  otherStates.all (fun state => state.2.safeguardsMet state.1)

/-- Arts. 2(4) and 7: the exceptional route still requires completion of any applicable
    transboundary steps. It does not determine compliance with the remaining provisions. -/
def exceptionalRouteSafeguardsMet (route : AssessmentRoute) (otherStates : List
    (TransboundaryFacts × TransboundaryConsultation)) : Bool :=
  route == .exemptUnderArt2_4 && transboundarySafeguardsMet otherStates

/-- Arts. 2(5), 6 and 7: domestic consultation and the cross-border procedure are cumulative
    for an assessed project. -/
def consultationSafeguardsMet (domestic : DomesticConsultation) (waiver : LegislativeWaiver)
    (otherStates : List (TransboundaryFacts × TransboundaryConsultation)) : Bool :=
  domestic.safeguardsMet waiver && transboundarySafeguardsMet otherStates

/-- Arts. 2(5) and 7(1): a domestic waiver cannot cure the failure to send the project
    description when notification is required. -/
theorem domesticWaiverCannotReplaceTransboundaryNotice
    (d : DomesticConsultation) (w : LegislativeWaiver)
    (f : TransboundaryFacts) (c : TransboundaryConsultation) (rest : List
      (TransboundaryFacts × TransboundaryConsultation))
    (ht : f.notificationRequired = .yes) (hn : c.descriptionAndAvailableImpactSent = false) :
    consultationSafeguardsMet d w ((f, c) :: rest) = false := by
  simp [consultationSafeguardsMet, transboundarySafeguardsMet,
    TransboundaryConsultation.safeguardsMet, ht, hn]

/-- Art. 1(2)(g)(iii)-(iv), Arts. 2(1), 8 and 8a:
    evidence of examination and of the authority's prior reasoned conclusion.
    Event order is established independently of calendar-day granularity. -/
structure AuthorityExamination where
  informationAndConsultationResultsDulyTakenIntoAccount : Bool := false
  reasonedConclusionOnSignificantEffectsReached : Bool := false
  examinationAndConclusionPrecedeGrantOfConsent : Bool := false
  deriving Repr

/-- Art. 8a(1)-(6): decision information and subsequent implementation safeguards.
    Under Art. 8a(3) the decision containing the prescribed information may be issued in
    another procedure with mechanisms to ensure currency at the time of development consent. -/
structure ConsentGrant where
  incorporatesReasonedConclusion : Bool := false
  statesConditionsAndProjectFeaturesAndMeasures : Bool := false
  describesMonitoringMeasuresWhereAppropriate : Bool := false
  authoritySatisfiedConclusionStillCurrent : Bool := false
  alternativeProcedureUsed : Bool := false
  alternativeProcedureHasCurrencyMechanism : Bool := false
  deriving Repr

/-- Arts. 2(1), 8 and 8a(1), (3), (5)-(6): information and prior-assessment safeguards
    for granting development consent after the ordinary EIA process. -/
def grantSafeguardsMet (e : AuthorityExamination) (g : ConsentGrant)
    (decisionWithinReasonableTime : Bool) : Bool :=
  e.informationAndConsultationResultsDulyTakenIntoAccount &&
    e.reasonedConclusionOnSignificantEffectsReached &&
    e.examinationAndConclusionPrecedeGrantOfConsent &&
    g.incorporatesReasonedConclusion && g.statesConditionsAndProjectFeaturesAndMeasures &&
    g.describesMonitoringMeasuresWhereAppropriate && g.authoritySatisfiedConclusionStillCurrent &&
    (!g.alternativeProcedureUsed || g.alternativeProcedureHasCurrencyMechanism) &&
    decisionWithinReasonableTime

/-- Arts. 8 and 8a(2)-(3), (5): the refusal must state its main reasons, including when
    made under an alternative procedure. Art. 8a(3) also calls for a mechanism to give
    effect to paragraph 6 in that alternative procedure. -/
def refusalSafeguardsMet (consultationsAndInformationTakenIntoAccount mainRefusalReasonsStated
    decisionWithinReasonableTime alternativeProcedureUsed
    alternativeProcedureHasCurrencyMechanism : Bool) : Bool :=
  consultationsAndInformationTakenIntoAccount && mainRefusalReasonsStated &&
    decisionWithinReasonableTime &&
    (!alternativeProcedureUsed || alternativeProcedureHasCurrencyMechanism)

/-- Art. 8a(4): applicable mitigation and project features must be implemented.
    Existing arrangements can be reused where appropriate and proportionate. -/
inductive MonitoringRoute where
  | newArrangements | reuseExisting | absent
  deriving DecidableEq, Repr

/-- Art. 8a(4): checks implementation and whether arrangements proportionately monitor
    significant adverse effects where monitoring is called for. -/
def implementationSafeguardsMet (featuresAndMeasuresImplemented monitoringRequired
    parametersAndDurationProportionate reuseAppropriate : Bool) (route : MonitoringRoute) : Bool :=
  featuresAndMeasuresImplemented &&
    (!monitoringRequired ||
      (parametersAndDurationProportionate &&
        (match route with
        | .newArrangements => true
        | .reuseExisting => reuseAppropriate
        | .absent => false)))

/-- Art. 9(1)-(2): public and authority notification following either decision, and
    onward disclosure to consulted Member States and their concerned publics. -/
def decisionDisclosureMet (publicAndAuthoritiesPromptlyInformed contentAndConditionsAvailable
    reasonsAndConsultationSummaryAvailable consultedOtherState
    informationForwardedAndMadeAvailableThere : Bool) : Bool :=
  publicAndAuthoritiesPromptlyInformed && contentAndConditionsAvailable &&
    reasonsAndConsultationSummaryAvailable &&
    (!consultedOtherState || informationForwardedAndMadeAvailableThere)

/-- Art. 8a(6): an earlier conclusion cannot support the grant when the competent
    authority is not satisfied that it remains current. -/
theorem staleConclusionBlocksGrant (e : AuthorityExamination) (g : ConsentGrant) (prompt : Bool)
    (h : g.authoritySatisfiedConclusionStillCurrent = false) :
    grantSafeguardsMet e g prompt = false := by
  simp [grantSafeguardsMet, h]

/-- Art. 11(1), (3): national standing routes. -/
inductive StandingTest where
  | sufficientInterest | maintainingImpairmentOfRight
  deriving DecidableEq, Repr

/-- Arts. 1(2)(e), 11(1), (3): standing facts for a challenge to a decision, act
    or omission subject to the Directive's public participation provisions. -/
structure ReviewClaim where
  challengeSubjectToPublicParticipationProvisions : Bool := false
  otherwiseMemberOfPublicConcerned : Bool := false
  qualifyingEnvironmentalNGO : Bool := false
  sufficientInterestEstablished : Bool := false
  maintainsImpairmentOfRight : Bool := false
  deriving Repr

/-- Art. 11(1), (3): qualifying NGOs are deemed to have sufficient interest and rights
    capable of impairment. The latter rule concerns the rights limb of standing. -/
def ReviewClaim.hasStanding (c : ReviewClaim) (test : StandingTest) : Bool :=
  c.challengeSubjectToPublicParticipationProvisions &&
    (c.otherwiseMemberOfPublicConcerned || c.qualifyingEnvironmentalNGO) &&
    (match test with
    | .sufficientInterest => c.sufficientInterestEstablished || c.qualifyingEnvironmentalNGO
    | .maintainingImpairmentOfRight => c.maintainsImpairmentOfRight)

/-- Art. 11(1), (3): on a sufficient-interest test, a qualifying NGO need not
    separately establish an interest in an act subject to public participation provisions. -/
theorem qualifyingNGOHasSufficientInterest (c : ReviewClaim)
    (h : c.qualifyingEnvironmentalNGO = true)
    (ha : c.challengeSubjectToPublicParticipationProvisions = true) :
    c.hasStanding .sufficientInterest = true := by
  simp [ReviewClaim.hasStanding, h, ha]

/-- Arts. 1(2)(e) and 11(3): whether a claimant has rights capable of impairment
    for standing purposes. An NGO is deemed to hold such rights, distinct from maintaining
    that a challenged act impaired a right. -/
def ReviewClaim.hasRightsCapableOfImpairment (c : ReviewClaim) (otherwiseHasRights : Bool) : Bool :=
  c.qualifyingEnvironmentalNGO || otherwiseHasRights

/-- Art. 11(1)-(5): basic characteristics of review for eligible claimants. The review
    stage and any required prior administrative exhaustion are national-law inputs. -/
structure ReviewProcedure where
  independentImpartialBodyEstablishedByLaw : Bool := false
  substantiveAndProceduralLegalityReviewable : Bool := false
  fairEquitableTimelyAndNotProhibitivelyExpensive : Bool := false
  practicalAccessInformationPublic : Bool := false
  nationalStageReached : Bool := false
  exhaustionRequiredByNationalLaw : Bool := false
  priorAdministrativeReviewExhausted : Bool := false
  deriving Repr

/-- Art. 11(1)-(5): review safeguards, separated from whether national procedural
    preconditions for a specific claim have been met. -/
def ReviewProcedure.safeguardsMet (r : ReviewProcedure) : Bool :=
  r.independentImpartialBodyEstablishedByLaw && r.substantiveAndProceduralLegalityReviewable &&
    r.fairEquitableTimelyAndNotProhibitivelyExpensive && r.practicalAccessInformationPublic

/-- Art. 11(1)-(4): national stage and exhaustion requirements are additional to standing. -/
def reviewClaimReady (c : ReviewClaim) (test : StandingTest) (r : ReviewProcedure) : Bool :=
  c.hasStanding test && r.nationalStageReached &&
    (!r.exhaustionRequiredByNationalLaw || r.priorAdministrativeReviewExhausted)

/-- Directive 2014/52/EU, Art. 3: procedural dates distinguish absence from missing evidence. -/
inductive ProceduralEvent where
  | unknown | didNotOccur | occurredOn (date : Date)
  deriving Repr

/-- Directive 2014/52/EU, Art. 3(1)-(2): the trigger is strictly before 16 May 2017. -/
def ProceduralEvent.beforeCutoff : ProceduralEvent → Finding
  | .unknown => .unknown
  | .didNotOccur => .no
  | .occurredOn date =>
    if date.Valid then
      if date < (⟨2017, 5, 16⟩ : Date) then .yes else .no
    else .unknown

/-- Directive 2014/52/EU, Art. 3(1)-(2): version of the specified obligations. -/
inductive ProcedureVersion where
  | original | amended | unresolved
  deriving DecidableEq, Repr

private def versionFromPriorEvent : Finding → ProcedureVersion
  | .yes => .original
  | .no => .amended
  | .unknown => .unresolved

/-- Directive 2014/52/EU, Art. 3(1): applicable version of Art. 4 depends on when the
    determination referred to in Art. 4(2) was initiated. -/
def screeningVersion (determinationInitiated : ProceduralEvent) : ProcedureVersion :=
  versionFromPriorEvent determinationInitiated.beforeCutoff

/-- Directive 2014/52/EU, Art. 3(2): applicable version of Arts. 3 and 5-11 depends on
    initiation of the Art. 5(2) opinion procedure or delivery of the Art. 5(1) information. -/
def assessmentVersion (scopingInitiated informationProvided : ProceduralEvent) : ProcedureVersion :=
  versionFromPriorEvent (scopingInitiated.beforeCutoff.or informationProvided.beforeCutoff)

/-- Directive 2014/52/EU, Art. 3: starting screening early does not, by itself, preserve
    the old substantive assessment and consultation procedure. -/
theorem originalScreeningCanLeadToAmendedAssessment (event : ProceduralEvent)
    (h : event.beforeCutoff = .yes) :
    screeningVersion event = .original ∧
      assessmentVersion .didNotOccur .didNotOccur = .amended := by
  constructor
  · simp [screeningVersion, h, versionFromPriorEvent]
  · decide

end EuLaw.Environment.EIA
