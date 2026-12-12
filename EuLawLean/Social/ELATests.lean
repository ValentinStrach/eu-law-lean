import EuLawLean.Social.ELA

/-!
# Tests: Regulation (EU) 2019/1149, European Labour Authority

Invented cases: a concerted inspection of a construction subcontracting chain in three Member
States, a joint inspection of a road haulier, mediation of a dispute on the applicable social
security legislation of posted workers, Management Board votes and the yearly budget calendar.
They describe no real case. Holidays are empty unless stated.
-/

namespace EuLaw.Social.ELATests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.ELA

/-! ## Scope, tasks and EURES (Arts. 1, 4 and 6) -/

#guard (Area.act .reg561_2006).inScope
#guard Area.undeclaredWork.inScope
#guard !(Area.furtherAct false).inScope
#guard (Area.furtherAct true).inScope
#guard coveredActs.length == 9
#guard tasks.length == 7 && objectives.length == 4
#guard Task.inspections.articles == [8, 9] && Task.inspections.point == 'c'
#guard Task.mediation.articles == [13] && Task.mediation.point == 'g'
#guard EuresFunction.coordinationOffice.manager == .authority
#guard EuresFunction.portalTechnicalOperation.manager == .commission
#guard Art7Activity.contactPoints.onRequest && !Art7Activity.bestPractices.onRequest
#guard HalfYearlyReport.mediation.perYear == 2
#guard isMemberState .SK && !isMemberState .NO && !isMemberState .CH

/-! ## Concerted and joint inspections (Arts. 8 and 9) -/

-- A concerted inspection of a construction subcontracting chain; the Netherlands declines.
def chain : Proposal :=
  { kind := .concerted, concerned := [.FR, .BE, .NL], host := .FR,
    agrees := fun m => m != .NL }

#guard chain.participants == [.FR, .BE]
#guard chain.territories == [.FR, .BE]
#guard chain.goesAhead
#guard chain.mustGiveReasons .NL && !chain.mustGiveReasons .FR
#guard !chain.territories.contains .NL

-- Only one Member State agrees: no concerted inspection.
def lonely : Proposal := { chain with agrees := fun m => m == .FR }

#guard !lonely.goesAhead

-- A joint inspection of a road haulier in Poland with Romanian inspectors.
def haulier : Proposal :=
  { kind := .joint, concerned := [.PL, .RO], host := .PL, agrees := fun _ => true }

#guard haulier.goesAhead
#guard haulier.territories == [.PL]
#guard staffMayAssist haulier .PL true && !staffMayAssist haulier .PL false
#guard !staffMayAssist haulier .RO true

-- The host refuses: the joint inspection cannot take place.
def haulierRefused : Proposal := { haulier with agrees := fun m => m != .PL }

#guard !haulierRefused.goesAhead
#guard haulierRefused.territories == []

-- Art. 9(6): end on 15 March 2026, report by Tuesday 15 September 2026.
#guard inspectionReportDeadline [] ⟨2026, 3, 15⟩ == Date.toDays ⟨2026, 9, 15⟩
#guard inspectionReportOnTime [] ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩
#guard !inspectionReportOnTime [] ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩
-- End on 13 June 2026: six months fall on Sunday 13 December, so Monday 14 December.
#guard inspectionReportDeadline [] ⟨2026, 6, 13⟩ == Date.toDays ⟨2026, 12, 14⟩

/-! ## Mediation (Art. 13) -/

-- Two Member States disagree on the legislation applicable to posted workers.
def postingDispute : Dispute :=
  { parties := [.SK, .AT], individualCase := true, coveredArea := true,
    courtProceedingsPending := false, solvedByDirectContact := false, socialSecurity := true }

def stage1 : Mediation :=
  { dispute := postingDispute, agreeFirst := fun _ => true, firstStageSolution := true,
    agreeSecond := fun _ => true, courtDuringMediation := false }

def stage2 : Mediation := { stage1 with firstStageSolution := false }

def stage2Refused : Mediation := { stage2 with agreeSecond := fun m => m != .AT }

def refused : Mediation := { stage1 with agreeFirst := fun m => m != .SK }

def courtStarts : Mediation := { stage1 with courtDuringMediation := true }

def courtPending : Mediation :=
  { stage1 with dispute := { postingDispute with courtProceedingsPending := true } }

def onlyOne : Mediation := { stage1 with dispute := { postingDispute with parties := [.SK] } }

def directContact : Mediation :=
  { stage1 with dispute := { postingDispute with solvedByDirectContact := true } }

#guard stage1.outcome == .firstStageOpinion
#guard stage2.outcome == .secondStageOpinion
#guard stage2Refused.outcome == .noSecondStage
#guard refused.outcome == .notLaunched
#guard courtStarts.outcome == .suspended
#guard courtPending.outcome == .notAdmissible
#guard onlyOne.outcome == .notAdmissible
#guard directContact.outcome == .notLaunched
#guard stage2.outcome.isOpinion && !stage2Refused.outcome.isOpinion

