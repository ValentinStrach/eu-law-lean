import EuLawLean.Climate.NeutralityPlans

/-! # Climate-neutrality plans for an industrial kiln and a district-heating network -/

namespace EuLaw.Climate.NeutralityPlans.Tests

open EuLaw.Time

#guard entryIntoForce == ⟨2023, 11, 23⟩
#guard !intermediateDate ⟨2024, 12, 31⟩
#guard intermediateDate ⟨2025, 12, 31⟩
#guard !intermediateDate ⟨2030, 12, 30⟩
#guard intermediateDate ⟨2030, 12, 31⟩
#guard !intermediateDate ⟨2031, 12, 31⟩
#guard intermediateDate ⟨2055, 12, 31⟩
#guard checkpoints.map Date.year == [2025, 2030, 2035, 2040, 2045, 2050]
#guard checkpoints.all intermediateDate
#guard baselineYears == [2019, 2020, 2021, 2022, 2023]
#guard targetYears.length == 26 && targetYears.contains 2050 && !targetYears.contains 2051

private def identityData : Identification := {
  siteNameAndAddress := true, registryID := true, firstPermitIDAndDate := true
  latestPermitIDAndDate := true, operatorNameAndAddress := true, representativeContact := true
  distinctPrimaryContact := false, primaryContactProvided := false, companyLinkDescribed := true
}

private def clinker : Source := ⟨1, .productSubInstallation, true⟩
private def heat : Source := ⟨2, .fallBackSubInstallation, false⟩
private def site : Site := ⟨601, true, true, fun _ => [clinker, heat], fun _ => true⟩
private def kilnIntensity : SpecificEmissions := ⟨0.77, .annualActivity, true, some (0.77 / 0.693)⟩
private def heatIntensity : SpecificEmissions := ⟨33, .otherSubInstallationProduction, true, none⟩
private def clinkerTarget : AnnualTarget := ⟨⟨0.60, .annualActivity, true, some 10⟩, some 22⟩

-- An illustrative trajectory declines from the recorded intensity to zero by 2050.
-- The target percentage is relative to the baseline; the clinker benchmark comparison
-- is separately expressed relative to the 2021/447 grey-clinker benchmark of 0.693.
private def scheduledTarget (year sourceID : Nat) : AnnualTarget :=
  let remaining : Rat := (2050 - year : Nat)
  let intensity := (if sourceID == 1 then kilnIntensity else heatIntensity).value * remaining / 25
  let row := if sourceID == 1 then
    {kilnIntensity with value := intensity, relativeToBenchmark := some ((1 - intensity / 0.693) * 100)}
    else {heatIntensity with value := intensity}
  ⟨row, some (100 - remaining * 4)⟩

private def completeSite : SiteData where
  identification := identityData
  past _ id := if id == 1 then some kilnIntensity else some heatIntensity
  target y id := some (scheduledTarget y id)
  absoluteHistory := none
  absoluteTargets := none
  absoluteTargetConsistent _ := false
  boundariesAndGasesMatchPermitAndRules := true
  usesExternalOffsetCredits := false

private def furnace : Measure := ⟨true, true, ⟨some 120, true⟩⟩
private def equipment : Investment := ⟨true, [(2028, 820000), (2029, 450000)], some 254000, ⟨some 120, true⟩⟩
private def programme : Programme where
  detailedQualitativeMilestonesCommensurateWithTargets := true
  allRelevantMeasuresAndInvestmentsIncluded := true
  measures := [furnace]
  investments := [equipment]
  enablingConditionsAndInfrastructure := true
  categorySplitFeasible c := c == .electricity
  categoryImpact c := if c == .electricity then some 120 else none

private def kilnPlan : Plan where
  level := .installation
  siteData id := if id == site.id then some completeSite else none
  programme d := if d.year == 2025 then some {programme with
    investments := [], measures := [], categorySplitFeasible := fun _ => false}
    else some programme
  reasonedAndSubstantiated := true
  quality := ⟨true, true, true, true, true⟩
  companyPresentation := none
  milestonesTargetsConsistentWith2050 := true
  milestonesTargetsWithinMonitoringAndAllocationRules := true
  progressUsesOffsetCredits := false

