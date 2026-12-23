import EuLawLean.Transport.VesselTrafficMonitoring

/-!
# Directive 2002/59/EC: concrete cases

Ships, voyages, dates and findings are realistic illustrations; qualitative assessments
(serious threat, professional judgement, capacity, necessity and appropriate measures) are
inputs. Active Arts. 11 and 28 are absent from the consolidated version and are not tested.
-/

namespace EuLaw.Transport.VesselTrafficMonitoringTests

open EuLaw.Time
open EuLaw.Institutions.DelegationClause
open EuLaw.Transport.VesselTrafficMonitoring

/-! ## Arts. 1 and 2: purpose, scope and exemptions -/

/-- Art. 2(1): a ordinary cargo ship of 5 000 gross tonnage. -/
def ordinaryCargo : Bool :=
  inDirectiveScope 5000 (ScopeExemption.mk .ordinary 200 false false) false false

/-- Art. 2(2)(b): a 44 metre fishing vessel below the 45 metre limit. -/
def smallFishingVessel : ScopeExemption :=
  ScopeExemption.mk .fishingVessel 44 false false

/-- Art. 2(2)(b): a 45 metre fishing vessel at the limit, not exempt. -/
def largeFishingVessel : ScopeExemption :=
  ScopeExemption.mk .fishingVessel 45 false false

/-- Art. 2(2)(a): a State-owned ship on non-commercial public service. -/
def publicServiceShip : ScopeExemption :=
  ScopeExemption.mk .warshipOrNavalAuxiliary 100 true true

-- Art. 1: the four regulatory purposes and the 300 gross tonnage threshold.
#guard decide (systemPurposes.length = 4)
#guard byTonnage 300
#guard !byTonnage 299
#guard ordinaryCargo
#guard !inDirectiveScope 299 (ScopeExemption.mk .ordinary 100 false false) false false
-- Art. 2(2)(a) and (b): public non-commercial ships and small fishing vessels are exempt.
#guard !inDirectiveScope 5000 publicServiceShip false false
#guard !inDirectiveScope 5000 smallFishingVessel false false
#guard inDirectiveScope 5000 largeFishingVessel false false
#guard (ScopeExemption.mk .recreationalCraft 12 false false).applies
#guard !(ScopeExemption.mk .ordinary 12 false false).applies
-- Art. 2(2)(c): bunkers under 1 000 GT and ships' stores or equipment.
#guard bunkersStoresExempt 999 true false
#guard !bunkersStoresExempt 1000 true false
#guard bunkersStoresExempt 5000 false true
#guard bunkersStoresExempt 5000 true true
#guard !bunkersStoresExempt 5000 true false
#guard !inDirectiveScope 500 (ScopeExemption.mk .ordinary 100 false false) false true
#guard inDirectiveScope 500 (ScopeExemption.mk .ordinary 100 false false) false false

/-! ## Art. 3: definitions -/

-- Art. 3(a): the sixteen relevant international instruments.
#guard decide (relevantInternationalInstruments.length = 16)
-- Art. 3(g) and (h): dangerous and polluting goods categories.
#guard isDangerousGoods false false true false
#guard isDangerousGoods false false false true
#guard !isDangerousGoods false false false false
#guard isPollutingGoods false true false
#guard !isPollutingGoods false false false
-- Art. 3(t): a published timetable or recognisable regular series.
#guard (ScheduledServiceFacts.mk true true false).isScheduledService
#guard (ScheduledServiceFacts.mk true false true).isScheduledService
#guard !(ScheduledServiceFacts.mk false true true).isScheduledService
#guard !(ScheduledServiceFacts.mk true false false).isScheduledService
-- Art. 3(v): a ship in need of assistance when loss or a hazard is possible.
#guard (ShipInNeedFacts.mk true false).inNeedOfAssistance
#guard (ShipInNeedFacts.mk false true).inNeedOfAssistance
#guard !(ShipInNeedFacts.mk false false).inNeedOfAssistance

