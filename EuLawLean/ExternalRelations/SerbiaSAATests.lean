import EuLawLean.ExternalRelations.SerbiaSAA

/-!
# Regulation (EU) No 332/2014: tests

Worked cases for `SerbiaSAA.lean`.
-/

namespace EuLaw.ExternalRelations.SerbiaSAATests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.ExternalRelations.SerbiaSAA

-- Art. 1 and recitals 1, 8: the SAA and Interim Agreement dates.
#guard saaSignature == (⟨2008, 4, 29⟩ : Date)
#guard saaConclusion == (⟨2013, 7, 22⟩ : Date)
#guard saaEntryIntoForce == (⟨2013, 9, 1⟩ : Date)
#guard interimAgreementEntryIntoForce == (⟨2010, 2, 1⟩ : Date)
#guard saaSignature < saaConclusion && saaConclusion < saaEntryIntoForce
#guard interimAgreementEntryIntoForce < saaEntryIntoForce
#guard saaReferencesViaInterim
#guard matters.length == 10
#guard Matter.fishQuotas ∈ matters
#guard Matter.surveillance ∈ matters
#guard Matter.fraudOrFailureOfCooperation ∈ matters

-- Art. 2: fish and fishery product quotas under Article 14 of the Interim Agreement, thereafter
-- Article 29 of the SAA, by the examination procedure.
#guard interimFishQuotaArticle == 14
#guard saaFishQuotaArticle == 29
#guard interimFishQuotaArticle != saaFishQuotaArticle
#guard fishQuotaAdopter == "Commission"
#guard fishQuotaProcedure == CommitteeProcedure.examination

-- Art. 3: rounding down to the first decimal place and the full exemption thresholds.
#guard roundDownTenth 105 == 100
#guard roundDownTenth 109 == 100
#guard roundDownTenth 110 == 110
#guard roundDownTenth 0 == 0
#guard roundDownTenth 100 == 100
#guard fullExemptionAdValorem 100
#guard fullExemptionAdValorem 105
#guard fullExemptionAdValorem 109
#guard !fullExemptionAdValorem 110
#guard !fullExemptionAdValorem 111
#guard fullExemptionAdValorem 0
#guard fullExemptionSpecific 100
#guard fullExemptionSpecific 105
#guard fullExemptionSpecific 109
#guard !fullExemptionSpecific 110
#guard fullExemptionSpecific 10
#guard roundDownTenth 105 + 105 % 10 == 105
#guard roundDownTenth (roundDownTenth 137) == roundDownTenth 137

-- Art. 4: technical adaptations.
#guard !adaptationTriggered false false false false
#guard adaptationTriggered true false false false
#guard adaptationTriggered false true false false
#guard adaptationTriggered false false true false
#guard adaptationTriggered false false false true
#guard adaptationProcedure AdaptationTrigger.taricSubdivision == CommitteeProcedure.examination
#guard adaptationProcedure AdaptationTrigger.combinedNomenclature == CommitteeProcedure.examination

-- Arts. 5 to 7: safeguard, shortage and exceptional circumstances.
#guard generalSafeguardRoute false == SafeguardProcedure.examination
#guard generalSafeguardRoute true == SafeguardProcedure.asProvidedInSAA
#guard shortageRoute true == SafeguardProcedure.examination
#guard shortageRoute false == SafeguardProcedure.examination
#guard generalSafeguardSAAArticle == 41
#guard shortageSAAArticle == 42
#guard !art7ImmediateMeasures false
#guard art7ImmediateMeasures true
#guard art7Procedure == CommitteeProcedure.urgency
#guard art7Procedure != CommitteeProcedure.examination
#guard safeguardMeasureProcedure true true == SafeguardProcedure.urgency
#guard safeguardMeasureProcedure true false == SafeguardProcedure.urgency
#guard safeguardMeasureProcedure false true == SafeguardProcedure.asProvidedInSAA
#guard safeguardMeasureProcedure false false == SafeguardProcedure.examination
#guard exceptionalCriticalGrounds.length == 2

