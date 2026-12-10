import EuLawLean.Energy.OldRegs

/-!
# Old energy acts: tests

Worked cases for `OldRegs.lean`. The summer-time dates are checked against the Commission
communications under Art. 4 of Directive 2000/84/EC (52021XC0427(01) for 2022 to 2026 and
C/2026/1660 of 18 March 2026 for 2027 to 2031); thresholds and rates against the OJ texts
retrieved from CELLAR.
-/

namespace EuLaw.Energy.OldRegsTests

open EuLaw.Time EuLaw.Energy

/-! ## Directive 2000/84/EC -/

section
open SummerTime

-- First year of the Directive: 31 March and 27 October 2002.
#guard startDate 2002 == ⟨2002, 3, 31⟩ && endDate 2002 == ⟨2002, 10, 27⟩
-- Schedule 2022 to 2026 (communication of 2021).
#guard startDate 2022 == ⟨2022, 3, 27⟩ && endDate 2022 == ⟨2022, 10, 30⟩
#guard startDate 2023 == ⟨2023, 3, 26⟩ && endDate 2023 == ⟨2023, 10, 29⟩
#guard startDate 2024 == ⟨2024, 3, 31⟩ && endDate 2024 == ⟨2024, 10, 27⟩
#guard startDate 2025 == ⟨2025, 3, 30⟩ && endDate 2025 == ⟨2025, 10, 26⟩
#guard startDate 2026 == ⟨2026, 3, 29⟩ && endDate 2026 == ⟨2026, 10, 25⟩
-- Schedule 2027 to 2031 (C/2026/1660).
#guard startDate 2027 == ⟨2027, 3, 28⟩ && endDate 2027 == ⟨2027, 10, 31⟩
#guard startDate 2028 == ⟨2028, 3, 26⟩ && endDate 2028 == ⟨2028, 10, 29⟩
#guard startDate 2029 == ⟨2029, 3, 25⟩ && endDate 2029 == ⟨2029, 10, 28⟩
#guard startDate 2030 == ⟨2030, 3, 31⟩ && endDate 2030 == ⟨2030, 10, 27⟩
#guard startDate 2031 == ⟨2031, 3, 30⟩ && endDate 2031 == ⟨2031, 10, 26⟩
-- All Sundays (also proved for every year by `startDate_sunday`, `endDate_sunday`).
#guard (startDate 2031).weekday == .sunday && (endDate 2027).weekday == .sunday

-- 2027: 31 weeks of summer time (28 March to 31 October); 2026: 30 weeks.
#guard (endDate 2027).toDays - (startDate 2027).toDays == 217
#guard (endDate 2026).toDays - (startDate 2026).toDays == 210

-- Today (10 December 2026) is in winter time; 1 July 2026 noon UTC in summer time.
#guard !inSummerTime (instant ⟨2026, 12, 10⟩ 720)
#guard inSummerTime (instant ⟨2026, 7, 1⟩ 720)
-- Before 2002 the Directive does not apply (Directive 97/44/EC governed 1998 to 2001).
#guard !inSummerTime (instant ⟨2001, 7, 1⟩ 720)
-- 00:59 UTC on 29 March 2026: still winter time; 01:00: summer time.
#guard !inSummerTime (instant ⟨2026, 3, 29⟩ 59) && inSummerTime (instant ⟨2026, 3, 29⟩ 60)

-- CET (60 minutes ahead): on 28 March 2027 the clock jumps from 01:59 to 03:00 local time.
#guard localClock .european 60 (startInstant 2027 - 1) % 1440 == 119
#guard localClock .european 60 (startInstant 2027) % 1440 == 180
-- In October it goes back from 02:59 to 02:00 local summer time.
#guard localClock .european 60 (endInstant 2027 - 1) % 1440 == 179
#guard localClock .european 60 (endInstant 2027) % 1440 == 120
-- WET (Ireland, Portugal): 01:00 to 02:00; EET: 03:00 to 04:00, at the same instant.
#guard localClock .european 0 (startInstant 2027) % 1440 == 120
#guard localClock .european 120 (startInstant 2027) % 1440 == 240
-- Overseas territories (Art. 6): no change.
#guard localClock .overseas 0 (startInstant 2027) % 1440 == 60

