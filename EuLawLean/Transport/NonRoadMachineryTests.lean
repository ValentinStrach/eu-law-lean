import EuLawLean.Transport.NonRoadMachinery

/-!
# Regulation (EU) 2016/1628: concrete cases

Engines, machines, measured emissions and dates are invented illustrations. Power in watts,
swept volume in mm3, emissions in mg/kWh.
-/

namespace EuLaw.Transport.NonRoadMachinery.Tests

open EuLaw.Time EuLaw.Transport.NonRoadMachinery

/-! ## Fixtures -/

-- A 100 kW diesel excavator engine.
def excavator : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 100000, use := .general }
-- A 600 kW and a 300 kW constant-speed generating set engine.
def bigGenset : Engine := { ignition := .ci, speed := .constantSpeed, powerW := 600000, use := .generatingSet }
def midGenset : Engine := { ignition := .ci, speed := .constantSpeed, powerW := 300000, use := .generatingSet }
-- A 2 kW chainsaw engine of 45 cm3.
def chainsaw : Engine := { ignition := .si, speed := .variableSpeed, powerW := 2000, use := .handHeld, sweptMm3 := 45000 }
-- A 3 kW lawn mower engine of 160 cm3, rated at 3 000 rpm and at 3 600 rpm.
def mowerSlow : Engine := { ignition := .si, speed := .variableSpeed, powerW := 3000, use := .general, sweptMm3 := 160000, ratedRpm := 3000 }
def mowerFast : Engine := { mowerSlow with ratedRpm := 3600 }
-- A 3 kW engine of 60 cm3 in a tiller (not hand-held).
def tiller : Engine := { ignition := .si, speed := .variableSpeed, powerW := 3000, use := .general, sweptMm3 := 60000 }
-- SI forklift engines of 2 000 cm3 at 25 kW and at exactly 30 kW.
def forklift25 : Engine := { ignition := .si, speed := .variableSpeed, powerW := 25000, use := .general, sweptMm3 := 2000000 }
def forklift30 : Engine := { forklift25 with powerW := 30000 }
-- A 60 kW SI engine.
def si60 : Engine := { ignition := .si, speed := .variableSpeed, powerW := 60000, use := .general }
-- Inland waterway propulsion engines of 400 kW and 15 kW.
def pusher : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 400000, use := .inlandPropulsion }
def dinghy : Engine := { pusher with powerW := 15000 }
-- A 2 500 kW locomotive engine, a 400 kW railcar engine, a 50 kW track machine engine.
def loco : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 2500000, use := .locomotive }
def railcarEngine : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 400000, use := .railcar }
def trackMachine : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 50000, use := .railAuxiliary }
-- Snowmobile and ATV engines.
def sled : Engine := { ignition := .si, speed := .variableSpeed, powerW := 40000, use := .snowmobile }
def dieselSled : Engine := { sled with ignition := .ci }
def quad : Engine := { ignition := .si, speed := .variableSpeed, powerW := 20000, use := .atvOrSbs }
-- NRE engines of 5 kW, 560 kW and 560,001 kW.
def ci5 : Engine := { ignition := .ci, speed := .variableSpeed, powerW := 5000, use := .general }
def ci560 : Engine := { ci5 with powerW := 560000 }
def ci560plus : Engine := { ci5 with powerW := 560001 }

def nreV1 : SubCategory := ⟨.NRE, .v, 1, .noLetter⟩
def nreV5 : SubCategory := ⟨.NRE, .v, 5, .noLetter⟩
def nreV6 : SubCategory := ⟨.NRE, .v, 6, .noLetter⟩
def nrsV3 : SubCategory := ⟨.NRS, .v, 3, .noLetter⟩
def nrsVr1a : SubCategory := ⟨.NRS, .vr, 1, .a⟩
def iwpV1 : SubCategory := ⟨.IWP, .v, 1, .noLetter⟩
def iwpV4 : SubCategory := ⟨.IWP, .v, 4, .noLetter⟩
def rllV1 : SubCategory := ⟨.RLL, .v, 1, .noLetter⟩
def nrgC1 : SubCategory := ⟨.NRG, .c, 1, .noLetter⟩
def smbV1 : SubCategory := ⟨.SMB, .v, 1, .noLetter⟩

