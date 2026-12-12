import EuLawLean.Fisheries.AquacultureStatistics

/-!
# Tests for Regulation (EC) No 762/2008 on aquaculture statistics

Illustrative national totals and administrative decisions. No claim is made about
the actual output, reporting practice or exemptions of any named Member State.
-/

namespace EuLaw.Fisheries.AquacultureStatistics.Tests

open EuLaw.Time EuLaw.Institutions

/-- Art. 1 and Annex I point 2. A farm in brackish water on French territory. -/
def estuary : Activity := ⟨some .france, .brackish, true, false⟩

#guard estuary.water.salt
#guard !Water.fresh.salt && Water.sea.salt
#guard estuary.inScope .france && !estuary.inScope .spain
#guard !({ estuary with territory := none }).inScope .france
#guard !({ estuary with aquaculture := false }).inScope .france

-- Art. 2(1)(d), Art. 4(a),(c), Annexes II and IV. An offer, a first sale and a non-sale.
#guard productionTable .france estuary .mollusc false true == none
#guard productionTable .france estuary .mollusc true false == some .production
#guard productionTable .france estuary .fertilisedEggs false true == some .earlyStages
#guard productionTable .france estuary .juveniles false false == none
#guard productionTable .france estuary .extractedFoodEggs true true == some .production
#guard productionTable .france { estuary with aquariumOrOrnamental := true }
    .juveniles true true == none

-- Art. 2(2), Annex I points 13 and 14. 1.25 t including shells, and 800 kg wet seaweed.
#guard (Volume.mollusc 400 850).tonnes == (1250, 1000)
#guard (Volume.plant 800).kg == 800
#guard unitValue 132000 12000 1250 == some (120000000, 1250)
#guard unitValue 132000 12000 0 == none
#guard unitValue 100 101 1250 == none

-- Art. 4(b), Annex III. 40 000 wild juveniles averaging 2.5 g represent 100 kg.
#guard wildInputRequired .france estuary .juveniles true true
#guard !wildInputRequired .france estuary .juveniles true false
#guard !wildInputRequired .france estuary .aquaticPlant true true
#guard (CaptureInput.number 40000 none).liveKg == none
#guard (CaptureInput.number 40000 (some (5, 0))).liveKg == none
#guard (CaptureInput.number 40000 (some (5, 2))).liveKg == some (200000, 2000)
#guard (CaptureInput.weight 100).liveKg == some (100, 1)

-- Art. 4(c),(d), Annexes IV and V. Both destinations are optional. Length is exceptional.
#guard (EarlyStage.mk 250000 none none).millions == (250000, 1000000)
#guard (EarlyStage.mk 250000 none none).consistent
#guard (EarlyStage.mk 250000 (some 200000) (some 50000)).consistent
#guard !(EarlyStage.mk 250000 (some 200000) (some 50001)).consistent
#guard capacityAllowed .france estuary true true .length
#guard !capacityAllowed .france estuary false true .length
#guard !capacityAllowed .france estuary false false .hectares

/-- Art. 3(1),(2). Survey only. -/
def survey : Sources := ⟨false, false, false, false⟩

/-- Art. 3(1),(2). A separate register supplies directly measured data. -/
def register : Sources := ⟨true, true, true, true⟩

-- Art. 3(2),(3). Exactly 1 000 t is outside the summary route.
#guard (Compilation.summary 999999).acceptable survey
#guard !(Compilation.summary 1000000).acceptable survey
#guard !(Compilation.summary 999999).acceptable { register with assessedExPost := false }
#guard !({ register with statisticallyValidated := false }).acceptable
#guard (Sources.mk true false false true).acceptable

/-- Art. 3(1). 9 000 t of 10 000 t measured and 18 of 20 million early stages. -/
def trout : SpeciesRow := ⟨"TRR", ⟨9000000, 1000000, 0⟩, ⟨18000000, 2000000, 0⟩, false⟩

#guard (Compilation.bySpecies [trout]).acceptable register
#guard !detailed [{ trout with volume := ⟨8999999, 1000001, 0⟩ }]
#guard !detailed [{ trout with early := ⟨17999999, 2000001, 0⟩ }]
#guard !detailed [{ trout with volume := ⟨10000000, 0, 0⟩, early := ⟨17999999, 2000001, 0⟩ }]
#guard detailed [{ trout with early := ⟨0, 0, 0⟩ }]

-- Art. 3(4). The caps coincide at 10 000 t. Test either side independently.
#guard minorSpecies 500000 10000000
#guard !minorSpecies 500001 20000000
#guard !minorSpecies 500000 9999999
#guard minorSpecies 200000 4000000
#guard !minorSpecies 200001 4000000
#guard !minorSpecies 0 0

/-- Art. 3(4). A smaller species representing 5% of national weight. Its nursery
numbers may be estimated even when they exceed 5% of the national count. -/
def carp : SpeciesRow := ⟨"FCP", ⟨0, 0, 500000⟩, ⟨0, 0, 4000000⟩, true⟩

