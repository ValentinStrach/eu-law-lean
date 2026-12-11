import EuLawLean.Sanctions.Russia833B

/-!
# Regulation (EU) No 833/2014, second part: tests

Stylised cases. Every company and person is fictional. No public holidays are assumed unless
stated (`[]`). 11 December 2026 is a Friday.
-/

namespace EuLaw.Sanctions.Russia833B.Tests

open EuLaw.Time EuLaw.Sanctions.Russia833 EuLaw.Sanctions.Russia833B

def today : Date := ⟨2026, 12, 11⟩

/-! ## Art. 3a -/

/-- A Union bank lends to a Russian gas producer. -/
def gasLoan : Investment3a := { sector := .energy, activity := .financing }
#guard gasLoan.prohibited
/- Authorised to secure gas transport into the Union (Art. 3a(3)(a)). -/
#guard !{ gasLoan with ground := some .criticalEnergySupply }.prohibited
/- The Mediterranean offshore project: Annex XIX minority shareholder since 2016, Union
    operator (Art. 3a(3a)); a 2018 entry would not do. -/
#guard !{ gasLoan with ground := some .mediterraneanGas, xixMinoritySince := some ⟨2016, 5, 1⟩,
                       xixStillMinority := true, msControlled := true }.prohibited
#guard { gasLoan with ground := some .mediterraneanGas, xixMinoritySince := some ⟨2018, 5, 1⟩,
                      xixStillMinority := true, msControlled := true }.prohibited
/- A new stake in a Russian lithium mine, authorised under Art. 3a(3b) (Annex XXX). -/
#guard !{ sector := .mining, activity := .participation,
          ground := some .annexXXXMaterials : Investment3a }.prohibited

/-! ## Arts. 3d, 3e -/

/-- A business jet chartered by a Russian company. -/
def bizJet : Flight := { russianControlled := true, seats := 12, mtomKg := 18000 }
#guard bizJet.banned
#guard flightPlanRejected bizJet
#guard !{ bizJet with emergency := true }.banned
/- A Cessna 172 (4 seats, 1 111 kg) owned by a Russian resident, leisure flight in France. -/
#guard !{ russianControlled := true, seats := 4, mtomKg := 1111,
          privateRecreational := true : Flight }.banned
/- A recreational drone authorised under Art. 3d(3a), but not if the operator is in
    Annex XLVI. -/
#guard !{ russianControlled := true, unmannedAuthorised := true : Flight }.banned
#guard { annexXLVI := true, unmannedAuthorised := true : Flight }.banned
/- Art. 3d(5): a notice 50 hours ahead is in time, 47 hours is not. -/
#guard nonScheduledNoticeOk (stamp today 8) (stamp ⟨2026, 12, 13⟩ 10)
#guard !nonScheduledNoticeOk (stamp today 11) (stamp ⟨2026, 12, 13⟩ 10)

/-! ## Arts. 3ea, 3eb, 3ec -/

/-- A Russian-flagged bulk carrier asks to enter Rotterdam. -/
def bulker : PortCall := { date := today, russianFlag := true }
#guard bulker.prohibited
/- Authorised to deliver fertilisers (Art. 3ea(5)(b)). -/
#guard !{ bulker with ground := some .pharmaFood }.prohibited
/- Same vessel at a lock, leaving the Union. -/
#guard !{ bulker with facility := .lock, leavingUnion := true }.prohibited
/- Port access on 10 April 2022: before the ban. -/
#guard !{ bulker with date := ⟨2022, 4, 10⟩ }.prohibited
/- A Maltese-flagged ship certified by the Russian Register (Art. 3ea(1a)). -/
#guard { date := today, rmrsCertified := true : PortCall }.prohibited
/- A tanker reflagged to Panama in May 2022 is caught (Art. 3ea(2)); reflagged in
    January 2022 it is not. -/
#guard { date := today, reflaggedOn := some ⟨2022, 5, 3⟩ : PortCall }.prohibited
#guard !{ date := today, reflaggedOn := some ⟨2022, 1, 10⟩ : PortCall }.prohibited
/- Art. 3ea(5b): bareboat-chartered under the Russian flag in 2020, back to the Cypriot flag
    in October 2022, Greek owner. -/
#guard !{ date := today, reflaggedOn := some ⟨2022, 10, 1⟩, ground := some .bareboat,
          bareboatSince := some ⟨2020, 3, 1⟩, resumedMsFlagOn := some ⟨2022, 10, 1⟩ : PortCall }.prohibited
