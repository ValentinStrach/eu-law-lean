import EuLawLean.Social.YoungWorkers

/-!
# Tests: Directive 94/33/EC, protection of young people at work

Concrete cases checked at build time. Times are minutes from midnight of day 0, a Monday. The
people, jobs and national choices are invented illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.YoungWorkersTests

open EuLaw.Time
open EuLaw.Social.YoungWorkers

/-- Minute `m` of hour `h` on day `d`. -/
def at' (d h m : Nat) : Nat := d * 1440 + h * 60 + m

/-- A schedule from sorted working intervals `(start, end)`, rest in between and until `fin`. -/
def build : Nat → List (Nat × Nat) → Nat → Schedule
  | t, [], fin => [WorkingTime.rest (fin - t)]
  | t, (a, b) :: more, fin =>
    WorkingTime.rest (a - t) :: WorkingTime.work (b - a) :: build b more fin

/-! ## Persons (Arts. 1 to 3) -/

def pupil14 : Person := ⟨14, true, true⟩
def pupil16 : Person := ⟨16, true, true⟩
def leaver16 : Person := ⟨16, false, true⟩
def leaver14 : Person := ⟨14, false, true⟩
def adult18 : Person := ⟨18, false, true⟩

#guard pupil14.isChild && !pupil14.isAdolescent
-- Art. 3(b): still at school at 16, so a child.
#guard pupil16.isChild && !pupil16.isAdolescent
#guard leaver16.isAdolescent && !leaver16.isChild
-- Art. 3(b): left school at 14, still a child.
#guard leaver14.isChild
#guard !adult18.isYoung && !adult18.isChild && !adult18.isAdolescent

-- Art. 1(1): schooling ending at 16 sets the minimum working age at 16; ending at 14, at 15.
#guard minimumWorkingAge 16 == 16
#guard minimumWorkingAge 14 == 15

-- Art. 2(2)(a): occasional babysitting excluded by the Member State.
#guard !inScope leaver16 true true (some .domesticService)
-- A regular job in a shop stays in scope.
#guard inScope leaver16 true false none

/-! ## Work by children (Arts. 4 and 5) -/

-- Art. 4(2)(c): light work at 14.
#guard childWorkPermitted {} 14 { activity := .lightWork false }
-- Art. 4(2)(c): at 13 only in a national category.
#guard !childWorkPermitted {} 13 { activity := .lightWork false }
#guard childWorkPermitted {} 13 { activity := .lightWork true }
-- Art. 3(d): work harmful to school attendance is not light work.
#guard !childWorkPermitted {} 14 { activity := .lightWork false, isLight := false }
-- Art. 4(2)(b): work-experience scheme at 14, not at 13.
#guard childWorkPermitted {} 14 { activity := .workTraining }
#guard !childWorkPermitted {} 13 { activity := .workTraining }
-- Art. 5(1): a 9-year-old actor with an individual authorisation.
#guard childWorkPermitted {} 9 { activity := .performance, individualAuthorisation := true }
#guard !childWorkPermitted {} 9 { activity := .performance }
-- Art. 5(3): a general authorisation covers a 13-year-old, not a 12-year-old.
#guard childWorkPermitted { generalAuthorisation13 := true } 13 { activity := .performance }
#guard !childWorkPermitted { generalAuthorisation13 := true } 12 { activity := .performance }
-- Art. 5(4): a retained modelling agency system.
#guard childWorkPermitted { modellingSystem := true } 10
  { activity := .performance, modellingAgency := true }
-- Art. 4(1): factory work by a 14-year-old.
#guard !childWorkPermitted {} 14 { activity := .other }

/-! ## Employer obligations and prohibited work (Arts. 6 and 7) -/

def diligent : EmployerConduct :=
  { assessedBeforeStart := true, points := allPoints, informedYoungPerson := true,
    informedRepresentatives := true, servicesInvolved := true }

