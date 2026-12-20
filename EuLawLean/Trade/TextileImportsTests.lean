import EuLawLean.Trade.TextileImports

/-!
# Regulation (EU) 2015/936: tests

Hypothetical cases, no real import transaction or committee vote is encoded. Time limits use
Regulation 1182/71 with no public holidays unless stated, and working days skip weekends.
-/

namespace EuLaw.Trade.TextileImportsTests

open EuLaw.Trade.TextileImports EuLaw.Institutions EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)
open EuLaw.Institutions.MemberState

/-! ## Arts. 1 and 2: scope, origin and free importation -/

/-- A cotton yarn in Combined Nomenclature Section XI, with no agreement. -/
def cottonYarn : Product := ⟨true, false, false⟩

#guard cottonYarn.inScope
#guard (Product.mk false true false).inScope
#guard !(Product.mk true false true).inScope
#guard !(Product.mk false false false).inScope

-- Art. 1(2): Section B CN codes are excluded from the category classification.
#guard classifiedInCategories true true false == false
#guard classifiedInCategories true false false == true
#guard classifiedInCategories false false true == true

-- Art. 1(3): origin requires the Union rules in force and proof of origin.
#guard (OriginCheck.mk true true).originating
#guard !(OriginCheck.mk true false).originating
#guard !(OriginCheck.mk false true).originating

/-- An ordinary import from a third country outside Annex II. -/
def thirdCountryFree : ImportCase :=
  { inScope := true, countryInAnnexII := false, productInAnnexIII := false,
    productInAnnexIV := false, annualLimitEstablished := false,
    chapterIIIMeasure := false, specificRule := false, authorisationPresent := false }

#guard thirdCountryFree.freeImport
#guard thirdCountryFree.releasePermitted
#guard !thirdCountryFree.requiresImportAuthorisation
#guard !thirdCountryFree.hasAnnexIIILimit

-- Art. 2: Chapter III measures and specific rules remove the free-import status.
#guard !({ thirdCountryFree with chapterIIIMeasure := true }).freeImport
#guard !({ thirdCountryFree with specificRule := true }).freeImport
#guard !({ thirdCountryFree with inScope := false }).freeImport

/-- A Democratic People's Republic of Korea product listed in Annex III (category 21). -/
def annexIIICase : ImportCase :=
  { thirdCountryFree with countryInAnnexII := true, productInAnnexIII := true }

#guard annexIIICase.hasAnnexIIILimit
#guard annexIIICase.requiresImportAuthorisation
#guard !annexIIICase.freeImport
#guard !annexIIICase.freeImportAnnexII
#guard !annexIIICase.releasePermitted
#guard ({ annexIIICase with authorisationPresent := true }).releasePermitted

/-- An Annex IV product of the Democratic People's Republic of Korea before any limit. -/
def annexIVCase : ImportCase :=
  { thirdCountryFree with countryInAnnexII := true, productInAnnexIV := true }

#guard !annexIVCase.freeImport
#guard !annexIVCase.freeImportAnnexII
#guard !annexIVCase.releasePermitted
#guard !({ annexIVCase with authorisationPresent := true }).releasePermitted
#guard !({ annexIVCase with annualLimitEstablished := true }).releasePermitted
#guard ({ annexIVCase with annualLimitEstablished := true, authorisationPresent := true }).releasePermitted
#guard ({ annexIVCase with annualLimitEstablished := true }).requiresImportAuthorisation

-- Art. 3(4): another Annex II product is free absent Chapter III and specific rules.
#guard ({ thirdCountryFree with countryInAnnexII := true }).freeImportAnnexII
#guard !({ thirdCountryFree with countryInAnnexII := true, specificRule := true }).freeImportAnnexII

-- Art. 4(1): re-imports after processing outside Annex II are not subject to quantitative limits.
#guard !reimportSubjectToQuantitativeLimits false false false
#guard reimportSubjectToQuantitativeLimits false true false
#guard reimportSubjectToQuantitativeLimits false false true
#guard reimportSubjectToQuantitativeLimits true false false

-- Art. 3(2): annual quantitative limits are charged per authorised import.
def category21Quota : AnnualQuota := ⟨3416, 100⟩

