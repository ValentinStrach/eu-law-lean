import EuLawLean.Regional.BridgeForEU

/-!
# BRIDGEforEU (Regulation (EU) 2025/925): tests

Worked cases for `BridgeForEU.lean`: a file submitted on Thursday 15 January 2026 to a
coordination point, followed through Arts. 9 to 12; dates checked against the calendar.
-/

namespace EuLaw.Regional.BridgeForEUTests

open EuLaw.Time EuLaw.Regional.BridgeForEU

/-! ## Entry into force and review (Arts. 14, 15) -/

#guard entryIntoForce == ⟨2025, 6, 8⟩
#guard applies ⟨2026, 12, 10⟩
#guard !applies ⟨2025, 6, 7⟩
#guard applies ⟨2025, 6, 8⟩
#guard reviewDeadline == ⟨2030, 6, 9⟩

/-! ## Scope and obstacles (Arts. 2, 3) -/

-- Land border France-Germany: in scope; Finland-Russia: out of scope; Denmark-Sweden (Oresund,
-- maritime): in scope.
#guard inScope ⟨.land, true⟩
#guard !inScope ⟨.land, false⟩
#guard inScope ⟨.maritime, true⟩

-- A national rule refusing recognition of a neighbouring ambulance crew's qualifications:
-- legislative, harmful, not contrary to Union law: an obstacle.
#guard isObstacle ⟨.legislativeProvision, true, true, false⟩
-- The same rule if it may breach the free movement of workers: not an obstacle under this
-- Regulation (infringement or SOLVIT instead).
#guard !isObstacle ⟨.legislativeProvision, true, true, true⟩
-- A practice that cannot affect any cross-border interaction: not an obstacle.
#guard !isObstacle ⟨.administrativePractice, true, false, false⟩

/-! ## Member State duties (Arts. 4, 6, 13, Annex) -/

-- Malta: only maritime borders, no coordination point: no Art. 6 duty.
#guard !mustNotifyRelevantAuthority ⟨false, true, 0⟩
-- A Member State with land borders and no coordination point: Art. 6 and annual summary duty.
#guard mustNotifyRelevantAuthority ⟨true, false, 0⟩
#guard mustSubmitAnnualSummary ⟨true, true, 0⟩
#guard annualSummaryDue 2026 == ⟨2026, 12, 31⟩
-- With two coordination points: neither duty.
#guard !mustNotifyRelevantAuthority ⟨true, true, 2⟩
#guard !mustSubmitAnnualSummary ⟨true, true, 2⟩
#guard !mustEstablishPoint ⟨true, true, 0⟩

-- Art. 4(4): point established by decision of Friday 3 October 2025: published by
-- Wednesday 3 December 2025.
#guard Date.ofDays (publicationDeadline [] ⟨2025, 10, 3⟩) == ⟨2025, 12, 3⟩

-- Art. 7(2): a file can go to the side that has a point; nowhere if no side has one.
#guard canSubmit [false, true]
#guard !canSubmit [false, false, false]

/-! ## The file (Art. 8) -/

#guard minimalFile.complete
-- Missing geographical area (e): incomplete.
#guard !({ minimalFile with area := false }).complete
-- Impact data available but not described (d): incomplete; described: complete.
#guard !({ minimalFile with impactAvailable := true }).complete
#guard ({ minimalFile with impactAvailable := true, impact := true }).complete
-- Another submission known but not mentioned (g): incomplete.
#guard !({ minimalFile with otherSubmissionKnown := true }).complete

/-! ## Assessment (Art. 9) -/

/-- An obstacle within the Member State's competence, no agreement, a national procedure. -/
def caseA : Assessment := ⟨true, true, false, false, false, true⟩

#guard !permitted caseA .closeIncomplete
#guard !permitted caseA .closeNoObstacle
#guard !permitted caseA .transfer
#guard permitted caseA (.proceed .facilitationTool)
#guard permitted caseA (.proceed .nationalProcedure)
#guard permitted caseA (.proceed .adHoc)
#guard permitted caseA (.proceed .notResolve)
#guard !permitted caseA (.proceed .agreement)

/-- An incomplete file, even after the clarification request. -/
def caseB : Assessment := ⟨false, false, false, false, false, false⟩

#guard permitted caseB .closeIncomplete
#guard permitted caseB .closeNoObstacle
#guard !permitted caseB (.proceed .facilitationTool)

