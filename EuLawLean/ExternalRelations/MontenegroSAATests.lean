import EuLawLean.ExternalRelations.MontenegroSAA

/-!
# Regulation (EU) 2015/752: tests

Worked cases for `MontenegroSAA.lean`.
-/

namespace EuLaw.ExternalRelations.MontenegroSAATests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.ExternalRelations.MontenegroSAA

#guard saaSignature == (⟨2007, 10, 15⟩ : Date)
#guard saaEntryIntoForce == (⟨2010, 5, 1⟩ : Date)
#guard saaSignature < saaEntryIntoForce
#guard matters.length == 9
#guard Matter.fishQuotas ∈ matters
#guard Matter.fraudOrFailureOfCooperation ∈ matters

#guard fishQuotaSAAArticle == 29
#guard fishQuotaAdopter == "Commission"
#guard fishQuotaProcedure == CommitteeProcedure.examination

#guard roundDownTenth 105 == 100
#guard roundDownTenth 109 == 100
#guard roundDownTenth 110 == 110
#guard roundDownTenth 0 == 0
#guard roundDownTenth 100 == 100
#guard fullExemptionAdValorem 100
#guard fullExemptionAdValorem 105
#guard !fullExemptionAdValorem 110
#guard fullExemptionAdValorem 0
#guard !fullExemptionAdValorem 111
#guard fullExemptionSpecific 100
#guard fullExemptionSpecific 105
#guard !fullExemptionSpecific 110
#guard fullExemptionSpecific 10
#guard roundDownTenth 105 + 105 % 10 == 105

#guard !adaptationTriggered false false false false
#guard adaptationTriggered true false false false
#guard adaptationTriggered false true false false
#guard adaptationTriggered false false true false
#guard adaptationTriggered false false false true
#guard adaptationProcedure AdaptationTrigger.taricSubdivision == CommitteeProcedure.examination

#guard generalSafeguardRoute false == SafeguardProcedure.examination
#guard generalSafeguardRoute true == SafeguardProcedure.asProvidedInSAA
#guard shortageRoute true == SafeguardProcedure.examination
#guard generalSafeguardSAAArticle == 41
#guard shortageSAAArticle == 42

#guard !art7ImmediateMeasures false
#guard art7ImmediateMeasures true
#guard art7DecisionWorkingDays == 5
#guard art7DecisionDeadline [] ⟨2015, 6, 8⟩ == (⟨2015, 6, 15⟩ : Date).toDays
#guard art7Timely [] ⟨2015, 6, 8⟩ ⟨2015, 6, 15⟩
#guard !art7Timely [] ⟨2015, 6, 8⟩ ⟨2015, 6, 16⟩
#guard art7Procedure false == CommitteeProcedure.examination
#guard art7Procedure true == CommitteeProcedure.urgency

#guard art8MayAct false true
#guard art8MayAct true false
#guard !art8MayAct false false
#guard art8NoReferralDeadline [] ⟨2015, 6, 8⟩ == (⟨2015, 6, 11⟩ : Date).toDays
#guard art8ReferralEndDate [] ⟨2015, 6, 8⟩ == (⟨2015, 7, 8⟩ : Date)
#guard art8ReferralDeadline [] ⟨2015, 6, 8⟩ == (⟨2015, 7, 13⟩ : Date).toDays
#guard art8DecisionDeadline [] ⟨2015, 6, 8⟩ false == (⟨2015, 6, 11⟩ : Date).toDays
#guard art8DecisionDeadline [] ⟨2015, 6, 8⟩ true == (⟨2015, 7, 13⟩ : Date).toDays
#guard art8NotifiesCouncil true
#guard art8Procedure true == CommitteeProcedure.urgency
#guard art8Procedure false == CommitteeProcedure.examination

#guard committeeFor CommitteeTask.technicalAdaptations == Committee.customsCode
#guard committeeFor CommitteeTask.safeguards == Committee.safeguards
#guard customsCodeCommitteeRegulation == "952/2013"
#guard customsCodeCommitteeArticle == 285
#guard safeguardsCommitteeRegulation == "2015/478"
#guard safeguardsCommitteeArticle == 3
#guard safeguardsCommitteeParagraph == 1
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.examination == 5
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.urgency == 8
#guard 5 ∈ urgencyArticles
#guard 8 ∈ urgencyArticles