#guard category21Quota.remaining == 3316
#guard category21Quota.charge 200 == some ⟨3416, 300⟩
#guard category21Quota.charge 3316 == some ⟨3416, 3416⟩
#guard category21Quota.charge 3317 == none
#guard (category21Quota.charge 500).map AnnualQuota.remaining == some 2816

/-! ## Art. 5: Committee review and adaptation of the Annexes -/

#guard committeeMayConsider true
#guard !committeeMayConsider false
#guard annexAdaptationAllowed true
#guard adaptationAnnexes == [3, 4, 5, 6]

/-! ## Arts. 6 and 24: monthly and annual reporting -/

-- January 2026 ends on Saturday; 30 days later is Monday 2 March 2026.
#guard monthlyImportReportingDeadline [] ⟨2026, 1, 31⟩ ==
  (⟨2026, 3, 2⟩ : Date).toDays
-- A public holiday on 2 March extends the deadline to 3 March.
#guard monthlyImportReportingDeadline [⟨2026, 3, 2⟩] ⟨2026, 1, 31⟩ ==
  (⟨2026, 3, 3⟩ : Date).toDays
#guard annualExportReportingDeadline 2027 == (⟨2027, 3, 31⟩ : Date)
#guard productionConsumptionDataProcedure true
#guard reportingTimeLimitAlterationAllowed true
#guard urgentStatisticsObligation true
#guard !urgentStatisticsObligation false

-- Art. 24 uses the same 30-day period after the end of the month.
#guard quantitativeImportReportingDeadline [] ⟨2026, 2, 28⟩ ==
  (⟨2026, 3, 30⟩ : Date).toDays
#guard quantitativeImportReportingDeadline [] ⟨2026, 2, 28⟩ ==
  monthlyImportReportingDeadline [] ⟨2026, 2, 28⟩

/-! ## Arts. 7 and 8: investigation -/

#guard investigationStart true false == .initiate
#guard investigationStart true true == .initiate
#guard investigationStart false true == .informMemberState
#guard investigationStart false false == .noAction
#guard !oralHearingMandatory false true true
#guard !oralHearingMandatory true false true
#guard !oralHearingMandatory true true false
#guard oralHearingMandatory true true true
#guard !factsAvailableAllowed false false
#guard factsAvailableAllowed true false
#guard factsAvailableAllowed false true
#guard !mustInformRequestingMemberState true false true
#guard !mustInformRequestingMemberState true true false
#guard mustInformRequestingMemberState true true true
#guard investigationOutcome false == .closeInvestigation
#guard investigationOutcome true == .chapterIIIMeasures
#guard investigationClosureProcedure true

/-! ## Art. 9: confidentiality -/

/-- Justified confidential information with no permission to disclose. -/
def confidentialItem : ConfidentialInfo :=
  { isConfidential := true, permissionToDisclose := false, requestJustified := true,
    wantsPublic := false, authorisesGeneral := false, authorisesSummary := false,
    usedForRequestedPurpose := true, protectsBusinessSecrets := true }

#guard !confidentialItem.mayDisclose
#guard ({ confidentialItem with permissionToDisclose := true }).mayDisclose
#guard ({ confidentialItem with isConfidential := false }).mayDisclose
-- An unjustified request may be disregarded where no disclosure is authorised.
#guard ({ confidentialItem with requestJustified := false }).mayDisclose
#guard !({ confidentialItem with requestJustified := false, wantsPublic := true }).mayDisclose
#guard !({ confidentialItem with requestJustified := false, authorisesGeneral := true }).mayDisclose
#guard !({ confidentialItem with requestJustified := false, authorisesSummary := true }).mayDisclose
#guard confidentialItem.usePermitted
#guard !({ confidentialItem with usedForRequestedPurpose := false }).usePermitted
#guard confidentialByEffect true
#guard !confidentialByEffect false
#guard mayReferToGeneralInformation true
#guard !mayReferToGeneralInformation false

/-! ## Art. 10: injury examination -/

/-- A complete injury assessment covering all ten impact factors. -/
def completeInjury : InjuryAssessment :=
  { volumeIncrease := true, priceUndercutting := true, impactFactors := InjuryFactor.all,
    countryInAnnexII := true, economicSystemTakenIntoAccount := true,
    threatAlleged := true, threatClearlyForeseeable := true,
    exportRateIncreaseExamined := true, exportCapacityExamined := true,
    likelihoodExportsToUnionExamined := true }

