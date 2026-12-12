import EuLawLean.Statistics.RoadFreight

/-! # Tests for Regulation (EU) No 70/2012 on road freight statistics -/

namespace EuLaw.Statistics.RoadFreight.Tests

open EuLaw.Time

/-- Art. 1(2). No national exclusions by size. -/
private def allSizes : Policy := ⟨.none, .none, by decide⟩

/-- Art. 1(2). National limits based on permissible load. -/
private def byLoad : Policy := ⟨.capacity 3500, .capacity 5000, by decide⟩

/-- Art. 1(2). National limits based on maximum permissible weight. -/
private def byWeight : Policy := ⟨.maxWeight 6000, .maxWeight 9000, by decide⟩

/-- Art. 1(1) and Art. 2(k)-(m). The two permitted maxima are reached exactly.
The official register entry exists even though no plate has been issued. -/
private def lorry : Vehicle :=
  { config := .lorry 3500, motorRegister := some .france, plateIssued := false, readyKg := 2500 }

-- Art. 1(1) and Art. 2(k). A plate alone cannot substitute for registration.
#guard inScope .france 0 allSizes lorry
#guard !inScope .belgium 0 allSizes lorry
#guard !inScope .france 0 allSizes { lorry with motorRegister := none, plateIssued := true }

-- Art. 1(2)(a),(b). Excess weight and excess dimensions are independent grounds.
#guard !inScope .france 0 allSizes { lorry with excessWeight := true }
#guard !inScope .france 0 allSizes { lorry with excessDimensions := true }
#guard !inScope .france 0 allSizes { lorry with agricultural := true }
#guard !inScope .france 0 allSizes { lorry with military := true }
#guard !inScope .france 0 allSizes { lorry with owner := .centralAdministration }
#guard !inScope .france 0 allSizes { lorry with owner := .localAdministration }
#guard inScope .france 0 allSizes { lorry with owner := .publicUndertaking }
#guard inScope .france 0 allSizes { lorry with owner := .publicRailway }
#guard !inScope .france 0 allSizes { lorry with owner := .publicRailway, excessWeight := true }
#guard !inScope .france 0 allSizes { lorry with owner := .publicUndertaking, agricultural := true }

-- Art. 1(2), second subparagraph. Limits at the ceilings are lawful. One kg more is not.
#guard (Limit.capacity 3500).permittedForSingle
#guard !(Limit.capacity 3501).permittedForSingle
#guard (Limit.maxWeight 6000).permittedForSingle
#guard !(Limit.maxWeight 6001).permittedForSingle
#guard inScope .france 0 byLoad lorry
#guard inScope .france 0 byWeight lorry

/-- Art. 1(2). Below the capacity limit but above the weight limit. -/
private def smallLoad : Vehicle := { lorry with config := .lorry 3499, readyKg := 2502 }
#guard inScope .france 0 allSizes smallLoad
#guard !inScope .france 0 byLoad smallLoad
#guard inScope .france 0 byWeight smallLoad
#guard inScope .france 0 ⟨.capacity 3000, .none, by decide⟩ smallLoad
#guard !inScope .france 0 byLoad { smallLoad with owner := .publicRailway }

-- Art. 2(m). Conversely 2 499 + 3 500 kg falls just short on weight only.
#guard inScope .france 0 byLoad { lorry with readyKg := 2499 }
#guard !inScope .france 0 byWeight { lorry with readyKg := 2499 }

/-- Art. 2(j)-(m). The motor unit is French and the trailer is Belgian.
The trailer makes the combination reach both of its national limits. -/
private def train : Vehicle :=
  { lorry with config := .lorryTrain 3000 2000, towedRegisters := [some .belgium], readyKg := 4000 }
#guard inScope .france 0 byLoad train
#guard inScope .france 0 byWeight train
#guard !inScope .belgium 0 allSizes train
#guard !inScope .france 0 byLoad { train with config := .lorryTrain 3000 1999 }
#guard !inScope .france 0 byWeight { train with readyKg := 3999 }
#guard !inScope .france 0 allSizes { train with motorRegister := none }

-- Art. 2(d)-(k). A single-vehicle limit does not silently carry over to combinations.
#guard inScope .france 0 ⟨.capacity 3500, .none, by decide⟩
  { train with config := .lorryTrain 2000 1000 }
#guard inScope .france 0 byLoad { train with config := .articulated 21000 }
#guard !inScope .belgium 0 allSizes { train with config := .articulated 21000 }
#guard inScope .france 0 byLoad
  { train with config := .articulatedTrain 25000, towedRegisters := [some .italy, some .spain] }
#guard !inScope .france 0 allSizes { lorry with config := .tractorAlone }
#guard !inScope .france 0 allSizes { lorry with config := .trailerAlone }
#guard !inScope .france 0 allSizes { lorry with config := .semiTrailerAlone }
#guard !inScope .france 0 allSizes { lorry with config := .other }

