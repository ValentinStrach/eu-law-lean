import EuLawLean.Economy.FiscalRules

/-!
# EU fiscal rules and macroeconomic imbalances: tests

Worked cases for `FiscalRules.lean`. Ratios in basis points of GDP; scoreboard values in tenths
of a percent. Dates checked against the calendar.
-/

namespace EuLaw.Economy.FiscalRulesTests

open EuLaw.Time EuLaw.Economy.FiscalRules

/-! ## Regulation 2024/1263 -/

-- Art. 5: debt 55 %, deficit 3.1 %: reference trajectory; at exactly 3 %: technical information.
#guard needsReferenceTrajectory 5500 310
#guard !needsReferenceTrajectory 5500 300
#guard technicalInformationOnRequest 5500 300
#guard needsReferenceTrajectory 6100 100

-- Art. 2(6), Art. 14: plan and adjustment period lengths.
#guard planYears .fiveYears == 5
#guard adjustmentYears 3 == 7
#guard adjustmentYears 5 == 7

-- Art. 7(1): 1 pp above 90 %, 0.5 pp between 60 % and 90 %.
#guard minDebtDecline 13500 == 100
#guard minDebtDecline 9000 == 50
#guard minDebtDecline 6000 == 0

-- Art. 7(2): trajectory from 2025, EDP projected abrogated in 2026: average from 2026.
#guard safeguardBaseYear 2025 (some 2026) == 2026
#guard safeguardBaseYear 2025 none == 2024

-- A high-debt path falling only 1 pp in four years fails the safeguard.
#guard !debtSafeguardMet [13500, 13600, 13700, 13650, 13400]
-- 95 % to 88 %: required 1 + 1 + 1 + 0.5 = 3.5 pp (the last year starts below 90 %), met.
#guard requiredDecline [9500, 9300, 9100, 8950, 8800] == 350
#guard debtSafeguardMet [9500, 9300, 9100, 8950, 8800]
-- 92 % to 90 %: 2 pp against 4 pp required (every year starts above 90 %): not met.
#guard requiredDecline [9200, 9150, 9100, 9050, 9000] == 400
#guard !debtSafeguardMet [9200, 9150, 9100, 9050, 9000]

-- Art. 8: structural deficit 3.5 %: 0.4 pp a year, 0.25 pp if extended; 1.7 %: only 0.2 pp left.
#guard resilienceImprovement false 350 == 40
#guard resilienceImprovement true 350 == 25
#guard resilienceImprovement false 170 == 20
#guard resilienceImprovement false 150 == 0

-- Art. 36: first plans.
#guard firstPlanDeadline == ⟨2024, 9, 20⟩
-- Art. 16(1): plan submitted 20 September 2024: assessment by 1 November 2024; two more weeks
-- by agreement: 15 November; a longer agreed extension is cut to two weeks.
#guard assessmentDeadline ⟨2024, 9, 20⟩ 0 == ⟨2024, 11, 1⟩
#guard assessmentDeadline ⟨2024, 9, 20⟩ 2 == ⟨2024, 11, 15⟩
#guard assessmentDeadline ⟨2024, 9, 20⟩ 5 == ⟨2024, 11, 15⟩
-- Art. 17(1): six weeks.
#guard councilEndorsementDeadline ⟨2024, 11, 26⟩ == ⟨2025, 1, 7⟩
-- Art. 19(a): one month, plus one by agreement.
#guard revisedPlanDeadline ⟨2025, 1, 21⟩ false == ⟨2025, 2, 21⟩
#guard revisedPlanDeadline ⟨2025, 1, 21⟩ true == ⟨2025, 3, 21⟩
-- Art. 15(1): plan ending 31 December 2028.
#guard revisionRequestInTime ⟨2028, 12, 31⟩ ⟨2027, 12, 31⟩
#guard !revisionRequestInTime ⟨2028, 12, 31⟩ ⟨2028, 1, 1⟩
-- Art. 11(1) and Art. 21(1).
#guard planSubmissionDeadline 2028 == ⟨2028, 4, 30⟩
#guard progressReportDeadline 2027 == ⟨2027, 4, 30⟩
#guard !ifiOpinionsMandatory ⟨2032, 4, 30⟩
#guard ifiOpinionsMandatory ⟨2032, 5, 1⟩
-- Art. 32(1).
#guard !mustSubmitPlan true

-- Art. 22: debit 0.2, a year under an escape clause (not recorded), credit 0.1: balance 0.1 %.
#guard controlBalance [⟨20, false⟩, ⟨50, true⟩, ⟨-10, false⟩] == 10

-- Art. 26, defence: increase of 0.8 % allowed; 2 % capped at 1.5 %; nothing in 2029.
#guard defenceDeviationAllowed 2026 80 == 80
#guard defenceDeviationAllowed 2026 200 == 150
#guard defenceDeviationAllowed 2029 100 == 0
#guard defenceDeviationAllowed 2025 (-10) == 0

-- Arts. 25 and 26: four weeks; extensions of one year at most.
#guard escapeClauseDecisionDeadline ⟨2025, 6, 4⟩ == ⟨2025, 7, 2⟩
#guard extensionYears 2 == 1
-- Art. 35: second report.
#guard reviewDeadline 1 == ⟨2035, 12, 31⟩

/-! ## Regulation 1467/97 -/

-- Art. 2(1).
#guard exceptionalAndTemporary false true 280
#guard !exceptionalAndTemporary false false 280
#guard !exceptionalAndTemporary true false 320

