import EuLawLean.Company.SEEmployeeInvolvement

/-!
# Directive 2001/86/EC: tests

Fictitious SE formations run through `EuLaw.Company.SEEmployeeInvolvement`: the composition of
the special negotiating body with additional members in a merger, votes by absolute and
qualified majority, the coverage thresholds by route, the decision not to negotiate and the
reconvening bar, the length of the negotiations, the standard rules and the participation seats
under the Annex, and the transformation case of C-677/20. National options (Art. 3(5) and (7),
Art. 7(3)) are assumptions of the tests. No public holidays are used (`[]`), so only weekends
move the ends of periods.
-/

namespace EuLaw.Company.SEEmployeeInvolvementTests

open EuLaw.Time EuLaw.Company.SEEmployeeInvolvement

-- Dates (Arts. 14 to 16)
#guard entryIntoForce == ⟨2001, 11, 10⟩
#guard transpositionDeadline == ⟨2004, 10, 8⟩
#guard reviewDeadline == ⟨2007, 10, 8⟩

-- Seats per Member State (Art. 3(2)(a)(i)): 10 000 employees in four States
def workforce : List (String × Nat) := [("DE", 4500), ("FR", 3000), ("NL", 2000), ("AT", 500)]
#guard employeesOf workforce == 10000
#guard snbSeats 4500 10000 == 5
#guard snbSeats 3000 10000 == 3
#guard snbSeats 500 10000 == 1
#guard seatsOf 10000 workforce == 11
-- Exactly 10 % gives one seat; any fraction above gives a second one.
#guard snbSeats 1000 10000 == 1
#guard snbSeats 1001 10000 == 2
-- A single employee still gives a seat; a State without employees has none.
#guard snbSeats 1 10000 == 1
#guard snbSeats 0 10000 == 0
-- One dominant State: ten seats for 99.9 %, one for the rest.
#guard seatsOf 10000 [("DE", 9990), ("LU", 10)] == 11

-- Additional members in a merger (Art. 3(2)(a)(ii)): at most 20 % of the 11 seats, i.e. 2.
#guard additionalCap 11 == 2
#guard additionalCap 4 == 0
#guard additionalCap 10 == 2
-- Three unrepresented merging companies; the largest of each State goes first.
def unrepresented : List (String × Nat) := [("FR", 900), ("FR", 800), ("NL", 500)]
#guard allocateAdditional 2 unrepresented == [("FR", 900), ("NL", 500)]
#guard allocateAdditional 3 unrepresented == [("FR", 900), ("NL", 500), ("FR", 800)]
#guard allocateAdditional 0 unrepresented == []

-- Eligibility of members (Art. 3(2)(b))
#guard MemberEligibility.eligible ⟨true, false, false⟩ == true
#guard MemberEligibility.eligible ⟨false, true, false⟩ == false
#guard MemberEligibility.eligible ⟨false, true, true⟩ == true

-- Votes (Art. 3(4)): five members representing 10 000 employees
def de1 : Member := ⟨"DE", 2500⟩
def de2 : Member := ⟨"DE", 2000⟩
def fr1 : Member := ⟨"FR", 3000⟩
def nl1 : Member := ⟨"NL", 2000⟩
def at1 : Member := ⟨"AT", 500⟩
-- DE and FR in favour: 3 of 5 members, 7 500 employees, two States.
def ballotA : List (Member × Bool) :=
  [(de1, true), (de2, true), (fr1, true), (nl1, false), (at1, false)]
#guard (tally ballotA).yesMembers == 3
#guard (tally ballotA).yesEmployees == 7500
#guard (tally ballotA).yesStates == 2
#guard absoluteMajority (tally ballotA) == true
#guard qualifiedMajority (tally ballotA) == false
-- Four of five members, 9 500 employees, three States: qualified majority.
def ballotB : List (Member × Bool) :=
  [(de1, true), (de2, true), (fr1, true), (nl1, true), (at1, false)]
#guard qualifiedMajority (tally ballotB) == true
-- A majority of members but not of employees fails.
def ballotC : List (Member × Bool) :=
  [(de1, false), (de2, true), (fr1, false), (nl1, true), (at1, true)]
