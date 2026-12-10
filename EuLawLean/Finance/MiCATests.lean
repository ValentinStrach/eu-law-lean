import EuLawLean.Finance.MiCA

/-!
# Tests for MiCA (Regulation (EU) 2023/1114) and ESAP (Regulation (EU) 2023/2859)

Realistic cases: classification of tokens, a token sale, a stablecoin issuer's own funds and
significance, an exchange's capital and authorisation timeline, market abuse fines, the end of
the transitional period, and the ESAP phases and validations.
-/

namespace EuLaw.Finance.MiCA.Tests

open EuLaw.Time EuLaw.Finance.MiCA

/-! ## Dates -/

#guard stage ⟨2026, 12, 10⟩ == .full
#guard stage ⟨2023, 6, 28⟩ == .notInForce
#guard stage ⟨2024, 1, 1⟩ == .inForceNotApplicable
#guard stage ⟨2024, 6, 30⟩ == .tokenTitlesOnly
#guard stage ⟨2024, 12, 30⟩ == .full

/-! ## Categories -/

-- A euro stablecoin (like EURC): EMT.
#guard classify ⟨false, false, .oneOfficialCurrency⟩ == .emt
-- A token backed by gold or a currency basket: ART.
#guard classify ⟨false, false, .otherReference⟩ == .art
-- Bitcoin-like native token: other crypto-asset.
#guard classify ⟨false, false, .none⟩ == .other
-- A tokenised bond is a financial instrument: MiFID, not MiCA.
#guard classify ⟨false, true, .none⟩ == .outOfScope
-- A unique NFT artwork.
#guard classify ⟨true, false, .none⟩ == .outOfScope

/-! ## Title II offers -/

/-- A token sale raising EUR 3 million from 2 000 buyers per Member State. -/
def ico : Offer :=
  { offerorIsLegalPerson := true, maxOffereesPerMemberState := 2000, consideration12m := 3000000,
    qualifiedInvestorsOnly := false, free := false, personalDataOrFees := false,
    validationReward := false, utilityExisting := false, limitedNetwork := false,
    announcesAdmission := false, voluntaryWhitePaper := false }

#guard ico.whitePaperRequired
#guard ico.offerorEligible
-- A natural person may not make that offer.
#guard !({ ico with offerorIsLegalPerson := false }).offerorEligible
-- At EUR 900 000 the white paper is not required ...
#guard !({ ico with consideration12m := 900000 }).whitePaperRequired
-- ... unless the offeror announces a listing (Art. 4(4)).
#guard ({ ico with consideration12m := 900000, announcesAdmission := true }).whitePaperRequired
-- 149 buyers per Member State: exempt; 150: not.
#guard !({ ico with maxOffereesPerMemberState := 149 }).whitePaperRequired
#guard ({ ico with maxOffereesPerMemberState := 150 }).whitePaperRequired
-- Qualified investors only.
#guard !({ ico with qualifiedInvestorsOnly := true }).whitePaperRequired
-- An airdrop: free, outside Title II; against an email address it is not free.
#guard !({ ico with free := true }).titleIIApplies
#guard ({ ico with free := true, personalDataOrFees := true }).titleIIApplies
-- A voluntary white paper brings the offer under Title II (Art. 4(8)).
#guard ({ ico with free := true, voluntaryWhitePaper := true }).titleIIApplies
-- A store loyalty token in a limited network raising EUR 1.5 million must be notified.
#guard ({ ico with limitedNetwork := true, consideration12m := 1500000 }).limitedNetworkNotification
#guard !({ ico with limitedNetwork := true, consideration12m := 1000000 }).limitedNetworkNotification

-- Art. 8(5): notified Monday 2 March 2026; the 20th working day is Monday 30 March 2026, so
-- publication on Tuesday 31 March is timely, on Monday 30 March it is not.
#guard notificationTimely [] ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩
#guard !notificationTimely [] ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩
-- Art. 10(1): subscription ends Friday 30 October 2026; results by Friday 27 November 2026.
#guard resultsDeadline [] ⟨2026, 10, 30⟩ == ⟨2026, 11, 27⟩

