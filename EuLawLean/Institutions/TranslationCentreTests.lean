import EuLawLean.Institutions.TranslationCentre

/-!
# Tests for Regulation (EC) No 2965/94 (Translation Centre for bodies of the European Union)

Realistic cases for `EuLaw.Institutions.TranslationCentre`: dates (Arts. 18a(2) and 20), bodies
served (Art. 2), Board voting and meetings (Arts. 4 to 6), terms (Arts. 5 and 9), budget
(Arts. 10 and 13), accounts and discharge (Art. 14), difficulties (Art. 11), liability
(Art. 18), access to documents (Art. 18a) and review (Art. 19).
-/

namespace EuLaw.Institutions.TranslationCentre.Tests

open EuLaw.Time EuLaw.Institutions.TranslationCentre

-- Art. 20: entry into force on 14 December 1994.
#guard inForce == ⟨1994, 12, 14⟩
-- Art. 18a(2): Regulation 1645/2003 in force on 1 October 2003, arrangements due 1 April 2004.
#guard amend2003InForce == ⟨2003, 10, 1⟩
#guard practicalArrangementsDeadline == ⟨2004, 4, 1⟩

-- Art. 2(1): the Centre must serve the EMCDDA, with or without an arrangement.
#guard served (.listed .drugsMonitoringCentre) false
-- Art. 2(2): another Council agency needs an arrangement.
#guard !served .councilAgency false
#guard served .councilAgency true
-- Art. 2(3): an institution with its own translation service, on a voluntary arrangement.
#guard accessBasis .withOwnService == .voluntary
#guard served .withOwnService true
-- Art. 2: a body outside Art. 2 is not served.
#guard !served .other true
#guard listedBodies.length == 7

/-- Art. 4(1): 27 Member States, 7 listed bodies, 2 Commission seats, no other parties. -/
def board27 : Board := ⟨27, 0, 0⟩
#guard board27.size == 36
#guard board27.voters == 35
/-- Art. 4(1)(a),(d): two Art. 2(2) bodies represented and three voluntary partners. -/
def boardLarge : Board := ⟨27, 2, 3⟩
#guard boardLarge.size == 41
#guard boardLarge.voters == 40
-- Art. 6(2): two-thirds majority of 35 votes is 24 votes; 23 is not enough.
#guard board27.adopted 24
#guard !board27.adopted 23
-- Art. 6(2): of 40 votes, 27 are needed.
#guard boardLarge.adopted 27
#guard !boardLarge.adopted 26
-- Art. 6(2), votes-cast reading: 20 for, 10 against is two thirds of the votes cast, but not
-- two thirds of the 35 members.
#guard adoptedOfVotesCast 20 10
#guard !board27.adopted 20

-- Art. 6(1): at least two meetings a year.
#guard meetingsSufficient 2
#guard !meetingsSufficient 1
-- Art. 6(1): one third of the 7 agency members means 3 requests; with 2 represented Art. 2(2)
-- bodies (9 agency members) 3 requests still suffice.
#guard board27.requestTriggersMeeting 3
#guard !board27.requestTriggersMeeting 2
#guard boardLarge.requestTriggersMeeting 3

-- Art. 5: a Board member appointed on 1 March 2025 serves until 1 March 2028.
#guard memberTermEnd ⟨2025, 3, 1⟩ == ⟨2028, 3, 1⟩
/-- Art. 9(1): a Director appointed on 1 March 2025 on a Commission proposal serves until
    1 March 2030. -/
def director2025 : DirectorAppointment := ⟨true, true, ⟨2025, 3, 1⟩⟩
#guard director2025.valid
#guard director2025.termEnd == ⟨2030, 3, 1⟩
/-- Art. 9(1): no Commission proposal, no valid appointment. -/
def directorNoProposal : DirectorAppointment := ⟨false, true, ⟨2025, 3, 1⟩⟩
#guard !directorNoProposal.valid
#guard directorTasks.length == 6