#guard absoluteMajority (tally ballotC) == false
-- Two German members alone, even with enough members and employees, lack a second State.
#guard qualifiedMajority ⟨3, 2, 1000, 900, 1⟩ == false

-- Coverage and reduction of participation (Art. 3(4))
-- A German company (3 000 employees, half of its supervisory board) merges with a French one.
def deAG : ParticipatingCompany := ⟨"Maschinenbau AG", 3000, some ⟨6, 12⟩⟩
def frSA : ParticipatingCompany := ⟨"Industrie SA", 7000, none⟩
def companies : List ParticipatingCompany := [deAG, frSA]
#guard coveredEmployees companies == 3000
#guard totalEmployees companies == 10000
#guard coverageReached .merger 3000 10000 == true
#guard coverageReached .holdingOrSubsidiary 3000 10000 == false
-- One third of the board for employees is a reduction; one half is not.
#guard reducesParticipation ⟨4, 12⟩ (existingProportions companies) == true
#guard reducesParticipation ⟨5, 10⟩ (existingProportions companies) == false
#guard reducesParticipation ⟨0, 1⟩ (existingProportions companies) == true
-- By merger, the reducing agreement needs two thirds; ballot A is not enough.
#guard qualifiedRequired .merger companies (some ⟨4, 12⟩) == true
#guard agreementApproved .merger companies (some ⟨4, 12⟩) (tally ballotA) == false
#guard agreementApproved .merger companies (some ⟨4, 12⟩) (tally ballotB) == true
-- The same agreement for a holding SE (30 % below 50 %) needs only the absolute majority.
#guard qualifiedRequired .holding companies (some ⟨4, 12⟩) == false
#guard agreementApproved .holding companies (some ⟨4, 12⟩) (tally ballotA) == true
-- An agreement keeping one half needs only the absolute majority, also by merger.
#guard agreementApproved .merger companies (some ⟨6, 12⟩) (tally ballotA) == true
-- No participation agreed at all, by merger: two thirds.
#guard agreementApproved .merger companies none (tally ballotA) == false

-- Decision not to negotiate and reconvening (Art. 3(6))
#guard mayDecideNotToNegotiate .merger false (tally ballotB) == true
#guard mayDecideNotToNegotiate .merger false (tally ballotA) == false
#guard mayDecideNotToNegotiate .conversion true (tally ballotB) == false
#guard mayDecideNotToNegotiate .conversion false (tally ballotB) == true
-- Decision on Monday 3 March 2025; two years end on Wednesday 3 March 2027.
#guard Date.ofDays (reconveneBarEnd [] ⟨2025, 3, 3⟩) == ⟨2027, 3, 3⟩
#guard mayReconvene [] ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ 100 1000 false == false
#guard mayReconvene [] ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ 100 1000 false == true
#guard mayReconvene [] ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ 99 1000 false == false
-- Earlier reopening by agreement of the parties.
#guard mayReconvene [] ⟨2025, 3, 3⟩ ⟨2026, 1, 12⟩ 100 1000 true == true

-- Experts (Art. 3(5) and (7)): a Member State limiting funding to one expert.
#guard fundedExperts true 3 == 1
#guard fundedExperts false 3 == 3
#guard fundedExperts true 0 == 0

-- Content of the agreement (Art. 4(2))
def bodyItems : List AgreementItem :=
  [.scope, .bodyComposition, .bodyFunctions, .meetingFrequency, .resources,
   .durationAndRenegotiation]
#guard agreementComplete true false bodyItems == true
#guard agreementComplete true true bodyItems == false
#guard agreementComplete false false [.scope, .procedures, .durationAndRenegotiation] == true
#guard annexAppliesToAgreement false == false