/-! ## Art. 4: notification before entry into ports -/

/-- Art. 4(1)(a): a ferry arriving on 10 June 2026. -/
def ferryArrival : Date := ⟨2026, 6, 10⟩

/-- Art. 4(1)(a): 24-hour advance notice given on 9 June. -/
def ferryNotifiedInTime : Date := ⟨2026, 6, 9⟩

/-- Art. 4(1)(a): notice given only on the arrival day. -/
def ferryNotifiedLate : Date := ⟨2026, 6, 10⟩

/-- A port whose identity becomes available on 3 June. -/
def portInfoAvailable : Date := ⟨2026, 6, 3⟩

-- Art. 4(1)(a): a full day of advance notice.
#guard atLeast24HoursBefore ferryNotifiedInTime ferryArrival
#guard !atLeast24HoursBefore ferryNotifiedLate ferryArrival
#guard priorNotificationOnTime ferryNotifiedInTime ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable false false
#guard !priorNotificationOnTime ferryNotifiedLate ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable false false
-- Art. 4(1)(b): a voyage under 24 hours, notice at departure.
#guard priorNotificationOnTime ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable true false
#guard !priorNotificationOnTime ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable true false
-- Art. 4(1)(c): unknown or changed port, notice as soon as the information is available.
#guard priorNotificationOnTime portInfoAvailable ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable false true
#guard !priorNotificationOnTime ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ ferryArrival
  portInfoAvailable false true
-- Art. 4(2): ships from outside the Community carrying dangerous or polluting goods.
#guard foreignHazardousVoyageNotification true true
#guard !foreignHazardousVoyageNotification true false
#guard !foreignHazardousVoyageNotification false true

/-! ## Art. 5: mandatory ship reporting systems -/

#guard shipReportingMonitoringDuty true true
#guard !shipReportingMonitoringDuty false true
#guard !shipReportingMonitoringDuty true false
#guard proposalHasRequiredInformation true
#guard !proposalHasRequiredInformation false

/-! ## Arts. 6, 6a and 6b: AIS, fishing vessels and LRIT -/

-- Art. 6(1) and (2): AIS for port calls, and its continuous operation.
#guard aisRequiredForPortCall true
#guard !aisRequiredForPortCall false
#guard !aisMayBeInactive false
#guard aisMayBeInactive true
-- Annex II(II): AIS thresholds for international voyages.
#guard aisRequiredInternational true 100
#guard aisRequiredInternational false 300
#guard !aisRequiredInternational false 299
-- Annex II(II): VDR thresholds for international voyages.
#guard vdrRequiredInternational true 500
#guard vdrRequiredInternational false 3000
#guard !vdrRequiredInternational false 2999
-- Art. 6a: fishing vessels over 15 metres linked to a Member State.
#guard (FishingAisFacts.mk 16 true false false).requiresAis
#guard (FishingAisFacts.mk 24 false true false).requiresAis
#guard (FishingAisFacts.mk 24 false false true).requiresAis
#guard !(FishingAisFacts.mk 15 true true true).requiresAis
#guard !(FishingAisFacts.mk 24 false false false).requiresAis
-- Art. 6a: exceptional switch-off for safety or security.
#guard fishingAisMaySwitchOff true true
#guard !fishingAisMaySwitchOff true false
#guard !fishingAisMaySwitchOff false true
-- Annex II(I): the timetable for fishing vessel AIS.
#guard decide (newBuiltFishingAisStart < fishingAisDeadline24To45)
#guard decide (fishingAisDeadline24To45 < fishingAisDeadline18To24)
#guard decide (fishingAisDeadline18To24 < fishingAisDeadline15To18)
-- Art. 6b: LRIT equipment for SOLAS V/19-1 ships calling at Member State ports.
#guard (LritFacts.mk true true true).compliant
#guard !(LritFacts.mk true true false).compliant
#guard (LritFacts.mk true false false).compliant
#guard lritDataCentreCooperation true

/-! ## Arts. 7 to 10: routing, VTS, infrastructure and VDR -/