/-- Art. 3(1),(4). A 9 500 t major species with no estimates. -/
def principal : SpeciesRow := { trout with volume := ⟨9500000, 0, 0⟩, early := ⟨20000000, 0, 0⟩ }

#guard detailed [principal, carp]
#guard !detailed [principal, carp] true
#guard !detailed [principal, { carp with volume := ⟨0, 0, 500001⟩ }]
#guard !detailed [{ principal with groupedVolume := true }, carp]
#guard !detailed [{ principal with early := ⟨19999999, 0, 1⟩ }, carp]
#guard !detailed [principal, carp, carp]
#guard !detailed [{ principal with code := "" }]

-- Art. 3(1). Ordinary residual coverage is national. The second row alone fails 90%.
#guard detailed [principal, { carp with
  volume := ⟨300000, 200000, 0⟩
  early := ⟨0, 0, 0⟩
  groupedVolume := false }]

/-- Art. 5(1). The ordinary annual tables in Annexes II, III and IV. -/
def annual : List Dataset := [.production, .wildInput, .earlyStages]

#guard !Dataset.production.required 2007
#guard !Dataset.structureData.required 2007
#guard tablesPresent 2008 (.structureData :: annual)
#guard !tablesPresent 2008 annual
#guard tablesPresent 2009 annual && tablesPresent 2010 annual
#guard !tablesPresent 2011 annual
#guard !tablesPresent 2026 annual
#guard !tablesPresent 2025 [.production, .earlyStages]
#guard deadline [] 2008 == ⟨2009, 12, 31⟩
#guard onTime [] .structureData 2008 ⟨2009, 12, 31⟩
#guard !onTime [] .structureData 2008 ⟨2010, 1, 1⟩
#guard !onTime [] .production 2008 ⟨2008, 12, 31⟩
#guard !onTime [] .earlyStages 2024 ⟨2025, 2, 29⟩

-- Art. 5(1),(2). 31 December 2023 is a Sunday. The Monday holiday adds one day.
#guard deadline [] 2022 == ⟨2024, 1, 1⟩
#guard deadline [⟨2024, 1, 1⟩] 2022 == ⟨2024, 1, 2⟩
#guard onTime [⟨2024, 1, 1⟩] .wildInput 2022 ⟨2024, 1, 2⟩
#guard !onTime [⟨2024, 1, 1⟩] .wildInput 2022 ⟨2024, 1, 3⟩

/-- Art. 6(2). A statement on each of the prescribed subjects. -/
def methods : Methodology := ⟨true, true, true, true, true⟩

#guard reportsProvided true ⟨2025, 9, 1⟩ (some (⟨2025, 9, 1⟩, methods))
#guard !reportsProvided false ⟨2025, 9, 1⟩ (some (⟨2025, 9, 1⟩, methods))
#guard !reportsProvided true ⟨2025, 9, 1⟩ (some (⟨2025, 9, 2⟩, methods))
#guard !reportsProvided true ⟨2025, 9, 1⟩
  (some (⟨2025, 9, 1⟩, { methods with sampling := false }))
#guard !commissionReview true false

/-- Art. 8(2). A report on disproportionate difficulties for a small sector. -/
def request : Request := {
  state := .france
  sector := "molluscs on ropes"
  filed := ⟨2009, 12, 30⟩
  problemsReport := true
}

/-- Art. 8(3). A later, duly justified request following a collection system change. -/
def later : Request := { request with
  filed := ⟨2026, 6, 30⟩
  changeCausedUnforeseenDifficulties := true
  dulyJustified := true
}

#guard grantRequired request (deadline [] 2008) true
#guard !grantRequired request (deadline [] 2008) false
#guard !({ request with filed := ⟨2009, 12, 31⟩ }).admissible (deadline [] 2008)
#guard later.admissible (deadline [] 2008)
#guard !({ later with problemsReport := false }).admissible (deadline [] 2008)
#guard !({ later with dulyJustified := false }).admissible (deadline [] 2008)
#guard !({ later with changeCausedUnforeseenDifficulties := false }).admissible (deadline [] 2008)
#guard !maySeekExcess trout.volume later (deadline [] 2008)
#guard maySeekExcess (⟨8999999, 1000001, 0⟩ : Collection .kilograms) later (deadline [] 2008)
#guard !mayOmit [] .france 2026 request.sector

/-- Art. 8(1). Scope of the hypothetical implementing act. -/
def relief : Exclusion := ⟨.france, request.sector, 2026⟩

#guard mayOmit [relief] .france 2026 request.sector
#guard !mayOmit [relief] .france 2025 request.sector
#guard !mayOmit [relief] .france 2026 "ponds"
#guard !mayOmit [relief] .spain 2026 request.sector

