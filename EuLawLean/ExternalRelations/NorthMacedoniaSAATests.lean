import EuLawLean.ExternalRelations.NorthMacedoniaSAA

/-!
# Regulation (EU) 2015/941: tests

Worked cases for `NorthMacedoniaSAA.lean`.
-/

namespace EuLaw.ExternalRelations.NorthMacedoniaSAATests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.ExternalRelations.NorthMacedoniaSAA

#guard saaSignature == (⟨2001, 4, 9⟩ : Date)
#guard saaEntryIntoForce == (⟨2004, 4, 1⟩ : Date)
#guard saaSignature < saaEntryIntoForce
#guard matters.length == 10
#guard Matter.babyBeef ∈ matters
#guard Matter.fraudOrFailureOfCooperation ∈ matters

#guard babyBeefSAAArticle == 27
#guard babyBeefSAAParagraph == 2
#guard babyBeefAdopter == "Commission"
#guard babyBeefProcedure == CommitteeProcedure.examination
#guard fisheryConcessionSAAArticle == 29
#guard fisheryConcessionProcedure == CommitteeProcedure.examination

#guard roundDownTenth 105 == 100
#guard roundDownTenth 109 == 100
#guard roundDownTenth 110 == 110
#guard roundDownTenth 0 == 0
#guard roundDownTenth 100 == 100
#guard roundDownTenth 999 == 990
#guard fullExemptionAdValorem 100
#guard fullExemptionAdValorem 105
#guard fullExemptionAdValorem 109
#guard !fullExemptionAdValorem 110
#guard !fullExemptionAdValorem 111
#guard fullExemptionAdValorem 0
#guard fullExemptionSpecific 100
#guard fullExemptionSpecific 105
#guard !fullExemptionSpecific 110
#guard fullExemptionSpecific 10
#guard roundDownTenth 105 + 105 % 10 == 105

#guard !adaptationTriggered false false false
#guard adaptationTriggered true false false
#guard adaptationTriggered false true false
#guard adaptationTriggered false false true
#guard adaptationProcedure AdaptationTrigger.taricSubdivision == CommitteeProcedure.examination

#guard generalSafeguardSAAArticle == 37
#guard shortageSAAArticle == 38
#guard !art6RequestSupported false
#guard art6RequestSupported true
#guard art6InformWorkingDays == 5
#guard art6InformDeadline [] ⟨2015, 7, 15⟩ == (⟨2015, 7, 22⟩ : Date).toDays
#guard art6DutiesOnFinding.consultsCommittee
#guard art6DutiesOnFinding.informsAndNotifiesMacedonia
#guard art6DutiesOnFinding.providesInfoToCommittee
#guard art6DecisionProcedure == CommitteeProcedure.examination
#guard art6NotifiesCouncilAndCommitteeForthwith
#guard art6DecisionApplicableImmediately
#guard art6ConsultationDays == 30
#guard art6ConsultationEnd ⟨2015, 7, 15⟩ == (⟨2015, 8, 14⟩ : Date)
#guard ⟨2015, 7, 15⟩ < art6ConsultationEnd ⟨2015, 7, 15⟩

#guard exceptionalCriticalGrounds.length == 2
#guard !art7ImmediateMeasures false
#guard art7ImmediateMeasures true
#guard art7DecisionWorkingDays == 5
#guard art7DecisionDeadline [] ⟨2015, 7, 15⟩ == (⟨2015, 7, 22⟩ : Date).toDays
#guard art7Timely [] ⟨2015, 7, 15⟩ ⟨2015, 7, 22⟩
#guard !art7Timely [] ⟨2015, 7, 15⟩ ⟨2015, 7, 23⟩
#guard art7Procedure false == CommitteeProcedure.examination
#guard art7Procedure true == CommitteeProcedure.urgency

#guard agriSafeguardBases.length == 4
#guard AgriSafeguardBasis.protocol3 ∈ agriSafeguardBases
#guard art8Procedure AgriSafeguardBasis.saaArticle30 false == MeasureProcedure.marketOrganisation
#guard art8Procedure AgriSafeguardBasis.protocol3 true == MeasureProcedure.article352TFEU
#guard art8Procedure AgriSafeguardBasis.saaArticle37 true ≠ MeasureProcedure.examination
#guard art8Procedure AgriSafeguardBasis.saaAnnex false ≠ MeasureProcedure.urgency
#guard art8Conditions.length == 4
#guard !art8MayAct false
#guard art8MayAct true

#guard dumpingSAAArticle == 36
#guard dumpingSAAArticleParagraph == 1
#guard dumpingSAAProcedureParagraph == 2
#guard antiDumpingRegulation == "1225/2009"

