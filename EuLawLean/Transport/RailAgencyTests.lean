import EuLawLean.Transport.RailAgency

/-!
# Regulation (EU) 2016/796: concrete cases

Applicants, dates and amounts are realistic illustrations. Deadlines are Regulation 1182/71
period ends (day numbers), compared with `Date.toDays`. Holiday lists are illustrative.
-/

namespace EuLaw.Transport.RailAgencyTests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Transport.RailAgency

/-! ## Arts. 82 to 85: dates -/

-- Art. 85: publication on 26 May 2016, entry into force on 15 June 2016.
#guard entryIntoForceDate.toDays == (⟨2016, 6, 15⟩ : Date).toDays
-- Art. 83(4): tasks from 16 June 2019, later only for a Member State with a derogation.
#guard (agencyStart none).toDays == (⟨2019, 6, 16⟩ : Date).toDays
#guard (agencyStart (some ⟨2020, 6, 16⟩)).toDays == (⟨2020, 6, 16⟩ : Date).toDays
#guard (agencyStart (some ⟨2018, 1, 1⟩)).toDays == (⟨2019, 6, 16⟩ : Date).toDays
-- Art. 83(2): an Administrative Board member appointed in March 2015 stays; one appointed on
-- 15 June 2016 does not fall under the derogation.
#guard administrativeBoardMemberContinues ⟨2015, 3, 1⟩
#guard !administrativeBoardMemberContinues ⟨2016, 6, 15⟩
-- Art. 83(3): a contract from 2012 running to 2018 is honoured; one signed in July 2016 is not
-- covered by the derogation.
#guard contractHonoured ⟨2012, 9, 1⟩ ⟨2018, 8, 31⟩
#guard !contractHonoured ⟨2016, 7, 1⟩ ⟨2020, 6, 30⟩
-- Art. 82: evaluations by 16 June 2020, 2025, 2030; results assessed at the second and fourth.
#guard (evaluationDue 0).toDays == (⟨2020, 6, 16⟩ : Date).toDays
#guard (evaluationDue 2).toDays == (⟨2030, 6, 16⟩ : Date).toDays
#guard !assessesResults 0 && assessesResults 1 && !assessesResults 2 && assessesResults 3

/-! ## Arts. 4, 12, 14 and 20 to 22: tasks -/

-- Art. 4(e): decisions only under Arts. 14, 20, 21 and 22; opinions under Art. 10.
#guard ActKind.bases .decision == [14, 20, 21, 22]
#guard (ActKind.bases .opinion).contains 10
-- Art. 14: a single safety certificate may be restricted; Art. 20: a vehicle authorisation may
-- not, but may be suspended; Art. 22: an ERTMS trackside approval is only issued.
#guard Task.singleSafetyCertificate.hasPower .restrict
#guard !Task.vehicleAuthorisation.hasPower .restrict
#guard Task.vehicleAuthorisation.hasPower .suspend
#guard !Task.trackSideApproval.hasPower .revoke
-- Art. 12(1)(a): a domestic operator in Austria may choose its national safety authority; a
-- Rotterdam to Genoa freight operator (four Member States) goes to the Agency.
#guard competentAuthority .singleSafetyCertificate 1 .nationalSafetyAuthority == .nationalSafetyAuthority
#guard competentAuthority .singleSafetyCertificate 4 .nationalSafetyAuthority == .agency
#guard competentAuthority .trackSideApproval 1 .nationalSafetyAuthority == .agency
-- Art. 12(4)(b): coordination from Monday 3 June 2024 ends on 3 July 2024; with no solution the
-- matter is referred on 4 July, not if a solution was found on 28 June.
#guard referredForArbitration [] ⟨2024, 6, 3⟩ none ⟨2024, 7, 4⟩
#guard !referredForArbitration [] ⟨2024, 6, 3⟩ none ⟨2024, 7, 3⟩
#guard !referredForArbitration [] ⟨2024, 6, 3⟩ (some ⟨2024, 6, 28⟩) ⟨2024, 7, 4⟩