/-- Arts. 5, 6 and 8. A 2026 joint filing with a single excluded sector. -/
def joint : Filing := {
  state := .france
  year := 2026
  tables := .structureData :: annual
  filed := ⟨2027, 9, 15⟩
  annualQuality := true
  methods := some (⟨2027, 9, 15⟩, methods)
  omittedSectors := [request.sector]
}

#guard joint.acceptable [] [relief]
#guard !joint.acceptable [] []
#guard !({ joint with omittedSectors := [request.sector, "ponds"] }).acceptable [] [relief]
#guard !({ joint with tables := annual }).acceptable [] [relief]
#guard !({ joint with methods := none }).acceptable [] [relief]
#guard ({ joint with omittedSectors := [] }).acceptable [] []

-- Art. 10(2). A unanimous committee on hypothetical equal weights.
#guard procedure .exclusion (List.replicate 27 (100, .against)) none == .cannotAdopt
#guard procedure .submissionFormat (List.replicate 27 (100, .inFavour)) none == .mustAdopt

/-- Art. 7(1),(2). A grant at the legal maximum, requested on the closing date. -/
def transition : Transition := ⟨⟨2008, 12, 31⟩, true, true, true, 3, true⟩

#guard inForce == ⟨2008, 9, 2⟩
#guard changeover none == ⟨2009, 1, 1⟩
#guard changeover (some transition) == ⟨2012, 1, 1⟩
#guard regimeOn (some transition) ⟨2011, 12, 31⟩ == .regulation788_96
#guard regimeOn (some transition) ⟨2012, 1, 1⟩ == .regulation762_2008
#guard ({ transition with years := 4 }).effectiveYears == 0
#guard ({ transition with years := 1 }).effectiveYears == 1
#guard ({ transition with filed := ⟨2009, 1, 1⟩ }).effectiveYears == 0
#guard ({ transition with granted := false }).effectiveYears == 0
#guard ({ transition with majorAdaptations := false }).effectiveYears == 0
#guard afterRepeal .regulation788_96 == .regulation762_2008

/-- Art. 9(1). Assume the common safeguards are fulfilled. -/
def safeguards : CatchStatistics.AnnexAmendment := ⟨true, false, false, true⟩

/-- Art. 9a(2). Third five-year period assuming two tacit extensions. -/
def power : Delegation := { period := 2 }

#guard reviewDates 0 == (⟨2018, 4, 10⟩, ⟨2018, 10, 10⟩)
#guard reviewDates 2 == (⟨2028, 4, 10⟩, ⟨2028, 10, 10⟩)
#guard !power.active ⟨2024, 1, 9⟩
#guard power.active ⟨2024, 1, 10⟩
#guard !power.active ⟨2029, 1, 10⟩
#guard !({ power with opposedAt := some 1 }).active ⟨2026, 1, 1⟩
#guard mayAmend power ⟨2026, 1, 1⟩ (.definitions true true) safeguards
#guard !mayAmend power ⟨2026, 1, 1⟩ (.definitions true false) safeguards
#guard !mayAmend power ⟨2026, 1, 1⟩ .hatcheries { safeguards with significantBurden := true }
#guard !mayAmend power ⟨2026, 1, 1⟩ .methodology { safeguards with changesOptionalNature := true }
#guard ({ power with revoked := some (⟨2026, 1, 1⟩, none) }).active ⟨2026, 1, 1⟩
#guard !({ power with revoked := some (⟨2026, 1, 1⟩, none) }).active ⟨2026, 1, 2⟩

/-- Art. 9a(4),(5). Simultaneous notification without early waivers. -/
def notice : CatchStatistics.DelegatedAct := ⟨⟨2026, 2, 10⟩, false, false, false, false⟩

#guard !scrutinyCleared [] notice.notified ⟨2026, 4, 10⟩ notice
#guard scrutinyCleared [] notice.notified ⟨2026, 4, 11⟩ notice
#guard !scrutinyCleared [] notice.notified ⟨2026, 4, 11⟩ { notice with extended := true }
#guard scrutinyCleared [] notice.notified ⟨2026, 6, 11⟩ { notice with extended := true }
#guard scrutinyCleared [] notice.notified ⟨2026, 2, 20⟩ { notice with bothWaive := true }
#guard !scrutinyCleared [] notice.notified ⟨2026, 6, 12⟩ { notice with councilObjects := true }

/-- Art. 11. The sixth evaluation is due at the end of 2026. -/
def evaluation : Evaluation := ⟨⟨2026, 12, 31⟩, true, true, true, true, true, true⟩

#guard evaluationBy 0 == ⟨2011, 12, 31⟩
#guard evaluation.complies 5
#guard !({ evaluation with sent := ⟨2027, 1, 1⟩ }).complies 5
#guard !({ evaluation with toCouncil := false }).complies 5
#guard !({ evaluation with costEffectiveness := false }).complies 5

end EuLaw.Fisheries.AquacultureStatistics.Tests