#guard InjuryFactor.all.length == 10
#guard completeInjury.allImpactFactorsCovered
#guard !({ completeInjury with impactFactors := [InjuryFactor.production] }).allImpactFactorsCovered
#guard completeInjury.economicSystemConditionMet
#guard !({ completeInjury with economicSystemTakenIntoAccount := false }).economicSystemConditionMet
-- For a country outside Annex II, Art. 10(2) imposes no economic-system condition.
#guard ({ completeInjury with countryInAnnexII := false, economicSystemTakenIntoAccount := false }).economicSystemConditionMet
#guard completeInjury.threatConditionMet
#guard !({ completeInjury with threatClearlyForeseeable := false }).threatConditionMet
#guard !({ completeInjury with exportCapacityExamined := false }).threatConditionMet
#guard !({ completeInjury with likelihoodExportsToUnionExamined := false }).threatConditionMet
#guard ({ completeInjury with threatAlleged := false }).threatConditionMet

/-! ## Art. 11: Union surveillance -/

/-- A non-Annex II import threatening injury to Union production. -/
def surveillanceCase : SurveillanceCase :=
  { requestedByMemberState := true, ownInitiative := false, countryInAnnexII := false,
    liberalisedAtUnionLevel := false, threatToUnionProduction := true,
    unionEconomicInterests := false }

#guard surveillanceCase.mayAdopt
#guard surveillanceCase.mayAdoptKind .retrospective
#guard surveillanceCase.mayAdoptKind .prior
#guard !({ surveillanceCase with requestedByMemberState := false }).mayAdopt
#guard !({ surveillanceCase with threatToUnionProduction := false }).mayAdopt
#guard !({ surveillanceCase with countryInAnnexII := true }).mayAdopt
#guard ({ surveillanceCase with countryInAnnexII := true, liberalisedAtUnionLevel := true, threatToUnionProduction := false, unionEconomicInterests := true, requestedByMemberState := false, ownInitiative := true }).mayAdopt
#guard surveillanceNormallyLimited
#guard surveillanceProcedureOk true

/-! ## Arts. 14, 15 and 16: surveillance documents and regional measures -/

-- Application submitted on Thursday 15 January 2026.
def submission : Date := ⟨2026, 1, 15⟩
-- Deemed receipt after 3 working days is Tuesday 20 January 2026.
#guard deemedReceiptDeadline [] submission == (⟨2026, 1, 20⟩ : Date).toDays
-- With a holiday on Monday 19 January, deemed receipt is Wednesday 21 January.
#guard deemedReceiptDeadline [⟨2026, 1, 19⟩] submission ==
  (⟨2026, 1, 21⟩ : Date).toDays
-- Issue within 5 working days of receipt on 15 January is Thursday 22 January.
#guard surveillanceDocumentIssueDeadline [] submission ==
  (⟨2026, 1, 22⟩ : Date).toDays
-- Five working days after deemed receipt on 20 January is Tuesday 27 January.
#guard addWorkingDays [] (deemedReceiptDeadline [] submission) 5 ==
  (⟨2026, 1, 27⟩ : Date).toDays
#guard addWorkingDays [] submission.toDays 8 == (⟨2026, 1, 27⟩ : Date).toDays
#guard freeOfCharge false
#guard !freeOfCharge true
#guard applicationMayRequestAnyQuantity germany 12345
#guard annexVIFormUsed true
#guard art21AppliesMutatisMutandis
#guard surveillanceValidThroughoutUnion germany 7
#guard surveillanceValidThroughoutUnion france 12
#guard !surveillanceUseWithinValidity none ⟨2026, 6, 1⟩
#guard surveillanceUseWithinValidity (some ⟨2026, 12, 31⟩) ⟨2026, 12, 31⟩
#guard !surveillanceUseWithinValidity (some ⟨2026, 12, 31⟩) ⟨2027, 1, 1⟩
#guard certificateOfOriginRequired true
#guard regionalAuthorisationReplacesDocument true
#guard priorSurveillanceDocumentRequired true

#guard surveillanceModificationAllowed true true .reduceValidity
#guard surveillanceModificationAllowed true true .subjectToConditions
#guard surveillanceModificationAllowed true true .revocationClause
#guard surveillanceModificationAllowed true true .priorInformationAndConsultation
#guard !surveillanceModificationAllowed false true .reduceValidity
#guard !surveillanceModificationAllowed true false .reduceValidity

