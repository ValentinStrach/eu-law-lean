import EuLawLean.Statistics.WasteStatistics

/-!
# Tests: Regulation (EC) No 2150/2002 on waste statistics

Reference years and transmission dates, the NACE items of Annex I under both editions, the
waste categories and units, the operations and characteristics of Annex II, data collection,
confidentiality, the spent transitional dates and the reports.
-/

namespace EuLaw.Statistics.WasteStatistics.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Statistics.WasteStatistics

/-! ## Entry into force and reference years (Art. 9, Section 5) -/

#guard inForce == ⟨2002, 12, 29⟩
#guard firstReferenceYear == 2004
#guard isReferenceYear 2004 && isReferenceYear 2010 && isReferenceYear 2024 && isReferenceYear 2026
#guard !isReferenceYear 2002 && !isReferenceYear 2025 && !isReferenceYear 2027
-- Edition by reference year: the 2024 data, transmitted in 2026, still use NACE Rev. 2.
#guard editionFor 2008 == none
#guard editionFor 2010 == some .ed2010 && editionFor 2024 == some .ed2010
#guard editionFor 2026 == some .ed2026 && editionFor 2028 == some .ed2026

/-! ## Transmission within 18 months (Section 6) -/

#guard transmissionDeadline 2022 == ⟨2024, 6, 30⟩
#guard transmissionDeadline 2024 == ⟨2026, 6, 30⟩
#guard transmissionDeadline 2026 == ⟨2028, 6, 30⟩
-- 30 June 2026 is a Tuesday: no extension under Art. 3(4) of Regulation 1182/71.
#guard (transmissionDeadline 2024).weekday == .tuesday
#guard Date.ofDays (transmissionLastDay [] 2024) == ⟨2026, 6, 30⟩
-- 30 June 2030 is a Sunday: the calendar deadline stays, the 1182/71 reading moves to 1 July.
#guard (transmissionDeadline 2028).weekday == .sunday
#guard Date.ofDays (transmissionLastDay [] 2028) == ⟨2030, 7, 1⟩
-- 30 June 2024 (reference year 2022) was a Sunday as well.
#guard (transmissionDeadline 2022).weekday == .sunday
#guard Date.ofDays (transmissionLastDay [] 2022) == ⟨2024, 7, 1⟩

/-! ## Annex I, Section 8: items of activities -/

-- Dairy (10.51): item 3; steel (24.10): item 10; cement (23.51): item 9.
#guard itemOfClass .ed2026 1051 == some 3
#guard itemOfClass .ed2026 2410 == some 10 && itemOfClass .ed2026 2351 == some 9
-- Power plant (35.11): item 13; waste collection (38.11): item 15; sewerage (37.00): item 14.
#guard itemOfClass .ed2026 3511 == some 13
#guard itemOfClass .ed2026 3811 == some 15 && itemOfClass .ed2026 3700 == some 14
-- Construction of buildings (41.00): item 16; a supermarket (47.11): item 17.
#guard itemOfClass .ed2026 4100 == some 16 && itemOfClass .ed2026 4711 == some 17
-- Wholesale of waste and scrap: 46.87 in Rev. 2.1 and 46.77 in Rev. 2, item 18.
#guard itemOfClass .ed2026 4687 == some 18 && itemOfClass .ed2010 4677 == some 18
-- 46.77 is not a class of Rev. 2.1; the function only checks the division (Assumptions).
#guard !EuLaw.Statistics.NACE.classes21.contains 4677 && itemOfClass .ed2026 4677 == some 17
-- The Rev. 2.1 classes used in these examples exist.
#guard [1051, 2410, 2351, 3511, 3811, 3700, 4100, 4711, 4687].all EuLaw.Statistics.NACE.classes21.contains
-- Car dealers (45.11) are services under Rev. 2; division 45 does not exist in Rev. 2.1.
#guard itemOfClass .ed2010 4511 == some 17 && itemOfClass .ed2026 4511 == none
-- Extraterritorial bodies: Section U in Rev. 2 and Section V in Rev. 2.1, both item 17.
#guard itemOfDivision .ed2010 99 == some 17 && itemOfDivision .ed2026 99 == some 17
-- Non-existent divisions.
#guard itemOfDivision .ed2026 4 == none && itemOfDivision .ed2026 34 == none
#guard Generator.household.item .ed2026 == some 19
-- Every class of NACE Rev. 2.1 falls in an item (Annex I, Section 1(1)).
#guard EuLaw.Statistics.NACE.classes21.all (fun c => (itemOfClass .ed2026 c).isSome)
-- Exactly one class is item 18.
#guard (EuLaw.Statistics.NACE.classes21.filter (fun c => itemOfClass .ed2026 c == some 18)) == [4687]

/-! ## Annex I, Sections 2 to 4: categories, characteristics, units -/

#guard categories.length == 51
#guard (categories.filter (·.hazardous)).map (·.item) ==
  [1, 3, 4, 6, 8, 10, 12, 17, 22, 24, 26, 28, 30, 36, 38, 41, 43, 45, 47, 49, 51]