-- Art. 4: the 2026 communication is timetable 5 (2027 to 2031), published in 2026.
#guard timetableIndex 2027 == 5 && timetableIndex 2031 == 5 && timetableIndex 2032 == 6
#guard timetableFirstYear 5 == 2027 && timetablePublicationYear 5 == 2026
#guard timetablePublicationYear 0 == 2001

end

/-! ## Regulation (EC) No 2964/95 -/

section
open CrudeOil

def brent (company barrels cif : Nat) : Cargo :=
  { origin := .thirdCountry, company, crude := "Brent", apiTenths := 380, barrels,
    cifCents := cif, sulphurBp := 37 }

def cargoes : List Cargo :=
  [ brent 1 600000 8000, brent 2 300000 8300, brent 3 100000 7900,
    { brent 4 500000 7000 with transit := true },
    { brent 5 200000 7500 with origin := .memberStateSeabed },
    { brent 6 100000 8100 with origin := .otherMemberState } ]

-- Transit and own-seabed oil are left out (Art. 4(2), (3)); a delivery from another Member
-- State counts.
#guard (cargoes.filter reportable).length == 4
#guard (aggregate "Brent" cargoes).barrels == 1100000
#guard (aggregate "Brent" cargoes).companies == 4
-- Volume-weighted average cif: (600000*8000 + 300000*8300 + 100000*7900 + 100000*8100)
-- / 1100000 = 8081 cents (rounded down).
#guard (aggregate "Brent" cargoes).avgCifCents == 8081
#guard publishable (aggregate "Brent" cargoes)
-- Two undertakings only: not publishable (Art. 9(1)).
#guard !publishable (aggregate "Brent" [brent 1 10 1, brent 2 10 1, brent 1 5 1])
-- Processing contract for full re-export: excluded.
#guard !reportable { brent 7 1000 8000 with processingForExport := true }

-- Art. 7 with Reg. 1182/71: January 2026 data, end of month 31 January, one month to
-- Saturday 28 February 2026, extended to Monday 2 March 2026.
#guard forwardDeadline [] 2026 1 == ⟨2026, 3, 2⟩
-- November 2026 data: Wednesday 30 December 2026.
#guard forwardDeadline [] 2026 11 == ⟨2026, 12, 30⟩
#guard reportingPeriodValid 31 && !reportingPeriodValid 32

end

/-! ## Regulation (Euratom) No 2587/1999 -/

section
open Investment

def proj (s : Sector) (a : Aim) (k : Kind) (meur : Nat) : Project :=
  { sector := s, aim := a, kind := k, expenditure := [meur * 1000000] }

-- New reactor of EUR 150 million: communication under Art. 41, discussed under Art. 43.
#guard outcome (proj .reactors .createCapacity .newInstallation 150) == .communication
-- New reactor of EUR 80 million: below EUR 100 million, voluntary declaration (Art. 1(4)).
#guard outcome (proj .reactors .createCapacity .newInstallation 80) == .voluntary
-- Power uprate of a reactor costing EUR 45 million: above EUR 40 million, communication.
#guard outcome (proj .reactors .increaseCapacity .replacementOrConversion 45) == .communication
-- Mining project of exactly EUR 40 million does not "exceed" the threshold.
#guard outcome (proj .uraniumMining .createCapacity .newInstallation 40) == .none
#guard outcome (proj .uraniumMining .createCapacity .newInstallation 41) == .communication
-- Enrichment replacement of EUR 75 million: above column III (70).
#guard outcome (proj .enrichment .maintainCapacity .replacementOrConversion 75) == .communication
-- Decommissioning a reactor: EUR 500 million, declaration; EUR 30 million, voluntary.
#guard outcome (proj .reactors .decommissioning .newInstallation 500) == .declaration
#guard outcome (proj .reactors .decommissioning .newInstallation 30) == .voluntary
-- Art. 2: expenditure spread over years is added up.
#guard outcome { sector := .wasteProcessing, aim := .wasteFacility, kind := .newInstallation,
                 expenditure := [20000000, 20000000, 15000000] } == .communication
-- Art. 42 Euratom: first supplier contract on 31 May 2027, communication by 28 February 2027.
#guard latestCommunication ⟨2027, 5, 31⟩ == ⟨2027, 2, 28⟩
#guard latestCommunication ⟨2027, 2, 15⟩ == ⟨2026, 11, 15⟩
-- Art. 5: applicable from 9 March 2000.
#guard applicationDate == ⟨2000, 3, 9⟩

