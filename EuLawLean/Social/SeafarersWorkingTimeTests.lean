import EuLawLean.Social.SeafarersWorkingTime

/-!
# Tests: Directive 1999/63/EC, working time of seafarers

Concrete cases checked at build time. Records start at 00:00 of day 0, in one-hour slots unless
stated. The ships, seafarers and national choices are invented illustrations, not the law of
any Member State.
-/

namespace EuLaw.Social.SeafarersWorkingTimeTests

open EuLaw.Time
open EuLaw.Social.SeafarersWorkingTime

/-! ## Scope (Annex, Clause 1) -/

def ferry : Ship := { seagoing := true, commercial := true, registeredInMemberState := true }
def dualFlagged : Ship :=
  { seagoing := true, commercial := true, registeredInMemberState := true, dualRegister := true,
    flagOfMemberState := false }
def riverBarge : Ship := { seagoing := false, commercial := true, registeredInMemberState := true }

-- A seagoing ferry on a Member State register is covered; its cook is a seafarer.
#guard ferry.covered
#guard isSeafarer ferry true
-- A ship on two registers flying a third-country flag is not covered.
#guard !dualFlagged.covered
#guard !riverBarge.covered

/-! ## Clause 5: watch systems -/

def h (a : Activity) (n : Nat) : List Activity := slots a n

-- 6-on/6-off for seven days: 84 hours of work, 84 of rest.
def sixSix : List Activity := repeatDays 7 (h .work 6 ++ h .rest 6 ++ h .work 6 ++ h .rest 6)

#guard compliant {} clause5 .minRest sixSix
#guard !compliant {} clause5 .maxWork sixSix
#guard clause5_2Ok {} sixSix

-- 4-on/8-off, the classic bridge watch: both regimes.
#guard compliant {} clause5 .maxWork watch4on8off
#guard compliant {} clause5 .minRest watch4on8off
#guard dailyHours {} watch4on8off 0 == (480, 960)

-- 13 hours of work, 11 of rest: rest regime met with exactly 77 hours, 91 hours of work.
#guard compliant {} clause5 .minRest watch13on11off
#guard !compliant {} clause5 .maxWork watch13on11off
#guard dailyHours {} watch13on11off 3 == (780, 660)

-- A Member State making use of Art. 2(1) with a 12-hour daily maximum rejects it as well.
def strict : Limits := { clause5 with maxWorkDay := 720 }
#guard strict.atLeastAsProtective clause5
#guard limitsLawful strict false
-- Looser limits are lawful only under a collective agreement exception (Clause 5(6)).
def loose : Limits := { clause5 with maxWorkDay := 900 }
#guard !limitsLawful loose false
#guard limitsLawful loose true

-- Rest in three periods of four hours a day: three rest periods begin in 24 hours and none
-- reaches six hours (Clause 5(2)).
def threeSplits : List Activity :=
  repeatDays 2 (h .work 4 ++ h .rest 4 ++ h .work 4 ++ h .rest 4 ++ h .work 4 ++ h .rest 4)
#guard minRestOk {} clause5 threeSplits
#guard !divisionOk {} threeSplits
#guard !compliant {} clause5 .minRest threeSplits

-- Interval between rest periods: 14 hours is the maximum.
#guard intervalsOk {} (runs (h .rest 6 ++ h .work 14 ++ h .rest 6))
#guard !intervalsOk {} (runs (h .rest 6 ++ h .work 15 ++ h .rest 6))
-- Short breaks are not rest: 12 hours of work and 3 of short breaks are a 15-hour interval.
#guard !intervalsOk {} (runs (h .rest 6 ++ h .work 6 ++ h .shortBreak 3 ++ h .work 6 ++ h .rest 6))
-- An interval stretched by emergency work is excused (Clause 7(2)).
#guard intervalsOk {} (runs (h .rest 6 ++ h .work 10 ++ h .emergency 6 ++ h .rest 6))

-- Short breaks: on a 30-minute grid, 14 hours of work and one hour of breaks leave 9 hours of
-- rest: the hours-of-work regime is met, the hours-of-rest regime is not.
#guard compliant ⟨30⟩ clause5 .maxWork longDayWithBreaks
#guard !compliant ⟨30⟩ clause5 .minRest longDayWithBreaks
#guard (⟨30⟩ : Grid).exact
#guard clause5_2Ok ⟨30⟩ longDayWithBreaks
#guard dailyHours ⟨30⟩ longDayWithBreaks 1 == (840, 540)

/-! ## Clause 7: emergencies -/

-- A routine 8-hour day, then 18 hours of fire-fighting from 20:00, then rest.
def fire : List Activity :=
  h .rest 8 ++ h .work 8 ++ h .rest 4 ++ h .emergency 18 ++ h .rest 14 ++ h .work 8 ++ h .rest 12
#guard compliant {} clause5 .maxWork fire
#guard compliant {} clause5 .minRest fire
-- The same 18 hours as ordinary work infringe both regimes.
def overtime : List Activity :=
  h .rest 8 ++ h .work 8 ++ h .rest 4 ++ h .work 18 ++ h .rest 14 ++ h .work 8 ++ h .rest 12
