import EuLawLean.Digital.OpenInternet

/-!
# Tests for Regulation (EU) 2015/2120 (open internet access, intra-EU communications)

Dates are those of the Regulation as consolidated on 15 May 2024. The zero tariff cases follow
the facts of the judgments of the Court of Justice cited in the module; other providers, prices
and speeds are illustrative round figures. Holiday lists are empty unless stated (weekends
only).
-/

namespace EuLaw.Digital.OpenInternetTests

open EuLaw.Time EuLaw.Digital.OpenInternet

/-! ## Timeline (Arts. 6, 9, 10) -/

#guard entryIntoForce = ⟨2015, 11, 29⟩
#guard penaltyNotificationDeadline .art4 = ⟨2016, 4, 30⟩
#guard penaltyNotificationDeadline .art5a = ⟨2019, 5, 15⟩
-- Art. 9: reviews in 2019, 2023, 2027; the next one after December 2026 is due 30 April 2027.
#guard reviewDeadline 1 = ⟨2023, 4, 30⟩
#guard reviewDeadline 2 = ⟨2027, 4, 30⟩
-- Art. 10(3): a national scheme in place since 2014 could be kept in 2016, not in 2017.
#guard !art3Binds ⟨2016, 6, 1⟩ (some ⟨2014, 1, 1⟩)
#guard art3Binds ⟨2017, 1, 1⟩ (some ⟨2014, 1, 1⟩)
-- A measure introduced after 29 November 2015 had no grace period.
#guard art3Binds ⟨2016, 6, 1⟩ (some ⟨2016, 1, 1⟩)
-- Before 30 April 2016 Art. 3 did not apply yet.
#guard !art3Binds ⟨2016, 4, 29⟩ none
#guard art3Binds ⟨2016, 4, 30⟩ none

/-! ## Art. 2: definitions -/

def callToSpain : Communication := { termination := .otherMemberState }
def smsHome : Communication := { termination := .sameMemberState, kind := .sms }
def callToUS : Communication := { termination := .thirdCountry }
-- A bundle of intra-EU minutes not charged on actual consumption.
def bundledCall : Communication := { termination := .otherMemberState, chargedOnConsumption := false }

#guard isRegulatedIntraEU callToSpain
#guard isDomestic smsHome && !isIntraEU smsHome
#guard !isIntraEU callToUS && !isDomestic callToUS
#guard isIntraEU bundledCall && !isRegulatedIntraEU bundledCall

/-! ## Art. 3(3): traffic management -/

-- Reasonable traffic management: real-time traffic prioritised on objective QoS requirements.
def voipPriority : TrafficMeasure :=
  { kind := .categoryDifferentiation, transparent := true, nonDiscriminatory := true,
    proportionate := true, objectiveQoS := true }
#guard reasonable voipPriority && lawful voipPriority
-- The same measure kept longer than necessary is no longer reasonable.
def voipPriorityForever : TrafficMeasure := { voipPriority with longerThanNecessary := true }
#guard !lawful voipPriorityForever
-- Deep packet inspection of the specific content is not reasonable.
def voipPriorityDpi : TrafficMeasure := { voipPriority with monitorsSpecificContent := true }
#guard !lawful voipPriorityDpi

-- Blocking a website on a court order (point (a)).
def courtBlock : TrafficMeasure :=
  { kind := .beyondReasonable, legalSource := some .implementingMeasureOrOrder, necessary := true,
    onlyAsLongAsNecessary := true }
#guard lawful courtBlock
-- Blocking at a right holder's request, without an order: not a legal obligation.
def privateBlock : TrafficMeasure := { courtBlock with legalSource := some .privateArrangement }
#guard !lawful privateBlock
-- Blocking under national law contrary to Union law.
def badLawBlock : TrafficMeasure :=
  { courtBlock with legalSource := some .nonCompliantNationalLegislation }
#guard !lawful badLawBlock

-- Blocking a botnet's command server (point (b)).
def botnetBlock : TrafficMeasure :=
  { kind := .beyondReasonable, securityThreat := true, necessary := true,
    onlyAsLongAsNecessary := true }
#guard lawful botnetBlock
-- The same block kept after the threat has gone.
def botnetBlockKept : TrafficMeasure := { botnetBlock with onlyAsLongAsNecessary := false }
#guard !lawful botnetBlockKept

-- Throttling during exceptional congestion, equivalent categories treated equally (point (c)).
def congestionThrottle : TrafficMeasure :=
  { kind := .beyondReasonable, congestion := some .exceptionalOrTemporary,
    equivalentCategoriesEqual := true, necessary := true, onlyAsLongAsNecessary := true }
#guard lawful congestionThrottle
-- Throttling only one video platform during the same congestion.
def congestionOnePlatform : TrafficMeasure :=
  { congestionThrottle with equivalentCategoriesEqual := false }
