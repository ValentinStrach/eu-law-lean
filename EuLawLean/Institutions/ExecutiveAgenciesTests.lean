import EuLawLean.Institutions.ExecutiveAgencies
import EuLawLean.Institutions.AccessToDocuments

/-!
# Tests for Regulation (EC) No 58/2003 (executive agencies)

Realistic cases for `EuLaw.Institutions.ExecutiveAgencies`. Holidays: the illustrative Commission
holidays for 2026 from `EuLaw.Institutions.AccessToDocuments`.
-/

namespace EuLaw.Institutions.ExecutiveAgenciesTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Institutions.ExecutiveAgencies

/-- Illustrative Commission holidays for 2026 (Art. 22 periods under Reg 1182/71). -/
def hol : List Date := AccessToDocuments.commissionHolidays2026

-- Art. 27: published on 16 January 2003, in force on the 10th day following, 26 January 2003.
#guard inForce == ⟨2003, 1, 26⟩

-- Art. 3(1): set-up needs a prior and favourable cost-benefit analysis and a lifetime.
#guard maySetUp ⟨true, true⟩ 120 == true
#guard maySetUp ⟨false, true⟩ 120 == false
#guard maySetUp ⟨true, true⟩ 0 == false

-- Art. 3(2): an agency set up for ten years may be extended by ten years, renewed, not by eleven.
#guard allExtensionsLawful 120 [120, 60] == true
#guard allExtensionsLawful 120 [132] == false
#guard totalLifetime 120 [120, 60] == 300

-- Art. 3(2), Art. 25(4): winding-up.
#guard mustWindUp false false false == false
#guard mustWindUp false true false == true
#guard mustWindUp false false true == true
#guard liquidators == 2

-- Art. 5(1): seat.
#guard seatLawful .brussels && seatLawful .luxembourg
#guard seatLawful .other == false

-- Art. 6: grant management may be entrusted; a policy choice may not.
def grantAward : Task := ⟨.budgetImplementation, false⟩
def settingPriorities : Task := ⟨.other, true⟩
#guard entrustable grantAward == true
#guard entrustable settingPriorities == false

-- Art. 8: Steering Committee.
#guard compositionLawful 5 true == true
#guard compositionLawful 6 true == false
#guard compositionLawful 5 false == false
#guard termLawful steeringTermMonths 24 false == true
#guard termLawful steeringTermMonths 36 false == false
#guard termLawful steeringTermMonths 36 true == true
#guard meetingsSufficient 4 && !meetingsSufficient 3
#guard membersMayConvene 3 && !membersMayConvene 2
#guard proxiesLawful [0, 1, 0, 1, 0] && !proxiesLawful [2, 0, 0, 0, 0]
-- Five members, three in favour, two against.
#guard steeringAdopts 3 2 false == true
-- Four votes cast (one member absent without proxy), tie: the chair decides.
#guard steeringAdopts 2 2 true == true
#guard steeringAdopts 2 2 false == false

-- Art. 8(2): a member appointed on 1 February 2024 for two years, never replaced, is still in
-- office on 1 December 2026; once replaced on 1 March 2026, no longer.
#guard memberInOffice ⟨2024, 2, 1⟩ none ⟨2026, 12, 1⟩ == true
#guard memberInOffice ⟨2024, 2, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 12, 1⟩ == false
-- Art. 10(2): a director appointed on 1 February 2022 for four years is out of office on
-- 1 February 2026 unless reappointed.
#guard directorInOffice ⟨2022, 2, 1⟩ directorTermMonths none ⟨2026, 1, 31⟩ == true
#guard directorInOffice ⟨2022, 2, 1⟩ directorTermMonths none ⟨2026, 2, 1⟩ == false
#guard directorInOffice ⟨2022, 2, 1⟩ directorTermMonths (some ⟨2024, 6, 1⟩) ⟨2025, 1, 1⟩ == false
#guard removalLawful false == false

-- Arts. 9, 13, 14: the cycle for the 2026 financial year.
#guard workProgrammeDeadline 2026 == ⟨2026, 1, 1⟩
#guard draftBudgetDeadline 2026 == ⟨2025, 3, 1⟩
#guard activityReportDeadline 2026 == ⟨2027, 3, 31⟩
#guard summaryDeadline 2026 == ⟨2027, 6, 15⟩
#guard provisionalAccountsDeadline 2026 == ⟨2027, 3, 1⟩
#guard finalAccountsDeadline 2026 == ⟨2027, 7, 1⟩
#guard dischargeDeadline 2026 == ⟨2028, 4, 29⟩
-- Art. 26: transitional rules.
#guard finalAccountsDeadline 2004 == ⟨2005, 9, 15⟩
#guard finalAccountsDeadline 2005 == ⟨2006, 7, 1⟩
#guard activityReportDue 2002 == false && activityReportDue 2003

