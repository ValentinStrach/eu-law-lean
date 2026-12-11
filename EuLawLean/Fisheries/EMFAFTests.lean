import EuLawLean.Fisheries.EMFAF

/-!
# Tests for Regulation (EU) 2021/1139 (EMFAF)

Realistic cases for `EuLaw.Fisheries.EMFAF`. Budget figures are the Annex V figures; the
operators, vessels and amounts are illustrative.
-/

namespace EuLaw.Fisheries.EMFAF.Tests

open EuLaw.Time EuLaw.Fisheries.EMFAF

-- Dates (Art. 66)
#guard inForce == ⟨2021, 7, 14⟩
#guard Title.directIndirect.appliesFrom == ⟨2021, 1, 1⟩
#guard Title.sharedManagement.appliesFrom == ⟨2021, 7, 14⟩
#guard regimeFor false == .emff
#guard regimeFor true == .emfaf

-- Budget (Arts. 4, 5, 7) and Annex V
#guard envelope == 6108000000
#guard commissionInitiativeOk 91620000
#guard !commissionInitiativeOk 91620001
#guard allocation .ES == 1120441924
#guard allocation .FR == 567136526
#guard allocation .AT == 6718094
#guard allocationIn .FR 2022 == 92658097
#guard allocationIn .PT 2027 == 52240007
#guard allocationIn .FR 2028 == 0
#guard allocationIn .LU 2024 == 0

-- Outermost regions (Art. 5(2), (3))
#guard OutermostGroup.canaryIslands.state == .ES
#guard outermostMinimumOk .azoresMadeira 102000000
#guard !outermostMinimumOk .frenchRegions 130000000
#guard compensationCap 102000000 false == 61200000
#guard compensationCap 102000000 true == 71400000
#guard compensationOk 82000000 49200000 false
#guard !compensationOk 82000000 49200001 false
#guard compensationOk 82000000 57400000 true

-- Control share (Art. 5(4)): Poland needs EUR 76 858 193 (15 % of 512 387 953, rounded up)
#guard controlShareOk (allocation .PL) 76858193 false 0
#guard !controlShareOk (allocation .PL) 76858192 false 0
-- Austria, no access to Union waters, applying 5 %
#guard controlShareOk (allocation .AT) 335905 true 500
#guard !controlShareOk (allocation .AT) 335905 false 500

-- Fleet ceiling (Art. 5(5))
#guard fleetCeiling (allocation .CZ) == 6000000
#guard fleetCeiling (allocation .BE) == 6039925
#guard fleetCeiling (allocation .ES) == 168066288
#guard fleetSupportOk (allocation .ES) 168066288
#guard !fleetSupportOk (allocation .ES) 168066289
#guard fleetSupportOk (allocation .SK) 6000000

-- State aid (Art. 10)
#guard !stateAidRulesApply true true false
#guard stateAidRulesApply true true true
#guard stateAidRulesApply true false false

-- Admissibility (Art. 11): a serious infringement found on 1 March 2025, one-year period
def oneYear : Exclusion := ⟨.seriousInfringement, ⟨2025, 3, 1⟩, 12⟩
def twoYearsNational : Exclusion := { oneYear with months := 24 }
def tooShort : Exclusion := { oneYear with months := 6 }
def pollution : Exclusion := ⟨.environmentalOffence, ⟨2025, 3, 1⟩, 12⟩
#guard seriousInfringementGround true none false
#guard seriousInfringementGround false none true
#guard !seriousInfringementGround false none false
#guard oneYear.durationOk && twoYearsNational.durationOk && !tooShort.durationOk
#guard inadmissible [oneYear] false ⟨2025, 9, 1⟩
#guard inadmissible [oneYear] false ⟨2026, 2, 28⟩
#guard !inadmissible [oneYear] false ⟨2026, 3, 1⟩
#guard !inadmissible [oneYear] false ⟨2025, 2, 28⟩
#guard inadmissible [twoYearsNational] false ⟨2026, 3, 1⟩
#guard inadmissible [pollution] true ⟨2025, 9, 1⟩
#guard !inadmissible [pollution] false ⟨2025, 9, 1⟩
-- Recovery (Art. 11(2)): final payment 30 June 2023, window to 30 June 2028
#guard recoveryRequired ⟨2022, 5, 1⟩ ⟨2023, 6, 30⟩ ⟨2028, 6, 30⟩
#guard !recoveryRequired ⟨2022, 5, 1⟩ ⟨2023, 6, 30⟩ ⟨2028, 7, 1⟩
#guard !recoveryRequired ⟨2022, 5, 1⟩ ⟨2023, 6, 30⟩ ⟨2022, 4, 30⟩