-- Art. 13: purchase on Tuesday 1 December 2026; 14 days end Tuesday 15 December 2026.
#guard withdrawalRight true false
#guard !withdrawalRight true true
#guard !withdrawalRight false false
#guard withdrawalEnd [] ⟨2026, 12, 1⟩ == ⟨2026, 12, 15⟩
#guard withdrawalOpen [] ⟨2026, 12, 1⟩ none ⟨2026, 12, 15⟩
#guard !withdrawalOpen [] ⟨2026, 12, 1⟩ none ⟨2026, 12, 16⟩
-- The subscription period closed on 5 December: no withdrawal on 10 December (Art. 13(5)).
#guard !withdrawalOpen [] ⟨2026, 12, 1⟩ (some ⟨2026, 12, 5⟩) ⟨2026, 12, 10⟩
-- Reimbursement: informed Thursday 10 December 2026, 14 days end Thursday 24 December 2026.
#guard reimbursementDeadline [] ⟨2026, 12, 10⟩ == ⟨2026, 12, 24⟩

/-! ## Asset-referenced tokens -/

#guard !artAuthorisationRequired 4000000 false false
#guard artAuthorisationRequired 4000000 true false
#guard artAuthorisationRequired 6000000 false false
#guard !artAuthorisationRequired 600000000 false true
#guard quarterlyReporting 100000001
#guard !quarterlyReporting 100000000

-- Art. 23: the issuer says 900 000 transactions, the ECB estimates 1.2 million and
-- EUR 250 million per day: the cap is reached.
#guard exchangeCapReached (assessedUse (900000, 150000000) (950000, 180000000) (1200000, 250000000))
#guard !exchangeCapReached (assessedUse (900000, 150000000) (950000, 180000000) (990000, 250000000))
-- Plan due 40 working days after Monday 7 December 2026: Monday 1 February 2027 (no holidays).
#guard capPlanDeadline [] ⟨2026, 12, 7⟩ == ⟨2027, 2, 1⟩

-- Own funds: a small issuer with a EUR 10 million reserve: the EUR 350 000 floor.
#guard artOwnFunds 10000000 400000 false == 350000
-- A EUR 1 billion reserve: 2 % = EUR 20 million; significant: 3 % = EUR 30 million.
#guard artOwnFunds 1000000000 2000000 false == 20000000
#guard artOwnFunds 1000000000 2000000 true == 30000000
-- Large overheads (EUR 200 million a year): a quarter, EUR 50 million.
#guard artOwnFunds 1000000000 200000000 false == 50000000
-- Stress-test add-on of 40 % on the 2 % of EUR 1 billion: EUR 28 million.
#guard reserveAmountWithAddOn 1000000000 false 40 == 28000000
#guard riskAddOnAllowed 20 && !riskAddOnAllowed 21
#guard stressAddOnAllowed 20 && stressAddOnAllowed 40 && !stressAddOnAllowed 45 && !stressAddOnAllowed 10

#guard reserveCovers 1000000000 999000000
#guard !reserveCovers 998000000 999000000
-- Deposits: EUR 300 million of EUR 1 billion referenced: enough (30 %), not if significant (60 %).
#guard artDepositsSufficient 300000000 1000000000 false
#guard !artDepositsSufficient 300000000 1000000000 true
#guard artDepositsSufficient 600000000 1000000000 true
#guard redemptionFee 1000 == 0

/-! ## Significance -/

/-- A global USD stablecoin: 12 million holders, EUR 60 billion issued, 3 million transactions
    worth EUR 2 billion a day, used internationally. -/
def globalStablecoin : SignificanceData :=
  { holders := 12000000, valueIssued := 60000000000, marketCap := 60000000000,
    reserveSize := 61000000000, txPerDay := 3000000, txValuePerDay := 2000000000,
    gatekeeper := false, international := true, interconnected := true,
    otherTokenAndService := false }

#guard globalStablecoin.criteriaMet == 5
#guard globalStablecoin.meets
#guard classifiedSignificant [globalStablecoin]