/- A 20-metre yacht with 8 guests under the Russian flag. -/
#guard { kind := .yacht 2000 false 8, date := today, russianFlag := true : PortCall }.prohibited

/-- A tanker that made a ship-to-ship transfer off Greece with 24 hours' notice. -/
def stsTanker : TankerCall := { date := today, stsInEez := true, stsNoticeHours := 24 }
#guard stsTanker.refused
#guard !{ stsTanker with stsNoticeHours := 72 }.refused
#guard !{ stsTanker with humanitarianAuthorised := true }.refused
/- AIS switched off while carrying Russian crude above the cap (Art. 3ec). -/
#guard ({ date := today, aisSuspected := true, cappedCargo := true } : TankerCall).refused
/- Before 24 July 2023 neither article applied. -/
#guard !{ stsTanker with date := ⟨2023, 7, 1⟩ }.refused

/-! ## Art. 3i -/

/-- Unwrought aluminium under a 2024 contract, January 2027. -/
def aluminium : Import3i := { goods := .aluminium7601, date := ⟨2027, 1, 5⟩,
                              concluded := some ⟨2024, 11, 1⟩, tonnes := 2000, quotaUsed := 30000 }
#guard aluminium.prohibited
/- The same delivery in November 2026, within the 50 000 t quota (Art. 3i(3ch)). -/
#guard !{ aluminium with date := ⟨2026, 11, 5⟩ }.prohibited
/- ... but not when the quota is exhausted. -/
#guard { aluminium with date := ⟨2026, 11, 5⟩, quotaUsed := 49000 }.prohibited
/- Potash (CN 3104 20): 10 000 t within the yearly quota of 837 570 t. -/
#guard !({ goods := .potash, date := today, tonnes := 10000, quotaUsed := 500000 } : Import3i).prohibited
/- Copper cathodes CN 7403 19 under an April 2026 contract, delivered in January 2027
    (Art. 3i(3bf)), and other April-list goods delivered in August 2026 (too late). -/
#guard !({ goods := .copper740319, date := ⟨2027, 1, 20⟩,
           concluded := some ⟨2026, 4, 2⟩ } : Import3i).prohibited
#guard ({ goods := .aprilList, date := ⟨2026, 8, 3⟩,
          concluded := some ⟨2026, 4, 2⟩ } : Import3i).prohibited
/- Ethane into Hungary for exclusive domestic use, December 2026 and January 2027. -/
#guard !({ goods := .hydrocarbonHungary, date := today, hungaryExclusive := true } : Import3i).prohibited
#guard ({ goods := .hydrocarbonHungary, date := ⟨2027, 1, 4⟩, hungaryExclusive := true } : Import3i).prohibited
/- An Estonian citizen living in Moscow drives her own car home (Art. 3i(3ab)). -/
#guard !({ goods := .car, date := today, ground := some .citizenCar } : Import3i).prohibited
/- Spare parts for Sofia metro cars, authorised (Art. 3i(3i)). -/
#guard !({ date := today, ground := some .sofiaMetro } : Import3i).prohibited

/-! ## Art. 3l -/

/-- A haulier established in Russia drives through Poland. -/
def russianTruck : RoadTransport := { date := today, establishedInRussia := true }
#guard russianTruck.prohibited
#guard !{ russianTruck with kaliningradTransit := true }.prohibited
#guard !{ russianTruck with authorised := some .pharmaFood }.prohibited
/- A Lithuanian haulier founded in 2023, 30 % Russian-owned (Art. 3l(1c)); the same if the
    Russian owner also holds Lithuanian citizenship (Art. 3l(2a)). -/
def ownedHaulier : RoadTransport := { date := today, unionEstablishedOn := some ⟨2023, 3, 1⟩,
                                      russianShareBp := 3000 }
#guard ownedHaulier.prohibited
#guard !{ ownedHaulier with ownersDualOrPermit := true }.prohibited
/- Authorisation for food transport does not lift paragraph 1c. -/
#guard { ownedHaulier with authorised := some .pharmaFood }.prohibited
/- Art. 3l(1b): raising the Russian share from 10 % to 24 % is allowed, to 25 % is not. -/
#guard !capitalChangeProhibited 1000 2400 false
#guard capitalChangeProhibited 1000 2500 false