#guard regionalMeasureAllowed true true true
#guard !regionalMeasureAllowed true false true
#guard !regionalMeasureAllowed true true false
#guard regionalMeasureConstraintsOk true true
#guard !regionalMeasureConstraintsOk false true

/-! ## Arts. 12 and 13: safeguard measures and urgency -/

/-- A non-Annex II surge causing serious injury. -/
def safeguardSurge : SafeguardCase :=
  { requestedByMemberState := true, ownInitiative := false, countryInAnnexII := false,
    liberalisedAtUnionLevel := false, increasedAbsolute := true, increasedRelative := false,
    conditions := false, seriousInjury := true, threatOfSeriousInjury := false,
    unionEconomicInterests := false }

#guard safeguardSurge.tradeChange
#guard safeguardSurge.conditionsMet
#guard safeguardSurge.mayAlterImportRules
#guard safeguardSurge.authorisationRequired
#guard !({ safeguardSurge with requestedByMemberState := false }).mayAlterImportRules
#guard !({ safeguardSurge with seriousInjury := false }).conditionsMet
#guard ({ safeguardSurge with increasedAbsolute := false, increasedRelative := true, seriousInjury := false, threatOfSeriousInjury := true }).conditionsMet
#guard !({ safeguardSurge with increasedAbsolute := false, increasedRelative := false, conditions := true, seriousInjury := false, threatOfSeriousInjury := false }).conditionsMet
-- An Annex II liberalised import may be restricted for Union economic interests alone.
#guard ({ safeguardSurge with countryInAnnexII := true, liberalisedAtUnionLevel := true, increasedAbsolute := false, seriousInjury := false, unionEconomicInterests := true }).mayAlterImportRules
#guard safeguardDelegatedActRequired
#guard preExistingShipmentAllowed true true false false
#guard preExistingShipmentAllowed true true true true
#guard !preExistingShipmentAllowed false true false false
#guard !preExistingShipmentAllowed true false false false
#guard !preExistingShipmentAllowed true true true false

/-- A case meeting all five Art. 13 urgency conditions. -/
def emergency : EmergencyCase := ⟨true, true, true, true, true⟩

#guard emergency.urgencyProcedureApplies
#guard !({ emergency with irreparableDamageWithoutMeasures := false }).urgencyProcedureApplies
#guard !({ emergency with art12ConditionsMet := false }).urgencyProcedureApplies
#guard !({ emergency with annexICategoryNotUnderQuantitativeRestriction := false
    }).urgencyProcedureApplies
#guard !({ emergency with shouldBeSubjectToQuantitativeLimitsOrSurveillance := false
    }).urgencyProcedureApplies
#guard !({ emergency with imperativeGroundsOfUrgency := false }).urgencyProcedureApplies

/-! ## Arts. 17 to 23: management of quantitative limits -/

/-- A Union quantitative limit pool with 500 units, 100 already allocated. -/
def pool : QuotaPool := ⟨500, 100⟩

#guard pool.remaining == 400
#guard pool.confirm 150 == some ⟨500, 250⟩
#guard pool.confirm 400 == some ⟨500, 500⟩
#guard pool.confirm 401 == none
#guard (pool.confirm 150).map QuotaPool.remaining == some 250
-- First come, first served: the earlier request is processed first.
#guard confirmInOrder pool 200 150 == some ⟨500, 450⟩
#guard confirmInOrder pool 350 100 == none
#guard confirmInOrder pool 401 1 == none
#guard QuotaPool.returnUnused ⟨500, 300⟩ 120 == ⟨500, 180⟩
#guard (QuotaPool.returnUnused pool 40).remaining == 440
#guard pastPerformanceReserve 1000 2500 == 250
#guard pastPerformanceReserve 1000 10000 == 1000
#guard mayDivideIntoTranches true true
#guard !mayDivideIntoTranches true false
#guard mayReserveForPastPerformance true
#guard electronicNotificationRequired false
#guard !electronicNotificationRequired true
#guard returnUnusedAutomatic false
#guard implementationMeasureAllowed true
#guard mayApplyToChosenMemberState germany france
#guard pastPerformanceEvidenceRequired true true
#guard !pastPerformanceEvidenceRequired true false
#guard !pastPerformanceEvidenceRequired false true

