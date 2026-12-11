import EuLawLean.Transport.PortSecurity

/-!
# Directive 2005/65/EC: concrete cases

Ports, organisations and dates are invented illustrations.
-/

namespace EuLaw.Transport.PortSecurityTests

open EuLaw.Time EuLaw.Transport.PortSecurity

/-! ## Art. 2: scope -/

/-- Art. 2(2): a container terminal with an approved facility plan under Regulation 725/2004. -/
def terminal : PortFacility := { approvedFacilityPlan := true }
/-- Art. 2(2): a marina without such a plan. -/
def marina : PortFacility := { approvedFacilityPlan := false }

/-- Art. 2(2): a large Member State port with one approved facility among others. -/
def bigPort : Port := { facilities := [marina, terminal] }
/-- Art. 2(2): a fishing port with no approved facility plan. -/
def fishingPort : Port := { facilities := [marina] }
/-- Art. 2(2): a port outside the Union with an approved facility. -/
def thirdCountryPort : Port := { inMemberState := false, facilities := [terminal] }
/-- Art. 2(4): a single-terminal port whose facility boundaries cover the port. -/
def singleTerminalPort : Port := { facilities := [terminal], facilityCoversPort := true }

#guard bigPort.covered
#guard !fishingPort.covered
#guard !thirdCountryPort.covered
#guard measuresApply bigPort .port false
#guard !measuresApply bigPort .militaryInstallation true
#guard !measuresApply bigPort .portRelated false
#guard measuresApply bigPort .portRelated true
#guard !measuresApply fishingPort .port true
#guard reg725Precedes singleTerminalPort
#guard !reg725Precedes bigPort

-- Art. 21: a landlocked Member State without covered ports is not an addressee.
#guard addressee [fishingPort, bigPort]
#guard !addressee [fishingPort]
#guard !addressee []

-- Art. 12: the focal point lists the covered ports only.
#guard portsConcerned [(1, bigPort), (2, fishingPort), (3, singleTerminalPort)] == [1, 3]

/-! ## Art. 8: security levels -/

#guard levelForThreat .heightened == .level2
#guard levelForThreat .probableOrImminent == .level3
#guard SecurityLevel.level1.duration == .atAllTimes

/-- Art. 8(3) and (4): part 1 raised to level 2, part 2 unchanged, part 3 raised to level 3. -/
def changes : List LevelChange :=
  [⟨1, .level1, .level2⟩, ⟨2, .level1, .level1⟩, ⟨3, .level2, .level3⟩]

#guard changesToCommunicate changes == [1, 3]
#guard changesToCommunicate [⟨2, .level1, .level1⟩] == []

/-! ## Arts. 6 and 7, Annex IV: assessment and plan -/

/-- Art. 7(2): full provisions for a level. -/
def full : LevelProvisions := ⟨true, true, true⟩
/-- Art. 7(2): provisions lacking actions. -/
def noActions : LevelProvisions := ⟨true, true, false⟩

/-- Art. 6: an approved assessment made by recognised security organisation 7. -/
def assessment : Assessment :=
  { includesFacilityAssessments := true, annexI := true, approved := true, rsos := [7] }

/-- Art. 7: an approved plan drawn up by organisation 9. -/
def plan : Plan :=
  { integratesFacilityPlans := true, provisions := fun _ => full, annexII := true,
    approved := true, rsos := [9] }

/-- Annex IV: the same plan drawn up by organisation 7, which made the assessment. -/
def conflictedPlan : Plan := { plan with rsos := [7] }
/-- Art. 7(5): the plan not yet approved. -/
def unapprovedPlan : Plan := { plan with approved := false }
/-- Art. 7(2): the plan silent on actions at level 3. -/
def gapPlan : Plan := { plan with provisions := fun l => if l == .level3 then noActions else full }

#guard mayImplement assessment plan
#guard rsoConflict assessment conflictedPlan
#guard !mayImplement assessment conflictedPlan
#guard !mayImplement assessment unapprovedPlan
#guard !gapPlan.coversAllLevels
#guard !mayImplement assessment gapPlan
#guard !mayImplement { assessment with approved := false } plan

/-! ## Arts. 5, 9, 11 and 16(2) -/

/-- Arts. 5 and 9: a port with its own authority and officer. -/
def arrA : PortArrangements := { authority := some 1, officer := some 10 }
/-- Art. 5(1): the same authority for a second port; Art. 9(1): officer 10 shared. -/
def arrB : PortArrangements := { authority := some 1, officer := some 10 }
/-- Art. 9(1): no officer approved. -/
def arrNone : PortArrangements := { authority := some 2, officer := none }

#guard art5Ok [(bigPort, arrA), (singleTerminalPort, arrB)]
#guard art9Ok [(bigPort, arrA), (singleTerminalPort, arrB)]
#guard !art9Ok [(bigPort, arrA), (singleTerminalPort, { arrB with sharingAppropriate := false })]
#guard !art9Ok [(bigPort, arrNone)]
#guard art9Ok [(fishingPort, arrNone)]
#guard !art9Ok [(bigPort, { arrA with cooperation := false })]
#guard art9Ok [(bigPort, { arrA with cooperation := false, sameAsFacilityOfficer := true })]
#guard !art5Ok [(bigPort, { arrA with authority := none })]

#guard rsoQualified (List.range' 1 13)
#guard !rsoQualified (List.range' 1 12)
#guard vettingOk 4 4
#guard !vettingOk 4 5

/-! ## Art. 10: reviews -/

#guard nextReviewDue ⟨2021, 9, 30⟩ == ⟨2026, 9, 30⟩
-- Leap day: approved on 29 February 2024, next review by 28 February 2029.
#guard nextReviewDue ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩
#guard reviewCurrent ⟨2021, 9, 30⟩ ⟨2026, 9, 30⟩
#guard !reviewCurrent ⟨2021, 9, 30⟩ ⟨2026, 10, 1⟩
-- Approved 2012, reviewed 2017 and 2022: current on 11 December 2026.
#guard historyCompliant ⟨2012, 5, 10⟩ [⟨2017, 4, 1⟩, ⟨2022, 3, 15⟩] ⟨2026, 12, 11⟩
-- The 2017 review came a month too late: the chain is broken.
#guard !historyCompliant ⟨2012, 5, 10⟩ [⟨2017, 6, 10⟩, ⟨2022, 3, 15⟩] ⟨2026, 12, 11⟩
#guard !reviewCompliant ⟨2022, 3, 15⟩ ⟨2026, 12, 11⟩ true
#guard reviewCompliant ⟨2022, 3, 15⟩ ⟨2026, 12, 11⟩ false

/-! ## Annex III: exercises -/

#guard exercisesCompliant [⟨2024, 3, 1⟩, ⟨2025, 6, 1⟩, ⟨2026, 10, 1⟩] 2024 2026
-- March 2024 to October 2025 is 19 months.
#guard !exercisesCompliant [⟨2024, 3, 1⟩, ⟨2025, 10, 1⟩, ⟨2026, 10, 1⟩] 2024 2026
#guard !exercisesCompliant [⟨2024, 3, 1⟩, ⟨2026, 1, 1⟩] 2024 2026

/-! ## Dates -/

#guard entryIntoForceDate == ⟨2005, 12, 15⟩
#guard evaluationReport 4 == ⟨2028, 12, 15⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionPeriodEnd ⟨2025, 3, 10⟩ false == ⟨2025, 5, 10⟩
#guard objectionPeriodEnd ⟨2025, 3, 10⟩ true == ⟨2025, 7, 10⟩

end EuLaw.Transport.PortSecurityTests
