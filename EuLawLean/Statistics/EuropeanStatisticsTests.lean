import EuLawLean.Statistics.EuropeanStatistics

/-!
# Tests: Regulation (EC) No 223/2009 on European statistics

Principles and quality criteria, governance, the confidentiality decision, requests to private
data holders and their deadlines and fines, urgent statistical actions and final provisions.
-/

namespace EuLaw.Statistics.EuropeanStatistics.Tests

open EuLaw.Time EuLaw.Statistics.EuropeanStatistics

/-! ## Principles and quality (Arts. 2, 12, 17g, 18) -/

#guard Principle.all.length == 6
#guard Principle.statisticalConfidentiality.point == 'e'
#guard QualityCriterion.all.length == 8
#guard QualityCriterion.punctuality.point == 'd'
#guard QualityCriterion.clarity.point == QualityCriterion.accessibility.point
-- Release on 5 March 2026 for a target date of 1 March 2026: four days late.
#guard punctualityDelay ⟨2026, 3, 5⟩ ⟨2026, 3, 1⟩ == 4
#guard punctualityDelay ⟨2026, 2, 27⟩ ⟨2026, 3, 1⟩ == 0
-- Quarterly figures for a quarter ending 31 March 2026 available on 30 April 2026: 30 days.
#guard timelinessLag ⟨2026, 3, 31⟩ ⟨2026, 4, 30⟩ == 30
def fullQuality : Statistic := { criteriaMet := QualityCriterion.all }
def experimental : Statistic := { criteriaMet := [.relevance], underDevelopment := true }
def experimentalLabelled : Statistic :=
  { criteriaMet := [.relevance], underDevelopment := true, nationalAgreement := true,
    labelled := true }
#guard fullQuality.qualityOk
#guard !({ criteriaMet := [.relevance, .accuracy] } : Statistic).qualityOk
#guard experimental.qualityOk
#guard !experimental.eurostatMayDisseminate
#guard experimentalLabelled.eurostatMayDisseminate
#guard fullQuality.eurostatMayDisseminate
#guard earlyEurostatDissemination true true
#guard !earlyEurostatDissemination true false

/-! ## Governance (Arts. 5a, 6a, 7, 11, 28) -/

#guard decides .nsi .releaseTiming == .headOfNSI
#guard decides .eurostat .methods == .directorGeneral
def openCompetition : Procedure :=
  { transparent := true, professionalCriteriaOnly := true, equalOpportunities := true }
#guard openCompetition.compliant
#guard !{ openCompetition with professionalCriteriaOnly := false }.compliant
#guard !dismissalLawful true
#guard committeeRole .eurostat == some .chair
#guard committeeRole .otherNational == none
#guard ConsultationTopic.all.length == 6
#guard OldCommittee.statisticalProgramme.construedAsESSCommittee
-- Commitment published on 1 May 2017: no progress report; none or late: progress report.
#guard !progressReportRequired (some ⟨2017, 5, 1⟩)
#guard progressReportRequired (some ⟨2017, 7, 1⟩)
#guard progressReportRequired none
#guard nextProgressUpdate ⟨2024, 9, 15⟩ == ⟨2026, 9, 15⟩
#guard commissionReportDue 0 == ⟨2018, 6, 9⟩
#guard commissionReportDue 4 == ⟨2026, 6, 9⟩
#guard esgabReportDue == commissionReportDue 0

/-! ## Programme and actions (Arts. 14, 16a, 17) -/

def pilotSurvey : DirectAction :=
  { referenceYears := 3, dataAvailable := true, unionFinancesCosts := true }
#guard pilotSurvey.permitted
#guard !{ pilotSurvey with referenceYears := 4 }.permitted
def crisisAction : UrgentAction :=
  { emergencyMechanismActivated := true, strictlyNecessary := true, notUnderProgramme := true,
    priorExamination := true }
