import EuLawLean.Climate.CarbonStorage

/-!
# Tests for Directive 2009/31/EC (CCS Directive)

Figures are those of the Directive. Projects, sites, costs and dates are illustrative, not data on
real storage sites.
-/

namespace EuLaw.Climate.CarbonStorageTests

open EuLaw.Time
open EuLaw.Climate.CarbonStorage

-- Art. 2: scope and prohibitions.
def pilot : Project := { area := .territory, intendedTonnes := 60000, research := true }
def bigPilot : Project := { area := .territory, intendedTonnes := 100000, research := true }
def offshore : Project := { area := .continentalShelf, intendedTonnes := 40000000, research := false }
def straddling : Project := { offshore with complexBeyondArea := true }
def oceanRelease : Project := { area := .exclusiveEconomicZone, intendedTonnes := 50000, research := true, waterColumn := true }
def abroad : Project := { area := .outside, intendedTonnes := 1000000, research := false }
#guard pilot.inScope == false
#guard pilot.prohibited == false
#guard bigPilot.inScope == true
#guard offshore.inScope == true
#guard offshore.prohibited == false
#guard straddling.prohibited == true
#guard oceanRelease.prohibited == true
#guard oceanRelease.inScope == false
#guard abroad.inScope == false

-- Art. 4(4): site selection.
#guard SiteAssessment.selectable ⟨true, true, false, false⟩ == true
#guard SiteAssessment.selectable ⟨true, true, true, false⟩ == false
#guard SiteAssessment.selectable ⟨false, true, false, false⟩ == false

-- Art. 5: exploration permit of company 7 from 1 March 2026 to 28 February 2029.
def expl : ExplorationPermit := ⟨7, ⟨2026, 3, 1⟩, ⟨2029, 2, 28⟩⟩
#guard expl.mayExplore 7 ⟨2027, 5, 10⟩ == true
#guard expl.mayExplore 8 ⟨2027, 5, 10⟩ == false
#guard expl.mayExplore 7 ⟨2029, 3, 1⟩ == false
#guard (expl.extend ⟨2030, 2, 28⟩ true true).validUntil == ⟨2030, 2, 28⟩
#guard (expl.extend ⟨2030, 2, 28⟩ true false).validUntil == ⟨2029, 2, 28⟩
#guard (expl.extend ⟨2030, 2, 28⟩ false true).validUntil == ⟨2029, 2, 28⟩

-- Art. 6(3): priority of the explorer.
#guard hasPriority expl 7 true true ⟨2028, 11, 30⟩ == true
#guard hasPriority expl 7 true true ⟨2029, 4, 1⟩ == false
#guard hasPriority expl 7 false true ⟨2028, 11, 30⟩ == false
#guard hasPriority expl 9 true true ⟨2028, 11, 30⟩ == false
#guard singleOperator [7] == true
#guard singleOperator [7, 9] == false

-- Art. 7 and Art. 39(3): application content.
def fullApp : List ApplicationItem := [.nameAndAddress, .technicalCompetence, .characterisation, .quantitiesAndStreams, .irregularityPrevention, .monitoringPlan, .correctiveMeasuresPlan, .provisionalPostClosurePlan, .eiaInformation, .financialSecurityProof]
def noCharacterisation : List ApplicationItem := fullApp.erase .characterisation
#guard applicationComplete false fullApp == true
#guard applicationComplete false noCharacterisation == false
#guard applicationComplete true noCharacterisation == true
#guard applicationComplete false (fullApp.erase .financialSecurityProof) == false

-- Art. 9: permit content.
#guard permitComplete permitItems == true
#guard permitComplete (permitItems.erase .financialSecurity) == false

-- Art. 10: draft permit sent to the Commission on Monday 2 March 2026 (no holidays given).
def review : CommissionReview := { received := ⟨2025, 12, 1⟩, draftSubmitted := ⟨2026, 3, 2⟩ }
#guard Date.ofDays (review.opinionDeadline []) == ⟨2026, 7, 2⟩
#guard Date.ofDays (review.noticeDeadline []) == ⟨2026, 4, 2⟩
#guard Date.ofDays (review.fileDeadline []) == ⟨2026, 1, 1⟩
#guard Date.ofDays (review.fileDeadline [⟨2026, 1, 1⟩]) == ⟨2026, 1, 2⟩
#guard review.windowClosed [] ⟨2026, 6, 1⟩ == false
#guard review.windowClosed [] ⟨2026, 7, 3⟩ == true
#guard { review with opinion := some ⟨2026, 5, 15⟩ }.windowClosed [] ⟨2026, 6, 1⟩ == true
#guard { review with noOpinionNotice := some ⟨2026, 3, 20⟩ }.windowClosed [] ⟨2026, 3, 25⟩ == true

