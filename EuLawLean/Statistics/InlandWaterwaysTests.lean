import EuLawLean.Statistics.InlandWaterways

/-! # Tests for Regulation (EU) 2018/974 on inland waterways statistics -/

namespace EuLaw.Statistics.InlandWaterways.Tests

open EuLaw.Time

-- Art. 2(4)(a): deadweight is vessel capacity, independent of the cargo on this trip.
#guard !(Vessel.inScope { deadweight := 49 })
#guard Vessel.inScope { deadweight := 50 }

-- Art. 2(4)(b) to (f): each exclusion suffices even for a large vessel.
#guard !(Vessel.inScope { deadweight := 800, mainlyPassengers := true })
#guard !(Vessel.inScope { deadweight := 800, ferry := true })
#guard !(Vessel.inScope { deadweight := 800, publicNonCommercialOnly := true })
#guard !(Vessel.inScope { deadweight := 800, bunkeringOrStorageOnly := true })
#guard !(Vessel.inScope { deadweight := 800, forGoods := false })

-- Art. 2(1), (4) and Art. 3(d)-(g): goods travel on a qualifying inland waterway.
-- A 50-tonne vessel can carry just one tonne through the reporting territory.
private def crossing : Movement :=
  { vessel := { deadweight := 50 }, tonnes := 1, onTerritory := true
    usesNavigableInlandWaterway := true, inlandWaterwayVessel := true
    loadedHere := false, unloadedHere := false }

#guard crossing.counted == [.transit]
#guard { crossing with loadedHere := true }.counted == [.international]
#guard { crossing with unloadedHere := true }.counted == [.international]
#guard { crossing with onTerritory := false }.counted == []
#guard { crossing with usesNavigableInlandWaterway := false }.counted == []
#guard { crossing with inlandWaterwayVessel := false }.counted == []
#guard { crossing with localTransshipments := 1 }.counted == [.international, .international]
#guard legs false false 2 == [.international, .national, .international]

-- Art. 2(2)-(4): 500 domestic loads of 2 000 tonnes followed by the crossing.
private def domestic : List Movement :=
  List.replicate 500 { crossing with
    vessel := { deadweight := 2500 }, tonnes := 2000
    loadedHere := true, unloadedHere := true }

#guard annualVolume domestic == ⟨1_000_000, 0, 0⟩
#guard (annualVolume (crossing :: domestic)).required == ordinary
#guard (annualVolume ({ crossing with vessel := { deadweight := 49 } } :: domestic)).required == []
#guard (annualVolume ({ crossing with loadedHere := true, unloadedHere := true } ::
  domestic)).required == [.v1]

-- Art. 2(2) and (3): equality does not trigger either set of tables.
#guard Volume.required ⟨1_000_000, 0, 0⟩ == []
#guard Volume.required ⟨900_000, 60_000, 40_000⟩ == []
#guard Volume.required ⟨1_000_001, 0, 0⟩ == [.v1]

-- Art. 2(2) and (3), Art. 4(1): a single tonne can change both the total and the regime.
#guard Volume.required ⟨1_000_000, 0, 1⟩ == [.i1, .ii1, .iii1, .iv1, .iv2]
#guard Volume.required ⟨1_000_000, 1, 0⟩ == [.i1, .ii1, .iii1, .iv1, .iv2]
#guard Volume.required ⟨1_000_001, 0, 1⟩ == [.i1, .ii1, .iii1, .iv1, .iv2]
#guard Volume.required ⟨0, 0, 1_000_001⟩ == [.i1, .ii1, .iii1, .iv1, .iv2]

-- Art. 4(1) and (2), Annexes II, IV and V: optional II2 cannot replace mandatory IV2.
#guard Volume.complete ⟨1_000_001, 0, 0⟩ [.v1, .i1]
#guard !(Volume.complete ⟨1_000_000, 0, 1⟩ [.v1])
#guard Volume.complete ⟨900_000, 80_000, 30_000⟩ [.i1, .ii1, .iii1, .iv1, .iv2]
#guard !(Volume.complete ⟨900_000, 80_000, 30_000⟩ [.i1, .ii1, .ii2, .iii1, .iv1])

-- Art. 4(3), Annex VI: NST 2007 divisions 01 to 20.
#guard !(validNST 0)
#guard validNST 1
#guard validNST 20
#guard !(validNST 21)

-- Art. 4(1) and (2), Annexes I to V: annual and quarterly observations are distinct.
#guard Table.appliesTo .ii2 (.year 2025)
#guard Table.appliesTo .v1 (.year 2025)
#guard !(Table.appliesTo .v1 (.q4 2025))
#guard Table.appliesTo .iv1 (.q1 2025)
#guard Table.appliesTo .iv2 (.q4 2025)
#guard !(Table.appliesTo .iv2 (.year 2025))