#guard employerDutiesMet true diligent
-- Art. 6(2): a new machine line without a new assessment.
#guard !employerDutiesMet false { diligent with majorChange := true }
#guard employerDutiesMet false { diligent with majorChange := true, reassessedAfterChange := true }
-- Art. 6(2): an assessment that ignores work equipment.
#guard !employerDutiesMet false { diligent with points := [.workplaceLayout, .exposureToAgents] }
-- Art. 6(2): a risk found, no free health monitoring.
#guard !employerDutiesMet false { diligent with riskFound := true }
-- Art. 6(3): parents of a child not informed; for an adolescent it is not required.
#guard !employerDutiesMet true { diligent with informedRepresentatives := false }
#guard employerDutiesMet false { diligent with informedRepresentatives := false }

def apprenticeDerogation : TrainingDerogation := ⟨true, true, true, true⟩

-- Art. 7(3): an apprentice electrician on high-voltage work under supervision.
#guard hazardousWorkPermitted true [.annexProcess] apprenticeDerogation
#guard !hazardousWorkPermitted true [.annexProcess] { apprenticeDerogation with supervised := false }
-- Art. 7(3) is for adolescents only.
#guard !hazardousWorkPermitted false [.radiation] apprenticeDerogation
#guard hazardousWorkPermitted false [] apprenticeDerogation

/-! ## Limits (Art. 8) -/

#guard dailyLimit {} 14 (.child .workTraining) 0 == some 480
#guard weeklyLimit {} 14 (.child .workTraining) == some 2400
#guard dailyLimit {} 14 (.child (.termTime [0, 1, 2, 3, 4])) 2 == some 120
#guard dailyLimit {} 14 (.child (.termTime [0, 1, 2, 3, 4])) 5 == some 420
#guard dailyLimit { raise15Term := true } 15 (.child (.termTime [0])) 5 == some 480
#guard dailyLimit { raise15Term := true } 14 (.child (.termTime [0])) 5 == some 420
#guard weeklyLimit {} 14 (.child (.termTime [])) == some 720
#guard weeklyLimit {} 15 (.child .holiday) == some 2100
#guard weeklyLimit { raise15Holiday := true } 15 (.child .holiday) == some 2400
#guard dailyLimit {} 14 (.child .lightWorkAfterSchool) 0 == some 420
#guard dailyLimit {} 17 .adolescent 0 == some 480
-- Art. 8(5): derogation for adolescents and schemes, not for term time.
#guard dailyLimit { hoursDerogation := true } 17 .adolescent 0 == none
#guard dailyLimit { hoursDerogation := true } 14 (.child (.termTime [0])) 0 == some 120

/-! ## A paper round in term time (Arts. 8(1)(b), 9, 10) -/

/-- A 14-year-old delivers newspapers 06:00 to 07:00 on the five school days and 08:00 to 12:00
    on Saturday: 9 hours a week. The schedule runs until Monday 06:00 of the next week. -/
