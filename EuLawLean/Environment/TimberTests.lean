import EuLawLean.Environment.Timber

/-! Tests for Regulation (EU) No 995/2010 (EU Timber Regulation), consolidated
02010R0995-20200101, with Art. 37 of Regulation (EU) 2023/1115 as replaced by 2025/2650. -/

namespace EuLaw.Environment.Timber

open EuLaw.Time

-- Art. 21: dates.
#guard entryIntoForce == ⟨2010, 12, 2⟩
#guard appliesFrom "4" == ⟨2013, 3, 3⟩
#guard appliesFrom "7(1)" == ⟨2010, 12, 2⟩
#guard appliesFrom "8(8)" == entryIntoForce
#guard appliesFrom "8(1)" == applicationDate

-- Art. 38(1) of Regulation (EU) 2023/1115 and its Art. 38(3).
#guard eudrEntryIntoForce == ⟨2023, 6, 29⟩
#guard eudrAppliesFrom true true == ⟨2026, 12, 30⟩
#guard eudrAppliesFrom false true == ⟨2027, 6, 30⟩
#guard eudrAppliesFrom false false == ⟨2026, 12, 30⟩

-- Annex: CN codes (eight digits).
#guard annexEntryOf 44011100 == some .h4401
#guard annexEntryOf 44032110 == some .h4403
#guard annexEntryOf 44079190 == some .h4407
#guard annexEntryOf 44123190 == some .h4412
#guard annexEntryOf 44130000 == some .h4413
#guard annexEntryOf 44140010 == some .h4414
#guard annexEntryOf 44160000 == some .h4416
#guard annexEntryOf 44187500 == some .h4418
#guard annexEntryOf 47032100 == some .pulpAndPaper
#guard annexEntryOf 48025600 == some .pulpAndPaper
#guard annexEntryOf 94033011 == some .furniture
#guard annexEntryOf 94035000 == some .furniture
#guard annexEntryOf 94036010 == some .furniture
#guard annexEntryOf 94039030 == some .furniture
#guard annexEntryOf 94060020 == some .prefabricated
-- Not listed: charcoal (4402), hoop wood (4404), tools of wood (4417), other articles (4421),
-- printed books (Chapter 49), seats (9401), furniture of other materials and other 9403 parts.
#guard annexEntryOf 44029000 == none
#guard annexEntryOf 44041000 == none
#guard annexEntryOf 44170000 == none
#guard annexEntryOf 44219999 == none
#guard annexEntryOf 49019900 == none
#guard annexEntryOf 94016100 == none
#guard annexEntryOf 94037000 == none
#guard annexEntryOf 94039010 == none
#guard annexEntryOf 94060080 == none

-- Art. 2(a) carve-outs.
def pallet : Product := { cn := 44152020 }
def palletCarrying : Product := { cn := 44152020, packingOnly := true }
def kraftPaper : Product := { cn := 48042900 }
def bambooPaper : Product := { cn := 48025600, bambooBased := true }
def wastePaper : Product := { cn := 47071000 }
def reclaimedBeams : Product := { cn := 44071190, fromEndOfLifeWaste := true }
#guard pallet.inScope
#guard !palletCarrying.inScope
#guard kraftPaper.inScope
#guard !bambooPaper.inScope
#guard !wastePaper.inScope
#guard !reclaimedBeams.inScope
#guard !({ cn := 44029000 } : Product).inScope

-- Art. 2(b) to (d).
def firstImport : Supply := { firstOnInternalMarket := true, commercial := true }
def resale : Supply := { firstOnInternalMarket := false, commercial := true }
def privateGift : Supply := { firstOnInternalMarket := true, commercial := false }
def furnitureFromImportedBoards : Supply :=
  { firstOnInternalMarket := true, commercial := true, derivedFromPlaced := true }
#guard firstImport.isPlacing
#guard !resale.isPlacing
#guard !privateGift.isPlacing
#guard !furnitureFromImportedBoards.isPlacing
#guard roleOf firstImport true == .operator
#guard roleOf resale true == .trader
#guard roleOf resale false == .neither
-- C-370/23: a municipality keeping ownership after felling and transferring it to the harvester.
#guard c370Operator false true
#guard !c370Operator true true

