import EuLawLean.Environment.ShipRecycling

/-! Tests for Regulation (EU) No 1257/2013 on ship recycling, consolidated 02013R1257-20240520
(with Decision (EU) 2018/853 and Regulation (EU) 2024/1157). -/

namespace EuLaw.Environment.ShipRecycling

open EuLaw.Time

-- Art. 31 and Art. 24(2): entry into force on 30 December 2013.
#guard entryIntoForce == ⟨2013, 12, 30⟩
#guard delegationPeriodEnd 0 == ⟨2018, 12, 30⟩
#guard objectionMonths false == 2 && objectionMonths true == 4

-- Art. 32(1): the date of application.
#guard applicationDate none == ⟨2018, 12, 31⟩
-- Threshold reached on 15 March 2017: six months later, 15 September 2017.
#guard applicationDate (some ⟨2017, 3, 15⟩) == ⟨2017, 9, 15⟩
-- Threshold reached early in 2015: the floor of 31 December 2015 applies.
#guard applicationDate (some ⟨2015, 1, 10⟩) == ⟨2015, 12, 31⟩
-- Threshold reached on 1 August 2018: six months later is after 31 December 2018.
#guard applicationDate (some ⟨2018, 8, 1⟩) == ⟨2018, 12, 31⟩
-- Art. 32(1)(a): capacity of the listed facilities.
#guard maxAnnualOutput [120000, 150000, 90000] == 150000
#guard maxAnnualOutput [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 999] == 1
#guard capacityReached 2500000
#guard !capacityReached 2499999

-- Art. 32(2): staggered dates.
#guard appliesFrom none .art2 == ⟨2014, 12, 31⟩
#guard appliesFrom none .art13to16 == ⟨2014, 12, 31⟩
#guard appliesFrom none .art12_1_8 == ⟨2020, 12, 31⟩
#guard appliesFrom none .other == ⟨2018, 12, 31⟩

-- Art. 32(4): derogation for a Member State without ships.
#guard mayDerogate true 0 false true "6"
#guard !mayDerogate true 0 false true "5"
#guard !mayDerogate true 0 false true "16(6)"
#guard !mayDerogate false 2 false true "6"
#guard mayDerogate false 3 false true "9"
#guard !mayDerogate true 0 true true "6"

-- Art. 29 and 30.
#guard financialIncentiveReportBy == ⟨2016, 12, 31⟩
#guard applicationReportBy (applicationDate none) == ⟨2023, 12, 31⟩

-- Art. 2: scope.
def bulker : Ship := ⟨.memberState, 40000, false, false, false⟩
def tug : Ship := ⟨.memberState, 450, false, false, false⟩
def threshold : Ship := ⟨.memberState, 500, false, false, false⟩
def frigate : Ship := ⟨.memberState, 4000, true, false, false⟩
def domesticFerry : Ship := ⟨.memberState, 3000, false, true, false⟩
def foreignCalling : Ship := ⟨.thirdCountry, 60000, false, false, true⟩
def foreignAway : Ship := ⟨.thirdCountry, 60000, false, false, false⟩

#guard inScope bulker
#guard !inScope tug
-- 500 GT exactly is not "less than 500 GT".
#guard inScope threshold
#guard !inScope frigate
#guard !inScope domesticFerry
#guard !inScope foreignCalling
#guard art12Applies foreignCalling
#guard !art12Applies foreignAway
#guard !art12Applies bulker

-- Art. 3(1)(2): new ships, date of application 31 December 2018.
def appl : Date := applicationDate none
#guard isNewShip appl ⟨some ⟨2019, 1, 1⟩, ⟨2019, 9, 1⟩, some ⟨2021, 1, 1⟩⟩
#guard !isNewShip appl ⟨some ⟨2017, 5, 1⟩, ⟨2018, 1, 1⟩, some ⟨2019, 2, 1⟩⟩
-- Contract before, but delivery 30 months after the date of application (30 June 2021).
#guard isNewShip appl ⟨some ⟨2017, 5, 1⟩, ⟨2018, 1, 1⟩, some ⟨2021, 6, 30⟩⟩
#guard !isNewShip appl ⟨some ⟨2017, 5, 1⟩, ⟨2018, 1, 1⟩, some ⟨2021, 6, 29⟩⟩
-- No contract: keel laid six months after the date of application (30 June 2019) or later.
#guard isNewShip appl ⟨none, ⟨2019, 6, 30⟩, none⟩
#guard !isNewShip appl ⟨none, ⟨2019, 6, 29⟩, none⟩

-- Art. 3(1)(18) and (19).
#guard safeForHotWork true (safeForEntry true true true) true true
#guard !safeForHotWork true (safeForEntry true false true) true true