#guard crisisAction.mayUndertake
#guard !{ crisisAction with priorExamination := false }.mayUndertake
-- Act adopted 15 March 2026, crisis lasting to 31 December 2027: 15 March 2027 without
-- extension, 31 December 2027 with one.
#guard Date.ofDays (urgentActExpiry ⟨2026, 3, 15⟩ ⟨2027, 12, 31⟩ false) == ⟨2027, 3, 15⟩
#guard Date.ofDays (urgentActExpiry ⟨2026, 3, 15⟩ ⟨2027, 12, 31⟩ true) == ⟨2027, 12, 31⟩
-- Crisis lasting to 31 December 2029: the extension stops at 15 March 2028.
#guard Date.ofDays (urgentActExpiry ⟨2026, 3, 15⟩ ⟨2029, 12, 31⟩ true) == ⟨2028, 3, 15⟩
#guard workProgrammeDeadline 2027 == ⟨2026, 4, 30⟩

/-! ## Data access and private data holders (Arts. 17a to 17e) -/

#guard ({ relevantAndNecessary := true, ownAdministrativeSystem := true } : AdminAccess).due
#guard !({ relevantAndNecessary := true, ownAdministrativeSystem := false } : AdminAccess).due
#guard adminAccessFeeCents == 0
def retailer : EuLaw.Digital.NIS2.Size := ⟨5000, 2000000000, 900000000⟩
def bakery : EuLaw.Digital.NIS2.Size := ⟨20, 3000000, 1000000⟩
def scannerData : DataRequest :=
  { requester := .nsi, strictlyNecessary := true, noOtherMeans := false, burdenReduction := true,
    holderSize := retailer }
#guard scannerData.permitted
#guard !{ scannerData with holderSize := bakery }.permitted
#guard { scannerData with holderSize := bakery, specificInterest := true }.permitted
#guard !{ scannerData with requester := .eurostat }.permitted
#guard { scannerData with requester := .eurostat, eurostatMoreEfficient := true }.permitted
#guard !{ scannerData with requester := .otherNational }.permitted
#guard !{ scannerData with noOtherMeans := false, burdenReduction := false }.permitted
#guard escalationFor .nsi == some .secondRequest
#guard escalationFor .eurostat == some .decision
-- Request notified 15 January 2026: three months end on Wednesday 15 April 2026.
#guard Date.ofDays (agreementPeriodEnd [] ⟨2026, 1, 15⟩) == ⟨2026, 4, 15⟩
#guard !mayEscalate [] ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ false false
#guard mayEscalate [] ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false false
#guard !mayEscalate [] ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ true false
#guard mayEscalate [] ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ true true
-- Notified 14 March 2026: three months end Sunday 14 June 2026, moved to Monday 15 June.
#guard Date.ofDays (agreementPeriodEnd [] ⟨2026, 3, 14⟩) == ⟨2026, 6, 15⟩
-- Decision of 4 May 2026: a deadline of 19 May is 15 days, 18 May is too short.
#guard decisionPeriodOk ⟨2026, 5, 4⟩ ⟨2026, 5, 19⟩
#guard !decisionPeriodOk ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩
#guard fineCapCents false == 2500000
#guard fineCapCents true == 5000000
#guard isRecurrence (some ⟨2024, 6, 1⟩) ⟨2026, 6, 1⟩
#guard !isRecurrence (some ⟨2022, 6, 1⟩) ⟨2026, 6, 1⟩
#guard !isRecurrence none ⟨2026, 6, 1⟩
-- Data due Monday 1 June 2026, nothing supplied: fine decision by Tuesday 1 June 2027.
#guard Date.ofDays (fineDecisionLastDay [] (.noData ⟨2026, 6, 1⟩)) == ⟨2027, 6, 1⟩
#guard fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 3, 1⟩ none 2500000 true true
#guard !fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 3, 1⟩ none 3000000 true true
#guard fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 3, 1⟩ (some ⟨2025, 1, 10⟩) 3000000 true true
#guard !fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 7, 1⟩ none 1000000 true true
-- No fine without fault or negligence, or without a hearing.
#guard !fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 3, 1⟩ none 1000000 false true
#guard !fineLawful [] (.noData ⟨2026, 6, 1⟩) ⟨2027, 3, 1⟩ none 1000000 true false
-- Decision final on 10 September 2027: enforcement until Friday 10 September 2032.
#guard Date.ofDays (enforcementLastDay [] ⟨2027, 9, 10⟩) == ⟨2032, 9, 10⟩
#guard CourtOutcome.cancel.apply 2500000 == 0
#guard (CourtOutcome.reduce 1000000).apply 2500000 == 1500000
#guard (CourtOutcome.increase 500000).apply 2500000 == 3000000
#guard ({ statisticalOnly := true, personal := true, pseudonymised := true } : PrivateDataUse).compliant
#guard !({ statisticalOnly := true, personal := true } : PrivateDataUse).compliant
#guard !({ statisticalOnly := true, sharedOutsideESS := true } : PrivateDataUse).compliant
def agreedSharing : PrivateDataUse :=
  { statisticalOnly := true, sharedOutsideESS := true, holderAgreed := true }
