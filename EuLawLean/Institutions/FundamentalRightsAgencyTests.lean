import EuLawLean.Institutions.FundamentalRightsAgency

/-!
# Tests for the Fundamental Rights Agency Regulation 168/2007

Realistic cases for `EuLaw.Institutions.FundamentalRightsAgency`: the task check (Arts. 3 to 5),
votes of the Management Board (Art. 12), elections (Art. 12(5)), the Scientific Committee
(Art. 14), the Director (Art. 15) and the dates of Arts. 4(4), 5a, 21, 30 and 34.
-/

namespace EuLaw.Institutions.FundamentalRightsAgency.Tests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.Institutions.FundamentalRightsAgency

/-- Art. 12(1) and (8): a Board ballot with `msYes` Member State members in favour and `msOff`
abstaining or absent, the Council of Europe person's vote, and the two Commission
representatives split into `comYes` in favour and the rest against. -/
def ballotOf (msYes msOff : Nat) (coe : Vote) (comYes : Nat) : BoardBallot :=
  List.replicate msYes (.memberState, .inFavour) ++ List.replicate msOff (.memberState, .abstain) ++
    [(.councilOfEurope, coe)] ++ List.replicate comYes (.commission, .inFavour) ++
    List.replicate (2 - comYes) (.commission, .against)

-- Art. 12(1): 27 + 1 + 2 = 30 members
#guard (ballotOf 18 9 .inFavour 2).length == 30

-- Art. 12(6)(a), (8): work programme adopted with 21 of 30 (CoE votes)
#guard adopted .wholeBoard .workProgrammes (ballotOf 18 9 .inFavour 2) .inFavour
-- Art. 12(8): 19 of 30 is short of two thirds
#guard !adopted .wholeBoard .workProgrammes (ballotOf 17 10 .abstain 2) .inFavour
-- Art. 12(8): the Commission voting against cannot block the work programme
#guard adopted .wholeBoard .workProgrammes (ballotOf 27 0 .inFavour 0) .against

-- Art. 12(6)(d), (8): budget, CoE vote ignored; 20 in favour suffices on both readings
#guard yesFor .budget (ballotOf 18 9 .inFavour 2) == 20
#guard adopted .wholeBoard .budget (ballotOf 18 9 .inFavour 2) .inFavour
#guard adopted .entitledOnly .budget (ballotOf 18 9 .inFavour 2) .inFavour
#guard !adopted .entitledOnly .budget (ballotOf 17 10 .inFavour 2) .inFavour

-- Art. 12(6)(h), (8): financial rules by majority; 15 in favour
#guard adopted .entitledOnly .financialRules (ballotOf 13 14 .abstain 2) .against
#guard !adopted .wholeBoard .financialRules (ballotOf 13 14 .abstain 2) .against
-- Art. 12(8): the Chairperson's casting vote on the whole-Board reading
#guard adopted .wholeBoard .financialRules (ballotOf 13 14 .abstain 2) .inFavour

-- Art. 25(2) and Art. 12(8): unanimity of the 29 members entitled to vote
#guard adopted .wholeBoard .languageArrangements (ballotOf 27 0 .abstain 2) .inFavour
#guard !adopted .wholeBoard .languageArrangements (ballotOf 26 1 .abstain 2) .inFavour

-- Art. 8(3): re-adoption after Commission disagreement needs two thirds
#guard required .cooperationArrangementsReexamined == .twoThirds
#guard adopted .wholeBoard .cooperationArrangementsReexamined (ballotOf 20 7 .abstain 0) .inFavour
#guard !adopted .wholeBoard .cooperationArrangementsReexamined (ballotOf 19 8 .abstain 0) .inFavour

-- Art. 12(7): delegation to the Executive Board
#guard delegable .estimate && delegable .communicationStrategy
#guard !delegable .director && !delegable .financialRules
-- Art. 13(3): urgent provisional decision on the budget
#guard executiveMayAct .budget true && !executiveMayAct .budget false

-- Art. 13(4), (5): Executive Board of five, CoE votes on programme items
#guard executiveVoters .workProgrammes true == 6 && executiveVoters .budget true == 5
#guard executiveAdopted 5 3 && !executiveAdopted 4 2

-- Voting bridge: yes votes are preserved in a Council-style ballot
#guard yesCount (toCouncilBallot .budget (ballotOf 18 9 .inFavour 2)) == 20
#guard members (toCouncilBallot .budget (ballotOf 18 9 .inFavour 2)) == 30

-- 2007 rule (votes cast) against 2022 rule (all members)
#guard majority2007 10 5 && !passes .absolute 30 10 false

-- Art. 12(3): reappointment for one non-consecutive term
#guard mayBeAppointed 0 false && mayBeAppointed 1 false
#guard !mayBeAppointed 1 true && !mayBeAppointed 2 false

-- Art. 12(4): replacement with 18 months left, extended to five years
#guard replacementTermMonths 18 true == 60 && replacementTermMonths 30 true == 30

-- Art. 12(5): elections with 27 Member States
#guard chairElected 27 20 && !chairElected 27 19
#guard ebMemberElected 27 15 && !ebMemberElected 27 14
#guard eligibleForOffice .memberState && !eligibleForOffice .commission

-- Art. 12(9): extraordinary meeting
#guard extraordinaryMeeting false true 0 30 && extraordinaryMeeting false false 10 30

-- Art. 12(7b): suspension of the Director's appointing authority powers
#guard appointingHolder none == .director && appointingHolder (some .boardMember) == .boardMember

