import EuLawLean.Statistics.MaritimeTransport

/-!
# Directive 2009/42/EC, boundary cases for maritime transport statistics
-/

namespace EuLaw.Statistics.MaritimeTransport.Tests

open EuLaw.Time

/-! ## Collection and measurement (Arts. 1 to 3, Annex I) -/

private def terminal : Port := ⟨true, true, true, true⟩
private def ferry : Vessel := ⟨.other, false, false, 100⟩
private def launch : Vessel := { ferry with grossTonnage := 99 }

#guard ({ terminal with loadingOrUnloading := false }).inScope
#guard ({ terminal with embarkingOrDisembarking := false }).inScope
#guard !({ terminal with mooring := false }).inScope
#guard !({ terminal with loadingOrUnloading := false, embarkingOrDisembarking := false }).inScope
#guard !({ terminal with inTerritory := false }).inScope
#guard launch.included false && !launch.included true
#guard ferry.included true
#guard !({ ferry with onlyRestrictedWaters := true }).included false
#guard !({ ferry with solelyNonCommercial := true }).included false
#guard [VesselKind.fishCatching, .fishProcessing, .drillingOrExploration, .tug, .pusher,
        .researchOrSurvey, .dredger, .naval].all fun k => !({ ferry with kind := k }).included false

-- The packaging counts. The container's 2 300 kg of tare, fuel and stores do not.
private def crossing : Call :=
  ⟨ferry, true, [⟨.ordinary, 9800, 200, 2300⟩, ⟨.bunkers, 300, 0, 0⟩,
                 ⟨.shipsStores, 80, 5, 0⟩], 64⟩
private def island : Call := ⟨launch, true, [], 12⟩
#guard portYear terminal true false [crossing, island] == ⟨true, 10_000, 76⟩
#guard portYear terminal true true [crossing, island] == ⟨true, 10_000, 64⟩
#guard portYear terminal true false [{ crossing with atLeastPartlyAtSea := false }] == ⟨true, 0, 0⟩
#guard portYear { terminal with inTerritory := false } true false [crossing] == ⟨false, 0, 0⟩
#guard portYear terminal true false
  [⟨ferry, true, [⟨.toOffshoreInstallation, 1200, 20, 0⟩,
                   ⟨.reclaimedFromSeabedAndLandedInPort, 4000, 0, 0⟩], 0⟩] == ⟨true, 5220, 0⟩

/-! ## Separate thresholds and all four rows of Annex VIII (Art. 4) -/

private def boundary : PortYear := ⟨true, 1_000_000_000, 200_000⟩
private def freight : PortYear := { boundary with grossKg := 1_000_000_001 }
private def passengers : PortYear := { boundary with movements := 200_001 }
private def both : PortYear := { freight with movements := 200_001 }
private def unlisted : PortYear := { both with listed := false }
private def voluntary (p : PortYear) := DataSet.all.filter (fun d => duty p d == .voluntary)

#guard !boundary.selected
#guard !(PortYear.mk true 999_999_999 199_999).selected
#guard required boundary .year == [.A3] && required boundary .q1 == []
#guard voluntary boundary == []
#guard freight.goods && !freight.passengers
#guard required freight .q1 == [.A1, .A2, .C1]
#guard required freight .year == [.A3, .B1, .E1, .F2]
#guard voluntary freight == [.C2, .F1]
#guard passengers.passengers && !passengers.goods
#guard required passengers .q2 == []
#guard required passengers .year == [.A3, .D1, .F2]
#guard voluntary passengers == [.F1]
#guard both.goods && both.passengers
#guard required both .q4 == [.A1, .A2, .C1]
#guard required both .year == [.A3, .B1, .D1, .E1, .F2]
#guard voluntary both == [.C2, .F1]
#guard !unlisted.selected && DataSet.all.all (fun d => duty unlisted d == .outsideSchedule)
#guard required ⟨true, 1_000_001 * 1000, 0⟩ .year == required freight .year
#guard required ⟨true, 0, 200_001⟩ .year == required passengers .year

/-! ## Contents and deadlines (Art. 7 and Annex VIII) -/

