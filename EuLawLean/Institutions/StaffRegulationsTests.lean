import EuLawLean.Institutions.StaffRegulations

/-!
# Tests: Staff Regulations of Officials (Regulation No 259/68), core rules

Salaries are those of the Art. 66 table "1.7.2025" in euro cents. Officials, dates and careers
are illustrative. Holidays are given explicitly where they matter (Regulation 1182/71 Art. 2(1)).
-/

namespace EuLaw.Institutions.StaffRegulations.Tests

open EuLaw.Time EuLaw.Institutions.StaffRegulations

/-! ## Art. 5 and Art. 66: grades, steps and salaries -/

#guard (Grade.mk .AD 5).valid
#guard !(Grade.mk .AD 4).valid
#guard (Grade.mk .AST 11).valid
#guard !(Grade.mk .AST 12).valid
#guard (Grade.mk .ASTSC 6).valid
#guard !(Grade.mk .ASTSC 7).valid
-- AD 5 step 1, the usual entry grade for graduates: EUR 6 152.64.
#guard basicSalary ⟨.AD, 5⟩ 1 == some 615264
-- AD 16 has three steps: step 3 is EUR 25 986.17, step 4 does not exist.
#guard basicSalary ⟨.AD, 16⟩ 3 == some 2598617
#guard basicSalary ⟨.AD, 16⟩ 4 == none
-- AST 3 step 2 and AST/SC 1 step 1.
#guard basicSalary ⟨.AST, 3⟩ 2 == some 500816
#guard basicSalary ⟨.ASTSC, 1⟩ 1 == some 329194
-- AD 4 does not exist (AD starts at grade 5), nor does step 0.
#guard basicSalary ⟨.AD, 4⟩ 1 == none
#guard basicSalary ⟨.AD, 9⟩ 0 == none

-- Art. 5(3): candidates.
def bachelor : Qualifications :=
  { postSecondaryDiploma := true, secondaryDiplomaGivingAccess := true, experienceYears := 0,
    universityYears := 3, equivalentTraining := false }
def bachelorOneYear : Qualifications := { bachelor with experienceYears := 1 }
def master : Qualifications := { bachelor with universityYears := 4 }
def schoolLeaver : Qualifications :=
  { postSecondaryDiploma := false, secondaryDiplomaGivingAccess := true, experienceYears := 2,
    universityYears := 0, equivalentTraining := false }
def schoolLeaver3 : Qualifications := { schoolLeaver with experienceYears := 3 }

#guard meetsMinimum ⟨.AD, 5⟩ bachelor
#guard !meetsMinimum ⟨.AD, 7⟩ bachelor
#guard meetsMinimum ⟨.AD, 7⟩ bachelorOneYear
#guard meetsMinimum ⟨.AD, 9⟩ master
#guard !meetsMinimum ⟨.AST, 1⟩ schoolLeaver
#guard meetsMinimum ⟨.AST, 1⟩ schoolLeaver3
#guard meetsMinimum ⟨.ASTSC, 1⟩ schoolLeaver3
#guard !meetsMinimum ⟨.AD, 5⟩ schoolLeaver3

/-! ## Art. 34: probation -/

-- Entry on 1 September 2025: nine months end on 31 May 2026; the 15-month cap is 30 November.
#guard Date.ofDays (probationEnd ⟨2025, 9, 1⟩ []) == ⟨2026, 5, 31⟩
-- Sick from 1 to 31 January 2026 (one month): extension by 31 days, to 1 July 2026.
#guard absenceLongEnough ⟨2026, 1, 1⟩ ⟨2026, 1, 31⟩
#guard Date.ofDays (probationEnd ⟨2025, 9, 1⟩ [(⟨2026, 1, 1⟩, ⟨2026, 1, 31⟩)]) == ⟨2026, 7, 1⟩
-- Sick from 1 to 30 January only: less than a month, no extension.
#guard !absenceLongEnough ⟨2026, 1, 1⟩ ⟨2026, 1, 30⟩
#guard Date.ofDays (probationEnd ⟨2025, 9, 1⟩ [(⟨2026, 1, 1⟩, ⟨2026, 1, 30⟩)]) == ⟨2026, 5, 31⟩
-- Sick for six months, then maternity leave to 18 July 2026: capped at 30 November 2026.
def longAbsences : List (Date × Date) := [(⟨2025, 10, 1⟩, ⟨2026, 3, 31⟩), (⟨2026, 4, 1⟩, ⟨2026, 7, 18⟩)]
#guard Date.ofDays (probationEnd ⟨2025, 9, 1⟩ longAbsences) == ⟨2026, 11, 30⟩
-- Report communicated on Monday 4 May 2026: comments by Thursday 14 May (eight working days),
-- or Friday 15 May where Ascension Day (14 May) is a holiday of the institution.
#guard Date.ofDays (commentsDeadline [] ⟨2026, 5, 4⟩) == ⟨2026, 5, 14⟩
#guard Date.ofDays (commentsDeadline [⟨2026, 5, 14⟩] ⟨2026, 5, 4⟩) == ⟨2026, 5, 15⟩
-- Final report on 30 April 2026 for a probation ending on 31 May: in time; 2 May: too late.
#guard finalReportInTime ⟨2026, 4, 30⟩ (Date.toDays ⟨2026, 5, 31⟩)
#guard !finalReportInTime ⟨2026, 5, 2⟩ (Date.toDays ⟨2026, 5, 31⟩)
-- Dismissal compensation.
#guard dismissalCompensationMonths ⟨2025, 9, 1⟩ ⟨2026, 2, 1⟩ false false == 1
#guard dismissalCompensationMonths ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩ false false == 2
#guard dismissalCompensationMonths ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ false false == 3
#guard dismissalCompensationMonths ⟨2025, 9, 1⟩ ⟨2026, 5, 15⟩ true false == 0
#guard dismissalCompensationMonths ⟨2025, 9, 1⟩ ⟨2026, 5, 15⟩ false true == 0