-- Ineligible operations (Arts. 12, 13)
#guard eligibleUnderArt13 [.engineReplacement] [18]
#guard !eligibleUnderArt13 [.engineReplacement] []
#guard eligibleUnderArt13 [.cessation] [21]
#guard !eligibleUnderArt13 [.capacityIncrease, .fishFinding] [19]
#guard !eligibleUnderArt13 [.exploratoryFishing] [17, 18, 19, 20, 21, 22, 26]
#guard lowActivity 59 && !lowActivity 60
-- Art. 17(7): a supported first acquisition is not a transfer of a business
#guard eligibleUnderArt13 [.vesselAcquisition, .businessTransfer] [17]
#guard !eligibleUnderArt13 [.businessTransfer] []
#guard selectable true [.onBoardCompliance] [22] true
#guard !selectable false [] [] true

-- Reflagging (Art. 15): final payment 15 June 2023
#guard !reflagAllowed ⟨2023, 6, 15⟩ ⟨2028, 6, 15⟩
#guard reflagAllowed ⟨2023, 6, 15⟩ ⟨2028, 6, 16⟩

-- Vessels
def smallBoat : Vessel := ⟨1000, false, false, ⟨2021, 1, 1⟩, true, true⟩
def smallBoatJune : Vessel := { smallBoat with registered := ⟨2021, 6, 1⟩ }
def trawler18 : Vessel := ⟨1800, true, false, ⟨2010, 4, 1⟩, true, true⟩
def oldTrawler : Vessel := { trawler18 with registered := ⟨1990, 5, 1⟩ }
def bigTrawler : Vessel := { trawler18 with lengthCm := 2450 }
def unbalanced : Vessel := { trawler18 with segmentBalanced := false }
def inlandBoat : Vessel := ⟨900, false, true, ⟨2015, 1, 1⟩, false, true⟩
#guard smallBoat.smallScaleCoastal && !trawler18.smallScaleCoastal
#guard !({ smallBoat with lengthCm := 1200 } : Vessel).smallScaleCoastal
#guard smallBoat.calendarYears 2026 == 5
#guard smallBoatJune.calendarYears 2026 == 4
#guard oldTrawler.calendarYears 2026 == 35
#guard inlandBoat.balanceOk && !unbalanced.balanceOk

-- First acquisition (Art. 17)
def young : Person := ⟨⟨1986, 3, 10⟩, 6, false⟩
def trainee : Person := ⟨⟨1999, 7, 1⟩, 1, true⟩
def novice : Person := ⟨⟨1999, 7, 1⟩, 1, false⟩
#guard ageAt ⟨1986, 3, 10⟩ ⟨2026, 3, 9⟩ == 39
#guard ageAt ⟨1986, 3, 10⟩ ⟨2027, 3, 9⟩ == 40
#guard ageAt ⟨1986, 3, 10⟩ ⟨2027, 3, 10⟩ == 41
#guard young.qualifies ⟨2027, 3, 9⟩
#guard !young.qualifies ⟨2027, 3, 10⟩
#guard trainee.qualifies ⟨2026, 3, 1⟩ && !novice.qualifies ⟨2026, 3, 1⟩
#guard firstAcquisitionEligible (.natural young) 10000 smallBoat ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.natural novice) 10000 smallBoat ⟨2026, 3, 1⟩
#guard firstAcquisitionEligible (.natural young) 3300 smallBoat ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.natural young) 3200 smallBoat ⟨2026, 3, 1⟩
#guard firstAcquisitionEligible (.entity [young, trainee] true) 5000 trawler18 ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.entity [young, trainee] false) 5000 trawler18 ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.entity [young, novice] true) 10000 trawler18 ⟨2026, 3, 1⟩
#guard firstAcquisitionEligible (.joint [young, trainee]) 10000 trawler18 ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.joint [young, trainee]) 5000 trawler18 ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.natural young) 10000 oldTrawler ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.natural young) 10000 bigTrawler ⟨2026, 3, 1⟩
#guard !firstAcquisitionEligible (.natural young) 10000 unbalanced ⟨2026, 3, 1⟩
-- Small-scale coastal: three years suffice; other vessels need five
#guard firstAcquisitionEligible (.natural young) 10000 { smallBoat with registered := ⟨2022, 1, 1⟩ } ⟨2025, 3, 1⟩
#guard !firstAcquisitionEligible (.natural young) 10000 { trawler18 with registered := ⟨2022, 1, 1⟩ } ⟨2025, 3, 1⟩

