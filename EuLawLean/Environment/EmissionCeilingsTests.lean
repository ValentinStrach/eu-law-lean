import EuLawLean.Environment.EmissionCeilings

/-! Tests for Directive (EU) 2016/2284 (NEC Directive), consolidated 02016L2284-20240206. -/

namespace EuLaw.Environment.EmissionCeilings

open EuLaw.Time

-- Annex II: 28 rows, 27 current Member States, 5 pollutants.
#guard MemberState.all.length == 28
#guard currentMemberStates.length == 27
#guard Pollutant.all.length == 5

-- Annex II, Table A: spot checks.
#guard commitment .belgium .so2 .from2020 == 43
#guard commitment .belgium .so2 .from2030 == 66
#guard commitment .germany .nox .from2030 == 65
#guard commitment .malta .so2 .from2030 == 95
#guard commitment .latvia .so2 .from2020 == 8
#guard commitment .luxembourg .nox .from2030 == 83
#guard commitment .greece .nmvoc .from2020 == 54
#guard commitment .netherlands .nmvoc .from2030 == 15

-- Annex II, Table B: spot checks.
#guard commitment .denmark .nh3 .from2020 == 24
#guard commitment .hungary .nh3 .from2030 == 32
#guard commitment .cyprus .pm25 .from2030 == 70
#guard commitment .sweden .pm25 .from2020 == 19
#guard commitment .czechRepublic .pm25 .from2030 == 60
#guard eu28.get .pm25 .from2030 == 49
#guard eu28.get .so2 .from2030 == 79

-- Annex II: 140 cells per column; the ties are exactly seven; no cell decreases.
#guard (MemberState.all.flatMap fun ms => Pollutant.all.map fun p => (ms, p)).length == 140
#guard ((MemberState.all.flatMap fun ms => Pollutant.all.map fun p => (ms, p)).filter
  fun x => commitment x.1 x.2 .from2020 == commitment x.1 x.2 .from2030) == ties
#guard (MemberState.all.flatMap fun ms => Pollutant.all.map fun p => (ms, p)).all
  fun x => commitment x.1 x.2 .from2020 ≤ commitment x.1 x.2 .from2030
-- The largest tightening is Czech Republic PM2,5 (17 % to 60 %), 43 points; Hungary and Poland
-- PM2,5 follow with 42.
#guard (MemberState.all.flatMap fun ms => Pollutant.all.map fun p => (ms, p)).all
  fun x => commitment x.1 x.2 .from2030 - commitment x.1 x.2 .from2020 ≤ 43
#guard commitment .czechRepublic .pm25 .from2030 - commitment .czechRepublic .pm25 .from2020 == 43
#guard commitment .hungary .pm25 .from2030 - commitment .hungary .pm25 .from2020 == 42
#guard commitment .poland .pm25 .from2030 - commitment .poland .pm25 .from2020 == 42

-- Art. 4(1): the column of each year.
#guard yearCommitment .france .nox 2019 == none
#guard yearCommitment .france .nox 2020 == some 50
#guard yearCommitment .france .nox 2029 == some 50
#guard yearCommitment .france .nox 2030 == some 69
#guard yearCommitment .france .nox 2045 == some 69
#guard ceilingRegime 2015 == .dir2001_81
#guard ceilingRegime 2024 == .annexII2020
#guard ceilingRegime 2031 == .annexII2030

-- Art. 4(1): Germany, NOx, base 2005 = 1500 kt. 2020 to 2029 needs at most 915 kt (39 %),
-- from 2030 at most 525 kt (65 %).
#guard compliesArt4 .germany .nox 2022 1500 915 == some true
#guard compliesArt4 .germany .nox 2022 1500 916 == some false
#guard compliesArt4 .germany .nox 2030 1500 525 == some true
#guard compliesArt4 .germany .nox 2030 1500 600 == some false
#guard compliesArt4 .germany .nox 2018 1500 1500 == none

