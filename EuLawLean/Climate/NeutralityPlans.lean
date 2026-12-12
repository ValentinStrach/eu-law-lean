import EuLawLean.Climate.ClimateLaw
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Calendar

/-!
# Commission Implementing Regulation (EU) 2023/2441: ETS climate-neutrality plans

Original English OJ text, CELLAR 32023R2441, checked 12 December 2026. No amending act or
later consolidation identified. <https://eur-lex.europa.eu/eli/reg_impl/2023/2441/oj/eng>

This is a review of plan content and format for the 2026-2030 free allocation period.
Directive 2003/87/EC, Arts. 10a(1) and 10b(4), set the establishment date of 1 May 2024;
Art. 22b of Delegated Regulation 2019/331 gives the submission date of 30 May 2024 or the
applicable national filing date, and the authority's 30 September 2024 content/format check.
Those procedural dates are distinct from the 31 December dates for progress under the plan.
Actual target achievement, the subsequent verified report and entitlement to allowances
are separate assessments. T-180/25, Ineos Manufacturing Deutschland, paras 89-93, assigns
identification of the installations subject to the high-emitter condition to national
authorities. That classification is an input.
<https://eur-lex.europa.eu/eli/reg_del/2019/331/2024-01-01/eng>
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62025TJ0180>

Commission Guidance Document 11, §§3.1-3.2, explains the annual specific emissions targets
within each five-year period and the extent of company plans. The permit and monitoring data
supply the roster of sites and emission sources. Assessments of technical feasibility, the
adequacy of descriptions and the credibility of proposed measures are professional findings.
<https://climate.ec.europa.eu/document/download/a562fd58-1be8-44ed-8c6b-f5c449ca26ee_en>
-/

namespace EuLaw.Climate.NeutralityPlans

open EuLaw.Time EuLaw.Institutions

/-- Art. 5. Twentieth day after publication in the Official Journal on 3 November 2023. -/
def entryIntoForce : Date := (Date.mk 2023 11 3).addDays 20

/-- Art. 1. Each route concerns the specific type of plan under the corresponding Directive
    provision. A company with activities on both routes may need separate assessments. -/
inductive Purpose where
  | highEmittingInstallation
  | additionalDistrictHeating (state : MemberState)
  deriving DecidableEq, Repr

/-- Art. 2(1). Main economic activities under the NACE classification cited in the Regulation.
    An electricity producer also has to export district heat to qualify on the second limb. -/
inductive MainActivity where
  | steamAndAirConditioning | electricityProduction (exportsDistrictHeat : Bool) | other
  deriving DecidableEq, Repr

/-- Art. 2(1). Classification of the installations the company operates. -/
def MainActivity.qualifiesForCompany : MainActivity → Bool
  | .steamAndAirConditioning => true
  | .electricityProduction exportsHeat => exportsHeat
  | .other => false

/-- Arts. 1 and 2(2)-(3), recitals 1-2, and Reg. 2019/331, Annex VIII. The additional
    district-heating route is available in these four States for 2026-2030. -/
def districtHeatingState (s : MemberState) : Bool :=
  [.bulgaria, .czechia, .latvia, .poland].contains s

/-- Art. 2(4). The recurring dates in the definition continue at five-year intervals.
    The plan checked below goes through the 2050 climate-neutrality objective. -/
def intermediateDate (d : Date) : Bool :=
  d.month == 12 && d.day == 31 && 2025 ≤ d.year && (d.year - 2025) % 5 == 0

/-- Arts. 2(2)-(4) and 3, Annex points 4-7. Required milestone dates up to 2050. -/
def checkpoints : List Date :=
  (List.range ((ClimateLaw.climateNeutralityYear - 2025) / 5 + 1)).map
    fun i => ⟨2025 + 5 * i, 12, 31⟩

/-- Art. 3(1), Annex points 2(a) and 4(b). The 2026-2030 allocation baseline is 2019-2023,
    Art. 2(14) of Reg. 2019/331. Targets start in 2025 and cover each year within the
    subsequent periods (Commission Guidance Document 11, §3.2.4). -/
def baselineYears : List Nat := List.range' 2019 5

/-- Art. 3(1), Annex point 4(b)(i). The final required annual specific target is for 2050. -/
def targetYears : List Nat := List.range' 2025 (ClimateLaw.climateNeutralityYear - 2025 + 1)

/-- Art. 3(1), Annex points 2-4. Permit-covered emissions outside allocation benchmarks
    remain distinct from legally recognised product and fall-back sub-installations. -/