#guard tradeDefencePractice true false == some TradeDefencePractice.dumping
#guard tradeDefencePractice false true == some TradeDefencePractice.subsidy
#guard tradeDefencePractice true true == some TradeDefencePractice.dumpingAndSubsidy
#guard tradeDefencePractice false false == none
#guard tradeDefenceRegulations TradeDefencePractice.dumping == ["1225/2009"]
#guard tradeDefenceRegulations TradeDefencePractice.subsidy == ["597/2009"]
#guard (tradeDefenceRegulations TradeDefencePractice.dumpingAndSubsidy).length == 2
#guard dumpingSubsidySAAArticle == 40
#guard dumpingSubsidySAAArticleParagraph == 2

#guard competitionSAAArticle == 73
#guard art11CommissionInitiativeOrRequest false true
#guard art11CommissionInitiativeOrRequest true false
#guard !art11CommissionInitiativeOrRequest false false
#guard art11MeasureRoute CompetitionMeasureKind.aid == "Regulation (EC) No 597/2009 procedures"
#guard art11MeasureRoute CompetitionMeasureKind.other == "Article 207 of the Treaty procedure"
#guard competitionCriteria.length == 3
#guard 101 ∈ competitionCriteria
#guard 102 ∈ competitionCriteria
#guard 107 ∈ competitionCriteria
#guard 103 ∉ competitionCriteria

#guard fraudSAAArticle == 46
#guard art12FindingBasis true false
#guard art12FindingBasis false true
#guard !art12FindingBasis false false
#guard art12DutiesOnFinding.informsCouncil
#guard art12DutiesOnFinding.notifiesCommittee
#guard art12DutiesOnFinding.entersConsultations
#guard art12PublicationVenue == "Official Journal of the European Union"
#guard art12PublicationByCommission "Commission"
#guard !art12PublicationByCommission "Montenegro"
#guard art12MaySuspend true
#guard !art12MaySuspend false
#guard art12SuspensionProcedure == CommitteeProcedure.examination

#guard art13NotifyingAuthority == "Commission"
#guard art13OnBehalfOfUnion
#guard art13NotificationRecipients.length == 2
#guard SaaBody.stabilisationAssociationCouncil ∈ art13NotificationRecipients
#guard SaaBody.stabilisationAssociationCommittee ∈ art13NotificationRecipients

#guard repealedRegulation == "140/2008"
#guard amendingRegulation == "37/2014"
#guard referencesConstruedAsThisRegulation
#guard hasCorrelationTable

#guard adoption == (⟨2015, 4, 29⟩ : Date)
#guard publication == (⟨2015, 5, 19⟩ : Date)
#guard entryIntoForce == (⟨2015, 6, 8⟩ : Date)
#guard publication < entryIntoForce
#guard entryIntoForce.toDays - publication.toDays == 20
#guard ojCitation.cite == "OJ L 123, 19.5.2015, p. 16"
#guard OfficialJournal.eli .reg 2015 752 == "http://data.europa.eu/eli/reg/2015/752/oj"

example : fullExemptionAdValorem 109 = true := by decide
example : fullExemptionAdValorem 110 = false := by decide
example : fullExemptionSpecific 109 = true := by decide
example : fullExemptionSpecific 110 = false := by decide
example : art7DecisionDeadline [] ⟨2015, 6, 8⟩ = (⟨2015, 6, 15⟩ : Date).toDays := by decide
example : art8NoReferralDeadline [] ⟨2015, 6, 8⟩ = (⟨2015, 6, 11⟩ : Date).toDays := by decide
example : art8ReferralDeadline [] ⟨2015, 6, 8⟩ = (⟨2015, 7, 13⟩ : Date).toDays := by decide
example : entryIntoForce = ⟨2015, 6, 8⟩ := by decide

end EuLaw.ExternalRelations.MontenegroSAATests