-- Art. 6(1): for Q3, five calendar months end on 28 or 29 February.
#guard Observation.deadline (.q1 2026) [] == ⟨2026, 8, 31⟩
#guard Observation.deadline (.q2 2026) [] == ⟨2026, 11, 30⟩
#guard Observation.deadline (.q3 2023) [] == ⟨2024, 2, 29⟩
#guard Observation.deadline (.q3 2024) [] == ⟨2025, 2, 28⟩
#guard Observation.deadline (.q4 2026) [] == ⟨2027, 5, 31⟩

-- Art. 6(1) and Art. 3(4) of Regulation 1182/71: 31 May 2026 is a Sunday.
#guard Observation.deadline (.year 2025) [] == ⟨2026, 6, 1⟩
#guard Observation.deadline (.year 2025) [⟨2026, 6, 1⟩] == ⟨2026, 6, 2⟩

-- Art. 6(1): the outer limit is inclusive and prompt transmission is independently required.
#guard Observation.timely (.year 2025) [] ⟨2026, 6, 1⟩ true
#guard !(Observation.timely (.year 2025) [] ⟨2026, 6, 2⟩ true)
#guard !(Observation.timely (.year 2025) [] ⟨2026, 5, 15⟩ false)

-- Art. 4(1)-(3), Annexes I-V: traffic measures differ from goods and container measures.
#guard Table.measures .ii2 == [.loadedMovements, .emptyMovements, .loadedVesselKm, .emptyVesselKm]
#guard Table.measures .iv2 == [.tonnes, .tonneKm, .teu, .teuKm]
#guard Table.dimensions .iii1 == [.loading, .unloading, .containerSize, .loadingStatus, .goodsNST]
#guard Table.dimensions .v1 == [.goodsNST]
#guard Table.measures .v1 == [.tonnes, .tonneKm]

-- Art. 4 and Art. 6(1): cover each observation, even when two deadlines coincide.
private def mixed : Volume := ⟨900_000, 80_000, 30_000⟩
private def filed : List Submission :=
  (mixed.returns 2025).map fun (t, p) => ⟨t, p, p.deadline [], true⟩

#guard filed.length == 11
#guard mixed.scheduleMet 2025 [] filed
#guard !(mixed.scheduleMet 2025 [] (filed.filter fun s => s.period != .q4 2025))
#guard !(mixed.scheduleMet 2025 [] (filed.map fun s =>
  if s.period == .q3 2025 then { s with sent := ⟨2026, 3, 3⟩ } else s))
#guard Volume.scheduleMet ⟨1_000_001, 0, 0⟩ 2025 [] [⟨.v1, .year 2025, ⟨2026, 5, 6⟩, true⟩]
#guard !(Volume.scheduleMet ⟨1_000_001, 0, 0⟩ 2025 [] [⟨.v1, .year 2025, ⟨2024, 5, 6⟩, true⟩])

-- Art. 5(1)-(3) and Art. 7: passenger pilots are separate from regular dissemination.
#guard Pilot.due .launch == ⟨2019, 12, 8⟩
#guard Table.disseminationsPerYear .iv2 == 4
#guard Table.disseminationsPerYear .v1 == 1

-- Art. 8(2)-(4): assessment and the State's report are both needed.
private def review : QualityReview :=
  ⟨true, true, true, EuLaw.Statistics.EuropeanStatistics.QualityCriterion.all⟩

#guard review.complete
#guard !({ review with reportWithRequestedData := false }.complete)
#guard !({ review with applied := review.applied.erase .clarity }.complete)

-- Art. 9: both institutions must receive the report by the fixed due date.
#guard reportDue 0 == ⟨2020, 12, 31⟩
#guard reportDue 2 == ⟨2030, 12, 31⟩
#guard !(ImplementationReport.compliant
  ⟨true, true, true, true, ⟨2025, 12, 31⟩, ⟨2026, 1, 1⟩⟩ 1)

-- Art. 2(5) and Art. 10(6): delegated power and the single extension.
#guard !(Change.withinPower (.thresholdIncrease 900_000 true) true false)
#guard Change.withinPower (.thresholdIncrease 1_100_000 true) true false
#guard !(Change.withinPower (.thresholdIncrease 1_100_000 true) true true)
#guard objectionDeadline [] ⟨2026, 2, 10⟩ false false == ⟨2026, 4, 10⟩
#guard objectionDeadline [] ⟨2026, 2, 10⟩ true true == ⟨2026, 6, 10⟩

-- Art. 11(2): examination procedure, with and without a committee opinion.
open EuLaw.Institutions

#guard ImplementingMeasure.outcome .transmission (ballot2026 fun _ => .inFavour) = .mustAdopt
#guard ImplementingMeasure.outcome .qualityReports (ballot2026 fun _ => .against) = .cannotAdopt
#guard ImplementingMeasure.outcome .dissemination (ballot2026 fun _ => .abstain) = .mayAdopt

-- Art. 12: repeal takes effect on commencement.
#guard !(replaces1365 ⟨2018, 8, 4⟩)
#guard replaces1365 ⟨2018, 8, 5⟩

-- Art. 13: the twentieth day after publication, even though it was a Sunday.
#guard inForce == ⟨2018, 8, 5⟩

end EuLaw.Statistics.InlandWaterways.Tests
