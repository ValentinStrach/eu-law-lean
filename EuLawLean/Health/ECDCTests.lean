import EuLawLean.Health.ECDC

/-!
# Tests: European Centre for Disease Prevention and Control, Regulation (EC) No 851/2004

Illustrative requests, Board votes, appointments, appeals and financial calendars; no holidays
unless stated.
-/

namespace EuLaw.Health.ECDC.Tests

open EuLaw.Time EuLaw.Health.ECDC

-- Arts. 20(2), 32, 33: key dates
#guard inForce == ⟨2004, 5, 20⟩
#guard accessArrangementsDue == ⟨2004, 11, 20⟩
#guard operationalBy == ⟨2005, 5, 20⟩
#guard decide (inForce < operationalBy)

-- Art. 3(1): an outbreak of unknown origin is taken up without a request; a chemical spill
-- (clearly not communicable) only at the request of the coordinating competent bodies
#guard Outbreak.unknownOrigin.mayAct false
#guard !Outbreak.clearlyNotCommunicable.mayAct false
#guard Outbreak.clearlyNotCommunicable.mayAct true

-- Art. 7: a Member State asks for an opinion on a measles vaccination strategy
def measlesRequest : OpinionRequest := ⟨.memberState, false, true, true, true, false, false, false⟩
#guard opinionResponse measlesRequest == .mustIssue
-- Art. 7(2), (4): the same request without background information may be refused with reasons
def thinRequest : OpinionRequest := ⟨.memberState, false, true, true, false, false, false, false⟩
#guard opinionResponse thinRequest == .mayRefuseOrAmend
#guard refusalLawful thinRequest true
#guard !refusalLawful thinRequest false
-- Art. 7(5): the issue was settled last year and nothing new has emerged
def repeatRequest : OpinionRequest := ⟨.hsc, false, true, true, true, false, true, false⟩
#guard opinionResponse repeatRequest == .noReexamination
-- Art. 7(5): new variant data justify re-examination
def newDataRequest : OpinionRequest := ⟨.hsc, false, true, true, true, false, true, true⟩
#guard opinionResponse newDataRequest == .mustIssue
-- Art. 7(1): the Council is not listed, unless Union law requires consultation
def councilRequest : OpinionRequest := ⟨.council, false, true, true, true, false, false, false⟩
#guard opinionResponse councilRequest == .notEntitled
def councilLegal : OpinionRequest := ⟨.council, true, true, true, true, false, false, false⟩
#guard opinionResponse councilLegal == .mustIssue
-- Art. 7(1)(d): own initiative
def ownRequest : OpinionRequest := ⟨.ownInitiative, false, false, false, false, false, false, false⟩
#guard opinionResponse ownRequest == .atDiscretion
-- Art. 7(3): agreed time frame ending 30 June 2026
#guard opinionOnTime ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩
#guard !opinionOnTime ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩

-- Art. 9: the WHO asks for help with an investigation team, deadline agreed
def whoRequest : AssistanceRequest := ⟨.internationalOrganisation, some ⟨2026, 9, 1⟩, true, true⟩
#guard whoRequest.handling == .provide
#guard ({ whoRequest with financialCapacity := false } : AssistanceRequest).handling == .assessAndExplore
#guard ({ whoRequest with deadline := none } : AssistanceRequest).handling == .deadlineMissing
#guard ({ whoRequest with deadlineAgreed := false } : AssistanceRequest).handling == .deadlineMissing
#guard ({ whoRequest with requester := .otherThirdCountry } : AssistanceRequest).handling == .notEntitled
#guard informedOfAssistance.length == 3

-- Arts. 8a, 8b, 11(4): mandate and requesters
#guard ecdcThreat .communicable
#guard !ecdcThreat .chemical
#guard mustShareData .chemical true
#guard !mustShareData .communicable true
#guard Requester.council.mayRequestResponseSupport
#guard !Requester.europeanParliament.mayRequestResponseSupport
#guard forecastDue true .ema
#guard !forecastDue false .ema
#guard !forecastDue true .council
#guard Requester.hsc.mayRequestGuidelines
#guard !Requester.memberState.mayRequestGuidelines

-- Art. 4: a Member State reporting late without telling the Centre
def lateState : MemberStateConduct := ⟨true, true, true, true, true, true, false⟩
#guard !lateState.compliant
#guard ({ lateState with delayReported := true } : MemberStateConduct).compliant
-- Art. 5(4): designations made but not notified
#guard !(Designations.valid ⟨true, true, true, false⟩)
#guard Designations.valid ⟨true, true, false, true⟩

-- Art. 11a: enhanced emergency capacity and missions
#guard mobilised .permanent false false
#guard !mobilised .enhancedEmergency true false
#guard mobilised .enhancedEmergency true true
#guard !missionToMemberState true false
#guard capacityBuilding true true true
#guard !capacityBuilding true true false
#guard taskForceComposition.length == 5

