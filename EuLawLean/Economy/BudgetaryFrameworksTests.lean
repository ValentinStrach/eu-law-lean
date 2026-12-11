import EuLawLean.Economy.BudgetaryFrameworks

/-!
# Budgetary Frameworks Directive (Council Directive 2011/85/EU): tests

Concrete checks of all eighteen articles in force (02011L0085-20240430) using stylised
Member State budgetary frameworks, quarterly fiscal data, forecast bias histories, IFI
comply-or-explain deadlines, medium-term plans, transparency disclosures, and review dates.
-/

namespace EuLaw.Economy.BudgetaryFrameworks.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Economy.BudgetaryFrameworks

/-! ## Art. 1, Art. 2 and Art. 3: Scope, definitions, accounting and quarterly data -/

#guard appliesToAllMemberStates
#guard allSubSectors.length == 4
#guard allFrameworkComponents.length == 8

#guard satisfiesArt3_1 ⟨true, true, true, true⟩
#guard !satisfiesArt3_1 ⟨true, true, true, false⟩

#guard quarterEndDate 2026 .q1 == ⟨2026, 3, 31⟩
#guard followingQuarterEnd 2026 .q1 == ⟨2026, 6, 30⟩
#guard followingQuarterEnd 2026 .q4 == ⟨2027, 3, 31⟩

-- Integrated harmonised accrual accounting waives separate quarterly deficit publication,
-- whereas quarterly debt publication is never waived.
#guard satisfiesArt3_2 ⟨true, true, false, true, false⟩
#guard satisfiesArt3_2 ⟨false, true, true, false, true⟩
#guard !satisfiesArt3_2 ⟨false, true, false, true, false⟩
#guard !satisfiesArt3_2 ⟨true, false, true, true, false⟩
#guard eurostatGFSTables == [25, 27, 28]
#guard eurostatPublicationMonths == 3

/-! ## Art. 4: Macrofiscal forecasts and ex-post evaluation -/

#guard scenarioPermitted .mostLikely
#guard scenarioPermitted .morePrudent
#guard !scenarioPermitted .optimistic

#guard satisfiesArt4_1_5 ⟨true, .morePrudent, true, true, true, true, 1⟩
#guard !satisfiesArt4_1_5 ⟨true, .optimistic, true, true, true, true, 1⟩
#guard !satisfiesArt4_1_5 ⟨true, .mostLikely, true, true, true, true, 0⟩
#guard commissionForecastDuties true true

#guard maxConsecutiveTrue [true, true, true, false, true, true, true] == 3
#guard !hasSignificantFourYearBias [true, true, true, false, true, true, true]
#guard maxConsecutiveTrue [false, true, true, true, true] == 4
#guard hasSignificantFourYearBias [false, true, true, true, true]

-- Self-evaluation (producerId == evaluatorId) fails; 4 consecutive biased years require public action.
#guard !satisfiesArt4_6 ⟨1, 1, true, true, true, [], false, false⟩
#guard satisfiesArt4_6 ⟨1, 2, true, true, true, [true, true, true, false], false, false⟩
#guard !satisfiesArt4_6 ⟨1, 2, true, true, true, [true, true, true, true], false, false⟩
#guard !satisfiesArt4_6 ⟨1, 2, true, true, true, [true, true, true, true], true, false⟩
#guard satisfiesArt4_6 ⟨1, 2, true, true, true, [true, true, true, true], true, true⟩

/-! ## Arts. 5, 6 and 7: Numerical fiscal rules -/

-- Deficit 2.8 % of GDP (280 bp) and debt 58.5 % of GDP (5850 bp) respect Protocol No 12 values.
#guard respectsProtocol12ReferenceValues 280 5850
#guard !respectsProtocol12ReferenceValues 320 5850
#guard !respectsProtocol12ReferenceValues 250 6100
#guard satisfiesArt5 ⟨true, true, true, true⟩

#guard satisfiesArt6 ⟨true, true, true, false, false⟩
#guard satisfiesArt6 ⟨true, true, true, true, true⟩
#guard !satisfiesArt6 ⟨true, true, true, true, false⟩
#guard annualBudgetConsistentWithFiscalRules true

/-! ## Art. 8a: Independent fiscal institutions and comply-or-explain -/

#guard allIFITasks.length == 5
#guard triggersComplyOrExplain .macroForecasts
#guard triggersComplyOrExplain .monitorFiscalRules
#guard triggersComplyOrExplain .governanceRegTasks
#guard triggersComplyOrExplain .assessBudgetaryFramework
#guard !triggersComplyOrExplain .parliamentaryHearings