#guard competitionSAAArticle == 69
#guard art10CommissionInitiativeOrRequest false true
#guard art10CommissionInitiativeOrRequest true false
#guard !art10CommissionInitiativeOrRequest false false
#guard art10MeasureRoute CompetitionMeasureKind.aid == "Regulation (EC) No 597/2009 procedures"
#guard art10MeasureRoute CompetitionMeasureKind.other == "examination procedure of Art. 12(4)"
#guard aidRegulation == "597/2009"
#guard art10ConditionsSAAParagraph == 5
#guard !art10MayAdoptMeasures false
#guard art10MayAdoptMeasures true
#guard competitionCriteria.length == 3
#guard 101 ∈ competitionCriteria
#guard 102 ∈ competitionCriteria
#guard 107 ∈ competitionCriteria
#guard 103 ∉ competitionCriteria

#guard fraudSAAArticle == 42
#guard cooperationFailures.length == 5
#guard CooperationFailure.protocol5Breach ∈ cooperationFailures
#guard art11FindingBasis true false
#guard art11FindingBasis false true
#guard !art11FindingBasis false false
#guard art11DutiesOnFinding.informsCouncil
#guard art11DutiesOnFinding.entersConsultationsImmediately
#guard art11MayCallPrecautionary
#guard art11MayPublishNotice
#guard art11PublicationVenue == "Official Journal of the European Union"
#guard art11FurtherProcedure == CommitteeProcedure.examination
#guard !art11MayTakeFurtherMeasures true
#guard art11MayTakeFurtherMeasures false

#guard committeeFor CommitteeTask.babyBeefConcessions == Committee.commonOrganisationAgriculturalMarkets
#guard committeeFor CommitteeTask.tariffArticle == Committee.customsCode
#guard committeeFor CommitteeTask.safeguardMatters == Committee.safeguards
#guard agriculturalCommitteeRegulation == "1308/2013"
#guard agriculturalCommitteeArticle == 229
#guard customsCodeCommitteeRegulation == "952/2013"
#guard customsCodeCommitteeArticle == 285
#guard safeguardsCommitteeRegulation == "2015/478"
#guard safeguardsCommitteeArticle == 3
#guard safeguardsCommitteeParagraph == 1
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.examination == 5
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.urgency == 8
#guard urgencyArticles == [8, 5]

#guard art13NotifyingAuthority == "Commission"
#guard art13OnBehalfOfUnion
#guard art13NotificationRecipients.length == 2
#guard SaaBody.stabilisationAssociationCouncil ∈ art13NotificationRecipients
#guard SaaBody.stabilisationAssociationCommittee ∈ art13NotificationRecipients

#guard repealedRegulation == "153/2002"
#guard amendingRegulations == ["3/2003", "37/2014"]
#guard referencesConstruedAsThisRegulation
#guard hasCorrelationTable

#guard adoption == (⟨2015, 6, 9⟩ : Date)
#guard publication == (⟨2015, 6, 25⟩ : Date)
#guard adoption < publication
#guard entryIntoForce == (⟨2015, 7, 15⟩ : Date)
#guard publication < entryIntoForce
#guard entryIntoForce.toDays - publication.toDays == 20
#guard ojCitation.cite == "OJ L 160, 25.6.2015, p. 76"
#guard ojCitation.wellFormed
#guard OfficialJournal.eli .reg 2015 941 == "http://data.europa.eu/eli/reg/2015/941/oj"

example : fullExemptionAdValorem 109 = true := by decide
example : fullExemptionAdValorem 110 = false := by decide
example : fullExemptionSpecific 109 = true := by decide
example : fullExemptionSpecific 110 = false := by decide
example : art6InformDeadline [] ⟨2015, 7, 15⟩ = (⟨2015, 7, 22⟩ : Date).toDays := by decide
example : art7DecisionDeadline [] ⟨2015, 7, 15⟩ = (⟨2015, 7, 22⟩ : Date).toDays := by decide
example : art6ConsultationEnd ⟨2015, 7, 15⟩ = ⟨2015, 8, 14⟩ := by decide
example : art6InformDeadline [] ⟨2015, 7, 15⟩ < (art6ConsultationEnd ⟨2015, 7, 15⟩).toDays := by decide
example : entryIntoForce = ⟨2015, 7, 15⟩ := by decide
example : roundDownTenth 105 = 100 ∧ roundDownTenth 110 = 110 := by decide

end EuLaw.ExternalRelations.NorthMacedoniaSAATests