-- Art. 19: Commission decision notified on Thursday 15 January 2026.
#guard authorisationIssueDeadline [] submission none == (⟨2026, 1, 22⟩ : Date).toDays
#guard authorisationIssueDeadline [] submission (some 2) ==
  (⟨2026, 1, 19⟩ : Date).toDays
#guard authorisationReportDeadline [] submission == (⟨2026, 1, 29⟩ : Date).toDays
#guard securityMayBeRequired true true
#guard !securityMayBeRequired true false
#guard !securityMayBeRequired false true

-- Art. 21: validity of 9 months, capped at the end of a shorter month.
#guard authorisationValidityMonths none == 9
#guard authorisationValidityMonths (some 6) == 6
#guard authorisationExpiry ⟨2026, 1, 31⟩ none == (⟨2026, 10, 31⟩ : Date)
#guard authorisationExpiry ⟨2026, 5, 31⟩ none == (⟨2027, 2, 28⟩ : Date)
#guard authorisationExpiry ⟨2026, 5, 31⟩ (some 6) == (⟨2026, 11, 30⟩ : Date)
#guard validityModificationAllowed true true
#guard !validityModificationAllowed false true
#guard !validityModificationAllowed true false
#guard authorisationValidAnywhere 9
#guard regionalLimitAllowsPreShipped true true
#guard !regionalLimitAllowsPreShipped true false
#guard regionalLimitAllowsPreShipped false false
#guard electronicApplicationAllowed true true
#guard !electronicApplicationAllowed true false
#guard paperReplacementAllowed true true true
#guard !paperReplacementAllowed true true false
#guard electronicAuthorisationAllowed true
#guard bankruptcyReleaseAllowed true true true true
#guard !bankruptcyReleaseAllowed true true true false

-- Arts. 22 and 23: transfer and extension of unused authorisations.
#guard !transferAuthorisationAllowed false true
#guard transferAuthorisationAllowed true true
#guard hasUnusedQuantity 100 99
#guard !hasUnusedQuantity 100 100
#guard !hasUnusedQuantity 100 101
#guard validityExtensionAllowed 100 90 true true
#guard !validityExtensionAllowed 100 100 true true
#guard !validityExtensionAllowed 100 90 false true
#guard !validityExtensionAllowed 100 90 true false

/-! ## Art. 30: Textile Committee -/

def allInFavour : Ballot := ballot2026 (fun _ => .inFavour)
def allAgainst : Ballot := ballot2026 (fun _ => .against)
def allAbstain : Ballot := ballot2026 (fun _ => .abstain)

#guard allInFavour.length == 27
#guard examinationOutcome allInFavour == .mustAdopt
#guard examinationOutcome allAgainst == .cannotAdopt
#guard examinationOutcome allAbstain == .mayAdopt
-- Advisory procedure: the Commission may always adopt.
#guard advisoryOutcome allAgainst == .mayAdopt
#guard advisoryOutcome allInFavour == .mayAdopt
#guard textileCommitteeWithin182

/-! ## Arts. 31, 32 and 35: delegated acts -/

#guard delegationStart == (⟨2014, 2, 20⟩ : Date)
#guard delegationEnd == some (⟨2019, 2, 20⟩ : Date)
#guard delegationReportDeadline == some (⟨2018, 5, 20⟩ : Date)
#guard delegationExtensionOppositionDeadline == some (⟨2018, 11, 20⟩ : Date)
#guard tacitExtension false false
#guard !tacitExtension true false
#guard !tacitExtension false true
#guard revocationEffect ⟨2026, 1, 15⟩ none == (⟨2026, 1, 16⟩ : Date)
#guard revocationEffect ⟨2026, 1, 15⟩ (some ⟨2026, 2, 1⟩) == (⟨2026, 2, 1⟩ : Date)
#guard revocationEffect ⟨2026, 1, 15⟩ (some ⟨2026, 1, 1⟩) == (⟨2026, 1, 16⟩ : Date)
#guard delegatedActNotificationOk ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard !delegatedActNotificationOk ⟨2026, 1, 15⟩ ⟨2026, 1, 16⟩
#guard delegatedActsScope.length == 5

#guard objectionMonths55 false == 2
#guard objectionMonths55 true == 4
#guard objectionMonths64 false == 2
#guard objectionMonths64 true == 6

