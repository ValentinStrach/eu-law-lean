import EuLawLean.Aviation.Slots

/-!
# Regulation (EEC) No 95/93: concrete cases

Airports, carriers and figures are hypothetical but realistic.
-/

namespace EuLaw.Aviation.Slots.Tests

open EuLaw.Time
open EuLaw.Aviation.Slots

-- Art. 2(d), Assumption 1: the season convention matches every boundary named in the
-- amending acts (2021/250, 2021/1889, 2022/255, 2022/2038).
#guard (Season.summer 2021).start = ⟨2021, 3, 28⟩
#guard (Season.summer 2021).last = ⟨2021, 10, 30⟩
#guard (Season.winter 2021).start = ⟨2021, 10, 31⟩
#guard (Season.winter 2021).last = ⟨2022, 3, 26⟩
#guard (Season.summer 2022).start = ⟨2022, 3, 27⟩
#guard (Season.summer 2022).last = ⟨2022, 10, 29⟩
#guard (Season.winter 2022).start = ⟨2022, 10, 30⟩
#guard (Season.winter 2022).last = ⟨2023, 3, 25⟩
#guard (Season.summer 2023).last = ⟨2023, 10, 28⟩
#guard (Season.winter 2020).last = ⟨2021, 3, 27⟩
#guard (Season.summer 2020).last = ⟨2020, 10, 24⟩

-- Art. 2(d): the periods of 2026 and 2027.
#guard (Season.summer 2026).start = ⟨2026, 3, 29⟩
#guard (Season.summer 2026).last = ⟨2026, 10, 24⟩
#guard (Season.winter 2026).start = ⟨2026, 10, 25⟩
#guard (Season.winter 2026).last = ⟨2027, 3, 27⟩
#guard Season.ofDate ⟨2026, 12, 11⟩ = .winter 2026
#guard Season.ofDate ⟨2026, 7, 1⟩ = .summer 2026
#guard Season.ofDate ⟨2027, 3, 27⟩ = .winter 2026
#guard Season.ofDate ⟨2027, 3, 28⟩ = .summer 2027
#guard (Season.ofDate ⟨2026, 1, 15⟩) = .winter 2025
#guard (Season.summer 2026).nextEquivalent = .summer 2027

-- Art. 2(f)(i), 10(3), 14(2): cut-off dates.
#guard (Season.summer 2027).cutoff = ⟨2027, 1, 31⟩
#guard (Season.winter 2026).cutoff = ⟨2026, 8, 31⟩

-- Art. 2(k): series of slots.
#guard isSeries 30 true
#guard isSeries 5 true
#guard !isSeries 4 true
#guard !isSeries 30 false

-- Art. 10a: the dated use rates.
#guard useRuleOf (.summer 2019) = .rate 80
#guard useRuleOf (.summer 2020) = .deemedOperated
#guard useRuleOf (.winter 2020) = .deemedOperated
#guard useRuleOf (.summer 2021) = .rate 50
#guard useRuleOf (.winter 2021) = .rate 50
#guard useRuleOf (.summer 2022) = .rate 64
#guard useRuleOf (.winter 2022) = .rate 75
#guard useRuleOf (.summer 2023) = .rate 80
#guard useRuleOf (.summer 2026) = .rate 80
#guard useRuleOf (.winter 2026) = .rate 80

-- Art. 10a(1), (2), (4) (2021/250): deemed operated slots.
#guard deemedOperatedSlot ⟨2020, 3, 15⟩ false false
#guard !deemedOperatedSlot ⟨2020, 5, 15⟩ false false
#guard deemedOperatedSlot ⟨2020, 5, 15⟩ false true
#guard deemedOperatedSlot ⟨2020, 2, 10⟩ true false
#guard !deemedOperatedSlot ⟨2020, 2, 10⟩ false false
#guard !deemedOperatedSlot ⟨2021, 3, 28⟩ false true

-- Art. 8(2), 10(2): a daily morning rotation of 30 slots, 24 operated (exactly 80 %).
def morning : Series :=
  { scheduledOrProgrammed := true, allocated := 30, returnedBeforeCutoff := 0, operated := 24,
    justifiedUnused := 0, notHandedBack := 0, sanctioned := false, wetLeaseDerogation := false,
    requestedInTime := true, lostStatus := false }
#guard retainsPrecedence (.summer 2026) morning
def morning23 : Series := { morning with operated := 23 }
#guard !retainsPrecedence (.summer 2026) morning23
-- Art. 8(2): a charter flown for a private event is not a scheduled or programmed service.
def adHoc : Series := { morning with scheduledOrProgrammed := false }
#guard !retainsPrecedence (.summer 2026) adHoc
-- Art. 8(2), Art. 7(1): no precedence if the series is not requested in time.
def late : Series := { morning with requestedInTime := false }
#guard !retainsPrecedence (.winter 2026) late

