import EuLawLean.ExternalRelations.SwitzerlandSafeguards2015

/-!
# Regulation (EU) 2015/1145: tests

Worked cases for `SwitzerlandSafeguards2015.lean`.
-/

namespace EuLaw.ExternalRelations.SwitzerlandSafeguards2015Tests

open EuLaw.Time EuLaw.ExternalRelations.SwitzerlandSafeguards2015

-- Art. 1: the four Agreement articles for a Joint Committee reference.
#guard referenceArticles.length == 4
#guard "22" ∈ referenceArticles
#guard "24" ∈ referenceArticles
#guard "24a" ∈ referenceArticles
#guard "26" ∈ referenceArticles
#guard "23" ∉ referenceArticles
#guard "25" ∉ referenceArticles
#guard "27" ∉ referenceArticles
#guard commissionInformsMemberStates

-- Art. 2: the two Art. 23 routes.
#guard art23InitiationSources.length == 2
#guard art23UnionRoute != art23DefensiveRoute

-- Art. 3: the two trade-defence Regulations.
#guard tradeDefenceRegulations.length == 2
#guard "597/2009" ∈ tradeDefenceRegulations
#guard "1225/2009" ∈ tradeDefenceRegulations

-- Art. 4: immediate action and its procedure branches.
#guard immediateSituationArticles.length == 3
#guard immediateActionAllowed "24" false
#guard immediateActionAllowed "24a" false
#guard immediateActionAllowed "26" false
#guard !immediateActionAllowed "22" false
#guard !immediateActionAllowed "23" false
#guard !immediateActionAllowed "25" false
#guard immediateActionAllowed "23" true
#guard procedure false == "Art. 6(2) with Art. 5 of Regulation 182/2011"
#guard procedure true == "Art. 6(3) with Art. 8 of Regulation 182/2011"
#guard procedure false != procedure true

-- Art. 4(2): 5 working days from Friday 19 December 2025 with 25 and 26 December as
-- holidays: 22 (1), 23 (2), 24 (3), 29 (4), 30 (5) December, a Tuesday.
#guard requestDecisionDeadline [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩] ⟨2025, 12, 19⟩ ==
  Date.toDays ⟨2025, 12, 30⟩
#guard requestDecisionDeadline [] ⟨2026, 3, 2⟩ == Date.toDays ⟨2026, 3, 9⟩

-- Art. 5: the Commission notifies under Agreement Art. 27(2).
#guard notifyingAuthority == "the Commission"
#guard notificationArticle == "27(2)"

-- Art. 6: the Committee on Safeguards and the two referenced comitology articles.
#guard committeeName == "Committee on Safeguards"
#guard committeeEstablishingRegulation == "2015/478"
#guard committeeEstablishingArticle == 3
#guard committeeEstablishingParagraph == 1
#guard comitologyRegulation == "182/2011"
#guard examinationArticle == 5
#guard urgencyArticle == 8
#guard examinationArticle != urgencyArticle
#guard !safeguardSubject.sensitive
#guard safeguardSubject != EuLaw.Institutions.Comitology.Subject.multilateralSafeguard

-- Art. 7: the annual report recipients.
#guard annualReportRecipients.length == 2
#guard decide ("European Parliament" ∈ annualReportRecipients)
#guard decide ("Council" ∈ annualReportRecipients)

-- Art. 8: repeal of 2841/72, Annex I amendments and the Annex II correlation table.
#guard repealedRegulation == "2841/72"
#guard annexIAmendments.length == 2
#guard correlationPairs.length == 9
#guard (some "6", "5") ∈ correlationPairs
#guard (some "8", "7") ∈ correlationPairs
#guard (none, "8") ∈ correlationPairs
#guard correlationPairs.filter (fun p => p.1 == some "5") == []
#guard correlationPairs.map (fun p => p.2) ==
  ["1", "2", "3", "4", "5", "6", "7", "8", "9"]

-- Art. 9: publication 17 July 2015, entry into force 6 August 2015.
#guard publication == (⟨2015, 7, 17⟩ : Date)
#guard entryOn publication == (⟨2015, 8, 6⟩ : Date)
#guard ojRef.cite == "OJ L 191, 17.7.2015, p. 1"
#guard ojRef.wellFormed
#guard EuLaw.Institutions.OfficialJournal.eli .reg 2015 1145 ==
  "http://data.europa.eu/eli/reg/2015/1145/oj"
#guard directlyApplicableInAllMemberStates

example : entryOn publication = ⟨2015, 8, 6⟩ := by decide
example : correlationPairs.length = 9 := by decide
example : requestDecisionDeadline [] ⟨2026, 3, 2⟩ = Date.toDays ⟨2026, 3, 9⟩ := by decide

end EuLaw.ExternalRelations.SwitzerlandSafeguards2015Tests