private def accepts (p : Plan) : Bool :=
  p.compliant .highEmittingInstallation [site] false .commissionTemplate .commissionFile
private def withSite (data : SiteData) : Plan :=
  {kilnPlan with siteData := fun _ => some data}
private def withProgramme (prog : Programme) : Plan :=
  {kilnPlan with programme := fun _ => some prog}

-- Art. 3, Annex points 1-3. Distinct permit and contact details, distinct years and sources,
-- and the two different production-denominator exceptions.
#guard accepts kilnPlan
#guard !accepts (withSite {completeSite with identification := {identityData with latestPermitIDAndDate := false}})
#guard !accepts (withSite {completeSite with identification := {identityData with distinctPrimaryContact := true}})
#guard accepts (withSite {completeSite with identification := {identityData with
  distinctPrimaryContact := true, primaryContactProvided := true}})
#guard !accepts (withSite {completeSite with
  past := fun y id => if y == 2020 && id == 2 then none else completeSite.past y id})
#guard !accepts (withSite {completeSite with past := fun _ _ => some {kilnIntensity with relativeToBenchmark := none}})
#guard !accepts (withSite {completeSite with
  past := fun _ _ => some {kilnIntensity with productionBasis := .otherSubInstallationProduction}})
private def siteBasis : SiteData := {completeSite with
  past := fun _ _ => some {kilnIntensity with productionBasis := .otherInstallationProduction}}
#guard !accepts (withSite siteBasis)
#guard (withSite siteBasis).content .highEmittingInstallation [{site with unitActivityBasisFeasible := fun _ => false}]
#guard !accepts (withSite {completeSite with absoluteHistory := some (fun y => if y < 2023 then some 150000 else none)})
#guard accepts (withSite {completeSite with absoluteHistory := some (fun _ => some 150000)})
#guard !accepts (withSite {completeSite with boundariesAndGasesMatchPermitAndRules := false})
#guard !accepts (withSite {completeSite with usesExternalOffsetCredits := true})
#guard !accepts {kilnPlan with progressUsesOffsetCredits := true}

-- Art. 3, Annex points 4-5. A target for 2030 does not fill the 2029 row. Absolute tonnes
-- cannot replace an intensity, its percentage reduction or an applicable benchmark comparison.
private def absolute : AbsoluteTarget :=
  ⟨50000, fun id => if id == 1 then some 30000 else if id == 2 then some 20000 else none⟩
private def absoluteFor (year : Nat) : AbsoluteTarget :=
  let factor := (2050 - year : Nat) / (25 : Rat)
  ⟨absolute.siteTonnes * factor, fun id => (absolute.tonnesBySource id).map (· * factor)⟩
private def absSite : SiteData := {completeSite with
  absoluteTargets := some (fun y => some (absoluteFor y)), absoluteTargetConsistent := fun _ => true}
#guard accepts (withSite absSite)
-- The 50,000 tonne site total covers both sub-installations. For this optional series, a
-- missing split or a total different from the sum cannot be cured by consistent milestones.
private def noSplit : AbsoluteTarget := {absolute with
  tonnesBySource := fun id => if id == 1 then some 50000 else none}
#guard !accepts (withSite {absSite with absoluteTargets := some (fun _ => some noSplit)})
#guard !accepts (withSite {absSite with
  absoluteTargets := some (fun _ => some {absolute with siteTonnes := 51000})})
#guard (AbsoluteTarget.mk 50000 (fun _ => none)).reconciles [clinker]

#guard !accepts (withSite {absSite with target := fun y id =>
  if y == 2029 && id == 1 then none else completeSite.target y id})
#guard !accepts (withSite {absSite with target := fun _ _ => some {clinkerTarget with reductionPercent := none}})
private def missingBenchmark : AnnualTarget :=
  {clinkerTarget with emissions := {clinkerTarget.emissions with relativeToBenchmark := none}}
#guard !accepts (withSite {absSite with target := fun _ _ => some missingBenchmark})
#guard !accepts (withSite {absSite with absoluteTargetConsistent := fun y => y != 2040})
#guard !accepts (withSite {absSite with absoluteTargets := some (fun y => if y == 2050 then none else some absolute)})
#guard !accepts {kilnPlan with programme := fun d =>
  if d == ⟨2040, 12, 31⟩ then none else some programme}
