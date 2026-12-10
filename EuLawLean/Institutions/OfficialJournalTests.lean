import EuLawLean.Institutions.OfficialJournal

/-!
# Electronic publication of the Official Journal: tests

Entry into force of real acts from their Official Journal references (dates checked against
CELLAR on 10 December 2026), citation formats before and after act-by-act publication
(1 October 2023), the authentic edition in hypothetical disruption scenarios (no disruption
under Art. 3 is recorded on EUR-Lex for the cases below: they are illustrations), Art. 2(1)
across its three wordings, and Art. 2(4) removals.
-/

namespace EuLaw.Institutions.OfficialJournal.Tests

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Entry into force from Official Journal references -/

/-- Regulation 216/2013 itself, issue-based. -/
def reg216Ref : OJRef := .issue .L .main 69 ⟨2013, 3, 13⟩ 1
/-- Regulation 2018/2056, issue-based. -/
def reg2018Ref : OJRef := .issue .L .main 329 ⟨2018, 12, 27⟩ 1
/-- Regulation 2024/741, act by act. -/
def reg2024Ref : OJRef := .act .L 2024 741 ⟨2024, 2, 23⟩
/-- GDPR, Regulation 2016/679 (OJ L 119, 4.5.2016, p. 1), Art. 99(1): twentieth day. -/
def gdprRef : OJRef := .issue .L .main 119 ⟨2016, 5, 4⟩ 1
/-- AI Act, Regulation 2024/1689 (OJ L, 2024/1689, 12.7.2024), Art. 113: twentieth day. -/
def aiActRef : OJRef := .act .L 2024 1689 ⟨2024, 7, 12⟩
/-- Withdrawal of Commission proposals, OJ C, C/2025/5423, 6.10.2025. -/
def withdrawalRef : OJRef := .act .C 2025 5423 ⟨2025, 10, 6⟩

#guard reg216Ref.entryIntoForce (some (.firstDayOfMonthAfterAdoption adoption 4)) == inForce
#guard reg2018Ref.entryIntoForce none == amend2018InForce
#guard reg2024Ref.entryIntoForce none == amend2024InForce
#guard gdprRef.entryIntoForce none == ⟨2016, 5, 24⟩
#guard aiActRef.entryIntoForce none == ⟨2024, 8, 1⟩
-- Day following publication and date of publication clauses.
#guard reg2024Ref.entryIntoForce (some .dayFollowing) == ⟨2024, 2, 24⟩
#guard reg2024Ref.entryIntoForce (some .dayOfPublication) == ⟨2024, 2, 23⟩
#guard reg2024Ref.entryIntoForce (some (.nthDayFollowing 3)) == ⟨2024, 2, 26⟩
-- Across a year end and in a non-leap February.
#guard entryIntoForce ⟨2025, 12, 20⟩ none == ⟨2026, 1, 9⟩
#guard entryIntoForce ⟨2025, 2, 23⟩ none == ⟨2025, 3, 15⟩
-- First day of the fourth month following adoption, adopted late in the year.
#guard firstDayOfNthMonthFollowing ⟨2025, 11, 30⟩ 4 == ⟨2026, 3, 1⟩
#guard firstDayOfNthMonthFollowing ⟨2024, 1, 31⟩ 1 == ⟨2024, 2, 1⟩

/-- Racke: an issue dated 23 February 2024 but actually available only on 1 March 2024 would
    have moved the entry into force from 14 to 21 March 2024. -/
theorem racke_delay :
    reg2024Ref.entryIntoForce none (some ⟨2024, 3, 1⟩) = ⟨2024, 3, 21⟩ ∧
    reg2024Ref.entryIntoForce none (some ⟨2024, 2, 20⟩) = amend2024InForce := by decide

/-! ## Citations and formats -/

#guard reg216Ref.cite == "OJ L 69, 13.3.2013, p. 1"
#guard reg2024Ref.cite == "OJ L, 2024/741, 23.2.2024"
#guard withdrawalRef.cite == "OJ C, C/2025/5423, 6.10.2025"
#guard (OJRef.issue .C .A 123 ⟨2020, 4, 15⟩ 1).cite == "OJ C 123 A, 15.4.2020, p. 1"
#guard eli .reg 2024 741 == "http://data.europa.eu/eli/reg/2024/741/oj"

#guard reg216Ref.wellFormed && reg2018Ref.wellFormed && reg2024Ref.wellFormed &&
  aiActRef.wellFormed && withdrawalRef.wellFormed
-- An issue-based reference after the switch, or an act-by-act one before it, is ill-formed.
#guard !(OJRef.issue .L .main 1 ⟨2023, 10, 2⟩ 1).wellFormed
#guard !(OJRef.act .L 2023 2000 ⟨2023, 9, 30⟩).wellFormed
#guard (OJRef.act .L 2023 2000 actByActStart).wellFormed