-- Art. 4(2): 2025 indicative level for Germany NOx is halfway: 1500 * (61 + 35) / 200 = 720 kt.
#guard indicative2025 .germany .nox 1500 720
#guard !indicative2025 .germany .nox 1500 721
#guard deviationExplanationRequired .germany .nox 1500 800
#guard !deviationExplanationRequired .germany .nox 1500 700
-- Sweden SO2 (22 % both columns): the trajectory is flat at 78 % of 2005.
#guard indicative2025 .sweden .so2 100 78
#guard !indicative2025 .sweden .so2 100 79
#guard nonLinearAllowed true true true true
#guard !nonLinearAllowed true false true true
-- No trajectory outside 2020 to 2030.
#guard !onTrajectory 100 1 22 22 2040
#guard !onTrajectory 100 1 22 22 2010

-- Art. 4(3): exclusions.
/-- Fixture for Art. 4(3): an inventory with every excluded category. -/
def inv : List Emission :=
  [⟨.other, 400⟩, ⟨.aviationLTO, 10⟩, ⟨.aviationBeyondLTO, 50⟩, ⟨.internationalMaritime, 80⟩,
   ⟨.maritimeOutermost, 5⟩, ⟨.manureManagement, 30⟩, ⟨.agriculturalSoils, 20⟩]
#guard total inv == 595
#guard accountedTotal .nox inv == 410
#guard accountedTotal .nh3 inv == 460
#guard accountedTotal .nmvoc inv == 410
#guard accountedTotal .so2 inv == 460

-- Art. 2: scope.
#guard inScope .exclusiveEconomicZone
#guard !inScope .azores
#guard !inScope .canaryIslands

-- Annex II footnote (*1).
#guard basisAllowed false .fuelsSold
#guard !basisAllowed false .fuelsUsed
#guard basisAllowed true .fuelsUsed

-- Art. 5(1): adjustments.
/-- Fixture for Art. 5(1): an emission-factor adjustment with a norm mismatch. -/
def adjEF : Adjustment :=
  ⟨.differentEmissionFactors, true, true, true, false, true, false, true, 40⟩
#guard adjustmentAdmissible 2023 adjEF
-- From 2025 the norm mismatch needs 5(1)(a) as well.
#guard !adjustmentAdmissible 2026 adjEF
#guard adjustmentAdmissible 2026 { adjEF with notDomestic := true }
/-- Fixture for Art. 5(1) and Annex IV, Part 4, point 1(d)(i): a new source category. -/
def adjNew : Adjustment :=
  ⟨.newSourceCategory, true, true, true, true, false, false, false, 40⟩
-- A source already inventoried when the commitment was set is not new.
#guard !adjustmentAdmissible 2022 adjNew
#guard adjustmentAdmissible 2022 { adjNew with sourceInventoriedWhenSet := false }
#guard adjustedEmissions 100 adjEF == 60
#guard commitmentSetOn .from2020 == some ⟨2012, 5, 4⟩
#guard commitmentSetOn .from2030 == none

-- Art. 5(2): averaging. Base 100, commitment 50 %: level 50. A cold-winter year of 60 is saved
-- by neighbours of 40 and 45 (average 48.3), but not by 50 and 45 (average 51.7).
#guard !meetsReduction 100 60 50
#guard compliesArt5_2 true 100 50 40 60 45
#guard !compliesArt5_2 true 100 50 50 60 45
#guard !compliesArt5_2 false 100 50 40 60 45

-- Art. 5(3) and (4).
#guard deemedCompliantArt5_3 ⟨true, true, 10, 12, 3⟩
#guard !deemedCompliantArt5_3 ⟨true, true, 10, 12, 6⟩
#guard !deemedCompliantArt5_3 ⟨true, true, 13, 12, 1⟩
#guard !deemedCompliantArt5_3 ⟨false, true, 10, 12, 1⟩
#guard deemedCompliantArt5_4 ⟨true, true, true, true, 3⟩
#guard !deemedCompliantArt5_4 ⟨true, true, true, true, 4⟩
#guard !deemedCompliantArt5_4 ⟨true, false, true, true, 1⟩

