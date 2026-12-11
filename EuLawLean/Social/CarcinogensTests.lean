import EuLawLean.Social.Carcinogens

/-!
# Tests: Directive 2004/37/EC, carcinogens, mutagens and reprotoxic substances at work

Concrete cases checked at build time. Workplaces, workers and measurements are invented
illustrations. Concentrations in ng/m3 or ppb, blood lead in tenths of ug Pb/100 ml.
-/

namespace EuLaw.Social.CarcinogensTests

open EuLaw.Time
open EuLaw.Social.Carcinogens

-- Dates and versions (Art. 21, Directive 2026/2450)
#guard versionOn ⟨2026, 11, 18⟩ == .consolidated2024
#guard versionOn ⟨2026, 11, 19⟩ == .amended2026
#guard versionOn ⟨2026, 12, 11⟩ == .amended2026

-- Annex III transcription spot checks (EC and CAS numbers, values)
#guard (rowOf .consolidated2024 .benzene).map (·.cas) == some "71-43-2"
#guard (rowOf .consolidated2024 .formaldehyde).map (·.ec) == some "200-001-8"
#guard (rowOf .consolidated2024 .trichloroethylene).map (·.stel) == some [mg 164100000, ppm 30000]
#guard (rowOf .consolidated2024 .methoxyethanol).map (·.twa) == some [ppm 1000]
#guard (rowOf .consolidated2024 .hydrazine).map (·.twa) == some [mg 13000, ppm 10]
#guard (rowOf .consolidated2024 .carbonMonoxide).map (·.stel) == some [mg 117000000, ppm 100000]
#guard (rowOf .consolidated2024 .refractoryCeramicFibres).map (·.twa) == some [fibres 300]
#guard (rowOf .consolidated2024 .cobalt).isNone
#guard (rowOf .amended2026 .cobalt).map (·.twa) == some [mg 10000 .inhalable, mg 2500 .respirable]
#guard (rowOf .amended2026 .dioxane).map (·.cas) == some "123-91-1"
#guard (rowOf .amended2026 .isoprene).map (·.twa) == some [mg 8500000, ppm 3000]
#guard (rowOf .consolidated2024 .pahMixtures).map (·.twa) == some []
#guard (rowOf .amended2026 .pahMixtures).map (·.twa) == some [mg 70 .benzoAPyrene]
#guard (rowOf .consolidated2024 .dieselExhaust).map (·.notations) == some []
#guard (rowOf .consolidated2024 .acrylonitrile).map (·.notations) == some [.skin, .dermalSensitisation]

-- Fixtures: workplaces and exposures
def foundry : Workplace := ⟨[.weldingFume], false⟩
def mine : Workplace := ⟨[.undergroundMiningTunnelling], false⟩
def mortuary : Workplace := ⟨[.healthCareFuneralEmbalming], false⟩
def coker : Workplace := ⟨[.coking], false⟩
def bmState : Workplace := ⟨[], true⟩

-- 0,008 mg/m3 of chromium (VI) for 6 hours, then nothing
def crShift : Exposure := ⟨.mgM3, .stated, [(8000, 360), (0, 120)], 8000⟩
-- 0,02 mg/m3 of chromium (VI) for a full welding shift
def crWelding : Exposure := ⟨.mgM3, .stated, [(20000, 480)], 20000⟩
-- 0,06 mg/m3 elemental carbon in a tunnel
def dieselShift : Exposure := ⟨.mgM3, .elementalCarbon, [(60000, 480)], 60000⟩
-- formaldehyde at 0,4 ppm over the shift with a 0,7 ppm peak
def formShift : Exposure := ⟨.ppm, .stated, [(400, 480)], 700⟩
-- benzo[a]pyrene 0,0001 mg/m3 at a coking plant
def bapShift : Exposure := ⟨.mgM3, .benzoAPyrene, [(100, 480)], 100⟩
-- trichloroethylene 8 ppm average, 35 ppm peak
def tceShift : Exposure := ⟨.ppm, .stated, [(8000, 480)], 35000⟩

