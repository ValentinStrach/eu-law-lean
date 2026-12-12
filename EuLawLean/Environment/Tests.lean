import EuLawLean.Environment.Natura2000
import EuLawLean.Environment.Species
import EuLawLean.Environment.Birds

/-!
# Habitats and Birds Directives: tests

Stylised projects under Art. 6(3) and (4) and species cases under Arts. 12, 14 and 16. The
project facts are invented; the species cases follow the judgments cited (facts simplified).
-/

namespace EuLaw.Environment.Tests

open EuLaw.Time EuLaw.Environment.Natura2000 EuLaw.Environment.Species EuLaw.Environment.Birds

/-! ## Wind farm near an SPA (white-tailed eagle) -/

/-- An SPA classified for the white-tailed eagle (Annex I); no priority habitat affected. -/
def eagleSPA : Site :=
  { name := "Coastal SPA", status := .spa, hostsPriority := false, objectivesAdopted := true }

#guard Bird.whiteTailedEagle.spaTrigger
#guard !Bird.commonBuzzard.spaTrigger

/-- A wind farm 2 km from the SPA. Collision risk cannot be excluded on objective information;
    after the assessment, doubt remains on the eagle population. -/
def windFarm : Project :=
  { name := "Wind farm", managementOfSite := false, significantEffectExcluded := false,
    exclusionReliesOnMitigation := false, scientificDoubtRemains := true,
    integrityReliesOnCompensation := false }

/-- Same wind farm, redesigned (turbine curtailment as mitigation counted in the appropriate
    assessment): no reasonable scientific doubt remains. -/
def windFarmMitigated : Project := { windFarm with scientificDoubtRemains := false }

/-- A screening that excluded effects only thanks to curtailment (People Over Wind). -/
def windFarmScreenedWithMitigation : Project :=
  { windFarm with significantEffectExcluded := true, exclusionReliesOnMitigation := true }

/-- Derogation: no alternative site, RED III presumption of overriding public interest and
    public safety, compensation (new nesting habitat elsewhere). -/
def windDerogation : Derogation :=
  { noAlternative := true, reasons := Reason.ofRenewablePresumption, commissionOpinion := false,
    compensatoryMeasures := true, damageIdentifiedByAssessment := true }

#guard assessmentRequired eagleSPA windFarm
#guard !art6_3Permits eagleSPA windFarm
#guard route eagleSPA windFarm windDerogation == .derogation
#guard informCommission eagleSPA windFarm windDerogation
#guard route eagleSPA windFarmMitigated windDerogation == .integrityAscertained
#guard assessmentRequired eagleSPA windFarmScreenedWithMitigation
-- An alternative site exists: refused.
#guard route eagleSPA windFarm { windDerogation with noAlternative := false } == .refused
-- No compensation: refused.
#guard route eagleSPA windFarm { windDerogation with compensatoryMeasures := false } == .refused
-- Non-priority site: economic IROPI alone suffices.
#guard route eagleSPA windFarm { windDerogation with reasons := [.otherIROPI] } == .derogation

/-- Knocknamona, Joined Cases C-27/25 and C-356/25, paras 72-75, 80-84: a classified
    SPA has generic national targets only at the date of the decision on taller turbines. -/
def spaWithoutObjectives : Site := { eagleSPA with objectivesAdopted := false }
def tallerTurbines : Project := { windFarmMitigated with name := "Increase turbine height" }

-- The report finds no residual adverse effect. The lack of prior site objectives still
-- prevents consent, also when the developer offers overriding reasons and compensation.
#guard route spaWithoutObjectives tallerTurbines windDerogation == .awaitingSiteObjectives
#guard !authorised spaWithoutObjectives tallerTurbines windDerogation
#guard !art6_4Permits spaWithoutObjectives windDerogation
#guard !informCommission spaWithoutObjectives tallerTurbines windDerogation
-- New assessment after objectives have been adopted; the same favourable finding can count.
#guard route eagleSPA tallerTurbines windDerogation == .integrityAscertained

-- Within the wind farm's area of influence, low risk based on generic targets cannot
-- screen the SPA out. A reliable geographical exclusion can remove a different SPA.
def lowCollisionRisk : Project := { tallerTurbines with significantEffectExcluded := true }
#guard route spaWithoutObjectives lowCollisionRisk windDerogation == .awaitingSiteObjectives
#guard route eagleSPA lowCollisionRisk windDerogation == .screenedOut
def distantSPA : Site := { spaWithoutObjectives with name := "Distant SPA in separate catchment" }
def noImpactPathway : Project := { lowCollisionRisk with exclusionIsGeographical := true }
#guard route distantSPA noImpactPathway windDerogation == .screenedOut
#guard !assessmentRequired distantSPA noImpactPathway
-- Reliance on an avoidance measure defeats the proposed geographical exclusion.
#guard route distantSPA { noImpactPathway with exclusionReliesOnMitigation := true }
  windDerogation == .awaitingSiteObjectives