/-! ## Arts. 6, 7, 10 and 42: consultations and opinions -/

-- Art. 10(3): a request received on 31 January 2025 must be answered by Monday 31 March 2025.
#guard opinionDeadline [] ⟨2025, 1, 31⟩ none == (⟨2025, 3, 31⟩ : Date).toDays
-- Art. 10(3): an opinion issued on 31 January 2025 is published by 28 February 2025.
#guard opinionPublicationDeadline [] ⟨2025, 1, 31⟩ == (⟨2025, 2, 28⟩ : Date).toDays
-- Art. 10(3): a period of 6 weeks agreed with the requesting regulatory body.
#guard opinionDeadline [] ⟨2025, 1, 31⟩ (some (.weeks 6)) == (⟨2025, 3, 14⟩ : Date).toDays
-- Art. 42: 45 days for a project opinion is within 2 months; 70 days is not.
#guard projectPeriodValid ⟨2024, 1, 10⟩ (.days 45)
#guard !projectPeriodValid ⟨2024, 1, 10⟩ (.days 70)
-- Arts. 6 and 7: consulted on 1 March 2024, the 3 months end on Saturday 1 June, so a reaction
-- on Monday 3 June 2024 is in time and one on 4 June is late.
#guard reactionTimely [] ⟨2024, 3, 1⟩ ⟨2024, 6, 3⟩
#guard !reactionTimely [] ⟨2024, 3, 1⟩ ⟨2024, 6, 4⟩

/-! ## Arts. 25 and 26: national rules -/

/-- Art. 25(1): an extension of 3 months for a long draft rule, with the Member State's
    consent. -/
def longRule : Extension := ⟨3, true, true, false⟩
/-- Art. 25(1): 4 extra months without exceptional circumstances. -/
def tooLong : Extension := ⟨4, true, true, false⟩
/-- Art. 25(1): 6 extra months agreed in exceptional circumstances. -/
def exceptional : Extension := ⟨6, true, true, true⟩

-- Art. 25(1): received on 5 February 2024, the examination ends on Friday 5 April 2024, or on
-- Friday 5 July 2024 with 3 more months.
#guard examinationEnd [] ⟨2024, 2, 5⟩ .none == (⟨2024, 4, 5⟩ : Date).toDays
#guard examinationEnd [] ⟨2024, 2, 5⟩ longRule == (⟨2024, 7, 5⟩ : Date).toDays
#guard !tooLong.valid && examinationEnd [] ⟨2024, 2, 5⟩ tooLong == (⟨2024, 4, 5⟩ : Date).toDays
#guard exceptional.valid && exceptional.months == 8
-- Art. 25(1): no extension without the Member State's consent.
#guard !(Extension.valid ⟨2, true, false, false⟩)
-- Art. 25(2): no assessment by 5 April, the Member State may proceed on 8 April 2024.
#guard draftRuleMayProceed [] ⟨2024, 2, 5⟩ .none none ⟨2024, 4, 8⟩
#guard !draftRuleMayProceed [] ⟨2024, 2, 5⟩ .none (some ⟨2024, 4, 2⟩) ⟨2024, 4, 8⟩
-- Art. 26(2): the same silence keeps an existing rule valid.
#guard existingRuleRemainsValid [] ⟨2024, 2, 5⟩ .none (some ⟨2024, 4, 9⟩) ⟨2024, 4, 10⟩
-- Arts. 25(3) and (4): opinion within 1 month, Member State position within 2 months.
#guard negativeOpinionDeadline [] ⟨2024, 5, 6⟩ == (⟨2024, 6, 6⟩ : Date).toDays
#guard memberStatePositionDeadline [] ⟨2024, 6, 6⟩ == (⟨2024, 8, 6⟩ : Date).toDays
-- Art. 25(4): the Commission may act if no position was given and the rule was adopted.
#guard commissionMayActDraft none true
#guard !commissionMayActDraft none false
#guard !commissionMayActDraft (some true) true
-- Art. 26(4): insufficient reasons suffice for an existing rule.
#guard commissionMayActExisting (some false)
-- Art. 26(5): urgent preventive measure, opinion received on 2 September 2024; the 2 months end
-- on Saturday 2 November, moved to Monday 4 November; the rule is unchanged on 5 November.
#guard !urgentCommissionMayAct [] ⟨2024, 9, 2⟩ none ⟨2024, 11, 4⟩
#guard urgentCommissionMayAct [] ⟨2024, 9, 2⟩ none ⟨2024, 11, 5⟩