/-! ## Art. 44: steps -/

#guard advancesStep ⟨.AD, 7⟩ 2 24 false false
#guard !advancesStep ⟨.AD, 7⟩ 2 23 false false
-- Unsatisfactory last report: no step at 30 months, but at 48 months unless Art. 51(1).
#guard !advancesStep ⟨.AD, 7⟩ 2 30 true false
#guard advancesStep ⟨.AD, 7⟩ 2 48 true false
#guard !advancesStep ⟨.AD, 7⟩ 2 48 true true
-- Last step: AD 16 step 3, AST 4 step 5.
#guard !advancesStep ⟨.AD, 16⟩ 3 48 false false
#guard !advancesStep ⟨.AST, 4⟩ 5 48 false false
-- Appointment as head of unit.
#guard managerAppointment ⟨.AD, 12⟩ 2 true == .nextStep 3
#guard managerAppointment ⟨.AD, 12⟩ 5 true == .salaryIncrease
#guard managerAppointment ⟨.AD, 12⟩ 2 false == .none

/-! ## Art. 45: promotion -/

#guard (Grade.mk .AD 7).next == some ⟨.AD, 8⟩
#guard (Grade.mk .AST 11).next == none
#guard (Grade.mk .ASTSC 6).next == none
#guard promotionEligible ⟨.AD, 7⟩ 24 true false false
#guard !promotionEligible ⟨.AD, 7⟩ 23 true false false
-- First promotion without a third language.
#guard !promotionEligible ⟨.AD, 5⟩ 36 true true false
#guard promotionEligible ⟨.AD, 5⟩ 36 true true true
-- Post not of a type for the next grade (Annex I, Section A).
#guard !promotionEligible ⟨.AST, 4⟩ 36 false false false
-- A career AD 5 to AD 8 in three promotions of 2, 3 and 2.5 years: valid, 90 months.
#guard careerValid [24, 36, 30] && [24, 36, 30].sum == 90
#guard !careerValid [24, 20, 30]

/-! ## Art. 52 and Art. 77: retirement and pension -/