-- Chromium (VI): 0,006 mg/m3 8-hour average complied with 0,010 in 2024, not with 0,005 in 2025
#guard chromiumRow.compliesOn .general ⟨2024, 6, 1⟩ crShift
#guard !chromiumRow.compliesOn .general ⟨2025, 1, 17⟩ crShift
-- Welding: 0,02 mg/m3 under the 0,025 sector value, above the general 0,010
#guard chromiumRow.compliesOn foundry ⟨2024, 6, 1⟩ crWelding
#guard !chromiumRow.compliesOn .general ⟨2024, 6, 1⟩ crWelding

-- Diesel: no limit in a tunnel before 21 February 2026, then 0,05 mg/m3
#guard dieselRow.compliesOn mine ⟨2025, 12, 1⟩ dieselShift
#guard !dieselRow.compliesOn mine ⟨2026, 2, 21⟩ dieselShift
#guard !dieselRow.compliesOn .general ⟨2024, 1, 1⟩ dieselShift

-- Formaldehyde: 0,4 ppm complied in a mortuary until 11 July 2024; the 0,6 ppm peak still fails
#guard !formaldehydeRow.compliesOn mortuary ⟨2024, 1, 1⟩ formShift
#guard (formaldehydeRow.twaOn mortuary ⟨2024, 7, 10⟩) == [mg 620000, ppm 500]
#guard (formaldehydeRow.twaOn mortuary ⟨2024, 7, 11⟩) == [mg 370000, ppm 300]
#guard !exceeds 480 (formaldehydeRow.twaOn mortuary ⟨2024, 1, 1⟩) .ppm .stated formShift.dose
#guard exceeds 1 (formaldehydeRow.stelOn mortuary ⟨2024, 1, 1⟩) .ppm .stated formShift.peak15

-- PAH (Directive 2026/2450): 0,0001 mg/m3 benzo[a]pyrene allowed at a coking plant until 2033
#guard pahRow2026.compliesOn coker ⟨2030, 1, 1⟩ bapShift
#guard !pahRow2026.compliesOn coker ⟨2033, 11, 20⟩ bapShift
#guard !pahRow2026.compliesOn .general ⟨2030, 1, 1⟩ bapShift

-- Trichloroethylene: 8-hour value respected, short-term value of 30 ppm exceeded
#guard !exceeds 480 [ppm 10000] .ppm .stated tceShift.dose
#guard !(rowOf .consolidated2024 .trichloroethylene).any (·.compliesFinal tceShift)

-- Cadmium, note (12): respirable value only in a biomonitoring Member State
#guard (cadmiumRow.twaOn bmState ⟨2026, 1, 1⟩) == [mg 4000 .respirable]
#guard (cadmiumRow.twaOn .general ⟨2026, 1, 1⟩) == [mg 4000 .inhalable]
#guard (cadmiumRow.twaOn bmState ⟨2027, 7, 11⟩) == [mg 1000 .inhalable]

-- Nickel: 0,1 mg/m3 inhalable until 18 January 2025, then 0,05 inhalable and 0,01 respirable
#guard (nickelRow.twaOn .general ⟨2025, 1, 17⟩) == [mg 100000 .inhalable]
#guard (nickelRow.twaOn .general ⟨2025, 1, 18⟩) == [mg 10000 .respirable, mg 50000 .inhalable]

-- Benzene: three stages
#guard (benzeneRow.twaOn .general ⟨2024, 4, 4⟩) == [mg 3250000, ppm 1000]
#guard (benzeneRow.twaOn .general ⟨2024, 4, 5⟩) == [mg 1650000, ppm 500]
#guard (benzeneRow.twaOn .general ⟨2026, 4, 5⟩) == [mg 660000, ppm 200]