-- Duration (Art. 5): body established on Friday 15 January 2027
#guard Date.ofDays (negotiationEnd [] ⟨2027, 1, 15⟩ none) == ⟨2027, 7, 15⟩
#guard Date.ofDays (negotiationEnd [] ⟨2027, 1, 15⟩ (some 9)) == ⟨2027, 10, 15⟩
-- One year ends on Saturday 15 January 2028, so on Monday 17 January 2028.
#guard Date.ofDays (negotiationEnd [] ⟨2027, 1, 15⟩ (some 12)) == ⟨2028, 1, 17⟩
-- An agreed 18 months is capped at one year; an agreed 3 months does not shorten six.
#guard negotiationEnd [] ⟨2027, 1, 15⟩ (some 18) == negotiationEnd [] ⟨2027, 1, 15⟩ (some 12)
#guard negotiationEnd [] ⟨2027, 1, 15⟩ (some 3) == negotiationEnd [] ⟨2027, 1, 15⟩ none
#guard applicableLaw "NL" == "NL"

-- Standard rules (Art. 7(1))
def failedTalks : Procedure :=
  { route := .merger, agreementConcluded := false, partiesAgreeStandardRules := false,
    art3_6Decision := false, deadlinePassed := true, allCompaniesAccept := true }
#guard standardRulesApply failedTalks == true
#guard standardRulesApply { failedTalks with allCompaniesAccept := false } == false
#guard standardRulesApply { failedTalks with art3_6Decision := true } == false
#guard standardRulesApply { failedTalks with deadlinePassed := false } == false
#guard involvement failedTalks == .periodExpired
#guard involvement { failedTalks with deadlinePassed := false } == .pending
#guard involvement { failedTalks with art3_6Decision := true } == .snbDecision
#guard involvement { failedTalks with agreementConcluded := true } == .agreement

-- Participation under the standard rules (Art. 7(2), (3))
#guard part3Applies .merger false companies false false == true
#guard part3Applies .merger false companies false true == false
#guard part3Applies .holding false companies false false == false
#guard part3Applies .holding false companies true false == true
#guard part3Applies .holding false [frSA] true false == false
#guard part3Applies .conversion true [deAG] false false == true
#guard part3Applies .conversion false [frSA] false false == false

-- Annex Part 3(b): employee members on the SE board
#guard annexEmployeeSeats 12 companies == 6
#guard annexEmployeeSeats 10 companies == 5
-- One third in one company, one half in another, board of 9: the highest wins, rounded up.
def threeCompanies : List ParticipatingCompany :=
  [⟨"A", 100, some ⟨1, 3⟩⟩, ⟨"B", 100, some ⟨6, 12⟩⟩, ⟨"C", 100, none⟩]
#guard annexEmployeeSeats 9 threeCompanies == 5
#guard annexEmployeeSeats 12 [frSA] == 0

-- Annex Parts 1 and 2
#guard representativeBodySeats 4500 10000 == 5
#guard selectCommitteeOk 3 == true
#guard selectCommitteeOk 4 == false
#guard annexReviewDate ⟨2027, 7, 15⟩ == ⟨2031, 7, 15⟩
#guard annexMeetingsOk 0 == false
#guard annexMeetingsOk 1 == true
#guard furtherMeetingRight false == true

-- Transformation (Art. 4(4), C-677/20)
def agBoard : InvolvementLevel := ⟨true, some ⟨6, 12⟩, true⟩
#guard atLeastSameLevel agBoard agBoard == true
-- A reduced board of 12 keeping half the seats, without the separate union ballot: not enough.
#guard atLeastSameLevel agBoard ⟨true, some ⟨6, 12⟩, false⟩ == false
#guard c677Compliant agBoard ⟨true, some ⟨6, 12⟩, true⟩ true == true
#guard c677Compliant agBoard ⟨true, some ⟨6, 12⟩, true⟩ false == false
#guard agreementLevelLawful .conversion agBoard ⟨true, some ⟨4, 12⟩, true⟩ == false
#guard agreementLevelLawful .merger agBoard ⟨true, some ⟨4, 12⟩, true⟩ == true

-- Confidentiality and other directives (Arts. 8 and 13)
#guard mayWithholdInformation true true true false == false
#guard mayWithholdInformation true true true true == true
#guard mayWithholdInformation true true false false == true
#guard ewcDirectiveApplies true false == false
#guard ewcDirectiveApplies true true == true
#guard nationalParticipationRulesApply true == false
#guard nationalParticipationRulesApply false == true

end EuLaw.Company.SEEmployeeInvolvementTests
