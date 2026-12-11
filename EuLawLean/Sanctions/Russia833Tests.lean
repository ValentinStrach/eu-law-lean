import EuLawLean.Sanctions.Russia833

/-!
# Regulation (EU) No 833/2014: tests

Stylised cases. Every company is fictional. Amounts in euro cents, prices in US cents per
barrel. No public holidays are assumed unless stated (`[]`).
-/

namespace EuLaw.Sanctions.Russia833.Tests

open EuLaw.Time EuLaw.Sanctions.Russia833

def today : Date := ⟨2026, 12, 11⟩

/-! ## Duration -/

#guard decide (today ≤ applicationEnd)
#guard decide (previousApplicationEnd < today)

/-! ## Exports -/

/-- A machine tool maker ships Annex XXIII goods to a Russian distributor. -/
def industrialSale : Export := { list := .industrial, date := today }
#guard prohibited industrialSale

/- The same goods for a natural disaster response, non-military: exempt by law
    (Art. 3k(4a)). -/
#guard !prohibited { industrialSale with purpose := .naturalDisaster }

/- Art. 3k(5)(a): humanitarian purposes need an authorisation. -/
#guard prohibited { industrialSale with purpose := .humanitarian }
#guard !prohibited { industrialSale with purpose := .humanitarian, authorised := true }

/- Art. 3k(3al): Annex XXIIIH goods under a contract of March 2026, delivered in June 2026
    (wind-down) and in August 2026 (too late). -/
#guard !prohibited { industrialSale with annexXXIIIH := true, contractOn := some ⟨2026, 3, 10⟩,
                                         date := ⟨2026, 6, 30⟩ }
#guard prohibited { industrialSale with annexXXIIIH := true, contractOn := some ⟨2026, 3, 10⟩,
                                        date := ⟨2026, 8, 3⟩ }

/- Luxury: a EUR 250 handbag is not covered, a EUR 450 one is (Art. 3h(2a)). -/
#guard !prohibited { list := .luxury, date := today, itemValueCents := 25000 }
#guard prohibited { list := .luxury, date := today, itemValueCents := 45000 }
/- Exactly EUR 300: not covered ("exceeds"). -/
#guard !prohibited { list := .luxury, date := today, itemValueCents := 30000 }
/- An annex entry with its own threshold (EUR 50, assumed for the test). -/
#guard prohibited { list := .luxury, date := today, itemValueCents := 10000,
                    annexThresholdCents := some 5000 }

/-- Dual-use goods for medical purposes, not in Annex XL: exempt by law (Art. 2(3)(b)), with a
    first-use notification. -/
def medicalDualUse : Export := { list := .dualUse, date := today, purpose := .medicalNotXL }
#guard !prohibited medicalDualUse
#guard firstUseNotificationRequired medicalDualUse true

/- Annex XL items for medical purposes: authorisation required (Art. 2(4)(k)). -/
#guard prohibited { medicalDualUse with purpose := .medicalXL }
#guard !prohibited { medicalDualUse with purpose := .medicalXL, authorised := true }

/- Software updates authorised for a dual-use item, but the authority has reasonable grounds
    to suspect a military end-user: the authorisation is unlawful (Art. 2(7)(i)). -/
#guard prohibited { list := .dualUse, date := today, purpose := .softwareUpdates,
                    authorised := true, militaryRisk := true }

/- Energy sector end-use: refused (Art. 2(7)(iii)). -/
#guard prohibited { list := .annexVII, date := today, purpose := .softwareUpdates,
                    authorised := true, energySector := true }

/- Art. 2b: a humanitarian shipment to an Annex IV entity in a third country. -/
#guard prohibited { list := .dualUse, date := today, russia := false, annexIV := true,
                    purpose := .humanitarian }
/- Art. 2b(1b)(a): authorised for urgent prevention. -/
#guard !prohibited { list := .dualUse, date := today, russia := false, annexIV := true,
                     purpose := .urgentPrevention, authorised := true }

/-- Transit via Russia of dual-use goods for Kazakhstan: prohibited (Art. 2(1a)); maritime
    safety may be authorised (Art. 2(4a)); consumer devices may not. -/
def transitKz : Export := { list := .dualUse, act := .transit, russia := false, date := today }
#guard prohibited transitKz
#guard !prohibited { transitKz with purpose := .maritimeSafety, authorised := true }
#guard prohibited { transitKz with purpose := .consumerDevices, authorised := true }
/- Luxury goods in transit are not covered by a transit ban. -/
#guard !prohibited { list := .luxury, act := .transit, russia := false, date := today,
                     itemValueCents := 90000 }