#guard !lawful congestionOnePlatform
-- Throttling to manage permanent under-capacity.
def permanentThrottle : TrafficMeasure := { congestionThrottle with congestion := some .other }
#guard !lawful permanentThrottle
-- Peer-to-peer traffic slowed down for commercial reasons, agreed in the contract.
def p2pThrottle : TrafficMeasure :=
  { kind := .beyondReasonable, commercial := true, transparent := true, agreedWithEndUser := true }
#guard !lawful p2pThrottle
-- Equal treatment is always lawful.
#guard lawful { kind := .equalTreatment }

/-! ## Zero tariff case law (Art. 3(3)) -/

-- C-807/18 and C-39/19 ('My Chat', 'MyMusic'): other applications throttled after 1 GB.
#guard !lawful (zeroTariffMeasure (some .throttlingOtherApps))
-- C-854/19: limitation when roaming; C-5/20: tethering; C-34/20: video bandwidth.
#guard !lawful (zeroTariffMeasure (some .roaming))
#guard !lawful (zeroTariffMeasure (some .tethering))
#guard !lawful (zeroTariffMeasure (some .videoBandwidth))
-- The zero tariff option itself.
#guard !lawful (zeroTariffMeasure none)
-- Telenor: an offer with an unlawful measure breaches Art. 3 even if rights are not limited.
def myChat : Offer := { limitsEndUserRights := false, measures := [zeroTariffMeasure (some .throttlingOtherApps)] }
#guard !art3Compliant myChat
def cleanOffer : Offer := { limitsEndUserRights := false, measures := [voipPriority] }
#guard art3Compliant cleanOffer

/-! ## Art. 3(5): specialised services -/

-- IPTV with guaranteed quality on a network with spare capacity.
def iptv : SpecialisedService := { optimisationNecessary := true, capacitySufficient := true }
#guard specialisedServiceLawful iptv
-- The same, marketed as a substitute for internet access.
def iptvSubstitute : SpecialisedService := { iptv with usableAsReplacement := true }
#guard !specialisedServiceLawful iptvSubstitute
-- A "fast lane" for ordinary web browsing: optimisation not necessary for a quality level.
def fastLane : SpecialisedService := { optimisationNecessary := false, capacitySufficient := true }
#guard !specialisedServiceLawful fastLane

/-! ## Art. 4: transparency -/

def fixedSpeeds : SpeedFigures :=
  { minimum := some 50000, normallyAvailable := some 80000, maximum := some 100000,
    advertised := some 100000 }
def mobileSpeeds : SpeedFigures := { estimatedMaximum := some 150000, advertised := some 150000 }

def fixedContract : ContractInfo :=
  { network := .fixed, trafficManagementImpact := true, volumeSpeedImpact := true,
    specialisedServicesImpact := false, download := fixedSpeeds, upload := fixedSpeeds,
    deviationImpact := true, remedies := true, published := true, complaintsProcedure := true }
#guard art4Compliant false fixedContract
-- Point (c) is needed once the end-user subscribes to a specialised service.
#guard !art4Compliant true fixedContract
-- A fixed contract stating only mobile-style figures is incomplete.
def fixedWithMobileFigures : ContractInfo :=
  { fixedContract with download := mobileSpeeds, upload := mobileSpeeds }
#guard !art4Compliant false fixedWithMobileFigures
-- Mobile: estimated maximum and advertised speed suffice.
def mobileContract : ContractInfo :=
  { fixedContract with network := .mobile, download := mobileSpeeds, upload := mobileSpeeds }
#guard art4Compliant false mobileContract

-- Art. 4(4): advertised 100 Mbit/s, measured 60 Mbit/s: shortfall 40 %.
#guard shortfallBp 100000 60000 = 4000
#guard significantUnder 2500 100000 60000
#guard !significantUnder 2500 100000 90000
def slowLine : Discrepancy :=
  { significant := true, continuousOrRecurring := true, certifiedMonitoring := true,
    contractDate := ⟨2020, 3, 1⟩ }
#guard deemedNonConformity slowLine
-- A contract of 2014 never renewed; and a one-off dip.
def oldContract : Discrepancy := { slowLine with contractDate := ⟨2014, 6, 1⟩ }
#guard !deemedNonConformity oldContract
def oneOffDip : Discrepancy := { slowLine with continuousOrRecurring := false }
#guard !deemedNonConformity oneOffDip
-- Measured with an uncertified speed-test application.
def uncertified : Discrepancy := { slowLine with certifiedMonitoring := false }
#guard !deemedNonConformity uncertified

/-! ## Art. 5(2): requests for information -/

def onTime : InfoRequest := { deadline := ⟨2026, 3, 31⟩, answeredOn := some ⟨2026, 3, 30⟩, includesJustifications := true }
#guard art5_2Complied onTime
def late : InfoRequest := { onTime with answeredOn := some ⟨2026, 4, 1⟩ }
#guard !art5_2Complied late