-- Definitions (Art. 2) under both versions
def weldingFumeOnlyCarc : AgentFacts := ⟨false, false, false, some .weldingFumes, true, false, false⟩
def dieselFacts : AgentFacts := ⟨false, false, false, some .dieselExhaust, true, false, false⟩
def reproProcess : AgentFacts := ⟨false, false, false, some .weldingFumes, false, false, true⟩
#guard !weldingFumeOnlyCarc.covered .consolidated2024
#guard weldingFumeOnlyCarc.isCarcinogen .amended2026
#guard !weldingFumeOnlyCarc.isMutagen .amended2026
#guard dieselFacts.isMutagen .consolidated2024
#guard !dieselFacts.isMutagen .amended2026
#guard reproProcess.isReprotoxic .amended2026
#guard !applies .amended2026 [dieselFacts] true
#guard applies .amended2026 [dieselFacts] false

-- Arts. 4 and 5: substitution, closed system, minimisation
#guard requirement .carcinogenOrMutagen true false == .replace
#guard requirement .carcinogenOrMutagen false true == .closedSystem
#guard requirement .carcinogenOrMutagen false false == .exposureAsLowAsPossible
#guard requirement .thresholdReprotoxic false false == .riskToMinimum
#guard requirement .otherReprotoxic false false == .riskToMinimum
#guard mustConsiderNoSafeLevel .otherReprotoxic
#guard agentKind false (reproClass .amended2026 .lead) == .nonThresholdReprotoxic
#guard !art5_5Complete [.limitQuantities, .hygiene]
#guard art5_5Complete allMeasures
#guard protectionChoiceOk ⟨false, false, false, true⟩ .individual
#guard !protectionChoiceOk ⟨false, false, true, true⟩ .individual

-- Lead (Annex IIIa)
def smelter : LeadWorker := ⟨400, true, true, false, 20000⟩
def smelterNoTrend : LeadWorker := ⟨400, true, false, false, 20000⟩
def youngTechnician : LeadWorker := ⟨50, false, false, true, 5000⟩
def office : LeadWorker := ⟨20, false, false, true, 1000⟩
#guard smelter.mayContinue ⟨2027, 3, 1⟩
#guard !smelterNoTrend.mayContinue ⟨2027, 3, 1⟩
#guard !smelter.mayContinue ⟨2029, 1, 1⟩
#guard smelter.medicalSurveillance none
#guard youngTechnician.medicalSurveillance none
#guard !office.medicalSurveillance none
#guard office.medicalSurveillance (some 15)
#guard historicalExposure ⟨2026, 4, 8⟩
#guard !historicalExposure ⟨2026, 4, 9⟩
#guard surveillanceMandatory .amended2026 .dioxane
#guard !surveillanceMandatory .consolidated2024 .dioxane
#guard !mayAssign .amended2026 .lead false
#guard dioxaneBlv == 45

-- Art. 10: hygiene and breaks
#guard (Hygiene.mk true true true true true true 0).compliant
#guard !(Hygiene.mk true true true true true true 1500).compliant
#guard breaksEntitled .amended2026 true
#guard !breaksEntitled .consolidated2024 true

-- Art. 15: record keeping
#guard keepUntil ⟨2026, 12, 31⟩ true false == ⟨2066, 12, 31⟩
#guard keepUntil ⟨2026, 12, 31⟩ false true == ⟨2031, 12, 31⟩
#guard keepUntil ⟨2024, 2, 29⟩ true true == ⟨2064, 2, 29⟩
#guard keepUntil ⟨2024, 2, 29⟩ false true == ⟨2029, 2, 28⟩

-- Art. 17a: delegation periods
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDeadline 0 == ⟨2023, 10, 26⟩
#guard oppositionDeadline 1 == ⟨2029, 4, 26⟩
#guard objectionMonths true == 4

-- Art. 14: health surveillance
#guard othersMayBeSurveilled false true
#guard notifiable true false false true
#guard !notifiable true false false false

end EuLaw.Social.CarcinogensTests