/- Legacy contract (Art. 2(5)): concluded 10 February 2022, requested 20 April 2022. -/
#guard legacy { list := .dualUse, date := ⟨2022, 6, 1⟩, contractOn := some ⟨2022, 2, 10⟩,
                requestedOn := some ⟨2022, 4, 20⟩ }
#guard !legacy { list := .dualUse, date := ⟨2022, 6, 1⟩, contractOn := some ⟨2022, 2, 10⟩,
                 requestedOn := some ⟨2022, 5, 2⟩ }

/-- Art. 12b: a Union company winding down sells its Annex VII equipment located in Russia
    since 2021; possible until 31 December 2027, not after. -/
def windDownSale : Export := { list := .annexVII, date := today, purpose := .divestment,
                               authorised := true, unionOwnedGoods := true, inRussiaBeforeBan := true }
#guard !prohibited windDownSale
#guard prohibited { windDownSale with date := ⟨2028, 1, 3⟩ }
/- Firearms are outside Art. 12b. -/
#guard prohibited { windDownSale with list := .firearms }

/- Art. 3b(4): emergency export of refining equipment on Thursday 10 December 2026, notified
    by the fifth working day after (Thursday 17 December). -/
#guard refiningEmergencyDeadline [] ⟨2026, 12, 10⟩ = (⟨2026, 12, 17⟩ : Date).toDays

/- Notification of an authorisation granted on Friday 11 December 2026: two weeks, Friday
    25 December 2026, a public holiday in the Member State, so Monday 28 December. -/
#guard authorisationNoticeDeadline [⟨2026, 12, 25⟩] today = (⟨2026, 12, 28⟩ : Date).toDays

/-! ## Imports -/

/- Seaborne crude into Italy: prohibited. -/
#guard oilImportProhibited { product := .crude, into := .italy, date := today }
/- Pipeline crude into Slovakia: exempt (Art. 3m(3)(d)); into Czechia: no longer. -/
#guard !oilImportProhibited { product := .crude, into := .slovakia, date := today,
                              pipeline := true }
#guard oilImportProhibited { product := .crude, into := .czechia, date := today,
                             pipeline := true }
#guard !oilImportProhibited { product := .crude, into := .czechia, date := ⟨2025, 6, 30⟩,
                              pipeline := true }
/- Kazakh crude only loaded in Novorossiysk, Kazakh owner: exempt (Art. 3m(3)(c)). -/
#guard !oilImportProhibited { product := .crude, into := .italy, date := today,
                              nonRussianOriginAndOwner := true }
/- Condensate from an LNG plant: allowed in December 2026, prohibited from 1 January 2027. -/
#guard !oilImportProhibited { product := .condensate, into := .spain, date := today }
#guard oilImportProhibited { product := .condensate, into := .spain, date := ⟨2027, 1, 1⟩ }
/- Bulgarian authorisation: valid in 2024, not in 2025. -/
#guard !oilImportProhibited { product := .crude, into := .bulgaria, date := ⟨2024, 6, 1⟩,
                              authorised := true }
#guard oilImportProhibited { product := .crude, into := .bulgaria, date := ⟨2025, 6, 1⟩,
                             authorised := true }

/-- Art. 3ma: diesel refined in a third country from Russian crude. -/
def diesel : RefinedImport := { date := today, fromRussianCrude := true }
#guard refinedImportProhibited diesel
#guard !refinedImportProhibited { diesel with date := ⟨2026, 1, 20⟩ }
/- From a net exporter of crude, presumed domestic, unless reasonable grounds. -/
#guard !refinedImportProhibited { diesel with netExporter := true }
#guard refinedImportProhibited { diesel with netExporter := true, reasonableGrounds := true }
/- Evidence of origin: required, except from an Annex LI partner. -/
#guard evidenceRequired diesel
#guard !evidenceRequired { diesel with partnerAnnexLI := true }

