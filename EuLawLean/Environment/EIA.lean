import EuLawLean.Time.Calendar

/-!
# Directive 2011/92/EU: environmental impact assessment

Source: <https://eur-lex.europa.eu/eli/dir/2011/92/oj>, consolidated text
02011L0092-20140515 (<https://eur-lex.europa.eu/eli/dir/2011/92/2014-05-15/eng>).
The version selectors implement Directive 2014/52/EU, Art. 3
(<https://eur-lex.europa.eu/eli/dir/2014/52/oj>). The original procedure sections use the
2011 text as published (CELEX 32011L0092, Arts. 1 to 11 and Annexes III and IV).
The proposal COM(2025) 984, procedure 2025/0391(COD), is pending and outside this model.

Scope: Annex I and II headings, including changes and pilot projects. The general classifier
uses independently established qualitative qualifications and checks Annex I quantitative thresholds.
Full national transposition and substantive environmental findings are outside the coverage.
Original consultation and decision duties, amended Arts. 2(2)-(3) and 6, and Art. 11 are represented at
the level of the procedural obligations stated below. Scientific evidence, reasonable time, significance,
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

/-- Art. 1(1)-(2)(a): potentially significant environmental effects bring
    qualifying public and private projects within the general scope. This
    finding precedes the assessment of the obligations under Arts. 2 and 4. -/
def ProjectFacts.withinGeneralScope (project : ProjectFacts)
    (likelySignificantEffects : Finding) : Finding :=
  project.isProject.and likelySignificantEffects

/-- Art. 1(2)(b): the developer's two statutory capacities. -/
inductive DeveloperCapacity where
  | applicantForPrivateProject | publicAuthorityInitiatingProject
  deriving DecidableEq, Repr

/-- Art. 1(2)(c), (f), C-411/17, paras. 84-87: development consent is
    the decision entitling the developer to proceed. Competence is founded on
    Member State designation for the Directive's responsibilities, which may
    be distributed across several authorities. Entitlement is established
    under applicable national law. -/
def isDevelopmentConsent (issuedByDesignatedAuthorities entitlesDeveloperToProceed : Bool) : Bool :=
  issuedByDesignatedAuthorities && entitlesDeveloperToProceed

/-- Art. 1(2)(d): persons and the groups recognised under national law or practice. -/
inductive PublicParticipant where
  | naturalPerson | legalPerson
  | associationOrganisationOrGroup (recognisedUnderNationalLawOrPractice : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(2)(d): natural and legal persons are included in the public. -/
def PublicParticipant.isPublic : PublicParticipant → Bool
  | .naturalPerson | .legalPerson => true
  | .associationOrganisationOrGroup recognised => recognised

/-- Art. 1(2)(e): facts about the participant's relationship to environmental
    decision-making. NGO eligibility depends on promoting environmental
    protection and meeting the applicable national-law requirements. -/
structure PublicConcernFacts where
  affected : Bool := false
  likelyAffected : Bool := false
  interestEstablished : Bool := false
  environmentalNGO : Bool := false
  meetsNationalNGORequirements : Bool := false

/-- Art. 1(2)(e): a qualifying environmental NGO is deemed to have an
    interest. The other grounds for being part of the public concerned remain
    independently available. -/
def PublicConcernFacts.isPublicConcerned (facts : PublicConcernFacts)
    (participant : PublicParticipant) : Bool :=
  participant.isPublic &&
    (facts.affected || facts.likelyAffected || facts.interestEstablished ||
      (facts.environmentalNGO && facts.meetsNationalNGORequirements))

/-- Art. 1(2)(e): qualifying NGOs in the public can rely on deemed interest. -/
theorem qualifyingPublicNGOIsConcerned (facts : PublicConcernFacts)
    (participant : PublicParticipant) (hp : participant.isPublic = true)
    (hn : facts.environmentalNGO = true) (hr : facts.meetsNationalNGORequirements = true) :
    facts.isPublicConcerned participant = true := by
  simp [PublicConcernFacts.isPublicConcerned, hp, hn, hr]

/-- Arts. 1(2)(c) and 2(1), C-411/17, paras. 82-94: the stage at which a
    given effect must be assessed in a two-stage consent process. -/
inductive EffectsAssessmentStage where
  | principalDecision | implementingDecision | unresolved
  deriving DecidableEq, Repr

/-- Art. 2(1), C-411/17, paras. 85-86, and C-201/02, para. 52: the later
    decision is an implementing decision confined to the parameters of the
    principal decision. Use the implementing stage for an effect only when it
    cannot be identified at the principal stage and can be identified later.
    Unresolved identifiability at the principal stage cannot justify deferral. -/
def effectsAssessmentStage (identifiableAtPrincipal identifiableAtImplementing : Finding) :
    EffectsAssessmentStage :=
  match identifiableAtPrincipal, identifiableAtImplementing with
  | .yes, _ => .principalDecision
  | .no, .yes => .implementingDecision
  | _, _ => .unresolved

/-- Art. 2(1), C-411/17, paras. 85-94: check that an effect was assessed before
    the decision at the required stage. The input records actual completion
    before the decision, rather than completion on the same calendar day. -/
def stagedAssessmentTimingMet (identifiableAtPrincipal identifiableAtImplementing : Finding)
    (assessedBeforePrincipal assessedBeforeImplementing : Bool) : Finding :=
  match effectsAssessmentStage identifiableAtPrincipal identifiableAtImplementing with
  | .principalDecision => if assessedBeforePrincipal then .yes else .no
  | .implementingDecision => if assessedBeforeImplementing then .yes else .no
  | .unresolved => .unknown

/-- Arts. 1(2)(a), 2(1) and 4(1), C-411/17, paras. 90-94: evidence for work
    linked to a project requiring assessment. The nature of that work and its
    potential effects are separate findings at the principal-decision stage. -/
structure LinkedWorkAssessment where
  inextricablyLinkedToProject : Finding := .unknown
  natureIdentifiableAtPrincipalStage : Finding := .unknown
  effectsIdentifiableAtPrincipalStage : Finding := .unknown
  assessedWithProjectBeforePrincipalDecision : Bool := false

/-- Arts. 1(2)(a), 2(1) and 4(1), C-411/17, paras. 90-94: include identifiable
    linked work at the principal stage. A negative finding on applicability
    discharges only this particular inclusion check at this stage. -/
def LinkedWorkAssessment.principalInclusionMet (record : LinkedWorkAssessment) : Finding :=
  match record.inextricablyLinkedToProject.and
    (record.natureIdentifiableAtPrincipalStage.and record.effectsIdentifiableAtPrincipalStage) with
  | .no => .yes
  | .unknown => .unknown
  | .yes => if record.assessedWithProjectBeforePrincipalDecision then .yes else .no

/-- Art. 2(1), C-411/17, paras. 85-89: completing an assessment only before the
    implementing decision is too late for an effect identifiable earlier. -/
theorem priorIdentifiableEffectCannotBeDeferred (identifiableAtImplementing : Finding) :
    stagedAssessmentTimingMet .yes identifiableAtImplementing false true = .no := by
  cases identifiableAtImplementing <;> rfl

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

/-- Art. 4(1)-(2), Annex II(13)(b): precedence of Annex I and the pilot exception. -/
private def annexRouteOf (annexI pilot annexII : Finding) : AnnexRoute :=
  match annexI with
  | .yes =>
    match pilot with
    | .yes => .annexII
    | .no => .annexI
    | .unknown => .unresolved
  | .unknown => .unresolved
  | .no =>
    match annexII with
    | .yes => .annexII
    | .no => .noModelledHeading
    | .unknown => .unresolved

/-- Annex II(2)(d), (3)(a), (3)(g), (11)(f) and (13): determine the nuclear route with Annex I
    precedence, subject to the pilot provision of Annex II(13)(b).
    The drilling input concerns actual storage drilling, excluding soil stability investigations.
    Where the project could also fall under an unmodelled Annex I heading, this result is
    limited to the headings checked here. -/
def NuclearFacts.annexRoute (p : NuclearFacts) : AnnexRoute :=
  let annexII := p.deepDrillingForNuclearWasteStorage.or
    (p.industrialElectricitySteamOrHotWater.or
      (p.radioactiveWasteFacilityUnderAnnexII3g.or
        (p.testBenchForNuclearReactors.or (p.change.annexII13a .no))))
  annexRouteOf p.annexI p.pilot.qualifies annexII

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

/-- Original Art. 1(3): the national-defence ground requires a case-specific
    decision under national law and a finding of adverse effect on the defence
    purpose. The original text used the test of serving a national-defence purpose. -/
def originalDefenceExclusionApplies (caseSpecificDecision providedUnderNationalLaw
    servesNationalDefence applicationAdverseToThatPurpose : Bool) : Bool :=
  caseSpecificDecision && providedUnderNationalLaw && servesNationalDefence &&
    applicationAdverseToThatPurpose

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

/-- Original and amended Art. 2(4)(a)-(c): national procedural safeguards for
    granting an exemption. -/
def ExceptionalExemption.nationalSafeguardsMet (e : ExceptionalExemption) : Bool :=
  e.alternativeAssessmentConsidered && e.publicInformedOfDecisionReasonsAndAnyAlternativeAssessment &&
    e.commissionInformedOfReasonsAndApplicableInformationBeforeConsent

/-- Amended Art. 2(4): conditions and national safeguards for lifting the ordinary assessment route.
    Coverage of the relevant procedure is checked separately. Commission forwarding and annual
    reporting duties are separate. Article 7 is preserved. -/
def ExceptionalExemption.applies (e : ExceptionalExemption) : Bool :=
  e.caseSpecificDecision && e.exceptionalCase &&
    e.applicationWouldAdverselyAffectProjectPurpose && e.directiveObjectivesMet &&
    e.nationalSafeguardsMet

/-- Original Art. 2(4): the original power covered specific projects in exceptional
    cases. This uses the shared national safeguards and keeps the amended tests
    concerning the project's purpose and the Directive's objectives separate. -/
def ExceptionalExemption.appliesUnderOriginalText (e : ExceptionalExemption) : Bool :=
  e.caseSpecificDecision && e.exceptionalCase && e.nationalSafeguardsMet

/-- Original and amended Art. 2(4): the Commission must immediately forward an
    exemption dossier once it receives it. This is a separate Commission duty. -/
def exemptionDocumentsForwarded (commissionReceivedDocuments
    immediatelyForwardedToOtherMemberStates : Bool) : Bool :=
  !commissionReceivedDocuments || immediatelyForwardedToOtherMemberStates

/-- Original and amended Art. 2(4): check the Commission's annual report on
    application of the provision for one reporting year. -/
def exemptionAnnualReportComplete (toParliament toCouncil : Bool) : Bool :=
  toParliament && toCouncil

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

/-- Art. 2(5): two-year reporting cycle boundaries from 16 May 2017 (cycle zero).
    This does not assign individual applications on a boundary to a cycle. -/
def legislativeWaiverReportingBoundary (completedCycles : Nat) : Date :=
  ⟨2017 + 2 * completedCycles, 5, 16⟩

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
    A known Annex II project with an undetermined screening method differs from
    an unresolved project or Annex classification. -/
inductive AssessmentRoute where
  | assessmentRequired | screeningRequired | annexIIScreeningUndetermined
  | screenedOut | exemptUnderArt2_4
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
          | .undetermined => .annexIIScreeningUndetermined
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
      | .annexIIScreeningUndetermined =>
        if exemption.applies &&
            (exemption.coversOrdinaryAssessment || exemption.coversScreeningDetermination) then
          .exemptUnderArt2_4
        else ordinary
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
  simp [ExceptionalExemption.applies, ExceptionalExemption.nationalSafeguardsMet, hn]

/-- Arts. 2(1) and 4(1)-(3), C-244/12: the ordinary prior assessment duty
    for a project on the amended assessment route. An established likelihood
    of significant effects overrides a negative or pending Annex II screening
    outcome for this duty, including when the screening method is undetermined.
    Missing classification is inconclusive. An Art. 2(4)
    outcome requires separate analysis of the provisions actually exempted,
    since the route can also represent an exemption from screening alone. -/
def AssessmentRoute.priorAssessmentRequired (route : AssessmentRoute)
    (likelySignificantEffects : Finding) : Finding :=
  match route with
  | .assessmentRequired => .yes
  | .screenedOut => likelySignificantEffects
  | .screeningRequired | .annexIIScreeningUndetermined =>
    if likelySignificantEffects == .yes then .yes else .unknown
  | .excludedUnderArt1_3 | .notAProject => .no
  | .exemptUnderArt2_4 | .noModelledHeading | .unresolved => .unknown

/-- Art. 2(1), C-411/17, paras. 82-94: evidence for the two prerequisites
    that Member States must secure for a project requiring ordinary assessment.
    For staged consent, completion is evaluated at the required stage for each
    effect. A submitted report alone does not establish completion. -/
structure PriorConsentRecord where
  developmentConsentRequiredUnderApplicableRules : Finding := .unknown
  assessmentCompletedBeforeConsentAtRequiredStages : Finding := .unknown

/-- Art. 2(1): for a grant of development consent, check the substantive
    requirement to subject the project to consent and the prior completion of
    its assessment. A finding of .yes discharges this check only. Screening
    procedure, assessment content, and other consent safeguards are checked
    separately. An unresolved duty stays unresolved. -/
def PriorConsentRecord.prerequisitesMet (record : PriorConsentRecord)
    (route : AssessmentRoute) (likelySignificantEffects : Finding) : Finding :=
  match route.priorAssessmentRequired likelySignificantEffects with
  | .yes => record.developmentConsentRequiredUnderApplicableRules.and
      record.assessmentCompletedBeforeConsentAtRequiredStages
  | .no => .yes
  | .unknown => .unknown

/-- Art. 2(1), C-411/17, paras. 82-86: requiring consent does not cure a
    missing or late assessment where prior assessment is mandatory. -/
theorem mandatoryPriorAssessmentCannotFollowConsent (consentRequired : Finding) :
    (PriorConsentRecord.mk consentRequired .no).prerequisitesMet .assessmentRequired .unknown =
      .no := by
  cases consentRequired <;> rfl

/-- Arts. 2(1) and 4(2)-(3), C-244/12: a negative screening outcome does not
    discharge the prior assessment duty when likely significant effects are
    established. -/
theorem significantEffectsDespiteNegativeScreening (record : PriorConsentRecord) :
    record.prerequisitesMet .screenedOut .yes =
      record.prerequisitesMet .assessmentRequired .yes := rfl

/-- Arts. 2(1) and 4(2)-(3): for a known Annex II project with likely significant
    effects and no applicable exclusion or exemption, the ordinary prior
    assessment duty remains when the screening method is undetermined. -/
theorem significantEffectsWithUndeterminedAnnexIIScreening
    (project : ProjectFacts) (purpose : PurposeExclusion) (exemption : ExceptionalExemption)
    (hp : project.isProject = .yes) (hd : purpose.applies = false)
    (he : exemption.applies = false) :
    (assessmentRoute project .annexII purpose exemption .undetermined
      .pending).priorAssessmentRequired .yes = .yes := by
  simp [assessmentRoute, hp, hd, he, AssessmentRoute.priorAssessmentRequired]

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

/-- Art. 2(5): for one reporting cycle, every application of the legislative
    waiver must be notified to the Commission. The caller supplies the complete
    list of applications belonging to that cycle. -/
def legislativeWaiverReportComplete [DecidableEq α] (applications notifiedToCommission : List α) :
    Bool :=
  allPresent applications notifiedToCommission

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


/-- Arts. 2(1) and 4(2)-(3), Annex III and C-244/12, paras. 29-34: evidence
    for national thresholds or criteria. The optional finding is supplied for
    a scheme that excludes a whole class in advance and concerns that class
    as a whole. C-244/12 interpreted the corresponding earlier provisions. -/
structure AmendedScreeningThreshold where
  relevantCriteria : List ScreeningCriterion
  consideredWhenSettingThreshold : List ScreeningCriterion
  excludedClassUnlikelyToHaveSignificantEffects : Option Finding := none

/-- Art. 4(3), Annex III and C-244/12: the national rule must reflect all relevant
    selection criteria and justify any advance exclusion of an entire class. -/
def AmendedScreeningThreshold.safeguardsMet (rules : AmendedScreeningThreshold) : Finding :=
  if annexIIICriteriaConsidered rules.relevantCriteria rules.consideredWhenSettingThreshold then
    rules.excludedClassUnlikelyToHaveSignificantEffects.getD .yes
  else .no

/-- Arts. 2(1) and 4(3), second subparagraph: apply the safeguards where national
    criteria set an outcome directly without an individual determination. An
    advance exclusion also requires a finding against likely significant effects
    of the project concerned. The route and effects are independent inputs. -/
def AmendedScreeningThreshold.directOutcomeMet (rules : AmendedScreeningThreshold)
    (route : ScreeningRoute) (likelySignificantEffects : Finding) : Finding :=
  rules.safeguardsMet.and
    (match route with
    | .assessmentByCriteria => .yes
    | .excludedByCriteria => likelySignificantEffects.neg
    | .determination | .undetermined => .unknown)

/-- Art. 4(2)-(6), Annexes IIA and III: ordinary individual screening. The
    threshold record is supplied when both methods apply. Developer inputs and
    the authority's examination are checked independently. Elapsed days run
    from submission of all the required information. The effects finding accounts
    for any avoidance or prevention features or measures relied upon. -/
structure AmendedScreeningRecord where
  thresholdsAlsoUsed : Option AmendedScreeningThreshold := none
  outcome : Determination
  likelySignificantEffects : Finding := .unknown
  relevantCriteria : List ScreeningCriterion
  developerCriteriaConsidered : List ScreeningCriterion
  authorityCriteriaConsidered : List ScreeningCriterion
  developerInformation : List ScreeningItem
  demolitionRelevant : Bool := false
  emissionsInformationAvailable : Bool := false
  resourceInformationAvailable : Bool := false
  developerTookAccountOfAvailableRelevantUnionResults : Bool
  authorityUsedDeveloperInformationAndRelevantUnionResults : Bool
  madeAvailableToPublic : Bool
  mainReasonsReferToRelevantAnnexIII : Bool
  avoidanceOrPreventionProposed : Bool := false
  proposalsRecorded : Bool := false
  elapsedDaysFromCompleteSubmission : Option Nat := none
  asSoonAsPossible : Bool
  extension : ScreeningExtension := {}

/-- Arts. 2(1) and 4(2)-(6): a completed individual determination needs the
    required information, a timely and public reasoned decision, and regard
    to the relevant criteria. An adverse effects finding blocks a negative
    outcome. An assessment may be required under stricter national rules. -/
def AmendedScreeningRecord.safeguardsMet (record : AmendedScreeningRecord) : Finding :=
  let thresholds := (record.thresholdsAlsoUsed.map AmendedScreeningThreshold.safeguardsMet).getD .yes
  let determinationCheck :=
    match record.outcome with
    | .pending => .unknown
    | .assessmentRequired | .assessmentNotRequired =>
      let informationMet := screeningInformationCovered record.developerInformation
        record.demolitionRelevant record.emissionsInformationAvailable record.resourceInformationAvailable
        record.developerTookAccountOfAvailableRelevantUnionResults
        record.relevantCriteria record.developerCriteriaConsidered
      let authorityMet := annexIIICriteriaConsidered record.relevantCriteria
        record.authorityCriteriaConsidered &&
        screeningDecisionDocumented record.outcome record.madeAvailableToPublic
          record.mainReasonsReferToRelevantAnnexIII
          record.authorityUsedDeveloperInformationAndRelevantUnionResults
          record.avoidanceOrPreventionProposed record.proposalsRecorded
      if informationMet && authorityMet then
        let timing :=
          if record.asSoonAsPossible then
            checkFact record.elapsedDaysFromCompleteSubmission
              (fun days => screeningWithinTime days true record.extension)
          else .no
        let effects := if record.outcome == .assessmentNotRequired then
          record.likelySignificantEffects.neg else .yes
        timing.and effects
      else .no
  thresholds.and determinationCheck

/-- Arts. 2(1) and 4(3), C-244/12: a likely significant effect defeats
    applying an advance exclusion, irrespective of how the threshold was set. -/
theorem significantEffectsDefeatAmendedThresholdExclusion (rules : AmendedScreeningThreshold) :
    rules.directOutcomeMet .excludedByCriteria .yes = .no := by
  cases h : rules.safeguardsMet <;>
    simp [AmendedScreeningThreshold.directOutcomeMet, h, Finding.neg, Finding.and]

/-- Art. 2(3): the coordination duty for concurrent Habitats or Birds assessments
    applies where coordination or a joint procedure is appropriate. -/
def coordinatedOrJointProcedureRequired
    (eiaRequired habitatsOrBirdsAssessmentAlsoRequired appropriate : Bool) : Bool :=
  eiaRequired && habitatsOrBirdsAssessmentAlsoRequired && appropriate

/-- Art. 2(2): ways of integrating the assessment into national procedures. -/
inductive AssessmentIntegration where
  | existingConsentProcedure | otherExistingProcedure | newProcedure
  deriving DecidableEq, Repr

/-- Art. 2(2): another or newly established procedure is available where integration
    into an existing consent procedure is unavailable. The integration must
    secure the objectives of the Directive. -/
def assessmentIntegrationPermitted (route : AssessmentIntegration)
    (existingConsentIntegrationAvailable directiveObjectivesSecured : Bool) : Bool :=
  directiveObjectivesSecured &&
    match route with
    | .existingConsentProcedure => existingConsentIntegrationAvailable
    | .otherExistingProcedure | .newProcedure => !existingConsentIntegrationAvailable

/-- Art. 2(3), first to fourth subparagraphs: parallel assessments can remain
    separate or use coordination, a joint assessment, or both procedures. -/
inductive ConcurrentAssessmentProcedure where
  | separate | coordinated | joint | coordinatedAndJoint

/-- Art. 2(3), first to fourth subparagraphs: distinguish the required procedure
    for appropriate concurrent Birds or Habitats cases from optional coordination
    or a joint procedure under other Union legislation. The effort obligations
    attach to the chosen procedures, subject to contrary rules in relevant Union law. -/
structure ConcurrentAssessmentRecord where
  eiaRequired : Bool := false
  habitatsOrBirdsAssessmentAlsoRequired : Bool := false
  otherUnionAssessmentAlsoRequired : Bool := false
  coordinationOrJointProcedureAppropriate : Bool := false
  procedure : ConcurrentAssessmentProcedure := .separate
  fulfilsRelevantBirdsOrHabitatsRequirements : Bool := false
  endeavouredToCoordinateThroughDesignatedAuthority : Bool := false
  endeavouredToProvideSingleAssessment : Bool := false
  contraryUnionRuleOnCoordination : Bool := false
  contraryUnionRuleOnJointAssessment : Bool := false

/-- Art. 2(3), first to fourth subparagraphs: test the provision of the relevant
    procedure and the distinct effort obligations. Providing a procedure does
    not by itself establish fulfilment of the Birds or Habitats requirements. -/
def ConcurrentAssessmentRecord.safeguardsMet (record : ConcurrentAssessmentRecord) : Bool :=
  let required := coordinatedOrJointProcedureRequired record.eiaRequired
    record.habitatsOrBirdsAssessmentAlsoRequired record.coordinationOrJointProcedureAppropriate
  let concurrent := record.eiaRequired &&
    (record.habitatsOrBirdsAssessmentAlsoRequired || record.otherUnionAssessmentAlsoRequired)
  let coordinationMet := record.contraryUnionRuleOnCoordination ||
    record.endeavouredToCoordinateThroughDesignatedAuthority
  let jointMet := record.contraryUnionRuleOnJointAssessment ||
    record.endeavouredToProvideSingleAssessment
  if !concurrent then true
  else
    match record.procedure with
    | .separate => !required
    | .coordinated => (!required || record.fulfilsRelevantBirdsOrHabitatsRequirements) && coordinationMet
    | .joint => (!required || record.fulfilsRelevantBirdsOrHabitatsRequirements) && jointMet
    | .coordinatedAndJoint =>
      (!required || record.fulfilsRelevantBirdsOrHabitatsRequirements) && coordinationMet && jointMet

/-- Art. 2(3), fifth subparagraph: check Commission guidance for setting up these
    procedures for concurrent assessments under the EIA Directive and the Habitats,
    Birds, Water Framework or Industrial Emissions Directive. -/
def concurrentAssessmentGuidanceComplete (eiaRequired
    habitatsBirdsWaterOrIndustrialEmissionsAssessmentAlsoRequired guidanceProvided : Bool) :
    Bool :=
  !(eiaRequired && habitatsBirdsWaterOrIndustrialEmissionsAssessmentAlsoRequired) ||
    guidanceProvided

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
    The minimum headings and the relevance of additional detail are checked separately.
    The project description includes site, design, size and other relevant features. -/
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

/-- Art. 5(1)(f), Annex IV(1)-(10): separately checkable types of report detail.
    Each item requires the corresponding information, including applicable
    qualifications in its point of Annex IV. -/
inductive AnnexIVReportDetail where
  -- Annex IV(1): description of the project.
  | location | wholeProjectPhysicalCharacteristics | relevantDemolitionWorks
  | constructionAndOperationalLandUse | operationalCharacteristicsAndResourceInputs
  | residuesEmissionsAndWasteByPhase
  -- Annex IV(2)-(4): alternatives, baseline and potentially affected factors.
  | reasonableAlternativesStudied | reasonsIncludingEnvironmentalComparison
  | currentEnvironmentalBaseline | likelyNoProjectEvolutionWithinReasonableEffort
  | likelySignificantlyAffectedArticle3Factors
  -- Annex IV(5)(a)-(g): sources of likely significant effects.
  | constructionExistenceAndDemolitionEffects | resourceUseAndSustainableAvailability
  | emissionsNuisancesAndWasteEffects | risksToHealthHeritageOrEnvironment
  | cumulationWithExistingOrApprovedProjects | impactsOnClimateAndVulnerabilityToClimateChange
  | effectsOfTechnologiesAndSubstances
  -- Annex IV(5), final subparagraph: effect types and environmental objectives.
  | directEffects | indirectEffects | secondaryEffects | cumulativeEffects | transboundaryEffects
  | shortTermEffects | mediumTermEffects | longTermEffects | permanentEffects | temporaryEffects
  | positiveEffects | negativeEffects | relevantUnionAndNationalEnvironmentalObjectives
  -- Annex IV(6)-(8): methods, mitigation, monitoring and emergency response.
  | forecastingMethodsOrEvidence | compilationDifficulties | mainUncertainties
  | constructionAndOperationMitigationAndItsExtent | proposedMonitoringArrangements
  | majorAccidentOrDisasterVulnerabilityEffects | accidentOrDisasterPreventionAndMitigation
  | emergencyPreparednessAndResponse
  -- Annex IV(9)-(10): summary of points 1 to 8, and sources.
  | nonTechnicalSummaryOfAnnexInformation | referenceListForDescriptionsAndAssessments
  deriving DecidableEq, Repr

/-- Art. 5(1)(a)-(f) and Annex IV: the general statutory minimum is mandatory.
    For the detailed check the caller establishes which Annex IV items are
    relevant, independently of the contents of the report. This includes any
    applicable qualification on reasonable effort, available environmental
    information and current knowledge. -/
def amendedReportContentCovered (minimumHeadings : List ReportItem)
    (relevantAnnexIV suppliedAnnexIV : List AnnexIVReportDetail) : Bool :=
  reportHeadingsCovered [] minimumHeadings && allPresent relevantAnnexIV suppliedAnnexIV

/-- Art. 5(1)-(4) and Annex IV(8): evidence for the amended report, its
    scoping and quality safeguards, and any reuse of an external risk assessment.
    Additional procedural facts concern opinions actually issued and requests
    actually made. -/
structure AmendedReportRecord where
  minimumHeadings : List ReportItem := []
  relevantAnnexIV : List AnnexIVReportDetail := []
  suppliedAnnexIV : List AnnexIVReportDetail := []
  procedure : ReportProcedure := {}
  developerProjectAndImpactInformationConsideredForOpinion : Bool := false
  currentKnowledgeAndMethodsAccountedForInReport : Bool := false
  supplementaryInformationRequested : Bool := false
  requestConsistentWithAnnexIVAndDirectlyRelevantToConclusion : Bool := false
  externalRiskAssessmentReused : Bool := false
  reusedRiskInformationMeetsDirectiveRequirements : Bool := false

/-- Art. 5(1)-(4) and Annex IV(8): the report, procedure and any reuse of risk
    information must all satisfy their respective safeguards. An opinion entails
    consideration of the developer's information, including location, capacity
    and likely effects, and the report must account for current knowledge and
    methods. Any requested supplementary information must be directly relevant
    to the reasoned conclusion and consistent with Annex IV. -/
def AmendedReportRecord.safeguardsMet (record : AmendedReportRecord) : Bool :=
  amendedReportContentCovered record.minimumHeadings record.relevantAnnexIV record.suppliedAnnexIV &&
    record.procedure.safeguardsMet &&
    (!record.procedure.scopingOpinionIssued ||
      (record.developerProjectAndImpactInformationConsideredForOpinion &&
        record.currentKnowledgeAndMethodsAccountedForInReport)) &&
    (!record.supplementaryInformationRequested ||
      record.requestConsistentWithAnnexIVAndDirectlyRelevantToConclusion) &&
    (!record.externalRiskAssessmentReused || record.reusedRiskInformationMeetsDirectiveRequirements)

/-- Annex IV(8): using an external risk assessment does not dispense with the
    requirements of the EIA Directive. -/
theorem incompatibleReusedRiskInformationFails (record : AmendedReportRecord)
    (hr : record.externalRiskAssessmentReused = true)
    (hc : record.reusedRiskInformationMeetsDirectiveRequirements = false) :
    record.safeguardsMet = false := by
  simp [AmendedReportRecord.safeguardsMet, hr, hc]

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

/-- Original Art. 2(4), Art. 7 and C-411/17, paras. 95-102: for an electricity-supply
    exemption from assessment, the risk must be reasonably probable and the project
    sufficiently urgent to justify dispensing with assessment. The national
    safeguards and any transboundary obligations also remain applicable. -/
def originalElectricitySupplyExemptionSafeguardsMet (exemption : ExceptionalExemption)
    (supplyRiskReasonablyProbable sufficientlyUrgentToDispenseWithAssessment : Bool)
    (otherStates : List (TransboundaryFacts × TransboundaryConsultation)) : Bool :=
  exemption.appliesUnderOriginalText && exemption.coversOrdinaryAssessment &&
    supplyRiskReasonablyProbable && sufficientlyUrgentToDispenseWithAssessment &&
    transboundarySafeguardsMet otherStates

/-- Original Art. 2(4) and C-411/17, para. 101: urgency cannot replace evidence of a
    reasonably probable risk to electricity supply. -/
theorem electricitySupplyUrgencyAloneInsufficient (exemption : ExceptionalExemption)
    (otherStates : List (TransboundaryFacts × TransboundaryConsultation)) :
    originalElectricitySupplyExemptionSafeguardsMet exemption false true otherStates = false := by
  simp [originalElectricitySupplyExemptionSafeguardsMet]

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

/-- Art. 1(2)(g)(i)-(v): evidence of the constituent steps in the amended
    assessment process. The Art. 5 report, consultation safeguards and
    Art. 8a decision content are subject to their own checks. -/
structure AssessmentProcess where
  developerReportPrepared : Bool := false
  article6ConsultationsCarriedOut : Bool := false
  article7ConsultationsRelevant : Bool := false
  article7ConsultationsCarriedOut : Bool := false
  reportExaminedByAuthority : Bool := false
  supplementaryDeveloperInformationNeeded : Bool := false
  supplementaryDeveloperInformationExamined : Bool := false
  relevantConsultationInformationExamined : Bool := false
  resultsOfExaminationUsedInConclusion : Bool := false
  ownSupplementaryExaminationAppropriate : Bool := false
  ownSupplementaryExaminationUsedInConclusion : Bool := false
  reasonedConclusionOnSignificantEffectsReached : Bool := false
  reasonedConclusionIntegratedIntoArticle8aDecision : Bool := false

/-- Art. 1(2)(g)(i)-(v): the assessment is a process from the developer's
    report to integration of the authority's reasoned conclusion. Conditional
    consultation and supplementary examination steps apply where relevant. -/
def AssessmentProcess.complete (record : AssessmentProcess) : Bool :=
  record.developerReportPrepared && record.article6ConsultationsCarriedOut &&
    (!record.article7ConsultationsRelevant || record.article7ConsultationsCarriedOut) &&
    record.reportExaminedByAuthority &&
    (!record.supplementaryDeveloperInformationNeeded ||
      record.supplementaryDeveloperInformationExamined) &&
    record.relevantConsultationInformationExamined &&
    record.resultsOfExaminationUsedInConclusion &&
    (!record.ownSupplementaryExaminationAppropriate ||
      record.ownSupplementaryExaminationUsedInConclusion) &&
    record.reasonedConclusionOnSignificantEffectsReached &&
    record.reasonedConclusionIntegratedIntoArticle8aDecision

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

/-- Art. 8a(6): a Member State may specify a validity period for the reasoned
    conclusion or the decision used under Art. 8a(3). A last valid day, when
    supplied, is inclusive by definition. -/
inductive NationalConsentValidity where
  | noFixedLimit | validThrough (lastValidDay : Date) | unresolved

/-- Art. 8a(6): evaluate the national time-frame separately from the authority's
    finding of substantive currency. Dates establish calendar order only. An
    invalid date or a limit before issuance cannot certify validity. -/
def consentBasisValidityAtGrant (basisIssued grantDate : Date)
    (nationalValidity : NationalConsentValidity) : Finding :=
  if basisIssued.Valid ∧ grantDate.Valid then
    if grantDate < basisIssued then .no
    else
      match nationalValidity with
      | .noFixedLimit => .yes
      | .unresolved => .unknown
      | .validThrough lastValidDay =>
        if lastValidDay.Valid ∧ basisIssued ≤ lastValidDay then
          if grantDate ≤ lastValidDay then .yes else .no
        else .unknown
  else .unknown

/-- Arts. 2(1), 8 and 8a(1), (3), (5)-(6): the prior assessment, decision
    requirements and finding of substantive currency must all be satisfied.
    Separately check any national limit on the applicable conclusion or decision. -/
def grantSafeguardsWithValidityMet (e : AuthorityExamination) (g : ConsentGrant)
    (decisionWithinReasonableTime : Bool) (basisIssued grantDate : Date)
    (nationalValidity : NationalConsentValidity) : Finding :=
  let decisionMet := if grantSafeguardsMet e g decisionWithinReasonableTime then
    Finding.yes else .no
  decisionMet.and (consentBasisValidityAtGrant basisIssued grantDate nationalValidity)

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

/-- Art. 8a(4): evidence that the developer implemented the applicable features
    and measures and that the Member State determined the monitoring procedure
    for significant adverse effects where monitoring is required. Parameter type
    and duration are tested independently against the nature, location and size
    of the project and the significance of its effects. -/
structure PostConsentMonitoring where
  applicableFeaturesAndMeasuresImplemented : Bool := false
  monitoringRequired : Bool := false
  memberStateDeterminedMonitoringProcedure : Bool := false
  parameterTypesProportionate : Bool := false
  durationProportionate : Bool := false
  reuseAppropriateToAvoidDuplication : Bool := false
  route : MonitoringRoute := .absent

/-- Art. 8a(4): proportionality and reuse cannot substitute for determining the
    monitoring procedure or implementing the applicable features and measures. -/
def PostConsentMonitoring.safeguardsMet (record : PostConsentMonitoring) : Bool :=
  (!record.monitoringRequired || record.memberStateDeterminedMonitoringProcedure) &&
    implementationSafeguardsMet record.applicableFeaturesAndMeasuresImplemented record.monitoringRequired
      (record.parameterTypesProportionate && record.durationProportionate)
      record.reuseAppropriateToAvoidDuplication record.route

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

/-- Art. 8a(6): satisfaction about substantive currency cannot override an
    applicable national validity limit. -/
theorem invalidConsentBasisBlocksGrant (e : AuthorityExamination) (g : ConsentGrant)
    (prompt : Bool) (basisIssued grantDate : Date) (nationalValidity : NationalConsentValidity)
    (h : consentBasisValidityAtGrant basisIssued grantDate nationalValidity = .no) :
    grantSafeguardsWithValidityMet e g prompt basisIssued grantDate nationalValidity = .no := by
  cases hg : grantSafeguardsMet e g prompt <;>
    simp [grantSafeguardsWithValidityMet, hg, h, Finding.and]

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

/-- Art. 11(1), (3): apply the national standing criteria to the public concerned.
    A qualifying NGO relying on the impairment route still alleges an impairment. -/
def ReviewClaim.meetsStandingCriteria (c : ReviewClaim) (test : StandingTest) : Bool :=
  (c.otherwiseMemberOfPublicConcerned || c.qualifyingEnvironmentalNGO) &&
    (match test with
    | .sufficientInterest => c.sufficientInterestEstablished || c.qualifyingEnvironmentalNGO
    | .maintainingImpairmentOfRight => c.maintainsImpairmentOfRight)

/-- Art. 11(1), (3): standing to challenge a decision, act or omission subject to
    public participation. Qualifying NGOs are deemed to have rights capable of impairment. -/
def ReviewClaim.hasStanding (c : ReviewClaim) (test : StandingTest) : Bool :=
  c.challengeSubjectToPublicParticipationProvisions && c.meetsStandingCriteria test

/-- Art. 11(1), (3): on a sufficient-interest test, a qualifying NGO need not
    separately establish an interest in an act subject to public participation provisions. -/
theorem qualifyingNGOHasSufficientInterest (c : ReviewClaim)
    (h : c.qualifyingEnvironmentalNGO = true)
    (ha : c.challengeSubjectToPublicParticipationProvisions = true) :
    c.hasStanding .sufficientInterest = true := by
  simp [ReviewClaim.hasStanding, ReviewClaim.meetsStandingCriteria, h, ha]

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

/-- Art. 11(1)-(3); Gruber, C-570/13, paras. 39-46 and 51
    (<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62013CJ0570>).
    Available routes to contest the screening decision itself, including within a
    challenge to subsequent development consent. -/
structure NegativeScreeningReview where
  directChallengeAvailable : Bool := false
  screeningReviewOnConsentChallengeAvailable : Bool := false
  /-- Binding effect preventing the consent reviewer from revisiting the screening. -/
  screeningDecisionBindsClaimant : Bool := false
  deriving Repr

/-- Gruber, paras. 44-46 and 51: Article 11 requires a route for eligible claimants.
    Binding effect cannot substitute for a chance to contest the screening decision. -/
def NegativeScreeningReview.safeguardsMet (r : NegativeScreeningReview)
    (claim : ReviewClaim) (test : StandingTest) : Bool :=
  !claim.meetsStandingCriteria test || r.directChallengeAvailable ||
    (r.screeningReviewOnConsentChallengeAvailable && !r.screeningDecisionBindsClaimant)

/-- Art. 11(1)-(3); Gruber, C-570/13, paras. 44-46 and 51: where a direct
    challenge is unavailable, an eligible claimant cannot be bound at consent review. -/
theorem bindingNegativeScreeningWithoutDirectReviewFails (r : NegativeScreeningReview)
    (claim : ReviewClaim) (test : StandingTest)
    (eligible : claim.meetsStandingCriteria test = true)
    (noDirectReview : r.directChallengeAvailable = false)
    (binding : r.screeningDecisionBindsClaimant = true) :
    r.safeguardsMet claim test = false := by
  simp [NegativeScreeningReview.safeguardsMet, eligible, noDirectReview, binding]

/-- Art. 11(3); Trianel, C-115/09, paras. 44-48 and 59
    (<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62009CJ0115>).
    A ground may allege breach of domestic law implementing EU environmental law
    or of a directly effective EU environmental rule. -/
inductive EnvironmentalReviewGround where
  | nationalRuleImplementingEUEnvironmentalLaw
  | directlyEffectiveEUEnvironmentalRule
  | other
  deriving DecidableEq, Repr

/-- Art. 11(3): on a challenge within Article 11, a qualifying NGO may rely on
    either Trianel ground even when the rule only protects the public interest. -/
def ReviewClaim.ngoGroundProtected (c : ReviewClaim) (ground : EnvironmentalReviewGround) : Bool :=
  c.challengeSubjectToPublicParticipationProvisions && c.qualifyingEnvironmentalNGO &&
    (match ground with
    | .nationalRuleImplementingEUEnvironmentalLaw | .directlyEffectiveEUEnvironmentalRule => true
    | .other => false)

/-- Art. 11(1), (3), (4); Commission v Germany, C-137/14, paras. 46-62 and 75-81
    (<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CJ0137>).
    Review of deficient assessments and screening is required as well as review
    of omissions. National procedural rules may still address abuse or bad faith. -/
structure ReviewGroundsRules where
  defectsInCompletedAssessmentReviewable : Bool := false
  defectsInCompletedScreeningReviewable : Bool := false
  groundsLimitedToThoseRaisedAdministratively : Bool := false
  applicantMustProveDefectAffectedDecision : Bool := false
  deriving Repr

/-- Art. 11(1), (3), (4): assess limits on review and the burden of proof, without
    determining the remedy for a particular procedural defect. -/
def ReviewGroundsRules.safeguardsMet (r : ReviewGroundsRules) : Bool :=
  r.defectsInCompletedAssessmentReviewable && r.defectsInCompletedScreeningReviewable &&
    !r.groundsLimitedToThoseRaisedAdministratively && !r.applicantMustProveDefectAffectedDecision

/-- Art. 11(4); Edwards and Pallikaropoulos, C-260/11, paras. 35-46
    (<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62011CJ0260>).
    The findings concern all relevant costs, allowing for legal aid and costs
    protection, with the same test at first instance and on appeal. -/
structure ReviewCostAssessment where
  costsWithinClaimantResources : Bool := false
  costsObjectivelyReasonable : Bool := false
  deriving Repr

/-- Art. 11(4): both the claimant-specific and objective cost limits must hold. -/
def ReviewCostAssessment.notProhibitivelyExpensive (costs : ReviewCostAssessment) : Bool :=
  costs.costsWithinClaimantResources && costs.costsObjectivelyReasonable

/-- Art. 11(4); Edwards and Pallikaropoulos, C-260/11, para. 40: costs
    within the claimant's resources can still fail the objective test. -/
theorem objectivelyUnreasonableReviewCostsFail (costs : ReviewCostAssessment)
    (unreasonable : costs.costsObjectivelyReasonable = false) :
    costs.notProhibitivelyExpensive = false := by
  simp [ReviewCostAssessment.notProhibitivelyExpensive, unreasonable]

/-- Art. 11(1)-(5): evaluate the review safeguards with explicit findings on
    the national standing rules, judicial grounds and costs. Whether a claimant
    has standing, has reached the national stage and has exhausted any required
    prior administrative review is checked separately by reviewClaimReady. -/
def ReviewProcedure.legalSafeguardsMet (r : ReviewProcedure)
    (nationalStandingRulesAllowWideAccess : Bool)
    (grounds : ReviewGroundsRules) (costs : ReviewCostAssessment) : Bool :=
  r.safeguardsMet && nationalStandingRulesAllowWideAccess &&
    grounds.safeguardsMet && costs.notProhibitivelyExpensive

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

/-! ## Original Annex II screening -/

/-- Original Art. 4(3), Annex III(1)-(3): the pre-amendment selection criteria,
    including environmental absorption capacity and its eight specified area types. -/
inductive OriginalScreeningCriterion where
  | projectSize | cumulationWithOtherProjects | naturalResourceUse | wasteProduction
  | pollutionAndNuisances | accidentRiskFromSubstancesOrTechnologies
  | existingLandUse | resourceAbundanceQualityAndRegeneration | naturalAbsorptionCapacity
  | wetlands | coastalZones | mountainsAndForests | natureReservesAndParks
  | nationallyProtectedAndUnionDesignatedAreas | exceededUnionQualityStandards
  | denselyPopulatedAreas | historicalCulturalArchaeologicalLandscapes
  | geographicAndPopulationExtent | transfrontierEffects | magnitudeAndComplexity
  | impactProbability | durationFrequencyAndReversibility
  deriving DecidableEq, Repr

/-- Original Art. 4(3), Annex III: the record for a case examination or for setting
    thresholds. The relevant criteria are established independently of the record. -/
structure OriginalAnnexIIIConsideration where
  relevant : List OriginalScreeningCriterion
  considered : List OriginalScreeningCriterion

/-- Original Art. 4(3): all relevant criteria must be taken into account. -/
def OriginalAnnexIIIConsideration.complete (record : OriginalAnnexIIIConsideration) : Bool :=
  allPresent record.relevant record.considered

/-- Original Arts. 2(1) and 4(2)(b)-(3), C-244/12, paras. 29-34: evidence used when
    setting national thresholds or criteria, including a finding on the excluded
    class as a whole if the rules exclude an entire class in advance. The case
    construed the materially corresponding provisions of Directive 85/337/EEC. -/
structure OriginalThresholdRecord where
  whenSettingCriteria : OriginalAnnexIIIConsideration
  excludesWholeClassInAdvance : Bool
  excludedClassUnlikelyToHaveSignificantEffects : Finding := .unknown

/-- Original Arts. 2(1) and 4(2)(b)-(3), C-244/12, paras. 29-34: where an entire class
    is excluded in advance, the exception requires a global assessment indicating
    that the excluded projects are unlikely to have significant effects. -/
def OriginalThresholdRecord.safeguardsMet (record : OriginalThresholdRecord) : Finding :=
  if !record.whenSettingCriteria.complete then .no
  else if record.excludesWholeClassInAdvance then record.excludedClassUnlikelyToHaveSignificantEffects
  else .yes

/-- Original Art. 4(2)-(3): a Member State may use either procedure or both. Where
    both are used, consideration during threshold setting and examination are distinct. -/
inductive OriginalScreeningMethod where
  | caseByCase (caseRecord : OriginalAnnexIIIConsideration)
  | thresholdsOrCriteria (thresholdRecord : OriginalThresholdRecord)
  | both (caseRecord : OriginalAnnexIIIConsideration) (thresholdRecord : OriginalThresholdRecord)

/-- Original Art. 4(2)-(3): check each procedure actually used. -/
def OriginalScreeningMethod.safeguardsMet : OriginalScreeningMethod → Finding
  | .caseByCase record => if record.complete then .yes else .no
  | .thresholdsOrCriteria record => record.safeguardsMet
  | .both caseRecord thresholdRecord =>
    if caseRecord.complete then thresholdRecord.safeguardsMet else .no

/-- Original Art. 4, C-75/08, Mellor, operative part 1-2: evidence for access to
    the justification of a negative determination. Mellor construed the materially
    corresponding Art. 4 of Directive 85/337/EEC. -/
structure OriginalNegativeDeterminationRecord where
  requestFromInterestedParty : Bool := false
  reasonsCommunicated : Bool := false
  relevantInformationAndDocumentsCommunicated : Bool := false
  determinationStatesReasons : Bool := false
  availableInformationEnablesAppealDecision : Bool := false

/-- Original Art. 4, C-75/08, operative part 1-2: respond to a request with reasons
    or the relevant information and documents. When the determination states reasons,
    assess their sufficiency with the other information made available. -/
def OriginalNegativeDeterminationRecord.accessSafeguardsMet
    (record : OriginalNegativeDeterminationRecord) : Bool :=
  (!record.requestFromInterestedParty ||
    record.reasonsCommunicated || record.relevantInformationAndDocumentsCommunicated) &&
  (!record.determinationStatesReasons || record.availableInformationEnablesAppealDecision)

/-- Original Arts. 2(1) and 4(2)-(4): evidence for an Annex II determination to
    which the ordinary screening rules apply. Significant effects are a separate
    finding. Exemptions under Art. 2(4) are outside this screening check. -/
structure OriginalScreeningRecord where
  method : OriginalScreeningMethod
  outcome : Determination
  madeAvailableToPublic : Bool
  likelySignificantEffects : Finding := .unknown
  negativeRecord : OriginalNegativeDeterminationRecord := {}

/-- Original Art. 4(2)-(4), Art. 2(1), C-75/08 and C-244/12: a completed
    determination must be public. A negative outcome also requires evidence
    against likely significant effects and the applicable access safeguards.
    The amended Annex IIA submission and 90-day rules do not enter this check. -/
def OriginalScreeningRecord.safeguardsMet (record : OriginalScreeningRecord) : Finding :=
  let outcomeCheck :=
    match record.outcome with
    | .pending => .unknown
    | .assessmentRequired => if record.madeAvailableToPublic then .yes else .no
    | .assessmentNotRequired =>
      if record.madeAvailableToPublic && record.negativeRecord.accessSafeguardsMet then
        record.likelySignificantEffects.neg
      else .no
  record.method.safeguardsMet.and outcomeCheck

/-- Directive 2014/52/EU, Art. 3(1), and original Art. 4: distinguish an original
    determination's result from a file governed by the amended rules or a file with
    unresolved applicable law. -/
inductive OriginalScreeningReview where
  | original (safeguardsMet : Finding)
  | amended
  | unresolvedVersion
  deriving DecidableEq, Repr

/-- Directive 2014/52/EU, Art. 3(1), and original Art. 4: apply the original
    screening checker only where the determination began before 16 May 2017. -/
def reviewOriginalScreening (initiated : ProceduralEvent) (record : OriginalScreeningRecord) :
    OriginalScreeningReview :=
  match screeningVersion initiated with
  | .original => .original record.safeguardsMet
  | .amended => .amended
  | .unresolved => .unresolvedVersion

/-- Directive 2014/52/EU, Art. 3(1): result of applying the version of Art. 4
    that governs an individual determination. -/
inductive IndividualScreeningReview where
  | original (safeguardsMet : Finding)
  | amended (safeguardsMet : Finding)
  | unresolvedVersion
  deriving DecidableEq, Repr

/-- Directive 2014/52/EU, Art. 3(1), and Directive 2011/92/EU, Art. 4:
    choose the individual screening record using the date of initiation. -/
def reviewIndividualScreening (initiated : ProceduralEvent) (original : OriginalScreeningRecord)
    (amended : AmendedScreeningRecord) : IndividualScreeningReview :=
  match screeningVersion initiated with
  | .original => .original original.safeguardsMet
  | .amended => .amended amended.safeguardsMet
  | .unresolved => .unresolvedVersion

/-- Original Art. 4(4), C-75/08: sending reasons in response to a request cannot
    replace making a completed negative determination available to the public. -/
theorem privateNegativeDeterminationFails (record : OriginalScreeningRecord)
    (ho : record.outcome = .assessmentNotRequired) (hp : record.madeAvailableToPublic = false) :
    record.safeguardsMet = .no := by
  cases hm : record.method.safeguardsMet <;>
    simp [OriginalScreeningRecord.safeguardsMet, ho, hp, hm, Finding.and]

/-! ## Original assessment and developer information -/

/-- Original Art. 3(a)-(d): the factors considered under the original text,
    including interactions among the factors in points (a) to (c). -/
inductive OriginalEnvironmentalFactor where
  | humanBeings | fauna | flora | soil | water | air | climate | landscape
  | materialAssets | culturalHeritage | interactions
  deriving DecidableEq, Repr

/-- Original Art. 3: evidence of the three tasks for a factor and an effect pathway.
    A reasoned finding of no relevant effect can satisfy the tasks for that pathway. -/
structure OriginalEffectWork where
  identified : Bool
  described : Bool
  assessed : Bool

/-- Original Art. 3: all three tasks must be complete. -/
def OriginalEffectWork.complete (work : OriginalEffectWork) : Bool :=
  work.identified && work.described && work.assessed

/-- Original Arts. 2(1) and 3, C-50/09, paras. 36-41 and 72-77: evidence of the
    substantive assessment by the competent authority or authorities. The findings
    record whether the work was appropriate to the individual project and completed
    before development consent. C-50/09 construed the corresponding obligations in
    Directive 85/337/EEC. -/
structure OriginalAuthorityAssessment where
  direct : OriginalEnvironmentalFactor → OriginalEffectWork
  indirect : OriginalEnvironmentalFactor → OriginalEffectWork
  appropriateToIndividualCase : Bool
  competentAuthorityInvestigatedAndAnalysedEffects : Bool
  completedBeforeConsent : Bool
  powersDividedBetweenAuthorities : Bool := false
  allocationEnsuresCompleteTimelyAssessment : Bool := false

/-- Original Arts. 2(1) and 3, C-50/09: cover each factor and interactions in
    both pathways, with an appropriate substantive assessment before consent.
    Where powers are divided, the allocation must ensure that the work is fully
    and timely performed. -/
def OriginalAuthorityAssessment.safeguardsMet (record : OriginalAuthorityAssessment) : Bool :=
  let factors : List OriginalEnvironmentalFactor :=
    [.humanBeings, .fauna, .flora, .soil, .water, .air, .climate, .landscape,
     .materialAssets, .culturalHeritage, .interactions]
  record.appropriateToIndividualCase &&
    record.competentAuthorityInvestigatedAndAnalysedEffects &&
    record.completedBeforeConsent &&
    (!record.powersDividedBetweenAuthorities || record.allocationEnsuresCompleteTimelyAssessment) &&
    factors.all (fun factor => (record.direct factor).complete && (record.indirect factor).complete)

/-- Amended Art. 3(1)(a)-(e): check the listed factors individually and the
    interactions among them. Biodiversity gets an additional protected-species
    and habitat check below. -/
inductive AmendedEnvironmentalFactor where
  | population | humanHealth | biodiversity | land | soil | water | air | climate
  | materialAssets | culturalHeritage | landscape | interactions
  deriving DecidableEq, Repr

/-- Art. 3(2): relevance to the project is assessed separately for each source
    of risk. Where a source is relevant, each factor needs analysis of its
    expected effects, including a reasoned finding of absence where appropriate. -/
structure VulnerabilityEffectAssessment where
  riskRelevantToProject : Bool
  expectedEffects : AmendedEnvironmentalFactor → OriginalEffectWork

/-- Art. 3(1)-(2) and Art. 1(2)(g)(iii)-(iv): substantive examination of
    significant effects. The three tasks represented by OriginalEffectWork are
    common to the original and amended texts. A reasoned finding of no
    significant effect can satisfy the tasks for a factor and pathway. The
    protected biodiversity finding records particular attention to species and
    habitats protected under both the Habitats and Birds Directives. -/
structure AmendedAuthorityAssessment where
  direct : AmendedEnvironmentalFactor → OriginalEffectWork
  indirect : AmendedEnvironmentalFactor → OriginalEffectWork
  majorAccident : VulnerabilityEffectAssessment
  disaster : VulnerabilityEffectAssessment
  appropriateToIndividualCase : Bool
  particularAttentionToProtectedSpeciesAndHabitats : Bool
  authorityExaminedEffects : Bool

/-- Art. 3(1)-(2): the case-specific examination must cover direct and indirect
    effects, including interactions and expected effects from vulnerability
    to each relevant type of risk. -/
def AmendedAuthorityAssessment.safeguardsMet (record : AmendedAuthorityAssessment) : Bool :=
  let factors : List AmendedEnvironmentalFactor :=
    [.population, .humanHealth, .biodiversity, .land, .soil, .water, .air, .climate,
     .materialAssets, .culturalHeritage, .landscape, .interactions]
  record.appropriateToIndividualCase &&
    record.particularAttentionToProtectedSpeciesAndHabitats &&
    record.authorityExaminedEffects &&
    factors.all (fun factor =>
      (record.direct factor).complete && (record.indirect factor).complete &&
      (!record.majorAccident.riskRelevantToProject ||
        (record.majorAccident.expectedEffects factor).complete) &&
      (!record.disaster.riskRelevantToProject ||
        (record.disaster.expectedEffects factor).complete))

/-- Arts. 1(2)(g)(iii)-(iv) and 3(1), C-50/09, paras. 37-41 on the
    corresponding original duty: a developer's report alone cannot establish
    that the competent authority examined the significant effects. -/
theorem missingAmendedAuthorityExaminationFails (record : AmendedAuthorityAssessment)
    (h : record.authorityExaminedEffects = false) : record.safeguardsMet = false := by
  simp [AmendedAuthorityAssessment.safeguardsMet, h]

/-- Original Art. 5(1), (3) and Annex IV(1)-(8): the minimum developer-information
    headings and the additional Annex IV detail. The effects headings include the
    applicable effect types specified in the note to Annex IV(4). -/
inductive OriginalReportItem where
  | projectSiteDesignAndSize | avoidReduceAndWherePossibleRemedy
  | dataForIdentifyingAndAssessingMainEffects | mainAlternativesStudiedAndReasons
  | nonTechnicalSummary
  | wholeProjectPhysicalCharacteristicsAndLandUse | productionProcesses
  | expectedResiduesAndEmissions | affectedEnvironmentalAspects
  | likelySignificantEffectsOfExistence | likelySignificantEffectsOfResourceUse
  | likelySignificantEffectsOfPollutionNuisancesAndWaste
  | forecastingMethods | nonTechnicalSummaryOfAnnexIVInformation | compilationDifficulties
  deriving DecidableEq, Repr

/-- Original Art. 5(1), (3) and Annex IV: require the statutory minimum and the
    additional Annex IV material that is both relevant and reasonably compilable.
    The lists encode independent findings under Art. 5(1)(a)-(b) and information
    actually supplied. Individual headings are evidence at the described level. -/
def originalReportHeadingsCovered
    (relevant reasonablyCompilable supplied : List OriginalReportItem) : Bool :=
  let minimum : List OriginalReportItem :=
    [.projectSiteDesignAndSize, .avoidReduceAndWherePossibleRemedy,
     .dataForIdentifyingAndAssessingMainEffects, .mainAlternativesStudiedAndReasons,
     .nonTechnicalSummary]
  let additional := relevant.filter (fun item => reasonablyCompilable.contains item)
  allPresent (minimum ++ additional) supplied

/-- Original Art. 1(4), C-411/17, paras. 104-110: findings on a specific
    legislative act and the legislative process as a whole. Further decisions
    that are necessary to entitle the developer to proceed prevent the exclusion. -/
structure OriginalLegislativeConsent where
  specificLegislativeAct : Bool := false
  actEntitlesDeveloperToProceed : Bool := false
  relevantProjectDetailsConsideredAndDefinitivelyAdopted : Bool := false
  furtherDecisionsNeededToEntitleDeveloperToProceed : Bool := false
  directiveObjectivesAchievedThroughLegislativeProcess : Bool := false
  wholeProjectInformationBeforeAdoption : List OriginalReportItem := []

/-- Original Art. 1(4) and Art. 5(3), C-411/17, paras. 104-114: the act must
    itself authorise the project in sufficient detail. The legislative process
    must also achieve the objectives of the Directive. The legislature must
    have at least the original Art. 5(3) information for the whole project,
    including any inextricably linked work that must be assessed at that stage.
    The amended Art. 2(5) consultation waiver is a different procedure. -/
def OriginalLegislativeConsent.exclusionApplies (record : OriginalLegislativeConsent) : Bool :=
  record.specificLegislativeAct &&
    record.actEntitlesDeveloperToProceed &&
    record.relevantProjectDetailsConsideredAndDefinitivelyAdopted &&
    !record.furtherDecisionsNeededToEntitleDeveloperToProceed &&
    record.directiveObjectivesAchievedThroughLegislativeProcess &&
    originalReportHeadingsCovered [] [] record.wholeProjectInformationBeforeAdoption

/-- Original Art. 1(4), C-411/17, paras. 107 and 113: a legislative decision
    alone cannot establish the exclusion when a further decision is needed to
    entitle the developer to proceed. -/
theorem legislativeStepNeedsFurtherConsent (record : OriginalLegislativeConsent)
    (h : record.furtherDecisionsNeededToEntitleDeveloperToProceed = true) :
    record.exclusionApplies = false := by
  simp [OriginalLegislativeConsent.exclusionApplies, h]

/-- Original Art. 5(1)-(4): information and scoping for a project subject to
    assessment. Supplementary information is considered when a requirement has
    actually been made, independently of any earlier opinion. -/
structure OriginalReportRecord where
  relevantAnnexIV : List OriginalReportItem := []
  reasonablyCompilableAnnexIV : List OriginalReportItem := []
  supplied : List OriginalReportItem := []
  appropriateForm : Bool := false
  requestedOpinionBeforeConsentApplication : Bool := false
  nationalRuleRequiresOpinion : Bool := false
  scopingOpinionIssued : Bool := false
  developerConsultedBeforeOpinion : Bool := false
  article6AuthoritiesConsultedBeforeOpinion : Bool := false
  supplementaryInformationRequired : Bool := false
  supplementaryInformationSupplied : Bool := false
  authorityInformationNecessary : Bool := false
  authorityInformationMadeAvailableToDeveloper : Bool := false

/-- Original Art. 5(1)-(4): check the information, the opinion when required, prior
    consultation when an opinion is issued, and the two independent information
    duties. The parties consulted about the opinion include the developer and the
    authorities specified in Art. 6(1). -/
def OriginalReportRecord.safeguardsMet (record : OriginalReportRecord) : Bool :=
  record.appropriateForm &&
    originalReportHeadingsCovered record.relevantAnnexIV record.reasonablyCompilableAnnexIV
      record.supplied &&
    (!(record.requestedOpinionBeforeConsentApplication || record.nationalRuleRequiresOpinion) ||
      record.scopingOpinionIssued) &&
    (!record.scopingOpinionIssued ||
      (record.developerConsultedBeforeOpinion && record.article6AuthoritiesConsultedBeforeOpinion)) &&
    (!record.supplementaryInformationRequired || record.supplementaryInformationSupplied) &&
    (!record.authorityInformationNecessary || record.authorityInformationMadeAvailableToDeveloper)

/-- Directive 2014/52/EU, Art. 3(2): report the results under original Arts. 3 and 5
    independently when the original version governs. -/
inductive OriginalAssessmentReview where
  | original (authorityAssessmentMet developerInformationMet : Bool)
  | amended
  | unresolvedVersion
  deriving DecidableEq, Repr

/-- Directive 2014/52/EU, Art. 3(2), and original Arts. 3 and 5: use the
    assessment-version trigger, independently of the date on which screening began. -/
def reviewOriginalAssessment (scopingInitiated informationProvided : ProceduralEvent)
    (authority : OriginalAuthorityAssessment) (report : OriginalReportRecord) :
    OriginalAssessmentReview :=
  match assessmentVersion scopingInitiated informationProvided with
  | .original => .original authority.safeguardsMet report.safeguardsMet
  | .amended => .amended
  | .unresolved => .unresolvedVersion

/-- Original Art. 3, C-50/09, paras. 36-41: developer information cannot substitute
    for substantive investigation and analysis by the competent authority. -/
theorem noAuthorityInvestigationFails (record : OriginalAuthorityAssessment)
    (h : record.competentAuthorityInvestigatedAndAnalysedEffects = false) :
    record.safeguardsMet = false := by
  simp [OriginalAuthorityAssessment.safeguardsMet, h]

/-- Original Art. 5(2): giving a scoping opinion does not dispense with a valid
    subsequent requirement to supply information. -/
theorem missingRequiredSupplementFails (record : OriginalReportRecord)
    (hr : record.supplementaryInformationRequired = true)
    (hs : record.supplementaryInformationSupplied = false) :
    record.safeguardsMet = false := by
  simp [OriginalReportRecord.safeguardsMet, hr, hs]


/-! ## Remaining Annex I and Annex II headings -/

/-- Annex I(6)(a)-(f): eligible production in a functionally linked integrated
    industrial installation using chemical conversion. -/
inductive IntegratedChemicalProduct where
  | basicOrganicChemicals | basicInorganicChemicals | phosphorusNitrogenOrPotassiumFertilisers
  | basicPlantHealthProductsOrBiocides | basicPharmaceuticals | explosives

/-- Art. 4(1), Annex I: typed non-nuclear headings. Construct a candidate after establishing
    the qualitative conditions stated in its heading, including the applicable statutory definitions.
    Unknown qualitative conditions belong in the associated finding. A missing measurement is
    unresolved. Quantities are exact and use the units in the constructor documentation.
    Annex I(2)(b) and (3) use the nuclear facts above; point (24) reuses the change facts. -/
inductive NonNuclearAnnexI where
  /-- Annex I(1): Crude-oil refinery, excluding lubricant-only manufacture. -/
  | oilRefinery
  /-- Annex I(1): Gasification or liquefaction of coal or bituminous shale, tonnes per day. -/
  | coalGasification (tonnesPerDay : Option Rat)
  /-- Annex I(2(a)): Thermal power station or other combustion installation, megawatts of heat output. -/
  | thermalGeneration (megawattsThermal : Option Rat)
  /-- Annex I(4(a)): Integrated initial smelting of cast iron or steel. -/
  | initialIronOrSteel
  /-- Annex I(4(b)): Production of non-ferrous crude metals by metallurgical, chemical or electrolytic processes. -/
  | nonFerrousCrudeMetal
  /-- Annex I(5): Asbestos-cement products, annual tonnes of finished products. -/
  | asbestosCement (tonnesPerYear : Option Rat)
  /-- Annex I(5): Friction material, annual tonnes of finished products. -/
  | asbestosFriction (tonnesPerYear : Option Rat)
  /-- Annex I(5): Other asbestos uses, annual tonnes of asbestos used. -/
  | otherAsbestos (tonnesPerYear : Option Rat)
  /-- Annex I(6)(a)-(f): Integrated industrial chemical manufacture within one of the six listed product groups. -/
  | integratedChemicals (product : IntegratedChemicalProduct)
  /-- Annex I(7(a)): Construction of lines for long-distance railway traffic. -/
  | longDistanceRail
  /-- Annex I(7(a)): Construction of an airport, basic runway length in metres. -/
  | airport (runwayMetres : Option Rat)
  /-- Annex I(7(b)): Construction of a motorway or express road as defined by the Annex. -/
  | motorwayOrExpressRoad
  /-- Annex I(7(c)): New road with at least four lanes or widening or realignment from at most two to at least four. -/
  | fourLaneRoad (continuousKilometres : Option Rat)
  /-- Annex I(8(a)): Inland waterways or ports allowing passage of vessels of the stated tonnage. -/
  | inlandWaterwayOrPort (vesselTonnes : Option Rat)
  /-- Annex I(8(b)): Trading ports or land-connected loading or unloading piers outside ports, excluding ferry piers. -/
  | tradingPortOrPier (vesselTonnes : Option Rat)
  /-- Annex I(9): Hazardous waste incineration, D9 chemical treatment or landfill under Directive 2008/98/EC. -/
  | hazardousWasteDisposal
  /-- Annex I(10): Non-hazardous waste incineration or D9 treatment, tonnes per day. -/
  | otherWasteTreatment (tonnesPerDay : Option Rat)
  /-- Annex I(11): Groundwater abstraction or artificial recharge, annual cubic metres. -/
  | groundwater (cubicMetresPerYear : Option Rat)
  /-- Annex I(12(a)): Interbasin transfer to prevent shortages, annual cubic metres, excluding piped drinking water. -/
  | waterTransferForShortage (cubicMetresPerYear : Option Rat)
  /-- Annex I(12(b)): Other interbasin transfers, excluding piped drinking water. -/
  | otherWaterTransfer (averageFlow transferredPerYear : Option Rat)
  /-- Annex I(13): Waste-water treatment, population equivalent under the cited Directive. -/
  | wasteWater (populationEquivalent : Option Rat)
  /-- Annex I(14): Commercial petroleum extraction, tonnes per day. -/
  | petroleumExtraction (tonnesPerDay : Option Rat)
  /-- Annex I(14): Commercial gas extraction, cubic metres per day. -/
  | naturalGasExtraction (cubicMetresPerDay : Option Rat)
  /-- Annex I(15): Permanent storage or retention, new or additional cubic metres. -/
  | waterRetention (cubicMetres : Option Rat)
  /-- Annex I(16)(a)-(b): Gas, oil, chemicals or CO2 for geological storage, with associated booster stations where applicable. -/
  | pipeline (diameterMillimetres lengthKilometres : Option Rat)
  /-- Annex I(17(a)): Intensive rearing of broilers, places. -/
  | broilers (places : Option Rat)
  /-- Annex I(17(a)): Intensive rearing of hens, places. -/
  | hens (places : Option Rat)
  /-- Annex I(17(b)): Intensive rearing of production pigs over 30 kg, places. -/
  | productionPigs (places : Option Rat)
  /-- Annex I(17(c)): Intensive rearing of sows, places. -/
  | sows (places : Option Rat)
  /-- Annex I(18(a)): Industrial pulp from timber or similar fibrous materials. -/
  | pulp
  /-- Annex I(18(b)): Industrial paper and board, tonnes per day. -/
  | paperAndBoard (tonnesPerDay : Option Rat)
  /-- Annex I(19): Quarry or open-cast mine, site hectares. -/
  | quarryOrOpenCastMine (hectares : Option Rat)
  /-- Annex I(19): Peat extraction, site hectares. -/
  | peatExtraction (hectares : Option Rat)
  /-- Annex I(20): Construction of overhead power lines, kV and km. -/
  | overheadPowerLine (kilovolts lengthKilometres : Option Rat)
  /-- Annex I(21): Petroleum, petrochemical or chemical product storage, tonnes of capacity. -/
  | productStorage (capacityTonnes : Option Rat)
  /-- Annex I(22): CO2 storage site pursuant to Directive 2009/31/EC. -/
  | geologicalCO2Storage
  /-- Annex I(23): Capture for geological storage pursuant to Directive 2009/31/EC. -/
  | carbonCapture (sourceInAnnexI : Finding) (captureTonnesPerYear : Option Rat)

/-- Check an exact measured threshold. Absence of the measurement leaves it unresolved. -/
private def bounded (limit : Rat) (value : Option Rat) (inclusive : Bool) : Finding :=
  checkFact value (fun x => if inclusive then decide (limit ≤ x) else decide (limit < x))

/-- Art. 4(1), Annex I(1)-(23): thresholds for the qualifying project heading.
    The second water-transfer test uses a strict 5 percent share without rounding. -/
def NonNuclearAnnexI.threshold : NonNuclearAnnexI → Finding
  | .oilRefinery => .yes
  | .coalGasification tonnesPerDay => bounded 500 tonnesPerDay true
  | .thermalGeneration megawattsThermal => bounded 300 megawattsThermal true
  | .initialIronOrSteel => .yes
  | .nonFerrousCrudeMetal => .yes
  | .asbestosCement tonnesPerYear => bounded 20000 tonnesPerYear false
  | .asbestosFriction tonnesPerYear => bounded 50 tonnesPerYear false
  | .otherAsbestos tonnesPerYear => bounded 200 tonnesPerYear false
  | .integratedChemicals _ => .yes
  | .longDistanceRail => .yes
  | .airport runwayMetres => bounded 2100 runwayMetres true
  | .motorwayOrExpressRoad => .yes
  | .fourLaneRoad continuousKilometres => bounded 10 continuousKilometres true
  | .inlandWaterwayOrPort vesselTonnes => bounded 1350 vesselTonnes false
  | .tradingPortOrPier vesselTonnes => bounded 1350 vesselTonnes false
  | .hazardousWasteDisposal => .yes
  | .otherWasteTreatment tonnesPerDay => bounded 100 tonnesPerDay false
  | .groundwater cubicMetresPerYear => bounded 10000000 cubicMetresPerYear true
  | .waterTransferForShortage cubicMetresPerYear => bounded 100000000 cubicMetresPerYear false
  | .otherWaterTransfer averageFlow transferredPerYear => (bounded 2000000000 averageFlow false).and (match averageFlow, transferredPerYear with
      | some flow, some transfer => checkFact (some transfer) (fun t => decide (flow < 20 * t))
      | _, _ => .unknown)
  | .wasteWater populationEquivalent => bounded 150000 populationEquivalent false
  | .petroleumExtraction tonnesPerDay => bounded 500 tonnesPerDay false
  | .naturalGasExtraction cubicMetresPerDay => bounded 500000 cubicMetresPerDay false
  | .waterRetention cubicMetres => bounded 10000000 cubicMetres false
  | .pipeline diameterMillimetres lengthKilometres => (bounded 800 diameterMillimetres false).and (bounded 40 lengthKilometres false)
  | .broilers places => bounded 85000 places false
  | .hens places => bounded 60000 places false
  | .productionPigs places => bounded 3000 places false
  | .sows places => bounded 900 places false
  | .pulp => .yes
  | .paperAndBoard tonnesPerDay => bounded 200 tonnesPerDay false
  | .quarryOrOpenCastMine hectares => bounded 25 hectares false
  | .peatExtraction hectares => bounded 150 hectares false
  | .overheadPowerLine kilovolts lengthKilometres => (bounded 220 kilovolts true).and (bounded 15 lengthKilometres false)
  | .productStorage capacityTonnes => bounded 200000 capacityTonnes true
  | .geologicalCO2Storage => .yes
  | .carbonCapture sourceInAnnexI captureTonnesPerYear => sourceInAnnexI.or (bounded 1500000 captureTonnesPerYear true)

/-- Art. 4(2), Annex II(1)-(12): one constructor for each lettered heading (or sole
    heading). Findings are legal classifications and include the qualifiers within each
    numbered heading. In particular the deep drilling heading excludes soil stability
    investigation and coastal works exclude maintenance and reconstruction. Annex II(13)
    uses the change and pilot provisions above. A finding here does not replace screening. -/
inductive AnnexIIHeading where
  /-- Annex II(1(a)): rural land restructuring. -/
  | ruralLandRestructuring
  /-- Annex II(1(b)): uncultivated land for intensive agriculture. -/
  | uncultivatedLandForIntensiveAgriculture
  /-- Annex II(1(c)): agricultural water management. -/
  | agriculturalWaterManagement
  /-- Annex II(1(d)): afforestation or land use deforestation. -/
  | afforestationOrLandUseDeforestation
  /-- Annex II(1(e)): intensive livestock. -/
  | intensiveLivestock
  /-- Annex II(1(f)): intensive fish farming. -/
  | intensiveFishFarming
  /-- Annex II(1(g)): sea reclamation. -/
  | seaReclamation
  /-- Annex II(2(a)): quarries open cast mines and peat. -/
  | quarriesOpenCastMinesAndPeat
  /-- Annex II(2(b)): underground mining. -/
  | undergroundMining
  /-- Annex II(2(c)): marine or fluvial dredging. -/
  | marineOrFluvialDredging
  /-- Annex II(2(d)): Deep drilling, including geothermal, nuclear waste storage and water supply; soil stability investigations excluded. -/
  | deepDrilling
  /-- Annex II(2(e)): Industrial surface extraction of coal, petroleum, natural gas, ores and bituminous shale. -/
  | surfaceIndustrialExtraction
  /-- Annex II(3(a)): electricity steam and hot water. -/
  | electricitySteamAndHotWater
  /-- Annex II(3(b)): gas steam hot water transport and overhead transmission. -/
  | gasSteamHotWaterTransportAndOverheadTransmission
  /-- Annex II(3(c)): surface natural gas storage. -/
  | surfaceNaturalGasStorage
  /-- Annex II(3(d)): underground combustible gas storage. -/
  | undergroundCombustibleGasStorage
  /-- Annex II(3(e)): surface fossil fuel storage. -/
  | surfaceFossilFuelStorage
  /-- Annex II(3(f)): industrial briquetting. -/
  | industrialBriquetting
  /-- Annex II(3(g)): radioactive waste processing and storage. -/
  | radioactiveWasteProcessingAndStorage
  /-- Annex II(3(h)): hydroelectric energy. -/
  | hydroelectricEnergy
  /-- Annex II(3(i)): wind farms. -/
  | windFarms
  /-- Annex II(3(j)): CO2 capture for geological storage under Directive 2009/31/EC, from installations outside Annex I. -/
  | carbonCapture
  /-- Annex II(4(a)): pig iron and steel. -/
  | pigIronAndSteel
  /-- Annex II(4(b)): Hot-rolling mills, hammer smithies and application of protective fused metal coats. -/
  | ferrousMetalProcessing
  /-- Annex II(4(c)): ferrous foundries. -/
  | ferrousFoundries
  /-- Annex II(4(d)): Smelting or alloying non-ferrous metals, excluding precious metals, including recovered products. -/
  | nonFerrousMetalSmelting
  /-- Annex II(4(e)): metal and plastic surface treatment. -/
  | metalAndPlasticSurfaceTreatment
  /-- Annex II(4(f)): motor vehicle and engine manufacture. -/
  | motorVehicleAndEngineManufacture
  /-- Annex II(4(g)): shipyards. -/
  | shipyards
  /-- Annex II(4(h)): aircraft construction and repair. -/
  | aircraftConstructionAndRepair
  /-- Annex II(4(i)): railway equipment. -/
  | railwayEquipment
  /-- Annex II(4(j)): explosive swaging. -/
  | explosiveSwaging
  /-- Annex II(4(k)): Roasting and sintering of metallic ores. -/
  | metalOreRoastingAndSintering
  /-- Annex II(5(a)): coke ovens. -/
  | cokeOvens
  /-- Annex II(5(b)): cement. -/
  | cement
  /-- Annex II(5(c)): asbestos. -/
  | asbestos
  /-- Annex II(5(d)): glass. -/
  | glass
  /-- Annex II(5(e)): mineral smelting and fibres. -/
  | mineralSmeltingAndFibres
  /-- Annex II(5(f)): ceramic firing. -/
  | ceramicFiring
  /-- Annex II(6(a)): intermediate and chemical products. -/
  | intermediateAndChemicalProducts
  /-- Annex II(6(b)): Production of pesticides, pharmaceuticals, paint and varnishes, elastomers or peroxides. -/
  | pesticidesPharmaceuticalsPaintsAndOtherListedProducts
  /-- Annex II(6(c)): petroleum petrochemical and chemical storage. -/
  | petroleumPetrochemicalAndChemicalStorage
  /-- Annex II(7(a)): vegetable and animal oils. -/
  | vegetableAndAnimalOils
  /-- Annex II(7(b)): packing and canning. -/
  | packingAndCanning
  /-- Annex II(7(c)): dairy. -/
  | dairy
  /-- Annex II(7(d)): brewing and malting. -/
  | brewingAndMalting
  /-- Annex II(7(e)): confectionery and syrup. -/
  | confectioneryAndSyrup
  /-- Annex II(7(f)): slaughterhouses. -/
  | slaughterhouses
  /-- Annex II(7(g)): industrial starch. -/
  | industrialStarch
  /-- Annex II(7(h)): fish meal and oil. -/
  | fishMealAndOil
  /-- Annex II(7(i)): sugar. -/
  | sugar
  /-- Annex II(8(a)): paper and board. -/
  | paperAndBoard
  /-- Annex II(8(b)): fibre and textile pretreatment or dyeing. -/
  | fibreAndTextilePretreatmentOrDyeing
  /-- Annex II(8(c)): hide and skin tanning. -/
  | hideAndSkinTanning
  /-- Annex II(8(d)): cellulose. -/
  | cellulose
  /-- Annex II(9): elastomer based products. -/
  | elastomerBasedProducts
  /-- Annex II(10(a)): industrial estates. -/
  | industrialEstates
  /-- Annex II(10(b)): Urban development, including shopping centres and car parks. -/
  | urbanDevelopment
  /-- Annex II(10(c)): rail and intermodal facilities. -/
  | railAndIntermodalFacilities
  /-- Annex II(10(d)): airfields. -/
  | airfields
  /-- Annex II(10(e)): roads harbours and ports. -/
  | roadsHarboursAndPorts
  /-- Annex II(10(f)): inland waterways canalisation and flood relief. -/
  | inlandWaterwaysCanalisationAndFloodRelief
  /-- Annex II(10(g)): dams and long term water storage. -/
  | damsAndLongTermWaterStorage
  /-- Annex II(10(h)): Tramways, elevated or underground railways, suspended lines or similar systems used mainly or solely for passengers. -/
  | passengerTrackSystems
  /-- Annex II(10(i)): oil gas and carbon dioxide pipelines. -/
  | oilGasAndCarbonDioxidePipelines
  /-- Annex II(10(j)): long distance aqueducts. -/
  | longDistanceAqueducts
  /-- Annex II(10(k)): Coastal erosion works or maritime works able to alter the coast, excluding maintenance and reconstruction. -/
  | coastalAndMaritimeWorks
  /-- Annex II(10(l)): groundwater. -/
  | groundwater
  /-- Annex II(10(m)): interbasin water transfer. -/
  | interbasinWaterTransfer
  /-- Annex II(11(a)): motor racing and testing. -/
  | motorRacingAndTesting
  /-- Annex II(11(b)): waste disposal. -/
  | wasteDisposal
  /-- Annex II(11(c)): waste water treatment. -/
  | wasteWaterTreatment
  /-- Annex II(11(d)): sludge deposits. -/
  | sludgeDeposits
  /-- Annex II(11(e)): scrap iron storage. -/
  | scrapIronStorage
  /-- Annex II(11(f)): engine turbine or reactor test benches. -/
  | engineTurbineOrReactorTestBenches
  /-- Annex II(11(g)): artificial mineral fibres. -/
  | artificialMineralFibres
  /-- Annex II(11(h)): explosive recovery or destruction. -/
  | explosiveRecoveryOrDestruction
  /-- Annex II(11(i)): knackers yards. -/
  | knackersYards
  /-- Annex II(12(a)): Ski runs, lifts, cable cars and associated developments. -/
  | skiFacilities
  /-- Annex II(12(b)): marinas. -/
  | marinas
  /-- Annex II(12(c)): Holiday villages or hotel complexes outside urban areas and associated developments. -/
  | holidayVillagesAndHotelComplexes
  /-- Annex II(12(d)): permanent campsites. -/
  | permanentCampsites
  /-- Annex II(12(e)): theme parks. -/
  | themeParks
  deriving DecidableEq, Repr

private def collectFindings (complete : Bool) (findings : List Finding) : Finding :=
  findings.foldr Finding.or (if complete then .no else .unknown)

/-- Art. 4(1)-(2), Annex I(24) and Annex II(13): combined classification.
    Pair each Annex I candidate with the legal finding on its qualitative conditions.
    The completeness flags establish whether the records exhaust the possible headings.
    The Annex II records are for headings (1)-(12); they can include nuclear headings
    using the corresponding findings from NuclearFacts. NuclearFacts supplies the
    Annex I nuclear headings plus the general change and pilot inputs. -/
def projectAnnexRoute (facts : NuclearFacts)
    (annexICandidates : List (NonNuclearAnnexI × Finding))
    (annexIICandidates : List (AnnexIIHeading × Finding))
    (annexIInventoryComplete annexIIInventoryComplete : Bool) : AnnexRoute :=
  let annexI := facts.annexI.or (collectFindings annexIInventoryComplete
    (annexICandidates.map fun (heading, qualification) => qualification.and heading.threshold))
  let annexII := (facts.change.annexII13a .no).or
    (collectFindings annexIIInventoryComplete (annexIICandidates.map Prod.snd))
  annexRouteOf annexI facts.pilot.qualifies annexII

/-- Annex I(20): a line of exactly 15 km remains below the length threshold at any voltage. -/
theorem powerLineAtFifteenKm (voltage : Option Rat) :
    (NonNuclearAnnexI.overheadPowerLine voltage (some 15)).threshold = .no := by
  change (bounded 220 voltage true).and .no = .no
  cases bounded 220 voltage true <;> rfl

/-! ## Objectivity, confidentiality and penalties -/

/-- Art. 9a: findings for the competent authority exercising the Directive's duties. -/
structure AuthorityObjectivity where
  performsDutiesObjectively : Finding := .unknown
  freeOfConflictsOfInterest : Finding := .unknown
  authorityIsDeveloper : Finding := .unknown
  conflictingFunctionsAppropriatelySeparated : Finding := .unknown

/-- Art. 9a: the general duties are cumulative. If the authority is also the
    developer, appropriate separation of conflicting functions is an additional minimum. -/
def AuthorityObjectivity.safeguardsMet (a : AuthorityObjectivity) : Finding :=
  a.performsDutiesObjectively.and (a.freeOfConflictsOfInterest.and
    (a.authorityIsDeveloper.neg.or a.conflictingFunctionsAppropriatelySeparated))

/-- Art. 9a: an authority acting as developer cannot rely on general assurances
    of objectivity when appropriate functional separation is ruled out. -/
theorem developerAuthorityWithoutSeparation (a : AuthorityObjectivity)
    (developer : a.authorityIsDeveloper = .yes)
    (separation : a.conflictingFunctionsAppropriatelySeparated = .no) :
    a.safeguardsMet = .no := by
  cases h₁ : a.performsDutiesObjectively <;> cases h₂ : a.freeOfConflictsOfInterest <;>
    simp [AuthorityObjectivity.safeguardsMet, developer, separation, Finding.and, Finding.neg,
      Finding.or, h₁, h₂]

/-- Art. 10: scope of a communication involving information covered by the Directive.
    Both legs of an Art. 7 exchange are distinguished from ordinary domestic handling. -/
inductive InformationExchange where
  | domestic | transmissionUnderArt7 | receiptUnderArt7
  deriving DecidableEq, Repr

/-- Original Art. 10: select the established limitation. Both legs of an Art. 7
    exchange use the project State's limitations. This states only the rule in
    Art. 10 and does not resolve obligations under other Union legislation. -/
def originalInformationRestrictionApplies (exchange : InformationExchange)
    (domesticLimitation projectStateLimitation : Finding) : Finding :=
  match exchange with
  | .domestic => domesticLimitation
  | .transmissionUnderArt7 | .receiptUnderArt7 => projectStateLimitation

/-- Art. 10: apply established confidentiality or public-interest limitations, including
    commercial and industrial confidentiality and intellectual property. In Art. 7 exchanges
    use the limitations of the project State for transmission and receipt. The effect of
    Directive 2003/4/EC on applying the limitation is an independent legal finding.
    A negative result means Art. 10 does not require the restriction on the supplied facts. -/
def informationRestrictionApplies (exchange : InformationExchange)
    (domesticLimitation projectStateLimitation compatibleWithDirective2003_4 : Finding) :
    Finding :=
  (originalInformationRestrictionApplies exchange domesticLimitation projectStateLimitation).and
    compatibleWithDirective2003_4

/-- Art. 10: sending and receiving within Art. 7 are subject to the same source
    of limitations, even if the two States' own rules differ. -/
theorem transboundaryTransmissionAndReceiptAgree (domestic origin access : Finding) :
    informationRestrictionApplies .transmissionUnderArt7 domestic origin access =
    informationRestrictionApplies .receiptUnderArt7 domestic origin access := by
  rfl

/-! ## Original consultation, decision and review -/

/-- Art. 6(2)(a)-(g), unchanged from the original text: matters covered by the public notice. The
    notice about Art. 7 is required when that article applies. -/
inductive OriginalPublicNoticeItem where
  | applicationForDevelopmentConsent | assessmentProcedure | applicabilityOfArt7
  | competentAuthoritiesContactsAndResponseSchedule | possibleOrDraftDecision
  | availabilityOfArticle5Information | informationAccessTimesPlacesAndMeans
  | publicParticipationArrangements
  deriving DecidableEq, Repr

/-- Original and amended Art. 6(2)(a)-(g): the common mandatory notice
    content plus the conditionally required Art. 7 notice. -/
def consultationNoticeContentComplete
    (items : List OriginalPublicNoticeItem) (article7Applies : Bool) : Bool :=
  let required : List OriginalPublicNoticeItem :=
    [.applicationForDevelopmentConsent, .assessmentProcedure,
     .competentAuthoritiesContactsAndResponseSchedule, .possibleOrDraftDecision,
     .availabilityOfArticle5Information, .informationAccessTimesPlacesAndMeans,
     .publicParticipationArrangements]
  allPresent required items && (!article7Applies || items.contains .applicabilityOfArt7)

/-- Original Art. 6(1)-(6): evidence of the domestic procedure for a project
    subject to ordinary consultation. The information duties in paragraph 3(b)-(c)
    are evaluated under the applicable national law and Directive 2003/4/EC. -/
structure OriginalDomesticConsultation where
  designatedAuthoritiesCanCommentOnInformationAndApplication : Bool := false
  article5InformationForwardedToAuthorities : Bool := false
  publicInformedEarlyByAppropriateMeans : Bool := false
  publicNoticeItems : List OriginalPublicNoticeItem := []
  article5InformationAvailableToPublicConcerned : Bool := false
  mainReportsAndAdviceAvailableAsRequired : Bool := false
  laterDecisionRelevantInformationAvailableAsRequired : Bool := false
  informationAvailableWithinReasonableTime : Bool := false
  effectiveParticipationWithOptionsOpenAndBeforeDecision : Bool := false
  nationalNotificationAndConsultationArrangementsFollowed : Bool := false
  reasonableTimeToInformPrepareAndParticipate : Bool := false

/-- Original Art. 6(1)-(6): duties to inform, give access and consult. Dates are
    tested against the original reasonable-time requirement. The amended edition's
    electronic access duty and fixed 30-day minimum are separate. -/
def OriginalDomesticConsultation.safeguardsMet
    (record : OriginalDomesticConsultation) (article7Applies : Bool) : Bool :=
  record.designatedAuthoritiesCanCommentOnInformationAndApplication &&
    record.article5InformationForwardedToAuthorities &&
    record.publicInformedEarlyByAppropriateMeans &&
    consultationNoticeContentComplete record.publicNoticeItems article7Applies &&
    record.article5InformationAvailableToPublicConcerned &&
    record.mainReportsAndAdviceAvailableAsRequired &&
    record.laterDecisionRelevantInformationAvailableAsRequired &&
    record.informationAvailableWithinReasonableTime &&
    record.effectiveParticipationWithOptionsOpenAndBeforeDecision &&
    record.nationalNotificationAndConsultationArrangementsFollowed &&
    record.reasonableTimeToInformPrepareAndParticipate

/-! ## Amended consultation and transboundary arrangements -/

/-- Amended Art. 6(5): electronic access to the relevant information is ensured
    through a central portal or easily accessible points of access. -/
inductive ConsultationAccessRoute where
  | centralPortal | easilyAccessiblePoints | unavailable
  deriving DecidableEq, Repr

/-- Amended Art. 6(1)-(7): domestic records, supplementing the shared notice
    and consultation checks with access to the information listed in Art. 6(3)
    and the detailed arrangements required by the amended text. -/
structure AmendedDomesticConsultation where
  procedure : DomesticConsultation := {}
  environmentalLocalAndRegionalCompetencesConsideredForDesignation : Bool := false
  alternativeProcedureRelevantToAuthorityConsultation : Bool := false
  alternativeProcedureTakenIntoAccountInAuthorityConsultation : Bool := false
  nationalAuthorityConsultationArrangementsFollowed : Bool := false
  publicNoticeItems : List OriginalPublicNoticeItem := []
  article5InformationAvailableToPublicConcerned : Bool := false
  mainReportsAndAdviceAvailableAsRequiredByNationalLaw : Bool := false
  laterDecisionRelevantInformationAvailableAsRequiredByDirective2003_4 : Bool := false
  informationAvailableWithinReasonableTime : Bool := false
  accessRoute : ConsultationAccessRoute := .unavailable
  accessAtAppropriateAdministrativeLevel : Bool := false
  nationalPublicNotificationAndConsultationArrangementsFollowed : Bool := false

/-- Amended Art. 6(1)-(7), Art. 2(5): consultation with designated authorities
    remains mandatory when a valid waiver covers ordinary domestic public
    consultation. Otherwise check the public notice, information access and the
    separate minimum period for consultation on the assessment report. -/
def AmendedDomesticConsultation.safeguardsMet (record : AmendedDomesticConsultation)
    (waiver : LegislativeWaiver) (article7Applies : Bool) : Bool :=
  record.procedure.safeguardsMet waiver &&
    record.environmentalLocalAndRegionalCompetencesConsideredForDesignation &&
    record.nationalAuthorityConsultationArrangementsFollowed &&
    (!record.alternativeProcedureRelevantToAuthorityConsultation ||
      record.alternativeProcedureTakenIntoAccountInAuthorityConsultation) &&
    (waiver.applies ||
      (consultationNoticeContentComplete record.publicNoticeItems article7Applies &&
        record.article5InformationAvailableToPublicConcerned &&
        record.mainReportsAndAdviceAvailableAsRequiredByNationalLaw &&
        record.laterDecisionRelevantInformationAvailableAsRequiredByDirective2003_4 &&
        record.informationAvailableWithinReasonableTime &&
        record.accessRoute != .unavailable &&
        record.accessAtAppropriateAdministrativeLevel &&
        record.nationalPublicNotificationAndConsultationArrangementsFollowed))

/-- Amended Art. 7(1)-(5): one potentially affected State. The additional record
    separates the reasonable time for access to information from the reasonable
    time for forwarding views to the competent authority of the project State. -/
structure AmendedTransboundaryConsultation where
  facts : TransboundaryFacts := {}
  procedure : TransboundaryConsultation := {}
  affectedStateAuthoritiesAndPublicReceivedAccessWithinReasonableTime : Bool := false
  viewsCouldBeForwardedToProjectAuthorityWithinReasonableTime : Bool := false
  consultationViaJointBody : Bool := false
  jointBodyAppropriate : Bool := false
  arrangementsAndPeriodsBasedOnArticle6_5To7 : Bool := false

/-- Amended Art. 7(1)-(5): check the common notification and participation
    safeguards and the amended arrangements. Those arrangements must be based
    on Art. 6(5)-(7); the 30-day rule concerns consultation on the EIA report,
    not every distinct exchange between Member States. -/
def AmendedTransboundaryConsultation.safeguardsMet (record : AmendedTransboundaryConsultation) :
    Bool :=
  record.procedure.safeguardsMet record.facts &&
    (record.facts.notificationRequired != .yes ||
      (record.arrangementsAndPeriodsBasedOnArticle6_5To7 &&
        (record.procedure.participation != .yes ||
          (record.affectedStateAuthoritiesAndPublicReceivedAccessWithinReasonableTime &&
            record.viewsCouldBeForwardedToProjectAuthorityWithinReasonableTime &&
            (!record.consultationViaJointBody || record.jointBodyAppropriate)))))

/-- Amended Arts. 2(5), 6 and 7: domestic consultation and the cross-border
    procedure are checked together. The caller represents all potentially
    affected States and qualifying requests. -/
def amendedConsultationSafeguardsMet (domestic : AmendedDomesticConsultation)
    (waiver : LegislativeWaiver) (otherStates : List AmendedTransboundaryConsultation) : Bool :=
  let article7Applies := otherStates.any (fun state => state.facts.notificationRequired == .yes)
  domestic.safeguardsMet waiver article7Applies &&
    otherStates.all AmendedTransboundaryConsultation.safeguardsMet

/-- Amended Arts. 2(4) and 7: an exceptional exemption does not discharge
    applicable transboundary duties. -/
def amendedExceptionalRouteSafeguardsMet (route : AssessmentRoute)
    (otherStates : List AmendedTransboundaryConsultation) : Bool :=
  route == .exemptUnderArt2_4 && otherStates.all AmendedTransboundaryConsultation.safeguardsMet

/-- Art. 9(2), unchanged from the original text: notification and forwarding to one consulted State,
    followed by availability to the public concerned there. -/
structure OriginalConsultedStateDisclosure where
  informedAndArticle9InformationForwarded : Bool
  appropriatelyAvailableToPublicConcerned : Bool

/-- Art. 9(2): notification and forwarding must be followed by appropriate
    availability to the public concerned in the consulted State. -/
def OriginalConsultedStateDisclosure.complete (state : OriginalConsultedStateDisclosure) : Bool :=
  state.informedAndArticle9InformationForwarded && state.appropriatelyAvailableToPublicConcerned

/-- Amended Art. 9(1)(a)-(b): decision information provided to the public and
    to the designated authorities. Each item is a separate finding of actual
    disclosure of the indicated content. -/
inductive AmendedDecisionInformation where
  | decisionContentAndAnyConditions | mainReasonsAndConsiderations | publicParticipationProcess
  | consultationResultsAndArticle5To7InformationSummary
  | howResultsAndInformationIncorporatedOrAddressed | howAffectedStateCommentsAddressed
  deriving DecidableEq, Repr

/-- Amended Art. 9(1)-(2): evidence of notice and disclosure after either a
    grant or refusal. Each consulted State is represented in the list. -/
structure AmendedDecisionDisclosure where
  publicPromptlyInformed : Bool := false
  designatedAuthoritiesPromptlyInformed : Bool := false
  nationalNotificationProceduresFollowed : Bool := false
  publicInformation : List AmendedDecisionInformation := []
  designatedAuthoritiesInformation : List AmendedDecisionInformation := []
  commentsFromAffectedStateReceived : Bool := false
  alternativeProcedureDecisionRelevant : Bool := false
  alternativeProcedureDecisionTakenIntoAccount : Bool := false
  consultedStates : List OriginalConsultedStateDisclosure := []

/-- Amended Art. 9(1)-(2): both recipients must have the minimum information,
    including how results were addressed and, if received, how affected-State
    comments were addressed. Relevant alternative-procedure decisions must be
    taken into account, and the onward duties apply to each consulted State. -/
def AmendedDecisionDisclosure.safeguardsMet (record : AmendedDecisionDisclosure) : Bool :=
  let minimum : List AmendedDecisionInformation :=
    [.decisionContentAndAnyConditions, .mainReasonsAndConsiderations, .publicParticipationProcess,
     .consultationResultsAndArticle5To7InformationSummary, .howResultsAndInformationIncorporatedOrAddressed]
  let required := if record.commentsFromAffectedStateReceived then
    .howAffectedStateCommentsAddressed :: minimum else minimum
  record.publicPromptlyInformed && record.designatedAuthoritiesPromptlyInformed &&
    record.nationalNotificationProceduresFollowed &&
    allPresent required record.publicInformation &&
    allPresent required record.designatedAuthoritiesInformation &&
    (!record.alternativeProcedureDecisionRelevant || record.alternativeProcedureDecisionTakenIntoAccount) &&
    record.consultedStates.all OriginalConsultedStateDisclosure.complete

/-- Original Art. 9(1)-(2): disclosure after a grant or refusal. The supplied
    list must represent every State consulted under Art. 7. -/
structure OriginalDecisionDisclosure where
  publicInformedUnderAppropriateProcedures : Bool := false
  decisionContentAndAnyConditionsAvailable : Bool := false
  concernsAndOpinionsOfPublicConcernedExamined : Bool := false
  mainReasonsConsiderationsAndParticipationProcessAvailable : Bool := false
  descriptionOfMainMitigationMeasuresNecessary : Bool := false
  descriptionOfMainMitigationMeasuresAvailable : Bool := false
  consultedStates : List OriginalConsultedStateDisclosure := []

/-- Original Art. 9(1)-(2): the public disclosure includes the mitigation
    description where necessary, and the notification duties apply for each
    consulted State. -/
def OriginalDecisionDisclosure.safeguardsMet (record : OriginalDecisionDisclosure) : Bool :=
  record.publicInformedUnderAppropriateProcedures &&
    record.decisionContentAndAnyConditionsAvailable &&
    record.concernsAndOpinionsOfPublicConcernedExamined &&
    record.mainReasonsConsiderationsAndParticipationProcessAvailable &&
    (!record.descriptionOfMainMitigationMeasuresNecessary ||
      record.descriptionOfMainMitigationMeasuresAvailable) &&
    record.consultedStates.all OriginalConsultedStateDisclosure.complete

/-- Original Arts. 6 to 9 and 11: evidence for an assessment with a completed
    consent decision. The Art. 7 record must include every potentially affected
    State, and it uses the original Arts. 6 and 7 time and notice requirements.
    Art. 11 uses the same safeguards in both versions. -/
structure OriginalPostAssessmentRecord where
  domestic : OriginalDomesticConsultation
  otherStates : List (TransboundaryFacts × TransboundaryConsultation) := []
  article5To7InformationAndConsultationResultsTakenIntoConsideration : Bool := false
  disclosure : OriginalDecisionDisclosure
  review : ReviewProcedure

/-- Directive 2014/52/EU, Art. 3(2): distinguish original procedural results
    from a case under the amended rules or a case with unresolved applicable law. -/
inductive OriginalPostAssessmentReview where
  | original (consultationMet consentConsiderationMet disclosureMet reviewSafeguardsMet : Bool)
  | amended
  | unresolvedVersion
  deriving DecidableEq, Repr

/-- Directive 2014/52/EU, Art. 3(2), and original Arts. 6 to 9 and 11: apply the
    historical consultation, consent and review safeguards when the original
    assessment regime governs. Art. 7 reuses the notification and cooperation
    duties common to the two editions, with the original reasonable-time inputs.
    Art. 8 requires taking information and consultation results into consideration
    in the consent process. Art. 10 restrictions are checked for each exchange. -/
def reviewOriginalPostAssessment (scopingInitiated informationProvided : ProceduralEvent)
    (record : OriginalPostAssessmentRecord) : OriginalPostAssessmentReview :=
  match assessmentVersion scopingInitiated informationProvided with
  | .original =>
    let article7Applies := record.otherStates.any (fun state => state.1.notificationRequired == .yes)
    .original
      (record.domestic.safeguardsMet article7Applies && transboundarySafeguardsMet record.otherStates)
      record.article5To7InformationAndConsultationResultsTakenIntoConsideration
      record.disclosure.safeguardsMet
      record.review.safeguardsMet
  | .amended => .amended
  | .unresolved => .unresolvedVersion

/-- Original Art. 6(2)(b): when Art. 7 applies, the public notice must say so. -/
theorem missingOriginalTransboundaryNoticeFails (record : OriginalDomesticConsultation)
    (h : OriginalPublicNoticeItem.applicabilityOfArt7 ∉ record.publicNoticeItems) :
    record.safeguardsMet true = false := by
  simp [OriginalDomesticConsultation.safeguardsMet, consultationNoticeContentComplete, h]

/-- Original Art. 9(1)(c): missing a necessary mitigation description prevents
    complete disclosure. -/
theorem missingOriginalMitigationDescriptionFails (record : OriginalDecisionDisclosure)
    (hn : record.descriptionOfMainMitigationMeasuresNecessary = true)
    (ha : record.descriptionOfMainMitigationMeasuresAvailable = false) :
    record.safeguardsMet = false := by
  simp [OriginalDecisionDisclosure.safeguardsMet, hn, ha]

/-- Art. 10a: national penalty rules must apply to infringements of national provisions
    adopted pursuant to the Directive. The qualities of the penalties are legal findings. -/
structure PenaltyRules where
  rulesForTranspositionInfringements : Finding := .unknown
  effective : Finding := .unknown
  proportionate : Finding := .unknown
  dissuasive : Finding := .unknown

/-- Art. 10a: the four requirements apply cumulatively. -/
def PenaltyRules.safeguardsMet (r : PenaltyRules) : Finding :=
  r.rulesForTranspositionInfringements.and
    (r.effective.and (r.proportionate.and r.dissuasive))

/-- Art. 10a: an effective and dissuasive regime fails if disproportionate,
    even where the Member State has laid down the required rules. -/
theorem disproportionatePenaltiesFail (r : PenaltyRules)
    (h : r.proportionate = .no) : r.safeguardsMet = .no := by
  cases hr : r.rulesForTranspositionInfringements <;> cases he : r.effective <;>
    simp [PenaltyRules.safeguardsMet, h, hr, he, Finding.and]


/-! ## Reporting and final provisions -/

/-- Art. 12(1): evidence of the exchange of experience in each direction. -/
structure ExperienceExchange where
  stateSharedExperience : Bool
  commissionSharedExperience : Bool

/-- Art. 12(1): the information exchange is reciprocal. -/
def ExperienceExchange.complete (exchange : ExperienceExchange) : Bool :=
  exchange.stateSharedExperience && exchange.commissionSharedExperience

/-- Art. 12(2)(a)-(e): the five categories of data communicated to the Commission. -/
inductive ReportingTopic where
  | assessedProjectCount
  | assessmentsByProjectCategory
  | annexIIDeterminationCount
  | averageAssessmentDuration
  | averageDirectCostsIncludingSMEImpact
  deriving DecidableEq, Repr

/-- Art. 12(2): successive six-year boundaries, counted from 16 May 2017 (zero).
    This models the dates delimiting reporting cycles, without fixing a submission hour
    or a rule about which period a project on a boundary belongs to. -/
def reportingCycleBoundary (completedCycles : Nat) : Date :=
  ⟨2017 + 6 * completedCycles, 5, 16⟩

/-- Art. 12(2): for one Member State and one reporting cycle, every available category
    must have been supplied to the Commission. Availability and actual communication
    are separate findings supplied by the caller. -/
def reportingComplete (available communicatedToCommission : ReportingTopic → Finding) :
    Finding :=
  let topics : List ReportingTopic :=
    [.assessedProjectCount, .assessmentsByProjectCategory, .annexIIDeterminationCount,
     .averageAssessmentDuration, .averageDirectCostsIncludingSMEImpact]
  topics.foldr
    (fun topic rest => (available topic).neg.or (communicatedToCommission topic) |>.and rest)
    .yes

/-- Art. 12(3): when further proposals are necessary, the Commission must base them on
    the exchange and submit them to both legislators to improve coordination. -/
def commissionFollowUpComplete (necessary basedOnExchange toParliament toCouncil
    aimsAtCoordinatedApplication : Bool) : Bool :=
  !necessary ||
    (basedOnExchange && toParliament && toCouncil && aimsAtCoordinatedApplication)

/-- Art. 13: check one national provision. The input identifies whether it was adopted in
    the directive's field and whether its text was communicated to the Commission. -/
def nationalProvisionCommunicationComplete
    (adoptedInDirectiveField textCommunicatedToCommission : Bool) : Bool :=
  !adoptedInDirectiveField || textCommunicatedToCommission

/-- Art. 15: publication in OJ L 26 on 28 January 2012. -/
def directivePublicationDate : Date := ⟨2012, 1, 28⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def directiveEntryIntoForce : Date := directivePublicationDate.addDays 20

/-- Art. 14, Annex V(A)-(B): the repealed directive and the listed amending acts.
    The 2003 and 2009 constructors refer only to the listed amending provisions. -/
inductive EarlierEIAInstrument where
  | directive85_337
  | directive97_11
  | directive2003_35Art3
  | directive2009_31Art31
  deriving DecidableEq, Repr

/-- Art. 14, Annex V(B): the transposition deadlines preserved by the repeal. -/
def EarlierEIAInstrument.preservedTranspositionDeadline : EarlierEIAInstrument → Date
  | .directive85_337 => ⟨1988, 7, 3⟩
  | .directive97_11 => ⟨1999, 3, 14⟩
  | .directive2003_35Art3 => ⟨2005, 6, 25⟩
  | .directive2009_31Art31 => ⟨2011, 6, 25⟩

/-- Arts. 14 and 15: the repeal of Directive 85/337/EEC as amended in Annex V(A)
    takes effect at entry into force. This does not resolve transitional project law. -/
def earlierDirectiveRepealInForce (date : Date) : Finding :=
  if date.Valid then
    if directiveEntryIntoForce ≤ date then .yes else .no
  else .unknown

/-- Art. 14: a reference to the repealed directive must be read as a reference to this
    directive once repeal is effective. -/
def mustReadAsCurrentDirective
    (date : Date) (refersToRepealedDirective : Finding) : Finding :=
  (earlierDirectiveRepealInForce date).and refersToRepealedDirective

/-- Art. 14, Annex VI: one correlation row. An empty cell has no corresponding
    provision on that side. Labels are citations in the English table. -/
structure AnnexVIRow where
  repealedProvision : Option String
  codifiedProvision : Option String
  deriving DecidableEq, Repr

/-- Art. 14, Annex VI: the complete correlation table, retaining its grouped rows.
    The right column refers to the 2011 codification. Later amendments to the text
    of those provisions are outside this lookup. Source: CELEX 02011L0092-20140515,
    Annex VI, printed pages 32 to 35 and the final continuation. -/
def annexVICorrelation : List AnnexVIRow :=
  [⟨some "Article 1(1)", some "Article 1(1)"⟩,
   ⟨some "Article 1(2), first subparagraph", some "Article 1(2), introductory wording"⟩,
   ⟨some "Article 1(2), second subparagraph, introductory wording", some "Article 1(2)(a), introductory wording"⟩,
   ⟨some "Article 1(2), second subparagraph, first indent", some "Article 1(2), point (a), first indent"⟩,
   ⟨some "Article 1(2), second subparagraph, second indent", some "Article 1(2), point (a), second indent"⟩,
   ⟨some "Article 1(2), third subparagraph", some "Article 1(2), point (b)"⟩,
   ⟨some "Article 1(2), fourth subparagraph", some "Article 1(2), point (c)"⟩,
   ⟨some "Article 1(2), fifth subparagraph", some "Article 1(2), point (d)"⟩,
   ⟨some "Article 1(2), sixth subparagraph", some "Article 1(2), point (e)"⟩,
   ⟨some "Article 1(3)", some "Article 1(2), point (f)"⟩,
   ⟨some "Article 1(4)", some "Article 1(3)"⟩,
   ⟨some "Article 1(5)", some "Article 1(4)"⟩,
   ⟨some "Article 2(1)", some "Article 2(1)"⟩,
   ⟨some "Article 2(2)", some "Article 2(2)"⟩,
   ⟨some "Article 2(2a)", some "Article 2(3)"⟩,
   ⟨some "Article 2(3)", some "Article 2(4)"⟩,
   ⟨some "Article 3, introductory wording", some "Article 3, introductory wording"⟩,
   ⟨some "Article 3, first indent", some "Article 3, point (a)"⟩,
   ⟨some "Article 3, second indent", some "Article 3, point (b)"⟩,
   ⟨some "Article 3, third indent", some "Article 3, point (c)"⟩,
   ⟨some "Article 3, fourth indent", some "Article 3, point (d)"⟩,
   ⟨some "Article 4", some "Article 4"⟩,
   ⟨some "Article 5(1)", some "Article 5(1)"⟩,
   ⟨some "Article 5(2)", some "Article 5(2)"⟩,
   ⟨some "Article 5(3), introductory wording", some "Article 5(3), introductory wording"⟩,
   ⟨some "Article 5(3), first indent", some "Article 5(3), point (a)"⟩,
   ⟨some "Article 5(3), second indent", some "Article 5(3), point (b)"⟩,
   ⟨some "Article 5(3), third indent", some "Article 5(3), point (c)"⟩,
   ⟨some "Article 5(3), fourth indent", some "Article 5(3), point (d)"⟩,
   ⟨some "Article 5(3), fifth indent", some "Article 5(3), point (e)"⟩,
   ⟨some "Article 5(4)", some "Article 5(4)"⟩,
   ⟨some "Article 6", some "Article 6"⟩,
   ⟨some "Article 7(1), introductory wording", some "Article 7(1), first subparagraph, introductory wording"⟩,
   ⟨some "Article 7(1), point (a)", some "Article 7(1), first subparagraph, point (a)"⟩,
   ⟨some "Article 7(1), point (b)", some "Article 7(1), first subparagraph, point (b)"⟩,
   ⟨some "Article 7(1), final wording", some "Article 7(1), second subparagraph"⟩,
   ⟨some "Article 7(2)-7(5)", some "Article 7(2)-7(5)"⟩,
   ⟨some "Article 8", some "Article 8"⟩,
   ⟨some "Article 9(1), introductory wording", some "Article 9, introductory wording"⟩,
   ⟨some "Article 9(1), first indent", some "Article 9(1), point (a)"⟩,
   ⟨some "Article 9(1), second indent", some "Article 9(1), point (b)"⟩,
   ⟨some "Article 9(1), third indent", some "Article 9(1), point (c)"⟩,
   ⟨some "Article 9(2)", some "Article 9(2)"⟩,
   ⟨some "Article 10", some "Article 10"⟩,
   ⟨some "Article 10a, first paragraph", some "Article 11(1)"⟩,
   ⟨some "Article 10a, second paragraph", some "Article 11(2)"⟩,
   ⟨some "Article 10a, third paragraph", some "Article 11(3)"⟩,
   ⟨some "Article 10a, fourth and fifth paragraphs", some "Article 11(4), first and second subparagraphs"⟩,
   ⟨some "Article 10a, sixth paragraph", some "Article 11(5)"⟩,
   ⟨some "Article 11(1)", some "Article 12(1)"⟩,
   ⟨some "Article 11(2)", some "Article 12(2)"⟩,
   ⟨some "Article 11(3)", none⟩,
   ⟨some "Article 11(4)", some "Article 12(3)"⟩,
   ⟨some "Article 12(1)", none⟩,
   ⟨some "Article 12(2)", some "Article 13"⟩,
   ⟨none, some "Article 14"⟩,
   ⟨none, some "Article 15"⟩,
   ⟨some "Article 14", some "Article 16"⟩,
   ⟨some "Annex I, point 1", some "Annex I, point 1"⟩,
   ⟨some "Annex I, point 2, first indent", some "Annex I, point 2(a)"⟩,
   ⟨some "Annex I, point 2, second indent", some "Annex I, point 2(b)"⟩,
   ⟨some "Annex I, point 3(a)", some "Annex I, point 3(a)"⟩,
   ⟨some "Annex I, point 3(b), introductory wording", some "Annex I, point 3(b), introductory wording"⟩,
   ⟨some "Annex I, point 3(b), first indent", some "Annex I, point 3(b)(i)"⟩,
   ⟨some "Annex I, point 3(b), second indent", some "Annex I, point 3(b)(ii)"⟩,
   ⟨some "Annex I, point 3(b), third indent", some "Annex I, point 3(b)(iii)"⟩,
   ⟨some "Annex I, point 3(b), fourth indent", some "Annex I, point 3(b)(iv)"⟩,
   ⟨some "Annex I, point 3(b), fifth indent", some "Annex I, point 3(b)(v)"⟩,
   ⟨some "Annex I, point 4, first indent", some "Annex I, point 4(a)"⟩,
   ⟨some "Annex I, point 4, second indent", some "Annex I, point 4(b)"⟩,
   ⟨some "Annex I, point 5", some "Annex I, point 5"⟩,
   ⟨some "Annex I, point 6, introductory wording", some "Annex I, point 6, introductory wording"⟩,
   ⟨some "Annex I, point 6(i)", some "Annex I, point 6(a)"⟩,
   ⟨some "Annex I, point 6(ii)", some "Annex I, point 6(b)"⟩,
   ⟨some "Annex I, point 6(iii)", some "Annex I, point 6(c)"⟩,
   ⟨some "Annex I, point 6(iv)", some "Annex I, point 6(d)"⟩,
   ⟨some "Annex I, point 6(v)", some "Annex I, point 6(e)"⟩,
   ⟨some "Annex I, point 6(vi)", some "Annex I, point 6(f)"⟩,
   ⟨some "Annex I, points 7-15", some "Annex I, points 7-15"⟩,
   ⟨some "Annex I, point 16, introductory wording", some "Annex I, point 16, introductory wording"⟩,
   ⟨some "Annex I, point 16, first indent", some "Annex I, point 16(a)"⟩,
   ⟨some "Annex I, point 16, second indent", some "Annex I, point 16(b)"⟩,
   ⟨some "Annex I, points 17-21", some "Annex I, points 17-21"⟩,
   ⟨some "Annex I, point 22", some "Annex I, point 24"⟩,
   ⟨some "Annex I, point 23", some "Annex I, point 22"⟩,
   ⟨some "Annex I, point 24", some "Annex I, point 23"⟩,
   ⟨some "Annex II, point 1", some "Annex II, point 1"⟩,
   ⟨some "Annex II, point 2(a), (b) and (c)", some "Annex II, point 2(a), (b) and (c)"⟩,
   ⟨some "Annex II, point 2(d), introductory wording", some "Annex II, point 2(d), introductory wording"⟩,
   ⟨some "Annex II, point 2(d), first indent", some "Annex II, point 2(d)(i)"⟩,
   ⟨some "Annex II, point 2(d), second indent", some "Annex II, point 2(d)(ii)"⟩,
   ⟨some "Annex II, point 2(d), third indent", some "Annex II, point 2(d)(iii)"⟩,
   ⟨some "Annex II, point 2(d), final wording", some "Annex II, point 2(d), final wording"⟩,
   ⟨some "Annex II, point 2(e)", some "Annex II, point 2(e)"⟩,
   ⟨some "Annex II, points 3-12", some "Annex II, points 3-12"⟩,
   ⟨some "Annex II, point 13, first indent", some "Annex II, point 13(a)"⟩,
   ⟨some "Annex II, point 13, second indent", some "Annex II, point 13(b)"⟩,
   ⟨some "Annex III, point 1, introductory wording", some "Annex III, point 1, introductory wording"⟩,
   ⟨some "Annex III, point 1, first indent", some "Annex III, point 1(a)"⟩,
   ⟨some "Annex III, point 1, second indent", some "Annex III, point 1(b)"⟩,
   ⟨some "Annex III, point 1, third indent", some "Annex III, point 1(c)"⟩,
   ⟨some "Annex III, point 1, fourth indent", some "Annex III, point 1(d)"⟩,
   ⟨some "Annex III, point 1, fifth indent", some "Annex III, point 1(e)"⟩,
   ⟨some "Annex III, point 1, sixth indent", some "Annex III, point 1(f)"⟩,
   ⟨some "Annex III, point 2, introductory wording", some "Annex III, point 2, introductory wording"⟩,
   ⟨some "Annex III, point 2, first indent", some "Annex III, point 2(a)"⟩,
   ⟨some "Annex III, point 2, second indent", some "Annex III, point 2(b)"⟩,
   ⟨some "Annex III, point 2, third indent, introductory wording", some "Annex III, point 2(c), introductory wording"⟩,
   ⟨some "Annex III, point 2, third indent, point (a)", some "Annex III, point 2(c)(i)"⟩,
   ⟨some "Annex III, point 2, third indent, point (b)", some "Annex III, point 2(c)(ii)"⟩,
   ⟨some "Annex III, point 2, third indent, point (c)", some "Annex III, point 2(c)(iii)"⟩,
   ⟨some "Annex III, point 2, third indent, point (d)", some "Annex III, point 2(c)(iv)"⟩,
   ⟨some "Annex III, point 2, third indent, point (e)", some "Annex III, point 2(c)(v)"⟩,
   ⟨some "Annex III, point 2, third indent, point (f)", some "Annex III, point 2(c)(vi)"⟩,
   ⟨some "Annex III, point 2, third indent, point (g)", some "Annex III, point 2(c)(vii)"⟩,
   ⟨some "Annex III, point 2, third indent, point (h)", some "Annex III, point 2(c)(viii)"⟩,
   ⟨some "Annex III, point 3, introductory wording", some "Annex III, point 3, introductory wording"⟩,
   ⟨some "Annex III, point 3, first indent", some "Annex III, point 3(a)"⟩,
   ⟨some "Annex III, point 3, second indent", some "Annex III, point 3(b)"⟩,
   ⟨some "Annex III, point 3, third indent", some "Annex III, point 3(c)"⟩,
   ⟨some "Annex III, point 3, fourth indent", some "Annex III, point 3(d)"⟩,
   ⟨some "Annex III, point 3, fifth indent", some "Annex III, point 3(e)"⟩,
   ⟨some "Annex IV, point 1, introductory wording", some "Annex IV, point 1, introductory wording"⟩,
   ⟨some "Annex IV, point 1, first indent", some "Annex IV, point 1(a)"⟩,
   ⟨some "Annex IV, point 1, second indent", some "Annex IV, point 1(b)"⟩,
   ⟨some "Annex IV, point 1, third indent", some "Annex IV, point 1(c)"⟩,
   ⟨some "Annex IV, points 2 and 3", some "Annex IV, points 2 and 3"⟩,
   ⟨some "Annex IV, point 4, introductory wording", some "Annex IV, point 4, first subparagraph, introductory wording"⟩,
   ⟨some "Annex IV, point 4, first indent", some "Annex IV, point 4, first subparagraph, point (a)"⟩,
   ⟨some "Annex IV, point 4, second indent", some "Annex IV, point 4, first subparagraph, point (b)"⟩,
   ⟨some "Annex IV, point 4, third indent", some "Annex IV, point 4, first subparagraph, point (c)"⟩,
   ⟨some "Annex IV, point 4, final wording", some "Annex IV, point 5"⟩,
   ⟨some "Annex IV, point 5", some "Annex IV, point 6"⟩,
   ⟨some "Annex IV, point 6", some "Annex IV, point 7"⟩,
   ⟨some "Annex IV, point 7", some "Annex IV, point 8"⟩,
   ⟨none, some "Annex V"⟩,
   ⟨none, some "Annex VI"⟩]

/-- Art. 14, Annex VI: distinguish an unlisted citation from an explicit empty
    cell in the codified column and from a repeal that has yet to take effect. -/
inductive AnnexVIResolution where
  | codified (provision : String)
  | noCorrespondingProvision
  | citationNotListed
  | repealNotInForce
  | invalidDate
  deriving DecidableEq, Repr

/-- Art. 14, Annex VI: resolve a reference to Directive 85/337/EEC at a given date.
    Pass the English row label, including the group label for a grouped row.
    This lookup does not parse free-form citations or decide the applicable
    historical assessment procedure. -/
def resolveAnnexVIReference (date : Date) (repealedProvision : String) : AnnexVIResolution :=
  match earlierDirectiveRepealInForce date with
  | .unknown => .invalidDate
  | .no => .repealNotInForce
  | .yes =>
    match annexVICorrelation.find? (fun row => row.repealedProvision == some repealedProvision) with
    | none => .citationNotListed
    | some row =>
      match row.codifiedProvision with
      | none => .noCorrespondingProvision
      | some provision => .codified provision

/-- Art. 14: the table does not redirect an old citation before the repeal. -/
theorem annexVIReferenceBeforeRepeal (date : Date) (provision : String)
    (h : earlierDirectiveRepealInForce date = .no) :
    resolveAnnexVIReference date provision = .repealNotInForce := by
  simp [resolveAnnexVIReference, h]

/-- Art. 16: membership at the relevant time determines the directive's addressees. -/
def directiveAddressee (isMemberStateAtRelevantTime : Prop) : Prop :=
  isMemberStateAtRelevantTime

/-- Art. 12(3): transmission only to the European Parliament is insufficient when
    the follow-up proposal is necessary. -/
theorem necessaryProposalMustReachCouncil (basedOnExchange toParliament coordinated : Bool) :
    commissionFollowUpComplete true basedOnExchange toParliament false coordinated = false := by
  simp [commissionFollowUpComplete]

/-- Art. 13: a provision adopted in the directive's field satisfies the communication
    obligation exactly when its text was sent to the Commission. -/
theorem inScopeProvisionCommunication (textCommunicated : Bool) :
    nationalProvisionCommunicationComplete true textCommunicated = textCommunicated := rfl

/-- Art. 15: the statutory date calculated from the Official Journal publication. -/
theorem directiveEntryIntoForce_eq : directiveEntryIntoForce = ⟨2012, 2, 17⟩ := by decide

end EuLaw.Environment.EIA