-- Dry matter: industrial effluent sludges, sludges from waste treatment, common sludges,
-- dredging spoils.
#guard (categories.filter (·.unit == .tonneDryMatter)).map (·.item) == [7, 8, 9, 10, 39, 48, 49]
-- Each EWC-Stat aggregate appears at most once with each hazard flag.
def keys : List (String × Bool) := categories.map (fun c => (c.codes, c.hazardous))
#guard keys.eraseDups.length == 51
-- Used oils and PCB waste exist only as hazardous; paper only as non-hazardous.
#guard (categories.filter (·.codes == "01.3")).map (·.hazardous) == [true]
#guard (categories.filter (·.codes == "07.7")).map (·.hazardous) == [true]
#guard (categories.filter (·.codes == "07.2")).map (·.hazardous) == [false]
#guard (GenCharacteristic.quantity 34 19).unit == some .tonneWet
#guard (GenCharacteristic.quantity 39 15).unit == some .tonneDryMatter
#guard GenCharacteristic.populationServed.unit == some .percentPopulation
#guard (GenCharacteristic.quantity 52 1).unit == none
#guard generationCells.length == 969

/-! ## Coverage (Art. 1(2), Annex I, Section 1) -/

#guard ({} : Arising).covered
#guard !({ radioactive := true } : Arising).covered
#guard !({ recycledOnSite := true } : Arising).covered
#guard ({ fromTreatment := true } : Arising).covered

/-! ## Annex II: operations, facilities, characteristics -/

#guard (Operation.R 1).item == some .i1 && (Operation.D 10).item == some .i2
#guard (Operation.R 3).item == some .i3a && (Operation.R 11).item == some .i3a
#guard Operation.backfilling.item == some .i3b
#guard (Operation.D 1).item == some .i4 && (Operation.D 12).item == some .i4
#guard (Operation.D 7).item == some .i5
-- Storage pending treatment (R13, D15) is not a listed operation.
#guard (Operation.R 13).item == none && (Operation.D 15).item == none
-- A municipal incinerator with energy recovery (R1) is covered; a storage yard (R13) is not.
def incinerator : Facility := { operations := [.R 1] }
def storageYard : Facility := { operations := [.R 13] }
def onSiteRecycler : Facility := { operations := [.R 5], onSiteRecyclingOnly := true }
def unpermitted : Facility := { operations := [.D 1], permitOrRegistration := false }
#guard incinerator.covered && !storageYard.covered
#guard !onSiteRecycler.covered && !unpermitted.covered
#guard ({ operations := [.R 13, .D 1] } : Facility).covered
-- Characteristics.
#guard OpItem.all.filter TreatCharacteristic.landfillNumberCapacity.appliesTo == [.i4]
#guard OpItem.all.filter TreatCharacteristic.facilityNumber.appliesTo == [.i1, .i2, .i3a, .i3b, .i4]
#guard OpItem.all.filter TreatCharacteristic.facilityCapacity.appliesTo == [.i1, .i2, .i4]
#guard TreatCharacteristic.facilityNumber.level == .nuts2
#guard TreatCharacteristic.landfillsClosed.level == .national
#guard OpItem.i4.capacityUnit == .cubicMetresRemaining
#guard OpItem.i1.capacityUnit == .tonnesPerYearOrGJ

/-! ## Data collection (Art. 3) -/

#guard sourcesOk [.survey, .administrative] && !sourcesOk []
-- A bakery with 6 employees is outside the surveys; a 6-employee asbestos remover that is a
-- significant contributor is inside; a 40-employee plant is inside.
#guard !inSurvey 6 false && inSurvey 6 true && inSurvey 40 false
#guard inSurvey 10 false && !inSurvey 9 false
#guard allCoverageMet 9000 [9500, 9800, 9000] && !allCoverageMet 9000 [9500, 8900]
#guard ({ precision := true, methodsDescribed := true, statUnitEffect := true } : QualityReport).complete
#guard !({ precision := true, methodsDescribed := false, statUnitEffect := true } : QualityReport).complete

/-! ## Confidentiality (Art. 3(5), (6)) -/

#guard EuropeanStatistics.allowed (transmissionRequest .direct)
#guard !EuropeanStatistics.allowed singleFacilityRelease
-- With the facility's agreement, the release is allowed.
#guard EuropeanStatistics.allowed { singleFacilityRelease with consent := true }
-- Aggregated, non-identifying results are released freely.
#guard EuropeanStatistics.allowed { singleFacilityRelease with identifiability := .anonymous }

/-! ## Transitional derogations and pilot studies (Arts. 4, 5) -/

#guard derogationLawful .agricultureFisheries true 2004 ⟨2005, 6, 30⟩
#guard !derogationLawful .agricultureFisheries true 2006 ⟨2005, 6, 30⟩
#guard !derogationLawful .servicesAndTreatment true 2004 ⟨2005, 6, 30⟩
#guard !derogationLawful .agricultureFisheries false 2004 ⟨2005, 6, 30⟩
#guard pilotFundingOk .importExport 10000 && !pilotFundingOk .importExport 10001
#guard importExportPilotDeadline == ⟨2005, 12, 29⟩
#guard !importExportCovered true false && importExportCovered true true

/-! ## Measures, committee, reports (Arts. 6 to 8) -/

#guard Measure.transmissionFormat.procedure == .regulatory
#guard Measure.equivalenceTable.procedure == .regulatoryWithScrutiny
#guard Measure.minimumCoverage.procedure == .regulatoryWithScrutiny
#guard regulatoryPeriodMonths == 3 && sentToWasteCommittee .qualityCriteria
#guard exemptionLawful true true && !exemptionLawful true false && !exemptionLawful false true
#guard transmissionFormatDeadline == ⟨2004, 12, 29⟩
#guard reportDue 0 == ⟨2007, 12, 29⟩ && reportDue 1 == ⟨2010, 12, 29⟩
#guard reportDue 6 == ⟨2025, 12, 29⟩ && reportDue 7 == ⟨2028, 12, 29⟩

end EuLaw.Statistics.WasteStatistics.Tests