/-- The obstacle lies in the neighbour's competence and the neighbour agrees: transfer. -/
def caseC : Assessment := ⟨true, true, true, true, true, true⟩

#guard permitted caseC .transfer
#guard !permitted caseC (.proceed .agreement)

-- Closing steps and register codes.
#guard Step.closeIncomplete.closes && (Step.proceed .notResolve).closes
#guard !(Step.proceed .facilitationTool).closes
#guard Step.closeNoObstacle.situation.code == 3
#guard Step.transfer.situation.code == 6
#guard (Step.proceed .adHoc).situation.code == 8
#guard (Step.proceed .notResolve).situation.code == 10

/-! ## Time limits (Arts. 9(2), 10, 11, 12) -/

/-- Thursday 15 January 2026: submission and reception of the file. -/
def submitted : Date := ⟨2026, 1, 15⟩

-- Art. 9(2): clarification request by 15 March 2026, a Sunday, so Monday 16 March.
#guard Date.ofDays (clarificationDeadline [] submitted) == ⟨2026, 3, 16⟩
-- Art. 10(2)(a): closure for incompleteness notified by 15 April 2026.
#guard Date.ofDays (infoDeadline [] submitted none .incompleteClosure 0 false) == ⟨2026, 4, 15⟩
-- Art. 10(2)(b): other steps by 15 July 2026.
#guard Date.ofDays (infoDeadline [] submitted none .substantive 0 false) == ⟨2026, 7, 15⟩
-- Art. 10(4): extension asked for five months is capped at three: 15 October 2026.
#guard infoMonths .substantive 5 true == 9
#guard Date.ofDays (infoDeadline [] submitted none .substantive 5 true) == ⟨2026, 10, 15⟩
-- Extension without grounds: none.
#guard infoMonths .substantive 3 false == 6
-- A national standard time limit of 30 days prevails: 14 February 2026, a Saturday, so Monday
-- 16 February.
#guard Date.ofDays (infoDeadline [] submitted (some (.days 30)) .substantive 3 true)
  == ⟨2026, 2, 16⟩
-- Art. 11(4), (5): Tool information by 15 September 2026.
#guard Date.ofDays (toolDeadline [] submitted) == ⟨2026, 9, 15⟩
#guard toolTimely [] submitted ⟨2026, 9, 15⟩ none
#guard !toolTimely [] submitted ⟨2026, 9, 16⟩ none
-- Art. 11(7): late, but with a notice of ongoing coordination with the neighbour.
#guard toolTimely [] submitted ⟨2026, 11, 2⟩ (some .coordinationWithNeighbour)
-- A file submitted on 1 September 2025: eight months end on Friday 1 May 2026, a public holiday,
-- so Monday 4 May 2026.
#guard Date.ofDays (toolDeadline [⟨2026, 5, 1⟩] ⟨2025, 9, 1⟩) == ⟨2026, 5, 4⟩
-- Art. 12(1)(e): outcome notified on 10 September 2026, no national limit: redress until
-- 10 March 2027.
#guard Date.ofDays (redressDeadline [] ⟨2026, 9, 10⟩ none) == ⟨2027, 3, 10⟩
-- A national limit of two months applies instead: 10 November 2026.
#guard Date.ofDays (redressDeadline [] ⟨2026, 9, 10⟩ (some (.months 2))) == ⟨2026, 11, 10⟩

/-! ## Tool routes and outcomes (Arts. 11, 12) -/

#guard toolRoute .legislativeProvision false == .legislative
#guard toolRoute .administrativePractice false == .administrative
#guard toolRoute .administrativeProvision true == .legislative
#guard ToolRoute.legislative.outcome == .legislativeOutcome
#guard followUpDuties .legislative == [.informNeighbourPoint, .informInitiatorOfSteps]
#guard followUpDuties .administrative == []
#guard redressAdmissible .proceduralRight
#guard !redressAdmissible .merits
#guard (Information.mk true true).valid
#guard !(Information.mk true false).valid

/-! ## Register fields (Annex) -/

#guard charsWithoutSpaces "Cross border ambulance" == 20
#guard fits titleLimit "Recognition of ambulance crews between Strasbourg and Kehl"
#guard !fits 3 "a b c d"
#guard fits 4 "a b c d"
#guard allSituations.length == 10

end EuLaw.Regional.BridgeForEUTests
