import EuLawLean.Energy.ElectricityCybersecurity

/-!
# Tests: network code on cybersecurity of cross-border electricity flows (Regulation 2024/1366)

Worked cases checked at build time. Periods follow Regulation 1182/71 with no public holidays
unless stated. Times of day are minutes from midnight of an arbitrary day. The dates of the
methodology approval, the Union-wide report and the notifications are hypothetical: the
Regulation fixes only longstops.
-/

namespace EuLaw.Energy.ElectricityCybersecurityTests

open EuLaw.Time EuLaw.Energy.ElectricityCybersecurity
open EuLaw.Institutions (Vote Ballot)

/-! ## Entry into force and fixed dates (Arts. 4, 14, 18, 24, 48, 49) -/

-- Art. 49: published Friday 24 May 2024, in force Thursday 13 June 2024.
#guard entryIntoForce == ⟨2024, 6, 13⟩
#guard Institutions.OfficialJournal.entryIntoForce publication none == entryIntoForce
-- Art. 4(1): 13 December 2024 is six months after the entry into force.
#guard entryIntoForce.addMonths 6 == competentAuthorityDeadline
-- Art. 14(1): 18 months end on Saturday 13 December 2025, moved to Monday 15 December.
#guard Date.ofDays (thirdCountryAgreementDeadline []) == ⟨2025, 12, 15⟩
-- Art. 12(2): first ACER report three years on, Sunday 13 June 2027 moved to Monday 14 June.
#guard Date.ofDays (acerReportDue [] 0) == ⟨2027, 6, 14⟩
-- Art. 48(3): ECII received Monday 14 October 2024; four months would end on 14 February 2025,
-- after the longstop, so the list is due on 13 February 2025.
#guard Date.ofDays (provisionalListDeadline [] ⟨2024, 10, 14⟩) == ⟨2025, 2, 13⟩
-- An ECII received on 1 October 2024 gives the earlier date of 3 February 2025 (1 February is a
-- Saturday).
#guard Date.ofDays (provisionalListDeadline [] ⟨2024, 10, 1⟩) == ⟨2025, 2, 3⟩

/-! ## Processes, entities and controls (Arts. 2, 3, 24, 26, 28) -/

/-- Illustrative thresholds: high-impact above 40, critical-impact above 70. -/
def thr : Thresholds := ⟨40, 70⟩

#guard classify thr 40 == .low
#guard classify thr 41 == .high
#guard classify thr 70 == .high
#guard classify thr 71 == .critical

/-- A TSO-owned generator portfolio: one critical-impact SCADA process, one high-impact
    scheduling process and one office process. -/
def utility : Entity :=
  { kind := .electricityUndertaking, processEcii := [85, 55, 10], identified := true }

#guard utility.processClass thr == .critical
#guard utility.inScope thr
-- Art. 2(1): the same entity before its Art. 24 identification is outside the scope.
#guard !({ utility with identified := false }).inScope thr
-- Art. 2(3), 24(2): a non-EU cloud provider identified as a critical ICT service provider and
-- serving Union entities is in scope; one that serves no Union entity is not.
/-- A cloud provider established outside the Union with one high-impact process. -/
def cloud : Entity :=
  { kind := .criticalIctProvider, established := false, processEcii := [60], identified := true }
#guard cloud.inScope thr
#guard cloud.impact thr == .high
#guard !({ cloud with servesUnion := false }).inScope thr

-- Art. 24(3), (4): 2 000 small aggregators of heat pumps, each with ECII 5, aggregated ECII 75.
#guard additionalIdentificationPermitted thr true 75
#guard groupProcessClass thr 75 == .critical
#guard !additionalIdentificationPermitted thr false 75
#guard !additionalIdentificationPermitted thr true 30

-- Art. 26(4)(c)(iii), 28(2), (3): a historian server used by a critical and a high process.
#guard assetClass [.high, .critical] == .critical
#guard requiredControls (assetClass [.high, .critical]) == some .advanced
#guard requiredControls (assetClass [.high, .low]) == some .minimum
#guard requiredControls (assetClass [.low]) == none

