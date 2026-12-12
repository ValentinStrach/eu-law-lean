import EuLawLean.Social.RailWorkingTime

/-! # Directive 2005/47/EC and annexed CER and ETF Agreement: boundary cases -/

namespace EuLaw.Social.RailWorkingTime.Tests

open WorkingTime (week day)

-- Art. 1, Clauses 1 and 2. A crew member crosses with an intercity train.
private def service : Assignment :=
  { railwayUndertaking := true, crewMember := true, crossesWithTrain := true,
    certificatesRequired := 2, assignedMinutes := 61, traffic := .passenger false }

#guard scope service == .mandatory
#guard scope { service with assignedMinutes := 60 } == .outside
#guard scope { service with certificatesRequired := 1 } == .outside
#guard scope { service with crossesWithTrain := false } == .outside
#guard scope { service with railwayUndertaking := false } == .outside
#guard scope { service with crewMember := false } == .outside
#guard scope { service with traffic := .passenger true } == .optional
#guard scope { service with traffic := .freight 15000 } == .optional
#guard scope { service with traffic := .freight 15001 } == .mandatory
#guard scope { service with betweenListedBorderStations := true } == .optional
#guard scope { service with startsAndEndsInSameMemberState := true } == .mandatory

private def transit : Assignment :=
  { service with
    startsAndEndsInSameMemberState := true
    usesForeignInfrastructureWithoutStopping := true }

#guard applies transit true && !applies transit false
#guard scope { transit with startsAndEndsInSameMemberState := false } == .mandatory
#guard !applies { transit with assignedMinutes := 60 } true

-- Clauses 2(3)-(6), 5 and 7. A 22:00-05:00 night, including the statutory core.
private def night : Night := ⟨120, 300⟩
#guard night.valid
#guard !(Night.valid ⟨119, 300⟩)
#guard !(Night.valid ⟨121, 299⟩)
#guard nightWork night 1380 [⟨.otherWork, 60⟩, ⟨.pause, 30⟩, ⟨.prepare, 300⟩] == 330

-- A one-minute change in departure changes the cap even with exactly the same driving.
private def late (start : Nat) : Shift :=
  { start, role := .loneDriver, effectiveRecuperation := true,
    blocks := [⟨.operate, 240⟩, ⟨.pause, 45⟩, ⟨.operate, 241⟩] }

#guard nightWork night 973 (late 973).blocks == 179
#guard nightWork night 974 (late 974).blocks == 180
#guard (late 973).drivingOK night
#guard !(late 974).drivingOK night

-- Preparation and shutdown increase work only. The scheduled stop adds to both totals.
private def expressTrain (stop : Nat) : Shift :=
  { start := 360, role := .loneDriver, effectiveRecuperation := true,
    blocks := [⟨.prepare, 20⟩, ⟨.operate, 260⟩, ⟨.pause, 45⟩,
      ⟨.interruptionInCharge, stop⟩, ⟨.operate, 270⟩, ⟨.shutDown, 20⟩] }

#guard driveMinutes (expressTrain 10).blocks == 540
#guard workMinutes (expressTrain 10).blocks == 580
#guard (expressTrain 10).drivingOK night && !(expressTrain 11).drivingOK night
#guard rosterOK night [⟨expressTrain 10, { minutes := 720 }⟩]
#guard !rosterOK night [⟨expressTrain 11, { minutes := 720 }⟩]
#guard !rosterOK ⟨119, 300⟩ [⟨expressTrain 10, { minutes := 720 }⟩]

-- Exactly 480 minutes driving, but 180 minutes of night work including shutdown.
private def nightTrain : Shift :=
  { start := 960, role := .loneDriver, effectiveRecuperation := true,
    blocks := [⟨.operate, 240⟩, ⟨.pause, 45⟩, ⟨.operate, 240⟩, ⟨.shutDown, 15⟩] }
#guard nightWork night nightTrain.start nightTrain.blocks == 180
#guard nightTrain.drivingOK night
#guard nightTrain.breaksOK
#guard !({ nightTrain with effectiveRecuperation := false } : Shift).breaksOK
#guard !({ nightTrain with role := .otherCrew } : Shift).drivingOK night