-- Engines (Art. 18)
def sameEngine : EngineCase := ⟨150, 150, none, none, false, 0, false, none⟩
def certified15 : EngineCase := { sameEngine with certifiedCo2 := some (100, 85) }
def certified20 : EngineCase := { sameEngine with certifiedCo2 := some (100, 80) }
def fuel20 : EngineCase := { sameEngine with certifiedFuel := some (500, 400) }
def oldTech : EngineCase := { sameEngine with efficientTechnology := true, ageGapYears := 7 }
def youngTech : EngineCase := { sameEngine with efficientTechnology := true, ageGapYears := 6 }
def hybrid : EngineCase := { sameEngine with lowerCarbonFuel := true }
def hybridButCertified : EngineCase := { certified15 with lowerCarbonFuel := true }
def measured : EngineCase := { sameEngine with measured := some (1000, 790) }
def stronger : EngineCase := { certified20 with newKw := 160 }
#guard engineEligible smallBoat 2026 sameEngine
#guard !engineEligible trawler18 2026 sameEngine
#guard !engineEligible trawler18 2026 certified15
#guard engineEligible trawler18 2026 certified20
#guard engineEligible trawler18 2026 fuel20
#guard engineEligible trawler18 2026 oldTech
#guard !engineEligible trawler18 2026 youngTech
#guard engineEligible trawler18 2026 hybrid
#guard !engineEligible trawler18 2026 hybridButCertified
#guard engineEligible trawler18 2026 measured
#guard !engineEligible trawler18 2026 stronger
#guard !engineEligible bigTrawler 2026 certified20
#guard !engineEligible smallBoatJune 2026 sameEngine

-- Gross tonnage (Art. 19)
def cabin : GtIncrease := ⟨.crewAccommodation, 300, 300, true, .sameSegment, false, false⟩
def cabinAided : GtIncrease := { cabin with withoutAid := false }
def cabinShort : GtIncrease := { cabin with withdrawn := 299 }
def cabinOther : GtIncrease := { cabin with source := .other }
def bow : GtIncrease := { cabin with purpose := .bulbousBow, improvesEfficiency := true }
def bowNoGain : GtIncrease := { bow with improvesEfficiency := false }
def engineRoom : GtIncrease := { cabin with purpose := .efficientEngine, improvesEfficiency := true, withinCertifiedPower := true }
#guard gtEligible trawler18 2026 cabin
#guard !gtEligible trawler18 2026 cabinAided
#guard !gtEligible trawler18 2026 cabinShort
#guard !gtEligible trawler18 2026 cabinOther
#guard gtEligible trawler18 2026 { cabin with source := .unbalancedSegment }
#guard gtEligible trawler18 2026 bow && !gtEligible trawler18 2026 bowNoGain
#guard gtEligible trawler18 2026 engineRoom
#guard !gtEligible trawler18 2026 { engineRoom with withinCertifiedPower := false }
#guard !gtEligible smallBoat 2026 cabin
#guard gtEligible { inlandBoat with registered := ⟨2010, 1, 1⟩ } 2026 cabinAided
#guard gtEligible { inlandBoat with registered := ⟨2010, 1, 1⟩ } 2026 { engineRoom with withoutAid := false }
#guard !gtEligible { inlandBoat with registered := ⟨2010, 1, 1⟩ } 2026 { engineRoom with withinCertifiedPower := false }