#guard DataSet.all.filter DataSet.inwardsOnly == [.F1, .F2]
#guard DataSet.all.filter DataSet.sentQuarterly == [.A1, .A2, .C1]
#guard DataSet.all.filter DataSet.quarterlyBreakdown == [.A1, .A2, .C1, .D1, .F1, .F2]
#guard passengerField .A3 true .cruiseExcursion == .voluntary
#guard passengerField .A3 false .cruiseExcursion == .outsideSchedule
#guard passengerField .A3 false .cruiseStartOrEnd == .mandatory
#guard passengerField .D1 true .cruiseStartOrEnd == .outsideSchedule
#guard passengerField .D1 false .nonCruise == .mandatory

#guard deadline [] 2026 .q1 == (Date.mk 2026 8 31).toDays
#guard deadline [] 2026 .q2 == (Date.mk 2026 11 30).toDays
-- 30 September plus five months lands on Sunday 28 February 2027.
#guard deadline [] 2026 .q3 == (Date.mk 2027 3 1).toDays
#guard deadline [⟨2027, 3, 1⟩] 2026 .q3 == (Date.mk 2027 3 2).toDays
#guard deadline [] 2026 .q4 == (Date.mk 2027 5 31).toDays
#guard deadline [] 2026 .year == (Date.mk 2027 8 31).toDays

-- A passenger port must send D1 and F2 with the summary. F1 may be omitted.
private def filing (d : DataSet) : Transmission := ⟨d, ⟨2027, 8, 31⟩, true, false⟩
#guard minimumMet passengers [] 2026 .year [filing .A3, filing .D1, filing .F2]
#guard !minimumMet passengers [] 2026 .year [filing .A3, filing .D1, filing .F1]
#guard !minimumMet passengers [] 2026 .year [filing .D1, filing .F2]
#guard minimumMet passengers [] 2026 .q1 []
#guard !minimumMet freight [] 2026 .q1 []
#guard minimumMet boundary [] 2026 .year [filing .A3]
#guard !minimumMet boundary [] 2026 .year [{ filing .A3 with sent := ⟨2027, 9, 1⟩ }]
#guard !minimumMet boundary [] 2026 .year [{ filing .A3 with sent := ⟨2026, 12, 30⟩ }]
#guard !minimumMet boundary [] 2026 .year [{ filing .A3 with sent := ⟨2027, 2, 29⟩ }]
#guard !minimumMet boundary [] 2026 .year [{ filing .A3 with annexStructure := false }]
#guard !minimumMet boundary [] 2026 .year [{ filing .A3 with withheldConfidential := true }]

/-! ## Methods, changes, delegation and entry into force -/

-- Art. 3(3)-(4), Arts. 5 and 6.
private def freshSurvey : Processing :=
  { canUseSources := false, usedSources := false, burdenLimited := true, collectionPrecise := true,
    processed := true, comparable := true, resultsPrecise := true }
#guard freshSurvey.complies
#guard !({ freshSurvey with canUseSources := true }).complies
#guard !({ freshSurvey with resultsPrecise := false }).complies
#guard !adaptationWithinLimits false true
#guard !adaptationWithinLimits true false
-- Art. 8.
#guard methodsReportOK true false false
#guard !methodsReportOK false false true
#guard !methodsReportOK true true false
#guard methodsReportOK true true true
-- Arts. 10a to 10c and Art. 13.
#guard termStart 3 == ⟨2025, 12, 29⟩
#guard delegationReportBy 3 == ⟨2030, 6, 29⟩
#guard delegationActive ⟨2026, 6, 1⟩ [⟨2026, 6, 2⟩]
#guard !delegationActive ⟨2026, 6, 2⟩ [⟨2026, 6, 2⟩]
#guard objectionEnd [] ⟨2026, 4, 30⟩ false false == (Date.mk 2026 6 30).toDays
#guard objectionEnd [] ⟨2026, 4, 30⟩ true true == (Date.mk 2026 8 31).toDays
private def expiry := (Date.mk 2026 6 30).toDays
#guard !clearsObjections ⟨2026, 6, 30⟩ expiry .waived .silent
#guard clearsObjections ⟨2026, 6, 30⟩ expiry .waived .waived
#guard clearsObjections ⟨2026, 7, 1⟩ expiry .silent .silent
#guard !clearsObjections ⟨2026, 7, 1⟩ expiry .silent .objected
#guard entryDate == ⟨2009, 6, 26⟩

end EuLaw.Statistics.MaritimeTransport.Tests