-- Objection periods counted from notification on 15 January 2026.
-- Two months end on Sunday 15 March 2026, extended to Monday 16 March.
#guard objectionDeadline55 [] ⟨2026, 1, 15⟩ false ==
  (⟨2026, 3, 16⟩ : Date).toDays
-- Four and six months end on working days 15 May and 15 July 2026.
#guard objectionDeadline55 [] ⟨2026, 1, 15⟩ true ==
  (⟨2026, 5, 15⟩ : Date).toDays
#guard objectionDeadline64 [] ⟨2026, 1, 15⟩ true ==
  (⟨2026, 7, 15⟩ : Date).toDays

#guard !delegatedActEntersIntoForce55 ⟨2026, 1, 15⟩ ⟨2026, 3, 15⟩ false false false false
#guard delegatedActEntersIntoForce55 ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ false false false false
-- Both institutions may inform early that they will not object.
#guard delegatedActEntersIntoForce55 ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ false false true true
#guard !delegatedActEntersIntoForce55 ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ false false true false
#guard !delegatedActEntersIntoForce64 ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false true false false

#guard annexAmendmentAllowed (some .agreementConcluded)
#guard annexAmendmentAllowed (some .statisticsRulesAmended)
#guard !annexAmendmentAllowed none
#guard AnnexAmendmentTrigger.all.length == 6

/-- An urgency delegated act without objection. -/
def urgencyAct : UrgencyAct := ⟨true, false⟩

#guard urgencyAct.inForce
#guard !urgencyAct.mustRepeal
#guard !({ urgencyAct with objectionByParliamentOrCouncil := true }).inForce
#guard ({ urgencyAct with objectionByParliamentOrCouncil := true }).mustRepeal
#guard urgencyNotificationOk true
#guard !urgencyNotificationOk false

/-! ## Arts. 33, 34, 36 and 37: national measures, report, repeal, entry into force -/

#guard NationalGround.all.length == 6
#guard !nationalMeasurePermitted none
#guard nationalMeasurePermitted (some (.ground .publicMorality))
#guard nationalMeasurePermitted (some (.ground .publicPolicy))
#guard nationalMeasurePermitted (some (.ground .publicSecurity))
#guard nationalMeasurePermitted (some (.ground .healthAndLife))
#guard nationalMeasurePermitted (some (.ground .nationalTreasures))
#guard nationalMeasurePermitted (some (.ground .industrialAndCommercialProperty))
#guard nationalMeasurePermitted (some .foreignExchange)
#guard nationalMeasurePermitted (some .internationalAgreement)
#guard notificationTimingOk true true true
#guard !notificationTimingOk true true false
#guard notificationTimingOk false true false
#guard !notificationTimingOk false false true
#guard agreementObligationsPreserved false
#guard annualReportIncludesImplementation true
#guard !annualReportIncludesImplementation false

#guard repealedRegulationCELEX == "31994R0517"
#guard !referenceConstruedWithCorrelationTable true false
#guard referenceConstruedWithCorrelationTable true true
#guard referenceConstruedWithCorrelationTable false false

#guard published == (⟨2015, 6, 25⟩ : Date)
#guard inForce == (⟨2015, 7, 15⟩ : Date)
#guard bindingAndDirectlyApplicable

/-! ## Annexes II and III -/

#guard annexIICountries == ["Democratic People's Republic of Korea"]
#guard annexIIIQuotas.length == 48
#guard annexIIIQuotaFor "1" == some ⟨"1", .tonnes, 128⟩
#guard annexIIIQuotaFor "12" == some ⟨"12", .thousandPairs, 1308⟩
#guard annexIIIQuotaFor "21" == some ⟨"21", .thousandPieces, 3416⟩
#guard annexIIIQuotaFor "151A" == some ⟨"151A", .tonnes, 10⟩
#guard annexIIIQuotaFor "161" == some ⟨"161", .tonnes, 152⟩
#guard annexIIIQuotaFor "10" == none

-- Decision-procedure checks of representative dates and limit values.
example : inForce = (⟨2015, 7, 15⟩ : Date) := by decide
example : annexIIIQuotaFor "21" = some ⟨"21", .thousandPieces, 3416⟩ := by decide
example : objectionDeadline55 [] ⟨2026, 1, 15⟩ false =
    (⟨2026, 3, 16⟩ : Date).toDays := by decide

end EuLaw.Trade.TextileImportsTests