-- Clause 5(a)-(b). The working day, not the driving total, determines the break.
#guard breakMinimum .loneDriver 359 == some 0
#guard breakMinimum .loneDriver 360 == some 30
#guard breakMinimum .loneDriver 480 == some 30
#guard breakMinimum .loneDriver 481 == some 45
#guard breakMinimum .otherCrew 360 == some 0
#guard breakMinimum .otherCrew 361 == some 30
#guard breakMinimum .pairedDriver 481 == none
#guard !({ late 974 with role := .pairedDriver } : Shift).breaksOK
#guard ({ late 974 with role := .pairedDriver, nationalBreaksMet := true } : Shift).breaksOK
#guard !({ late 974 with role := .pairedDriver, nationalBreaksMet := true } : Shift).drivingOK night

private def pauses (role : Role) (gap : Nat) : Shift :=
  { start := 420, role, effectiveRecuperation := true,
    blocks := [⟨.otherWork, 180⟩, ⟨.pause, 15⟩, ⟨.otherWork, gap⟩,
      ⟨.pause, 15⟩, ⟨.otherWork, 181⟩] }

#guard (pauses .otherCrew 0).breaksOK
#guard !(pauses .otherCrew 1).breaksOK
#guard (pauses .loneDriver 1).breaksOK
#guard breakParts [⟨.pause, 15⟩, ⟨.operate, 480⟩, ⟨.pause, 30⟩] == []
#guard !({ late 973 with blocks := [⟨.operate, 240⟩, ⟨.pause, 44⟩, ⟨.operate, 241⟩] } :
  Shift).breaksOK

-- Clause 7. At most 80 hours over two weeks. Each individual shift is within its cap.
private def run (index minutes : Nat) : Shift :=
  { start := day * index + 420, role := .loneDriver, effectiveRecuperation := true,
    blocks := [⟨.operate, 240⟩, ⟨.pause, 45⟩, ⟨.operate, minutes - 240⟩] }

private def fortnight (last : Nat) : List Shift :=
  ([0, 1, 2, 3, 4, 7, 8, 9, 10].map (run · 480)) ++ [run 11 last]

#guard (fortnight 481).all (·.drivingOK night)
#guard rollingDrivingOK (fortnight 480)
#guard !rollingDrivingOK (fortnight 481)
#guard drivingIn 0 week [(week - 35, 90)] == 35
#guard drivingIn week (2 * week) [(week - 35, 90)] == 55
#guard fortnightOK 0 [(0, 2700), (week, 2100)]
#guard !fortnightOK 0 [(0, 2700), (week, 2101)]

-- A fixed split at day 14 misses the violation in the overlapping fortnight.
private def across : List Shift :=
  (fortnight 481).map fun s => { s with start := s.start + week }
#guard fortnightOK 0 (across.flatMap Shift.drivingIntervals)
#guard fortnightOK (2 * week) (across.flatMap Shift.drivingIntervals)
#guard !rollingDrivingOK across

-- Clauses 3 and 4. A five-hour onboard duty followed by uninterrupted rest.
private def turn (start minutes : Nat) (away : Bool := false) (significant : Bool := false)
    (negotiated : Bool := false) : Turn :=
  { shift := { start, role := .otherCrew, blocks := [⟨.otherWork, 300⟩] },
    rest := ⟨minutes, away, significant, negotiated⟩ }

#guard restsOK {} [turn 0 720]
#guard !restsOK {} [turn 0 719]
#guard restsOK {} [turn 0 719, turn 1019 721]
#guard !restsOK {} [turn 0 539, turn 839 901]
#guard !restsOK {} [turn 0 540, turn 840 899]
#guard restsOK {} [turn 0 540, turn 840 900]
#guard !restsOK {} [turn 0 540, turn 841 900]
#guard !restsOK {} [turn 0 480 true]
#guard !restsOK {} [turn 0 479 true, turn 779 720]
#guard restsOK {} [turn 0 480 true, turn 780 720]
#guard !restsOK {} [turn 0 480 true, turn 780 480 true, turn 1560 720]
#guard restsOK {} [turn 0 480 true, turn 780 480 true false true, turn 1560 720]
#guard !restsOK {} [turn 0 480 true, turn 780 480 true false true,
  turn 1560 480 true false true, turn 2340 720]