end

/-! ## Regulation No 7/63/Euratom -/

section
open Arbitration

-- Art. 1(4), with 27 voting Members of the Court (assumption): the first ballot needs 14
-- votes, the second more votes for than against.
#guard proposed 27 1 14 13 && !proposed 27 1 13 2 && proposed 27 2 10 9
-- Appointment on Monday 1 March 2027: acceptance by Wednesday 31 March 2027.
#guard acceptanceDeadline [] ⟨2027, 3, 1⟩ == ⟨2027, 3, 31⟩
#guard appointmentStands [] ⟨2027, 3, 1⟩ (some ⟨2027, 3, 31⟩)
#guard !appointmentStands [] ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩)
-- List drawn up on 15 June 2027: governments informed by 15 April 2027.
#guard informGovernmentsBy ⟨2027, 6, 15⟩ == ⟨2027, 4, 15⟩
-- Naming the arbitrators: notice on 31 January 2027, one month (28 February) or, extended,
-- two (31 March).
#guard namingDeadline ⟨2027, 1, 31⟩ false == ⟨2027, 2, 28⟩
#guard namingDeadline ⟨2027, 1, 31⟩ true == ⟨2027, 3, 31⟩
-- Boards: 3, 1 or 5 arbitrators; 2 votes of 3 decide.
#guard decided .standard 2 && !decided .standard 1 && decided .five 3 && decided .sole 1
#guard deprived 38 38 && !deprived 37 38
#guard !mayRequestOtherLanguage .commission && mayRequestOtherLanguage .applicant
#guard appealDeadline ⟨2027, 9, 30⟩ == ⟨2027, 10, 30⟩
#guard courtFee == 0

end

/-! ## Regulations (EEC) No 625/83 and No 1890/84 -/

section
open EnergyStrategy

-- Art. 4(3): public expenditure of 100 million ECU: at most 70 (1983) or 60 (1984).
#guard maxContribution .reg625_83 100 == 70 && maxContribution .reg1890_84 100 == 60
-- 625/83: 90 % advance, 10 % balance.
#guard advance .reg625_83 50 false 0 false == 45 && balance .reg625_83 50 false 0 false == 5
-- 1890/84, project not started: 50 % on decision, 90 % once half the expenditure is made.
#guard advance .reg1890_84 100 false 0 false == 50
#guard advance .reg1890_84 100 false 0 true == 90
-- 1890/84, project started with a Community share of 95 committed: capped at 90 %.
#guard advance .reg1890_84 100 true 95 false == 90
#guard advance .reg1890_84 100 true 30 false == 30

def project : Project :=
  { publicFunding := true, energyPolicyObjectives := true, communityInterest := true,
    compatibleWithOtherPolicies := true, noDistortion := true,
    initiated := ⟨1983, 6, 1⟩ }

#guard eligible .reg625_83 project && eligible .reg1890_84 project
-- Initiated on 1 January 1983 itself: not "after" that date.
#guard !eligible .reg1890_84 { project with initiated := ⟨1983, 1, 1⟩ }
-- Completed on 3 July 1984, before entry into force on 4 July 1984: excluded.
#guard !eligible .reg1890_84 { project with completed := some ⟨1984, 7, 3⟩ }
#guard eligible .reg1890_84 { project with completed := some ⟨1984, 7, 4⟩ }
-- Research without dissemination arrangements: excluded (Art. 3(2)).
#guard !eligible .reg625_83
  { project with demonstrationOrResearch := true, disseminationArranged := false }
-- 625/83 Art. 8(3): decision communicated to the Council on 1 June 1983, deferral to
-- 1 August 1983 at most.
#guard contestedApplication .reg625_83 ⟨1983, 5, 20⟩ ⟨1983, 6, 1⟩ == ⟨1983, 8, 1⟩
#guard contestedApplication .reg1890_84 ⟨1984, 9, 1⟩ ⟨1984, 9, 1⟩ == ⟨1984, 9, 1⟩
-- Art. 10: first six-monthly report on 19 September 1983; 3 years of retention.
#guard reportDue .reg625_83 1 == ⟨1983, 9, 19⟩
#guard retentionEnd ⟨1986, 2, 1⟩ == ⟨1989, 2, 1⟩

end

end EuLaw.Energy.OldRegsTests