-- Art. 12(10): observers
#guard mayObserve .eigeDirector false && !mayObserve .unionAgencyDirector false

-- Art. 14: Scientific Committee
#guard scientificAdopted 8 && !scientificAdopted 7
#guard scientificExtraordinary false 4 && !scientificExtraordinary false 3
#guard !scientificMayBeAppointed 1 false

-- Arts. 3 to 5: task check
/-- Art. 4(2): an opinion on the legality of an act. -/
def legalityOpinion : Activity := { sampleOpinion with assessesLegality := true }
/-- Art. 3(3): a Member State acting outside Union law. -/
def nationalPolicing : Activity := { sampleOpinion with subject := .memberStateOther }
/-- Art. 3(3): a CFSP matter. -/
def cfspMission : Activity := { sampleOpinion with cfsp := true }
/-- Art. 4(2): own-initiative opinion on a Commission proposal. -/
def ownInitiativeOnProposal : Activity :=
  { sampleOpinion with legislativeFile := some .commission, requestedBy := none, inProgramme := true }
/-- Art. 4(2): the Council asks about a Commission proposal (not the respective institution). -/
def councilAsksOnCommissionProposal : Activity :=
  { sampleOpinion with legislativeFile := some .commission, requestedBy := some .council }
/-- Art. 28(2): survey in a candidate country under an Association Council decision. -/
def candidateSurvey : Activity :=
  { sampleOpinion with
    task := .research
    subject := Subject.associatedCountry true
    legislativeFile := none
    requestedBy := none
    inProgramme := true }
/-- Art. 5: a requested thematic report outside the work programmes. -/
def unplannedThematicReport : Activity :=
  { sampleOpinion with task := .thematicReport, legislativeFile := none, requestedBy := some .council }

#guard permitted sampleOpinion
#guard !permitted legalityOpinion
#guard !permitted nationalPolicing
#guard !permitted cfspMission
#guard !permitted ownInitiativeOnProposal
#guard !permitted councilAsksOnCommissionProposal
#guard permitted candidateSurvey
#guard !permitted { candidateSurvey with subject := Subject.associatedCountry false }
#guard !permitted unplannedThematicReport
#guard permitted { unplannedThematicReport with inProgramme := true }

-- Art. 4(3), (4): annual reports
#guard reportInTime 2026 ⟨2026, 6, 15⟩ && !reportInTime 2026 ⟨2026, 6, 16⟩
#guard !annualReportAdoptable false

-- Art. 5 (original) and Art. 5a: regimes and programming round
#guard regimeAt ⟨2022, 4, 26⟩ == .multiannualFramework
#guard regimeAt ⟨2022, 4, 27⟩ == .programmingDocument
#guard adopter (regimeAt ⟨2015, 1, 1⟩) == .council
/-- Art. 5a: a compliant programming round in 2027. -/
def round2027 : ProgrammingRound :=
  { year := 2027, endorsedByBoard := true, sentToInstitutions := ⟨2027, 1, 29⟩,
    sentToLiaisonAndCommittee := ⟨2027, 1, 31⟩, adoptedOn := ⟨2027, 12, 10⟩ }
#guard roundCompliant round2027
#guard !roundCompliant { round2027 with sentToInstitutions := ⟨2027, 2, 1⟩ }

-- Art. 15: Director appointed 16 June 2020 (hypothetical)
/-- Art. 15(3): a hypothetical appointment date. -/
def appointed : Date := ⟨2020, 6, 16⟩
#guard scheduledEnd appointed 0 == ⟨2025, 6, 16⟩
#guard scheduledEnd appointed 60 == ⟨2030, 6, 16⟩
#guard evaluationInWindow appointed ⟨2024, 9, 1⟩ && !evaluationInWindow appointed ⟨2024, 6, 15⟩
#guard extensionAllowed false true true 60 && !extensionAllowed false true true 61
#guard !extensionAllowed false false true 36
#guard inOffice appointed 0 none ⟨2027, 1, 1⟩
#guard !inOffice appointed 0 (some ⟨2026, 1, 1⟩) ⟨2027, 1, 1⟩
#guard !inOffice appointed 60 none ⟨2031, 1, 1⟩
#guard dismissalValid (some .misconduct) 0 30 true 20 && !dismissalValid (some .misconduct) 19 30 false 20
#guard appointmentValid ⟨true, true, true⟩ 30 20 && !appointmentValid ⟨true, false, true⟩ 30 25

-- Arts. 20 and 21: financial year 2025
#guard estimateDeadline 2026 == ⟨2026, 3, 31⟩
#guard provisionalAccountsDeadline 2025 == ⟨2026, 3, 1⟩
#guard finalAccountsDeadline 2025 == ⟨2026, 7, 1⟩
#guard dischargeBefore 2025 == ⟨2027, 4, 30⟩
#guard projectOpinionDeadline ⟨2026, 3, 2⟩ == ⟨2026, 4, 13⟩

-- Art. 30: evaluations
#guard evaluationDue 0 == ⟨2027, 4, 28⟩ && evaluationDue 1 == ⟨2032, 4, 28⟩
#guard !includesResultsAssessment 0 && includesResultsAssessment 1

-- Arts. 32 to 34 and Regulation 2022/555
#guard inForce == ⟨2007, 2, 23⟩ && inForce2022 == ⟨2022, 4, 27⟩
#guard seat == "Vienna"

end EuLaw.Institutions.FundamentalRightsAgency.Tests