-- Art. 2(1)(a), (b), (h), (j) and NIS2 Annex I.
#guard nis2Type .nemo == some (.annexI .energy)
#guard nis2Type .managedSecurityProvider == some (.annexI .ictServiceManagement)
#guard nis2Type .entsoE == none

/-! ## Approval procedure and TSO voting (Arts. 6 to 9) -/

#guard Instrument.regionalPlan.approver == .regionCompetentAuthorities
#guard Instrument.controls.approver == .allCompetentAuthorities

-- Art. 8(5): received by the first authority on 13 March 2025 and by the last on 20 March 2025;
-- six months end on Saturday 20 September 2025, moved to Monday 22 September.
#guard Date.ofDays (decisionDeadline [] ⟨2025, 3, 13⟩ [⟨2025, 3, 20⟩]) == ⟨2025, 9, 22⟩
-- Art. 8(3): ACER opinion within six months (15 September 2025, 13 September being a Saturday).
#guard Date.ofDays (acerOpinionDeadline [] ⟨2025, 3, 13⟩) == ⟨2025, 9, 15⟩
-- Art. 6(5): EU DSO entity opinion on 20 February for a 13 March deadline is in time; on
-- 24 February it is late (only 17 days before).
#guard dsoOpinionInTime ⟨2025, 2, 20⟩ ⟨2025, 3, 13⟩
#guard !dsoOpinionInTime ⟨2025, 2, 24⟩ ⟨2025, 3, 13⟩
-- Art. 9(1): a consultation from 1 to 31 March is short by one day; to 1 April it is enough.
#guard !consultationLongEnough ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩
#guard consultationLongEnough ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩

/-- A region of six Member States (populations in millions, illustrative). -/
def region6 (first second : Vote) : Ballot :=
  [(83, first), (68, second), (17, .inFavour), (11, .inFavour), (9, .inFavour), (1, .inFavour)]

-- Art. 7(3), (4): the two largest against: 4 of 6 (67 %) is below 72 %, but the two have
-- 151 of 189 million and block. One large State against: 5 of 6 and 106 of 189 (56 %): below
-- 65 % of the population, and one State alone is no blocking minority (it needs a second).
#guard !regionalPlanDecision (region6 .against .against)
#guard regionalPlanDecision (region6 .against .inFavour)
-- Art. 7(3): a region of four Member States needs consensus.
#guard !regionalPlanDecision [(83, .inFavour), (17, .inFavour), (11, .inFavour), (9, .against)]
#guard regionalPlanDecision [(83, .inFavour), (17, .inFavour), (11, .inFavour), (9, .abstain)]

/-! ## The risk assessment cycle (Arts. 15, 19 to 24, 27, 32) -/

-- Art. 19(1): methodologies approved on 15 September 2025, Union-wide assessment by 15 June 2026,
-- then by 15 June 2029.
#guard Date.ofDays (unionAssessmentDue [] ⟨2025, 9, 15⟩ 0) == ⟨2026, 6, 15⟩
#guard Date.ofDays (unionAssessmentDue [] ⟨2025, 9, 15⟩ 1) == ⟨2029, 6, 15⟩
-- Art. 24(6): Union report notified on 15 January 2027, identification by 15 October 2027;
-- notified on 20 December 2027, nine months would pass the longstop of 13 June 2028.
#guard Date.ofDays (identificationDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 10, 15⟩
#guard Date.ofDays (identificationDeadline [] ⟨2027, 12, 20⟩) == ⟨2028, 6, 13⟩

/-- Notification of the identified entities on Friday 15 October 2027. -/
def notified : Date := ⟨2027, 10, 15⟩