-- Art. 4 and Annex I.
#guard newInstallationProhibited .asbestos .memberState
#guard newInstallationProhibited .pfos .memberState
#guard !newInstallationProhibited .pfos .thirdCountry
#guard newInstallationProhibited .pcb .thirdCountry
#guard antiFoulingPermitted false ⟨false, false, false⟩
#guard !antiFoulingPermitted false ⟨true, false, true⟩
#guard !antiFoulingPermitted true ⟨false, false, false⟩
#guard antiFoulingPermitted true ⟨false, false, true⟩

-- Annex II: 11 items, item 1 expanded into the five Annex I entries.
#guard AnnexII.items.length == 15
#guard AnnexII.items.contains .hbcdd
#guard (minimumItems false).length == 5
#guard !(minimumItems false).contains .lead
#guard (minimumItems true).contains .lead

-- Art. 5: parts of the inventory.
#guard requiredParts false == [.partI]
#guard requiredParts true == [.partI, .partII, .partIII]
#guard (⟨true, true, true, true, false⟩ : InventoryQuality).ok true
#guard !(⟨true, true, true, true, false⟩ : InventoryQuality).ok false

-- Art. 5(1) and (2): when the inventory is required. The publication date of the European List is
-- a parameter; 19 December 2016 is an assumed value for the tests, not checked.
def listPub : Date := ⟨2016, 12, 19⟩
#guard inventoryRequired appl listPub true false ⟨2019, 1, 2⟩
#guard !inventoryRequired appl listPub true false ⟨2018, 12, 30⟩
#guard !inventoryRequired appl listPub false false ⟨2020, 12, 30⟩
#guard inventoryRequired appl listPub false false ⟨2020, 12, 31⟩
-- An existing ship going for recycling in 2017 already needs one.
#guard inventoryRequired appl listPub false true ⟨2017, 6, 1⟩
#guard !inventoryRequired appl listPub false true ⟨2016, 6, 1⟩

-- Art. 8.
#guard initialSurveyDeadline false ⟨2019, 1, 1⟩ == ⟨2020, 12, 31⟩
#guard renewalIntervalOk 60 && !renewalIntervalOk 61
#guard !finalSurveyPasses true true false
#guard combinedSurveyAllowed false true && !combinedSurveyAllowed true true

-- Art. 9(1), (2), (9).
#guard certificateAfter .initial false == .inventoryCertificate
#guard certificateAfter .initial true == .readyForRecycling
#guard certificateAfter .additional false == .endorsement
#guard certificateAfter .final false == .readyForRecycling

-- Art. 9(3): renewal of a certificate expiring on 1 June 2025.
def exp : Date := ⟨2025, 6, 1⟩
#guard renewalCase exp ⟨2025, 4, 15⟩ == .withinThreeMonths
#guard renewalMaxExpiry exp ⟨2025, 4, 15⟩ == ⟨2030, 6, 1⟩
#guard renewalCase exp ⟨2025, 3, 1⟩ == .withinThreeMonths
#guard renewalCase exp ⟨2025, 2, 28⟩ == .early
#guard renewalMaxExpiry exp ⟨2025, 2, 1⟩ == ⟨2030, 2, 1⟩
#guard renewalCase exp ⟨2025, 6, 1⟩ == .withinThreeMonths
#guard renewalCase exp ⟨2025, 6, 10⟩ == .afterExpiry
#guard renewalMaxExpiry exp ⟨2025, 6, 10⟩ == ⟨2030, 6, 1⟩
-- Counterexample: a renewal survey completed more than five years after expiry gives, under
-- the formula of Art. 9(3)(b), a maximum expiry already in the past.
#guard (renewalMaxExpiry exp ⟨2031, 1, 1⟩).toDays < (⟨2031, 1, 1⟩ : Date).toDays

-- Art. 9(4) to (8).
#guard endorsementMaxExpiry exp == ⟨2025, 11, 1⟩
#guard shortCertificateExtensionMax ⟨2023, 6, 1⟩ exp == some ⟨2030, 6, 1⟩
#guard shortCertificateExtensionMax ⟨2020, 6, 1⟩ exp == none
#guard voyageExtensionMax exp == ⟨2025, 9, 1⟩
#guard shortVoyageGraceMax exp == ⟨2025, 7, 1⟩
#guard afterExtensionMaxExpiry exp == ⟨2030, 6, 1⟩
#guard specialCircumstancesMaxExpiry ⟨2025, 2, 1⟩ == ⟨2030, 2, 1⟩