-- Art. 8(2)(a): three working days from receipt. Monday 2 September 2013 gives Thursday
-- 5 September 2013.
#guard art8NoReferralWorkingDays == 3
#guard art8NoReferralDeadline [] ⟨2013, 9, 2⟩ == (⟨2013, 9, 5⟩ : Date).toDays
-- Friday 6 September 2013: the three working days skip the weekend, so the deadline is Wednesday
-- 11 September, five calendar days later, not Monday 9 September.
#guard art8NoReferralDeadline [] ⟨2013, 9, 6⟩ == (⟨2013, 9, 11⟩ : Date).toDays
#guard art8NoReferralDeadline [] ⟨2013, 9, 6⟩ > (⟨2013, 9, 9⟩ : Date).toDays
-- Art. 8(2)(b): end of the 30-day period of Article 41(5)(a) of the SAA, then three days.
#guard saaReferralDays == 30
#guard art8ReferralEndDate [] ⟨2013, 9, 2⟩ == (⟨2013, 10, 2⟩ : Date)
#guard art8ReferralDeadline [] ⟨2013, 9, 2⟩ == (⟨2013, 10, 7⟩ : Date).toDays
#guard art8DecisionDeadline [] ⟨2013, 9, 2⟩ false == (⟨2013, 9, 5⟩ : Date).toDays
#guard art8DecisionDeadline [] ⟨2013, 9, 2⟩ true == (⟨2013, 10, 7⟩ : Date).toDays
#guard art8NoReferralDeadline [] ⟨2013, 9, 2⟩ <= art8ReferralDeadline [] ⟨2013, 9, 2⟩
#guard art8MayAct false true
#guard art8MayAct true false
#guard !art8MayAct false false
#guard art8Procedure true == CommitteeProcedure.urgency
#guard art8Procedure false == CommitteeProcedure.examination
#guard art8UrgencyIncludesPara2
#guard art8SAAArticle32 == 32
#guard art8SAAArticle32Paragraph == 2
#guard art8SAAArticle41 == 41

-- Art. 9: surveillance under Article 32(2) of the SAA, procedure of Article 308d of Regulation
-- (EEC) No 2454/93.
#guard surveillanceSAAArticle == 32
#guard surveillanceSAAArticleParagraph == 2
#guard surveillanceGoods == "Annex V to Protocol 3 to the SAA"
#guard surveillanceProcedureRegulation == "2454/93"
#guard surveillanceProcedureArticle == "308d"

-- Art. 10: dumping and subsidy routed to Regulations (EC) No 1225/2009 and (EC) No 597/2009.
#guard dumpingSubsidySAAArticle == 40
#guard dumpingSubsidySAAArticleParagraph == 2
#guard tradeDefencePractice true false == some TradeDefencePractice.dumping
#guard tradeDefencePractice false true == some TradeDefencePractice.subsidy
#guard tradeDefencePractice true true == some TradeDefencePractice.dumpingAndSubsidy
#guard tradeDefencePractice false false == none
#guard tradeDefenceRegulations TradeDefencePractice.dumping == ["1225/2009"]
#guard tradeDefenceRegulations TradeDefencePractice.subsidy == ["597/2009"]
#guard (tradeDefenceRegulations TradeDefencePractice.dumpingAndSubsidy).length == 2
#guard "597/2009" ∉ tradeDefenceRegulations TradeDefencePractice.dumping
#guard "1225/2009" ∉ tradeDefenceRegulations TradeDefencePractice.subsidy

-- Art. 11: competition under Article 73 of the SAA.
#guard competitionSAAArticle == 73
#guard art11CommissionInitiativeOrRequest false true
#guard art11CommissionInitiativeOrRequest true false
#guard !art11CommissionInitiativeOrRequest false false
#guard art11MeasureRoute CompetitionMeasureKind.aid == "Regulation (EC) No 597/2009 procedures"
#guard art11MeasureRoute CompetitionMeasureKind.other == "Article 73 of the SAA"
#guard competitionCriteria.length == 3
#guard 101 ∈ competitionCriteria
#guard 102 ∈ competitionCriteria
#guard 107 ∈ competitionCriteria
#guard 103 ∉ competitionCriteria

-- Art. 12: fraud or failure to provide administrative cooperation under Article 46 of the SAA.
#guard fraudSAAArticle == 46
#guard art12FindingBasis true false
#guard art12FindingBasis false true
#guard !art12FindingBasis false false
#guard art12DutiesOnFinding.informsEuropeanParliament
#guard art12DutiesOnFinding.informsCouncil
#guard art12DutiesOnFinding.notifiesCommittee
#guard art12DutiesOnFinding.entersConsultations
#guard art12PublicationVenue == "Official Journal of the European Union"
#guard art12PublicationByCommission "Commission"
#guard !art12PublicationByCommission "Serbia"
#guard art12MaySuspend true
#guard !art12MaySuspend false
#guard art12SuspensionProcedure == CommitteeProcedure.examination