-- Arts. 14 and 15: a Board of 32
#guard boardMembers 27 == 32
#guard mayConvene 32 11
#guard !mayConvene 32 10
#guard boardMeetingsSufficient 2
#guard !boardMeetingsSufficient 1
#guard boardAdopts .other 32 17
#guard !boardAdopts .other 32 16
#guard boardAdopts .budget 32 22
#guard !boardAdopts .budget 32 21
#guard boardAdopts .removeDirector 32 22
#guard !boardAdopts .languageRules 32 31
#guard boardAdopts .languageRules 32 32
-- Art. 15(3): 20 members and 2 alternates in favour, 10 absent without alternates
def presentYes : Seat := ⟨true, false, true⟩
def alternateYes : Seat := ⟨false, true, true⟩
def absentSeat : Seat := ⟨false, false, true⟩
def seats : List Seat := List.replicate 20 presentYes ++ List.replicate 2 alternateYes ++ List.replicate 10 absentSeat
#guard countInFavour seats == 22
#guard boardDecision .annualWorkProgramme seats
-- Art. 15(1): the same vote without the alternates fails two thirds of all members
def seatsNoAlt : List Seat := List.replicate 20 presentYes ++ List.replicate 12 absentSeat
#guard !boardDecision .annualWorkProgramme seatsNoAlt
#guard boardDecision .other seatsNoAlt
-- Art. 14(5)(d), (g)
#guard workProgrammeOnTime 2027 ⟨2027, 1, 30⟩
#guard !workProgrammeOnTime 2027 ⟨2027, 1, 31⟩
#guard workProgrammeOnTime 2027 ⟨2026, 12, 15⟩
#guard generalReportOnTime 2027 ⟨2027, 3, 20⟩
#guard !generalReportOnTime 2027 ⟨2027, 4, 2⟩

-- Art. 17: appointment of a director from a list of three, 24 votes of 32
def appointment : DirectorAppointment := ⟨3, true, true, true, true, 32, 24⟩
#guard appointment.lawful
#guard !({ appointment with candidates := 2 } : DirectorAppointment).lawful
#guard !({ appointment with parliamentStatement := false } : DirectorAppointment).lawful
#guard !({ appointment with votesInFavour := 21 } : DirectorAppointment).lawful
-- Art. 17(1): term from 16 June 2023, then a five-year extension
#guard termEnd ⟨2023, 6, 16⟩ [] == ⟨2028, 6, 16⟩
#guard termEnd ⟨2023, 6, 16⟩ [60] == ⟨2033, 6, 16⟩
#guard extensionsLawful [60]
#guard !extensionsLawful [24, 24]

-- Arts. 18 and 19
#guard forumMembers 27 == 30
#guard forumVotingMembers 27 == 27
#guard !forumSeatCompatible true
#guard forumMeetingsSufficient 4
#guard !forumMeetingsSufficient 3
#guard mustDisqualify .panelExpert true
#guard !mustDisqualify .boardMember true

-- Art. 20: application registered Monday 2 March 2026; 15 working days end Monday 23 March
#guard Date.ofDays (documentReplyDeadline [] ⟨2026, 3, 2⟩ none) == ⟨2026, 3, 23⟩
#guard documentRemedies true == [.ombudsmanComplaint, .courtAction]
#guard documentRemedies false == []

-- Art. 21: confidential national surveillance data
def nationalData : Information := ⟨true, true, true, false, true, false⟩
#guard !mayDivulge nationalData
#guard mayDivulge { nationalData with memberStateConsent := true }
#guard mayDivulge { nationalData with opinionConclusion := true }
#guard mayDivulge { nationalData with justified := false }
#guard !mayDivulge { nationalData with fromMemberState := false, publicHealthRequires := false }

-- Art. 22: notification Friday 6 March 2026; six weeks end Friday 17 April 2026
#guard Date.ofDays (budgetaryOpinionDeadline [] ⟨2026, 3, 6⟩) == ⟨2026, 4, 17⟩
#guard budgetBalanced 1000000 1000000
#guard !budgetBalanced 1000000 999999
#guard programmingDocumentDue 2027 == ⟨2027, 1, 31⟩

-- Arts. 16(4) and 23: financial year 2026
#guard provisionalAccountsDue 2026 == ⟨2027, 3, 1⟩
#guard auditorsTransmissionDue 2026 == ⟨2027, 3, 31⟩
#guard annualReportDue 2027 == ⟨2027, 6, 15⟩
#guard finalAccountsDue 2026 == ⟨2027, 7, 1⟩
#guard replyToAuditorsDue 2026 == ⟨2027, 9, 30⟩
#guard dischargeBefore 2026 == ⟨2028, 4, 30⟩

-- Art. 28: aware on Wednesday 4 March 2026; 15 days end Thursday 19 March
#guard Date.ofDays (appealDeadline [] ⟨2026, 3, 4⟩) == ⟨2026, 3, 19⟩
#guard appealAdmissible [] .concernedThirdParty ⟨2026, 3, 4⟩ ⟨2026, 3, 19⟩
#guard !appealAdmissible [] .concernedThirdParty ⟨2026, 3, 4⟩ ⟨2026, 3, 20⟩
#guard !appealAdmissible [] .otherThirdParty ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩
-- Art. 28(3): appeal lodged 19 March 2026; one month ends Monday 20 April (19 April is a Sunday)
#guard Date.ofDays (decisionDeadline [] ⟨2026, 3, 19⟩) == ⟨2026, 4, 20⟩
#guard appealStatus [] ⟨2026, 3, 19⟩ none ⟨2026, 4, 10⟩ == .pending
#guard appealStatus [] ⟨2026, 3, 19⟩ none ⟨2026, 4, 21⟩ == .deemedDismissed
#guard appealStatus [] ⟨2026, 3, 19⟩ (some (⟨2026, 4, 15⟩, false)) ⟨2026, 4, 21⟩ == .decided false
#guard appealStatus [] ⟨2026, 3, 19⟩ (some (⟨2026, 5, 4⟩, false)) ⟨2026, 5, 5⟩ == .deemedDismissed
#guard !annulmentAvailable (.decided false)
#guard annulmentAvailable .deemedDismissed

-- Arts. 30 and 31
#guard thirdCountryMayParticipate true true
#guard !thirdCountryMayParticipate true false
#guard evaluationYear 0 == 2025
#guard evaluationYear 1 == 2030
#guard isEvaluationYear 2035
#guard !isEvaluationYear 2027
#guard !isEvaluationYear 2020
#guard examinesNonCommunicable 0
#guard !examinesNonCommunicable 1

end EuLaw.Health.ECDC.Tests
