import EuLawLean.Health.TissuesCells

/-!
# Tests: Tissues and Cells Directive 2004/23/EC

Illustrative tissue establishments, shipments and donors; amounts in cents.
-/

namespace EuLaw.Health.TissuesCells.Tests

open EuLaw.Time EuLaw.Health.TissuesCells

-- Arts. 31 and 32: phases
#guard phase ⟨2004, 4, 6⟩ == .notInForce
#guard phase ⟨2004, 4, 7⟩ == .transposition
#guard phase ⟨2006, 4, 6⟩ == .transposition
#guard phase ⟨2006, 4, 7⟩ == .art31Deferral
#guard phase ⟨2007, 4, 7⟩ == .art31Deferral
#guard phase ⟨2007, 4, 8⟩ == .directive
#guard phase ⟨2026, 12, 11⟩ == .directive
#guard phase ⟨2027, 8, 6⟩ == .directive
#guard phase ⟨2027, 8, 7⟩ == .soho

-- Art. 31(2): a cord blood bank licensed under national law before April 2004, deferral used
#guard !requirementsApply true true ⟨2006, 10, 1⟩
#guard requirementsApply true false ⟨2006, 10, 1⟩
#guard requirementsApply true true ⟨2007, 4, 8⟩
#guard !requirementsApply false false ⟨2006, 4, 6⟩
#guard !requirementsApply false false ⟨2027, 8, 7⟩

-- Reg 2024/1938 Art. 81: a bone bank accredited in 2015 that processes and stores
def boneBank : Establishment := ⟨⟨2015, 3, 2⟩, true, false, false, false, none⟩
-- Reg 2024/1938 Art. 81(2): an importing eye bank
def importer : Establishment := ⟨⟨2019, 6, 1⟩, false, false, true, false, none⟩
-- Reg 2024/1938 Art. 81(5): a procurement-only unit, informed on 1 October 2028
def procurementUnit : Establishment := ⟨⟨2012, 1, 10⟩, false, false, false, false, some ⟨2028, 10, 1⟩⟩
-- Reg 2024/1938 Art. 81(1): accredited on the application date
def lateLicence : Establishment := ⟨⟨2027, 8, 7⟩, true, true, false, false, none⟩

#guard art81Status boneBank ⟨2027, 8, 7⟩ == .establishment
#guard art81Status importer ⟨2027, 8, 7⟩ == .importingEstablishment
#guard art81Status procurementUnit ⟨2027, 8, 7⟩ == .establishment
#guard art81Status procurementUnit ⟨2028, 9, 30⟩ == .establishment
#guard art81Status procurementUnit ⟨2028, 10, 1⟩ == .entityOnly
#guard art81Status lateLicence ⟨2027, 9, 1⟩ == .notCovered
#guard deemedSohoEstablishment ⟨2027, 8, 6⟩
#guard !deemedSohoEstablishment ⟨2027, 8, 7⟩

-- Reg 2024/1938 Art. 82(1): preparation processes authorised under Art. 6(2)
#guard deemedSohoPreparation ⟨2020, 5, 5⟩
#guard !deemedSohoPreparation ⟨2027, 8, 7⟩

-- Reg 2024/1938 Art. 83: a human milk bank (not addressed explicitly in the Directives)
#guard art83MayContinue ⟨2019, 1, 1⟩ ⟨2028, 8, 8⟩
#guard !art83MayContinue ⟨2019, 1, 1⟩ ⟨2028, 8, 9⟩
#guard !art83MayContinue ⟨2027, 9, 1⟩ ⟨2027, 10, 1⟩
#guard art83ApplicationsInTime ⟨2027, 11, 8⟩
#guard !art83ApplicationsInTime ⟨2027, 11, 9⟩

-- Reg 2024/1938 Art. 84: stored corneas and autologous cord blood
def corneas : StoredSoho := ⟨⟨2027, 7, 1⟩, some ⟨2027, 9, 15⟩, true, false, false⟩
def lateCorneas : StoredSoho := ⟨⟨2027, 7, 1⟩, some ⟨2029, 8, 8⟩, true, false, false⟩
def autologousCordBlood : StoredSoho := ⟨⟨2015, 2, 1⟩, none, true, false, true⟩
def shippedEarly : StoredSoho := ⟨⟨2027, 6, 1⟩, some ⟨2027, 8, 1⟩, false, true, false⟩
def newStock : StoredSoho := ⟨⟨2027, 8, 7⟩, some ⟨2027, 9, 1⟩, true, false, true⟩