-- Art. 13: committee procedure. Arts. 2, 4 and 12 to the Customs Code Committee of Article 184
-- of Regulation (EC) No 450/2008; Arts. 5 to 8 to the committee of Article 4 of Regulation (EC) No
-- 260/2009.
#guard committeeFor CommitteeTask.fishQuotas == Committee.customsCode
#guard committeeFor CommitteeTask.technicalAdaptations == Committee.customsCode
#guard committeeFor CommitteeTask.fraudSuspension == Committee.customsCode
#guard committeeFor CommitteeTask.safeguards == Committee.safeguards
#guard Committee.customsCode != Committee.safeguards
#guard customsCodeCommitteeRegulation == "450/2008"
#guard customsCodeCommitteeArticle == 184
#guard safeguardsCommitteeRegulation == "260/2009"
#guard safeguardsCommitteeArticle == 4
#guard committeeUnder182 Committee.customsCode
#guard committeeUnder182 Committee.safeguards
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.examination == 5
#guard CommitteeProcedure.regulation182Article CommitteeProcedure.urgency == 8
#guard 5 ∈ urgencyArticles
#guard 8 ∈ urgencyArticles
#guard urgencyParagraphs == [1, 2, 3, 4]

-- Art. 14: notification by the Commission on behalf of the Union.
#guard art14NotifyingAuthority == "Commission"
#guard art14OnBehalfOfUnion
#guard art14NotificationRecipients.length == 2
#guard SaaBody.stabilisationAssociationCouncil ∈ art14NotificationRecipients
#guard SaaBody.stabilisationAssociationCommittee ∈ art14NotificationRecipients

-- Art. 15: entry into force on 25 April 2014, the twentieth day after the 5 April 2014
-- publication; application from 1 September 2013, Arts. 2, 3 and 4 from 1 February 2010.
#guard adoption == (⟨2014, 3, 11⟩ : Date)
#guard publication == (⟨2014, 4, 5⟩ : Date)
#guard entryIntoForce == (⟨2014, 4, 25⟩ : Date)
#guard adoption < publication
#guard publication < entryIntoForce
#guard entryIntoForce.toDays - publication.toDays == 20
#guard applicationDate == (⟨2013, 9, 1⟩ : Date)
#guard arts234ApplicationDate == (⟨2010, 2, 1⟩ : Date)
#guard applicationDate < entryIntoForce
#guard arts234ApplicationDate < adoption
#guard binding_in_entirety_and_directly_applicable
#guard ojCitation.cite == "OJ L 103, 5.4.2014, p. 10"
#guard ojCitation.wellFormed
#guard OfficialJournal.eli .reg 2014 332 == "http://data.europa.eu/eli/reg/2014/332/oj"

example : fullExemptionAdValorem 109 = true := by decide
example : fullExemptionAdValorem 110 = false := by decide
example : fullExemptionSpecific 109 = true := by decide
example : fullExemptionSpecific 110 = false := by decide
example : roundDownTenth 1049 == 1040 := by decide
example : art8NoReferralDeadline [] ⟨2013, 9, 2⟩ = (⟨2013, 9, 5⟩ : Date).toDays := by decide
example : art8NoReferralDeadline [] ⟨2013, 9, 6⟩ = (⟨2013, 9, 11⟩ : Date).toDays := by decide
example : art8ReferralEndDate [] ⟨2013, 9, 2⟩ = ⟨2013, 10, 2⟩ := by decide
example : art8ReferralDeadline [] ⟨2013, 9, 2⟩ = (⟨2013, 10, 7⟩ : Date).toDays := by decide
example : art8NoReferralDeadline [] ⟨2013, 9, 6⟩ ≤ art8ReferralDeadline [] ⟨2013, 9, 6⟩ := by
  exact art8_no_referral_le_referral ⟨2013, 9, 6⟩
example : entryIntoForce = ⟨2014, 4, 25⟩ := by decide
example : arts234ApplicationDate < applicationDate ∧ applicationDate < entryIntoForce := by
  decide

end EuLaw.ExternalRelations.SerbiaSAATests