-- Art. 13(5): the Mediation Board.
#guard boardValid [.SK, .AT] [.FI, .PT, .IE]
#guard !boardValid [.SK, .AT] [.FI, .AT]
#guard !boardValid [.SK, .AT] []

-- Art. 13(11): social security referral.
#guard informAdministrativeCommission postingDispute
#guard referredToAdministrativeCommission postingDispute true false false
#guard referredToAdministrativeCommission postingDispute false true true
#guard !referredToAdministrativeCommission postingDispute false true false

-- Art. 13(12): opinion on 30 November 2026; three months end on Sunday 28 February 2027, so
-- Monday 1 March 2027.
#guard followUpDeadline [] ⟨2026, 11, 30⟩ == Date.toDays ⟨2027, 3, 1⟩

-- Art. 13(7): a period of one month set in the rules of procedure.
#guard nonParticipationDeadline [] ⟨2026, 9, 15⟩ (.months 1) == Date.toDays ⟨2026, 10, 15⟩

/-! ## Management Board (Arts. 17 to 21) -/

#guard boardMembers.length == 34 && votingMembers == 29
#guard (BoardMember.commission 0).votes && !BoardMember.parliamentExpert.votes
#guard !(BoardMember.socialPartner .employer 1).votes
#guard adopted .other 15 && !adopted .other 14
#guard adopted .singleProgrammingDocument 20 && !adopted .singleProgrammingDocument 19
#guard adopted .executiveDirector 29 && !adopted .executiveDirector 19
#guard chairElection 20 0 == .firstVote
#guard chairElection 19 15 == .secondVote
#guard chairElection 19 14 == .notElected
#guard chairTermEnd ⟨2026, 3, 1⟩ none == ⟨2029, 3, 1⟩
#guard chairTermEnd ⟨2026, 3, 1⟩ (some ⟨2027, 6, 30⟩) == ⟨2027, 6, 30⟩
#guard chairMayRenew 0 && !chairMayRenew 1
#guard extraMeeting false false 12 && !extraMeeting false false 11 && extraMeeting false true 0
#guard ordinaryMeetingsSufficient 2 && !ordinaryMeetingsSufficient 1
#guard memberTermYears == 4

/-! ## Executive Director (Art. 31) -/

#guard edTermEnd ⟨2026, 11, 16⟩ == ⟨2031, 11, 16⟩
#guard extensionValid 5 0 && !extensionValid 6 0 && !extensionValid 3 1 && !extensionValid 0 0
#guard edOverallEnd ⟨2026, 11, 16⟩ 5 == ⟨2036, 11, 16⟩
#guard !mayReapply true && mayReapply false

/-! ## Platform, Stakeholder Group and liaison officers (Arts. 12, 23 and 32) -/

def platform : Platform :=
  { seniorRepresentatives := memberStates, commissionRepresentatives := 1,
    unionRepresentatives := 2, employerRepresentatives := 2,
    sectoralUnionObservers := 7, sectoralEmployerObservers := 7 }

#guard platform.valid
#guard !({ platform with unionRepresentatives := 3, employerRepresentatives := 1 } : Platform).valid
#guard !({ platform with sectoralUnionObservers := 8, sectoralEmployerObservers := 8 } : Platform).valid
#guard !({ platform with seniorRepresentatives := .NO :: memberStates } : Platform).valid
#guard !({ platform with seniorRepresentatives := memberStates.tail } : Platform).valid
#guard stakeholderGroupSize == 12
#guard stakeholderMeetingsSufficient 2 && !stakeholderMeetingsSufficient 1
#guard liaisonOfficersValid memberStates && !liaisonOfficersValid (.SK :: memberStates)

/-! ## Calendar and dates (Arts. 24, 28, 36, 37, 40, 44 and 49) -/

#guard provisionalAccounts 2026 == ⟨2027, 3, 1⟩
#guard dischargeLastDay 2026 == ⟨2028, 5, 14⟩
#guard (provisionalAccounts 2027).toDays < (budgetReport 2027).toDays
#guard (ojLink 2027).toDays < (dischargeLastDay 2027).toDays
#guard spdForwarding 2026 == ⟨2027, 1, 31⟩ && draftEstimate 2027 == ⟨2027, 1, 31⟩
#guard entryIntoForce == ⟨2019, 7, 31⟩
#guard entryIntoForce.toDays < operationalBy.toDays
#guard evaluationDeadline 0 == ⟨2024, 8, 1⟩ && evaluationDeadline 1 == ⟨2029, 8, 1⟩
#guard repealDate operationalBy == ⟨2021, 8, 1⟩
#guard reg492DeletedArticles.length == 6
-- Art. 37(1): operational on Sunday 1 August 2021; accession by Tuesday 1 February 2022.
#guard olafAccessionDeadline [] ⟨2021, 8, 1⟩ == Date.toDays ⟨2022, 2, 1⟩
-- Art. 36(1): first meeting on 16 June 2021 (invented); rules by Thursday 16 December 2021.
#guard accessRulesDeadline [] ⟨2021, 6, 16⟩ == Date.toDays ⟨2021, 12, 16⟩
#guard hostMemberStatePerDecision2019_1199 == .SK

end EuLaw.Social.ELATests
