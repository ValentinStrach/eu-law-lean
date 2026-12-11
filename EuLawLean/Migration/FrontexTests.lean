import EuLawLean.Migration.Frontex

/-!
# Regulation (EU) 2019/1896 (European Border and Coast Guard): tests

Invented but realistic situations checked with `#guard`: impact levels and reactions at a land
border section, a rapid border intervention over Christmas 2026, an Art. 42 Council decision,
the standing corps figures of Annexes I to IV, Art. 46 decisions and complaints.
-/

namespace EuLaw.Migration.Frontex.Tests

open EuLaw.Time EuLaw.Migration.Frontex

/-- Helper for Arts. 39, 41, 42 and 57: holidays around Christmas 2026 (Regulation 1182/71,
    Art. 2(1)). -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-! ## Art. 124 and Regulation (EU) 2021/1134 -/

#guard entryIntoForce == ⟨2019, 12, 4⟩
-- No VIS start date set: point (afa) not yet applicable, 33 tasks.
#guard !visTaskApplies none ⟨2026, 12, 11⟩
#guard (tasks none ⟨2026, 12, 11⟩).length == 33
-- A hypothetical VIS start on 1 June 2027.
#guard (tasks (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩).length == 33
#guard (tasks (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩).length == 34
#guard Task.vis.point == "afa" && Task.crossingFacilitation.point == "ag"

/-! ## Art. 4 -/

#guard Body.agency.partOfEBCG && Body.returnAuthority.partOfEBCG
#guard (Body.coastGuard true).partOfEBCG && !(Body.coastGuard false).partOfEBCG
#guard !Body.otherAuthority.partOfEBCG

/-! ## Art. 32 -/

#guard assessmentDue 1 false && !assessmentDue 1 true
#guard !assessmentDue 2 true && assessmentDue 3 true
#guard vaFollowUp false false false == .noAction
#guard vaFollowUp true true false == .recommendationImplemented
#guard vaFollowUp true false true == .boardDecisionImplemented
#guard vaFollowUp true false false == .councilNotified

/-! ## Arts. 34 and 35 -/

-- A land section with moderate impact, agreed by the Member State: medium.
#guard attributeLevel .low .moderate true == .medium
-- The Agency sees a decisive impact but the Member State disagrees: the level stays high.
#guard attributeLevel .high .decisive false == .high
#guard attributeLevel .high .decisive true == .critical
#guard (reaction .low).length == 2 && (reaction .medium).length == 5
#guard (reaction .high).length == 9 && (reaction .critical).length == 12
#guard (reaction .high).contains .mayRequestAgency && !(reaction .medium).contains .mayRequestAgency
#guard (reaction .critical).contains .mustRespond
#guard crossBorderCoordination .medium true && !crossBorderCoordination .low true
#guard !crossBorderCoordination .critical false

/-! ## Arts. 37 and 39: a rapid border intervention requested on Friday 11 December 2026 -/

/-- Art. 39(1): a complete request facing specific and disproportionate challenges. -/
def request : RBIRequest := ⟨true, true, true, true, true⟩
#guard request.eligible
#guard !({ request with statesProfiles := false }).eligible
#guard !({ request with specificDisproportionateChallenges := false }).eligible
-- Without holidays: decision 15 Dec, plan 18 Dec, first teams 25 Dec, additional 5 Jan.
#guard rbiSchedule [] ⟨2026, 12, 11⟩ ==
  [⟨2026, 12, 15⟩, ⟨2026, 12, 18⟩, ⟨2026, 12, 25⟩, ⟨2027, 1, 5⟩]
-- With Christmas and New Year as holidays: first teams 28 Dec, additional 7 Jan.
#guard rbiSchedule hol ⟨2026, 12, 11⟩ ==
  [⟨2026, 12, 15⟩, ⟨2026, 12, 18⟩, ⟨2026, 12, 28⟩, ⟨2027, 1, 7⟩]

/-! ## Annex I and Art. 54 -/

#guard capacity 2026 .statutory == 2500 && capacity 2026 .longTerm == 1250
#guard capacity 2026 .shortTerm == 5250 && capacity 2026 .reserve == 0
#guard capacity 2024 .reserve == 1500
#guard totalCapacity 2021 == 6500 && totalCapacity 2026 == 9000
#guard totalCapacity 2027 == 10000 && totalCapacity 2035 == 10000
#guard totalCapacity 2020 == 0
#guard supportStaffCap 2027 == 400 && supportStaffCap 2026 == 360

/-! ## Annexes II to IV -/

#guard annexII .DE 2026 == 187 && annexII .MT 2030 == 6
#guard annexIII .FR 2027 == 624 && annexIII .PT 2022 == 0 && annexIII .PT 2023 == 80
#guard annexIV .IT == 125
#guard columnSum annexIIRow 6 == 1500 && columnSum annexIIIRow 6 == 5500
#guard columnSum annexIIIRow 1 == 3430
#guard (contributors.filter Contributor.isMemberState).length == 26
#guard contributors.length == 30

/-! ## Arts. 56 to 58 -/

