import EuLawLean.Transport.PortServices

/-!
# Regulation (EU) 2017/352: concrete cases

Ports, providers and dates are invented illustrations; the network of each port is an assumption
of the example, not a statement about Annex II to Regulation (EU) No 1315/2013.
-/

namespace EuLaw.Transport.PortServicesTests

open EuLaw.Time EuLaw.Transport.PortServices

/-! ## Art. 1: scope -/

/-- Art. 1(4): a large core-network container port. -/
def corePort : Port := { network := .core }
/-- Art. 1(5): a comprehensive port in an outermost region, opted out by its Member State. -/
def islandPort : Port := { network := .comprehensive, outermostRegion := true, optedOut := true }
/-- Art. 1(5): a comprehensive mainland port; an opt-out has no effect there. -/
def mainlandPort : Port := { network := .comprehensive, optedOut := true }
/-- Art. 1(6): a fishing port outside the TEN-T, without opt-in. -/
def fishingPort : Port := { network := .none }
/-- Art. 1(6): the same port, opted in. -/
def fishingPortIn : Port := { network := .none, optedIn := true }
/-- Art. 6(7), Art. 11(8): a comprehensive port not meeting Art. 20(2)(b) of Regulation 1315/2013. -/
def smallPort : Port := { network := .comprehensive, meetsArt20_2b := false }

#guard corePort.inScope
#guard !islandPort.inScope
#guard mainlandPort.inScope
#guard !fishingPort.inScope
#guard fishingPortIn.inScope
#guard !Activity.dredging.isPortService
#guard (Activity.service .towage).isPortService

/-! ## Art. 10: Chapter II -/

#guard chapterIIApplies false .towage
#guard chapterIIApplies false .bunkering
#guard chapterIIApplies false .wasteCollection
#guard !chapterIIApplies false .cargoHandling
#guard !chapterIIApplies true .passengerServices
#guard !chapterIIApplies false .pilotage
#guard chapterIIApplies true .pilotage
#guard !conditionAvailable false (fun c => c == .mooring) .mooring .minimumRequirements
#guard conditionAvailable false (fun c => c == .mooring) .towage .limitationOfProviders

/-! ## Art. 4 and Art. 5: minimum requirements and decision -/

/-- Art. 4(2)(e): tug bollard-pull requirement for safety. -/
def bollardPull : MinRequirement := { subject := .safetySecurity }
/-- Art. 4(2): a requirement to be established in the port's city is outside the list. -/
def localSeat : MinRequirement := { subject := .other }

#guard bollardPull.lawful
#guard !localSeat.lawful
#guard !({ bollardPull with qualities := false } : MinRequirement).lawful
#guard minRequirementsPublishedInTime ⟨2019, 1, 10⟩ ⟨2019, 3, 24⟩
#guard !minRequirementsPublishedInTime ⟨2019, 4, 1⟩ ⟨2019, 3, 24⟩
#guard minRequirementsPublishedInTime ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩
#guard !minRequirementsPublishedInTime ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩
#guard decisionDeadline ⟨2026, 1, 15⟩ == ⟨2026, 5, 15⟩
#guard decisionInTime ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩
#guard !decisionInTime ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩

/-! ## Art. 6: limitation of the number of providers -/

/-- Art. 6(1)(a): two towage licences only, quay space scarce, in line with the port plan. -/
def towageLimit : Limitation := { grounds := [.scarcity] }
/-- Art. 6(1)(a): scarcity invoked against the port plan. -/
def offPlan : Limitation := { grounds := [.scarcity], inLineWithPlans := false }
/-- Art. 6(1)(e): sector exposed to competition under Directive 2014/25/EU. -/
def exposed : Limitation := { grounds := [.exposedToCompetition] }
/-- Art. 6(7): Member State decision for comprehensive ports not meeting Art. 20(2)(b). -/
def art6_7 : Limitation := { grounds := [], art6_7Decision := true }

#guard towageLimit.permitted corePort
#guard !offPlan.permitted corePort
#guard exposed.permitted corePort
#guard art6_7.permitted smallPort
#guard !art6_7.permitted corePort
#guard towageLimit.selectionRequired corePort false
#guard !towageLimit.selectionRequired corePort true
#guard !exposed.selectionRequired corePort false
#guard !art6_7.selectionRequired smallPort false
#guard towageLimit.publicationRequired
#guard !exposed.publicationRequired
#guard proposalInTime ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !proposalInTime ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩
#guard applicationPeriodOk 45 true
#guard !applicationPeriodOk 21 true
#guard applicationPeriodOk 21 false

/-- Art. 6(6): the port authority runs its own mooring company, no national measures. -/
def ownMooring : SelfProvision := ⟨true, false, false⟩

#guard ownMooring.minProviders == 2
#guard !ownMooring.numberLawful 1
#guard ownMooring.numberLawful 2
#guard ({ ownMooring with singleJustified := true } : SelfProvision).numberLawful 1