#guard !ifiCountValid 0
#guard ifiCountValid 1
#guard ifiCountValid 3
#guard satisfiesArt8a_1_to_4 ⟨true, true, true, true, true, true, true⟩

-- Two-month comply-or-explain deadlines via Regulation 1182/71:
-- Issued 30 April 2026 -> 30 June 2026 (Tuesday).
#guard Date.weekday ⟨2026, 6, 30⟩ == .tuesday
#guard complyOrExplainDeadline [] ⟨2026, 4, 30⟩ == ⟨2026, 6, 30⟩
-- Issued 31 May 2026 -> clamped to 31 July 2026 (Friday).
#guard Date.weekday ⟨2026, 7, 31⟩ == .friday
#guard complyOrExplainDeadline [] ⟨2026, 5, 31⟩ == ⟨2026, 7, 31⟩
-- Issued 1 June 2026 -> 1 August 2026 is Saturday, rolls over to Monday 3 August 2026.
#guard Date.weekday ⟨2026, 8, 1⟩ == .saturday
#guard complyOrExplainDeadline [] ⟨2026, 6, 1⟩ == ⟨2026, 8, 3⟩
-- Public holiday on 3 August 2026 pushes deadline to Tuesday 4 August 2026.
#guard complyOrExplainDeadline [⟨2026, 8, 3⟩] ⟨2026, 6, 1⟩ == ⟨2026, 8, 4⟩

-- Comply-or-explain check on a June 1 assessment:
#guard satisfiesArt8a_6 [] ⟨.monitorFiscalRules, ⟨2026, 6, 1⟩, true, false, none⟩
#guard satisfiesArt8a_6 [] ⟨.monitorFiscalRules, ⟨2026, 6, 1⟩, false, true, some ⟨2026, 8, 3⟩⟩
#guard !satisfiesArt8a_6 [] ⟨.monitorFiscalRules, ⟨2026, 6, 1⟩, false, true, some ⟨2026, 8, 4⟩⟩
#guard !satisfiesArt8a_6 [] ⟨.monitorFiscalRules, ⟨2026, 6, 1⟩, false, false, some ⟨2026, 8, 3⟩⟩
#guard satisfiesArt8a_6 [] ⟨.parliamentaryHearings, ⟨2026, 6, 1⟩, false, false, none⟩

/-! ## Arts. 9, 10 and 11: Medium-term budgetary frameworks -/

#guard minPlanningHorizonYears == 3
#guard !horizonCompliant 2
#guard horizonCompliant 3
#guard horizonCompliant 5
#guard satisfiesArt9 ⟨4, true, true, true, true⟩
#guard !satisfiesArt9 ⟨2, true, true, true, true⟩

#guard satisfiesArt10 ⟨true, false⟩
#guard satisfiesArt10 ⟨false, true⟩
#guard !satisfiesArt10 ⟨false, false⟩

#guard satisfiesArt11 ⟨false, false, false⟩
#guard satisfiesArt11 ⟨true, true, true⟩
#guard !satisfiesArt11 ⟨false, true, true⟩
#guard !satisfiesArt11 ⟨true, true, false⟩

/-! ## Arts. 12 to 18: Transparency, reporting, review and entry into force -/

#guard satisfiesArt12 ⟨true, true, true⟩
#guard satisfiesArt13 ⟨true, true⟩
#guard satisfiesArt14 ⟨true, true, true, true, true⟩
#guard !satisfiesArt14 ⟨true, false, true, true, true⟩

#guard originalInterimReportDeadline == ⟨2012, 12, 14⟩
#guard originalTranspositionDeadline == ⟨2013, 12, 31⟩
#guard amend2024InterimReportDeadline == ⟨2025, 6, 30⟩
#guard amend2024TranspositionDeadline == ⟨2025, 12, 31⟩
#guard satisfiesArt15 ⟨true, true, true⟩

#guard stateOfPlayReportDate 0 == ⟨2025, 12, 31⟩
#guard stateOfPlayReportDate 1 == ⟨2030, 12, 31⟩
#guard effectivenessReviewDate 0 == ⟨2030, 12, 31⟩
#guard effectivenessReviewDate 1 == ⟨2035, 12, 31⟩

example : entryIntoForceDate = ⟨2011, 12, 13⟩ := by decide
example : amend2024EntryIntoForceDate = ⟨2024, 4, 30⟩ := by decide
#guard addressedToMemberStates

end EuLaw.Economy.BudgetaryFrameworks.Tests