/-- A regional token: 2 million holders, EUR 6 billion reserve, issued by a DMA gatekeeper. -/
def regional : SignificanceData :=
  { globalStablecoin with
    holders := 2000000, valueIssued := 5900000000, marketCap := 5900000000,
    reserveSize := 6000000000, txPerDay := 400000, txValuePerDay := 100000000,
    gatekeeper := true, international := false, interconnected := false }

-- Two criteria (value, gatekeeper): not significant.
#guard regional.criteriaMet == 2
#guard !regional.meets
-- Transactions: 3 million but only EUR 400 million value: criterion (c) not met.
#guard !({ globalStablecoin with txValuePerDay := 400000000 }).critTransactions
-- A later pair of consecutive reports meeting the criteria.
#guard classifiedSignificant [regional, globalStablecoin, globalStablecoin]
#guard !classifiedSignificant [regional, globalStablecoin, regional]

-- EBA: draft notified Monday 4 January 2027, decision within 60 working days: Monday
-- 29 March 2027; transfer within 20 working days of Monday 29 March: Monday 26 April 2027.
#guard eBAFinalDecisionDeadline [] ⟨2027, 1, 4⟩ == ⟨2027, 3, 29⟩
#guard supervisionTransferDeadline [] ⟨2027, 3, 29⟩ == ⟨2027, 4, 26⟩

-- A significant SEK EMT with 85 % of holders and 90 % of volume in Sweden stays national.
#guard emtStaysNational true 85 90
#guard !emtStaysNational true 79 90
#guard !emtStaysNational false 100 100

/-! ## E-money tokens -/

#guard mayIssueEmt .emoneyInstitution && mayIssueEmt .creditInstitution && !mayIssueEmt .other
#guard emtRedemptionAmount 1000 == 1000
#guard emtDepositsSufficient 30000000 100000000
#guard !emtDepositsSufficient 29999999 100000000
#guard significantEmtOwnFunds 10000000000 0 == 300000000
#guard emtCapApplies false && !emtCapApplies true
-- Notification 40 working days ahead: from Monday 5 October 2026 to Monday 30 November 2026.
#guard emtNotificationTimely [] ⟨2026, 10, 5⟩ ⟨2026, 11, 30⟩
#guard !emtNotificationTimely [] ⟨2026, 10, 5⟩ ⟨2026, 11, 27⟩

/-! ## Crypto-asset service providers -/

-- Advice and reception/transmission only: class 1, EUR 50 000.
#guard caspClass [.advice, .receptionTransmission] == 1
#guard caspPrudential [.advice, .receptionTransmission] 100000 == 50000
-- A broker with custody: class 2, EUR 125 000.
#guard caspPrudential [.custody, .execution] 100000 == 125000
-- A full exchange: class 3, EUR 150 000, or a quarter of EUR 4 million overheads.
#guard caspPrudential [.tradingPlatform, .custody, .exchangeForFunds] 400000 == 150000
#guard caspPrudential [.tradingPlatform, .custody, .exchangeForFunds] 4000000 == 1000000
#guard caspPrudential [] 0 == 0

#guard InsurancePolicy.eligible ⟨12, 90, true, true, true⟩
#guard !InsurancePolicy.eligible ⟨12, 60, true, true, true⟩
#guard !InsurancePolicy.eligible ⟨6, 90, true, true, true⟩

-- Art. 60: a bank may provide every service; a CSD only custody; an investment firm authorised
-- for MTF operation and execution may run a crypto trading platform and execute orders, not
-- custody; an e-money institution only custody and transfers of its own EMTs.
#guard mayProvideOnNotification .creditInstitution .transfer [] false false
#guard mayProvideOnNotification .csd .custody [] false false
#guard !mayProvideOnNotification .csd .tradingPlatform [] false false
#guard mayProvideOnNotification .investmentFirm .tradingPlatform [.a8a9MtfOtf, .a2Execution] false false
#guard mayProvideOnNotification .investmentFirm .execution [.a8a9MtfOtf, .a2Execution] false false
#guard !mayProvideOnNotification .investmentFirm .custody [.a8a9MtfOtf, .a2Execution] false false
#guard mayProvideOnNotification .emoneyInstitution .transfer [] false true
#guard !mayProvideOnNotification .emoneyInstitution .transfer [] false false
#guard mayProvideOnNotification .aifm .portfolioManagement [] true false
#guard !mayProvideOnNotification .ucitsManagementCompany .custody [] true false