-- The annual cycle of 2026 for 2027 is strictly ordered.
#guard ((annualCycle 2026).zip ((annualCycle 2026).drop 1)).all (fun p => decide (p.1 < p.2))
#guard secondmentMonths none == some 24 && secondmentMonths (some 24) == some 48
#guard secondmentMonths (some 6) == none
#guard contributionsCounted 4 == 1 && contributionsCounted 5 == 2 && contributionsCounted 9 == 3
-- Formal request on 1 December 2026: deployment by 30 December 2026.
#guard Date.ofDays (art57DeploymentDay hol (Date.toDays ⟨2026, 12, 1⟩)) == ⟨2026, 12, 30⟩
-- Germany invokes an exceptional situation in 2026: at most 392 of its 785.
#guard exceptionalCap .DE 2026 == 392
#guard durationOk 30 90 && !durationOk 20 90 && durationOk 14 14
#guard reserveActivable 2024 true true && !reserveActivable 2024 true false
#guard !reserveActivable 2026 true true
#guard rbiSources 2024 false false == [.redeployment, .shortTerm, .reserve]
#guard rbiSources 2026 false false == [.redeployment, .shortTerm]
#guard rbiSources 2024 true false == [.redeployment]

/-! ## Arts. 41 and 42 -/

#guard art41Triggered false .critical && !art41Triggered false .high && art41Triggered true .low
-- Recommendation on Friday 18 December 2026: response by Tuesday 29 December.
#guard Date.ofDays (art41ResponseDay hol (Date.toDays ⟨2026, 12, 18⟩)) == ⟨2026, 12, 29⟩
#guard !(Art41Response.mk false false).valid && (Art41Response.mk false true).notifyForArt42
#guard (Art42Situation.mk true true false false false).councilMayAct
#guard (Art42Situation.mk true false true false true).councilMayAct
#guard !(Art42Situation.mk true false false true true).councilMayAct
#guard !art42DecisionValid [] && art42DecisionValid [.technicalEquipment]
-- Council decision on Monday 14 December 2026.
/-- Art. 42(4) to (7): deadlines after a Council decision of 14 December 2026. -/
def dl : Art42Deadlines := art42Deadlines hol (Date.toDays ⟨2026, 12, 14⟩)
#guard Date.ofDays dl.draftPlan == ⟨2026, 12, 16⟩ && Date.ofDays dl.planAgreed == ⟨2026, 12, 21⟩
#guard Date.ofDays dl.staffDeployed == ⟨2026, 12, 29⟩
#guard Date.ofDays dl.equipmentSent == ⟨2027, 1, 6⟩
#guard Date.ofDays dl.additionalTeams == ⟨2027, 1, 8⟩
#guard schengenProcedureAvailable ⟨2026, 12, 14⟩ ⟨2027, 1, 14⟩ false false
#guard !schengenProcedureAvailable ⟨2026, 12, 14⟩ ⟨2027, 1, 13⟩ false false
#guard !schengenProcedureAvailable ⟨2026, 12, 14⟩ ⟨2027, 2, 1⟩ false true

/-! ## Art. 46 and C-136/24 P Hamoudi -/

/-- Art. 46: a running joint operation with no problem. -/
def running : ActivityState := ⟨true, true, true, false, false, false, false⟩
#guard art46 running == .none
#guard art46 { running with violations := true, likelyToPersist := true } ==
  .mustWithdrawSuspendOrTerminate
#guard art46 { running with planRespected := false } == .mayAct
#guard art46 { running with conditionsFulfilled := false } == .mustTerminate
#guard art46 { running with launched := false, seriousReasonsAtStart := true } == .mustNotLaunch
#guard !(Art46Procedure.mk false true true true).complete .mustWithdrawSuspendOrTerminate
#guard (Art46Procedure.mk true true true true).complete .mustNotLaunch
#guard hamoudiStandardMet ⟨true, true, false⟩ && !hamoudiStandardMet ⟨true, false, false⟩

/-! ## Arts. 109 and 111 -/

#guard !FROTask.managingMonitors.delegable && FROTask.onTheSpotVisits.delegable
#guard froAppointmentValid 3 true && !froAppointmentValid 2 true && !froAppointmentValid 3 false
#guard deputyAppointmentValid 4 true && !deputyAppointmentValid 2 true
/-- Art. 111(2): a migrant intercepted during a joint operation complains about a seconded
    officer. -/
def complaint : Complaint :=
  ⟨true, false, false, .jointOperation, true, true, true, .memberStateStaff, false⟩
#guard complaint.admissible
#guard complaint.handling ==
  [.registered, .complainantInformed, .forwardedToED, .forwardedToHomeState, .homeStateFollowUp]
#guard ({ complaint with subject := Category.statutory.subject }).handling ==
  [.registered, .complainantInformed, .forwardedToED, .froRecommendation, .edFollowUp]
#guard ({ complaint with substantiated := false }).handling == [.reasonsGiven]
#guard !({ complaint with inWriting := false }).receivable
#guard !({ complaint with activity := .other }).receivable
-- An NGO observer reports use of force by statutory staff (Annex V, point 4).
#guard ({ complaint with directlyAffected := false, useOfForceByStatutoryStaff := true }).receivable
#guard homeStateEscalation none == ["Agency follows up", "FRO informs ED and management board"]
#guard homeStateEscalation (some true) == []
#guard removalRequested true && !identityDisclosable false true

end EuLaw.Migration.Frontex.Tests