/-! ## Arts. 3q, 3qa, 3sa -/

/-- A Union owner sells an oil tanker to a buyer in the UAE with every clause. -/
def tankerToUae : TankerSale := { toRussia := false, riskAssessed := true, controls := true,
                                  notified := true, noResaleClause := true, mirrorClause := true, passOnClause := true }
#guard oilTankerSaleCompliant tankerToUae
#guard !oilTankerSaleCompliant { tankerToUae with passOnClause := false }
#guard oilTankerSaleProhibited { tankerToUae with toRussia := true }
/- An LNG tanker sold to Russia in December 2026: not prohibited by Art. 3qa yet; notification
    is still due. If the Council set the ban from 1 March 2027, the same sale in March would be
    prohibited. -/
#guard !lngTankerSaleProhibited lngTankerBanFrom { tankerToUae with toRussia := true } today
#guard lngTankerSaleProhibited (some ⟨2027, 3, 1⟩) { tankerToUae with toRussia := true } ⟨2027, 3, 2⟩
#guard !lngTankerSaleCompliant lngTankerBanFrom { tankerToUae with notified := false } today
/- Forwarding deadlines: one week for LNG tankers (Friday 11 December: Friday 18 December),
    two weeks for oil tankers (Friday 25 December 2026 is a holiday in many Member States;
    none assumed here). -/
#guard tankerNoticeForward [] true today = (⟨2026, 12, 18⟩ : Date).toDays
#guard tankerNoticeForward [] false today = (⟨2026, 12, 25⟩ : Date).toDays
/- Services to a Russian-flagged ice-breaker. -/
#guard services3saProhibited .icebreaker true false false today

/-! ## Arts. 3r, 3t, 3u, 3s, 3v -/

/-- Reloading of Russian LNG at Zeebrugge for shipment to Asia in 2026. -/
def zeebrugge : Reloading := { concluded := ⟨2023, 1, 1⟩, date := today }
#guard zeebrugge.prohibited
#guard !{ zeebrugge with date := ⟨2025, 3, 1⟩ }.prohibited
#guard !{ zeebrugge with bunkering := true }.prohibited
#guard unloadingReportDue 29 = ⟨2026, 12, 26⟩

/- A Russian crude oil field in production since 2010 is outside Art. 3t; a new Arctic LNG
    plant is not. -/
#guard !project3tProhibited .crudeOil ⟨2026, 1, 1⟩ today (some ⟨2010, 1, 1⟩)
#guard project3tProhibited .lng ⟨2024, 1, 1⟩ ⟨2025, 3, 1⟩ none

/- A Union island Member State without connection to any other, first long-term contract
    supply in September 2025, authorised (Art. 3u(6)). -/
#guard !({ concluded := ⟨2026, 1, 1⟩, date := today, isolatedStateAuthorised := true,
           firstSupplyOn := some ⟨2025, 9, 1⟩ } : IsolatedLng).prohibited
#guard ({ concluded := ⟨2026, 1, 1⟩, date := today, isolatedStateAuthorised := true,
          firstSupplyOn := some ⟨2024, 9, 1⟩ } : IsolatedLng).prohibited

/- Bunkering a shadow-fleet tanker (Art. 3s(1)(g)); recycling authorisation (3a). -/
#guard ({ act := .technicalServices, listedUnder := [.shadowOil] } : ShadowOp).prohibited
#guard !({ act := .portAccess, listedUnder := [.shadowOil], recyclingAuthorised := true } : ShadowOp).prohibited
#guard !({ act := .portAccess, listedUnder := [.annexGoods], islandAuthorised := true } : ShadowOp).prohibited

/- An icon from a Kherson museum offered at auction; the same icon exported in 2010. -/
#guard culturalTradeProhibited true none false
#guard !culturalTradeProhibited true (some ⟨2010, 6, 1⟩) false

/-! ## Art. 5 -/

/- A 2-year bond of an Annex III bank issued on 1 September 2014 (90-day rule), a 60-day
    bill issued then (free), and any Annex XII bond issued in May 2022. -/
#guard securitiesProhibited .annexIII ⟨2014, 9, 1⟩ 730
#guard !securitiesProhibited .annexIII ⟨2014, 9, 1⟩ 60
#guard securitiesProhibited .annexXII ⟨2022, 5, 1⟩ 1
#guard !securitiesProhibited .annexXII ⟨2022, 4, 12⟩ 3650
#guard tradingVenueProhibited true today

