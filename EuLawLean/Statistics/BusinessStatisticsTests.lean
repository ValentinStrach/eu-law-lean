import EuLawLean.Statistics.BusinessStatistics

/-!
# Tests: Regulation (EU) 2019/2152 on European business statistics

Scope and registers (Arts. 1, 2, 8, 9), definitions (Art. 3), data sources (Art. 4), access to
administrative records (Art. 5), domains, topics and delegated-act limits (Art. 6), variable caps
(Art. 7), confidential data exchanges (Arts. 10 to 16), quality and transmission (Arts. 17 to 19),
pilot studies and financing (Arts. 20, 21), delegation and committee (Arts. 22, 23), derogations
(Art. 24), repeals (Art. 25), entry into force and application (Art. 26).
-/

namespace EuLaw.Statistics.BusinessStatistics.Tests

open EuLaw.Time EuLaw.Statistics.BusinessStatistics

/-! ## Subject-matter and scope (Arts. 1, 2) -/

#guard FrameworkComponent.all.length == 2
example : FrameworkComponent.statisticalBusinessRegisters ∈ FrameworkComponent.all := by decide
#guard householdInRegisterScope true false == false
#guard householdInRegisterScope false true == false
#guard householdInRegisterScope false false == true
#guard branchDeemedEnterprise true true == true
#guard branchDeemedEnterprise true false == false
#guard unitInRegisterScope false false == false
#guard unitInRegisterScope false true == true
#guard unitInRegisterScope true false == true

/-! ## Definitions (Art. 3) -/

#guard Definition.all.length == 18
example : Definition.multinationalEnterpriseGroup ∈ Definition.all := by decide
#guard Definition.point .microdata == 'm'
#guard Definition.point .multinationalEnterpriseGroup == 'r'
#guard TradeGood.isGood .electricalEnergy
#guard TradeGood.isGood .naturalGas
#guard TradeGood.isGood .movableProperty

/-! ## Data sources (Art. 4) -/

def qualityProduction : DataProduction :=
  { qualityCompliant := true, surveyInfoTimelyAccurateComplete := true,
    scientificallyBased := true, wellDocumented := true, comparable := true }
#guard qualityProduction.sourcePermitted .surveys
#guard qualityProduction.sourcePermitted .administrativeRecords
#guard qualityProduction.sourcePermitted .exchangedMicrodata
#guard qualityProduction.sourcePermitted .otherSources
#guard !({ qualityProduction with scientificallyBased := false }).sourcePermitted .otherSources
#guard !({ qualityProduction with surveyInfoTimelyAccurateComplete := false }).sourcePermitted
  .surveys
#guard !({ qualityCompliant := false } : DataProduction).sourcePermitted .administrativeRecords

/-! ## Access to administrative records (Art. 5) -/

def fullAccess : AdminAccessRight :=
  { prompt := true, freeOfCharge := true, ownSystemOnly := true }
#guard fullAccess.compliant
#guard !({ fullAccess with ownSystemOnly := false }).compliant
#guard adminAccessFeeCents == 0
#guard annexVItemCount == 8
#guard annexVIItemCount == 5
#guard (CustomsMicrodataExchange.required
  { quasiTransit := true, multiMemberStateFlow := false, statisticalPurposes := true })
#guard !(CustomsMicrodataExchange.required
  { quasiTransit := false, multiMemberStateFlow := false, statisticalPurposes := true })
#guard !(CustomsMicrodataExchange.required
  { quasiTransit := true, multiMemberStateFlow := false, statisticalPurposes := false })

/-! ## Domains, topics and delegated-act limits (Art. 6) -/

#guard Domain.all.length == 4
#guard Topic.all.length == 13
example : Domain.internationalActivities ∈ Domain.all := by decide
example : Topic.rdInputs ∈ Topic.all := by decide
#guard replacedTopicCap .shortTerm == 1
#guard replacedTopicCap .countryLevel == 3
#guard replacedTopicCap .regional == 2
#guard replacedTopicCap .internationalActivities == 2
#guard addedTopicCapTotal == 1
#guard delegatedActLeadMonths .innovation == 6
#guard delegatedActLeadMonths .ictUsageEcommerce == 15
#guard delegatedActLeadMonths .businessPopulation == 18
#guard capExemptTopic .globalValueChains
#guard capExemptTopic .innovation
#guard capExemptTopic .ictUsageEcommerce
#guard !capExemptTopic .prices

/-! ## Variable caps (Art. 7) -/