/-! ## Arts. 33 and 34: monitoring -/

-- Arts. 33(7) and 34(6): inspections of at most 2 days.
#guard inspectionLengthOk 2 && !inspectionLengthOk 3
-- Art. 33(5): recommendation received on 1 February 2024, no answer by 1 May 2024.
#guard agencyInformsCommission [] ⟨2024, 2, 1⟩ false false none ⟨2024, 5, 2⟩
#guard !agencyInformsCommission [] ⟨2024, 2, 1⟩ false false (some ⟨2024, 4, 15⟩) ⟨2024, 5, 2⟩
#guard agencyInformsCommission [] ⟨2024, 2, 1⟩ true false (some ⟨2024, 2, 20⟩) ⟨2024, 2, 21⟩
-- Art. 33(6): answer to the Commission within 3 months; Commission action within 6 months.
#guard memberStateAnswerDeadline [] ⟨2024, 6, 3⟩ == (⟨2024, 9, 3⟩ : Date).toDays
#guard commissionActionWindowEnd [] ⟨2024, 9, 3⟩ == (⟨2025, 3, 3⟩ : Date).toDays

/-! ## Arts. 47 to 53: Management Board and Executive Board -/

-- Art. 47(1): 27 Member States, 29 voting members and 35 members in all.
#guard votingMembers 27 == 29 && boardMembers 27 == 35
-- Art. 50: 15 of 29 is an absolute majority, 14 is not.
#guard (Ballot.mk 27 13 2).absoluteMajority && !(Ballot.mk 27 12 2).absoluteMajority
-- Art. 51(1)(c) and Art. 64(9): the budget needs 20 of 29 votes.
#guard Decision.budget.passes ⟨27, 18, 2⟩
#guard !Decision.budget.passes ⟨27, 17, 2⟩
#guard Decision.ordinary.passes ⟨27, 17, 2⟩
-- Art. 48(1): the chairperson is elected by 20 votes, possible without the Commission.
#guard Decision.electChair.passes ⟨27, 20, 0⟩
-- Art. 52(2): second reading with both Commission representatives, or all Member States.
#guard Decision.programmingSecondReading.passes ⟨27, 18, 2⟩
#guard Decision.programmingSecondReading.passes ⟨27, 27, 0⟩
#guard !Decision.programmingSecondReading.passes ⟨27, 26, 1⟩
-- Art. 74(1): language rules, unanimity on request.
#guard Decision.ordinary.passes ⟨27, 14, 1⟩ && (Decision.languageRules false).passes ⟨27, 14, 1⟩
#guard (Decision.languageRules true).passes ⟨27, 27, 2⟩
#guard !(Decision.languageRules true).passes ⟨27, 27, 1⟩
-- Art. 48(2): a chairperson elected on 1 March 2022 serves until 1 March 2026, or until
-- membership ends on 30 September 2024.
#guard (chairTermEnd ⟨2022, 3, 1⟩ none).toDays == (⟨2026, 3, 1⟩ : Date).toDays
#guard (chairTermEnd ⟨2022, 3, 1⟩ (some ⟨2024, 9, 30⟩)).toDays == (⟨2024, 9, 30⟩ : Date).toDays
#guard chairTermsOk 2 && !chairTermsOk 3
-- Art. 49(2): 18 of 35 members, or 9 of 27 Member State representatives, can call a meeting.
#guard meetingRequired false false 18 35 0 27
#guard !meetingRequired false false 17 35 8 27
#guard meetingRequired false false 0 35 9 27
#guard meetingsPerYearOk 2 && !meetingsPerYearOk 1
-- Art. 52: programming document by 30 November; adopted Saturday 30 November 2024, the
-- Commission may disagree until Monday 16 December 2024.
#guard (programmingDeadline 2024).toDays == (⟨2024, 11, 30⟩ : Date).toDays
#guard commissionDisagreementTimely [] ⟨2024, 11, 30⟩ ⟨2024, 12, 16⟩
#guard !commissionDisagreementTimely [] ⟨2024, 11, 30⟩ ⟨2024, 12, 17⟩
-- Art. 53: six members; meetings on 15 January and 15 April 2024 are 3 months apart.
#guard executiveBoardSize == 6
#guard executiveBoardGapOk ⟨2024, 1, 15⟩ ⟨2024, 4, 15⟩
#guard !executiveBoardGapOk ⟨2024, 1, 15⟩ ⟨2024, 4, 16⟩
#guard executiveBoardTermYears none == 4 && executiveBoardTermYears (some 2) == 2