-- Art. 8: issuing the permit.
def okConditions : PermitConditions := ⟨true, true, true⟩
#guard mayIssuePermit [] okConditions review false ⟨2026, 6, 1⟩ == false
#guard mayIssuePermit [] okConditions review false ⟨2026, 7, 3⟩ == true
#guard mayIssuePermit [] okConditions review true ⟨2026, 6, 1⟩ == true
#guard mayIssuePermit [] { okConditions with pressureCompatible := false } review false ⟨2026, 7, 3⟩ == false

-- Art. 11(3): review of a permit issued on 15 September 2026.
#guard periodicReviewDate ⟨2026, 9, 15⟩ 0 == ⟨2031, 9, 15⟩
#guard periodicReviewDate ⟨2026, 9, 15⟩ 1 == ⟨2041, 9, 15⟩
#guard (List.range 26).filter periodicReviewDue == [5, 15, 25]
#guard reviewRequired { leakage := true } 2 == true
#guard reviewRequired {} 2 == false
#guard reviewRequired {} 15 == true

-- Art. 12: CO2 streams.
def cleanStream : CO2Stream := { overwhelminglyCO2 := true, addedForDisposal := false, onlyIncidentalOrTrace := true }
#guard mayAccept cleanStream true true == true
#guard mayAccept cleanStream true false == false
#guard mayAccept { cleanStream with addedForDisposal := true } true true == false
#guard mayAccept { cleanStream with harmsIntegrity := true } true true == false
#guard mayAccept { cleanStream with overwhelminglyCO2 := false } true true == false

-- Arts. 13 to 15: monitoring plan, reports, inspections.
#guard monitoringPlanUpdateDue ⟨2026, 9, 15⟩ == ⟨2031, 9, 15⟩
#guard reportingFrequencyLawful 12 == true
#guard reportingFrequencyLawful 6 == true
#guard reportingFrequencyLawful 18 == false
#guard routineInspectionInterval none false == some 12
#guard routineInspectionInterval (some 2) false == some 12
#guard routineInspectionInterval (some 3) false == some 60
#guard routineInspectionInterval (some 25) true == none
-- Inspection on Friday 4 September 2026: report public by Wednesday 4 November 2026.
#guard Date.ofDays (inspectionReportDeadline [] ⟨2026, 9, 4⟩) == ⟨2026, 11, 4⟩

-- Arts. 11(4), 16 to 19: responsibility and financial security.
#guard responsible .operating == .operator
#guard responsible .withdrawn == .competentAuthority
#guard responsible .closedByOperator == .operator
#guard responsible .closedAfterWithdrawal == .competentAuthority
#guard responsible .transferred == .competentAuthority
#guard costsRecoverable .transferred true == true
#guard costsRecoverable .transferred false == false
#guard costsRecoverable .withdrawn false == true
#guard securityRequired .closedByOperator == true
#guard securityRequired .transferred == false
#guard mayStartInjection true false == false
#guard correctiveMeasuresBy false == .competentAuthority
#guard ClosureGround.phase .operatorRequest == .closedByOperator
#guard ClosureGround.phase .afterWithdrawal == .closedAfterWithdrawal

-- Leakage of 12 000 t of CO2 and the ETS.
#guard leakageSurrender .closedByOperator 12000 == (.operator, 12000)
#guard leakageSurrender .transferred 12000 == (.competentAuthority, 12000)
-- Capture plant: 1 000 000 t verified, 800 000 t sent for storage; 800 000 t later leak.
#guard ({ verified := 1000000, stored := 800000 } : Compliance.Report).obligation == 200000
#guard ({ verified := 1000000, stored := 800000 } : Compliance.Report).obligation + (leakageReport 800000).obligation == 1000000
-- Penalty of EUR 100 per tonne (10 000 cents) if the 12 000 t are not covered.
#guard Compliance.penalty 10000 (leakageReport 12000).obligation 0 == 120000000

-- Art. 17: closure.
#guard Closure.lawful { ground := .operatorRequest, authorised := true, definitivePlanApproved := true } == true
#guard Closure.lawful { ground := .operatorRequest, authorised := true } == false
#guard Closure.lawful { ground := .afterWithdrawal, permitWithdrawn := true } == true
#guard Closure.lawful { ground := .permitConditionsMet, definitivePlanApproved := true } == false