inductive SourceKind where
  | productSubInstallation | fallBackSubInstallation | otherPermitEmissions
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex points 2-4. The factual inventory includes emissions within the permit
    boundaries even if not eligible for free allocation. Numeric IDs are stable within a site.
    Applicability of the benchmark comparison is assessed against Reg. 2021/447. -/
structure Source where
  id : Nat
  kind : SourceKind
  benchmarkComparisonApplies : Bool
  deriving Repr

/-- Art. 3(1), Annex points 1-3. Sites in the declared plan, determined independently of the
    data supplied. The annual source inventory is authoritative for the emissions in scope. -/
structure Site where
  id : Nat
  coveredByETS : Bool
  linkedToAndOperatedByApplicant : Bool
  sources : Nat → List Source
  unitActivityBasisFeasible : Nat → Bool

/-- Art. 3(1), Annex point 1. Evidence includes the name/address of the site and operator,
    registry ID, IDs and dates of both first and latest permits, the authorised representative
    and the primary contact where different. A company plan also documents each site's link. -/
structure Identification where
  siteNameAndAddress : Bool
  registryID : Bool
  firstPermitIDAndDate : Bool
  latestPermitIDAndDate : Bool
  operatorNameAndAddress : Bool
  representativeContact : Bool
  distinctPrimaryContact : Bool
  primaryContactProvided : Bool
  companyLinkDescribed : Bool
  deriving Repr

/-- Art. 3(1), Annex point 1(a)-(f). A distinct primary contact requires a separate entry. -/
def Identification.complete (i : Identification) (companyLevel : Bool) : Bool :=
  i.siteNameAndAddress && i.registryID && i.firstPermitIDAndDate && i.latestPermitIDAndDate &&
    i.operatorNameAndAddress && i.representativeContact &&
    (!i.distinctPrimaryContact || i.primaryContactProvided) && (!companyLevel || i.companyLinkDescribed)

/-- Art. 3(1), Annex points 2(a)(i), 3(c), 4(b)(i). Distinguish the level of production
    used in the denominator from the unit used to express the resulting intensity. -/
inductive ProductionBasis where
  | annualActivity | otherSubInstallationProduction | otherInstallationProduction
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex points 2(a)(i), 3(c), 4(b)(i). A fall-back sub-installation may use
    its other production level. Resort to an installation production level requires that
    expression relative to the activity levels of all sub-installations is infeasible. -/
def ProductionBasis.allowed (source : Source) (unitActivityFeasible : Bool) : ProductionBasis → Bool
  | .annualActivity => true
  | .otherSubInstallationProduction => source.kind == .fallBackSubInstallation
  | .otherInstallationProduction => !unitActivityFeasible

/-- Art. 3(1), Annex points 2-4. Specific emissions in tonnes CO2e per relevant production
    unit (or another appropriate unit). Optional values distinguish a reported zero from a
    missing value. Benchmark comparisons use the applicable Reg. 2021/447 value: the
    historical comparison and the target percentage serve different requirements. -/
structure SpecificEmissions where
  value : Rat
  productionBasis : ProductionBasis
  unitAppropriate : Bool
  relativeToBenchmark : Option Rat
  deriving Repr

/-- Art. 3(1), Annex points 2(a) and 4(b). For a target the benchmark comparison, if
    applicable, is a percentage reduction. Technical accuracy of all values is assessed
    externally. A zero reduction is a value, including where measures take effect later. -/
def SpecificEmissions.complete (e : SpecificEmissions) (s : Source) (feasible : Bool) : Bool :=
  e.productionBasis.allowed s feasible && e.unitAppropriate &&
    (!s.benchmarkComparisonApplies || e.relativeToBenchmark.isSome)

/-- Art. 3(1), Annex point 4(b)(i). A specific emission target needs its own percentage
    reduction, also for sources without a benchmark comparison. -/
structure AnnualTarget where
  emissions : SpecificEmissions
  reductionPercent : Option Rat
  deriving Repr

/-- Art. 3(1), Annex point 4(c). The optional absolute target is in tonnes CO2e.
    Guidance Document 11, §3.2.4, requires sub-installation targets where the site has
    more than one sub-installation, with the site target reconciling to its components. -/
structure AbsoluteTarget where
  siteTonnes : Rat
  tonnesBySource : Nat → Option Rat

/-- Art. 3(1), Annex points 3 and 4(c). For a multi-sub-installation site require all
    sub-installation components and compare the total, in the same absolute units.
    The sum includes any reported component for other permit-covered emissions, following
    Guidance Document 11, §3.2.3. Source IDs in the permit roster are distinct. -/