-- Art. 10.
def ic : InventoryCertificate := ⟨⟨2020, 6, 1⟩, exp⟩
#guard ic.wellFormed
#guard !(⟨⟨2020, 5, 31⟩, exp⟩ : InventoryCertificate).wellFormed
#guard ic.validOn ⟨2024, 1, 1⟩ true true
#guard !ic.validOn ⟨2024, 1, 1⟩ false true
#guard !ic.validOn ⟨2025, 6, 2⟩ true true
#guard readyForRecyclingMaxExpiry ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩
def rfr : ReadyForRecyclingCertificate := ⟨⟨2026, 1, 15⟩, ⟨2026, 4, 15⟩, true⟩
#guard rfr.wellFormed
#guard rfr.validOn ⟨2026, 3, 1⟩ true false
#guard !rfr.validOn ⟨2026, 5, 1⟩ true false
-- Art. 10(5): still valid on the extended point-to-point voyage.
#guard rfr.validOn ⟨2026, 5, 1⟩ true true
#guard !(⟨⟨2026, 1, 15⟩, ⟨2026, 4, 16⟩, false⟩ : ReadyForRecyclingCertificate).wellFormed

-- Art. 11.
#guard !detailedInspectionPermitted true false false
#guard detailedInspectionPermitted false false false
#guard detailedInspectionPermitted true false true
#guard detainable true false
#guard !detainable false true
#guard accessPermitted true false false false true
#guard !accessPermitted true false false false false

-- Art. 12.
#guard thirdCountryInventoryRequired foreignCalling ⟨2021, 3, 1⟩
#guard !thirdCountryInventoryRequired foreignCalling ⟨2020, 12, 30⟩
#guard !thirdCountryInventoryRequired foreignAway ⟨2021, 3, 1⟩
#guard reflaggingInventoryDeadline [] ⟨2025, 1, 15⟩ none == ⟨2025, 7, 15⟩
#guard reflaggingInventoryDeadline [] ⟨2025, 1, 15⟩ (some ⟨2025, 5, 1⟩) == ⟨2025, 5, 1⟩
#guard reflaggingInventoryDeadline [] ⟨2025, 1, 15⟩ (some ⟨2025, 9, 1⟩) == ⟨2025, 7, 15⟩

-- Arts. 12(7) and 17.
#guard !translationNeeded .spanish
#guard translationNeeded (.other "Portuguese")
#guard !planTranslationNeeded (.other "Turkish") true
#guard planTranslationNeeded (.other "Turkish") false

-- Art. 13.
def fullFacility : FacilityRequirements :=
  ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩
def beachingFacility : FacilityRequirements := { fullFacility with builtStructures := false }
#guard fullFacility.met
#guard !beachingFacility.met
-- Art. 13(2)(c): completion on Monday 2 March 2026, statement due Monday 16 March 2026.
#guard completionStatementDue [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 16⟩
-- Completion on Saturday 7 March 2026: day 14 is Saturday 21 March, so Monday 23 March.
#guard completionStatementDue [] ⟨2026, 3, 7⟩ == ⟨2026, 3, 23⟩

-- Arts. 14 and 16.
#guard fiveYearsFrom ⟨2022, 1, 1⟩ == ⟨2027, 1, 1⟩
#guard memberStateListsBy == ⟨2015, 3, 31⟩ && europeanListBy == ⟨2016, 12, 31⟩
def euYard : ListEntry :=
  ⟨.memberState, ⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩, .tacit 30, 50000, true, true, none⟩
def annexVIIYard : ListEntry :=
  ⟨.thirdCountry, ⟨2023, 6, 1⟩, ⟨2028, 5, 31⟩, .explicit, 400000, true, true, some ⟨2028, 1, 15⟩⟩
def otherYard : ListEntry :=
  ⟨.thirdCountry, ⟨2023, 6, 1⟩, ⟨2028, 5, 31⟩, .tacit 15, 300000, false, true, none⟩
#guard euYard.wellFormed && annexVIIYard.wellFormed
#guard !({ euYard with expiry := ⟨2027, 1, 2⟩ } : ListEntry).wellFormed
#guard euYard.listedOn ⟨2026, 6, 1⟩
#guard !euYard.listedOn ⟨2027, 1, 1⟩
#guard annexVIIYard.evidenceInTime
#guard !annexVIIYard.removalGround ⟨2028, 4, 1⟩
#guard !otherYard.removalGround ⟨2028, 2, 1⟩
#guard otherYard.removalGround ⟨2028, 3, 1⟩
#guard ({ euYard with compliant := false } : ListEntry).removalGround ⟨2023, 1, 1⟩
#guard listCapacity [euYard, annexVIIYard, otherYard] == 750000