/-! ## Art. 7: public service obligations -/

/-- Art. 7(1)(a) and (c): round-the-clock towage, reduced tariffs for fishing vessels. -/
def towagePSO : PSO := { objectives := [.continuity, .affordability] }

#guard towagePSO.lawful
#guard !({ towagePSO with qualities := false } : PSO).lawful
#guard emergencyMeasureAllowed .disruption
#guard emergencyMeasureAllowed .immediateRisk
#guard !emergencyMeasureAllowed .lawfulIndustrialAction
#guard !emergencyMeasureAllowed .normal
#guard emergencyAwardLimit ⟨2026, 4, 1⟩ == ⟨2028, 4, 1⟩
#guard emergencyAwardOk ⟨2026, 4, 1⟩ ⟨2028, 3, 31⟩
#guard emergencyAwardOk ⟨2026, 4, 1⟩ ⟨2028, 4, 1⟩
#guard !emergencyAwardOk ⟨2026, 4, 1⟩ ⟨2028, 4, 2⟩

/-! ## Art. 8: internal operator -/

#guard Provider.body.internalOperator true
#guard (Provider.entity true true).internalOperator true
#guard !(Provider.entity true false).internalOperator true
#guard !Provider.independent.internalOperator true
#guard !Provider.body.internalOperator false
#guard internalMayOperate (some .scarcity) [1, 2] 2
#guard !internalMayOperate (some .scarcity) [1, 2] 3
#guard internalMayOperate (some .exposedToCompetition) [1, 2] 3

/-! ## Art. 11: financial transparency -/

/-- Art. 11(2): a port authority receiving a State grant and running pilotage. -/
def authority : Body := { publicFunds := [.grant], activities := [.service .pilotage] }
/-- Art. 11(8): the same authority, with a waiver. -/
def waived : Body := { authority with art11_8Waiver := true }

#guard separateAccountsRequired authority corePort
#guard separateAccountsRequired waived corePort
#guard !separateAccountsRequired waived smallPort
#guard !separateAccountsRequired { authority with publicFunds := [] } corePort
#guard retentionEnd ⟨2026, 12, 31⟩ == ⟨2031, 12, 31⟩
#guard informationDeadline ⟨2026, 2, 10⟩ == ⟨2026, 5, 10⟩
#guard firstAccountingYear 2026 == 2027

/-! ## Art. 12 and Art. 13: charges -/

/-- Art. 12(1): pilotage not exposed to effective competition. -/
def pilotageCharge : ServiceCharge := { category := .pilotage, pilotageNoCompetition := true }
/-- Art. 12(1): mooring by an internal operator under a public service obligation. -/
def internalMooring : ServiceCharge := { category := .mooring, internalUnderPSO := true }
/-- Art. 12(1): bunkering on an open market. -/
def bunkeringCharge : ServiceCharge := { category := .bunkering }
/-- Art. 12(1): towage under a limitation on ground Art. 6(1)(b). -/
def groundBTowage : ServiceCharge := { category := .towage, underGroundB := true }

#guard pilotageCharge.regulated
#guard internalMooring.regulated
#guard groundBTowage.regulated
#guard !bunkeringCharge.regulated
#guard bunkeringCharge.lawful false
#guard !pilotageCharge.lawful false
#guard !integratedPaymentOk true false
#guard integratedPaymentOk true true
#guard changeNoticeOk ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩
#guard !changeNoticeOk ⟨2026, 10, 2⟩ ⟨2026, 12, 1⟩
#guard !mustDisclose true

/-! ## Art. 21: relief and transition -/

#guard infrastructureReliefPermitted ⟨2020, 3, 1⟩ .waive true
#guard infrastructureReliefPermitted ⟨2020, 6, 15⟩ .defer true
#guard !infrastructureReliefPermitted ⟨2020, 2, 29⟩ .reduce true
#guard !infrastructureReliefPermitted ⟨2020, 6, 15⟩ .suspend false
#guard !twoMonthNoticeApplies true
#guard contractRegime false .towage ⟨2010, 6, 1⟩ true == .excluded
#guard contractRegime false .towage ⟨2010, 6, 1⟩ false == .amendBy ⟨2025, 7, 1⟩
#guard contractRegime false .towage ⟨2017, 2, 15⟩ false == .applies
#guard contractRegime false .cargoHandling ⟨2010, 6, 1⟩ false == .applies

/-! ## Art. 15 and Art. 22 -/

#guard consultees .chargingPolicy == .portUsers
#guard consultees .hinterland == .usersAndStakeholders
#guard chargeChangeConsultationRequired .service true true
#guard !chargeChangeConsultationRequired .service true false
#guard chargeChangeConsultationRequired .infrastructure true false
#guard !chargeChangeConsultationRequired .infrastructure false true
#guard entryIntoForceDate == ⟨2017, 3, 23⟩

end EuLaw.Transport.PortServicesTests