#guard cohortOf ⟨2003, 9, 1⟩ == .before2004
#guard cohortOf ⟨2004, 5, 1⟩ == .from2004To2013
#guard cohortOf ⟨2013, 12, 31⟩ == .from2004To2013
#guard cohortOf ⟨2014, 1, 1⟩ == .from2014
#guard pensionableAge .from2014 63 == 66
#guard pensionableAge .from2004To2013 63 == 63
-- Born 15 March 1960, recruited in 2015: automatic retirement on 31 March 2026.
#guard retirementDate ⟨1960, 3, 15⟩ (retirementAge .from2014 .none) == ⟨2026, 3, 31⟩
-- Born 15 March 1961, in service since 2005: retired at 65, on 31 March 2026 (Annex XIII
-- Art. 23(1)).
#guard retirementDate ⟨1961, 3, 15⟩ (retirementAge .from2004To2013 .none) == ⟨2026, 3, 31⟩
#guard retirementAge .before2004 .exceptional70 == 70
-- Born 10 February 1962: retired on 29 February 2028 (a leap year); extended to 67: 28 February
-- 2029.
#guard retirementDate ⟨1962, 2, 10⟩ (retirementAge .from2014 .none) == ⟨2028, 2, 29⟩
#guard retirementDate ⟨1962, 2, 10⟩ (retirementAge .from2014 .until67) == ⟨2029, 2, 28⟩
-- Retirement on request.
#guard mayRetireOnRequest 60 66 240
#guard !mayRetireOnRequest 57 66 240
#guard !mayRetireOnRequest 60 66 100
#guard mayRetireOnRequest 66 66 0
-- Entitlement.
#guard pensionEntitled 120 50 66 false false
#guard !pensionEntitled 119 50 66 false false
#guard pensionEntitled 60 67 66 false false
-- AD 12 step 3 (EUR 15 857.08), entered 2014, 35 years: 63 % = EUR 9 989.96.
#guard accruedBp (accrualBp .from2014) 420 == 6300
#guard retirementPension 1585708 minimumSubsistence 180 420 == 998996
-- The same official entered in 2003 (2 % a year): 70 % ceiling, EUR 11 099.95.
#guard retirementPension 1585708 minimumSubsistence (accrualBp .before2004) 420 == 1109995
-- Entered in 2010 (1.9 % a year), 30 years: 57 %.
#guard accruedBp (accrualBp .from2004To2013) 360 == 5700
-- AST/SC 1 step 1, 10 years: accrual 18 % (EUR 592.54) is below the floor of 40 % of the
-- minimum subsistence figure (EUR 1 501.75), which applies.
#guard retirementPension 329194 minimumSubsistence 180 120 == 150175
-- AST 1 step 1, 40 years: the floor (160 %) is cut back to the 70 % ceiling.
#guard retirementPension 375439 minimumSubsistence 180 480 == 262807
-- Annex VIII Art. 5: one more year after pensionable age adds 1.5 % (EUR 237.85) ...
#guard lateRetirementPension .from2014 998996 1585708 12 == 1022781
-- ... and 2.5 % (EUR 396.42) for an official in service before 2014 (Annex XIII Art. 22(2)).
#guard lateRetirementPension .from2004To2013 998996 1585708 12 == 1038638
-- Annex VIII Art. 9: 13 months early count as two years (7 %); 12 months as one (3.5 %).
#guard earlyReductionBp 13 == 700
#guard earlyReductionBp 12 == 350
#guard reducedPension 998996 12 == 964031

/-! ## Arts. 57 and 58, Annex V: leave -/

#guard annualLeaveInBounds 24 && annualLeaveInBounds 30
#guard !annualLeaveInBounds 23 && !annualLeaveInBounds 31
-- Entry on 14 August: four complete months (September to December) and 18 days in August.
#guard partYearLeave 4 18 == 10
#guard partYearLeave 4 15 == 9
#guard partYearLeave 4 0 == 8
#guard leaveAvailableFrom ⟨2026, 1, 16⟩ == ⟨2026, 4, 16⟩
#guard carryOver 15 false == 12
#guard carryOver 15 true == 15
-- Ten days not taken, monthly remuneration EUR 9 000: EUR 3 000.
#guard unusedLeaveCompensation 900000 10 == 300000
#guard homeLeaveHalfDays true == 5 && homeLeaveHalfDays false == 0
-- Annex V Art. 6: special leave.
#guard specialLeaveDays .marriage == 4 && specialLeaveDays .birth == 10
#guard specialLeaveDays .birthDisabledChild == 20 && specialLeaveDays .verySeriousIllnessChild == 5
#guard Date.ofDays (birthLeaveWindowEnd ⟨2026, 4, 13⟩) == ⟨2026, 7, 20⟩
#guard adoptionLeaveWeeks false == 20 && adoptionLeaveWeeks true == 24

def singleBirth : Birth := { multiple := false, completedWeeks := 39, disabledOrSeriouslyIll := false }
def twins : Birth := { singleBirth with multiple := true }
def birthWeek33 : Birth := { singleBirth with completedWeeks := 33 }
def birthWeek34 : Birth := { singleBirth with completedWeeks := 34 }

#guard maternityWeeks singleBirth == 20
#guard maternityWeeks twins == 24
#guard maternityWeeks birthWeek33 == 24
#guard maternityWeeks birthWeek34 == 20
-- Leave from Monday 2 March 2026, birth expected and occurring on 13 April: ends 20 July.
#guard maternityStartAllowed ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩
#guard !maternityStartAllowed ⟨2026, 3, 1⟩ ⟨2026, 4, 13⟩
#guard Date.ofDays (maternityLeaveEnd ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ singleBirth) == ⟨2026, 7, 20⟩
-- The birth is a week late (20 April): the leave runs to 27 July (14 weeks after birth).
#guard Date.ofDays (maternityLeaveEnd ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ singleBirth) == ⟨2026, 7, 27⟩