/-- A trade-finance loan to an Annex XIII entity, notified after two months. -/
def tradeLoan : Loan5 := { issuer := .annexXIII, date := ⟨2026, 3, 1⟩, maturityDays := 180,
                           tradeFinance := true, notifiedOn := some ⟨2026, 5, 1⟩ }
#guard !tradeLoan.prohibited
#guard { tradeLoan with notifiedOn := some ⟨2026, 6, 15⟩ }.prohibited

/-! ## Art. 5aa -/

/-- An Italian utility buys gas from a Part A Annex XIX entity (entry 2). -/
def gasBuy : Tx5aa := { part := .A, entry := 2, date := today, purpose := .gasMetals }
#guard !gasBuy.prohibited
#guard { gasBuy with entry := 6 }.prohibited
/- Entry 4: oil exemption only for non-Russian oil in transit (Kazakh crude). -/
#guard { gasBuy with entry := 4, purpose := .oil }.prohibited
#guard !{ gasBuy with entry := 4, purpose := .oil, nonRussianTransit := true }.prohibited
/- Entry 4: crude traded at USD 40 under the cap (Art. 5aa(3)(i)); USD 50 is above it. -/
#guard !{ gasBuy with entry := 4, purpose := .other, oilPrice := some 4000 }.prohibited
#guard { gasBuy with entry := 4, purpose := .other, oilPrice := some 5000 }.prohibited
/- Payment received in 2026 for a contract performed in March 2022 (Part A, before
    15 May 2022). -/
#guard !{ gasBuy with purpose := .other, paymentFor := some ⟨2022, 3, 10⟩ }.prohibited
/- Wind-down of a 2019 joint venture in 2027, and in 2028 (too late). -/
#guard !{ gasBuy with purpose := .other, jointVentureOn := some ⟨2019, 1, 1⟩,
                      date := ⟨2027, 6, 1⟩ }.prohibited
#guard { gasBuy with purpose := .other, jointVentureOn := some ⟨2019, 1, 1⟩,
                     date := ⟨2028, 1, 3⟩ }.prohibited
/- Board seat in a Russian state-controlled company, authorised for energy supply. -/
#guard !governingPostProhibited false true today (some .energySupply)
#guard governingPostProhibited false true today none

/-! ## Arts. 5ac, 5ad, 5h -/

/- A Union bank's Dubai branch connects to SPFS in 2026; joining Mir is banned only from
    25 January 2026. -/
#guard connectionProhibited true today .other
#guard !connectionProhibited false ⟨2025, 12, 1⟩ .other
#guard connectionProhibited false today .other

/-- Payment through an Annex XIV bank listed from 12 March 2022. -/
def viaBank : BankTx := { date := today }
#guard annexXIVProhibited viaBank
#guard !annexXIVProhibited { viaBank with purpose := .humanitarian }
#guard !annexXIVProhibited { viaBank with paymentFor := some ⟨2026, 3, 1⟩ }
/- Bank Zenit: payment for CN 3402 90 goods; legacy contract of 2024 until 1 January 2028. -/
#guard !annexXIVProhibited { viaBank with zenitLegacy := true, concluded := some ⟨2024, 6, 1⟩ }
#guard annexXIVProhibited { viaBank with zenitLegacy := true, concluded := some ⟨2024, 6, 1⟩,
                                         date := ⟨2028, 1, 2⟩ }

/-- A German resident closes her account at a bank added to Annex XIV on 24 July 2026
    (application date 24 August 2026), request on 1 October 2026. -/
def closing : FundsWithdrawal := { eligibleHolder := true, includedOn := ⟨2026, 7, 24⟩,
                                   applicationDate := ⟨2026, 8, 24⟩, requestedOn := ⟨2026, 10, 1⟩, grantedOn := ⟨2026, 10, 15⟩,
                                   validUntil := ⟨2027, 1, 15⟩ }
#guard closing.authorisable
#guard !annexXIVProhibited { viaBank with ground := some (.withdrawal closing) }
/- Request on 1 December 2026: more than three months after the application date. -/
#guard !{ closing with requestedOn := ⟨2026, 12, 1⟩ }.authorisable
/- Validity of four months. -/
#guard !{ closing with validUntil := ⟨2027, 2, 16⟩ }.authorisable

