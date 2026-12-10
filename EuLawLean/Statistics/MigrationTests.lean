import EuLawLean.Statistics.Migration

/-!
# Tests: Regulation (EC) No 862/2007 (migration and international protection statistics)

Realistic transmission questions for 2025 to 2028, the two readings of the deadlines, Art. 10
and Art. 11a dates, and the 2028 hand-over of Art. 3 to Regulation 2025/2458.
-/

namespace EuLaw.Statistics.Migration.Tests

open EuLaw.Time EuLaw.Statistics.Migration DataSet

/-! ## Periodicity and deadlines (Arts. 3 to 7) -/

#guard applicants.periodicity == .monthly
#guard receptionConditions.periodicity == .annual
#guard firstInstanceRejections.periodicity == .quarterly
#guard returned.periodicity == .quarterly
#guard finalRefugeeStatus.periodicity == .annual
#guard dublinTransfers.periodicity == .annual
#guard illegallyPresent.periodicity == .annual
#guard firstPermits.periodicity == .annual

#guard immigrants.deadlineMonths == 12
#guard applicants.deadlineMonths == 2
#guard receptionConditions.deadlineMonths == 6
#guard finalRejections.deadlineMonths == 3
#guard dublinRequests.deadlineMonths == 3
#guard refusedEntry.deadlineMonths == 3
#guard validPermits.deadlineMonths == 6
#guard orderedToLeave.deadlineMonths == 2

/-- First reference periods set by Regulation 2020/851. -/
example : applicants.firstReference = .month 2021 1 := rfl
example : firstInstanceHumanitarian.firstReference = .quarter 2021 1 := rfl
example : orderedToLeave.firstReference = .quarter 2021 1 := rfl
example : longTermResidents.firstReference = .year 2021 := rfl
example : refusedEntry.firstReference = .year 2008 := rfl
example : immigrants.firstReference = .year 2008 := rfl

/-! ## What is owed -/

/- November 2026 asylum applications are required; no annual Art. 4(1)(a) data. -/
#guard applicants.required (.month 2026 11)
#guard !applicants.required (.year 2026)
/- No first instance decision data for a single month: they are quarterly. -/
#guard !firstInstanceRejections.required (.month 2026 11)
#guard firstInstanceRejections.required (.quarter 2026 4)
/- Accelerated procedure data only from January 2021. -/
#guard !acceleratedProcedure.required (.month 2020 12)
#guard acceleratedProcedure.required (.month 2021 1)
/- Quarterly return data only from the first quarter of 2021. -/
#guard !returned.required (.quarter 2020 4)
/- Refusals of entry have been annual since 2008. -/
#guard refusedEntry.required (.year 2008)

/-! ## Due dates (end of the Nth month) -/

/- Applications of November 2026: due 31 January 2027. -/
#guard applicants.dueDate (.month 2026 11) == ⟨2027, 1, 31⟩
/- First instance decisions, fourth quarter 2026: due 28 February 2027. -/
#guard firstInstanceRejections.dueDate (.quarter 2026 4) == ⟨2027, 2, 28⟩
/- Final decisions and resettlement for 2026: due 31 March 2027. -/
#guard resettlement.dueDate (.year 2026) == ⟨2027, 3, 31⟩
/- Residence permits 2026: due 30 June 2027. -/
#guard firstPermits.dueDate (.year 2026) == ⟨2027, 6, 30⟩
/- Immigrants 2026 (Art. 3): due 31 December 2027. -/
#guard immigrants.dueDate (.year 2026) == ⟨2027, 12, 31⟩
/- Reception conditions 2025: due 30 June 2026. -/
#guard receptionConditions.dueDate (.year 2025) == ⟨2026, 6, 30⟩

/- A transmission of December 2026 return data on 26 February 2027 is on time; on
    1 March 2027 it is late. -/
#guard returned.onTime (.quarter 2026 4) ⟨2027, 2, 26⟩
#guard !returned.onTime (.quarter 2026 4) ⟨2027, 3, 1⟩

/-! ## The Regulation 1182/71 reading differs in both directions -/

/- Q2 2025 returns: 30 June + 2 months = Saturday 30 August 2025, extended to Monday
    1 September, one day after the end-of-month date. -/
#guard returned.dueDate1182 [] (.quarter 2025 2) == ⟨2025, 9, 1⟩
#guard returned.dueDate (.quarter 2025 2) == ⟨2025, 8, 31⟩

/- Q2 2027 returns: Monday 30 August 2027, one day before the end-of-month date. -/
#guard returned.dueDate1182 [] (.quarter 2027 2) == ⟨2027, 8, 30⟩
#guard returned.dueDate (.quarter 2027 2) == ⟨2027, 8, 31⟩

/- February 2027 applications: 28 April 2027 under 1182/71 against 30 April. -/
#guard applicants.dueDate1182 [] (.month 2027 2) == ⟨2027, 4, 28⟩
#guard applicants.dueDate (.month 2027 2) == ⟨2027, 4, 30⟩