/-! ## Art. 68: Executive Director -/

-- Art. 68(3) and (4): appointed on 16 November 2020, extended by 5 years, until 16 November 2030.
#guard (Mandate.mk ⟨2020, 11, 16⟩ (some 5)).lawful
#guard (Mandate.mk ⟨2020, 11, 16⟩ (some 5)).years == 10
#guard (Mandate.mk ⟨2020, 11, 16⟩ (some 5)).endDate.toDays == (⟨2030, 11, 16⟩ : Date).toDays
#guard !(Mandate.mk ⟨2020, 11, 16⟩ (some 6)).lawful
-- Art. 68(2) and (6): three candidates at least; no new selection after an extension.
#guard candidateListOk 3 && !candidateListOk 2
#guard !mayEnterSelection true
-- Art. 68(7): removal requested by 12 of 35 members and voted by 20 of 29.
#guard removalValid false 12 35 ⟨27, 18, 2⟩
#guard !removalValid false 11 35 ⟨27, 18, 2⟩
#guard !removalValid true 0 35 ⟨27, 17, 2⟩

/-! ## Arts. 55 to 63: Boards of Appeal -/

-- Art. 55: three members, five with two additional members; permanent for at most 4 years.
#guard boardOfAppealSize false == 3 && boardOfAppealSize true == 5
#guard permanentBoardYearsOk 4 && !permanentBoardYearsOk 5
#guard appealMemberTermsOk true 2 && !appealMemberTermsOk true 3 && appealMemberTermsOk false 3
-- Art. 57: nationality is never a ground of objection; prior participation bars a member.
#guard !Ground.nationality.objectionBasis && Ground.tookPartInDecision.bars
#guard Ground.suspectedPartiality.objectionBasis && !Ground.suspectedPartiality.bars
#guard objectionTimely false true true && !objectionTimely false true false

/-- Art. 59: a manufacturer whose vehicle type authorisation was refused, appealing in writing
    with grounds on 14 March 2024. -/
def typeAppeal : Appeal :=
  ⟨.decision .vehicleTypeAuthorisation, ⟨true, false⟩, true, true, ⟨2024, 3, 14⟩⟩