/-! ## Arts. 90 and 91: request, complaint, appeal -/

-- Request lodged on 15 January 2026: reply due by Friday 15 May 2026.
#guard Date.ofDays (replyDeadline [] ⟨2026, 1, 15⟩) == ⟨2026, 5, 15⟩
#guard !impliedRejection [] ⟨2026, 1, 15⟩ none ⟨2026, 5, 15⟩
#guard impliedRejection [] ⟨2026, 1, 15⟩ none ⟨2026, 5, 16⟩
#guard !impliedRejection [] ⟨2026, 1, 15⟩ (some ⟨2026, 5, 10⟩) ⟨2026, 6, 1⟩
-- A reply after the deadline does not undo the implied rejection.
#guard impliedRejection [] ⟨2026, 1, 15⟩ (some ⟨2026, 5, 20⟩) ⟨2026, 6, 1⟩
-- Complaint against that implied rejection: three months from 15 May end on Saturday
-- 15 August, extended to Monday 17 August 2026.
#guard Date.ofDays (complaintDeadline [] (.impliedRejectionOf ⟨2026, 1, 15⟩)) == ⟨2026, 8, 17⟩
-- Complaint against a decision notified on 3 February 2026: by 4 May 2026 (3 May is a Sunday).
#guard Date.ofDays (complaintDeadline [] (.notification ⟨2026, 2, 3⟩)) == ⟨2026, 5, 4⟩
-- Complaint lodged on 10 August 2026, no reply: implied rejection after 10 December 2026, appeal
-- to the General Court by Wednesday 10 March 2027.
#guard Date.ofDays (replyDeadline [] ⟨2026, 8, 10⟩) == ⟨2026, 12, 10⟩
#guard Date.ofDays (appealDeadline [] ⟨2026, 8, 10⟩ .implied) == ⟨2027, 3, 10⟩
-- Express rejection notified on 20 January 2027, within that period: fresh period to 20 April.
#guard Date.ofDays (appealDeadline [] ⟨2026, 8, 10⟩ (.impliedThenExpress ⟨2027, 1, 20⟩)) == ⟨2027, 4, 20⟩
-- Express rejection notified on 1 April 2027, after the period: no fresh period.
#guard Date.ofDays (appealDeadline [] ⟨2026, 8, 10⟩ (.impliedThenExpress ⟨2027, 4, 1⟩)) == ⟨2027, 3, 10⟩
-- Reply period ending on Friday 25 December 2026, a holiday of the institution: Monday 28th.
#guard Date.ofDays (replyDeadline [⟨2026, 12, 25⟩] ⟨2026, 8, 25⟩) == ⟨2026, 12, 28⟩
-- Admissibility of the whole chain.
def req : ComplaintTrigger := .impliedRejectionOf ⟨2026, 1, 15⟩
#guard appealAdmissible [] req ⟨2026, 8, 10⟩ .implied ⟨2027, 3, 1⟩ false
#guard !appealAdmissible [] req ⟨2026, 8, 10⟩ .implied ⟨2027, 3, 11⟩ false
-- Filed on 10 December 2026, before the complaint is rejected: inadmissible ...
#guard !appealAdmissible [] req ⟨2026, 8, 10⟩ .implied ⟨2026, 12, 10⟩ false
-- ... unless accompanied by an application for interim measures (Art. 91(4)), which does not
-- lift the three-month limit of Art. 91(3).
#guard appealAdmissible [] req ⟨2026, 8, 10⟩ .implied ⟨2026, 8, 20⟩ true
#guard !appealAdmissible [] req ⟨2026, 8, 10⟩ .implied ⟨2027, 6, 1⟩ true
-- Complaint lodged on 18 August 2026, one day late: no appeal.
#guard !appealAdmissible [] req ⟨2026, 8, 18⟩ .implied ⟨2027, 1, 15⟩ false

-- Non-vacuity of `afresh_not_shorter`: the example above satisfies its hypotheses.
example : impliedAppealDeadline [] ⟨2026, 8, 10⟩ ≤
    appealDeadline [] ⟨2026, 8, 10⟩ (.impliedThenExpress ⟨2027, 1, 20⟩) :=
  afresh_not_shorter [] ⟨2026, 8, 10⟩ ⟨2027, 1, 20⟩ (by decide) (by decide)

-- Non-vacuity of `advancesStep_two_years` and `promotionEligible_two_years`.
example : advancesStep ⟨.AD, 7⟩ 2 24 false false = true := by decide
example : promotionEligible ⟨.AD, 7⟩ 24 true false false = true := by decide

end EuLaw.Institutions.StaffRegulations.Tests