#guard variableCapDomain .shortTerm == 22
#guard variableCapDomain .countryLevel == 93
#guard variableCapDomain .regional == 31
#guard variableCapDomain .internationalActivities == 26
#guard variableCapTopic .globalValueChains == some 20
#guard variableCapTopic .ictUsageEcommerce == some 73
#guard variableCapTopic .innovation == some 57
#guard variableChangeCap .shortTerm == 5
#guard variableChangeCap .countryLevel == 20
#guard variableIncreaseCapTotal == 10
#guard changeCapExempt .innovation
#guard !changeCapExempt .labourInputs
#guard (Domain.all.map variableCapDomain).sum == 172
example : variableChangeCap .countryLevel ≤ variableCapDomain .countryLevel := by decide
example : variableIncreaseCapTotal ≤ variableCapDomain .shortTerm := by decide

/-! ## Business registers (Arts. 8, 9) -/

#guard authoritativeSource .euroGroupsRegister == .euroGroups
#guard authoritativeSource .nationalRegisters == .nationalRegister
#guard authoritativeSource .euroGroupsRegister != authoritativeSource .nationalRegisters
#guard registerCopyRetentionYears == 30
#guard registerActBurdenOk false
#guard !registerActBurdenOk true

/-! ## Exchange of confidential data for the registers (Art. 10) -/

def nsaExchange : RegisterExchange :=
  { sender := .nsa, recipient := .eurostat, purpose := .ensureMneQuality, statisticalOnly := true }
#guard nsaExchange.permitted
#guard (RegisterExchange.permitted
  { sender := .eurostat, recipient := .ecb, purpose := .ensureMneQuality, statisticalOnly := true,
    nsaAuthorisation := true })
#guard !(RegisterExchange.permitted
  { sender := .eurostat, recipient := .ecb, purpose := .ensureMneQuality, statisticalOnly := true })
#guard !(RegisterExchange.permitted { nsaExchange with furtherTransmission := true })
#guard (RegisterExchange.permitted
  { nsaExchange with furtherTransmission := true, collectorAuthorisation := true })
#guard !(RegisterExchange.permitted { nsaExchange with statisticalOnly := false })
def adequatePenalty : Penalty := { effective := true, proportionate := true, dissuasive := true }
#guard adequatePenalty.adequate
#guard !({ adequatePenalty with dissuasive := false }).adequate

/-! ## Intra-Union trade in goods (Arts. 11 to 15) -/

def inOrderExchange : TradeExchange :=
  { statisticalOnly := true, infoAndMetadataProvided := true }
#guard inOrderExchange.inOrder
#guard !({ inOrderExchange with infoAndMetadataProvided := false }).inOrder
#guard exportCoverageRateBp == 9500
#guard exportCoverageOk 9500 9500
#guard !exportCoverageOk 9499 9500
#guard exportCoverageOk 9600 9500
#guard DataElement.mandatoryAll.length == 9
#guard optionalElementAllowed true
#guard !optionalElementAllowed false
def protectedRecord : ProtectedRecord :=
  { trueValue := true, allElements := true, flagged := true, importDisseminationRespects := true }
#guard protectedRecord.protected
#guard !({ protectedRecord with flagged := false }).protected
#guard !researcherAccessOk false
#guard researcherAccessOk true

/-! ## Enabling clause (Art. 16) -/

#guard (EnablingExchange.permitted
  { party := .ecb, statisticalOnly := true, necessaryForQualityOrComparability := true })
#guard !(EnablingExchange.permitted
  { party := .ecb, statisticalOnly := true, necessaryForQualityOrComparability := false })
#guard !(EnablingExchange.permitted
  { party := .nsa, statisticalOnly := false, necessaryForQualityOrComparability := true })

/-! ## Quality, transmission, dissemination (Arts. 17 to 19) -/

example : EuLaw.Statistics.EuropeanStatistics.QualityCriterion.all.length = 8 :=
  qualityCriteriaCount
#guard reportPeriodMonths false 24 == 12
#guard reportPeriodMonths true 24 == 24
#guard reportPeriodMonths true 12 == 12
#guard changeNotificationDeadline ⟨2026, 3, 15⟩ == Date.toDays ⟨2026, 9, 15⟩
#guard reportBurdenOk false true
#guard !reportBurdenOk true true
#guard !reportBurdenOk false false
def flaggedTransmission : ConfidentialTransmission := { trueValue := true, flagged := true }
#guard flaggedTransmission.compliant
#guard !({ flaggedTransmission with trueValue := false }).compliant
#guard reasonedRequestOk true true
#guard !reasonedRequestOk false true
#guard disseminationDecision false false == none
#guard disseminationDecision true false == some .withoutAmendment
#guard disseminationDecision true true == some .amendedToPreventIdentification

