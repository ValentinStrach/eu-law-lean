import EuLawLean.Migration.LocalBorderTraffic

/-!
# Regulation (EC) No 1931/2006 (local border traffic): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 17, 18 and 21), the border area
(Art. 3(2) and the Annex), bilateral Agreements (Arts. 3(6), 5, 13 to 15), issue of the permit
and entry (Arts. 4, 9), stays (Art. 5), validity and fees (Arts. 10, 11) and penalties
(Art. 17(2)).
-/

namespace EuLaw.Migration.LocalBorderTraffic.Tests

open EuLaw.Time EuLaw.Migration.LocalBorderTraffic

/-! ## Dates (Arts. 17, 18 and 21) -/

#guard entryIntoForce == ⟨2007, 1, 19⟩
#guard entryIntoForce < reportDue
#guard nextAbuseReport ⟨2025, 1, 31⟩ == ⟨2025, 7, 31⟩

/-! ## Border area (Art. 3(2) and the Annex) -/

#guard ({ nearestKm := 0, farthestKm := 28 } : District).eligible
-- Partly between 30 and 50 km: still counts.
#guard ({ nearestKm := 5, farthestKm := 47 } : District).eligible
-- Reaching 62 km: excluded, unless listed in the Annex.
#guard !({ nearestKm := 5, farthestKm := 62 } : District).eligible
#guard ({ nearestKm := 5, farthestKm := 62, listedInAnnex := true } : District).eligible
-- Starting beyond 30 km: excluded.
#guard !({ nearestKm := 35, farthestKm := 45 } : District).eligible
#guard annex.contains "Kaliningrad oblast" && annex.contains "m. Gdańsk"
#guard annex.length == 21

/-! ## Bilateral Agreements (Arts. 3(6), 5, 13 to 15) -/

-- One year of residence, three-month stays, no easing.
def agreementA : Agreement := { residenceMonths := 12, maxStayMonths := 3 }

-- Two years of residence with exceptional cases, 30-day stays (one month), travel document at
-- the border, readmission clause without a general Agreement, reserved lanes for everyone.
def agreementB : Agreement :=
  { residenceMonths := 24, exceptionalCases := true, maxStayMonths := 1,
    travelDocRequired := true, generalReadmission := false, readmissionClause := true,
    easing := [.reservedLanes], easesFreeMovers := true }

#guard agreementA.compliant && agreementB.compliant
#guard !({ agreementA with residenceMonths := 6 } : Agreement).compliant
#guard !({ agreementA with maxStayMonths := 6 } : Agreement).compliant
#guard !({ agreementB with readmissionClause := false } : Agreement).compliant
#guard !({ agreementB with easesFreeMovers := false } : Agreement).compliant
#guard !({ agreementA with comparableTreatment := false } : Agreement).compliant

#guard borderResident agreementA 12 false && !borderResident agreementA 11 false
#guard !borderResident agreementA 6 true
#guard borderResident agreementB 6 true && !borderResident agreementB 18 false

/-! ## Permit and entry (Arts. 4, 6(2) and 9) -/

def resident : Person := { validTravelDoc := true }

#guard mayIssue agreementA resident 14 false true
#guard !mayIssue agreementA resident 14 false false
#guard !mayIssue agreementA { resident with sisAlert := true } 14 false true
#guard !mayIssue agreementA { resident with validTravelDoc := false } 14 false true

-- At the border, Agreement A needs only the permit; Agreement B also needs a travel document.
#guard mayEnter agreementA { resident with validTravelDoc := false } true
#guard !mayEnter agreementB { resident with validTravelDoc := false } true
#guard !mayEnter agreementA resident false
#guard !mayEnter agreementA { resident with threat := true } true
#guard !stampsOnPermit

/-! ## Stays, validity and fees (Arts. 5, 7(2), 10 and 11) -/

-- Entry on 30 November 2025: under Agreement A the stay may last until 28 February 2026.
#guard stayAllowed agreementA ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩
#guard !stayAllowed agreementA ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩
#guard !stayAllowed agreementB ⟨2025, 11, 30⟩ ⟨2026, 1, 2⟩
#guard movementAllowed true && !movementAllowed false

#guard validityOk ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ && validityOk ⟨2025, 3, 1⟩ ⟨2030, 3, 1⟩
#guard !validityOk ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩
#guard !validityOk ⟨2025, 3, 1⟩ ⟨2030, 3, 2⟩
#guard feeOk 20 35 && feeOk 0 35 && !feeOk 40 35

/-! ## Penalties (Art. 17(2)) -/

#guard penaltiesComplete [.national, .cancellation, .revocation]
#guard !penaltiesComplete [.national, .revocation]

end EuLaw.Migration.LocalBorderTraffic.Tests
