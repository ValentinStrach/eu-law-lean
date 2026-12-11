import EuLawLean.Chemicals.PlantProtectionProducts

/-!
# Regulation (EC) No 1107/2009: tests

The substances and products below are invented; their hazard profiles mirror typical cases of
the approval practice (a reprotoxic 1B fungicide, an endocrine disruptor for non-target
organisms, a naturally occurring low-risk substance, a foodstuff used as a basic substance).
Dates are day numbers converted back with `Date.ofDays`; holidays only where stated.
-/

namespace EuLaw.Chemicals.PlantProtection.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Chemicals.PlantProtection

/-! ## Approval routes (Arts. 4, 22, 24, Annex II) -/

-- An ordinary herbicide meeting all criteria: Art. 5, at most 10 years, renewal at most 15.
def herbicide : ActiveSubstance := { otherCriteriaMet := true }
#guard route herbicide == some .standard
#guard periodLawful (.active .standard) false 10
#guard !periodLawful (.active .standard) false 11
#guard periodLawful (.active .standard) true 15
#guard !periodLawful (.active .standard) true 16

-- Failing the other criteria (Art. 4(2) and (3)): not approved.
def ineffective : ActiveSubstance := { otherCriteriaMet := false }
#guard route ineffective == none

-- A mutagen 1B is never approved, even against a serious danger (Annex II 3.6.2, Art. 4(7)).
def mutagen : ActiveSubstance :=
  { hazards := { mutagen := some .cat1B }, otherCriteriaMet := true,
    seriousPlantHealthDanger := true, riskMitigation := true }
#guard route mutagen == none

-- A mutagen 2 is no cut-off, but loses the low-risk status (Annex II 5.1.1(a)).
def mutagen2 : ActiveSubstance :=
  { hazards := { mutagen := some .cat2 }, otherCriteriaMet := true,
    lowRisk := { productsLowRisk := true } }
#guard route mutagen2 == some .standard

-- A PBT substance is never approved (Annex II 3.7.2), derogation or not.
def pbt : ActiveSubstance :=
  { hazards := { pbt := true }, otherCriteriaMet := true,
    seriousPlantHealthDanger := true, riskMitigation := true }
#guard route pbt == none

-- A fungicide classified reprotoxic 1B with non-negligible exposure: cut-off (3.6.4).
def fungicide : ActiveSubstance :=
  { hazards := { reprotoxic := some .cat1B }, otherCriteriaMet := true }
#guard cutOff fungicide.hazards
#guard failsFirstStage fungicide.hazards
#guard route fungicide == none
-- The same fungicide used only in closed greenhouses (negligible exposure): candidate for
-- substitution under Annex II point 4, at most 7 years (Art. 24(1)).
def fungicideClosed : ActiveSubstance :=
  { fungicide with hazards := { reprotoxic := some .cat1B, negligibleHumanExposure := true } }
#guard route fungicideClosed == some .candidateForSubstitution
#guard periodLawful (.active .candidateForSubstitution) false 7
#guard !periodLawful (.active .candidateForSubstitution) true 8
-- The reprotoxic 1B fungicide is needed against a serious danger: Art. 4(7), at most 5 years.
def fungicideEmergency : ActiveSubstance :=
  { fungicide with seriousPlantHealthDanger := true, riskMitigation := true }
#guard route fungicideEmergency == some .derogation
#guard periodLawful (.active .derogation) false 5
#guard !periodLawful (.active .derogation) true 6
-- Without risk mitigation measures the derogation is closed.
def fungicideNoMitigation : ActiveSubstance := { fungicideEmergency with riskMitigation := false }
#guard route fungicideNoMitigation == none

-- Art. 4(7) second subparagraph: carcinogen 1B with a threshold may be rescued, without a
-- threshold not.
def carcinogenThreshold : ActiveSubstance :=
  { hazards := { carcinogen := some .cat1B }, otherCriteriaMet := true,
    seriousPlantHealthDanger := true, riskMitigation := true }
#guard route carcinogenThreshold == some .derogation
def carcinogenNoThreshold : ActiveSubstance :=
  { carcinogenThreshold with hazards := { carcinogen := some .cat1B, carcinogenNoThreshold := true } }
