import EuLawLean.Institutions.OfficialJournal

/-!
# Permanent carbon removal certification methods under Delegated Regulation (EU) 2026/285

[Original act, CELEX 32026R0285](https://eur-lex.europa.eu/eli/reg_del/2026/285/oj/eng),
OJ L, 17 April 2026, in force from 7 May 2026. CELLAR lists no subsequent amendment,
corrigendum or consolidation on 12 December 2026. The methods supplement
[Regulation (EU) 2024/3012, in particular Art. 4(1)](https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng).
The Annex uses negative signed quantities for removals and positive quantities for emissions.
Here inputs are physical magnitudes unless marked otherwise. Equation numbers refer to the Annex.

The capture calculation combines stream eligibility, losses, allocation to this framework,
uncertainty and lifecycle emissions. It assumes verified monitoring, mass balance and attributed
emissions at the individual facilities. Positive net benefit addresses quantification alone.
The biochar calculation reports the gross sink in equation [44] for material actually applied
or incorporated. It is separate from the common uncertainty decision in section 2.3.6. Equation
[44] does not itself specify the geological-storage equations' conservatism multiplier. A
biochar gross result alone does not determine the final issuance quantity.

Other provisions include detailed monitoring plans, sampling, transport attribution, energy
and capital-emissions accounting, sustainability safeguards, contaminants and independent audit.
The tests below concern Union activities under this text. They do not decide territorial
adaptations, project approval or final certification.
-/

namespace EuLaw.Climate.PermanentRemovalMethods

open EuLaw.Time

/-- Art. 5: twentieth day after publication in OJ L on 17 April 2026. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce ⟨2026, 4, 17⟩ (some .twentiethDay)

/-- Arts. 1-4: direct atmospheric capture, capture of biogenic emissions and biochar removal. -/
inductive Method where
  | daccs | bioCCS | biochar
  deriving DecidableEq, Repr

/-- Arts. 2-4 and Annex sections 1.2.1-1.2.2: years per activity plan. A new activity period
requires a new plan. A separate certification period lasts at most one year for all methods. -/
def Method.maxActivityYears : Method → Nat
  | .daccs | .bioCCS => 15
  | .biochar => 5

/-- Arts. 2-4 and Annex section 1.2: check positive elapsed calendar durations (in years)
as established for an activity plan and a certification period. These are separate maxima. -/
def Method.validPeriods (m : Method) (activityYears certificationYears : Rat) : Bool :=
  decide (0 < activityYears ∧ activityYears ≤ (m.maxActivityYears : Rat) ∧
          0 < certificationYears ∧ certificationYears ≤ 1)

/-- Arts. 2-4, Annex sections 2.1.2 and 2.2.2: the standardised baseline in tCO2/year
is zero for each of the three methods. -/
def Method.baseline (_ : Method) : Rat := 0

private def isFraction (x : Rat) : Bool := decide (0 ≤ x ∧ x ≤ 1)

/-- Arts. 2-4, Annex section 2.3.6: uncertainty of the net calculation, assessed at the 95%
confidence interval. The input is the nonnegative relative half-width, e.g. 0.025 for 2.5%.
An estimate strictly above 20% bars issuance for the certification period. -/
inductive UncertaintyDecision where
  | invalidInput | noUnitsForPeriod | applyFactor (factor : Rat)
  deriving DecidableEq, Repr

/-- Arts. 2-4, Annex section 2.3.6: the 2.5% and 20% endpoints both use the adjusted factor. -/
def uncertaintyDecision (u : Rat) : UncertaintyDecision :=
  if u < 0 then .invalidInput
  else if u > 0.20 then .noUnitsForPeriod
  else if u < 0.025 then .applyFactor 1 else .applyFactor (1 - u)

/-- Arts. 2-4, Annex section 2.3.1: only these kinds of sources are subject to the 2%
materiality screen; sources expressly listed by the methodology generally require assessment.
Use the high end of the range for a source or a group and gross removals over the activity
period. Special rules on capital emissions and conservative alternatives remain separate. -/
inductive EmissionSource where
  | identifiedOrdinary | eligibleCapital | eligibleInput | newlyIdentified
  deriving DecidableEq, Repr

/-- Arts. 2-4, Annex section 2.3.1: at exactly 2% the source is potentially material. Taking
an activity-wide estimate is required at certification and again after a significant deviation
at re-certification. `none` indicates an invalid physical quantity. -/
def EmissionSource.directAssessment (s : EmissionSource) (upperEmissions grossRemovals : Rat) : Option Bool :=
  if upperEmissions < 0 ∨ grossRemovals < 0 then none
  else some (s == .identifiedOrdinary || decide (upperEmissions ≥ 0.02 * grossRemovals))

/-- Art. 3(1)(h), Annex sections 4.1.4 and 4.3.1: economic safeguards where the primary
purpose of biomass consumption is producing heat/electricity. The exempt class covers the
specified waste-to-energy plants (excluding agricultural, aquaculture, fisheries and forestry
residues), non-energy or other main outputs, and qualifying non-energy industrial products.
The recent case is a newly operational plant or qualifying increase of biomass share in a
formerly wholly or partly fossil fuel mix, at most one year before the activity starts. -/
inductive BioenergySafeguard where
  | exemptFacility
  | recentPlantOrConversion (demonstratedNPVWithoutRemoval : Option Rat)
  | otherHeatOrPower (baselineCapacity currentCapacity additionalCapacityNeededForCapture : Rat)
  deriving Repr

/-- Art. 3, Annex section 4.3.1(a)-(b): counterfactual NPV must be strictly positive, excluding
capture cost, removal revenue and support tied to removals. For other non-exempt facilities,
compare with nameplate capacity on the later of commissioning or three years before activity
start. Capacity may increase by exactly the amount required to power capture. The choice of
branch and the comparison-date capacity are findings from the facility's records. -/
def BioenergySafeguard.met : BioenergySafeguard → Bool
  | .exemptFacility => true
  | .recentPlantOrConversion npv => npv.any fun n => decide (0 < n)
  | .otherHeatOrPower baseline current needed =>
    decide (0 ≤ baseline ∧ 0 ≤ current ∧ 0 ≤ needed ∧ current ≤ baseline + needed)

/-- Art. 3(2), Annex section 4.3.1: industrial output is genuinely produced, and no adjustment
increases CO2 per unit of output solely to increase the quantity available for capture.
Legitimate changes to capture a greater share of existing output or to increase efficiency are
allowed. The food/feed-crop rule excludes use of energy from that feedstock for capture except
recovered heat. It also applies when the facility-specific economic test is inapplicable. -/
structure BiogenicSupply where
  qualifyingBiogenicByproduct : Bool
  processAdjustedSolelyToIncreaseCO2PerOutput : Bool
  cropDerivedCaptureEnergyOtherThanRecoveredHeat : Bool
  bioenergy : BioenergySafeguard
  deriving Repr

/-- Art. 1(4)-(6), Arts. 2(2), 3(2)-(3): the appropriate source must be established.
For DACCS, atmospheric CO2 is well mixed at ambient temperature and its concentration is
unaffected by local point sources. For BioCCS, biogenic CO2 is a by-product of producing
goods, energy or services. Generating it solely for capture and storage fails this test. -/
inductive CaptureOrigin where
  | directAir (qualifyingAtmosphericOrigin : Bool)
  | biogenic (supply : BiogenicSupply)
  deriving Repr

/-- Art. 1(4),(6): identify the relevant geological storage method for the common rules. -/
def CaptureOrigin.method : CaptureOrigin → Method
  | .directAir _ => .daccs
  | .biogenic _ => .bioCCS

/-- Arts. 2 and 3, Annex sections 1.1.1, 2.3.7 and 3.1: the capture facility in the Union
is the operator. All storage sites for the claimed quantity must be operational and permitted
under Art. 8 of Directive 2009/31/EC. The storage operator is liable for post-storage releases
under Art. 16 of that Directive. If the origin cannot be confirmed no units may issue for the
period. Unless covered by ETS monitoring of the biogenic amount, immediate access on request
for unannounced origin checks is required. -/
structure CaptureActivity where
  origin : CaptureOrigin
  captureFacilityInUnion : Bool
  operatorIsCaptureFacility : Bool
  claimedStorageOperationalAndPermitted : Bool
  originConfirmed : Bool
  etsMonitorsBiogenicAmount : Bool
  givesImmediateAccessForOriginChecks : Bool
  deriving Repr

/-- Arts. 2-3, Annex sections 1.1.1, 2.3.7 and 3.1: source, location, operator, destination
and origin-evidence criteria for the capture calculation. -/
def CaptureActivity.meetsCaptureCriteria (c : CaptureActivity) : Bool :=
  let eligibleOrigin := match c.origin with
    | .directAir atmospheric => atmospheric
    | .biogenic s => s.qualifyingBiogenicByproduct && !s.processAdjustedSolelyToIncreaseCO2PerOutput &&
      !s.cropDerivedCaptureEnergyOtherThanRecoveredHeat && s.bioenergy.met
  eligibleOrigin && c.captureFacilityInUnion && c.operatorIsCaptureFacility &&
    c.claimedStorageOperationalAndPermitted && c.originConfirmed &&
    (c.etsMonitorsBiogenicAmount || c.givesImmediateAccessForOriginChecks)

/-- Arts. 2-3, Annex sections 2.1.3.3-2.1.3.4: Eq. [7] requires all transferred CO2 to be
sent for storage and full segregation until injection. Its quantities are all-origin tonnes
actually injected at the different sites. Eq. [8] is available as an alternative even for a
segregated stream and is mandatory where streams do not remain segregated. Its loss values
are already attributed atmospheric/biogenic tonnes under sections 2.1.7.1 and 2.1.8.3. -/
inductive CaptureAccounting where
  | injection (allSentToStorage fullySegregated : Bool) (injectedAtSites : List Rat)
  | attributedLosses (transport storage : Rat)
  deriving Repr

/-- Arts. 2-3, Annex sections 2.1.3.1-2.1.4: positive physical quantities at the capture
facility exit, eligible fraction F_CRCF designated for storage under this framework, and
stage-level attributable GHG emissions. The designated fraction excludes captured atmospheric
or biogenic CO2 sent for utilisation or recognised under an alternative framework. Fossil
CO2 is excluded from removal even if captured and stored alongside the eligible stream.
Under section 2.1.3.1 the stage emissions include transport/storage of fossil CO2 produced by
the capture process, but exclude transport/storage of fossil CO2 from a mixed BioCCS input
stream. The supplied stage totals must already respect that distinction. -/
structure CapturePeriod where
  activityPeriodYears : Rat
  certificationPeriodYears : Rat
  atmosphericOrBiogenicTonnes : Rat
  fossilTonnes : Rat
  designatedFraction : Rat
  accounting : CaptureAccounting
  captureEmissions : Rat
  transportEmissions : Rat
  storageEmissions : Rat
  uncertainty : Rat
  deriving Repr

/-- Arts. 2-3, Annex Eqs. [7]-[8]: signed gross removals in tCO2 before the conservatism
factor. Losses in Eq. [8] are entered as positive emissions. F_CRCF scales the eligible
capture, not losses that have already been attributed. The segregated calculation needs a
nonzero captured denominator. Physical inputs must be nonnegative and F_CRCF a fraction. -/
def CapturePeriod.signedBeforeUncertainty (p : CapturePeriod) : Option Rat := do
  guard (0 ≤ p.atmosphericOrBiogenicTonnes && 0 ≤ p.fossilTonnes && isFraction p.designatedFraction)
  let captured := p.atmosphericOrBiogenicTonnes + p.fossilTonnes
  match p.accounting with
  | .injection allStored segregated injected =>
    guard (allStored && segregated && 0 < captured && injected.all (fun n => decide (0 ≤ n)))
    return -(p.designatedFraction * (p.atmosphericOrBiogenicTonnes / captured) * injected.sum)
  | .attributedLosses transport storage =>
    guard (0 ≤ transport && 0 ≤ storage)
    return -(p.designatedFraction * p.atmosphericOrBiogenicTonnes) + transport + storage

/-- Arts. 2-4, Annex §§2.1.4, 2.2.4 and 2.3.2, Eqs. [9] and [45]: stage-level lifecycle
emissions are physical increases in tCO2e. Exported heat or electricity may give negative
net consumption, but then its emission factor is zero. It gives no negative emissions credit. -/
private def stageEmissions (source transport destination share : Rat) : Option Rat :=
  if 0 ≤ source ∧ 0 ≤ transport ∧ 0 ≤ destination ∧ 0 ≤ share ∧ share ≤ 1
    then some (share * source + transport + destination) else none

/-- Arts. 2-3, Annex Eq. [9]: F_CRCF scales capture-stage emissions. The transport and storage
terms have already been attributed under the respective methods and are added in full. -/
def CapturePeriod.associatedEmissions (p : CapturePeriod) : Option Rat :=
  stageEmissions p.captureEmissions p.transportEmissions p.storageEmissions p.designatedFraction

/-- Arts. 2-3, Annex Eqs. [7]-[9], section 2.3.6 and Art. 4(1) of Regulation 2024/3012:
distinguish a nonpositive net result from the period-wide prohibition for excessive uncertainty.
A quantified positive benefit remains subject to other certification criteria. -/
inductive CaptureResult where
  | outsideTemporalScope | unmetCaptureCriteria | invalidInput | uncertaintyBarsUnits
  | nonpositiveBenefit (net : Rat) | positiveBenefit (net : Rat)
  deriving DecidableEq, Repr

/-- Arts. 2-3 and 5, Annex sections 2.1 and 2.3.6: assess one certification period under the
act at the decision date. The signed gross sink is multiplied by F_C, then the statutory net
is zero baseline minus that sink minus all associated emissions. -/
def CapturePeriod.assess (p : CapturePeriod) (c : CaptureActivity) (decisionDate : Date) : CaptureResult :=
  if decisionDate < entryIntoForce then .outsideTemporalScope
  else if !c.meetsCaptureCriteria || !c.origin.method.validPeriods p.activityPeriodYears p.certificationPeriodYears
    then .unmetCaptureCriteria
  else match uncertaintyDecision p.uncertainty with
    | .invalidInput => .invalidInput
    | .noUnitsForPeriod => .uncertaintyBarsUnits
    | .applyFactor factor => match p.signedBeforeUncertainty, p.associatedEmissions with
      | some gross, some emissions =>
        let net := c.origin.method.baseline - factor * gross - emissions
        if 0 < net then .positiveBenefit net else .nonpositiveBenefit net
      | _, _ => .invalidInput

/-- Art. 2(1)(g), Art. 3(1)(g), Annex section 1.2.1.2: monitoring persists until the
actual transfer of responsibility at every utilised site under Art. 18 of Directive 2009/31/EC.
Supply the full nonempty list of sites and their effective transfer dates. An ongoing site has
no transfer date. A closure, permit or eligibility for future transfer is not a transfer. -/
def geologicalMonitoringCompleted (transfers : List (Option Date)) (asOf : Date) : Bool :=
  !transfers.isEmpty && transfers.all fun date => date.any fun d => decide (d ≤ asOf)

/-- Art. 4(2), Annex sections 1.1.2 and 1.1.2.1: qualifying Union production and storage.
Multi-site production needs common ownership and technology. Heat utilisation covers drying
or other economically justifiable heat demand; the impracticability exception is for mobile
facilities. The design criterion concerns methane produced with the biochar. -/
structure BiocharActivity where
  productionAndStorageInUnion : Bool
  productionSitesSameOwnerAndTechnology : Bool
  attainedTreatmentTemperatureC : Rat
  designedToCaptureOrDestroyAllMethane : Bool
  qualifyingUseOfCoproductHeat : Bool
  mobileAndHeatUseImpracticable : Bool
  deriving Repr

/-- Art. 4(1)(a),(2), Annex section 1.1.2: check the listed activity and production criteria. -/
def BiocharActivity.meetsProductionCriteria (a : BiocharActivity) : Bool :=
  a.productionAndStorageInUnion && a.productionSitesSameOwnerAndTechnology &&
    decide (350 ≤ a.attainedTreatmentTemperatureC) && a.designedToCaptureOrDestroyAllMethane &&
    (a.qualifyingUseOfCoproductHeat || a.mobileAndHeatUseImpracticable)

/-- Art. 4, Annex sections 1.1.2.2.1(a) and 4.4: the 50 t/ha cumulative limit includes
previous uncertified and pre-method applications on the same area. All quantities are of
biochar, even where an authorised application mixes it with another material. Biochar made
by co-processing non-biogenic material is excluded on agricultural or forest land. Other
matters (eligible form of application, risk from albedo, geographic records and contaminant
limits) remain necessary and are assessed outside this particular limit. -/
def agriculturalOrForestApplication (prior proposed : Rat) (coProcessedNonBiogenic : Bool) : Bool :=
  !coProcessedNonBiogenic && decide (0 ≤ prior ∧ 0 ≤ proposed ∧ prior + proposed ≤ 50)

/-- Art. 4(1)(a), Annex section 1.1.2.2.2: the exhaustive list for material incorporation.
Soil routes are independent of this product list. -/
inductive IncorporatedProduct where
  | cement | concrete | asphalt | other
  deriving DecidableEq, Repr

/-- Art. 4, Annex section 1.1.2.2.2: only these three products qualify for incorporation. -/
def IncorporatedProduct.eligible (p : IncorporatedProduct) : Bool := p != .other

/-- Art. 4, Annex sections 1.1.2.2 and 4.4: application route for one destination. The
first case covers agricultural or forest land, including a greenhouse on such land. The
remaining soil case covers a permitted urban/greenhouse soil outside those classes under
the appropriate form-of-use and site conditions. Apply the specific landscaping, daily
landfill cover or hole-filling rule even when the location is urban. The risk finding is
whether heat absorption from reduced albedo could significantly offset the net climate benefit.
The section 4.1.6.1 agricultural/forest finding includes the local assessment and excludes
quantities for which the certification body considers significant soil carbon loss or the
specified adverse environmental effects likely. -/
inductive BiocharUse where
  | agriculturalOrForest (applicationFormCompliant noSignificantAlbedoRisk
      soilAndEcosystemSafeguardsMet : Bool)
      (priorTonnesPerHectare additionalTonnesPerHectare : Rat) (coProcessedNonBiogenic : Bool)
  | landscapingLandfillOrFilling (mixedWithOtherMaterial cannotSelfSustainCombustion
      noSignificantAlbedoRisk : Bool)
  | otherPermittedSoil (siteAndFormCompliant noSignificantAlbedoRisk : Bool)
  | incorporation (product : IncorporatedProduct)
  deriving Repr

/-- Art. 4, Annex sections 1.1.2.2 and 4.4: specified application conditions before counting
applied mass; pollutant limits and other requirements remain separate. -/
def BiocharUse.meetsUseCriteria : BiocharUse → Bool
  | .agriculturalOrForest form albedo ecology prior proposed coProcessed =>
    form && albedo && ecology && agriculturalOrForestApplication prior proposed coProcessed
  | .landscapingLandfillOrFilling mixed safe albedo => mixed && safe && albedo
  | .otherPermittedSoil form albedo => form && albedo
  | .incorporation p => p.eligible

/-- Art. 4, Annex sections 1.2.2.2 and 3.2: direct oversight by the certification body ends
soil monitoring at application. Otherwise it continues for one year after the end of the
certification period in which application is reported. Product incorporation must be demonstrated.
An absent date for that demonstration means monitoring continues. -/
inductive BiocharMonitoring where
  | directlyOverseenSoil (application : Date)
  | otherSoil (certificationPeriodEnd : Date)
  | incorporated (demonstrated : Option Date)
  deriving Repr

/-- Art. 4, Annex section 1.2.2.2: date on which the applicable monitoring obligation ends. -/
def BiocharMonitoring.endDate : BiocharMonitoring → Option Date
  | .directlyOverseenSoil d => some d
  | .otherSoil d => some (d.addMonths 12)
  | .incorporated d => d

/-- Art. 4, Annex section 4.3.2: if biochar is expected to account for at least 50% of
co-product energy output, only waste/residual feedstocks or their qualifying derivatives
are allowed for the batch. The expected energy share comes from equation [47]. -/
def feedstockMeetsEnergyShareRule (expectedShare : Rat) (wasteOrResidueFeedstock : Bool) : Bool :=
  isFraction expectedShare && (decide (expectedShare < 0.5) || wasteOrResidueFeedstock)

/-- Art. 4, Annex section 2.2.7.1.2, Eq. [63], Table 9: on the tabulated range, round the
site's annual average temperature *up* to a five-degree row. Use soil temperature for soil
application, air temperature for products. The function covers the intervals (0,5] through
(20,25] and returns no tabulated result outside them; it does not extrapolate or prohibit the
activity. The H/Corg limit is inclusive. A raw fit outside [0,1] is left unresolved, with no
assumed clipping rule or inference about the other lawful permanence method. -/
def tabulatedPermanence (temperatureC hydrogenToOrganicCarbon : Rat) : Option Rat := do
  guard (0 < temperatureC && temperatureC ≤ 25 && 0 ≤ hydrogenToOrganicCarbon && hydrogenToOrganicCarbon ≤ 0.7)
  let (slope, intercept) : Rat × Rat :=
    if temperatureC ≤ 5 then (-0.5, 1.108)
    else if temperatureC ≤ 10 then (-0.650, 1.001)
    else if temperatureC ≤ 15 then (-0.653, 0.896)
    else if temperatureC ≤ 20 then (-0.636, 0.829)
    else (-0.621, 0.789)
  let fraction := slope * hydrogenToOrganicCarbon + intercept
  guard (isFraction fraction)
  return fraction

/-- Art. 4, Annex section 2.2.7.1: choose one whole permanence method per batch. For the
random-reflectance route the input is the final assessed fraction including all laboratory,
sampling and uncertainty work required under that route. For decay it is the applicable
site temperature; Eq. [63] uses the batch's measured H/Corg. -/
inductive PermanenceMethod where
  | assessedReflectance (fraction : Rat)
  | decayAt (temperatureC : Rat)
  deriving Repr

/-- Art. 4, Annex sections 2.2.7.1 and 3.2: H/Corg must be measured and cannot exceed 0.7
under either route. Decay-method Fperm itself has zero associated uncertainty for section
2.3.6; this does not remove uncertainty from other inputs to the overall calculation. -/
def PermanenceMethod.fraction (m : PermanenceMethod) (hydrogenToOrganicCarbon : Rat) : Option Rat := do
  guard (0 ≤ hydrogenToOrganicCarbon && hydrogenToOrganicCarbon ≤ 0.7)
  match m with
  | .assessedReflectance f => guard (isFraction f); return f
  | .decayAt temperature => tabulatedPermanence temperature hydrogenToOrganicCarbon

/-- Art. 4, Annex sections 2.2.3, 2.2.5.1 and 3.2: one identified batch from a single
production location. The positive dry mass counted in Eq. [44] is only the qualifying
biogenic portion actually applied or incorporated in this certification period, even when
an earlier period produced the batch. The feedstock test compares non-biogenic carbon with
total feedstock carbon by mass. Where the expected fraction exceeds 2%, determination of
the product's biogenic carbon fraction by carbon-14 testing is mandatory. -/
structure BiocharBatch where
  sameSiteAndQualifyingProductionBatch : Bool
  destination : BiocharUse
  chainOfCustodyEstablished : Bool
  expectedNonBiogenicCarbonShare : Rat
  biogenicShareDeterminedByCarbon14 : Bool
  biogenicDryTonnesAppliedOrIncorporated : Rat
  organicCarbonFraction : Rat
  hydrogenToOrganicCarbon : Rat
  permanence : PermanenceMethod
  expectedBiocharShareOfEnergyOutput : Rat
  wasteOrResidueFeedstock : Bool
  deriving Repr

/-- Art. 4, Annex Eq. [44] and sections 2.2.3, 2.2.5.1, 3.2 and 4.3.2: one batch's exact
signed contribution in tCO2. The molecular mass ratio specified by the Annex is 3.664.
This calculation concerns the portion applied to this destination. For a batch divided
between sites or periods, assign each portion once. A result is a gross sink;
it neither subtracts Eq. [45] lifecycle emissions nor authorises issuing units. -/
def BiocharBatch.signedGross (b : BiocharBatch) (a : BiocharActivity) : Option Rat := do
  guard (a.meetsProductionCriteria && b.sameSiteAndQualifyingProductionBatch &&
    b.destination.meetsUseCriteria && b.chainOfCustodyEstablished)
  guard (isFraction b.expectedNonBiogenicCarbonShare &&
    (decide (b.expectedNonBiogenicCarbonShare ≤ 0.02) || b.biogenicShareDeterminedByCarbon14))
  guard (isFraction b.organicCarbonFraction && 0 ≤ b.biogenicDryTonnesAppliedOrIncorporated &&
    feedstockMeetsEnergyShareRule b.expectedBiocharShareOfEnergyOutput b.wasteOrResidueFeedstock)
  let permanence ← b.permanence.fraction b.hydrogenToOrganicCarbon
  return -3.664 * permanence * b.organicCarbonFraction * b.biogenicDryTonnesAppliedOrIncorporated

/-- Art. 4, Annex section 2.2.4, Eq. [45]: stage emissions must be assessed separately from
Eq. [44]'s eligible gross sink. Amounts are the attributed tCO2e for the same period. -/
def biocharAssociatedEmissions (production transport application : Rat) : Option Rat :=
  stageEmissions production transport application 1

/-- Arts. 2-4, Annex section 2.3.6: the upper issuance limit is strict. The outcome is a
period-wide bar even when the activity otherwise demonstrates a large removal. -/
theorem excessive_uncertainty_bars_units {u : Rat} (h : 0.20 < u) :
    uncertaintyDecision u = .noUnitsForPeriod := by
  have hn : ¬u < 0 := Rat.not_lt.mpr (Rat.le_trans (by decide +kernel : (0 : Rat) ≤ 0.20) (Rat.le_of_lt h))
  simp [uncertaintyDecision, hn, h]

/-- Arts. 2-3, Annex Eq. [9]: when none of the captured CO2 is designated for this framework,
no capture-stage emissions are allocated to it. This fraction must not be reapplied to transport
and storage terms that have already been attributed to the activity. -/
theorem zero_share_only_omits_capture (p : CapturePeriod) (hc : 0 ≤ p.captureEmissions)
    (ht : 0 ≤ p.transportEmissions) (hs : 0 ≤ p.storageEmissions) :
    { p with designatedFraction := 0 }.associatedEmissions = some (p.transportEmissions + p.storageEmissions) := by
  simp [CapturePeriod.associatedEmissions, stageEmissions, hc, ht, hs, Rat.zero_add, show (0 : Rat) ≤ 1 by decide +kernel]

/-- Art. 4, Annex section 3.2: a batch above the measured H/Corg ceiling cannot supply an
eligible permanence fraction, whichever permanence method the operator elects. -/
theorem excess_hydrogen_ratio_excludes_both_methods (m : PermanenceMethod) {q : Rat} (h : 0.7 < q) :
    m.fraction q = none := by
  simp [PermanenceMethod.fraction, guard, show ¬q ≤ 0.7 from Rat.not_le.mpr h]

end EuLaw.Climate.PermanentRemovalMethods