-- Art. 15(1): representative by Monday 17 January 2028 (15 January is a Saturday).
#guard Date.ofDays (milestoneDue [] notified .representative 0) == ⟨2028, 1, 17⟩
-- Art. 27: entity report by Monday 16 October 2028 (15 October is a Sunday).
#guard Date.ofDays (milestoneDue [] notified .entityReport 0) == ⟨2028, 10, 16⟩
-- Art. 20(2): Member State report by Monday 16 July 2029, then 15 July 2032 (a Thursday).
#guard Date.ofDays (milestoneDue [] notified .memberStateReport 0) == ⟨2029, 7, 16⟩
#guard Date.ofDays (milestoneDue [] notified .memberStateReport 1) == ⟨2032, 7, 15⟩
-- Art. 32(1): management system by 15 October 2029.
#guard Date.ofDays (milestoneDue [] notified .managementSystem 0) == ⟨2029, 10, 15⟩
-- Art. 21(2): regional report by 15 April 2030.
#guard Date.ofDays (milestoneDue [] notified .regionalReport 0) == ⟨2030, 4, 15⟩
-- Art. 22(1): mitigation plan by 15 October 2030, before the 2031 longstop.
#guard Date.ofDays (milestoneDue [] notified .mitigationPlan 0) == ⟨2030, 10, 15⟩
-- Art. 23(1): comprehensive report by Monday 17 February 2031.
#guard Date.ofDays (milestoneDue [] notified .comprehensiveReport 0) == ⟨2031, 2, 17⟩
-- Arts. 22(1), 24(6): a notification on the 2028 longstop gives a plan due on the 2031 longstop,
-- Friday 13 June 2031.
#guard Date.ofDays (milestoneDue [] identificationLongstop .mitigationPlan 0) == ⟨2031, 6, 13⟩
-- With a holiday on 13 June 2031 the 36 months would move to 16 June, but the longstop holds.
#guard Date.ofDays (monthsAfter [⟨2031, 6, 13⟩] identificationLongstop 36) == ⟨2031, 6, 16⟩
#guard Date.ofDays (milestoneDue [⟨2031, 6, 13⟩] identificationLongstop .mitigationPlan 0)
  == ⟨2031, 6, 13⟩

-- Art. 15(3), (5): representative in Germany (code 1) and services in Germany and Austria.
#guard jurisdictions (some 1) [1, 2] == [1]
#guard jurisdictions none [1, 2] == [1, 2]
#guard !representativeLocationLawful 3 [1, 2]

/-! ## Controls, derogations and verification (Arts. 25, 29 to 31, 33) -/

-- Arts. 29(1), 33(1), 34(1): first draft Union report submitted on 30 June 2026; proposals by
-- Monday 1 February 2027.
#guard Date.ofDays (controlsProposalDeadline [] ⟨2026, 6, 30⟩) == ⟨2027, 2, 1⟩
-- Art. 29(6): controls approved on 15 March 2027, applied by 15 March 2028.
#guard Date.ofDays (controlsApplicationDeadline [] ⟨2027, 3, 15⟩) == ⟨2028, 3, 15⟩
-- Art. 33(5): controls adopted on 15 March 2027: a tender launched on 14 September 2027 is not
-- caught, one launched on 15 September 2027 is.
#guard !supplyChainControlsApply ⟨2027, 3, 15⟩ ⟨2027, 9, 14⟩
#guard supplyChainControlsApply ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩
#guard procurementVerificationRequired .critical && !procurementVerificationRequired .high
-- Art. 30: legacy RTUs whose replacement costs far exceed benefits, in exceptional
-- circumstances; decision within three months; four years is too long.
#guard DerogationRequest.grantable ⟨true, true, false⟩
#guard DerogationRequest.grantable ⟨false, false, true⟩
#guard !DerogationRequest.grantable ⟨true, false, false⟩
#guard Date.ofDays (derogationDecisionDeadline [] ⟨2028, 1, 10⟩) == ⟨2028, 4, 10⟩
#guard derogationDurationLawful 36 && !derogationDurationLawful 48
-- Art. 31: framework complete on 1 July 2027: first verification by Monday 2 July 2029; first
-- verification ended on 30 June 2029, repeated by 30 June 2032 and 30 June 2035 (a Saturday,
-- moved to Monday 2 July).
#guard Date.ofDays (firstVerificationDeadline [] ⟨2027, 7, 1⟩) == ⟨2029, 7, 2⟩
#guard Date.ofDays (repeatVerificationDue [] ⟨2029, 6, 30⟩ 0) == ⟨2032, 6, 30⟩
#guard Date.ofDays (repeatVerificationDue [] ⟨2029, 6, 30⟩ 1) == ⟨2035, 7, 2⟩
#guard verificationRequired .critical && !verificationRequired .high
-- Art. 25(2)(e): reviewed 11 months ago, full scope 30 months ago: compliant; 13 months: not.
#guard nationalSchemeCadenceOk 11 30
#guard !nationalSchemeCadenceOk 13 30
#guard !nationalSchemeCadenceOk 6 37

