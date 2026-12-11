import EuLawLean.Migration.VictimPermit

/-!
# Directive 2004/81/EC (residence permits for victims of trafficking): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 16 to 18), national choices,
scope (Art. 3), the reflection period (Arts. 6, 10(a)), treatment (Arts. 7, 9), issue, renewal
and withdrawal of the permit (Arts. 8, 11 to 14).
-/

namespace EuLaw.Migration.VictimPermit.Tests

open EuLaw.Time EuLaw.Migration.VictimPermit

/-! ## Dates (Arts. 16 to 18) -/

#guard entryIntoForce == ⟨2004, 8, 6⟩
#guard transposedInTime ⟨2006, 8, 5⟩ && !transposedInTime ⟨2006, 8, 6⟩
#guard nextReportLatest firstReportDue == ⟨2011, 8, 6⟩

/-! ## National laws -/

-- 30 days of reflection, permits of six months, no option used.
def stateA : NationalLaw := { reflectionDays := 30, permitMonths := 6 }

-- 90 days of reflection, 30 more for minors, permits of one year, every option used.
def stateB : NationalLaw :=
  { reflectionDays := 90, minorExtraDays := 30, permitMonths := 12, coversSmuggled := true,
    coversMinors := true, programmeCondition := true }

#guard stateA.compliant && stateB.compliant
-- Permits of three months are too short.
#guard !({ stateA with permitMonths := 3 } : NationalLaw).compliant
-- No reflection period at all.
#guard !({ stateA with reflectionDays := 0 } : NationalLaw).compliant
-- Extra reflection for minors without covering minors.
#guard !({ stateA with minorExtraDays := 10 } : NationalLaw).compliant

/-! ## Scope (Art. 3) -/

#guard inScope stateA .traffickingVictim true
#guard !inScope stateA .smuggled true && inScope stateB .smuggled true
#guard !inScope stateA .traffickingVictim false && inScope stateB .traffickingVictim false

/-! ## Reflection period (Arts. 6 and 10(a)) -/

-- Reflection starting on 1 March 2025: 30 days end on 30 March in State A.
#guard reflectionEnd stateA true ⟨2025, 3, 1⟩ == ⟨2025, 3, 30⟩
#guard inReflection stateA true ⟨2025, 3, 1⟩ ⟨2025, 3, 30⟩
#guard !inReflection stateA true ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩
-- A minor in State B: 120 days, ending on 28 June 2025.
#guard reflectionEnd stateB false ⟨2025, 3, 1⟩ == ⟨2025, 6, 28⟩
-- Ended early on 10 March 2025 for renewed contact with the perpetrators.
def contactRenewed : Option (Date × TerminationGround) := some (⟨2025, 3, 10⟩, .renewedContact)
#guard inReflection stateA true ⟨2025, 3, 1⟩ ⟨2025, 3, 9⟩ contactRenewed
#guard !inReflection stateA true ⟨2025, 3, 1⟩ ⟨2025, 3, 10⟩ contactRenewed
#guard !expulsionEnforceable true false && !expulsionEnforceable false true
#guard expulsionEnforceable false false
#guard !reflectionGivesResidence

/-! ## Treatment (Arts. 7 and 9) -/

#guard subsistenceDue true false && !subsistenceDue true true && !subsistenceDue false false
#guard assistanceDue stateA false .pregnant && !assistanceDue stateA true .pregnant
#guard !assistanceDue stateA false .minor && assistanceDue stateB false .minor

/-! ## Issue, renewal and withdrawal (Arts. 8 and 11 to 14) -/

def cooperating : Assessment :=
  { usefulForProceedings := true, intentionToCooperate := true, relationsSevered := true }

#guard examinationOpen false cooperating
#guard !examinationOpen false { cooperating with intentionToCooperate := false }
#guard examinationOpen true { cooperating with intentionToCooperate := false }

#guard mayIssue stateA cooperating false false
#guard !mayIssue stateA cooperating true false
#guard !mayIssue stateA { cooperating with usefulForProceedings := false } false false
-- State B requires participation in a programme.
#guard !mayIssue stateB cooperating false false && mayIssue stateB cooperating false true

-- Permit issued on 31 August 2025 in State A expires on 28 February 2026.
#guard permitExpiry stateA ⟨2025, 8, 31⟩ == ⟨2026, 2, 28⟩
#guard validityOk ⟨2025, 8, 31⟩ (permitExpiry stateA ⟨2025, 8, 31⟩)
#guard !validityOk ⟨2025, 8, 31⟩ ⟨2026, 1, 31⟩
#guard accessAllowed ⟨2026, 2, 28⟩ ⟨2026, 2, 28⟩
#guard !accessAllowed ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩

#guard renewed stateA cooperating false false false
#guard !renewed stateA cooperating false true false
#guard !renewed stateA { cooperating with relationsSevered := false } false false false

#guard mayWithdraw [.ceasedCooperation] && mayWithdraw [.fraud, .publicPolicy]
#guard !mayWithdraw []

end EuLaw.Migration.VictimPermit.Tests