-- Art. 1(3). A Maltese vehicle does not fall to France while Malta is exempt.
#guard !inScope .malta 400 allSizes { lorry with motorRegister := some .malta }
#guard !inScope .france 400 allSizes { lorry with motorRegister := some .malta }
#guard inScope .malta 401 allSizes { lorry with motorRegister := some .malta }
#guard inScope .france 400 allSizes lorry
#guard maltaCountCompliant 2025 400 ⟨2026, 3, 31⟩ 400
#guard maltaCountCompliant 2025 401 ⟨2026, 3, 31⟩ 401
#guard !maltaCountCompliant 2025 400 ⟨2026, 4, 1⟩ 400
#guard !maltaCountCompliant 2025 401 ⟨2026, 3, 31⟩ 400
#guard !maltaCountCompliant 2025 400 ⟨2026, 2, 29⟩ 400

-- Art. 3(1)-(3), Art. 4, Annex I, A2-A3 and Annex III.
#guard ConfigurationReport.perJourney.acceptable true
#guard !ConfigurationReport.firstLaden.acceptable true
#guard ConfigurationReport.firstLaden.acceptable false
#guard ConfigurationReport.mostUsed.acceptable false
#guard !ConfigurationReport.other.acceptable false
#guard journeyCode .emptyPackaging 0 false == 1
#guard journeyCode .ordinary 2 false == 2
#guard journeyCode .ordinary 0 true == 3
#guard journeyCode .empty 0 false == 4
#guard roadKm 740 80 == 660
#guard transitCodes ["BE", "FR", "ES"] == ["BE", "FR", "ES"]
#guard transitCodes ["FR", "DE", "AT", "HU", "RO"] == ["FR", "DE", "AT", "HU", "RO"]
#guard transitCodes ["FR", "BE", "DE", "AT", "HU", "RO"] == ["FR", "BE", "AT", "HU", "RO"]
#guard methodCompliant false true
#guard !methodCompliant true true
#guard !methodCompliant false false
#guard (requiredFields false [.empty]).contains .journeyType
#guard !(requiredFields false [.empty]).contains .goodsWeight
#guard (requiredFields false [.emptyPackaging]).contains .goodsWeight
#guard !(requiredFields false [.ordinary]).contains .samplingWeight
#guard (requiredFields true [.ordinary]).contains .samplingWeight
#guard !(requiredFields true [.ordinary]).contains .dangerCategory
#guard (requiredFields false [.ordinary, .dangerous]).contains .dangerCategory

/-- Art. 5(1),(3). A complete return for a random sample with a dangerous load
and an empty return trip. Two earlier provisional quarters require revisions. -/
private def submitted : Return :=
  { sent := ⟨2026, 8, 31⟩, verified := true, individual := true,
    namePresent := false, addressPresent := false, registrationNumberPresent := false,
    fields := [.age, .capacity, .permissibleWeight, .transportType, .loadedKm,
               .samplingWeight, .journeyType, .journeyWeight, .journeyStart, .journeyEnd,
               .journeyDistance, .tonneKm, .transitCountries, .goodsDivision, .goodsWeight,
               .dangerCategory, .goodsStart, .goodsEnd, .goodsDistance],
    revisions := [⟨2025, .q3⟩, ⟨2025, .q4⟩] }

/-- Art. 5(1),(3). First quarter of 2026, with no public holidays in the example. -/
private def accepted (r : Return) : Bool :=
  r.compliant ⟨2026, .q1⟩ [] true [.dangerous, .empty] [⟨2025, .q4⟩, ⟨2025, .q3⟩]

#guard accepted submitted
#guard !accepted { submitted with sent := ⟨2026, 9, 1⟩ }
#guard !accepted { submitted with sent := ⟨2026, 2, 1⟩ }
#guard !accepted { submitted with sent := ⟨2026, 6, 31⟩ }
#guard !accepted { submitted with verified := false }
#guard !accepted { submitted with individual := false }
#guard !accepted { submitted with namePresent := true }
#guard !accepted { submitted with addressPresent := true }
#guard !accepted { submitted with registrationNumberPresent := true }
#guard !accepted { submitted with fields := submitted.fields.erase .samplingWeight }
#guard !accepted { submitted with fields := submitted.fields.erase .dangerCategory }
#guard !accepted { submitted with fields := submitted.fields.erase .tonneKm }
#guard !accepted { submitted with revisions := [⟨2025, .q4⟩, ⟨2025, .q4⟩] }
#guard { submitted with revisions := [] }.compliant ⟨2026, .q1⟩ [] true [.dangerous] []

-- Art. 1(3), Art. 5(1),(3). The quarter is due regardless of how many vehicles were sampled.
#guard !returnDue .france 0 ⟨1998, .q4⟩
#guard returnDue .france 0 ⟨1999, .q1⟩
#guard quarterSatisfied .malta 400 ⟨2026, .q1⟩ [] false [] [] none
#guard !quarterSatisfied .malta 401 ⟨2026, .q1⟩ [] false [] [] none
#guard !quarterSatisfied .cyprus 400 ⟨2026, .q1⟩ [] false [] [] none
#guard quarterSatisfied .malta 401 ⟨2026, .q1⟩ [] true [.dangerous] [] (some submitted)