def paperRound : Schedule :=
  build 0 ([0, 1, 2, 3, 4].map (fun d => (at' d 6 0, at' d 7 0)) ++ [(at' 5 8 0, at' 5 12 0)])
    (at' 7 6 0)

def termTime : Status := .child (.termTime [0, 1, 2, 3, 4])

#guard dayWork paperRound 0 == 60
#guard dayWork paperRound 5 == 240
#guard weekWork paperRound 0 == 540
#guard hoursDailyOk (reqs {} 14 termTime) [paperRound] (numDays paperRound)
#guard hoursWeeklyOk (reqs {} 14 termTime) [paperRound] (numWeeks paperRound)
#guard nightOk (reqs {} 14 termTime) paperRound
#guard dailyRestOk {} (reqs {} 14 termTime) paperRound
-- Art. 10(2): Saturday 12:00 to Sunday midnight is 36 hours inside the seven-day period.
#guard !weeklyRestOk {} (reqs {} 14 termTime) paperRound
#guard !compliant {} 14 termTime paperRound
-- With technical or organisational reasons, 36 hours suffice.
#guard compliant { weeklyRestReduced := true } 14 termTime paperRound

/-- Starting at 05:30 breaches the night bans of children and adolescents. -/
def earlyRound : Schedule := build 0 [(at' 0 5 30, at' 0 7 0)] (at' 2 0 0)
#guard !nightOk (reqs {} 14 termTime) earlyRound
#guard !nightOk (reqs {} 16 .adolescent) earlyRound
/-- From 06:00 both are fine, save under the 23:00 to 07:00 option. -/
def round6 : Schedule := build 0 [(at' 0 6 0, at' 0 7 30)] (at' 2 0 0)
#guard nightOk (reqs {} 14 termTime) round6
#guard nightOk (reqs {} 16 .adolescent) round6
#guard !nightOk (reqs { nightOption := .elevenToSeven } 16 .adolescent) round6

/-! ## Holiday job (Art. 8(1)(c)) -/

/-- A 15-year-old pupil picks fruit 08:00 to 16:00 with a 30-minute break at noon, Monday to
    Friday: 7.5 hours a day, 37.5 a week. -/
def fruitPicking : Schedule :=
  build 0 ([0, 1, 2, 3, 4].foldr
    (fun d acc => (at' d 8 0, at' d 12 0) :: (at' d 12 30, at' d 16 0) :: acc) [])
    (at' 7 0 0)

#guard dayWork fruitPicking 0 == 450
#guard !compliant {} 15 (.child .holiday) fruitPicking
#guard compliant { raise15Holiday := true } 15 (.child .holiday) fruitPicking
-- The uplift needs age 15.
#guard !compliant { raise15Holiday := true } 14 (.child .holiday) fruitPicking

/-! ## Apprentice (Arts. 8(2), 8(4), 12) -/

/-- A 17-year-old apprentice, 08:00 to 16:30 with a 30-minute break: 8 hours, 40 a week. -/
def apprentice : Schedule :=
  build 0 ([0, 1, 2, 3, 4].foldr
    (fun d acc => (at' d 8 0, at' d 12 0) :: (at' d 12 30, at' d 16 30) :: acc) [])
    (at' 7 0 0)

#guard weekWork apprentice 0 == 2400
#guard compliant {} 17 .adolescent apprentice

/-- Without the break: Art. 12 breached, the hours are fine. -/
def noBreak : Schedule :=
  build 0 ([0, 1, 2, 3, 4].map fun d => (at' d 8 0, at' d 16 0)) (at' 7 0 0)
#guard !breaksOk (reqs {} 17 .adolescent) noBreak
#guard hoursDailyOk (reqs {} 17 .adolescent) [noBreak] (numDays noBreak)

/-- Art. 12 threshold: 4 h 30 without a break is fine, 4 h 31 is not. -/
def shift270 : Schedule := build 0 [(at' 0 9 0, at' 0 13 30)] (at' 2 0 0)
def shift271 : Schedule := build 0 [(at' 0 9 0, at' 0 13 31)] (at' 2 0 0)
#guard breaksOk (reqs {} 17 .adolescent) shift270
#guard !breaksOk (reqs {} 17 .adolescent) shift271
/-- A 20-minute pause is not a break. -/
def shortPause : Schedule :=
  build 0 [(at' 0 9 0, at' 0 12 0), (at' 0 12 20, at' 0 14 0)] (at' 2 0 0)
#guard !breaksOk (reqs {} 17 .adolescent) shortPause

/-- Art. 8(4): 4 hours in a bakery and 5 in a shop the same day. -/
def bakery : Schedule := build 0 [(at' 0 6 0, at' 0 10 0)] (at' 1 0 0)
def shop : Schedule := build 0 [(at' 0 14 0, at' 0 19 0)] (at' 1 0 0)
#guard hoursDailyOk (reqs {} 17 .adolescent) [bakery] 1
#guard hoursDailyOk (reqs {} 17 .adolescent) [shop] 1
#guard !hoursDailyOk (reqs {} 17 .adolescent) [bakery, shop] 1
#guard dayWorkAll [bakery, shop] 0 == 540
/-- The combined day of the young person, for the rest, night and break checks. -/
def bakeryAndShop : Schedule :=
  build 0 [(at' 0 6 0, at' 0 10 0), (at' 0 14 0, at' 0 19 0)] (at' 1 0 0)
#guard !compliantCumulative {} 17 .adolescent [bakery, shop] bakeryAndShop
#guard compliantCumulative {} 17 .adolescent [bakery] bakeryAndShop

/-! ## Hotel and hospital (Arts. 9(2), 10(4)) -/

/-- A 17-year-old kitchen assistant works 16:00 to 23:30 (with a break), then from 11:00 the
    next day. -/
def kitchen : Schedule :=
  build 0 [(at' 0 16 0, at' 0 19 0), (at' 0 19 30, at' 0 23 30), (at' 1 11 0, at' 1 15 0)]
    (at' 3 0 0)

def horeca : Params := { sector := .tourismOrHoreca }
def horecaNight : Params := { horeca with nightAreas := true }

#guard !nightOk (reqs horeca 17 .adolescent) kitchen
-- Art. 9(2)(a): night work in the area of activity; 23:30 is before the midnight core.
#guard nightOk (reqs horecaNight 17 .adolescent) kitchen
-- 23:30 to 11:00 is 11.5 hours, short of 12 (Art. 10(1)(b)).
#guard !dailyRestOk horecaNight (reqs horecaNight 17 .adolescent) kitchen
/-- Art. 10(4)(e): rest derogation in the hotel and restaurant sector. -/
def horecaDerog : Params := { horecaNight with restDerogationAuthorised := true }
#guard compliant horecaDerog 17 .adolescent kitchen
-- The Art. 10(4) derogation is not available in an office.
#guard !compliant { horecaDerog with sector := .other } 17 .adolescent kitchen

/-- A 17-year-old hospital porter on a night shift 00:00 to 04:00 on day 1. -/
def porter : Schedule := build 0 [(at' 1 0 0, at' 1 4 0)] (at' 3 0 0)
-- Art. 9(2)(b): the midnight to 04:00 core survives an Art. 9(2)(a) authorisation...
#guard !nightOk (reqs { nightAreas := true, sector := .hospitals } 17 .adolescent) porter
-- ... but not the authorisation for hospitals.
#guard nightOk (reqs { nightSectorAuthorised := true, sector := .hospitals } 17 .adolescent) porter
-- Agriculture is not a listed case for night work.
#guard !nightOk (reqs { nightSectorAuthorised := true, sector := .agriculture } 17 .adolescent)
  porter
-- Children are never covered by Art. 9(2).
#guard !nightOk (reqs { nightSectorAuthorised := true, sector := .hospitals } 14 (.child .holiday))
  porter

/-! ## Force majeure (Art. 13) -/

def flood : ForceMajeure := ⟨true, true, true, 14⟩

#guard flood.valid
-- Compensatory rest after 22 days: too late.
#guard !({ flood with compensatoryRestWithinDays := 22 } : ForceMajeure).valid

/-- A 17-year-old helps for ten hours through the night after a flood. -/
def floodShift : Schedule := build 0 [(at' 0 18 0, at' 1 4 0)] (at' 3 0 0)
def fm : Params := { forceMajeureAuthorised := true, forceMajeure := some flood }
#guard !compliant {} 17 .adolescent floodShift
#guard compliant fm 17 .adolescent floodShift
-- Not for a child.
#guard !compliant fm 14 (.child .holiday) floodShift
-- Not without the conditions.
#guard !compliant { fm with forceMajeure := some { flood with noAdultAvailable := false } } 17
  .adolescent floodShift

/-! ## Annual rest (Art. 11) -/

#guard annualRestOk true [0, 0, 120, 0]
#guard !annualRestOk true [120, 120]
#guard annualRestOk false [120, 120]

/-! ## Dates (Arts. 15a and 17) -/

#guard transpositionDeadline == ⟨1996, 6, 22⟩
#guard ukTransitionEnd == ⟨2000, 6, 22⟩
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDue 0 == ⟨2023, 10, 26⟩
#guard oppositionDeadline 0 == ⟨2024, 4, 26⟩
-- The current period, after tacit extension.
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

end EuLaw.Social.YoungWorkersTests