-- Art. 15 and 16(4)(a).
def fullApplication : ThirdCountryApplication :=
  ⟨true, true, true, true, true, true, true, true, true, true⟩
#guard mayBeIncluded .thirdCountry false fullApplication fullFacility
#guard !mayBeIncluded .thirdCountry false { fullApplication with independentCertification := false } fullFacility
#guard mayBeIncluded .memberState true fullApplication beachingFacility

-- Art. 7(3): plan approval, plan received on 1 March 2026.
#guard planApprovedOn (.tacit 14) ⟨2026, 3, 1⟩ .silence == some ⟨2026, 3, 15⟩
#guard planApprovedOn (.tacit 14) ⟨2026, 3, 1⟩ (.objection ⟨2026, 3, 10⟩) == none
#guard planApprovedOn (.tacit 14) ⟨2026, 3, 1⟩ (.objection ⟨2026, 3, 20⟩) == some ⟨2026, 3, 15⟩
#guard planApprovedOn .explicit ⟨2026, 3, 1⟩ .silence == none
#guard planApprovedOn .explicit ⟨2026, 3, 1⟩ (.approval ⟨2026, 4, 2⟩) == some ⟨2026, 4, 2⟩

-- Art. 6(2)(a): an exported hazardous-waste ship needs a listed yard in a Basel Annex VII country.
def hazExport : Destination := ⟨true, true, true, true, false⟩
def euDomestic : Destination := ⟨true, true, true, false, false⟩
#guard facilityPermitted annexVIIYard hazExport ⟨2026, 6, 1⟩
-- Counterexample: listed, but outside Annex VII.
#guard !facilityPermitted otherYard hazExport ⟨2026, 6, 1⟩
#guard facilityPermitted otherYard euDomestic ⟨2026, 6, 1⟩
#guard !facilityPermitted annexVIIYard hazExport ⟨2023, 5, 1⟩
-- Before 20 May 2024 the original wording of Art. 6(2)(a) asked only for a listed facility.
#guard facilityPermitted otherYard hazExport ⟨2024, 5, 19⟩
#guard !facilityPermitted otherYard hazExport ⟨2024, 5, 20⟩

-- Art. 6(1) to (5): the ship owner, with an administration requiring 30 days' notice.
def prep : OwnerPreparation := ⟨true, some ⟨2026, 4, 1⟩, true, true, true, true, true, true, true⟩
#guard ownerReady prep 30 annexVIIYard hazExport ⟨2026, 5, 15⟩
#guard !ownerReady prep 30 annexVIIYard hazExport ⟨2026, 4, 20⟩
#guard !ownerReady { prep with tanksReadyForHotWork := false } 30 annexVIIYard hazExport ⟨2026, 5, 15⟩
#guard ownerReady { prep with tanker := false, tanksReadyForHotWork := false } 30 annexVIIYard hazExport ⟨2026, 5, 15⟩
#guard !ownerReady prep 30 otherYard hazExport ⟨2026, 5, 15⟩
#guard operatorMayDecline true false
#guard !operatorMayDecline true true
#guard responsible false == .owner && responsible true == .operator

-- Art. 21(2): first report, period starting 31 December 2018, due 30 September 2022.
#guard reportPeriodEnd appl 0 == ⟨2021, 12, 31⟩
#guard reportDue [] appl 0 == ⟨2022, 9, 30⟩
#guard reportPeriodEnd appl 1 == ⟨2024, 12, 31⟩

-- Art. 23.
#guard mayRequestAction false false true
#guard !commissionConsiders true false

-- Arts. 26 and 27, Regulation 2024/1157 Art. 2(2)(i).
#guard wasteShipmentRule appl listPub tug false hazExport ⟨2025, 1, 1⟩ == .generalRules
#guard wasteShipmentRule appl listPub bulker false hazExport ⟨2020, 1, 1⟩ == .excludedShipRecycling
#guard wasteShipmentRule appl listPub bulker false hazExport ⟨2018, 1, 1⟩ == .generalRules
#guard wasteShipmentRule appl listPub bulker true hazExport ⟨2018, 1, 1⟩ == .excludedShipRecycling
#guard wasteShipmentRule appl listPub bulker true hazExport ⟨2016, 6, 1⟩ == .generalRules
#guard wasteShipmentRule appl listPub bulker false hazExport ⟨2024, 5, 20⟩ == .limitedProvisions
#guard wasteShipmentRule appl listPub bulker false euDomestic ⟨2025, 1, 1⟩ == .excludedShipRecycling
#guard wasteShipmentRule appl listPub bulker false { euDomestic with forDisposal := true } ⟨2025, 1, 1⟩ == .generalRules

end EuLaw.Environment.ShipRecycling