#guard routingMonitoringDuty true true
#guard !routingMonitoringDuty true false
#guard (RoutingSystemFacts.mk true true false false).monitoringDuty
#guard !(RoutingSystemFacts.mk false true false false).monitoringDuty
#guard (RoutingSystemFacts.mk false false true true).nonImoDutyMet
#guard !(RoutingSystemFacts.mk false false true false).nonImoDutyMet
-- Art. 8: VTS participation and compliance rules.
#guard decide ((VtsFacts.mk true true false false).rule = .participateAndComply)
#guard decide ((VtsFacts.mk true false true false).rule = .comply)
#guard decide ((VtsFacts.mk true false false true).rule = .comply)
#guard decide ((VtsFacts.mk true false false false).rule = .followWhereverPossible)
#guard decide ((VtsFacts.mk false false true true).rule = .none)
#guard vtsBreachReportDuty true true true
#guard !vtsBreachReportDuty true true false
-- Art. 9: completion by end 2007, relay within one year and coastal station resources.
#guard infrastructureCompletedBy ⟨2007, 12, 31⟩
#guard !infrastructureCompletedBy ⟨2008, 1, 1⟩
#guard relayOperationalBy ⟨2008, 12, 31⟩
#guard !relayOperationalBy ⟨2009, 1, 1⟩
#guard decide (infrastructureCompletionDeadline.addMonths 12 = infrastructureRelayDeadline)
#guard coastalStationCompliant true true true
#guard !coastalStationCompliant false true true
#guard !coastalStationCompliant true false true
-- Art. 10: VDR port-call duty, exemption end and investigation data.
#guard vdrRequiredForPortCall true
#guard roRoVdrExemptionAvailable ⟨2002, 8, 4⟩
#guard !roRoVdrExemptionAvailable ⟨2002, 8, 5⟩
#guard (VdrInvestigationData.mk true true true true true).compliant
#guard !(VdrInvestigationData.mk true true true true false).compliant
#guard (VdrInvestigationData.mk false false false false false).compliant

/-! ## Arts. 12 to 15: dangerous or polluting goods -/

-- Art. 12: declaration before loading, irrespective of ship size.
#guard mayTakeGoodsOnBoard true true
#guard !mayTakeGoodsOnBoard true false
#guard mayTakeGoodsOnBoard false false
#guard cargoDeclarationRequired 150 true
#guard !cargoDeclarationRequired 150 false
#guard (CargoDeclaration.mk true true true).complete
#guard !(CargoDeclaration.mk true true false).complete
#guard !(CargoDeclaration.mk false true true).complete
#guard shipperDutyMet true true
#guard !shipperDutyMet true false
-- Art. 13: notification at departure, or when the destination becomes known.
#guard hazardousNotificationOnTime ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ true
#guard !hazardousNotificationOnTime ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ true
#guard hazardousNotificationOnTime ⟨2026, 6, 4⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 4⟩ false
#guard !hazardousNotificationOnTime ⟨2026, 6, 5⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 4⟩ false
#guard (PortAuthorityProcedure.mk true true true).compliant
#guard !(PortAuthorityProcedure.mk true true false).compliant
#guard electronicTransferCompliant true true
#guard !electronicTransferCompliant true false
-- Art. 14: interconnecting Member State systems with SafeSeaNet.
#guard (DataExchangeFeatures.mk true true true).compliant
#guard !(DataExchangeFeatures.mk false true true).compliant
#guard !(DataExchangeFeatures.mk true false true).compliant
#guard !(DataExchangeFeatures.mk true true false).compliant
-- Art. 15: scheduled service exemptions and conditions.
#guard scheduledServiceEligible 1 12
#guard !scheduledServiceEligible 1 13
#guard !scheduledServiceEligible 0 12
#guard deviationNeedsNotification 180
#guard !deviationNeedsNotification 179
#guard exemptionValid (ExemptionConditions.mk true true true true true) 1 12
#guard !exemptionValid (ExemptionConditions.mk true true true false true) 1 12
#guard !exemptionValid (ExemptionConditions.mk true true false true true) 1 12
#guard !exemptionValid (ExemptionConditions.mk true true true true true) 1 13
#guard internationalExemptionCollaboration true true
#guard !internationalExemptionCollaboration true false
#guard exemptionWithdrawalRequired true
#guard !exemptionWithdrawalRequired false
#guard exemptionListCompliant true true
#guard !exemptionListCompliant true false
#guard exemptionListCompliant false false