#guard !accepts {kilnPlan with milestonesTargetsConsistentWith2050 := false}
#guard !accepts {kilnPlan with quality := {kilnPlan.quality with timeBound := false}}

-- Annex points 6-7. Mandatory annualised expenditure and individual impacts; only the
-- category split is conditional on feasibility. A genuine zero impact can be reported.
#guard !accepts (withProgramme {programme with investments := [{equipment with datedEuroOutlays := []}]})
#guard !accepts (withProgramme {programme with investments := [{equipment with annualisedEuro := none}]})
#guard !accepts (withProgramme {programme with measures := [{furnace with choiceJustified := false}]})
#guard !accepts (withProgramme {programme with
  categorySplitFeasible := fun c => c == .electricity || c == .efficiencyAndSavings})
#guard accepts (withProgramme {programme with categoryImpact := fun _ => some 0})
#guard !accepts (withProgramme {programme with
  categorySplitFeasible := fun _ => false
  measures := [{furnace with impact := ⟨none, true⟩}]})
#guard !accepts (withProgramme {programme with investments := [{equipment with impact := ⟨some 12, false⟩}]})
#guard !accepts (withProgramme {programme with enablingConditionsAndInfrastructure := false})

-- Art. 1, Art. 2 and Annex point 1(f). The Polish utility operates two linked EU ETS sites.
private def twoSites : List Site := [site, {site with id := 602}]
private def companyDetails : CompanyPresentation := ⟨fun _ => true, fun _ => true, fun _ _ => some programme⟩
private def network : Plan := {kilnPlan with
  companyPresentation := some companyDetails
  level := .company (.electricityProduction true), siteData := fun _ => some completeSite}
#guard network.content (.additionalDistrictHeating .poland) twoSites
#guard !({network with companyPresentation := none} : Plan).content (.additionalDistrictHeating .poland) twoSites
private def missingSiteProgramme : CompanyPresentation := {companyDetails with
  siteProgramme := fun siteID d => if siteID == 602 && d.year == 2045 then none else some programme}
#guard !({network with companyPresentation := some missingSiteProgramme} : Plan).content
  (.additionalDistrictHeating .poland) twoSites
#guard !({network with companyPresentation := some {companyDetails with
  historicalEmissionsPresented := fun y => y != 2020}} : Plan).content (.additionalDistrictHeating .poland) twoSites
#guard !network.content .highEmittingInstallation twoSites
#guard !network.content (.additionalDistrictHeating .germany) twoSites
#guard !({network with level := .company (.electricityProduction false)} : Plan).content
  (.additionalDistrictHeating .poland) twoSites
#guard !({network with siteData := kilnPlan.siteData} : Plan).content (.additionalDistrictHeating .poland) twoSites
#guard !({network with siteData := fun _ => some {completeSite with
  identification := {identityData with companyLinkDescribed := false}}} : Plan).content
  (.additionalDistrictHeating .poland) twoSites
#guard !network.content (.additionalDistrictHeating .poland) [site, {site with id := 602, coveredByETS := false}]
#guard !network.content (.additionalDistrictHeating .poland)
  [site, {site with id := 602, linkedToAndOperatedByApplicant := false}]
#guard kilnPlan.content (.additionalDistrictHeating .czechia) [site]
#guard !(kilnPlan.content (.additionalDistrictHeating .czechia) twoSites)
#guard !network.content (.additionalDistrictHeating .poland) []

-- Art. 4. A mandate can prescribe the national file for both establishment and filing.
#guard commissionDutyMet false true && !commissionDutyMet false false
#guard kilnPlan.compliant .highEmittingInstallation [site] true .nationalTemplate .nationalFile
#guard !kilnPlan.compliant .highEmittingInstallation [site] true .commissionTemplate .nationalFile
#guard !kilnPlan.compliant .highEmittingInstallation [site] false .commissionTemplate .nationalFile
#guard !kilnPlan.compliant .highEmittingInstallation [site] false .commissionTemplate .other

end EuLaw.Climate.NeutralityPlans.Tests