-- Art. 5(5) and (6).
#guard flexibilityNoticeDeadline 2026 == ⟨2026, 2, 15⟩
#guard noticeInTime 2026 ⟨2026, 2, 15⟩
#guard !noticeInTime 2026 ⟨2026, 2, 16⟩
-- Report received 15 March 2026: nine months end on Tuesday 15 December 2026.
#guard refusalDeadline [] ⟨2026, 3, 15⟩ == ⟨2026, 12, 15⟩
-- Received 15 March 2025: 15 December 2025 is a Monday.
#guard refusalDeadline [] ⟨2025, 3, 15⟩ == ⟨2025, 12, 15⟩
-- Received 13 March 2027: 13 December 2027 is a Monday.
#guard refusalDeadline [] ⟨2027, 3, 13⟩ == ⟨2027, 12, 13⟩
-- Received 12 March 2027: 12 December 2027 is a Sunday, so the period ends on Monday 13 December.
#guard refusalDeadline [] ⟨2027, 3, 12⟩ == ⟨2027, 12, 13⟩
#guard reviewOutcome [] ⟨2026, 3, 15⟩ (some ⟨2026, 12, 1⟩) == .refused
#guard reviewOutcome [] ⟨2026, 3, 15⟩ (some ⟨2026, 12, 16⟩) == .accepted
#guard reviewOutcome [] ⟨2026, 3, 15⟩ none == .accepted

-- Annex I reporting dates.
#guard reportingDate .inventoryA 2027 == some ⟨2027, 2, 15⟩
#guard reportingDate .inventoryB 2016 == none
#guard reportingDate .informativeReport 2027 == some ⟨2027, 3, 15⟩
#guard reportingDate .gridded 2025 == some ⟨2025, 5, 1⟩
#guard reportingDate .gridded 2027 == none
#guard reportingDate .largePointSources 2029 == some ⟨2029, 5, 1⟩
#guard reportingDate .projections 2027 == some ⟨2027, 3, 15⟩
#guard reportingDate .projections 2026 == none
#guard lastInventoryYear 2027 == 2025
#guard seriesStart true == 2000
#guard seriesStart false == 1990
#guard projectionYears.contains 2025
-- Resubmission within four weeks of 15 February 2027 (Monday): Monday 15 March 2027.
#guard resubmissionDeadline [] .inventoryA 2027 == some ⟨2027, 3, 15⟩
#guard resubmissionDeadline [] .inventoryB 2027 == none
-- Four weeks from 1 May 2025 end on Thursday 29 May 2025.
#guard resubmissionDeadline [] .gridded 2025 == some ⟨2025, 5, 29⟩

-- Arts. 6 and 10.
#guard firstProgrammeDue == ⟨2019, 4, 1⟩
-- Programme adopted 1 April 2019: update due 1 April 2023 (a Saturday), so Monday 3 April 2023.
#guard programmeUpdateDue [] ⟨2019, 4, 1⟩ == ⟨2023, 4, 3⟩
#guard measuresUpdateDue [] ⟨2026, 2, 15⟩ true == some ⟨2027, 8, 16⟩
#guard measuresUpdateDue [] ⟨2026, 2, 15⟩ false == none
#guard updatedProgrammeDue [] ⟨2027, 6, 10⟩ == ⟨2027, 8, 10⟩
#guard monitoringSitesDue 2 == ⟨2026, 7, 1⟩
#guard monitoringDataDue 2 == ⟨2027, 7, 1⟩
#guard commissionReportDue 1 == ⟨2024, 4, 1⟩
#guard reviewDeadline == ⟨2025, 12, 31⟩

-- Arts. 20 to 22.
#guard entryIntoForce == ⟨2016, 12, 31⟩
#guard transpositionDeadline == ⟨2018, 7, 1⟩
#guard reportingTranspositionDeadline == ⟨2017, 2, 15⟩
#guard oldCeilingsUntil == ⟨2019, 12, 31⟩
#guard oldReportingRepealed == entryIntoForce

end EuLaw.Environment.EmissionCeilings