-- Art. 5(3). A shorter last month, Sunday roll-over and a holiday immediately after it.
#guard Observation.transmitBy ⟨2026, .q2⟩ [] == (Date.mk 2026 11 30).toDays
#guard Observation.transmitBy ⟨2023, .q3⟩ [] == (Date.mk 2024 2 29).toDays
#guard Observation.transmitBy ⟨2026, .q3⟩ [] == (Date.mk 2027 3 1).toDays
#guard Observation.transmitBy ⟨2026, .q3⟩ [⟨2027, 3, 1⟩] == (Date.mk 2027 3 2).toDays
#guard Observation.transmitBy ⟨2026, .q4⟩ [] == (Date.mk 2027 5 31).toDays

-- Art. 6. Publication runs from the period end, not the August submission date.
#guard disseminateBy ⟨2026, 3, 31⟩ [] == (Date.mk 2027 3 31).toDays

-- Art. 7(1)-(3). Actual first submission, substantial changes, alternatives and recurrence.
#guard methodsReported ⟨2026, 7, 10⟩ ⟨2026, 7, 10⟩ false false
#guard !methodsReported ⟨2026, 7, 10⟩ ⟨2026, 7, 11⟩ false false
#guard !methodsReported ⟨2026, 7, 10⟩ ⟨2026, 7, 9⟩ true false
#guard methodsReported ⟨2026, 7, 10⟩ ⟨2026, 7, 9⟩ true true
#guard annualQualityInfo true true true false
#guard annualQualityInfo true true false true
#guard !annualQualityInfo true true false false
#guard !annualQualityInfo true false true true
#guard implementationReportDue 0 == ⟨2014, 12, 31⟩
#guard implementationReportDue 4 == ⟨2026, 12, 31⟩
#guard implementationReportContent true true true true false false
#guard !implementationReportContent true true true true true false
#guard !implementationReportContent true true true false true true

-- Art. 3(4). The list may change, optionality and the methodology may not.
#guard (Amendment.variableList false).withinPower true false false
#guard !(Amendment.variableList true).withinPower true false false
#guard !Amendment.methodology.withinPower true false false
#guard (Amendment.classification 2).withinPower true false false
#guard (Amendment.classification 7).withinPower true false false
#guard !(Amendment.classification 8).withinPower true false false
#guard !(Amendment.classification 3).withinPower true true false
#guard !(Amendment.classification 3).withinPower true false true

-- Art. 8(2)-(5). The third term, opposition on the last day, and revocation.
#guard delegationTermEnd 2 == ⟨2027, 2, 23⟩
#guard delegationReportBy 2 == ⟨2026, 5, 23⟩
#guard tacitRenewal 2 none
#guard !tacitRenewal 2 (some ⟨2026, 11, 23⟩)
#guard tacitRenewal 2 (some ⟨2026, 11, 24⟩)
#guard revocationEffective ⟨2026, 12, 31⟩ none == (Date.mk 2027 1 1).toDays
#guard revocationEffective ⟨2026, 12, 31⟩ (some ⟨2027, 3, 1⟩) == (Date.mk 2027 3 1).toDays
#guard objectionDeadline [] ⟨2026, 2, 10⟩ false false == (Date.mk 2026 4 10).toDays
#guard objectionDeadline [] ⟨2026, 2, 10⟩ true false == (Date.mk 2026 6 10).toDays
#guard objectionDeadline [] ⟨2026, 2, 10⟩ true true == (Date.mk 2026 6 10).toDays
#guard !scrutinyCleared ⟨2026, 4, 10⟩ (Date.mk 2026 4 10).toDays false true false
#guard scrutinyCleared ⟨2026, 4, 9⟩ (Date.mk 2026 4 10).toDays false true true
#guard scrutinyCleared ⟨2026, 4, 11⟩ (Date.mk 2026 4 10).toDays false false false
#guard !scrutinyCleared ⟨2026, 4, 11⟩ (Date.mk 2026 4 10).toDays true false false

-- Art. 9(2). Illustrative examination votes of the European Statistical System Committee.
open EuLaw.Institutions
#guard ImplementingRule.precision.outcome (ballot2026 fun _ => .inFavour) == .mustAdopt
#guard ImplementingRule.transmission.outcome (ballot2026 fun _ => .against) == .cannotAdopt
#guard ImplementingRule.dissemination.outcome (ballot2026 fun _ => .abstain) == .mayAdopt

-- Art. 10, Annex IX and Art. 11. The old Art. 7(3) does not survive as the new Art. 7(3).
#guard successor 5 3 == some (5, 3)
#guard successor 5 4 == none
#guard successor 7 3 == none
#guard successor 8 0 == none
#guard successor 10 2 == some (9, 2)
#guard successor 10 3 == none
#guard successor 12 0 == some (11, 0)
#guard successorAnnex 'G' == some 7
#guard successorAnnex 'H' == none
#guard inForceFrom == ⟨2012, 2, 23⟩

end EuLaw.Statistics.RoadFreight.Tests