-- Site-management works can be recognised independently of site objectives (para 80).
#guard route spaWithoutObjectives { tallerTurbines with managementOfSite := true }
  windDerogation == .management

-- Commission v Italy, C-304/05, paras 83-84: an inconclusive bird survey does not support
-- a derogation. The earlier windFarm test assumes the assessment identified the damage.
def incompleteBirdSurvey : Derogation := { windDerogation with damageIdentifiedByAssessment := false }
#guard route eagleSPA windFarm incompleteBirdSurvey == .refused
#guard !authorised eagleSPA windFarm incompleteBirdSurvey
#guard !informCommission eagleSPA windFarm incompleteBirdSurvey

/-- Collision deaths of eagles under Birds Art. 9(1)(a) with the RED III presumption of public
    health and safety. -/
def eagleCollisionDerogation : Art9Derogation :=
  { reason := .a_publicHealthSafety, noOtherSatisfactorySolution := true, specifiesArt9_2 := true }

#guard Birds.killingLawful (some eagleCollisionDerogation)
#guard !Birds.killingLawful (some { eagleCollisionDerogation with noOtherSatisfactorySolution := false })

/-! ## Road through a priority habitat -/

/-- An SAC hosting a priority habitat type (e.g. 91E0* alluvial forests). -/
def alluvialSAC : Site :=
  { name := "River SAC", status := .sac, hostsPriority := true, objectivesAdopted := true }

/-- A bypass road crossing the priority habitat: adverse effect on integrity. -/
def bypass : Project :=
  { name := "Bypass road", managementOfSite := false, significantEffectExcluded := false,
    exclusionReliesOnMitigation := false, scientificDoubtRemains := true,
    integrityReliesOnCompensation := false }

/-- The road justified by regional economic development only. -/
def economicReasons : Derogation :=
  { noAlternative := true, reasons := [.otherIROPI], commissionOpinion := false,
    compensatoryMeasures := true, damageIdentifiedByAssessment := true }

#guard route alluvialSAC bypass economicReasons == .refused
-- After a Commission opinion, other IROPI may be raised.
#guard route alluvialSAC bypass { economicReasons with commissionOpinion := true } == .derogation
-- Road safety (accident black spot in the village): public safety, no opinion needed.
#guard route alluvialSAC bypass { economicReasons with reasons := [.publicSafety] } == .derogation
-- Compensatory planting relied on to conclude "no adverse effect" (Briels): still Art. 6(4).
#guard !art6_3Permits alluvialSAC
  { bypass with scientificDoubtRemains := false, integrityReliesOnCompensation := true }
-- On a merely proposed site (Dragaggi), Art. 6(3) does not apply.
#guard route { alluvialSAC with status := .proposedSCI } bypass economicReasons == .outsideArt6_3
-- Art. 5 consultation site: Art. 6(2) only.
#guard (SiteStatus.art5Consultation).art6_2Applies && !(SiteStatus.art5Consultation).art6_3Applies

/-- The site manager's own restoration works (management of the site). -/
example : route alluvialSAC { bypass with managementOfSite := true } economicReasons = .management :=
  rfl

/-! ## Species: annex listings -/

def before : Date := ⟨2025, 7, 13⟩
def after : Date := ⟨2025, 7, 14⟩
def today : Date := ⟨2026, 12, 10⟩

#guard !amended before && amended after && amended today
-- Wolf
#guard regime before .wolf ⟨.germany, .whole⟩ == .strict
#guard regime today .wolf ⟨.germany, .whole⟩ == .managed
#guard regime before .wolf ⟨.spain, .northOfDuero⟩ == .managed
#guard regime before .wolf ⟨.spain, .southOfDuero⟩ == .strict
#guard regime before .wolf ⟨.finland, .reindeerArea⟩ == .managed
#guard regime before .wolf ⟨.finland, .outsideReindeerArea⟩ == .strict
#guard regime before .wolf ⟨.estonia, .whole⟩ == .managed
#guard regime before .wolf ⟨.austria, .whole⟩ == .strict
#guard annexII .wolf ⟨.spain, .northOfDuero⟩ == none
#guard annexII .wolf ⟨.spain, .southOfDuero⟩ == some true
#guard annexII .wolf ⟨.finland, .outsideReindeerArea⟩ == none
-- Brown bear: Annex IV everywhere, Annex II priority except EE, FI, SE.
#guard regime today .brownBear ⟨.sweden, .whole⟩ == .strict
#guard annexII .brownBear ⟨.sweden, .whole⟩ == none
#guard annexII .brownBear ⟨.italy, .whole⟩ == some true
-- Lynx: Estonian population in Annex V only.
#guard regime today .eurasianLynx ⟨.estonia, .whole⟩ == .managed
#guard regime today .eurasianLynx ⟨.finland, .whole⟩ == .strict
#guard annexII .iberianLynx ⟨.spain, .southOfDuero⟩ == some true
-- Otter, beaver
#guard regime today .otter ⟨.france, .whole⟩ == .strict
#guard regime today .beaver ⟨.germany, .whole⟩ == .strict
#guard regime today .beaver ⟨.poland, .whole⟩ == .managed
#guard annexII .beaver ⟨.poland, .whole⟩ == some false
#guard regime today .goldenJackal ⟨.italy, .whole⟩ == .managed
#guard annexII .goldenJackal ⟨.italy, .whole⟩ == none