/-! ## Scope (Art. 2) and definitions (Art. 3) -/

#guard inScope excavator []
#guard !inScope excavator [.stationary]
-- Art. 2(2)(m): a 20 kW scale model is not excluded; a 5 kW one is.
#guard inScope { excavator with powerW := 20000 } [.scaleModel]
#guard !inScope ci5 [.scaleModel]
-- Art. 2(2)(g): a 15 kW inland vessel engine is excluded.
#guard !inScope dinghy []
-- Art. 3(15): a carried chainsaw is hand-held; a 25 kg generator is not, a 15 kg one is.
def saw : Equipment := ⟨true, false, 6000, true, true, false⟩
def heavyGen : Equipment := ⟨false, false, 25000, false, false, true⟩
def lightGen : Equipment := ⟨false, false, 15000, false, false, true⟩
#guard saw.isHandHeld
#guard !heavyGen.isHandHeld
#guard lightGen.isHandHeld
-- Art. 3(38) to (40): snowmobile mass, ATV, SbS.
#guard isSnowmobile true 454
#guard !isSnowmobile true 455
#guard isATV true 4 1
#guard !isATV true 4 2
#guard isSideBySide true 300 25 6
#guard !isSideBySide true 300 24 6

/-! ## Categories and sub-categories (Art. 4, Annex I) -/

#guard (classify excavator).map (·.code) == some "NRE-v-5"
#guard (classify bigGenset).map (·.code) == some "NRG-c-1"
#guard (classify midGenset).map (·.code) == some "NRE-c-6"
#guard (classify chainsaw).map (·.code) == some "NRSh-v-1a"
#guard (classify mowerSlow).map (·.code) == some "NRS-vi-1a"
#guard (classify mowerFast).map (·.code) == some "NRS-vr-1a"
-- Annex I note: below 19 kW and 80 cm3 outside hand-held machinery, NRSh.
#guard (classify tiller).map (·.code) == some "NRSh-v-1b"
#guard (classify forklift25).map (·.code) == some "NRS-v-2b"
-- Assumption 2: a 30 kW engine is NRS-v-3 (Annex I), not NRS-v-2.
#guard (classify forklift30).map (·.code) == some "NRS-v-3"
-- From 56 kW SI engines are NRE ("all" ignition types).
#guard (classify si60).map (·.code) == some "NRE-v-5"
#guard (classify pusher).map (·.code) == some "IWP-v-4"
#guard classify dinghy == none
#guard (classify loco).map (·.code) == some "RLL-v-1"
#guard (classify railcarEngine).map (·.code) == some "RLR-v-1"
-- Art. 4(3): engines of auxiliary railway vehicles are NRE or NRS.
#guard (classify trackMachine).map (·.code) == some "NRE-v-4"
#guard (classify sled).map (·.code) == some "SMB-v-1"
#guard category dieselSled == some .NRE
#guard (classify quad).map (·.code) == some "ATS-v-1"
#guard (classify ci5).map (·.code) == some "NRE-v-1"
-- NRE-6 includes 560 kW; above it, NRE-7.
#guard (classify ci560).map (·.code) == some "NRE-v-6"
#guard (classify ci560plus).map (·.code) == some "NRE-v-7"

-- Art. 4(1)(1)(b), (5)(b), (8)(b), Art. 15(3): stand-in engines.
#guard installationAllowed .NRE { excavator with powerW := 200000, use := .inlandPropulsion } false
#guard !installationAllowed .NRE { excavator with powerW := 600000, use := .inlandPropulsion } false
#guard installationAllowed .NRE { excavator with use := .locomotive } false
#guard !installationAllowed .IWA pusher false
#guard installationAllowed .IWP { pusher with use := .inlandAuxiliary } true
#guard !installationAllowed .IWP { pusher with use := .inlandAuxiliary } false
#guard installationAllowed .RLR loco false
#guard !installationAllowed .RLL railcarEngine false
-- Art. 4(2): variable for constant speed, not the reverse.
#guard speedCompatible .variableSpeed .constantSpeed
#guard !speedCompatible .constantSpeed .variableSpeed