/- Annex XLIV: execution in April 2026 of a 2025 contract with an entity listed by
    Regulation 2025/2033, and in May 2026. -/
#guard !annexXLIVProhibited { date := ⟨2026, 4, 20⟩, by2025_2033 := true,
                              concluded := some ⟨2025, 9, 1⟩ }
#guard annexXLIVProhibited { date := ⟨2026, 5, 4⟩, by2025_2033 := true,
                             concluded := some ⟨2025, 9, 1⟩ }
/- Entry 4 put option exercised in January 2022 (Art. 5ac(9)). -/
#guard !annexXLIVProhibited { date := today, entry := 4, ground := some (.putOption ⟨2022, 1, 20⟩) }
/- Annex XLV: a Kyrgyz payment provider mirroring a listed one (shared domain and branding). -/
#guard mirrorCovered true { brandingContinuity := true, technicalContinuity := true }
#guard annexXLVProhibited { date := today }
#guard !annexXLVProhibited { date := today, purpose := .judicial }

/-! ## Arts. 5ae, 5af, 5ag, 5ah, 5bb -/

#guard infraProhibited (.port 3) .other today
#guard !infraProhibited (.port 3) .nonRussianCoal today
#guard infraProhibited (.port 3) .slabsPort today
#guard !infraProhibited (.port 7) .slabsPort today
#guard !infraProhibited .airport .personalTravel today
#guard infraProhibited .airport .gasMetals today

/-- Repair of the Nord Stream pipe to prevent a gas leak, authorised after a draft sent to the
    Commission. -/
def nsMaint : NordStreamTx := { ground := some .maintenance, draftSentOn := some ⟨2026, 9, 1⟩,
                                authorisedOn := some ⟨2026, 10, 15⟩ }
#guard !nsMaint.prohibited
#guard { nsMaint with draftSentOn := none }.prohibited
#guard nordStreamOpinionDeadline ⟨2026, 9, 1⟩ = ⟨2026, 10, 1⟩

#guard rdifProhibited true false false today
#guard !rdifProhibited true false true today

/- New supply contract with a company in an Annex LII Part B zone (prohibited), keeping an old
    one (allowed), keeping one in a Part A zone (prohibited). -/
#guard zoneProhibited .B .newContract today none .other false
#guard !zoneProhibited .B .keepContract today none .other false
#guard zoneProhibited .A .keepContract today none .other false
/- Execution in December 2025 of a September 2025 contract (Art. 5ah(6)). -/
#guard !zoneProhibited .A .newContract ⟨2025, 12, 1⟩ (some ⟨2025, 9, 1⟩) .other false

/- A Russian crypto exchange, from 24 May 2026; an Austrian living in Moscow since 2015. -/
#guard russianCaspProhibited { ban := .russianCasp, date := today } false
#guard !russianCaspProhibited { ban := .russianCasp, date := ⟨2026, 5, 1⟩ } false
#guard !russianCaspProhibited { ban := .russianCasp, date := today,
                                purpose := .nationalInRussiaSince2022 } false

/-! ## Arts. 5i to 5m -/

#guard banknotesProhibited .other
#guard !banknotesProhibited .travellerPersonal
#guard creditRatingProhibited true true false today

/-- A municipal contract with a French contractor relying on a Russian supplier for 12 % of
    the value. -/
def tender : Tender := { russianSubShares := [1200], concluded := ⟨2026, 2, 1⟩, executed := today }
#guard tender.prohibited
#guard !{ tender with ground := some .soleSupplier }.prohibited
/- A 2021 contract executed in July 2022 (Art. 5k(4)). -/
#guard !{ tender with concluded := ⟨2021, 5, 1⟩, executed := ⟨2022, 7, 1⟩ }.prohibited

#guard !programmeSupportProhibited true .mobility false
#guard programmeSupportProhibited true .climate true

/-- A Luxembourg trustee for a trust whose beneficiary resides in Russia. -/
def trust : TrustService := { date := today, trustee := true }
#guard trust.prohibited
#guard !{ trust with exemptPerson := true }.prohibited
#guard !{ trust with ground := some .purpose }.prohibited
#guard !{ trust with date := ⟨2022, 6, 1⟩ }.prohibited

/-! ## Arts. 5o, 5p, 5q -/