/-! ## Pilot studies and financing (Arts. 20, 21) -/

#guard pilotStudiesVoluntary
#guard PilotArea.all.length == 4
#guard pilotReportDue 0 == ⟨2022, 1, 7⟩
#guard pilotReportDue 1 == ⟨2024, 1, 7⟩
#guard pilotReportDue 2 == ⟨2026, 1, 7⟩
#guard pilotEvaluationOk true true true
#guard !pilotEvaluationOk true true false
#guard FundingPurpose.all.length == 5
#guard unionContributionCapBp == 9500
#guard contributionWithinCap 9500
#guard !contributionWithinCap 9501
#guard contributionWithinCap 0

/-! ## Delegation and committee (Arts. 22, 23) -/

#guard delegationStart == ⟨2020, 1, 6⟩
#guard delegationEnd == ⟨2025, 1, 6⟩
#guard delegationReportDeadline == ⟨2024, 4, 6⟩
#guard oppositionDeadline == ⟨2024, 10, 6⟩
#guard extensionPeriodMonths == 60
#guard objectionPeriodMonths false == 2
#guard objectionPeriodMonths true == 4
#guard revocationEffective ⟨2026, 4, 20⟩ == ⟨2026, 4, 21⟩
#guard assistedByESSC
#guard examinationProcedureApplies
example : delegationStart = inForce := by decide
example : inForce < appliesFrom ∧ appliesFrom < tradeExchangeAppliesFrom := by decide
example : Reg1182_71.periodEnd [] ⟨2026, 4, 20⟩ (.months 2) ≤
    Reg1182_71.periodEnd [] ⟨2026, 4, 20⟩ (.months 4) :=
  objectionPeriod_extends [] ⟨2026, 4, 20⟩ (by decide)

/-! ## Derogations (Art. 24) -/

#guard derogationMaxYears == 3
#guard extensionMaxYears == 1
#guard extensionRequestDeadline ⟨2025, 1, 6⟩ == ⟨2024, 7, 6⟩
#guard extensionRequestDeadline ⟨2024, 3, 31⟩ == ⟨2023, 9, 30⟩
example : extensionRequestDeadline ⟨2025, 1, 6⟩ < ⟨2025, 1, 6⟩ := by decide
example : derogationRequestDeadline [] ⟨2022, 1, 3⟩ ≤ derogationLastDay [] ⟨2022, 1, 3⟩ :=
  requestDeadline_before_derogationEnd [] ⟨2022, 1, 3⟩ ⟨2022, 1, 3⟩ (by decide) (by decide)
    (by decide)

/-! ## Repeal (Art. 25) -/

#guard RepealedAct.all.length == 10
example : RepealedAct.reg1165_98 ∈ RepealedAct.all := by decide
#guard RepealedAct.repealDate .reg48_2004 == ⟨2021, 1, 1⟩
#guard RepealedAct.repealDate .dec1608_2003 == ⟨2021, 1, 1⟩
#guard RepealedAct.repealDate .reg638_2004 == ⟨2022, 1, 1⟩
#guard RepealedAct.repealDate .reg471_2009 == ⟨2022, 1, 1⟩
#guard RepealedAct.repealDate .reg1165_98 == ⟨2024, 1, 1⟩
#guard transmissionObligationSurvives ⟨2020, 12, 31⟩ ⟨2021, 1, 1⟩
#guard !transmissionObligationSurvives ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩
#guard RepealedAct.referenceConstrued .reg3924_91
example : RepealedAct.repealDate .reg48_2004 = appliesFrom := by decide
example : RepealedAct.repealDate .reg638_2004 = tradeExchangeAppliesFrom := by decide

/-! ## Entry into force and application (Art. 26) -/

#guard published == ⟨2019, 12, 17⟩
#guard inForce == ⟨2020, 1, 6⟩
#guard appliesFrom == ⟨2021, 1, 1⟩
#guard tradeExchangeAppliesFrom == ⟨2022, 1, 1⟩
example : inForce = ⟨2020, 1, 6⟩ := by decide
example : (⟨2021, 1, 1⟩ : Date) < ⟨2022, 1, 1⟩ ∧ (⟨2022, 1, 1⟩ : Date) < ⟨2024, 1, 1⟩ := by
  exact repealDates_ordered

end EuLaw.Statistics.BusinessStatistics.Tests