-- Art. 12: a balanced operating budget of EUR 50 million (in cents).
def budget2026 : OperatingBudget := ⟨4_900_000_000, 100_000_000, 5_000_000_000⟩
#guard budget2026.balanced == true
#guard ({ budget2026 with expenditure := 5_100_000_000 } : OperatingBudget).balanced == false

-- Art. 18: staff.
#guard postingLawful .secondedOfficial true && !postingLawful .secondedOfficial false
#guard postingLawful .contractStaff false == true
#guard postsWithinNeed 480 500 && !postsWithinNeed 520 500
#guard mayFillVacatedPost true false == false

-- Art. 22(1): learnt on Monday 2 March 2026. One month ends on Thursday 2 April (Holy Thursday),
-- then Good Friday, the weekend and Easter Monday: the referral period ends on Tuesday 7 April.
#guard Date.ofDays (referralDeadline hol ⟨2026, 3, 2⟩) == ⟨2026, 4, 7⟩
#guard Date.ofDays (referralDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 2⟩
-- Referred on Friday 27 March 2026: the Commission must decide by Wednesday 27 May 2026.
#guard Date.ofDays (decisionDeadline hol ⟨2026, 3, 27⟩) == ⟨2026, 5, 27⟩
-- Referred on Tuesday 31 March 2026: two months end on Sunday 31 May, so Monday 1 June.
#guard Date.ofDays (decisionDeadline hol ⟨2026, 3, 31⟩) == ⟨2026, 6, 1⟩
-- Art. 22(2): own-initiative review opened on Friday 13 March 2026: decision by Wednesday 13 May.
#guard Date.ofDays (ownInitiativeDeadline hol ⟨2026, 3, 13⟩) == ⟨2026, 5, 13⟩

def timelyUnanswered : Referral := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 27⟩, none⟩
def timelyAnswered : Referral := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 27⟩, some ⟨2026, 5, 20⟩⟩
def lateAnswer : Referral := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 27⟩, some ⟨2026, 6, 10⟩⟩
-- Referred on Wednesday 8 April 2026, after the period that ended on 7 April.
def tooLate : Referral := ⟨⟨2026, 3, 2⟩, ⟨2026, 4, 8⟩, none⟩
-- Referred on 7 April: in time thanks to the Easter holidays.
def easterReferral : Referral := ⟨⟨2026, 3, 2⟩, ⟨2026, 4, 7⟩, none⟩

#guard status hol timelyUnanswered ⟨2026, 5, 27⟩ == .pending
#guard status hol timelyUnanswered ⟨2026, 5, 28⟩ == .impliedRejection
#guard status hol timelyAnswered ⟨2026, 5, 19⟩ == .pending
#guard status hol timelyAnswered ⟨2026, 5, 20⟩ == .decided
#guard status hol lateAnswer ⟨2026, 6, 10⟩ == .impliedRejection
#guard status hol tooLate ⟨2026, 4, 9⟩ == .outOfTime
#guard easterReferral.timely hol == true
#guard easterReferral.timely [] == false

-- Art. 22(5): annulment action.
#guard annulmentActionLies .impliedRejection none == true
#guard annulmentActionLies .decided (some .uphold) == true
#guard annulmentActionLies .decided (some .modifyWhole) == false
-- Assumption: a partial modification is not treated as a rejection.
#guard annulmentActionLies .decided (some .modifyPart) == false
#guard annulmentActionLies .pending none == false

-- Art. 23(1): agency set up on 15 January 2026, special rules by Wednesday 15 July 2026.
#guard Date.ofDays (accessRulesDeadline hol ⟨2026, 1, 15⟩) == ⟨2026, 7, 15⟩

-- Art. 25: agency set up on 1 April 2021; first evaluation covers to 1 April 2024, the next to
-- 1 April 2027.
#guard evaluationPeriodEnd ⟨2021, 4, 1⟩ 0 == ⟨2024, 4, 1⟩
#guard evaluationPeriodEnd ⟨2021, 4, 1⟩ 1 == ⟨2027, 4, 1⟩

-- Art. 24(2): the committee context bars adoption on "no opinion".
#guard committeeContext.noOpinionBars == true

end EuLaw.Institutions.ExecutiveAgenciesTests
