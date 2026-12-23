import EuLawLean.ExternalRelations.NorwaySafeguards2015

/-!
# Regulation (EU) 2015/938: tests

Worked cases for `NorwaySafeguards2015.lean`.
-/

namespace EuLaw.ExternalRelations.NorwaySafeguards2015Tests

open EuLaw.Time EuLaw.ExternalRelations.NorwaySafeguards2015

/-! ## Art. 1: Joint Committee reference -/

#guard referenceArticles.length == 4
#guard "22" ∈ referenceArticles
#guard "24" ∈ referenceArticles
#guard "24a" ∈ referenceArticles
#guard "26" ∈ referenceArticles
#guard "23" ∉ referenceArticles
#guard "25" ∉ referenceArticles
#guard "27" ∉ referenceArticles
#guard informsMemberStatesOnReferral
#guard art1Procedure == .examination

/-! ## Art. 2: the Art. 23 practice routes -/

#guard art2Triggers.length == 2
#guard Art2Direction.unionMeasures.tool != Art2Direction.measuresAgainstUnion.tool
#guard Art2Direction.unionMeasures.procedure == some .examination
#guard Art2Direction.measuresAgainstUnion.procedure == none
#guard art2AgreementArticle != "22"

/-! ## Art. 3 and Art. 6: trade defence and committee procedures -/

#guard tradeDefenceRegulations.length == 2
#guard tradeDefenceRegulations.contains "597/2009"
#guard tradeDefenceRegulations.contains "1225/2009"
#guard assistingCommittee == "Committee on Safeguards"
#guard establishingRegulation == "2015/478"
#guard establishingArticle == "3(1)"
#guard comitologyRegulation == "182/2011"
#guard examinationProcedureArticle == 5
#guard urgencyProcedureArticle == 8
#guard examinationProcedureArticle != urgencyProcedureArticle
#guard art6Procedure 2 == some .examination
#guard art6Procedure 3 == some .urgency
#guard art6Procedure 1 == none
#guard Procedure.examination.referencedComitologyArticles == [5]
#guard Procedure.urgency.referencedComitologyArticles == [8, 5]

/-! ## Art. 4: precautionary measures and the 5 working day deadline -/

#guard precautionaryArticles == ["24", "24a", "26"]
#guard "24a" ∈ precautionaryArticles
#guard "22" ∉ precautionaryArticles
#guard art4Procedure false == .examination
#guard art4Procedure true == .urgency
#guard art4Procedure false != art4Procedure true

-- Request received on Monday 22 June 2015: five working days run to Monday 29 June 2015.
#guard art4DecisionDeadline [] ⟨2015, 6, 22⟩ == (⟨2015, 6, 29⟩ : Date).toDays
-- Request received on Friday 19 June 2015: five working days run to Friday 26 June 2015.
#guard art4DecisionDeadline [] ⟨2015, 6, 19⟩ == (⟨2015, 6, 26⟩ : Date).toDays
-- A holiday on Wednesday 24 June 2015 moves the deadline to Tuesday 30 June 2015.
#guard art4DecisionDeadline [⟨2015, 6, 24⟩] ⟨2015, 6, 22⟩ == (⟨2015, 6, 30⟩ : Date).toDays
-- The deadline is never before five calendar days after receipt.
#guard art4DecisionDeadline [] ⟨2015, 6, 22⟩ >= (⟨2015, 6, 22⟩ : Date).toDays + 5

example : art4Procedure false = .examination := by decide
example :
    art4DecisionDeadline [] ⟨2015, 6, 22⟩ = (⟨2015, 6, 29⟩ : Date).toDays := by decide

/-! ## Art. 5 and Art. 7: notification and report -/

#guard notifyingAuthority == "the Commission"
#guard carriesNotificationDuty "the Commission"
#guard !carriesNotificationDuty "a Member State"
#guard annualReportRecipients.length == 2
#guard annualReportRecipients.contains "European Parliament"
#guard annualReportRecipients.contains "Council"
#guard annualReportRegulation == "1225/2009"
#guard annualReportProvision == "22a"

/-! ## Art. 8: repeal and correlation -/

#guard repealedRegulation == "1692/73"
#guard correlationAnnex == "Annex II"
#guard annexIAmendments == ["641/90", "37/2014"]
#guard correlationTable.length == 8
#guard correlateOld "1" == some "1"
#guard correlateOld "4" == some "4"
#guard correlateOld "5" == none
#guard correlateOld "6" == some "5"
#guard correlateOld "7" == some "6"
#guard correlateOld "8" == some "7"
#guard hasNewProvision "8"
#guard hasNewProvision "9"
#guard !newProvisionHasOldPredecessor "8"
#guard !newProvisionHasOldPredecessor "9"
#guard newProvisionHasOldPredecessor "7"

example : correlateOld "6" = some "5" := by decide
example : correlateOld "8" = some "7" := by decide
example : newProvisionHasOldPredecessor "8" = false := by decide

/-! ## Art. 9: publication and entry into force -/

#guard publicationDate == (⟨2015, 6, 25⟩ : Date)
#guard adoptionDate == (⟨2015, 6, 9⟩ : Date)
#guard entryIntoForceDate == (⟨2015, 7, 15⟩ : Date)
#guard entryIntoForceDate.toDays == publicationDate.toDays + 20
#guard ojReference.wellFormed
#guard ojReference.cite == "OJ L 160, 25.6.2015, p. 57"
#guard directlyApplicableInAllMemberStates

example : entryIntoForceDate = ⟨2015, 7, 15⟩ := by decide
example : publicationDate < entryIntoForceDate := by decide
example : ojReference.cite = "OJ L 160, 25.6.2015, p. 57" := by decide

end EuLaw.ExternalRelations.NorwaySafeguards2015Tests