#guard reverseSolicitationApplies true true false false
#guard !reverseSolicitationApplies true true true false
#guard !reverseSolicitationApplies true true false true

-- Art. 63: application received Monday 2 November 2026; completeness check by Monday
-- 7 December 2026; complete on that day, decision by Monday 1 February 2027, or Monday
-- 1 March 2027 with the maximum suspension (30 days requested, 20 count).
#guard caspCompletenessDeadline [] ⟨2026, 11, 2⟩ == ⟨2026, 12, 7⟩
#guard caspDecisionDeadline [] ⟨2026, 12, 7⟩ 0 == ⟨2027, 2, 1⟩
#guard caspDecisionDeadline [] ⟨2026, 12, 7⟩ 30 == ⟨2027, 3, 1⟩
#guard informationRequestTimely [] ⟨2026, 12, 7⟩ ⟨2027, 1, 4⟩
#guard !informationRequestTimely [] ⟨2026, 12, 7⟩ ⟨2027, 1, 5⟩

-- Art. 65(4): information submitted 1 December 2026; the host passport works on 16 December at
-- the latest, or earlier on the home authority's communication.
#guard crossBorderStart ⟨2026, 12, 1⟩ none == ⟨2026, 12, 16⟩
#guard crossBorderStart ⟨2026, 12, 1⟩ (some ⟨2026, 12, 8⟩) == ⟨2026, 12, 8⟩
#guard crossBorderStart ⟨2026, 12, 1⟩ (some ⟨2026, 12, 20⟩) == ⟨2026, 12, 16⟩

#guard significantCasp 15000000 && !significantCasp 14999999
#guard significantCaspNotification ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩

/-! ## Market abuse -/

#guard marketAbuseScope false true
#guard !marketAbuseScope false false
-- Undisclosed news of a token's listing on a major exchange.
def listingNews : Information := ⟨true, true, true, true⟩
#guard listingNews.inside
#guard !({ listingNews with nonPublic := false }).inside
#guard insiderDealing listingNews (insiderProhibitionApplies (some .employmentOrDltRole) false) true
-- A stranger who overheard it and ought to know it is inside information is covered too.
#guard insiderProhibitionApplies none true
#guard !insiderProhibitionApplies none false
#guard mayDelayDisclosure true true true && !mayDelayDisclosure true false true

-- Fines: a CASP with EUR 400 million turnover: at least EUR 20 million (5 %).
#guard maxFineLegal .casp 400000000 0 == 20000000
-- An ART issuer with EUR 400 million turnover: EUR 50 million (12.5 %).
#guard maxFineLegal .artIssuer 400000000 0 == 50000000
-- Market manipulation by a trading firm with EUR 50 million turnover and EUR 8 million profit:
-- max(EUR 15 million, EUR 7.5 million, EUR 24 million).
#guard maxFineLegal .abuse89to92 50000000 8000000 == 24000000
#guard maxFineLegal .disclosure88 50000000 0 == 2500000
#guard maxFineNatural .abuse89to92 0 == 5000000
#guard maxFineNatural .disclosure88 0 == 1000000
#guard maxFineNatural .casp 500000 == 1000000
#guard minRepeatBanYears .abuse89to92 true == 10
#guard ebaMaxFine true 1000000000 0 == 125000000
#guard ebaMaxFine false 1000000000 0 == 100000000
#guard periodicPenaltyPerDay false 1000000 == 30000
#guard periodicPenaltyEnd ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩

/-! ## Transitional measures -/