/-- LNG: a 20-year contract of 2019, unamended, versus a spot contract of 2026. -/
def longTerm : LngContract := { concludedOn := ⟨2019, 3, 1⟩, durationDays := 7300 }
def spot : LngContract := { concludedOn := ⟨2026, 3, 1⟩, durationDays := 30 }
#guard !lngImportProhibited longTerm today
#guard lngImportProhibited longTerm ⟨2027, 1, 1⟩
#guard lngImportProhibited spot ⟨2026, 4, 25⟩
#guard !lngImportProhibited spot ⟨2026, 4, 24⟩
/- A price reduction keeps the grace period; a volume increase loses it. -/
#guard !lngImportProhibited { longTerm with amendments := [.lowerPrices] } today
#guard lngImportProhibited { longTerm with amendments := [.lowerPrices, .other] } today
/- Third-country transfers: within the 2025 volume until 25 July 2027. -/
#guard lngTransferExempt today 1000000 900000 50000
#guard !lngTransferExempt today 1000000 980000 50000
#guard !lngTransferExempt ⟨2027, 7, 26⟩ 1000000 0 50000
#guard lngShipmentReport 1 = ⟨2026, 11, 25⟩
#guard lngShipmentReport 2 = ⟨2027, 2, 25⟩
/- Art. 3rb: terminal services to a 51 % Russian-owned company, from 1 January 2027. -/
#guard !lngTerminalServiceProhibited today false 5100 false
#guard lngTerminalServiceProhibited ⟨2027, 1, 4⟩ false 5100 false
#guard !lngTerminalServiceProhibited ⟨2027, 1, 4⟩ false 5000 false

/- Slab quotas: the period open today. -/
#guard quotaOn slabQuotas today = some 2623534
#guard quotaOn alloyQuotas today = some 102905
#guard quotaOn slabQuotas ⟨2022, 10, 6⟩ = none

/- Gold exported from Russia in 2021 and resold now: not covered (Art. 3o(1)). -/
#guard !goldProhibited ⟨2021, 5, 1⟩ false
#guard goldProhibited ⟨2023, 5, 1⟩ false

/- Diamonds: a ring (Part A) with a 0.7 carat Russian stone, cut in a third country. -/
#guard !processedDiamondProhibited .A 70 ⟨2024, 6, 1⟩
#guard processedDiamondProhibited .A 70 ⟨2024, 9, 1⟩
#guard processedDiamondProhibited .A 120 ⟨2024, 3, 1⟩
#guard !processedDiamondProhibited .C 120 today

/-! ## Oil price cap -/

#guard crudeCapOn ⟨2025, 6, 1⟩ = some 6000
#guard crudeCapOn ⟨2025, 12, 1⟩ = some 4760
#guard crudeCapOn ⟨2022, 12, 4⟩ = none

/- A cargo bought at USD 47 under a contract of 10 January 2026, shipped on 1 April 2026:
    allowed in the transitional period (cap of 47.6 when concluded, executed before
    16 April 2026). Shipped on 20 April 2026: prohibited. -/
#guard crudeServiceAllowed 4700 ⟨2026, 1, 10⟩ ⟨2026, 4, 1⟩
#guard !crudeServiceAllowed 4700 ⟨2026, 1, 10⟩ ⟨2026, 4, 20⟩
/- A contract concluded on 2 February 2026 at USD 47: no transition. -/
#guard !crudeServiceAllowed 4700 ⟨2026, 2, 2⟩ ⟨2026, 3, 1⟩

def tanker : OilTransport := { product := .crude, price := 4300, concluded := ⟨2026, 11, 2⟩,
                               executed := today }
#guard !oilTransportProhibited tanker
#guard oilTransportProhibited { tanker with price := 5500 }
/- Vessel ban (Art. 3n(7)): 90 days after unloading on 1 October 2026. -/
#guard vesselBanEnd ⟨2026, 10, 1⟩ = ⟨2026, 12, 30⟩
#guard oilTransportProhibited { tanker with vesselBanned := true }
/- Products: diesel (premium, USD 100) at USD 95; fuel oil (discount, USD 45) at USD 50. -/
#guard !oilTransportProhibited { product := .petroleum, price := 9500, concluded := today,
                                 executed := today }
#guard oilTransportProhibited { product := .petroleum, price := 5000, premium := false,
                                concluded := today, executed := today }

/- Dynamic mechanism: an average of USD 52 gives 44.2: within 5 % of 44.1, unchanged; an
    average of USD 60 gives 51: amended. -/
#guard proposedCap 5200 = 4420
#guard nextCap 4410 5200 = 4410
#guard nextCap 4410 6000 = 5100
/- The procedure is suspended today and resumes on 15 July 2027. -/
#guard !capProcedureActive today
#guard capProcedureActive ⟨2027, 7, 15⟩
#guard capApplicationDate ⟨2027, 2, 20⟩ = ⟨2027, 3, 1⟩
#guard capApplicationDate ⟨2026, 12, 20⟩ = ⟨2027, 1, 1⟩