/-! ## Stage V limits (Annex II) -/

-- NRE-v-5 diesel engine.
def cleanDiesel : Measured := { co := 1000, hc := 50, nox := 350, pm := 10, pn := 500000000000 }
#guard meetsStageV nreV5 cleanDiesel
#guard !meetsStageV nreV5 { cleanDiesel with nox := 450 }
#guard !meetsStageV nreV5 { cleanDiesel with pn := 2000000000000 }
-- NRE-7 has no PN limit and NOx 3,50 g/kWh.
#guard meetsStageV ⟨.NRE, .v, 7, .noLetter⟩ { cleanDiesel with nox := 3000, pm := 40, pn := 9000000000000 }
-- Footnote (1) of Table II-1: PM 0,60 for hand-startable, air-cooled direct injection.
def smallDiesel : Measured := { co := 5000, hc := 1000, nox := 6000, pm := 500 }
#guard !meetsStageV nreV1 smallDiesel
#guard meetsStageV nreV1 smallDiesel true
-- Dual-fuel NRE-v-6 at GER 50 %: HC limit 1,015 g/kWh instead of 0,19.
#guard gasHcLimitUg 1100 5000 == 1015000
def dualFuel : Measured := { co := 1000, hc := 900, nox := 350, pm := 10, pn := 100000000000, gerBp := 5000 }
#guard meetsStageV nreV6 dualFuel
#guard !meetsStageV nreV6 { dualFuel with hc := 1100 }
#guard !meetsStageV nreV6 { dualFuel with gerBp := 0 }
-- Gas IWP-v-1 (GER 100 %): HC capped at 0,19 + 6,00; NOx at 4,70 - 0,19 = 4,51.
#guard gasHcLimitUg 6000 10000 == 6190000
def lngVessel : Measured := { co := 2000, hc := 3000, nox := 4500, pm := 100, gerBp := 10000 }
#guard meetsStageV iwpV1 lngVessel
#guard !meetsStageV iwpV1 { lngVessel with nox := 4600 }
#guard !meetsStageV iwpV1 { lngVessel with gerBp := 0 }
-- NRS-v-3: the main limits, and the alternative of footnote (*1).
#guard meetsStageV nrsV3 { co := 4300, hc := 1350, nox := 1350 }
#guard !meetsStageV nrsV3 { co := 15000, hc := 600, nox := 900 }
#guard meetsStageV nrsV3 { co := 15000, hc := 400, nox := 600 }
#guard !meetsStageV nrsV3 { co := 16000, hc := 400, nox := 600 }
#guard !meetsStageV nrsV3 { co := 21000, hc := 100, nox := 100 }
-- The standard point (4,40; 2,70) lies above the alternative curve (8,63 > 8,57).
#guard !nrsAlternative { co := 4400, hc := 1350, nox := 1350 }
-- The alternative does not apply to NRS-vr-1a, whose limits are much higher anyway.
#guard !nrsAlternativeApplies nrsVr1a
#guard meetsStageV nrsVr1a { co := 500000, hc := 6000, nox := 3000 }
-- SMB: no NOx limit.
#guard meetsStageV smbV1 { co := 200000, hc := 60000, nox := 99999 }
#guard !meetsStageV smbV1 { co := 280000, hc := 60000, nox := 0 }

/-! ## Dates (Annex III, Arts. 18, 22, 58(1) to (4)) -/

#guard placingDate nreV5 == ⟨2020, 1, 1⟩
#guard approvalDate nreV5 == ⟨2019, 1, 1⟩
#guard placingDate nreV6 == ⟨2019, 1, 1⟩
#guard placingDate iwpV4 == ⟨2020, 1, 1⟩
#guard placingDate rllV1 == ⟨2021, 1, 1⟩
#guard !stageVPlacingRequired rllV1 ⟨2020, 12, 31⟩
#guard stageVPlacingRequired rllV1 ⟨2021, 1, 1⟩
#guard stageVApprovalRequired rllV1 ⟨2020, 1, 1⟩
#guard mayGrantOldApproval nreV5 ⟨2018, 12, 31⟩
#guard !mayGrantOldApproval nreV5 ⟨2019, 1, 1⟩
#guard mayPlaceOldEngine nreV5 ⟨2019, 12, 31⟩
-- Art. 18(2)(c): a family spanning NRE-5 and NRE-6 follows the 2019 date.
#guard familyPomYear [nreV5, nreV6] == 2019