/-! ## Arts. 16 and 17: hazardous ships and incident reporting -/

#guard (HazardousShipCriteria.mk false true false false false).isPotentialHazard
#guard (HazardousShipCriteria.mk false false false true false).isPotentialHazard
#guard !(HazardousShipCriteria.mk false false false false false).isPotentialHazard
#guard mustTransmitToCoastalStations true true
#guard !mustTransmitToCoastalStations false true
#guard !mustTransmitToCoastalStations true false
#guard mayInspectInPort true true
#guard !mayInspectInPort true false
#guard !mayInspectInPort false true
#guard (IncidentFacts.mk true false false false).requiresImmediateReport
#guard (IncidentFacts.mk false false false true).requiresImmediateReport
#guard !(IncidentFacts.mk false false false false).requiresImmediateReport
#guard (IncidentReport.mk true true true true true true true true).complete
#guard !(IncidentReport.mk true true true true true true true false).complete
#guard !(IncidentReport.mk false true true true true true true true).complete

/-! ## Arts. 18 and 18a: bad weather and ice -/

#guard (BadWeatherFacts.mk true true false true).mayTakeMeasures
#guard !(BadWeatherFacts.mk true true false false).mayTakeMeasures
#guard !(BadWeatherFacts.mk true false false true).mayTakeMeasures
#guard portRestrictionContinues false
#guard !portRestrictionContinues true
#guard (MasterWeatherDecision.mk true true true).compliant
#guard (MasterWeatherDecision.mk true false true).compliant
#guard !(MasterWeatherDecision.mk true false false).compliant
#guard !(MasterWeatherDecision.mk false true false).compliant
#guard bunkeringMeasureRequired true
#guard !bunkeringMeasureRequired false
#guard (IceFacts.mk true true).mustSupplyInformation
#guard !(IceFacts.mk true false).mustSupplyInformation
#guard !(IceFacts.mk false true).mustSupplyInformation
#guard (IceFacts.mk true true).mayRequestDocumentation

/-! ## Arts. 19 and 20: incidents at sea and accommodation authorities -/

#guard CooperationFacts.compliant (CooperationFacts.mk true true true)
#guard !CooperationFacts.compliant (CooperationFacts.mk true false true)
#guard CooperationFacts.compliant (CooperationFacts.mk false false false)
#guard ismCompanyContactDuty true true
#guard !ismCompanyContactDuty true false
#guard fairTreatmentTakenIntoAccount true
#guard (AssistanceAuthority.mk true true true).qualified
#guard !(AssistanceAuthority.mk true false true).qualified
#guard !(AssistanceAuthority.mk true true false).qualified
#guard (AssistanceAuthority.mk true true true).mayApplyAnnexIV
#guard !(AssistanceAuthority.mk true false true).mayApplyAnnexIV
#guard decide (annexIVMeasures.length = 4)
#guard (AuthorityMeetings.mk true false).regularMeetings

/-! ## Arts. 20a to 20d: plans, accommodation decision and compensation -/

#guard decide (requiredPlanElements.length = 7)
#guard AccommodationPlan.complete
  (AccommodationPlan.mk requiredPlanElements true true true true true true true)
#guard !AccommodationPlan.complete
  (AccommodationPlan.mk requiredPlanElements false true true true true true true)
#guard !AccommodationPlan.complete
  (AccommodationPlan.mk requiredPlanElements true true true true true true false)