-- Arts. 2(g), 2(h) and 3.
def illegalLogs : Harvest := { breaches := [.harvestRights] }
def taxEvaded : Harvest := { breaches := [.payments, .unrelated] }
def flegtLicensed : Harvest :=
  { breaches := [.harvesting],
    flegt := { listedProduct := true, partnerCountry := true, complies := true } }
def citesB : Harvest :=
  { breaches := [.tradeAndCustoms], citesAnnex := some .B, citesComplies := true }
def citesD : Harvest :=
  { breaches := [.tradeAndCustoms], citesAnnex := some .D, citesComplies := true }
def flegtNoPartner : Harvest :=
  { breaches := [.harvesting],
    flegt := { listedProduct := true, partnerCountry := false, complies := true } }
#guard illegalLogs.illegal
#guard taxEvaded.illegal
#guard !flegtLicensed.illegal
#guard !citesB.illegal
#guard citesD.illegal
#guard flegtNoPartner.illegal
#guard !({ breaches := [.unrelated] } : Harvest).illegal
#guard !({} : Harvest).illegal

-- Arts. 4 and 6: due diligence.
def fullInfo : Information :=
  { description := true, countryOfHarvest := true, quantity := true, supplier := true,
    traderSupplied := true, complianceDocuments := true }
def noCountry : Information := { fullInfo with countryOfHarvest := false }
def ownDDS : DueDiligence :=
  { source := .own, appliedByOperator := true, info := fullInfo, criteria := allCriteria,
    risk := .negligible, maintainedByOperator := true }
def riskyMitigated : DueDiligence :=
  { ownDDS with risk := .nonNegligible, mitigationAdequate := true }
def riskyUnmitigated : DueDiligence := { ownDDS with risk := .nonNegligible }
def moDDS : DueDiligence :=
  { ownDDS with source := .monitoringOrganisation, maintainedByOperator := false }
def parentDDS : DueDiligence := { ownDDS with source := .thirdParty, maintainedByOperator := false }
def parentMO : DueDiligence :=
  { ownDDS with source := .monitoringOrganisationViaThirdParty, maintainedByOperator := false }
def missingSanctions : DueDiligence :=
  { ownDDS with
    criteria := [.assurance, .speciesPrevalence, .countryPrevalence, .supplyChainComplexity] }
def noInfo : DueDiligence := { ownDDS with info := noCountry }
def notMaintained : DueDiligence := { ownDDS with maintainedByOperator := false }
#guard ownDDS.compliant
#guard riskyMitigated.compliant
#guard !riskyUnmitigated.compliant
#guard moDDS.compliant
-- C-117/24 (JYSK): the parent's DDS, or an MO system used by the parent, is not enough.
#guard !parentDDS.compliant
#guard !parentMO.compliant
#guard !missingSanctions.compliant
#guard !noInfo.compliant
#guard notMaintained.art4_2
#guard !notMaintained.art4_3

-- Art. 4: infringements of a placing.
def oakBoards : Product := { cn := 44079190 }
def mk (h : Harvest) (d : DueDiligence) (placed : Date) : Placing :=
  ⟨oakBoards, firstImport, h, d, ⟨2022, 5, 1⟩, placed⟩
#guard (mk {} ownDDS ⟨2025, 3, 1⟩).infringements == []
#guard (mk illegalLogs ownDDS ⟨2025, 3, 1⟩).infringements == [.art4_1]
-- C-117/24, paragraph 39: legal timber does not cure missing due diligence.
#guard (mk {} parentDDS ⟨2025, 3, 1⟩).infringements == [.art4_2, .art4_3]
#guard (mk illegalLogs parentDDS ⟨2025, 3, 1⟩).infringements == [.art4_1, .art4_2, .art4_3]
#guard (mk flegtLicensed ownDDS ⟨2025, 3, 1⟩).infringements == []
-- Before 3 March 2013 nothing applies.
#guard (mk illegalLogs parentDDS ⟨2013, 3, 2⟩).infringements == []
#guard (mk illegalLogs ownDDS ⟨2013, 3, 3⟩).infringements == [.art4_1]
#guard witness.infringements == []