/-! ## Financial measures -/

/- Public financing of EUR 8 million for a Union SME, authorised: allowed; EUR 12 million:
    prohibited. -/
#guard !publicFinancingProhibited none false true (8000000 * 100)
#guard publicFinancingProhibited none false true (12000000 * 100)
#guard !publicFinancingProhibited (some ⟨2021, 11, 1⟩) false false (50000000 * 100)

/- Trade finance loan to the Central Bank on 1 March 2026, notified on 15 May 2026 (in time)
    or on 2 June 2026 (late). -/
#guard !sovereignLoanProhibited { date := ⟨2026, 3, 1⟩, tradeFinance := true,
                                  notifiedOn := some ⟨2026, 5, 15⟩ }
#guard sovereignLoanProhibited { date := ⟨2026, 3, 1⟩, tradeFinance := true,
                                 notifiedOn := some ⟨2026, 6, 2⟩ }
#guard cbrFirstReport = ⟨2023, 3, 12⟩

/- Windfall: net profits of EUR 1 000 000 000 give a contribution of EUR 997 000 000; up to
    EUR 99 700 000 may be retained. -/
#guard contribution (1000000000 * 100) = 997000000 * 100
#guard maxRetention (997000000 * 100) 0 = 99700000 * 100
#guard transferred (1000000000 * 100) (99700000 * 100) = 897300000 * 100
#guard csdCovered (1000001 * 100)
#guard !csdCovered (1000000 * 100)
#guard retentionReview ⟨2024, 7, 1⟩ = ⟨2029, 7, 1⟩

/-- Deposits: a Russian resident holds EUR 90 000 and deposits EUR 20 000 more. -/
def resident : Client := { russianNational := true, residentInRussia := true }
#guard depositProhibited resident (90000 * 100) (20000 * 100) none none none
#guard !depositProhibited resident (90000 * 100) (10000 * 100) none none none
/- With an Italian residence permit: exempt (Art. 5b(3)). -/
#guard !depositProhibited { resident with eeaSwissPermit := true } (90000 * 100) (20000 * 100)
  none none none
/- A Cypriot company 60 % owned by Russian residents. -/
#guard depositProhibited { russianOwnershipBp := 6000 } (200000 * 100) 0 none none none
#guard !depositProhibited { russianOwnershipBp := 5000 } (200000 * 100) 0 none none none
/- Art. 5c(1)(d): extraordinary expenses, notified 1 December, authorised 10 December (too
    early) or 16 December (two weeks later). -/
#guard depositProhibited resident (200000 * 100) 0 (some .extraordinary)
  (some ⟨2026, 12, 10⟩) (some ⟨2026, 12, 1⟩)
#guard !depositProhibited resident (200000 * 100) 0 (some .extraordinary)
  (some ⟨2026, 12, 16⟩) (some ⟨2026, 12, 1⟩)
#guard !depositProhibited resident (200000 * 100) 0 (some .basicNeeds)
  (some ⟨2026, 12, 10⟩) none

/- Art. 5b(2a): a Russian director of a Union crypto exchange (not custody): prohibited from
    25 August 2026. -/
#guard !cryptoGovernanceProhibited false ⟨2026, 8, 24⟩
#guard cryptoGovernanceProhibited false ⟨2026, 8, 25⟩
#guard cryptoGovernanceProhibited true ⟨2024, 1, 18⟩

/- Art. 5f: euro bonds issued in 2021 may be sold; issued in 2023, not. -/
#guard !securitiesSaleProhibited resident ⟨2021, 6, 1⟩ true
#guard securitiesSaleProhibited resident ⟨2023, 6, 1⟩ true
#guard !securitiesSaleProhibited resident ⟨2023, 6, 1⟩ false
#guard depositListDue false 4 = ⟨2026, 5, 27⟩

/- Art. 5r: a German GmbH 45 % owned by a Russian national sent EUR 150 000 abroad in the
    third quarter of 2026; report by 14 October 2026. -/
#guard transferReportRequired 4500 (150000 * 100) ⟨2026, 9, 30⟩
#guard !transferReportRequired 4000 (150000 * 100) ⟨2026, 9, 30⟩
#guard transferReportDeadline [] ⟨2026, 9, 30⟩ = (⟨2026, 10, 14⟩ : Date).toDays

/-! ## Services -/