def AbsoluteTarget.reconciles (t : AbsoluteTarget) (sources : List Source) : Bool :=
  let subInstallations := sources.filter (fun s => s.kind != .otherPermitEmissions)
  subInstallations.length ≤ 1 ||
    ((subInstallations.all fun s => (t.tonnesBySource s.id).isSome) &&
     (sources.filterMap fun s => t.tonnesBySource s.id).sum == t.siteTonnes)

/-- Art. 3(1), Annex points 1-5. Rows are looked up by year and source ID. Absolute
    historical emissions, if provided, are tonnes CO2e for each baseline year. Absolute
    targets are optional additions. Read point 4(c) as calling for a series for 2025 and each
    five-year period when elected, consistent with history and the corresponding milestones. -/
structure SiteData where
  identification : Identification
  past : Nat → Nat → Option SpecificEmissions
  target : Nat → Nat → Option AnnualTarget
  absoluteHistory : Option (Nat → Option Rat)
  absoluteTargets : Option (Nat → Option AbsoluteTarget)
  absoluteTargetConsistent : Nat → Bool
  boundariesAndGasesMatchPermitAndRules : Bool
  usesExternalOffsetCredits : Bool

/-- Art. 3(1), Annex points 2 and 3. Every required historic source and year must be present.
    Where an absolute series is elected, it is additional to the specific emissions. -/
def SiteData.historyComplete (data : SiteData) (site : Site) : Bool :=
  baselineYears.all fun y =>
    (site.sources y).all (fun s => (data.past y s.id).any fun e =>
      e.complete s (site.unitActivityBasisFeasible y)) &&
    (data.absoluteHistory.all fun series => (series y).isSome)

/-- Art. 3(1), Annex points 3 and 4(b)-(c). Absolute targets cannot replace a missing
    specific target. Baselines and targets must use consistent system boundaries and gases. -/
def SiteData.targetsComplete (data : SiteData) (site : Site) : Bool :=
  (targetYears.all fun y => (site.sources y).all fun s =>
    (data.target y s.id).any fun t =>
      t.emissions.complete s (site.unitActivityBasisFeasible y) && t.reductionPercent.isSome) &&
    data.absoluteTargets.all fun series => checkpoints.all fun d =>
      (series d.year).any (fun t => t.reconciles (site.sources d.year)) && data.absoluteTargetConsistent d.year

/-- Art. 3(1), Annex point 1(f), point 3 and recital 2. A company plan covers the named
    linked and operated ETS installations on the district-heating route. The site roster
    is supplied from the underlying application, independently of the data in the file. -/
inductive Level where
  | installation | company (activity : MainActivity)
  deriving Repr, DecidableEq

/-- Arts. 1 and 2(1)-(3). The ordinary high-emitter plan is installation-specific.
    A district-heating operator in an eligible State may also choose the site level. -/
def Level.allowed (level : Level) (purpose : Purpose) (sites : List Site) : Bool :=
  let eligible := match purpose with
    | .highEmittingInstallation => true
    | .additionalDistrictHeating state => districtHeatingState state
  eligible && sites.all Site.coveredByETS && (match level with
    | .installation => sites.length == 1
    | .company activity =>
      !sites.isEmpty && activity.qualifiesForCompany && sites.all Site.linkedToAndOperatedByApplicant &&
        match purpose with
        | .additionalDistrictHeating _ => true
        | .highEmittingInstallation => false)

/-- Art. 3(1), Annex point 7(a). Quantitative and qualitative impact estimates are required
    for each measure and investment. Zero is an estimate, and future effects can be zero in
    the current five-year period. Units must be clearly specified in the assessment. -/
structure EstimatedImpact where
  quantifiedReduction : Option Rat
  qualitativeAssessment : Bool
  deriving Repr

/-- Art. 3(1), Annex points 6(a), 7(a)-(b). The selection of each planned measure is
    justified relative to alternative measures, in light of estimated effects. -/
structure Measure where
  detailedDescription : Bool
  choiceJustified : Bool
  impact : EstimatedImpact
  deriving Repr

/-- Art. 3(1), Annex points 6(b) and 7(a). Dated outlays in euros and annualised euros
    per year in the relevant five-year period are distinct disclosures. The Annex does not
    prescribe a discount rate or a numerical minimum expenditure for plan-content purposes. -/
structure Investment where
  detailedDescription : Bool
  datedEuroOutlays : List (Nat × Nat)
  annualisedEuro : Option Rat
  impact : EstimatedImpact
  deriving Repr