#guard !compliant {} clause5 .maxWork overtime
#guard !compliant {} clause5 .minRest overtime
#guard emergencyWorkAllowed (some .safetyOfShip) false
#guard !emergencyWorkAllowed none false
#guard !emergencyWorkAllowed (some .assistanceToDistress) true
#guard !clause7_3Ok true false
#guard clause7_3Ok true true

/-! ## Clauses 6 and 11: young seafarers -/

-- National night from 22:00 for nine hours (to 07:00).
def night : Night := ⟨1320, 540⟩
#guard night.valid
#guard night.contains 0 && night.contains 360 && !night.contains 420 && !night.contains 1260

-- A 17-year-old deck cadet on a day pattern, 08:00 to 12:00 and 13:00 to 17:00.
def dayPattern : List Activity := repeatDays 2 (h .rest 8 ++ h .work 4 ++ h .rest 1 ++ h .work 4 ++ h .rest 7)
#guard clause6Ok {} 17 night none dayPattern
-- The same cadet on the 4-on/8-off watch works from 00:00 to 04:00.
#guard !clause6Ok {} 17 night none watch4on8off
#guard clause6Ok {} 17 night (some .training) watch4on8off
#guard !clause6Ok {} 17 night (some (.specificDuty true false)) watch4on8off
#guard clause6Ok {} 19 night none watch4on8off
-- Emergency work at night is not caught.
#guard clause6Ok {} 17 night none (h .rest 2 ++ h .emergency 2 ++ h .rest 20)
#guard !hazardousWorkAllowed 17 true
#guard hazardousWorkAllowed 18 true
#guard !mayWorkOnShip 15
#guard mayWorkOnShip 16

/-! ## Clauses 4, 5(3) to (8), 8 and 9 -/

#guard normalHoursAgreementOk 480 1 true
#guard !normalHoursAgreementOk 540 1 true
#guard RestProtection.ok ⟨true, true, true⟩
#guard !RestProtection.ok ⟨true, true, false⟩
#guard ArrangementsTable.ok ⟨true, true, true, true, true, true⟩
#guard !ArrangementsTable.ok ⟨true, true, true, true, true, false⟩
#guard RecordKeeping.ok ⟨true, true, true, true, true, true, true⟩
-- Records not endorsed by the seafarer.
#guard !RecordKeeping.ok ⟨true, true, true, false, true, true, true⟩

/-! ## Clause 13: medical certificates -/

-- A 17-year-old's certificate issued on 15 January 2026 is valid until 14 January 2027.
#guard certificateValid ⟨2026, 1, 15⟩ ⟨2027, 1, 14⟩ true none
#guard !certificateValid ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ true none
#guard certificateValid ⟨2026, 1, 15⟩ ⟨2027, 6, 1⟩ false none
-- A shorter period required by the duties (six months).
#guard !certificateValid ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ false (some 6)
#guard certificateExpiry ⟨2026, 1, 15⟩ false none == ⟨2028, 1, 15⟩
-- Urgent permission: three months at most, with an expired certificate of recent date.
#guard urgentPermissionOk ⟨2026, 5, 10⟩ ⟨2026, 8, 10⟩ true
#guard !urgentPermissionOk ⟨2026, 5, 10⟩ ⟨2026, 8, 11⟩ true
#guard !urgentPermissionOk ⟨2026, 5, 10⟩ ⟨2026, 6, 10⟩ false
-- Expiry at sea on 1 March 2026: in force to the next port, but at most to 1 June 2026.
#guard voyageExtensionEnd ⟨2026, 3, 1⟩ ⟨2026, 4, 20⟩ == ⟨2026, 4, 20⟩
#guard voyageExtensionEnd ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ == ⟨2026, 6, 1⟩
#guard !certificateLanguageOk true false

/-! ## Clause 16: paid annual leave -/

-- A full year: 30 days (60 half-days).
#guard employment ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ == (12, 0, 31)
#guard leaveOk ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ 60
#guard !leaveOk ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ 59
-- One month and 15 days of February 2026: 2.5 + 2.5 * 15 / 28 = 3.84 days.
#guard employment ⟨2026, 1, 1⟩ ⟨2026, 2, 16⟩ == (1, 15, 28)
#guard leaveOk ⟨2026, 1, 1⟩ ⟨2026, 2, 16⟩ 8
#guard !leaveOk ⟨2026, 1, 1⟩ ⟨2026, 2, 16⟩ 7
-- A four-month contract from 10 March 2026: 10 days.
#guard leaveOk ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ 20
#guard !leaveOk ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ 19
#guard allowanceInLieuAllowed true
#guard !allowanceInLieuAllowed false

/-! ## Arts. 3 and 4 -/

#guard transposedInTime ⟨2002, 6, 30⟩ .legislation true false
#guard transposedInTime ⟨2002, 6, 1⟩ .agreement true true
#guard !transposedInTime ⟨2002, 6, 1⟩ .agreement true false
#guard !transposedInTime ⟨2002, 6, 1⟩ .legislation false false
#guard addressedToMemberStates
#guard !justifiesReduction

end EuLaw.Social.SeafarersWorkingTimeTests