#guard serviceProhibited .accounting today .none false
#guard serviceProhibited .ai today .none false
#guard !serviceProhibited .ai ⟨2025, 11, 24⟩ .none false
#guard serviceProhibited .managedSecurity today .none false
/- Art. 5n(6): legal services to enforce a Member State award: free. -/
#guard !serviceProhibited .legal today .memberStateProceedings false
/- Art. 5n(9b): open-source AI access needs an authorisation. -/
#guard serviceProhibited .ai today .openSource false
#guard !serviceProhibited .ai today .openSource true
/- Art. 12b(2a): divestment services, authorised, until 31 December 2027. -/
#guard !serviceProhibited .accounting today .divestment true
#guard serviceProhibited .accounting ⟨2028, 1, 3⟩ .divestment true
#guard tourismWindDown ⟨2025, 9, 1⟩ ⟨2025, 12, 20⟩
#guard !tourismWindDown ⟨2025, 11, 1⟩ ⟨2025, 12, 20⟩

/-! ## Media -/

#guard !broadcastProhibited .ir2025_701 ⟨2025, 4, 8⟩
#guard broadcastProhibited .ir2025_701 ⟨2025, 4, 9⟩
#guard broadcastProhibited .ir2023_180 today
#guard MirrorCriteria.isMirror { identicalContent := true, userRedirection := true }

/-! ## Duties -/

/-- Art. 12g: Annex XL items sold to a Turkish distributor in 2026: clause required; to a
    Japanese one (Annex VIII): not; a legacy contract of 2023 executed in 2024: not. -/
def turkishSale : ClauseContract := { goods := .chpi, concluded := ⟨2026, 2, 1⟩,
                                      executed := ⟨2026, 3, 1⟩ }
#guard noRussiaClauseRequired turkishSale
#guard !noRussiaClauseRequired { turkishSale with partnerCountry := true }
#guard !noRussiaClauseRequired { turkishSale with concluded := ⟨2023, 11, 1⟩,
                                                  executed := ⟨2024, 6, 1⟩ }
#guard noRussiaClauseRequired { turkishSale with concluded := ⟨2023, 11, 1⟩,
                                                 executed := ⟨2025, 2, 1⟩ }
#guard !noRussiaClauseRequired { turkishSale with publicContract := true }
#guard ipClauseRequired ⟨2025, 1, 1⟩ ⟨2025, 2, 1⟩ none
#guard !ipClauseRequired ⟨2024, 5, 1⟩ ⟨2025, 2, 1⟩ none
#guard dueDiligenceRequired false true false ⟨2025, 6, 1⟩
#guard !dueDiligenceRequired true false true today
#guard informationDeadline [] today = (⟨2026, 12, 25⟩ : Date).toDays

/-! ## Claims, circumvention -/

#guard claimSatisfiable .russian true true today
#guard !claimSatisfiable .russian true true ⟨2028, 1, 2⟩
#guard !claimSatisfiable .thirdCountrySeller true true today
#guard claimSatisfiable .russian false false today
#guard circumvents { objectOrEffect := true, acceptsPossibility := true }
#guard !liable false false

/-! ## Implementing Regulation 2024/1673 -/

/- H1 2026 report: 25 July 2026 is a Saturday, so the first working day after it is Monday
    27 July 2026; H2 2026: first working day after Thursday 25 March 2027 is Friday 26 March. -/
#guard interimReportDue [] 2026 true = (⟨2026, 7, 27⟩ : Date).toDays
#guard interimReportDue [] 2026 false = (⟨2027, 3, 26⟩ : Date).toDays
/- First report: Friday 19 July 2024, so Monday 22 July 2024. -/
#guard firstInterimReportDue [] = (⟨2024, 7, 22⟩ : Date).toDays
/- Q3 2026 forecast: after Sunday 25 October 2026, Monday 26 October. -/
#guard forecastDue [] 2026 3 = (⟨2026, 10, 26⟩ : Date).toDays
#guard auditedStatementsDue 2026 = ⟨2027, 5, 31⟩
/- Call on Friday 11 December 2026: payment by Friday 18 December. -/
#guard paymentDue [] today = (⟨2026, 12, 18⟩ : Date).toDays
/- Reconciliation: EUR 100 paid in excess is deducted from a EUR 60 payment: zero. -/
#guard nextPaymentAfterReconciliation 6000 10000 20000 = 0
#guard nextPaymentAfterReconciliation 6000 30000 20000 = 16000

end EuLaw.Sanctions.Russia833.Tests