-- Art. 59(2): notified on Monday 15 January 2024, the appeal is due by Friday 15 March 2024.
#guard appealDeadline [] ⟨2024, 1, 15⟩ == (⟨2024, 3, 15⟩ : Date).toDays
#guard typeAppeal.admissible [] ⟨2024, 1, 15⟩
-- Art. 59(2): notified on 16 January, the deadline 16 March 2024 is a Saturday: Monday 18 March.
#guard appealDeadline [] ⟨2024, 1, 16⟩ == (⟨2024, 3, 18⟩ : Date).toDays
-- Art. 59(2): with 1 May as a holiday, 2 months from 1 March 2024 end on 2 May.
#guard appealDeadline [⟨2024, 5, 1⟩] ⟨2024, 3, 1⟩ == (⟨2024, 5, 2⟩ : Date).toDays
-- Art. 59(2): not notified, the period runs from knowledge.
#guard (appealStart (.decision .singleSafetyCertificate) none ⟨2024, 2, 1⟩ ⟨2024, 1, 1⟩).toDays == (⟨2024, 2, 1⟩ : Date).toDays
-- Art. 59(2): failure to act, time limit expired on 31 December 2024, appeal by 28 February 2025.
#guard appealDeadline [] (appealStart (.failureToAct .vehicleAuthorisation) none ⟨2024, 1, 1⟩ ⟨2024, 12, 31⟩) == (⟨2025, 2, 28⟩ : Date).toDays
-- Art. 59(1): a competitor not directly and individually concerned has no standing.
#guard !({ typeAppeal with appellant := ⟨false, false⟩ } : Appeal).admissible [] ⟨2024, 1, 15⟩
-- Art. 59(2): filed on 19 March, after the deadline of 15 March.
#guard !({ typeAppeal with filed := ⟨2024, 3, 19⟩ } : Appeal).admissible [] ⟨2024, 1, 15⟩
-- Art. 58(2): no suspensory effect unless requested and granted.
#guard !suspensoryEffect false true && suspensoryEffect true true
-- Art. 60: received on 10 April 2024, not rectified by 10 May, referral on 13 May.
#guard rectificationDeadline [] ⟨2024, 4, 10⟩ == (⟨2024, 5, 10⟩ : Date).toDays
#guard mustRefer [] ⟨2024, 4, 10⟩ none ⟨2024, 5, 13⟩
#guard !mustRefer [] ⟨2024, 4, 10⟩ (some ⟨2024, 5, 2⟩) ⟨2024, 5, 13⟩
#guard mustRectify true true false && !mustRectify true true true
-- Art. 62(1): filed on 10 April 2024, decision by 10 July 2024.
#guard boardDecisionDeadline [] ⟨2024, 4, 10⟩ == (⟨2024, 7, 10⟩ : Date).toDays
#guard appealOutcome true == .remitted
-- Art. 61: a national safety authority's request opens arbitration on a certificate dispute.
#guard arbitrationOpens (.nsaRequest .dir798Art10_7) true false
#guard !arbitrationOpens (.nsaRequest .dir797Art21_7) false true
#guard arbitrationOpens .ertmsCompatibility false true
-- Art. 63(1): a vehicle authorisation decision goes to the Court only after the appeal.
#guard !courtActionNotPremature (.decision .vehicleAuthorisation) false
#guard courtActionNotPremature (.decision .vehicleAuthorisation) true
#guard courtActionNotPremature (.decision .trackSideApproval) false

/-! ## Arts. 64, 76 and 80: budget and fees -/

-- Art. 80(2): issuing and renewing are charged; appeals may be; amendments are not listed.
#guard Chargeable.renewCertificate.rule == .levied && Chargeable.appeal.rule == .mayBeLevied
#guard Chargeable.other.rule == .notListed
-- Art. 76(2): a EUR 10 000 fee with 30 % apportioned to the national safety authority.
#guard nsaShare 1000000 3000 == 300000 && agencyShare 1000000 3000 == 700000
-- Art. 80(3): fees of EUR 24 million for a full cost of EUR 25 million are not sufficient.
#guard !feeLevelSufficient 2400000000 2500000000
#guard feeRevisionRequired true true && !feeRevisionRequired true false
-- Art. 64(2)(e): an undisclosed voluntary contribution is not admissible.
#guard !(Revenue.voluntaryContribution false true true).admissible
-- Art. 65: accounts calendar for financial year 2024.
#guard (accountsCalendar 2024).map Date.toDays == [⟨2025, 3, 1⟩, ⟨2025, 3, 31⟩, ⟨2025, 7, 1⟩, ⟨2025, 9, 30⟩, ⟨2026, 5, 15⟩].map Date.toDays

end EuLaw.Transport.RailAgencyTests