#guard route carcinogenNoThreshold == none
def carcinogen1A : ActiveSubstance :=
  { carcinogenThreshold with hazards := { carcinogen := some .cat1A } }
#guard route carcinogen1A == none

-- An endocrine disruptor for humans (3.6.5) is assessed in the second stage only.
def edHuman : ActiveSubstance := { hazards := { edHumans := true }, otherCriteriaMet := true }
#guard cutOff edHuman.hazards
#guard !failsFirstStage edHuman.hazards
#guard route edHuman == none

-- An endocrine disruptor for non-target organisms with negligible exposure (3.8.2): not a
-- cut-off, and not a candidate for substitution (point 4 names only effects in humans).
def edNonTargetClosed : ActiveSubstance :=
  { hazards := { edNonTarget := true, negligibleNonTargetExposure := true },
    otherCriteriaMet := true }
#guard route edNonTargetClosed == some .standard

-- Annex II point 4: a substance with low reference values is a candidate for substitution.
def lowAdi : ActiveSubstance :=
  { otherCriteriaMet := true, substitution := { lowReferenceValues := true } }
#guard route lowAdi == some .candidateForSubstitution

/-! ## Low-risk substances (Art. 22, Annex II point 5) -/

-- A plant extract: no classification, not persistent; up to 15 years (Art. 22(1)).
def extract : ActiveSubstance :=
  { otherCriteriaMet := true, lowRisk := { productsLowRisk := true, soilHalfLifeDays := 5 } }
#guard route extract == some .lowRisk
#guard periodLawful (.active .lowRisk) false 15
#guard !periodLawful (.active .lowRisk) false 16
-- Half-life in soil of 90 days: persistent (5.1.2), so ordinary approval.
def persistentExtract : ActiveSubstance :=
  { extract with lowRisk := { productsLowRisk := true, soilHalfLifeDays := 90 } }
#guard route persistentExtract == some .standard
-- Exactly 60 days is not "more than 60 days".
def borderline : ActiveSubstance :=
  { extract with lowRisk := { productsLowRisk := true, soilHalfLifeDays := 60 } }
#guard route borderline == some .lowRisk
-- Naturally occurring, persistent but no point 5.1.1 exclusion: low-risk anyway.
def naturalPersistent : ActiveSubstance :=
  { extract with
    lowRisk := { productsLowRisk := true, soilHalfLifeDays := 90, naturallyOccurring := true } }
#guard route naturalPersistent == some .lowRisk
-- Skin sensitiser category 1 (5.1.1(a)): not low-risk.
def sensitiser : ActiveSubstance :=
  { extract with lowRisk := { productsLowRisk := true, otherExclusion := true } }
#guard route sensitiser == some .standard
-- A micro-organism meeting the point 5.2 criteria.
def bacterium : ActiveSubstance :=
  { otherCriteriaMet := true,
    lowRisk := { productsLowRisk := true, isMicroOrganism := true, microOrganismLowRisk := true } }
#guard route bacterium == some .lowRisk

/-! ## Basic substances (Art. 23) -/

-- A foodstuff (Art. 23(1) third subparagraph) with favourable evaluations: unlimited period.
def vinegarLike : BasicSubstance :=
  { substanceOfConcern := false, inherentEdNeuroImmuno := false,
    predominantlyPlantProtection := false, placedAsProduct := false, foodstuff := true,
    otherEvaluationsShowNoHarm := true }
#guard basicApprovable vinegarLike
#guard capYears .basic false == none
#guard periodLawful .basic true 100
-- A substance predominantly used for plant protection is not basic (Art. 23(1)(c)).
def predominant : BasicSubstance :=
  { vinegarLike with foodstuff := false, predominantlyPlantProtection := true }
#guard !basicApprovable predominant

/-! ## Renewal application (Art. 15(1)) and grace periods (Art. 20(2)) -/