-- Art. 37 of Regulation (EU) 2023/1115: transition.
def oldTimber : Date := ⟨2023, 6, 28⟩
def newTimber : Date := ⟨2023, 6, 29⟩
-- Today (11 December 2026) the Regulation still applies to all timber.
#guard eutrApplies newTimber ⟨2026, 12, 11⟩
#guard eutrApplies newTimber ⟨2026, 12, 29⟩
#guard !eutrApplies newTimber ⟨2026, 12, 30⟩
#guard eudrArt3Applies true newTimber ⟨2026, 12, 30⟩
#guard eutrApplies oldTimber ⟨2026, 12, 30⟩
#guard !eudrArt3Applies true oldTimber ⟨2026, 12, 30⟩
#guard eutrApplies oldTimber ⟨2029, 12, 30⟩
#guard eutrApplies oldTimber ⟨2029, 12, 31⟩
#guard eudrArt3Applies true oldTimber ⟨2029, 12, 31⟩
#guard !eutrApplies oldTimber ⟨2030, 1, 1⟩
#guard eudrArt3Applies true oldTimber ⟨2030, 1, 1⟩
#guard !eudrArt3Applies false oldTimber ⟨2030, 1, 1⟩
#guard (mk illegalLogs ownDDS ⟨2027, 1, 5⟩).infringements == [.art4_1]
def newIllegal : Placing := { mk illegalLogs ownDDS ⟨2027, 1, 5⟩ with produced := newTimber }
#guard newIllegal.infringements == []

-- Art. 5: traders.
def retailSale : TraderRecord := ⟨true, false, false⟩
def wholesaleUnrecorded : TraderRecord := ⟨true, true, false⟩
def unknownSupplier : TraderRecord := ⟨false, false, false⟩
#guard retailSale.traceable
#guard !wholesaleUnrecorded.traceable
#guard !unknownSupplier.traceable
#guard retentionEnd ⟨2021, 3, 15⟩ == ⟨2026, 3, 15⟩
#guard retentionEnd ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩
#guard mustKeep ⟨2021, 3, 15⟩ ⟨2026, 3, 14⟩
#guard !mustKeep ⟨2021, 3, 15⟩ ⟨2026, 3, 15⟩

-- Art. 8: monitoring organisations.
def goodMO : MOApplicant := ⟨true, true, true⟩
def nonEUMO : MOApplicant := ⟨false, true, true⟩
#guard recognise goodMO true
#guard !recognise goodMO false
#guard !recognise nonEUMO true
#guard !withdraw goodMO ⟨true, true, true⟩
#guard withdraw goodMO ⟨true, false, true⟩
#guard notifyAuthorities false true
#guard !notifyAuthorities false false
#guard moCheckGrounds false true

-- Art. 10(5).
#guard availableMeasures true false == [.remedialNotice]
#guard availableMeasures true true == [.remedialNotice, .seizure, .marketingBan]
#guard availableMeasures false true == []

-- Art. 19(2)(a), as read.
#guard deprivesBenefit 5000000 4000000
#guard !deprivesBenefit 3000000 4000000
#guard escalating [1000000, 2000000, 2000000, 5000000]
#guard !escalating [2000000, 1000000]

-- Arts. 15, 17, 18 and 20.
#guard delegationEnd 0 == ⟨2017, 12, 2⟩
#guard delegationEnd 1 == ⟨2024, 12, 2⟩
#guard delegationReportDeadline == ⟨2015, 12, 3⟩
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard councilPeriodMonths == 3
#guard annualInfoDeadline 2025 == ⟨2026, 4, 30⟩
#guard reviewDeadline 0 == ⟨2021, 12, 3⟩
#guard reviewDeadline 1 == ⟨2026, 12, 3⟩

end EuLaw.Environment.Timber