-- Art. 20: EUR 400 000 a year (40 000 000 cents) of monitoring: at least EUR 12 million.
#guard anticipatedMonitoringCost (fun _ => 40000000) == 1200000000
#guard anticipatedMonitoringCost (fun y => if y < 10 then 60000000 else 30000000) == 1200000000
#guard contributionSufficient 1200000000 (fun _ => 40000000) == true
#guard contributionSufficient 1199999999 (fun _ => 40000000) == false

-- Art. 18: closure on 1 January 2030 under Art. 17(1)(a), minimum period of 20 years.
def site : TransferCase := { ground := .permitConditionsMet, closure := ⟨2030, 1, 1⟩, minimumYears := 20, containment := true, contribution := 1200000000, monitoringCost30 := 1200000000, sealedAndRemoved := true }
#guard site.transferred ⟨2050, 1, 1⟩ == false
#guard site.transferred ⟨2050, 1, 2⟩ == true
#guard site.draftConditionsMet ⟨2050, 1, 2⟩ == true
#guard { site with contribution := 1000000000 }.transferred ⟨2060, 1, 1⟩ == false
#guard { site with sealedAndRemoved := false }.draftConditionsMet ⟨2060, 1, 1⟩ == true
#guard { site with sealedAndRemoved := false }.transferred ⟨2060, 1, 1⟩ == false
#guard { site with containment := false }.transferred ⟨2080, 1, 1⟩ == false
-- A 15-year period is unlawful unless the authority is convinced earlier.
#guard { site with minimumYears := 15 }.transferred ⟨2046, 1, 1⟩ == false
#guard { site with minimumYears := 15, convincedEarly := true }.transferred ⟨2046, 1, 1⟩ == true
#guard { site with minimumYears := 15, convincedEarly := true }.transferred ⟨2045, 1, 1⟩ == false
-- Closure on 29 February 2032: the 20 years end on 29 February 2052.
#guard { site with closure := ⟨2032, 2, 29⟩ }.transferred ⟨2052, 2, 29⟩ == false
#guard { site with closure := ⟨2032, 2, 29⟩ }.transferred ⟨2052, 3, 1⟩ == true
-- Art. 18(8): closure after withdrawal, no minimum period or contribution condition.
#guard { site with ground := .afterWithdrawal, contribution := 0 }.transferred ⟨2031, 6, 1⟩ == true
#guard { site with ground := .afterWithdrawal, sealedAndRemoved := false }.transferred ⟨2060, 1, 1⟩ == false

-- Art. 21: third-party access.
#guard refusalLawful .lackOfCapacity true == true
#guard refusalLawful .lackOfCapacity false == false
#guard refusalLawful .other true == false
#guard mustEnhance .lackOfCapacity false true false == true
#guard mustEnhance .lackOfCapacity true false true == false
#guard mustEnhance .incompatibleSpecifications true true false == false

-- Arts. 27 to 29a, 38 to 40: dates.
#guard msReportDeadline 0 == ⟨2011, 6, 30⟩
#guard msReportDeadline 4 == ⟨2027, 6, 30⟩
#guard questionnaireInTime ⟨2026, 12, 30⟩ 4 == true
#guard questionnaireInTime ⟨2027, 1, 15⟩ 4 == false
#guard delegationEnd 0 == ⟨2023, 7, 4⟩
#guard delegationEnd 1 == ⟨2028, 7, 4⟩
#guard delegationReportInTime ⟨2027, 10, 1⟩ 1 == true
#guard delegationReportInTime ⟨2027, 11, 1⟩ 1 == false
#guard oppositionInTime ⟨2028, 4, 4⟩ 1 == true
#guard oppositionInTime ⟨2028, 4, 5⟩ 1 == false
#guard objectionPeriodMonths true == 4
#guard isExistingSite true none none == true
#guard isExistingSite false (some ⟨2008, 11, 1⟩) (some ⟨2010, 3, 1⟩) == true
#guard isExistingSite false (some ⟨2008, 11, 1⟩) (some ⟨2010, 7, 1⟩) == false
#guard isExistingSite false (some ⟨2009, 7, 1⟩) (some ⟨2010, 3, 1⟩) == false
#guard notApplicableToExisting.contains "10"
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2009, 6, 25⟩

end EuLaw.Climate.CarbonStorageTests