#guard storedRegime corneas == .outsideRegulation
#guard storedRegime lateCorneas == .fullRegulation
#guard storedRegime autologousCordBlood == .onlyArt61
#guard storedRegime shippedEarly == .outsideRegulation
#guard storedRegime newStock == .fullRegulation
#guard storedRegime { corneas with compliantWhenCollected := false } == .fullRegulation

-- Art. 2: scope
def skinGraft : Use := ⟨.tissuesOrCells, true, false, false, false⟩
def sperm : Use := ⟨.reproductiveCells, true, false, false, false⟩
def sameSurgeryFat : Use := ⟨.tissuesOrCells, true, true, false, false⟩
def kidney : Use := ⟨.organ, true, false, false, false⟩
def atmpCells : Use := ⟨.tissuesOrCells, true, false, true, true⟩
def researchCells : Use := ⟨.tissuesOrCells, false, false, false, false⟩

#guard inScope skinGraft .storage
#guard inScope sperm .distribution
#guard !inScope sameSurgeryFat .procurement
#guard !inScope kidney .procurement
#guard inScope atmpCells .donation
#guard inScope atmpCells .testing
#guard !inScope atmpCells .processing
#guard !inScope researchCells .procurement

-- Art. 5: procurement
#guard procurementOk true true true
#guard !procurementOk true true false

-- Art. 6: accreditation of a tissue bank for processing and storage
def licence : Accreditation := ⟨[.processing, .storage], ["decellularised dermis"], false⟩

#guard mayUndertake (some licence) .storage
#guard !mayUndertake (some licence) .distribution
#guard !mayUndertake none .storage
#guard !mayUndertake (some licence.suspend) .processing
#guard mayApplyProcess licence "decellularised dermis"
#guard !mayApplyProcess licence "amniotic membrane"
#guard grant true [.testing] [] == some ⟨[.testing], [], false⟩
#guard grant false [.testing] [] == none
#guard changeAllowed false false
#guard changeAllowed true true
#guard !changeAllowed true false
#guard directDistributionOk true true true
#guard !directDistributionOk true false true

-- Art. 7(3): inspections at most two years apart
#guard intervalOk ⟨2024, 3, 15⟩ ⟨2026, 3, 15⟩
#guard !intervalOk ⟨2024, 3, 15⟩ ⟨2026, 3, 16⟩
#guard intervalOk ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩
#guard scheduleOk [⟨2020, 1, 10⟩, ⟨2021, 11, 3⟩, ⟨2023, 11, 3⟩]
#guard !scheduleOk [⟨2020, 1, 10⟩, ⟨2021, 11, 3⟩, ⟨2023, 11, 4⟩]
#guard overdue ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩
#guard !overdue ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩
-- Art. 7(6)
#guard art7_6Triggered true false
#guard art7_6Triggered false true
#guard !art7_6Triggered false false

-- Art. 8(4): 30 years after clinical use
#guard !mayDestroyTraceability ⟨2010, 6, 15⟩ ⟨2040, 6, 15⟩
#guard mayDestroyTraceability ⟨2010, 6, 15⟩ ⟨2040, 6, 16⟩
#guard traceabilityKeepUntil ⟨2012, 2, 29⟩ == (⟨2042, 2, 28⟩ : Date).toDays
#guard sohoKeepUntil ⟨2027, 9, 1⟩ == (⟨2057, 9, 1⟩ : Date).toDays
-- Arts. 8 and 25(1)
#guard (Identification.mk true true true).ok
#guard !(Identification.mk false true true).ok

-- Art. 9: import of corneas from a third country by an accredited importing establishment
def corneaImport : Shipment := ⟨.importFromThirdCountry, true, true, true, false, false, false, false⟩
-- Art. 9(1): import without equivalent standards
def substandardImport : Shipment := { corneaImport with equivalentStandards := false }
-- Art. 9(2): export of bone by an accredited establishment
def boneExport : Shipment := ⟨.exportToThirdCountry, true, false, false, true, false, false, false⟩
-- Art. 9(3)(b): emergency import authorised directly, no accredited establishment
def emergencyImport : Shipment := ⟨.importFromThirdCountry, false, false, true, false, true, false, true⟩