-- Art. 10(3): five slots returned before 31 January leave 25; 20 operated is exactly 80 %.
def returned : Series := { morning with returnedBeforeCutoff := 5, operated := 20 }
#guard retainsPrecedence (.summer 2026) returned

-- Art. 10a(3): 15 of 20 (75 %) kept the series in winter 2022/2023 but not in winter 2026/2027.
def threeQuarters : Series :=
  { morning with allocated := 20, operated := 15 }
#guard retainsPrecedence (.winter 2022) threeQuarters
#guard !retainsPrecedence (.winter 2026) threeQuarters
#guard retainsPrecedence (.summer 2022) { threeQuarters with operated := 13 }
#guard !retainsPrecedence (.summer 2022) { threeQuarters with operated := 12 }
#guard retainsPrecedence (.summer 2021) { threeQuarters with operated := 10 }

-- Art. 10a(7) (2022/2038): withholding four slots restores 80 % in winter 2022/2023.
def withheld : Series := { threeQuarters with notHandedBack := 4 }
#guard !retainsPrecedence (.winter 2022) withheld
#guard retainsPrecedence (.winter 2022) { threeQuarters with notHandedBack := 3 }

-- Art. 10a(1), (4) (2021/250): summer 2020, nothing flown, all unused slots returned.
def grounded2020 : Series := { morning with operated := 0 }
#guard retainsPrecedence (.summer 2020) grounded2020
-- Assumption 3: ten unused slots of thirty not returned: only 20 deemed operated (67 %).
#guard !retainsPrecedence (.summer 2020) { grounded2020 with notHandedBack := 10 }

-- Art. 10(4)(a), (4b): an airport closure justifies eight unused slots in summer 2026.
def closure : Series := { morning with operated := 16, justifiedUnused := 8 }
#guard retainsPrecedence (.summer 2026) closure
-- Art. 10(4c): a carrier under restrictive measures cannot invoke the closure ...
def sanctionedClosure : Series := { closure with sanctioned := true }
#guard !retainsPrecedence (.summer 2026) sanctionedClosure
-- ... unless it flies wet-leased aircraft of an unimpeded carrier.
#guard retainsPrecedence (.summer 2026) { sanctionedClosure with wetLeaseDerogation := true }

-- Art. 14(4): loss of status for repeated intentional misuse.
#guard !retainsPrecedence (.summer 2026) { morning with lostStatus := true }

-- Art. 10(4), last subparagraph: Ukraine, airspace reopening 1 June 2026, airport 15 June:
-- justified until 16 weeks after 15 June 2026.
#guard ukraineJustificationEnd ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ⟨2026, 10, 5⟩
#guard ukraineJustificationEnd ⟨2026, 6, 15⟩ ⟨2026, 6, 1⟩ = ⟨2026, 10, 5⟩

-- Art. 10(4a): the COVID-19 justification is spent.
#guard covidJustificationApplies ⟨2023, 5, 1⟩
#guard !covidJustificationApplies ⟨2026, 5, 1⟩

-- Art. 10a(7): hand back at least three weeks before operation.
#guard handBackDeadline ⟨2022, 12, 22⟩ = (Date.toDays ⟨2022, 12, 1⟩)

-- Art. 12a(2): the delegation ended before summer 2026.
#guard decide (delegationEnd < (Season.summer 2026).start)

-- Art. 2(b)(i): a carrier that would hold four slots that day if the request were accepted is
-- a new entrant; with five it is not.
def newcomer : Request :=
  { series := true, heldAtAirport := 4, heldOnService := 4, otherEnd := .thirdCountry,
    otherEndRegional := false, competitors := 5, airportShareBp := 40, systemShareBp := 30,
    groupShareBp := 40, refusedOfferWithinHour := false }
#guard newcomer.newEntrant ⟨2026, 7, 1⟩
def five : Request := { newcomer with heldAtAirport := 5 }
#guard !five.newEntrant ⟨2026, 7, 1⟩
-- Art. 2(ba): the same carrier with six slots was a new entrant in summer 2022.
def six : Request := { newcomer with heldAtAirport := 6 }
#guard six.newEntrant ⟨2022, 7, 1⟩
#guard !six.newEntrant ⟨2026, 7, 1⟩

-- Art. 2(b)(ii): a service to another Union airport with two competitors, four slots on it,
-- although twelve slots at the airport.
def intraUnion : Request :=
  { newcomer with heldAtAirport := 12, otherEnd := .memberState, competitors := 2 }
#guard intraUnion.newEntrant ⟨2026, 7, 1⟩
#guard !({ intraUnion with competitors := 3 } : Request).newEntrant ⟨2026, 7, 1⟩
-- Art. 2(b)(iii): a regional service with no competitor.
def regional : Request :=
  { newcomer with heldAtAirport := 12, otherEndRegional := true, competitors := 0 }