#guard planInformationInTime ⟨2010, 11, 30⟩
#guard !planInformationInTime ⟨2010, 12, 1⟩
#guard planInformationCompliant true
#guard AccommodationDecision.compliant (AccommodationDecision.mk true true true)
#guard !AccommodationDecision.compliant (AccommodationDecision.mk true true false)
#guard AccommodationDecision.compliant (AccommodationDecision.mk true false false)
#guard !AccommodationDecision.compliant (AccommodationDecision.mk false false false)
#guard FinancialSecurityFacts.compliant
  (FinancialSecurityFacts.mk true true false false true false)
#guard !FinancialSecurityFacts.compliant
  (FinancialSecurityFacts.mk true false false true false false)
#guard !FinancialSecurityFacts.compliant
  (FinancialSecurityFacts.mk true true false false true true)
#guard !FinancialSecurityFacts.compliant
  (FinancialSecurityFacts.mk true true true false false false)
#guard commissionCompensationReport true true
#guard !commissionCompensationReport false true

/-! ## Arts. 21 to 24: information, designation, SafeSeaNet and confidentiality -/

#guard broadcastDuty true true
#guard !broadcastDuty false true
#guard informationOnSafetyRequest true true
#guard !informationOnSafetyRequest true false
#guard informationOnSafetyRequest false false
#guard riskWarningToMemberState true true true
#guard !riskWarningToMemberState true true false
#guard !riskWarningToMemberState true false true
#guard riskWarningToMemberState false false false
#guard DesignatedBodies.complete (DesignatedBodies.mk ["DG MARE"] ["Port"] ["Coast"])
#guard !DesignatedBodies.complete (DesignatedBodies.mk [] ["Port"] ["Coast"])
#guard !DesignatedBodies.complete (DesignatedBodies.mk ["DG MARE"] ["Port"] [])
#guard industryInformed true true
#guard !industryInformed true false
#guard listToCommissionCompliant true true
#guard !listToCommissionCompliant true false
#guard listToCommissionCompliant false false
#guard SafeSeaNetSystem.compliant (SafeSeaNetSystem.mk true true true true true true)
#guard !SafeSeaNetSystem.compliant (SafeSeaNetSystem.mk true true true true false true)
#guard !SafeSeaNetSystem.compliant (SafeSeaNetSystem.mk true true true false true true)
#guard decide (cooperationObjectives.length = 5)
#guard MaritimeSafetyDataManagement.compliant
  (MaritimeSafetyDataManagement.mk true true false false)
#guard !MaritimeSafetyDataManagement.compliant
  (MaritimeSafetyDataManagement.mk true true true false)
#guard !MaritimeSafetyDataManagement.compliant
  (MaritimeSafetyDataManagement.mk true false false false)
#guard ConfidentialityFacts.compliant (ConfidentialityFacts.mk true true true false false)
#guard !ConfidentialityFacts.compliant (ConfidentialityFacts.mk true true true true false)
#guard !ConfidentialityFacts.compliant (ConfidentialityFacts.mk true false true false false)

/-! ## Art. 25: monitoring, sanctions and ISM response -/

#guard telematicChecksCompliant true true
#guard !telematicChecksCompliant true false
#guard !telematicChecksCompliant false true
#guard SanctionsSystem.compliant (SanctionsSystem.mk true true true true)
#guard !SanctionsSystem.compliant (SanctionsSystem.mk true true false true)
#guard !SanctionsSystem.compliant (SanctionsSystem.mk true true true false)
#guard flagStateInformationDuty true true
#guard !flagStateInformationDuty true false
#guard flagStateInformationDuty false false
#guard IsmFailureResponse.compliant (IsmFailureResponse.mk true true true true)
#guard !IsmFailureResponse.compliant (IsmFailureResponse.mk true false false false)
#guard !IsmFailureResponse.compliant (IsmFailureResponse.mk false true true false)

/-! ## Art. 26: evaluation and reporting -/