#guard !titleIIAppliesToOffer (some ⟨2024, 12, 29⟩)
#guard titleIIAppliesToOffer (some ⟨2024, 12, 30⟩)
-- An exchange active under French law: grandfathered until 1 July 2026 ...
#guard grandfathered true none none ⟨2026, 7, 1⟩
#guard !grandfathered true none none ⟨2026, 7, 2⟩
-- ... the Netherlands shortened the period to 30 June 2025.
#guard !grandfathered true (some ⟨2025, 6, 30⟩) none ⟨2025, 7, 1⟩
-- A Member State cannot extend it.
#guard !grandfathered true (some ⟨2027, 1, 1⟩) none ⟨2026, 8, 1⟩
-- Authorisation refused on 15 March 2026: grandfathering stops then.
#guard !grandfathered true none (some ⟨2026, 3, 15⟩) ⟨2026, 3, 16⟩
#guard !grandfathered true none none ⟨2026, 12, 10⟩
#guard !legacyWhitePaperDue true ⟨2026, 12, 10⟩
#guard legacyWhitePaperDue true ⟨2028, 1, 1⟩
#guard legacyArtIssuer true ⟨2024, 7, 15⟩ none ⟨2024, 9, 1⟩
#guard !legacyArtIssuer true ⟨2024, 8, 1⟩ none ⟨2024, 9, 1⟩
#guard !esapSubmissionRequired ⟨2026, 12, 10⟩
#guard esapSubmissionRequired ⟨2030, 1, 10⟩

end EuLaw.Finance.MiCA.Tests

namespace EuLaw.Finance.ESAP.Tests

open EuLaw.Time EuLaw.Finance.ESAP

#guard mandatorySubmissionPossible .prospectus ⟨2026, 12, 10⟩
#guard mandatorySubmissionPossible .transparency ⟨2026, 7, 10⟩
#guard !mandatorySubmissionPossible .transparency ⟨2026, 7, 9⟩
#guard !mandatorySubmissionPossible .sfdr ⟨2026, 12, 10⟩
#guard mandatorySubmissionPossible .accounting ⟨2028, 1, 10⟩
#guard !mandatorySubmissionPossible .mica ⟨2029, 12, 31⟩
#guard mandatorySubmissionPossible .mica ⟨2030, 1, 10⟩
#guard !voluntarySubmissionPossible ⟨2026, 12, 10⟩
#guard voluntarySubmissionPossible ⟨2030, 1, 10⟩

/-- An annual financial report in iXBRL with complete metadata and a qualified seal. -/
def afr : Submission :=
  { dataExtractable := true, machineReadableRequired := true, machineReadable := true,
    metadataComplete := true, sealRequired := true, sealed := true, inScope := true,
    manifestlyInappropriate := false }

#guard !afr.mustReject
#guard ({ afr with machineReadable := false }).mustReject
#guard ({ afr with sealed := false }).mustReject
#guard ({ afr with metadataComplete := false }).mustReject
#guard !({ afr with sealRequired := false, sealed := false }).mustReject
#guard ({ afr with inScope := false }).mayReject
#guard !({ afr with inScope := false }).mustReject

#guard retentionYears false false == 10
#guard retentionYears true false == 5
#guard retentionYears false true == 5
-- A prospectus published on 1 August 2021 is historical for the 10 July 2026 phase; one of
-- 1 June 2021 is too old.
#guard isHistorical ⟨2021, 8, 1⟩ ⟨2026, 7, 10⟩
#guard !isHistorical ⟨2021, 6, 1⟩ ⟨2026, 7, 10⟩

#guard feeLawful 0 0 false none
#guard !feeLawful 10 100 false none
#guard feeLawful 80 100 true none
#guard !feeLawful 120 100 true none
#guard !feeLawful 10 100 true (some .researchEducationPressNgo)

-- A 30-day month: 43 200 minutes; 1 300 minutes of outage is 97 %: ok; 1 400 is not.
#guard availabilityOk (43200 - 1296) 43200
#guard !availabilityOk (43200 - 1400) 43200

#guard postponementLawful 36 true && !postponementLawful 37 true && !postponementLawful 12 false
#guard delegationEnd ⟨2029, 1, 10⟩ == ⟨2030, 1, 10⟩
#guard objectionPeriodEnd ⟨2029, 3, 1⟩ true == ⟨2029, 9, 1⟩

end EuLaw.Finance.ESAP.Tests