#guard regional.newEntrant ⟨2026, 7, 1⟩
-- Art. 2(b), last subparagraph: 4.5 % of the airport system's slots excludes the status.
#guard !({ newcomer with systemShareBp := 450 } : Request).newEntrant ⟨2026, 7, 1⟩
-- Art. 10(7): refusing an offer 40 minutes from the requested time ends the status.
#guard !({ newcomer with refusedOfferWithinHour := true } : Request).newEntrant ⟨2026, 7, 1⟩
-- Art. 10(6), second subparagraph: preference for (i) with (ii).
def both : Request := { intraUnion with heldAtAirport := 4 }
#guard both.preferred ⟨2026, 7, 1⟩
#guard !intraUnion.preferred ⟨2026, 7, 1⟩

-- Art. 10(6): a pool of 41 slots; new entrants request 30, receive 20, others 21.
#guard newEntrantAllocation 41 30 = 20
#guard otherAllocation 41 30 = 21
-- New entrants request only 8: all are met first.
#guard newEntrantAllocation 41 8 = 8
#guard otherAllocation 41 8 = 33

-- Art. 8a(3)(c): a new entrant's exchange in its first period without better timings fails.
def swap : MobilityCase :=
  { kind := .exchange, newEntrantSlot := true, routeLimb := false, periodsElapsed := 1,
    bankruptTakeover := false, samePriority := false, improvesTimings := false,
    confirmed := true, noPrejudice := true, art9Respected := true }
#guard !swap.effective
#guard ({ swap with improvesTimings := true } : MobilityCase).effective
#guard ({ swap with periodsElapsed := 2 } : MobilityCase).effective
-- Art. 8a(3)(a): a transfer to a subsidiary is locked, a bankruptcy take-over is not.
def toSubsidiary : MobilityCase := { swap with kind := .intraGroup }
#guard !toSubsidiary.effective
#guard ({ toSubsidiary with kind := .takeover, bankruptTakeover := true } : MobilityCase).effective
-- Art. 8a(3)(b): a route change of (ii) slots needs the same priority on the new route.
def reroute : MobilityCase := { swap with kind := .routeChange, routeLimb := true }
#guard !reroute.effective
#guard ({ reroute with samePriority := true } : MobilityCase).effective
-- Art. 8a(2): no effect before the coordinator confirms.
#guard !({ swap with periodsElapsed := 3, confirmed := false } : MobilityCase).effective

-- Art. 3: designation of a coordinated airport.
def congested : CapacitySituation :=
  { analysisDone := true, problemPeriods := 2, seriousShortfall := true,
    shortTermSolution := false, exceptional := false, sufficientCapacity := false }
#guard congested.mayCoordinate
#guard congested.staysCoordinated
#guard !({ congested with sufficientCapacity := true } : CapacitySituation).staysCoordinated
#guard !({ congested with analysisDone := false } : CapacitySituation).mayCoordinate
#guard ({ congested with shortTermSolution := true, exceptional := true } : CapacitySituation).mayCoordinate
-- Art. 3(3)(i): carriers with 52 % of operations request an analysis on 15 January 2026.
#guard analysisMandatory 5200 false false
#guard !analysisMandatory 5000 false false
#guard analysisDeadline [] ⟨2026, 1, 15⟩ = ⟨2026, 7, 15⟩

-- Art. 4: a coordinator financed by the hub carrier is not independent.
def hubFunded : Coordinator :=
  { functionallySeparated := true, independentFinancing := false, neutral := true,
    soleAllocator := true }
#guard !hubFunded.compliant
#guard ({ hubFunded with independentFinancing := true } : Coordinator).compliant

-- Art. 14(2): no licence and no statement on 31 August: withdrawn.
#guard withdrawForNoLicence false false
#guard !withdrawForNoLicence false true
-- Art. 14(3): exchanged slots not used as intended are withdrawn.
#guard withdrawExchanged true false
#guard !withdrawExchanged true true
-- Art. 10(3): a series entirely returned before the cut-off gives no precedence.
#guard !retainsPrecedence (.summer 2026) { morning with returnedBeforeCutoff := 30, operated := 0 }
-- Art. 14(4): misuse after a hearing and a single warning.
def offSlot : Misuse :=
  { repeated := true, intentional := true, significantDeviation := true, prejudice := true,
    heard := true, warned := true }
#guard offSlot.mayWithdraw
#guard !({ offSlot with intentional := false } : Misuse).losesStatus
-- Art. 14(6): a 30-week series unused after 6 weeks (42 of 210 days, 20 %) must be pooled.
#guard mustPoolUnused 210 42 0 false true
#guard !mustPoolUnused 210 41 0 false true
#guard !mustPoolUnused 210 42 0 true true
-- Art. 14(6), first subparagraph: 10 of 30 flown, 10 left: 80 % cannot be reached.
#guard mayWithdrawUnachievable 80 30 10 10 true
#guard !mayWithdrawUnachievable 80 30 10 14 true

-- Art. 15: entry into force on 21 February 1993.
#guard entryIntoForce = ⟨1993, 2, 21⟩

end EuLaw.Aviation.Slots.Tests