-- Permanent cessation (Art. 20)
def scrapping : PermanentCessation := ⟨true, true, true, (95, 120), true⟩
#guard permanentEligible trawler18 scrapping .owner
#guard permanentEligible trawler18 scrapping (.fisher (90, 90))
#guard !permanentEligible trawler18 scrapping (.fisher (85, 200))
#guard !permanentEligible trawler18 { scrapping with vesselDays := (89, 200) } .owner
#guard !permanentEligible trawler18 { scrapping with inActionPlan := false } .owner
#guard !permanentEligible inlandBoat scrapping .owner
#guard registrationBarBreached ⟨2024, 1, 15⟩ ⟨2029, 1, 15⟩
#guard !registrationBarBreached ⟨2024, 1, 15⟩ ⟨2029, 1, 16⟩
-- EUR 10 000 received 15 January 2024, return on 15 July 2026: 915 of 1 827 days not respected
#guard fisherRecovery 1000000 ⟨2024, 1, 15⟩ ⟨2026, 7, 15⟩ == 500821
#guard fisherRecovery 1000000 ⟨2024, 1, 15⟩ ⟨2029, 1, 15⟩ == 0
#guard fisherRecovery 1000000 ⟨2024, 1, 15⟩ ⟨2024, 1, 15⟩ == 1000000

-- Temporary cessation (Art. 21)
def closure : TempRequest := ⟨.conservation, true, 45, .fisherOnBoard, 150, false, false, 0⟩
#guard closure.eligible
#guard !({ closure with adviceRequiresReduction := false } : TempRequest).eligible
#guard ({ closure with ground := .disasterOrCrisis, adviceRequiresReduction := false } : TempRequest).eligible
#guard !({ closure with stoppedDays := 29 } : TempRequest).eligible
#guard !({ closure with activityDays := 119 } : TempRequest).eligible
#guard ({ closure with activityDays := 40, eel := true } : TempRequest).eligible
#guard ({ closure with priorDays := 320 } : TempRequest).eligible
#guard !({ closure with priorDays := 321 } : TempRequest).eligible
#guard !({ closure with inland := true } : TempRequest).eligible
#guard ({ closure with inland := true, ground := .disasterOrCrisis } : TempRequest).eligible
#guard !({ closure with claimant := .vesselOwner false } : TempRequest).eligible
#guard ({ closure with claimant := .vesselOwner true } : TempRequest).eligible
#guard ({ closure with claimant := .fisherOnFoot } : TempRequest).eligible

-- Co-financing (Art. 40)
#guard coFinancingOk .p1e 100000 100000
#guard coFinancingOk .p1a 100000 70000
#guard !coFinancingOk .p1a 100000 70001
#guard !coFinancingOk .p4 100000 70001
#guard SO.p2a.priority == .p2

-- Aid intensity (Art. 41, Annex III)
#guard maxAidBp [] == 5000
#guard maxAidBp [.r17] == 6000
#guard maxAidBp [.r17, .r2Selectivity] == 10000
#guard maxAidBp [.r15, .r4] == 8500
#guard maxAidBp [.r7, .r1] == 4000
#guard maxAidBp [.r1] == 4000
-- EUR 200 000 aquaculture investment by an SME: at most EUR 120 000 public aid
#guard aidOk [.r17] 20000000 12000000
#guard !aidOk [.r17] 20000000 12000001
-- An engine replacement on a small-scale coastal vessel: row 1 prevails, 40 %
#guard aidOk [.r1, .r7] 5000000 2000000
#guard !aidOk [.r1, .r7] 5000000 2000001

end EuLaw.Fisheries.EMFAF.Tests