/- Q4 2026 decisions: 28 February 2027 is a Sunday, so 1182/71 gives 1 March 2027. -/
#guard firstInstanceRejections.dueDate1182 [] (.quarter 2026 4) == ⟨2027, 3, 1⟩

/-- Neither reading is always the earlier one. -/
theorem readings_not_comparable :
    returned.dueDate (.quarter 2025 2) < returned.dueDate1182 [] (.quarter 2025 2) ∧
    returned.dueDate1182 [] (.quarter 2027 2) < returned.dueDate (.quarter 2027 2) := by
  decide

/-! ## Breakdowns -/

#guard withdrawnApplications.hasBreakdown .withdrawalType
#guard resettlement.hasBreakdown .countryOfResidence
#guard !unaccompaniedMinorApplicants.hasBreakdown .unaccompaniedMinor
#guard !dublinRequests.hasBreakdown .citizenship
#guard dublinRequests.hasBreakdown .accompaniedOrUnaccompaniedMinor
#guard returned.hasBreakdown .countryOfDestination
#guard !orderedToLeave.hasBreakdown .countryOfDestination
#guard longTermPermitsAcquired.breakdowns == [.age, .sex]
#guard receptionConditions.breakdowns == []

/-! ## Immigration and emigration (Art. 2(1)(b), (c)) -/

/-- A Polish resident moving to Germany for 18 months. -/
def plToDe : Move := ⟨"PL", "DE", 18⟩
#guard isImmigrationTo "DE" plToDe
#guard isEmigrationFrom "PL" plToDe
#guard !isImmigrationTo "PL" plToDe
/- A 9-month seasonal stay is not migration. -/
#guard !isImmigrationTo "ES" ⟨"MA", "ES", 9⟩
/- Exactly 12 months suffices ("at least 12 months"). -/
#guard isImmigrationTo "ES" ⟨"MA", "ES", 12⟩

/-! ## Consistency of monthly asylum data -/

def january : List Applicant :=
  [⟨true, false, false⟩, ⟨true, true, false⟩, ⟨false, false, true⟩, ⟨false, false, false⟩]
#guard january.countP (·.firstTime) == 2
#guard january.countP (·.subsequent) == 1
#guard january.countP (·.firstTime) + january.countP (·.subsequent) ≤ january.length

/-! ## Art. 7(3) -/

#guard (Departure.returnAfterOrder true false).countedIn == .returned
#guard Departure.dublinTransfer.countedIn == .dublinTransfers

/-! ## Art. 10: implementing acts -/

/- Disaggregations for annual 2028 data: adopted by 30 June 2027 at the latest. -/
#guard implementingActLatest (.year 2028) == ⟨2027, 6, 30⟩
/- For the first quarter of 2027: by 30 September 2026. -/
#guard implementingActLatest (.quarter 2027 1) == ⟨2026, 9, 30⟩
/- For January 2027 monthly data: by 31 July 2026. -/
#guard implementingActLatest (.month 2027 1) == ⟨2026, 7, 31⟩

/-! ## Art. 11a: derogations -/

#guard decide (Derogation.Valid ⟨36, 24⟩)
#guard !decide (Derogation.Valid ⟨48, 0⟩)
#guard !decide (Derogation.Valid ⟨36, 36⟩)
/- A derogation ending 31 August 2026: extension request by 28 February 2026. -/
#guard furtherRequestDeadline ⟨2026, 8, 31⟩ == ⟨2026, 2, 28⟩
/- Regulation 2020/851 entered into force on 12 July 2020; three months later is 12 October,
    while Art. 11a(3) fixes 13 October 2020 (the fixed date governs). -/
#guard firstRequestDeadline ⟨2020, 7, 12⟩ == ⟨2020, 10, 12⟩
#guard requestDeadline2020 == ⟨2020, 10, 13⟩

/-! ## Reports -/

#guard report 0 == ⟨2012, 8, 20⟩
/- Next Art. 12 report after 10 December 2026: 20 August 2027. -/
#guard report 5 == ⟨2027, 8, 20⟩
#guard decide (report 4 < ⟨2026, 12, 10⟩) && decide ((⟨2026, 12, 10⟩ : Date) < report 5)
/- Pilot study progress reports: 2022, 2024, 2026, next 13 July 2028. -/
#guard pilotReport 2 == ⟨2026, 7, 13⟩
#guard pilotReport 3 == ⟨2028, 7, 13⟩

/-! ## 2028: deletion of Art. 3 -/

#guard art3Owed .deadline 2026
#guard !art3Owed .deadline 2027
#guard art3Owed .period 2027
#guard !art3Owed .period 2028
#guard !art3Owed .period 2007
#guard coveredBy2458 .usualResidents 2027
#guard !coveredBy2458 .immigrants 2027
#guard coveredBy2458 .immigrants 2028
/- Asylum data are not affected by Regulation 2025/2458. -/
#guard !coveredBy2458 .applicants 2030
#guard reg2458DeadlineMonths .immigrants == some 6

end EuLaw.Statistics.Migration.Tests