-- Art. 8(3): the report on 2026 is due by 15 June 2027.
#guard annualReportDeadline 2026 == ⟨2027, 6, 15⟩
#guard reportRecipients.length == 5

/-- Art. 10: payments of 50 million euros, expenditure of 52 million: a 2 million subsidy
    balances the budget (amounts in cents). -/
def budget2027 : Budget := ⟨4500000000, 500000000, 200000000, 3600000000, 900000000, 700000000⟩
#guard budget2027.balanced
#guard budget2027.expenditure - budget2027.payments == budget2027.subsidy
/-- Art. 10(2)(a): the same budget with no subsidy is not in balance. -/
def budget2027NoSubsidy : Budget := { budget2027 with subsidy := 0 }
#guard !budget2027NoSubsidy.balanced

-- Art. 13(3): the estimate for 2028 is due to the Commission by 31 March 2027.
#guard estimateDeadline 2028 == ⟨2027, 3, 31⟩
-- Art. 13(7): the Centre's budget is final only after the general budget.
#guard !budgetFinal true false
#guard budgetFinal true true
-- Art. 13(8): notification on Wednesday 4 March 2026: six weeks end on Wednesday 15 April 2026.
#guard Date.ofDays (projectOpinionDeadline [] ⟨2026, 3, 4⟩) == ⟨2026, 4, 15⟩

-- Art. 12: assistance under an arrangement is reimbursed; none without one.
#guard assistanceCharge .basicAdministration true 120000 == some 120000
#guard assistanceCharge .secondment false 120000 == none

-- Art. 14: deadlines for financial year 2026.
#guard provisionalToCommission 2026 == ⟨2027, 3, 1⟩
#guard provisionalToCourt 2026 == ⟨2027, 3, 31⟩
#guard finalAccounts 2026 == ⟨2027, 7, 1⟩
#guard replyToCourt 2026 == ⟨2027, 9, 30⟩
-- Art. 14(10): discharge for 2026 on 29 April 2028 is in time; on 30 April 2028 it is late.
#guard dischargeValid 2026 true ⟨2028, 4, 29⟩
#guard !dischargeValid 2026 true ⟨2028, 4, 30⟩
-- Art. 14(10): no Council recommendation, no valid discharge.
#guard !dischargeValid 2026 false ⟨2028, 3, 15⟩

-- Art. 15: a departure with prior consent where specifically required is lawful.
#guard financialRulesLawful true true true true
#guard !financialRulesLawful true true true false
#guard financialRulesLawful true false false false

-- Art. 11: OHIM approached the Centre on 15 January 2026; it may refer on 16 April 2026 but not
-- on 15 April 2026.
#guard mayReferToCommission (.listed .ohim) false false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩
#guard !mayReferToCommission (.listed .ohim) false false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩
-- Art. 11: not once a solution is found.
#guard !mayReferToCommission (.listed .ohim) false true ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩

-- Art. 18: forum and law.
#guard courtOfJusticeJurisdiction (.contractual true)
#guard !courtOfJusticeJurisdiction (.contractual false)
#guard courtOfJusticeJurisdiction .nonContractual
#guard governingLaw .nonContractual == .commonPrinciples
#guard governingLaw .personal == .servantRules

-- Art. 18a: an application registered on Monday 2 March 2026 (no holidays): the Centre replies
-- by the 15th working day, Monday 23 March 2026.
#guard Date.ofDays (initialReplyDeadline [] ⟨2026, 3, 2⟩ none) == ⟨2026, 3, 23⟩
-- Art. 18a(3): a partial or total refusal opens both remedies.
#guard remedies .refused == [.ombudsmanComplaint, .courtAction]
#guard remedies .fullyGranted == []

-- Art. 19: start-up period of three budgetary years from 1995: review by 31 December 2000.
#guard latestReview 1995 3 == some ⟨2000, 12, 31⟩
#guard latestReview 1995 1 == some ⟨1998, 12, 31⟩
#guard latestReview 1995 4 == none

end EuLaw.Institutions.TranslationCentre.Tests