-- Approval expiring on 15 December 2029: apply by 15 December 2026.
#guard renewalApplicationTimely ⟨2026, 12, 15⟩ ⟨2029, 12, 15⟩
#guard !renewalApplicationTimely ⟨2026, 12, 16⟩ ⟨2029, 12, 15⟩
#guard graceLawful .notHealthOrEnvironment ⟨6, 12⟩
#guard !graceLawful .notHealthOrEnvironment ⟨7, 11⟩
#guard graceLawful .immediateConcern ⟨0, 0⟩
#guard !graceLawful .immediateConcern ⟨0, 1⟩

/-! ## Approval procedure time limits (Arts. 9, 11, 12, 13, 23) -/

-- Application received on Monday 5 January 2026: admissibility check by 19 February 2026.
#guard Date.ofDays (admissibilityDeadline [] ⟨2026, 1, 5⟩) == ⟨2026, 2, 19⟩
-- Admissibility notified on 2 March 2026: draft assessment report by 2 March 2027.
#guard Date.ofDays (darDeadline [] ⟨2026, 3, 2⟩ 0) == ⟨2027, 3, 2⟩
-- Additional information requested on 1 September 2026 until 1 January 2027, received on
-- 1 November 2026: 61 days of extension, the report is due on Sunday 2 May 2027, so Monday 3 May.
def addInfo : AdditionalPeriod :=
  { setOn := ⟨2026, 9, 1⟩, grantedUntil := ⟨2027, 1, 1⟩, receivedOn := some ⟨2026, 11, 1⟩ }
#guard addInfo.lawful maxDarExtensionMonths
#guard addInfo.days == 61
#guard Date.ofDays (darDeadline [] ⟨2026, 3, 2⟩ addInfo.days) == ⟨2027, 5, 3⟩
-- Nothing received: the whole period granted counts (122 days).
def addInfoMissed : AdditionalPeriod := { addInfo with receivedOn := none }
#guard addInfoMissed.days == 122
-- A period of 7 months exceeds the 6-month maximum of Art. 11(3).
def addInfoTooLong : AdditionalPeriod := { addInfo with grantedUntil := ⟨2027, 4, 1⟩ }
#guard !addInfoTooLong.lawful maxDarExtensionMonths
-- Comments period ending on 1 June 2026: conclusion by 29 September 2026, 29 October 2026
-- with an expert consultation, and 29 March 2027 if 150 days of additional information are added.
#guard Date.ofDays (efsaConclusionDeadline [] ⟨2026, 6, 1⟩ false 0) == ⟨2026, 9, 29⟩
#guard Date.ofDays (efsaConclusionDeadline [] ⟨2026, 6, 1⟩ true 0) == ⟨2026, 10, 29⟩
#guard Date.ofDays (efsaConclusionDeadline [] ⟨2026, 6, 1⟩ true (maxApplicantInfoDays + maxRmsAssessmentDays)) == ⟨2027, 3, 29⟩
-- Conclusion received on 30 October 2026: review report by 30 April 2027.
#guard Date.ofDays (reviewReportDeadline [] ⟨2026, 10, 30⟩) == ⟨2027, 4, 30⟩
-- Art. 23(4): opinion requested on 30 November 2026, due 28 February 2027 (a Sunday): 1 March.
#guard Date.ofDays (efsaOpinionDeadline [] ⟨2026, 11, 30⟩) == ⟨2027, 3, 1⟩

/-! ## Zones (Annex I) and mutual recognition (Arts. 40 to 42) -/

#guard zoneOf .LT == .north
#guard zoneOf .DE == .centre
#guard zoneOf .FR == .south
#guard zoneOf .HR == .south
#guard (zoneMembers .centre).contains .PL