/-- Art. 3(1), Annex point 7(a)(i)-(v). Fossil-fuel switching is split further by
    replacement fuel. The biomass category requires the Art. 38(5) sustainability and
    greenhouse gas savings criteria of Implementing Regulation 2018/2066. -/
inductive Category where
  | lowOrZeroEmissionTechnology | efficiencyAndSavings
  | hydrogen | electricity | qualifyingBiomass | wasteStreamFuel | otherRenewables
  | resourceEfficiency | carbonCaptureUseAndStorage
  deriving Repr, DecidableEq

/-- Art. 3(1), Annex point 7(a). Categories for the feasible breakdown of overall impacts. -/
def categories : List Category :=
  [.lowOrZeroEmissionTechnology, .efficiencyAndSavings, .hydrogen, .electricity,
   .qualifyingBiomass, .wasteStreamFuel, .otherRenewables, .resourceEfficiency, .carbonCaptureUseAndStorage]

/-- Art. 3(1)-(2), Annex points 4(a), 5, 6 and 7. A review of one five-year period.
    Completeness is assessed against all planned measures and related investments and their
    continuing impacts. The optional list of earlier implementations in point 6(d) is not
    a substitute for this forward programme. -/
structure Programme where
  detailedQualitativeMilestonesCommensurateWithTargets : Bool
  allRelevantMeasuresAndInvestmentsIncluded : Bool
  measures : List Measure
  investments : List Investment
  enablingConditionsAndInfrastructure : Bool
  categorySplitFeasible : Category → Bool
  categoryImpact : Category → Option Rat

/-- Art. 3(1), Annex points 4-7. Mandatory estimates for the individual measures and
    investments apply even if some categories of the overall breakdown are infeasible. -/
def Programme.complete (p : Programme) : Bool :=
  p.detailedQualitativeMilestonesCommensurateWithTargets && p.allRelevantMeasuresAndInvestmentsIncluded &&
    (p.measures.all fun m => m.detailedDescription && m.choiceJustified &&
      m.impact.quantifiedReduction.isSome && m.impact.qualitativeAssessment) &&
    (p.investments.all fun i => i.detailedDescription && !i.datedEuroOutlays.isEmpty &&
      i.annualisedEuro.isSome && i.impact.quantifiedReduction.isSome && i.impact.qualitativeAssessment) &&
    p.enablingConditionsAndInfrastructure &&
    categories.all fun c => !p.categorySplitFeasible c || (p.categoryImpact c).isSome

/-- Art. 3(2). Each is a separate finding on the measures, milestones and targets. -/
structure Quality where
  specific : Bool
  measurable : Bool
  achievable : Bool
  relevant : Bool
  timeBound : Bool
  deriving Repr

/-- Art. 3(2). Meeting one of the quality criteria cannot cure failure on another. -/
def Quality.complete (q : Quality) : Bool :=
  q.specific && q.measurable && q.achievable && q.relevant && q.timeBound

/-- Arts. 2(2)-(3) and 3, Annex point 1(f). For an elected company plan, follow the
    Commission's administrative reading in Guidance Document 11, §2.4, p. 40: emissions, targets, milestones, measures and investment information are
    presented at both company and installation levels. Company emissions/target coverage
    is a finding; specific intensities in different units cannot simply be summed. -/
structure CompanyPresentation where
  historicalEmissionsPresented : Nat → Bool
  emissionTargetsPresented : Nat → Bool
  siteProgramme : Nat → Date → Option Programme

/-- Art. 3, Annex points 1-7. The plan-wide programme is at company level here; the
    programme for each of the covered sites must also be available on this reading. -/
def CompanyPresentation.complete (c : CompanyPresentation) (sites : List Site) : Bool :=
  baselineYears.all c.historicalEmissionsPresented && targetYears.all c.emissionTargetsPresented &&
    sites.all fun site => checkpoints.all fun d => (c.siteProgramme site.id d).any Programme.complete

/-- Arts. 2(2)-(4) and 3; Annex points 3-7. The plan's qualitative milestones, quantitative
    targets and measures are subject to all five Art. 3(2) quality criteria. Exclusion of
    offset credits applies both to historical/target emissions accounting and to the plan's
    claimed progress. The scope roster is external to this plan. -/