#guard criticalPostProhibited true false false today
#guard !criticalPostProhibited true false true today
#guard gasStorageProhibited false 6000 false false
#guard !gasStorageProhibited true 0 true false
#guard cpcGoodsAuthorisable .industrial true true true true true true
#guard !cpcServicesAuthorisable .advertising true true true true
#guard cpcServicesAuthorisable .engineering true true true true

/-! ## Arts. 5s to 5w -/

/- A Russian company and a German university file a joint patent application at the DPMA. -/
#guard ipApplicationRefused [{ establishedInRussia := true }, {}]
/- A Russian national with a residence permit in Spain files at the EUIPO. -/
#guard !ipApplicationRefused [{ russianNational := true, exempt := true }]

#guard donationProhibited .ngo true false true false
#guard !donationProhibited .ngo true true true false
#guard !donationProhibited .facility true true false true

/- Reinsurance of a jet sold by a Russian airline in March 2024: prohibited in 2026, free in
    April 2029. -/
#guard reinsuranceProhibited ⟨2024, 3, 1⟩ today
#guard !reinsuranceProhibited ⟨2024, 3, 1⟩ ⟨2029, 4, 1⟩

/-- A Russian diplomat accredited in Germany drives to Czechia on Monday 14 December 2026 at
    10:00, notifying on Friday 11 December at noon. -/
def drive : TravelNotice := { entryDay := ⟨2026, 12, 14⟩, entryHour := 10,
                              notifiedDay := today, notifiedHour := 12 }
#guard drive.required
#guard drive.inTime
/- Notified on Saturday: too late (Friday was the last working day). -/
#guard !{ drive with notifiedDay := ⟨2026, 12, 12⟩, notifiedHour := 9 }.inTime
/- Tuesday 08:00 entry notified Monday 09:00: on the last working day, but under 24 hours. -/
#guard !{ drive with entryDay := ⟨2026, 12, 15⟩, entryHour := 8,
                     notifiedDay := ⟨2026, 12, 14⟩, notifiedHour := 9 }.inTime
/- Travel back to Germany, which issued the permit (Art. 5v(3)). -/
#guard !{ drive with toIssuingState := true }.required
/- Art. 5w(3): informing the Council 3 days before is too late. -/
#guard !nationalMeasureNoticeOk ⟨2026, 3, 1⟩ ⟨2026, 3, 4⟩
#guard nationalMeasureNoticeOk ⟨2026, 3, 1⟩ ⟨2026, 3, 6⟩

/-! ## Arts. 11 to 11f, 12h, and the gaps of the first part -/

#guard recognitionBarred .russianAgainstUnionPerson
#guard !recognitionBarred .other
#guard damagesRecoverable {} .claimantAbroad false false
#guard !damagesRecoverable {} .enforcer true false
#guard damagesRecoverable {} .enforcer false false
#guard !damagesRecoverable { effectiveRemedy := true } .claimantAbroad false false
#guard forumNecessitatis false true
#guard !forumNecessitatis true true
#guard antiSuitPenaltyOk 50000000 80000000

/- Paks II: work started Monday 2 November 2026, notified Monday 16 November (in time) or
    Tuesday 17 November (late). -/
#guard paksExempt [] true ⟨2026, 11, 2⟩ (some ⟨2026, 11, 16⟩)
#guard !paksExempt [] true ⟨2026, 11, 2⟩ (some ⟨2026, 11, 17⟩)

/- Art. 3k(5i): CN 3402 90 under a 2024 contract until 1 January 2028. -/
#guard ground3kAuthorisable .legacy3402 false false (some ⟨2024, 5, 1⟩) none today
#guard !ground3kAuthorisable .legacy3402 false false (some ⟨2025, 5, 1⟩) none today
/- Art. 3k(5j): transit of lubricants from Hungary to Azerbaijan via Russia. -/
#guard !annexXXXVIITransitProhibited false (some .hungaryAzerbaijan) false today
#guard annexXXXVIITransitProhibited false (some .titanium) false today
/- Art. 3nb: Russian diesel in a Union free zone in 2026; seized cargo, authorised. -/
#guard oilStorageProhibited today false false false false
#guard !oilStorageProhibited today false false false true
/- Art. 12e: goods presented to customs the day before an import ban starts. -/
#guard customsReleaseAllowed ⟨2026, 4, 23⟩ ⟨2026, 4, 24⟩ false false
#guard !customsReleaseAllowed ⟨2026, 4, 24⟩ ⟨2026, 4, 24⟩ false false

end EuLaw.Sanctions.Russia833B.Tests