-- Germany to Austria, field use: same zone, must authorise under the same conditions.
def deAt : MRApplication := { reference := .DE, target := .AT, use := .field }
#guard mrOutcome deAt [some (.active .standard)] false == .mustAuthorise
-- ... unless the product contains a candidate for substitution (Art. 41(2)(b)).
#guard mrOutcome deAt [some (.active .standard), some (.active .candidateForSubstitution)] false == .mayAuthorise
-- Germany to France, field use, first use in Zone C: eligible under Art. 40(1)(b), discretionary.
def deFr : MRApplication := { reference := .DE, target := .FR, use := .field }
#guard mrOutcome deFr [some (.active .standard)] false == .mayAuthorise
-- The German authorisation was already used in Italy (Zone C): not eligible.
def deFrUsed : MRApplication := { deFr with usedInTargetZone := true }
#guard mrOutcome deFrUsed [some (.active .standard)] false == .notEligible
-- Greenhouse use: regardless of zone (Art. 40(1)(c)), and binding.
def deFrGreenhouse : MRApplication := { deFrUsed with use := .greenhouse }
#guard mrOutcome deFrGreenhouse [some (.active .standard)] false == .mustAuthorise
-- No mutual recognition with oneself.
def deDe : MRApplication := { reference := .DE, target := .DE, use := .field }
#guard mrOutcome deDe [some (.active .standard)] false == .notEligible

-- Christmas and New Year holidays.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
-- Art. 42(2): application received on 27 August 2026, 120 days end on Friday 25 December 2026
-- (a holiday), so Monday 28 December.
#guard Date.ofDays (mutualRecognitionDeadline hol ⟨2026, 8, 27⟩) == ⟨2026, 12, 28⟩
-- Art. 37(1): zonal application received on 25 December 2025: decision by 28 December 2026.
#guard Date.ofDays (zonalDecisionDeadline hol ⟨2025, 12, 25⟩ 0) == ⟨2026, 12, 28⟩
-- Art. 43(2) and (5): approval renewed on 28 February 2026.
#guard Date.ofDays (renewalInfoDeadline [] ⟨2026, 2, 28⟩) == ⟨2026, 5, 28⟩
#guard Date.ofDays (authorisationRenewalDeadline [] ⟨2026, 2, 28⟩) == ⟨2027, 3, 1⟩

/-! ## Products (Arts. 28, 29, 32, 47) -/

-- Art. 28(2)(a): a product made only of basic substances needs no authorisation.
#guard mayBePlacedOnMarket [some .basic] .ordinary false false
#guard !mayBePlacedOnMarket [some (.active .standard)] .ordinary false false
#guard mayBePlacedOnMarket [some (.active .standard)] .ordinary false true
#guard mayBePlacedOnMarket [some (.active .standard)] (.forThirdCountry true) false false
#guard !mayBePlacedOnMarket [some (.active .standard)] (.forOtherMemberState false true) false false

-- Art. 29(1): an approved herbicide product; with an unapproved substance; with an Annex III
-- co-formulant.
def product : ProductAssessment := { substances := [some (.active .standard)] }
#guard meetsArt29 product
def productUnapproved : ProductAssessment := { substances := [some (.active .standard), none] }
#guard !meetsArt29 productUnapproved
def productAnnexIII : ProductAssessment := { product with coformulantInAnnexIII := true }
#guard !meetsArt29 productAnnexIII
-- C-616/17: the cumulative effects of the constituents are part of point (e).
def productCocktail : ProductAssessment := { product with meetsArt4_3 := false }
#guard !meetsArt29 productCocktail

-- Art. 32(1): approvals expiring on 31 May 2030 and 31 December 2028.
#guard maxAuthorisationEnd [⟨2030, 5, 31⟩, ⟨2028, 12, 31⟩] == some ⟨2029, 12, 31⟩

-- Art. 47: two low-risk substances; with an ordinary substance it is not a low-risk product.
def lrp : LowRiskProduct := { substances := [some (.active .lowRisk), some (.active .lowRisk)] }
#guard isLowRiskProduct lrp
def lrpMixed : LowRiskProduct := { substances := [some (.active .lowRisk), some (.active .standard)] }
#guard !isLowRiskProduct lrpMixed
def lrpMitigation : LowRiskProduct := { lrp with specificRiskMitigationNeeded := true }
#guard !isLowRiskProduct lrpMitigation

/-! ## Comparative assessment (Art. 50) -/

def safer : ComparativeAssessment :=
  { saferAlternative := true, noSignificantDisadvantage := true, diversityAdequate := true,
    minorUsesConsidered := true }