structure Plan where
  level : Level
  siteData : Nat → Option SiteData
  programme : Date → Option Programme
  companyPresentation : Option CompanyPresentation
  reasonedAndSubstantiated : Bool
  quality : Quality
  milestonesTargetsConsistentWith2050 : Bool
  milestonesTargetsWithinMonitoringAndAllocationRules : Bool
  progressUsesOffsetCredits : Bool

/-- Art. 3. SMART means specific, measurable, achievable, relevant and time-bound.
    Content compliance is independent of the Art. 4 format and of actual achievement. -/
def Plan.content (p : Plan) (purpose : Purpose) (sites : List Site) : Bool :=
  p.level.allowed purpose sites && p.reasonedAndSubstantiated && p.quality.complete &&
    p.milestonesTargetsConsistentWith2050 && p.milestonesTargetsWithinMonitoringAndAllocationRules &&
    !p.progressUsesOffsetCredits && (match p.level with
      | .installation => true
      | .company _ => p.companyPresentation.any fun c => c.complete sites) &&
    (sites.all fun s => (p.siteData s.id).any fun data =>
      data.identification.complete (match p.level with | .installation => false | .company _ => true) &&
      data.boundariesAndGasesMatchPermitAndRules && !data.usesExternalOffsetCredits &&
      data.historyComplete s && data.targetsComplete s) &&
    checkpoints.all fun d => (p.programme d).any Programme.complete

/-- Art. 4(1)-(3). Both an electronic template and a specified file format can satisfy
    the relevant authority's prescription. The national derogation requires a national
    instrument in accordance with the delegated acts under Directive Art. 10a(1). -/
inductive Format where
  | commissionTemplate | commissionFile | nationalTemplate | nationalFile | other
  deriving Repr, DecidableEq

/-- Art. 4(2)-(3). Without a qualifying national mandate the Commission format applies. -/
def Format.accepted (nationalMandate : Bool) : Format → Bool
  | .commissionTemplate | .commissionFile => !nationalMandate
  | .nationalTemplate | .nationalFile => nationalMandate
  | .other => false

/-- Art. 4(1). The Commission's duty is to make an electronic template or specified file
    format available even if a Member State prescribes a national format. -/
def commissionDutyMet (templateAvailable specifiedFileAvailable : Bool) : Bool :=
  templateAvailable || specifiedFileAvailable

/-- Art. 4(2)-(3). Both the establishment and the submission of the plan use an accepted format. -/
def Plan.compliant (p : Plan) (purpose : Purpose) (sites : List Site) (nationalMandate : Bool)
    (established submitted : Format) : Bool :=
  p.content purpose sites && established.accepted nationalMandate && submitted.accepted nationalMandate

/-- Art. 3(1), Annex point 4(b). In any required source/year, an omitted specific target
    defeats the target series even if absolute targets or targets for other units are supplied. -/
theorem missing_specific_target (data : SiteData) (site : Site) {year : Nat} {s : Source}
    (hy : year ∈ targetYears) (hs : s ∈ site.sources year) (hm : data.target year s.id = none) :
    data.targetsComplete site = false := by
  apply Bool.eq_false_iff.mpr
  intro valid
  have every := (Bool.and_eq_true_iff.mp valid).1
  have row := List.all_eq_true.mp (List.all_eq_true.mp every year hy) s hs
  simp [hm] at row

/-- Art. 2(4) and Art. 3(1), Annex points 4-7. A complete plan must actually provide
    a complete programme on each statutory checkpoint. An entry on a nearby date cannot
    repair an omitted five-year period. -/
theorem complete_programme_at_checkpoint (p : Plan) (purpose : Purpose) (sites : List Site)
    (d : Date) (hd : d ∈ checkpoints) (valid : p.content purpose sites = true) :
    (p.programme d).any Programme.complete = true :=
  List.all_eq_true.mp (Bool.and_eq_true_iff.mp valid).2 d hd

/-- Arts. 2(2)-(3) and 3. Emission reductions bought as offsets cannot support a compliant
    plan even if its numerical indicators and submitted format would otherwise be adequate. -/
theorem offsets_preclude_compliance (p : Plan) (purpose : Purpose) (sites : List Site)
    (n : Bool) (a b : Format) (h : p.progressUsesOffsetCredits = true) :
    p.compliant purpose sites n a b = false := by
  simp [Plan.compliant, Plan.content, h]

/-- Art. 1 and recital 2. Company submission is unavailable on the high-emitter route. -/
theorem company_not_high_emitter (a : MainActivity) (sites : List Site) :
    (Level.company a).allowed .highEmittingInstallation sites = false := by
  simp [Level.allowed]

end EuLaw.Climate.NeutralityPlans