-- Art. 2(2): debt 80 %, annual deviation 0.35 %: report; 0.2 % a year, 0.5 % cumulated: no;
-- close to balance: no report.
#guard debtReportTrigger 8000 false 35 20
#guard !debtReportTrigger 8000 false 20 50
#guard debtReportTrigger 8000 false 20 70
#guard !debtReportTrigger 8000 true 50 90

-- Art. 2(4): deficit criterion, debt 100 %, deficit not close or not temporary: factors ignored.
#guard !relevantFactorsConsidered .deficit 10000 true false
#guard relevantFactorsConsidered .deficit 10000 true true
#guard relevantFactorsConsidered .debt 10000 false false

-- Art. 3(1) and (3): 2024 spring round. Commission reports of 19 June 2024, EFC by 3 July;
-- the Council's decisions of 26 July 2024 opening seven procedures were within the four months
-- following 1 April 2024.
#guard efcOpinionDeadline ⟨2024, 6, 19⟩ == ⟨2024, 7, 3⟩
#guard existenceDecisionDeadline (reportingDate 2024 true) == ⟨2024, 8, 1⟩
#guard decide ((⟨2024, 7, 26⟩ : Date) ≤ existenceDecisionDeadline (reportingDate 2024 true))

-- Art. 3(4).
#guard effectiveActionMonths false == 6
#guard !effectiveActionDeadlineValid 7
#guard minStructuralAdjustment .deficit 2028 400 0 == 50
#guard minStructuralAdjustment .deficit 2026 400 20 == 30
#guard minStructuralAdjustment .deficit 2026 250 0 == 0
#guard minStructuralAdjustment .debt 2028 400 0 == 0
#guard correctivePathAsDemanding [250, 240, 230] [260, 240, 235]
#guard !correctivePathAsDemanding [250, 245] [260, 240]

-- Arts. 5(1), 6(2), 7, 8.
#guard noticeDeadline ⟨2026, 3, 10⟩ == ⟨2026, 5, 10⟩
#guard sanctionsDeadline ⟨2026, 5, 10⟩ == ⟨2026, 9, 10⟩
#guard sixteenMonthDeadline ⟨2024, 4, 1⟩ 0 == ⟨2025, 8, 1⟩
#guard sixteenMonthDeadline ⟨2024, 4, 1⟩ 30 == ⟨2025, 8, 31⟩
#guard intensifyOrAbrogateDeadline (reportingDate 2026 false) == ⟨2026, 12, 1⟩
#guard revisedCorrectionYear 2027 == 2028

-- Art. 8(3).
#guard mayAbrogate .deficit 280 270 260 false
#guard !mayAbrogate .debt 280 270 260 false
#guard mayAbrogate .debt 280 270 260 true
#guard !mayAbrogate .deficit 280 270 310 true

-- Art. 12: GDP EUR 2 trillion: up to EUR 1 billion per six months, 2 billion a year.
#guard maxFinePerHalfYear 2000000000000 == 1000000000
#guard maxCumulativeFine 2000000000000 2 == 2000000000
#guard reimbursedOnAbrogation 1000000000 == 0

#guard edpReviewDeadline 0 == ⟨2030, 12, 31⟩
#guard transitionalRevision true true

/-! ## Regulation 1176/2011 -/

-- Scoreboard: unit labour costs up 9.5 % over three years cross the euro-area threshold (9 %),
-- not the non-euro one (12 %).
#guard crosses true .nominalUlc 95
#guard !crosses false .nominalUlc 95
-- Current account: -4.5 % and +6.5 % both cross; NIIP -30 % does not.
#guard crosses true .currentAccount (-45)
#guard crosses true .currentAccount 65
#guard !crosses true .niip (-300)
#guard crosses false .reer 110
#guard !crosses true .participation (-1)

/-- A sample Member State: current account surplus 7 %, government debt 140 %, house prices up
10 %, everything else within the thresholds. -/
def sample : Indicator → Int
  | .currentAccount => 70
  | .governmentDebt => 1400
  | .housePrices => 100
  | _ => 0

#guard crossings true sample == 3
#guard inDepthReview true false
#guard availableFollowUp .excessiveImbalances == .excessiveImbalanceProcedure

/-- Runs a sequence of events from a stage. -/
def run (s : EipStage) : List EipEvent → Option EipStage
  | [] => some s
  | e :: es => (step s e).bind (fun s' => run s' es)

#guard run .opened [.submitPlan, .planSufficient, .actionTaken, .noLongerExcessive] == some .closed
#guard run .opened [.submitPlan, .planInsufficient, .submitPlan, .planSufficient] == some .endorsed
#guard run .opened [.submitPlan, .planSufficient, .actionNotTaken, .actionTaken] == some .abeyance
#guard run .opened [.planSufficient] == none

-- Arts. 8(2) and 10(4).
#guard capAssessmentDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩
#guard !nonComplianceDeemedAdopted ⟨2026, 3, 2⟩ (some ⟨2026, 3, 12⟩)
#guard nonComplianceDeemedAdopted ⟨2026, 3, 2⟩ (some ⟨2026, 3, 13⟩)
#guard nonComplianceDeemedAdopted ⟨2026, 3, 2⟩ none

-- Art. 16 and 17.
#guard mipReviewDeadline 2 == ⟨2024, 12, 14⟩
#guard mipEntryIntoForce == ⟨2011, 12, 13⟩

end EuLaw.Economy.FiscalRulesTests