/-! ## Species cases -/

/-- C-674/17 Tapiola: Finnish "population management" wolf hunting outside the reindeer area,
    with the objective of combating poaching; no evidence that the objective cannot be met
    otherwise, nor that it is appropriate. -/
def tapiolaDerogation : Art16Derogation :=
  { reason := .e_limitedTaking, noSatisfactoryAlternative := false,
    notDetrimentalNational := false, objectiveClearAndAppropriate := false,
    strictlySupervisedSelectiveLimited := true }

def tapiolaDate : Date := ⟨2016, 1, 1⟩
def finlandSouth : Population := ⟨.finland, .outsideReindeerArea⟩

#guard regime tapiolaDate .wolf finlandSouth == .strict
#guard !killingLawful tapiolaDate .wolf finlandSouth .unfavourableInadequate (some tapiolaDerogation)
-- A derogation meeting every condition would be lawful.
#guard killingLawful tapiolaDate .wolf finlandSouth .unfavourableInadequate
  (some { tapiolaDerogation with noSatisfactoryAlternative := true,
                                 notDetrimentalNational := true,
                                 objectiveClearAndAppropriate := true })

/-- C-601/22 WWF Osterreich: Tyrol, a wolf killing sheep on unprotected alpine pastures;
    protective measures not shown impossible, status unfavourable in Austria; damage invoked
    partly future and indirect. -/
def tyrolDerogation : Art16Derogation :=
  { reason := .b_seriousDamage, noSatisfactoryAlternative := false,
    notDetrimentalNational := false, objectiveClearAndAppropriate := true,
    damageSerious := true, damageAttributable := false }

#guard !killingLawful ⟨2022, 7, 1⟩ .wolf ⟨.austria, .whole⟩ .unfavourableBad (some tyrolDerogation)

/-- Wolf culls in Germany, same facts before and after the amendment,
    with a favourable national status and no Art. 16 derogation. -/
def germany : Population := ⟨.germany, .whole⟩

#guard !killingLawful before .wolf germany .favourable none
#guard killingLawful today .wolf germany .favourable none
-- After the amendment an unfavourable status still bars culls (ASCEL, Art. 14).
#guard !killingLawful today .wolf germany .unfavourableInadequate none
-- National law keeping strict protection (recital 6 of 2025/1237).
#guard !killingLawful today .wolf germany .favourable none (nationalStrict := true)

/- C-436/22 ASCEL: Castile and Leon, wolves north of the Duero (Annex V even before 2025),
   national status "unfavourable-inadequate": hunting precluded by Art. 14. -/
#guard regime ⟨2021, 1, 1⟩ .wolf ⟨.spain, .northOfDuero⟩ == .managed
#guard !killingLawful ⟨2021, 1, 1⟩ .wolf ⟨.spain, .northOfDuero⟩ .unfavourableInadequate none

/- C-629/23 Eesti Suurkiskjad: Estonian wolves (Annex V), status assessed at national level;
   if favourable (an IUCN "vulnerable" listing does not prevent this), a hunting quota is
   compatible with Art. 14. -/
#guard killingLawful ⟨2024, 11, 1⟩ .wolf ⟨.estonia, .whole⟩ .favourable none
#guard !killingLawful ⟨2024, 11, 1⟩ .wolf ⟨.estonia, .whole⟩ .unknown none

-- Brown bear (Annex IV): problem bear removal under Art. 16(1)(c) public safety.
#guard killingLawful today .brownBear ⟨.italy, .whole⟩ .unfavourableBad
  (some { reason := .c_publicInterest, noSatisfactoryAlternative := true,
          notDetrimentalNational := true, objectiveClearAndAppropriate := true })
#guard !killingLawful today .brownBear ⟨.italy, .whole⟩ .favourable none

-- Reporting
#guard art17Period 2019 == (2019, 2024) && art17ReportYear 2024 == 2025
#guard art17ReportYear 2013 == 2019
#guard art16ReportIntervalYears == 2

end EuLaw.Environment.Tests