#guard agreedSharing.compliant
#guard gdprSpecialCategoryCondition == .j_archivingResearch

/-! ## Statistical confidentiality (Arts. 3, 19 to 23, 25) -/

#guard ({ name := true } : Identifiers).classify == .direct
#guard ({ publicIdNumber := true } : Identifiers).classify == .direct
#guard ({ otherMeans := true } : Identifiers).classify == .indirect
#guard ({} : Identifiers).classify == .anonymous
-- Turnover of a named enterprise in a business survey: no release without its agreement.
def namedTurnover : Request := { channel := .release, identifiability := .direct }
#guard !allowed namedTurnover
#guard allowed { namedTurnover with consent := true }
#guard allowed legislativeActRelease
#guard !allowed { legislativeActRelease with unitRequestedProtection := true }
#guard allowed publicRegisterRelease
-- A tax authority asks the NSI for survey answers on a named household: refused.
#guard !allowed { channel := .nonStatisticalUse, identifiability := .direct }
#guard allowed { channel := .nonStatisticalUse, identifiability := .anonymous }
-- Public use file of the labour force survey.
#guard allowed { channel := .publicUseFile, identifiability := .anonymous }
#guard !allowed { channel := .publicUseFile, identifiability := .indirect }
#guard !allowed { channel := .publicUseFile, identifiability := .anonymous, atEurostat := true }
def approvedFile : Request :=
  { channel := .publicUseFile, identifiability := .anonymous, atEurostat := true,
    providerApproval := true }
#guard allowed approvedFile
-- Scientific use file for a university researcher.
def researchFile : Request :=
  { channel := .researchAccess, identifiability := .indirect, research := true }
#guard allowed researchFile
#guard !allowed { researchFile with identifiability := .direct }
#guard !allowed { researchFile with identifiability := .direct, consent := true }
#guard !allowed { researchFile with research := false }
#guard !allowed { researchFile with atEurostat := true }
#guard allowed { researchFile with atEurostat := true, providerApproval := true }
-- Transmission of enterprise microdata from an NSI to Eurostat and to the central bank.
def toEurostat : Request :=
  { channel := .essTransmission, identifiability := .direct, necessary := true }
#guard allowed toEurostat
#guard !allowed { toEurostat with necessary := false }
#guard !allowed { toEurostat with onward := true }
#guard allowed { toEurostat with onward := true, collectorAuthorisation := true }
#guard !allowed { toEurostat with channel := .escbTransmission }
def toCentralBank : Request :=
  { toEurostat with channel := .escbTransmission, necessityJustified := true }
#guard allowed toCentralBank
#guard !allowed { toCentralBank with atEurostat := true }
#guard staffAccess .official true false
#guard !staffAccess .contractor true false
#guard staffAccess .contractor true true
#guard !staffAccess .official false true

/-! ## Final provisions (Arts. 27a, 29) -/

#guard inForce == ⟨2009, 4, 1⟩
#guard evaluationDeadline == ⟨2029, 12, 27⟩

end EuLaw.Statistics.EuropeanStatistics.Tests