#guard reportByDeadline progressReportDeadline ⟨2007, 2, 5⟩
#guard !reportByDeadline progressReportDeadline ⟨2007, 2, 6⟩
#guard reportByDeadline fullImplementationReportDeadline ⟨2009, 12, 31⟩
#guard !reportByDeadline fullImplementationReportDeadline ⟨2010, 1, 1⟩
#guard decide (progressReportArticles.length = 7)
#guard decide (25 ∈ progressReportArticles)
#guard decide (compensationReportDeadline = progressReportDeadline)
#guard decide (commissionEvaluationDeadline fullImplementationReportDeadline = ⟨2010, 6, 30⟩)
#guard decide (fullImplementationReportDeadline <
  commissionEvaluationDeadline fullImplementationReportDeadline)

/-! ## Arts. 27 and 27a: delegated amendments and exercise of delegation -/

#guard (AmendmentPower.mk true true false false false).referencesPowerValid
#guard (AmendmentPower.mk true false false false true).technicalPowerValid
#guard !(AmendmentPower.mk false true true false false).referencesPowerValid
#guard !(AmendmentPower.mk false false false true false).technicalPowerValid
#guard decide (vesselDelegationTerms.firstEnd = some ⟨2024, 7, 26⟩)
#guard decide (vesselDelegationTerms.reportBy = some ⟨2023, 10, 26⟩)
#guard decide (vesselDelegationTerms.oppositionBy = some ⟨2024, 4, 26⟩)
#guard extended false false
#guard !extended true false
#guard !extended false true
#guard decide (revocationEffect ⟨2024, 1, 10⟩ none = ⟨2024, 1, 11⟩)
#guard decide (revocationEffect ⟨2024, 1, 10⟩ (some ⟨2024, 2, 1⟩) = ⟨2024, 2, 1⟩)
#guard stillValidAfterRevocation true
#guard notificationSimultaneous ⟨2024, 1, 10⟩ ⟨2024, 1, 10⟩
#guard !notificationSimultaneous ⟨2024, 1, 10⟩ ⟨2024, 1, 11⟩
#guard decide (objectionEnd vesselDelegationTerms ⟨2024, 1, 10⟩ false = ⟨2024, 3, 10⟩)
#guard decide (objectionEnd vesselDelegationTerms ⟨2024, 1, 10⟩ true = ⟨2024, 5, 10⟩)
#guard !entersIntoForce vesselDelegationTerms ⟨2024, 1, 10⟩ ⟨2024, 1, 10⟩
  false true true true
#guard entersIntoForce vesselDelegationTerms ⟨2024, 1, 10⟩ ⟨2024, 3, 11⟩
  false false false false
#guard !entersIntoForce vesselDelegationTerms ⟨2024, 1, 10⟩ ⟨2024, 3, 10⟩
  false false false false
#guard entersIntoForce vesselDelegationTerms ⟨2024, 1, 10⟩ ⟨2024, 1, 10⟩
  false false true true
#guard !entersIntoForce vesselDelegationTerms ⟨2024, 1, 10⟩ ⟨2024, 1, 10⟩
  false false true false

/-! ## Arts. 29 to 32: transposition, repeal, entry into force and addressees -/

#guard decide (directiveEntryIntoForce = ⟨2002, 8, 5⟩)
#guard decide (directiveEntryIntoForce = publicationDate)
#guard transpositionInTime ⟨2004, 2, 5⟩
#guard !transpositionInTime ⟨2004, 2, 6⟩
#guard TranspositionMeasures.compliant (TranspositionMeasures.mk true true true true)
#guard !TranspositionMeasures.compliant (TranspositionMeasures.mk false true true true)
#guard !TranspositionMeasures.compliant (TranspositionMeasures.mk true true true false)
#guard decide (repealDate = transpositionDeadline)
#guard priorDirectiveApplicable ⟨2004, 2, 4⟩
#guard !priorDirectiveApplicable ⟨2004, 2, 5⟩
#guard decide (addressees = ["Member States"])

end EuLaw.Transport.VesselTrafficMonitoringTests