/-! ## Reporting (Arts. 37 to 39) -/

#guard reportable .high && reportable .critical && !reportable .scale3
#guard liveResponseCountsAsTest .scale2 true && !liveResponseCountsAsTest .scale1 true
#guard !liveResponseCountsAsTest .critical false

-- Art. 38(3): the entity learns at 10:20 that a ransomware attack is "high": report by 15:00
-- (the hour of awareness does not count). The authority receives it at 14:50 (minute 890):
-- assessment, sharing and dissemination by 15:00 the next day (minute 2340).
#guard entityReportDeadline 620 == 900
#guard authorityDeadline 890 == 2340
-- Art. 37(5): a CSIRT receiving threat indicators at 09:00 disseminates by 14:00.
#guard csirtThreatDeadline 540 == 840
#guard threatReportable true false true false
#guard !threatReportable false true true true
-- Art. 38(8): a NIS2 notification with the required content sent at 14:30 counts; at 15:00 or
-- without the content it does not.
#guard nis2NotificationSatisfies38_3 true 620 870
#guard !nis2NotificationSatisfies38_3 true 620 900
#guard !nis2NotificationSatisfies38_3 false 620 870

/-! ## Crisis, continuity and exercises (Arts. 40, 41, 43, 44) -/

#guard adHocGroupRequired true 2 && !adHocGroupRequired true 1 && !adHocGroupRequired false 3
-- Art. 41(15): a business continuity test on 1 March 2028 with deficiencies: correction by
-- Monday 28 August 2028; corrected on 1 September 2028, the reasons go into the Art. 27 report.
#guard Date.ofDays (deficiencyCorrectionDeadline [] ⟨2028, 3, 1⟩) == ⟨2028, 8, 28⟩
#guard reasonsInReportRequired [] ⟨2028, 3, 1⟩ (some ⟨2028, 9, 1⟩)
#guard !reasonsInReportRequired [] ⟨2028, 3, 1⟩ (some ⟨2028, 8, 28⟩)
#guard continuityTestDue 36 false && continuityTestDue 5 true && !continuityTestDue 20 false
#guard nis2EntityPlanCounts true true true && !nis2EntityPlanCounts true false true
-- Art. 43(1): critical-impact entity notified on 15 October 2027: exercises by 31 December 2028,
-- then 2031.
#guard entityExerciseDue notified 0 == ⟨2028, 12, 31⟩
#guard entityExerciseDue notified 1 == ⟨2031, 12, 31⟩
-- Art. 43(2)(a): a Member State exercise replacing the 2028 one is announced by 30 June 2027.
#guard memberStateExerciseNotice (entityExerciseDue notified 0) == ⟨2027, 6, 30⟩
#guard memberStateExercisePostponed (entityExerciseDue notified 0) == ⟨2029, 12, 31⟩
-- Art. 44(1), (5): regional exercises by 31 December 2029 and 2032, or 2033 if postponed.
#guard regionalExerciseDue 0 false == firstRegionalExercise
#guard regionalExerciseDue 1 true == ⟨2033, 12, 31⟩
-- Arts. 43(2)(b), 44(3): announced on 1 May for a 15 November exercise is in time; on 1 June not.
#guard exerciseNoticeInTime ⟨2029, 5, 1⟩ ⟨2029, 11, 15⟩
#guard !exerciseNoticeInTime ⟨2029, 6, 1⟩ ⟨2029, 11, 15⟩
#guard !regionalExerciseRequired true true && regionalExerciseRequired true false

/-! ## Information protection (Art. 46) -/

#guard disclosureToThirdPartyLawful false true && !disclosureToThirdPartyLawful false false
#guard !emergencySharingLawful false true true

end EuLaw.Energy.ElectricityCybersecurityTests