/-! ## Art. 5a: intra-EU communications -/

-- EUR 0,19 per minute and EUR 0,06 per SMS.
#guard cap .call = some 1900 && cap .sms = some 600 && cap .other = none
#guard !art5aInForce ⟨2019, 5, 14⟩ && art5aInForce ⟨2019, 5, 15⟩
#guard art5aInForce ⟨2032, 6, 30⟩ && !art5aInForce ⟨2032, 7, 1⟩
-- Gross price 0,2261 at 19 % VAT is 0,19 excluding VAT.
#guard exVat 2261 1900 = 1900

def call2026 (price : Nat) : Pricing := { date := ⟨2026, 3, 2⟩, priceExVat := price, domesticPriceExVat := 500 }
#guard art5aCompliant callToSpain (call2026 1900)
#guard !art5aCompliant callToSpain (call2026 1901)
-- A call to the United States is not capped.
#guard art5aCompliant callToUS (call2026 9900)
-- SMS: EUR 0,07 is too much.
def sms2026 : Pricing := { date := ⟨2026, 3, 2⟩, priceExVat := 700, domesticPriceExVat := 100 }
def smsToItaly : Communication := { termination := .otherMemberState, kind := .sms }
#guard !art5aCompliant smsToItaly sms2026
-- An alternative international tariff expressly chosen (Art. 5a(2)).
def chosenTariff : Pricing := { call2026 2500 with alternativeTariffChosen := true }
#guard art5aCompliant callToSpain chosenTariff
-- Art. 5a(8): a provider with a domestic price of EUR 0,25 per minute that opted in to equal
-- pricing is exempt from the cap in 2026, not in 2024.
def equal2026 : Pricing := { date := ⟨2026, 3, 2⟩, priceExVat := 2500, domesticPriceExVat := 2500, voluntaryEqualPricing := true }
#guard art5aCompliant callToSpain equal2026
def equal2024 : Pricing := { equal2026 with date := ⟨2024, 6, 3⟩ }
#guard !art5aCompliant callToSpain equal2024
-- Art. 5a(6): derogation granted on 1 March 2026 allowing EUR 0,22 per minute.
def derog : Derogation := { grantedOn := ⟨2026, 3, 1⟩, callMax := 2200, smsMax := 600 }
def derogated (d : Date) : Pricing := { date := d, priceExVat := 2200, domesticPriceExVat := 1000, derogation := some derog }
#guard art5aCompliant callToSpain (derogated ⟨2026, 9, 1⟩)
#guard art5aCompliant callToSpain (derogated ⟨2027, 3, 1⟩)
#guard !art5aCompliant callToSpain (derogated ⟨2027, 3, 2⟩)
-- Art. 5a(7): from 2029, once the technical rules are adopted, intra-EU must equal domestic.
def p2029 : Pricing := { date := ⟨2029, 2, 1⟩, priceExVat := 1500, domesticPriceExVat := 1000, technicalRulesAdopted := true }
#guard !art5aCompliant callToSpain p2029
def p2029NoRules : Pricing := { p2029 with technicalRulesAdopted := false }
#guard art5aCompliant callToSpain p2029NoRules
-- Even a bundle not charged on consumption must then be priced like domestic communications.
#guard !art5aCompliant bundledCall p2029
-- After expiry nothing applies.
def p2033 : Pricing := { date := ⟨2033, 1, 3⟩, priceExVat := 5000, domesticPriceExVat := 1000 }
#guard art5aCompliant callToSpain p2033

-- Art. 5a(3): the two months ended on Monday 15 July 2019.
#guard Date.ofDays choiceDeadline = ⟨2019, 7, 15⟩
#guard !automaticallyCapped true (some ⟨2019, 6, 20⟩)
#guard automaticallyCapped true (some ⟨2019, 7, 16⟩)
#guard automaticallyCapped true none
#guard !automaticallyCapped false none

-- Art. 5a(4): request received on Friday 6 March 2026, switch due Monday 9 March 2026.
#guard Date.ofDays (switchDeadline [] ⟨2026, 3, 6⟩) = ⟨2026, 3, 9⟩
#guard switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ 0 false
#guard !switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 10⟩ 0 false
#guard !switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ 500 false

-- Art. 5a(5): Swedish krona, illustrative average rate of SEK 11,0000 per euro.
#guard averageRate 109000 110000 111000 = 110000
-- EUR 0,19 is SEK 2,09 (in 1/10000 of a krona, per minute).
#guard capInCurrency 1900 110000 = 20900
-- The 2026 rates apply from 15 May 2026; before, the 2025 rates.
#guard rateYear ⟨2026, 5, 14⟩ = 2025
#guard rateYear ⟨2026, 5, 15⟩ = 2026

end EuLaw.Digital.OpenInternetTests