-- Before the switch an issue may hold several acts; after it, exactly one.
#guard ojIssueWellFormed ⟨⟨2013, 3, 13⟩, ["32013R0216", "32013R0217", "32013D0118"]⟩
#guard ojIssueWellFormed ⟨⟨2024, 2, 23⟩, ["32024R0741"]⟩
#guard !ojIssueWellFormed ⟨⟨2024, 2, 23⟩, ["32024R0741", "32024R0742"]⟩
#guard !ojIssueWellFormed ⟨⟨2012, 1, 2⟩, []⟩

/-! ## Authentic edition -/

/-- A hypothetical edition of 1 June 2013: printed authentic forever (before the Regulation). -/
def old2013 : Issue := ⟨⟨2013, 6, 1⟩, false, none⟩
/-- A hypothetical edition of 10 May 2020 printed because of a disruption, put online on
    12 May 2020. -/
def disrupted2020 : Issue := ⟨⟨2020, 5, 10⟩, true, some ⟨2020, 5, 12⟩⟩
/-- A hypothetical disrupted edition of 2 June 2025, put online on 4 June 2025. -/
def disrupted2025 : Issue := ⟨⟨2025, 6, 2⟩, true, some ⟨2025, 6, 4⟩⟩

#guard authentic old2013 ⟨2026, 12, 10⟩ == .printed
#guard electronicCopyStatus old2013 ⟨2026, 12, 10⟩ == .informationOnly
#guard authentic ⟨⟨2013, 7, 1⟩, false, none⟩ ⟨2013, 7, 1⟩ == .electronic

-- Original Art. 3(2): printed authentic, online copy for information only, until new Art. 3(3).
#guard authentic disrupted2020 ⟨2020, 5, 11⟩ == .printed
#guard electronicCopyStatus disrupted2020 ⟨2020, 5, 11⟩ == .notYetAvailable
#guard authentic disrupted2020 ⟨2022, 1, 1⟩ == .printed
#guard electronicCopyStatus disrupted2020 ⟨2022, 1, 1⟩ == .informationOnly
#guard authentic disrupted2020 ⟨2024, 3, 13⟩ == .printed
#guard authentic disrupted2020 ⟨2024, 3, 14⟩ == .electronic
#guard electronicCopyStatus disrupted2020 ⟨2024, 3, 14⟩ == .authentic

-- New Art. 3(2): the electronic edition takes over as soon as it is made available.
#guard authentic disrupted2025 ⟨2025, 6, 3⟩ == .printed
#guard authentic disrupted2025 ⟨2025, 6, 4⟩ == .electronic
-- Not yet restored: printed remains authentic.
#guard authentic ⟨⟨2025, 6, 2⟩, true, none⟩ ⟨2026, 12, 10⟩ == .printed

/-! ## Art. 2(1) across its wordings -/

def ades : Authentication := { means := .advancedSignatureQC }
def qSeal : Authentication := { means := .qualifiedSeal }
def ledger : Authentication := { means := .otherTechnical }
def undocumentedSeal : Authentication := { means := .qualifiedSeal, systemDocumented := false }

#guard art2Version ⟨2015, 1, 1⟩ == .original
#guard art2Version ⟨2019, 1, 16⟩ == .eidas
#guard art2Version ⟨2024, 3, 13⟩ == .eidas
#guard art2Version ⟨2024, 3, 14⟩ == .technologyNeutral

#guard art2Compliant ⟨2015, 1, 1⟩ { auth := ades }
#guard !art2Compliant ⟨2015, 1, 1⟩ { auth := qSeal }
#guard art2Compliant ⟨2020, 1, 1⟩ { auth := qSeal }
#guard !art2Compliant ⟨2020, 1, 1⟩ { auth := ades }
#guard !art2Compliant ⟨2020, 1, 1⟩ { auth := ledger }
#guard art2Compliant ⟨2025, 1, 1⟩ { auth := ledger }
#guard !art2Compliant ⟨2025, 1, 1⟩ { auth := undocumentedSeal }
#guard !art2Compliant ⟨2025, 1, 1⟩ { auth := qSeal, freeOfCharge := false }
#guard !art2Compliant ⟨2025, 1, 1⟩ { auth := qSeal, showsPublicationDate := false }

/-! ## Art. 2(4): removal of information -/

def judgment : History := .fresh ["operative part", "name of the applicant", "reasons"]

#guard (judgment.remove .personalData ["name of the applicant"]).current ==
  ["operative part", "reasons"]
#guard (judgment.remove .personalData ["name of the applicant"]).notice
#guard (judgment.remove .personalData ["name of the applicant"]).original == judgment.original
-- No ground: the edition is inalterable.
#guard judgment.remove .other ["reasons"] == judgment
#guard ((judgment.remove .courtDecision ["reasons"]).discloseOriginal false).isNone

/-! ## Skoma-Lux -/

#guard eurLexMedium ⟨2013, 6, 30⟩ == .onlineOnly
#guard eurLexMedium ⟨2013, 7, 1⟩ == .officialJournal
#guard !enforceableAgainstIndividuals .officialJournal [.en, .fr] .cs
#guard !enforceableAgainstIndividuals .unpublished officialLanguages .de
#guard enforceableAgainstIndividuals .officialJournal officialLanguages .ga

end EuLaw.Institutions.OfficialJournal.Tests