#guard shipmentLawful corneaImport
#guard !shipmentLawful substandardImport
#guard !shipmentLawful { corneaImport with traceable := false }
#guard shipmentLawful boneExport
#guard !shipmentLawful { boneExport with byAccreditedEstablishment := false }
#guard shipmentLawful emergencyImport
#guard !shipmentLawful { emergencyImport with emergency := false }

-- Arts. 3(m), 3(n) and 11
#guard notifiable (.event .communicableDisease) true
#guard notifiable (.reaction .hospitalisation) true
#guard !notifiable (.reaction .minor) true
#guard !notifiable (.event .death) false

-- Art. 12(1): compensation of a bone marrow donor
def travelOnly : Compensation := ⟨4500, 4500, 0⟩
def withAllowance : Compensation := ⟨10000, 4500, 5500⟩
def payment : Compensation := ⟨50000, 4500, 5500⟩

#guard compensationWithinArt12 travelOnly
#guard compensationWithinArt12 withAllowance
#guard !compensationWithinArt12 payment
#guard compensationAllowed .art12Minimum travelOnly
#guard !compensationAllowed .strictlyUnpaid travelOnly
#guard compensationAllowed .strictlyUnpaid ⟨0, 4500, 0⟩
-- Art. 12(2)
#guard advertisingPermitted false
#guard !advertisingPermitted true

-- Art. 13 and the Annex: a living donor fully informed before procurement
def fullInfo : LivingDonorInfo := ⟨true, true, true, true, true, true, true, true, true, true⟩
def noTestsInfo : LivingDonorInfo := { fullInfo with testsPerformed := false, testsExplained := false }

#guard mayProcure true (.living fullInfo)
#guard mayProcure true (.living noTestsInfo)
#guard !mayProcure true (.living { fullInfo with testsExplained := false })
#guard !mayProcure true (.living { fullInfo with beforeProcurement := false })
#guard !mayProcure false (.living fullInfo)
#guard mayProcure true (.deceased true)
#guard !mayProcure true (.deceased false)

-- Art. 14
def registryShare : DataHandling := ⟨true, true, true, true, true⟩
#guard registryShare.ok
#guard !({ registryShare with anonymised := false }).ok
#guard ({ registryShare with thirdPartyAccess := false, anonymised := false }).ok
#guard identityDisclosureAllowed true
#guard !identityDisclosureAllowed false

-- Art. 17(1): responsible person
#guard qualifies ⟨.biological, true, 24⟩
#guard !qualifies ⟨.biological, true, 23⟩
#guard !qualifies ⟨.other, true, 60⟩
#guard !qualifies ⟨.medical, false, 60⟩

-- Arts. 19 and 21(4): reception
def received : Batch := ⟨true, true, true, true, true, true⟩
#guard received.status == .distributable
#guard ({ received with packagingCompliant := false }).status == .discarded
#guard ({ received with tested := false }).status == .quarantine
#guard ({ received with donorInfoMet := false }).status == .quarantine
#guard ({ received with coded := false }).status == .held
#guard ({ received with allRequirementsMet := false }).status == .held

-- Art. 24(1)
#guard writtenAgreementRequired .processingStage
#guard writtenAgreementRequired .servicesToUnaccredited
#guard !writtenAgreementRequired .noInfluence

-- Arts. 12(1) and 26: reports
#guard art12ReportDue 1 == ⟨2009, 4, 7⟩
#guard art26_1ReportDue 1 == ⟨2012, 4, 7⟩
#guard art26_3ReportDue 0 == ⟨2008, 4, 7⟩
#guard reportInTime (art26_1ReportDue 0) ⟨2009, 4, 6⟩
#guard !reportInTime (art26_1ReportDue 0) ⟨2009, 4, 7⟩
#guard reportOwed (art26_1ReportDue 6)
#guard !reportOwed (art26_1ReportDue 7)
#guard !reportOwed (art12ReportDue 8)

end EuLaw.Health.TissuesCells.Tests