-- A reduced home rest transfers its deficit across the next away rest.
#guard rosterOK night [turn 0 540, turn 840 480 true, turn 1620 900]
#guard !rosterOK night [turn 0 540, turn 840 480 true, turn 1620 899]
#guard !restsOK {} [turn 0 480 true, turn 780 540 false true, turn 1620 480 true, turn 2400 900]
#guard restsOK {} [turn 0 480 true, turn 780 719, turn 1799 480 true, turn 2579 721]

-- The first deficit has been repaid, but the next reduction must still wait seven days.
private def repeatReduction (start : Nat) : List Turn :=
  [turn 0 540, turn 840 (start - 1140), turn start 540, turn (start + 840) 900]
#guard restsOK {} (repeatReduction week)
#guard !restsOK {} (repeatReduction (week - 1))

-- A long off-duty interval starting too late cannot fix the first 24 hours.
private def longDuty (m : Nat) : Turn :=
  { shift := { start := 0, role := .otherCrew, blocks := [⟨.otherWork, m⟩] },
    rest := { minutes := 900 } }
#guard (longDuty 901).credited == 539
#guard !(longDuty 901).restOK {}
#guard !restsOK {} [{ shift := { start := 0, role := .otherCrew, blocks := [] },
                       rest := { minutes := 720 } }]

-- Clause 6. Weekly rest is 36 hours, not the sum of two shorter runs.
#guard weeklyOK 0 [turn 0 2160]
#guard !weeklyOK 0 [turn 0 2159]
#guard !weeklyOK 0 [turn 0 1080, turn 1380 1080]
#guard !weeklyOK 0 [turn (week - 2459) 2160]

private def pairs (weekends flexible : Nat) : List DoubleRest :=
  List.replicate weekends ⟨3600, true⟩ ++ List.replicate flexible ⟨3600, false⟩

#guard annualOK 52 52 (pairs 12 12)
#guard annualOK 52 52 (pairs 24 0)
#guard !annualOK 51 53 (pairs 12 12)
#guard !annualOK 52 51 (pairs 12 12)
#guard !annualOK 52 52 (pairs 11 13)
#guard !annualOK 52 52 (pairs 12 11)
#guard !annualOK 52 52 (⟨3599, false⟩ :: pairs 12 11)

-- Clause 8. A year crossing leap day takes more than 365 days.
private def daily : DailyRecord :=
  ⟨⟨2023, 3, 1⟩, ⟨2024, 3, 1⟩, true, true, true, true⟩
#guard daily.compliant
#guard !({ daily with retainedThrough := ⟨2024, 2, 29⟩ } : DailyRecord).compliant
#guard !({ daily with actualHoursAvailable := false } : DailyRecord).compliant

-- Art. 2 and Clause 9. Justification never dispenses with the minimum requirements.
#guard protectionOK 5 6 true false
#guard !protectionOK 5 4 true false
#guard protectionOK 5 4 true true
#guard !protectionOK 5 4 false true

-- Arts. 3-7 and Clauses 11-12. Distinguish inclusive and exclusive dates.
example : inForce = ⟨2005, 7, 27⟩ := by decide
example : evaluationAndReview = (⟨2006, 1, 27⟩, ⟨2010, 7, 27⟩) := by decide
#guard reportOK ⟨2011, 7, 26⟩ true true true true
#guard !reportOK ⟨2011, 7, 27⟩ true true true true
#guard !reportOK ⟨2011, 7, 26⟩ false true true true

private def penalties : Penalties := ⟨true, true, true, true, ⟨2008, 7, 27⟩, true⟩
#guard penalties.compliant
#guard !({ penalties with notified := ⟨2008, 7, 28⟩ } : Penalties).compliant
#guard !({ penalties with dissuasive := false } : Penalties).compliant

private def measures : Implementation :=
  ⟨.nationalMeasures ⟨2008, 7, 27⟩ true, true, true, true, true, false, true⟩
#guard measures.compliant
#guard !({ measures with referenceAtPublication := false } : Implementation).compliant
#guard !(Route.nationalMeasures ⟨2008, 7, 27⟩ false).timely
#guard !(Route.socialPartnerAgreement ⟨2008, 7, 28⟩).timely
private def agreement : Implementation :=
  ⟨.socialPartnerAgreement ⟨2008, 7, 27⟩, true, true, true, false, false, false⟩
#guard agreement.compliant
#guard !({ agreement with outcomeGuaranteedAtAllTimes := false } : Implementation).compliant
#guard addressees.contains .france

end EuLaw.Social.RailWorkingTime.Tests