/-! ## Transition engines (Art. 58(5) to (8)) -/

#guard transitionCase nreV6 {} == .date2019
#guard lastTransitionDay nreV6 {} == ⟨2021, 12, 31⟩
#guard machineProductionCutoff nreV6 {} == ⟨2021, 7, 1⟩
#guard transitionCase nreV5 {} == .date2020
#guard lastTransitionDay nreV5 {} == ⟨2022, 9, 30⟩
#guard machineProductionCutoff nreV5 {} == ⟨2022, 1, 1⟩
#guard transitionCase nreV5 { smallOem := true } == .smallOemOrCrane
#guard lastTransitionDay nreV5 { mobileCrane := true } == ⟨2022, 12, 31⟩
#guard machineProductionCutoff nreV5 { smallOem := true } == ⟨2022, 7, 1⟩
#guard transitionCase nrsVr1a { snowThrower := true } == .snowThrower
#guard lastTransitionDay nrsVr1a { snowThrower := true } == ⟨2022, 12, 31⟩
#guard machineProductionCutoff nrsVr1a { snowThrower := true } == ⟨2022, 7, 1⟩
-- The snow thrower extension is for NRS below 19 kW only.
#guard transitionCase nrsV3 { snowThrower := true } == .date2019
-- The small OEM extension is for NRE only: IWP-4 stays at 33 months.
#guard transitionCase iwpV4 { smallOem := true } == .date2020
#guard lastTransitionDay iwpV4 { smallOem := true } == ⟨2022, 9, 30⟩
#guard transitionCase rllV1 {} == .base
#guard lastTransitionDay rllV1 {} == ⟨2022, 12, 31⟩
#guard machineProductionCutoff rllV1 {} == ⟨2022, 7, 1⟩
-- Art. 58(5) second subparagraph: two OEMs under common control making 60 and 40 machines.
#guard isSmallOem [60, 39]
#guard !isSmallOem [60, 40]
-- Art. 3(32): produced in December 2018 for a 2019 date, complying with Stage IV.
#guard isTransitionEngine nreV6 ⟨2018, 12⟩ true false
#guard !isTransitionEngine nreV6 ⟨2019, 1⟩ true false
#guard !isTransitionEngine nreV6 ⟨2018, 12⟩ false false
-- Placing an excavator with an NRE-v-6 transition engine.
#guard transitionPlacingAllowed nreV6 {} true (some ⟨2021, 6⟩) ⟨2021, 12, 31⟩
#guard !transitionPlacingAllowed nreV6 {} true (some ⟨2021, 7⟩) ⟨2021, 12, 31⟩
#guard !transitionPlacingAllowed nreV6 {} true (some ⟨2021, 6⟩) ⟨2022, 1, 1⟩
#guard !transitionPlacingAllowed nreV6 {} true none ⟨2018, 12, 31⟩
#guard transitionPlacingAllowed nreV6 {} true none ⟨2019, 1, 1⟩

/-! ## Replacement engines and derogations (Arts. 34, 58(9) to (12)) -/