#guard mustRefuseOrRestrict safer false
#guard !mustRefuseOrRestrict safer true
def costly : ComparativeAssessment := { safer with noSignificantDisadvantage := false }
#guard !mustRefuseOrRestrict costly false
-- Decision of 1 July 2026: takes effect on 1 July 2029, or at the end of the approval if earlier.
#guard withdrawalTakesEffect ⟨2026, 7, 1⟩ ⟨2031, 1, 31⟩ == ⟨2029, 7, 1⟩
#guard withdrawalTakesEffect ⟨2026, 7, 1⟩ ⟨2028, 3, 31⟩ == ⟨2028, 3, 31⟩

/-! ## Parallel trade (Art. 52) -/

def sameProduct : ParallelTradeProduct :=
  { sameManufacture := true, identicalSpecification := true, equivalentCoformulants := true }
#guard parallelRoute sameProduct == .permit
def otherCoformulants : ParallelTradeProduct := { sameProduct with equivalentCoformulants := false }
#guard parallelRoute otherCoformulants == .fullAuthorisation
def emergencyOrigin : ParallelTradeProduct := { sameProduct with originUnder53or54 := true }
#guard parallelRoute emergencyOrigin == .notApplicable
-- Complete application on Monday 2 November 2026: 45 working days end on 6 January 2027; an
-- information request interrupting 14 days moves it to 20 January 2027.
#guard Date.ofDays (parallelPermitDeadline hol ⟨2026, 11, 2⟩ 0) == ⟨2027, 1, 6⟩
#guard Date.ofDays (parallelPermitDeadline hol ⟨2026, 11, 2⟩ 14) == ⟨2027, 1, 20⟩
-- Information requested on Friday 18 December 2026: due within 10 working days, 5 January 2027.
#guard Date.ofDays (infoExchangeDeadline hol ⟨2026, 12, 18⟩) == ⟨2027, 1, 5⟩
-- Art. 52(6): reference withdrawn at the holder's request while compliant.
#guard permitExpiry ⟨2030, 10, 31⟩ (some ⟨2027, 6, 30⟩) true == ⟨2030, 10, 31⟩
#guard permitExpiry ⟨2030, 10, 31⟩ (some ⟨2027, 6, 30⟩) false == ⟨2027, 6, 30⟩

/-! ## Emergency authorisations (Art. 53) -/

def emergency : EmergencyAuthorisation :=
  { days := 120, dangerNotContainable := true, limitedControlledUse := true }
#guard emergencyLawful emergency
def emergencyLong : EmergencyAuthorisation := { emergency with days := 121 }
#guard !emergencyLawful emergencyLong
def emergencyGMO : EmergencyAuthorisation := { emergency with unacceptedGMO := true }
#guard !emergencyLawful emergencyGMO
#guard Date.ofDays (emergencyOpinionDeadline [] ⟨2027, 1, 31⟩) == ⟨2027, 3, 1⟩

/-! ## Data protection (Art. 59) -/

-- First authorisation on 15 March 2026. Extensions: by the holder in 2027 (counts), by the holder
-- but extrapolated (no), by the holder after 5 years (no), by a third party (no).
def exts : List MinorUseExtension :=
  [⟨⟨2027, 1, 10⟩, true, false⟩, ⟨⟨2027, 2, 1⟩, true, true⟩, ⟨⟨2031, 6, 1⟩, true, false⟩,
   ⟨⟨2028, 1, 1⟩, false, false⟩]
#guard protectionEnd false ⟨2026, 3, 15⟩ exts == ⟨2036, 6, 15⟩
-- 15 March 2031 is exactly 5 years after: still in time.
#guard qualifies ⟨2026, 3, 15⟩ ⟨⟨2031, 3, 15⟩, true, false⟩
#guard !qualifies ⟨2026, 3, 15⟩ ⟨⟨2031, 3, 16⟩, true, false⟩
#guard protectionMonths false 0 == 120
#guard protectionMonths false 12 == 156
#guard protectionMonths false 20 == 156
#guard protectionMonths true 0 == 156
#guard protectionMonths true 8 == 180
#guard protectionMonths true 30 == 180
#guard studyProtected true true true false false
#guard !studyProtected true true true true false
#guard !studyProtected true false true false false

end EuLaw.Chemicals.PlantProtection.Tests