#guard isReplacementEngine true true
#guard replacement58_11 nreV5 100000 (some ⟨2014, 12, 31⟩) true false ⟨2025, 6, 1⟩ == .mandatory
#guard replacement58_11 nreV5 100000 (some ⟨2004, 12, 31⟩) true false ⟨2025, 6, 1⟩ == .notAllowed
#guard replacement58_11 nreV5 100000 (some ⟨2019, 12, 31⟩) true false ⟨2040, 1, 1⟩ == .notAllowed
#guard replacement58_11 ⟨.NRE, .v, 7, .noLetter⟩ 700000 none false true ⟨2030, 1, 1⟩ == .mandatory
#guard replacement58_10 nrgC1 700000 true ⟨2033, 12, 31⟩ == .mandatory
#guard replacement58_10 nrgC1 700000 true ⟨2034, 1, 1⟩ == .notAllowed
#guard replacement58_10 nrsVr1a 15000 true ⟨2025, 1, 1⟩ == .notAllowed
#guard railReplacement .RLL ⟨2010, 5, 1⟩ true true == .optional
#guard railReplacement .RLL ⟨2010, 5, 1⟩ false true == .notAllowed
#guard railReplacement .RLR ⟨2015, 5, 1⟩ false true == .optional
#guard railReplacement .NRE ⟨2015, 5, 1⟩ true true == .notAllowed
#guard isolatedNetwork .RLL 3000000 true true ⟨2026, 9, 17⟩ == .optional
#guard isolatedNetwork .RLL 3000000 true true ⟨2026, 12, 11⟩ == .notAllowed
#guard isolatedNetwork .RLL 1500000 true true ⟨2025, 1, 1⟩ == .notAllowed
#guard cottonHarvestingOptOut ⟨2026, 9, 17⟩
#guard !cottonHarvestingOptOut ⟨2026, 12, 11⟩
#guard armedForcesExempt .armedForces
#guard !armedForcesExempt .civilDefence
#guard routePermission .forExport == .outsideScope
#guard routePermission .explosiveAtmosphere == .mandatory
#guard routePermission .lifeboat == .optional
-- Art. 32(2), Art. 33(1): markings.
#guard supplementaryMarking .transition
#guard supplementaryMarking .replacement58
#guard !supplementaryMarking .typeApproved
#guard !supplementaryMarking .isolatedNetwork
#guard temporaryMarking .separateAftertreatment
#guard newTechnologyConditions true true true
#guard !newTechnologyConditions true false true
#guard provisionalMinimumEnd ⟨2024, 3, 31⟩ == ⟨2027, 3, 31⟩
#guard provisionalRevocation ⟨2024, 8, 31⟩ == ⟨2025, 2, 28⟩

/-! ## Operators and OEMs (Arts. 8 to 17, 37) -/

#guard retentionEnd ⟨2020, 3, 15⟩ == ⟨2030, 3, 15⟩
#guard notificationPeriodEnd ⟨2020, 3, 15⟩ == ⟨2025, 3, 15⟩
-- Art. 37(1)(a): 14 February 2026 is a Saturday, so the report is due on Monday 16 February.
#guard productionReportDue [] 2025 == ⟨2026, 2, 16⟩
#guard productionReportDue [] 2024 == ⟨2025, 2, 14⟩
#guard productionListRetentionEnd ⟨2030, 1, 1⟩ == ⟨2050, 1, 1⟩
#guard packageRetentionEnd ⟨2030, 1, 1⟩ == ⟨2055, 1, 1⟩
#guard representativesOk false true true
#guard !representativesOk false true false
#guard importerMayPlace true true true true
#guard !importerMayPlace true true false true
#guard !distributorMayMakeAvailable true true true false
#guard oemTreatedAsManufacturer false false
#guard !oemTreatedAsManufacturer true false
#guard resellerTreatedAsManufacturer true false
#guard oemDuties false true false == [.duplicateMarking, .machineProductionDate]
#guard oemDuties true false true == [.assemblyInformation]

/-! ## Dates of the act (Arts. 55, 57, 59, 60, 64, 65) -/

#guard entryIntoForceDate == ⟨2016, 10, 6⟩
#guard entryIntoForceDate == art61Date
#guard delegationEnd == ⟨2026, 10, 6⟩
#guard applicationDate == ⟨2017, 1, 1⟩
#guard penaltiesNotification == ⟨2018, 10, 7⟩
#guard reportDates.2 == ⟨2022, 12, 31⟩
#guard reviewDates.length == 3
#guard railProjectListDeadline == ⟨2017, 9, 17⟩

end EuLaw.Transport.NonRoadMachinery.Tests
