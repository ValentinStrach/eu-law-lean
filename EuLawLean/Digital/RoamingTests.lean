import EuLawLean.Digital.Roaming

/-!
# Tests for Regulation (EU) 2022/612 (roaming)

Dates and caps are those of the Regulation as adopted (Arts. 9 to 11, 21 and 24) and of
Implementing Regulation 2016/2286 (fair use). Tariff plans, traffic, prices and exchange rates
are illustrative; the mobile termination rate (2 mills per minute) is an illustrative parameter.
Holiday lists are empty (weekends only). 2 March 2026 is a Monday.
-/

namespace EuLaw.Digital.RoamingTests

open EuLaw.Time EuLaw.Digital.Roaming

/-! ## Timeline (Arts. 1(4), 3(8), 16, 21, 24) -/

#guard entryIntoForce = ⟨2022, 7, 1⟩
#guard !inForce ⟨2022, 6, 30⟩
#guard inForce ⟨2022, 7, 1⟩
#guard inForce ⟨2032, 6, 30⟩
#guard !inForce ⟨2032, 7, 1⟩
#guard databaseInfoFrom = ⟨2023, 6, 1⟩
#guard berecDatabasesDue = ⟨2022, 12, 31⟩
#guard firstReportDue = ⟨2025, 6, 30⟩
#guard interimReportDue = ⟨2027, 6, 30⟩
#guard secondReportDue = ⟨2029, 6, 30⟩
-- Art. 1(4): rates of 2022 until 14 May 2023, of 2023 from 15 May 2023.
#guard rateYear ⟨2022, 7, 1⟩ = 2022
#guard rateYear ⟨2023, 5, 14⟩ = 2022
#guard rateYear ⟨2023, 5, 15⟩ = 2023
-- EUR 1.00 per GB at an average of 11.30 SEK per euro: SEK 11.300 per GB.
#guard capInCurrency 1000 112000 113000 114000 = 11300

/-! ## Maximum wholesale charges (Arts. 9 to 11) -/

#guard wholesaleCap .voice ⟨2022, 6, 30⟩ = none
#guard wholesaleCap .voice ⟨2022, 7, 1⟩ = some 22
#guard wholesaleCap .voice ⟨2024, 12, 31⟩ = some 22
#guard wholesaleCap .voice ⟨2025, 1, 1⟩ = some 19
#guard wholesaleCap .voice ⟨2032, 6, 30⟩ = some 19
#guard wholesaleCap .voice ⟨2032, 7, 1⟩ = none
#guard wholesaleCap .sms ⟨2024, 12, 31⟩ = some 4
#guard wholesaleCap .sms ⟨2025, 1, 1⟩ = some 3
#guard wholesaleCap .data ⟨2022, 7, 1⟩ = some 2000
#guard wholesaleCap .data ⟨2023, 1, 1⟩ = some 1800
#guard wholesaleCap .data ⟨2024, 6, 15⟩ = some 1550
#guard wholesaleCap .data ⟨2025, 6, 15⟩ = some 1300
#guard wholesaleCap .data ⟨2026, 12, 11⟩ = some 1100
#guard wholesaleCap .data ⟨2027, 1, 1⟩ = some 1000
#guard wholesaleCap .data ⟨2032, 6, 30⟩ = some 1000

-- Art. 11(3): 100,000 GB (10^11 kB) for EUR 110,000 in 2026 is exactly at the cap.
def dataAtCap : WholesaleTraffic := ⟨110000000, 100000000000⟩
def dataAboveCap : WholesaleTraffic := ⟨110001000, 100000000000⟩
#guard averageWithinCap .data 1100 dataAtCap
#guard !averageWithinCap .data 1100 dataAboveCap
#guard wholesaleCompliant .data ⟨2026, 1, 1⟩ false dataAtCap
#guard !wholesaleCompliant .data ⟨2026, 1, 1⟩ false dataAboveCap
-- The same average was within the 2025 cap (EUR 1.30).
#guard wholesaleCompliant .data ⟨2025, 1, 1⟩ false dataAboveCap
-- Art. 3(4): explicit agreement of both parties that the cap does not apply.
#guard wholesaleCompliant .data ⟨2026, 1, 1⟩ true dataAboveCap
-- Art. 9(3): 1,000,000 billed minutes for EUR 19,000 in 2025.
def voice2025 : WholesaleTraffic := ⟨19000000, 60000000⟩
#guard wholesaleCompliant .voice ⟨2025, 1, 1⟩ false voice2025
#guard !wholesaleCompliant .voice ⟨2025, 1, 1⟩ false ⟨19000001, 60000000⟩
-- Art. 10(3): 1,000,000 SMS for EUR 3,500 in 2026 is above EUR 0.003.
#guard !wholesaleCompliant .sms ⟨2026, 1, 1⟩ false ⟨3500000, 1000000⟩
#guard wholesaleCompliant .sms ⟨2024, 1, 1⟩ false ⟨3500000, 1000000⟩
-- Art. 9(3): initial minimum charging period.
#guard billedSeconds 30 12 = 30
#guard billedSeconds 30 45 = 45
#guard minimumPeriodAllowed 30
#guard !minimumPeriodAllowed 60
-- Arts. 9(2), 10(2), 11(2): averaging periods.
#guard averagingPeriodEnd .data ⟨2022, 7, 1⟩ = ⟨2023, 1, 1⟩
#guard averagingPeriodEnd .voice ⟨2023, 3, 1⟩ = ⟨2024, 3, 1⟩
#guard averagingPeriodEnd .voice ⟨2024, 6, 1⟩ = ⟨2025, 1, 1⟩
#guard averagingPeriodEnd .voice ⟨2025, 6, 1⟩ = ⟨2026, 6, 1⟩
#guard averagingPeriodEnd .data ⟨2027, 6, 1⟩ = ⟨2028, 6, 1⟩
#guard averagingPeriodEnd .data ⟨2031, 9, 1⟩ = ⟨2032, 7, 1⟩
-- Arts. 10(4) and 12.
#guard smsTerminationChargeAllowed 0
#guard !smsTerminationChargeAllowed 1
#guard !emergencyWholesaleChargeAllowed 5

/-! ## Wholesale access (Art. 3) -/

#guard !RefusalGround.commercial.lawful
#guard RefusalGround.networkIntegrity.lawful
-- Request received on Monday 2 March 2026: draft agreement by Thursday 2 April 2026.
#guard draftAgreementDue [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 2⟩ : Date).toDays
-- Agreement concluded on Friday 10 April 2026: access by Friday 10 July 2026.
#guard accessDue [] ⟨2026, 4, 10⟩ = (⟨2026, 7, 10⟩ : Date).toDays
-- Art. 3(7): two months end on Saturday 2 May 2026, so Monday 4 May 2026.
#guard componentsResponseDue [] ⟨2026, 3, 2⟩ = (⟨2026, 5, 4⟩ : Date).toDays
#guard terminationDecisionDue [] ⟨2026, 3, 2⟩ = (⟨2026, 6, 2⟩ : Date).toDays
#guard berecOpinionDue [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 2⟩ : Date).toDays
#guard (Termination.mk true true true true).lawful
#guard !(Termination.mk true true true false).lawful
#guard !(Termination.mk true false true true).lawful

/-! ## Retail charges (Arts. 4, 5, 6, 8) -/

-- Data beyond fair use in 2026, per GB: domestic price 0, surcharge at most EUR 1.10.
def dataBeyond (roaming : Nat) : RetailCharge :=
  { service := .data, date := ⟨2026, 8, 1⟩, domesticPrice := 0, roamingPrice := roaming,
    beyondFairUse := true, sustainabilitySurcharge := none, alternativeTariff := false,
    generalCharge := 0 }
#guard retailCompliant 2 (dataBeyond 1100)
#guard !retailCompliant 2 (dataBeyond 1200)
-- Within fair use: no surcharge at all, unless authorised under Art. 6.
def dataWithin : RetailCharge := { dataBeyond 100 with beyondFairUse := false }
def dataWithinArt6 : RetailCharge :=
  { dataBeyond 100 with beyondFairUse := false, sustainabilitySurcharge := some 150 }
#guard !retailCompliant 2 dataWithin
#guard retailCompliant 2 dataWithinArt6
#guard retailCompliant 2 { dataWithin with roamingPrice := 0 }
-- Art. 4(1): no general charge for use abroad.
#guard !retailCompliant 2 { dataBeyond 0 with generalCharge := 1000 }
-- Art. 8(2): an alternative tariff deliberately chosen.
#guard retailCompliant 2 { dataBeyond 5000 with alternativeTariff := true }
-- Outside the period of application.
#guard retailCompliant 2 { dataBeyond 5000 with date := ⟨2032, 7, 1⟩ }
-- Calls made beyond fair use: EUR 0.022 in 2024, EUR 0.019 in 2025 (domestic 50 mills).
def callMade (d : Date) (roaming : Nat) : RetailCharge :=
  { service := .callMade, date := d, domesticPrice := 50, roamingPrice := roaming,
    beyondFairUse := true, sustainabilitySurcharge := none, alternativeTariff := false,
    generalCharge := 0 }
#guard retailCompliant 2 (callMade ⟨2024, 7, 1⟩ 72)
#guard !retailCompliant 2 (callMade ⟨2024, 7, 1⟩ 73)
#guard !retailCompliant 2 (callMade ⟨2025, 7, 1⟩ 72)
#guard retailCompliant 2 (callMade ⟨2025, 7, 1⟩ 69)
-- Calls received: bounded by the termination rate (illustrative 2 mills).
#guard retailCompliant 2 { callMade ⟨2026, 7, 1⟩ 52 with service := .callReceived }
#guard !retailCompliant 2 { callMade ⟨2026, 7, 1⟩ 53 with service := .callReceived }
-- SMS received: never a surcharge, even beyond fair use or with an Art. 6 authorisation.
#guard !retailCompliant 2 { callMade ⟨2026, 7, 1⟩ 51 with service := .smsReceived }
def smsReceivedArt6 : RetailCharge :=
  { callMade ⟨2026, 7, 1⟩ 51 with service := .smsReceived, sustainabilitySurcharge := some 5 }
#guard !retailCompliant 2 smsReceivedArt6
#guard retailCompliant 2 { callMade ⟨2026, 7, 1⟩ 50 with service := .voicemailReceived }
-- Art. 4(2): quality.
#guard !qualityCompliant true true
#guard qualityCompliant false true

/-! ## Fair use (Art. 5; Implementing Regulation 2016/2286) -/

-- EUR 20 per month, unlimited data: at least 2 x 20 / 1.10 GB in 2026.
def unlimited20 : TariffPlan := ⟨20000, none⟩
#guard unlimited20.isOpenDataBundle 1100
#guard openBundleFloorMb 2000 20000 = 20000
#guard openBundleFloorMb 1100 20000 = 36364
#guard openBundleFloorMb 1000 20000 = 40000
#guard fairUseDataCompliant 1100 unlimited20 36364
#guard !fairUseDataCompliant 1100 unlimited20 36363
-- Counterexample: the allowance enough in 2026 is too low in 2027 (cap EUR 1.00).
#guard !fairUseDataCompliant 1000 unlimited20 36364
-- EUR 10 for 5 GB: unit price EUR 2 per GB, not an open data bundle; whole volume due.
def small10 : TariffPlan := ⟨10000, some 5000⟩
#guard !small10.isOpenDataBundle 1100
#guard fairUseDataCompliant 1100 small10 5000
#guard !fairUseDataCompliant 1100 small10 4999
-- EUR 15 for 100 GB: open data bundle, floor 27,273 MB.
def big15 : TariffPlan := ⟨15000, some 100000⟩
#guard big15.isOpenDataBundle 1100
#guard fairUseDataCompliant 1100 big15 27273
#guard !fairUseDataCompliant 1100 big15 27272
-- EUR 15 for 20 GB: open, but the domestic volume is below the floor and suffices.
def mid15 : TariffPlan := ⟨15000, some 20000⟩
#guard mid15.isOpenDataBundle 1100
#guard fairUseDataCompliant 1100 mid15 20000
#guard !fairUseDataCompliant 1100 mid15 19999
-- Pre-paid: EUR 5 of credit left at EUR 1.10 per GB.
#guard prepaidFloorMet 1100 5000 4546
#guard !prepaidFloorMet 1100 5000 4545
-- Art. 4(4): four months observed, mostly abroad.
def abroad : Observation := ⟨4, 40, 80, 10, 50⟩
#guard mayAlert abroad false
#guard !mayAlert { abroad with domesticDays := 81 } false
#guard !mayAlert { abroad with domesticUse := 51 } false
#guard !mayAlert { abroad with months := 3 } false
#guard mayAlert { abroad with months := 3 } true
-- Art. 5(4): alert on Monday 2 March 2026; the provider may begin on Tuesday 17 March 2026,
-- for use after 2 March 2026.
#guard surchargeMayStart [] ⟨2026, 3, 2⟩ = (⟨2026, 3, 17⟩ : Date).toDays
#guard chargeableAfterAlert ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩
#guard !chargeableAfterAlert ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩

/-! ## Sustainability mechanism (Art. 6) -/

#guard (SustainabilityCase.mk 1000 800 200).authorisable
#guard !(SustainabilityCase.mk 1000 800 201).authorisable
#guard !(SustainabilityCase.mk 1000 1000 0).authorisable
-- Application received on Monday 2 March 2026.
#guard authorisationDue [] ⟨2026, 3, 2⟩ = (⟨2026, 4, 2⟩ : Date).toDays
#guard finalDecisionDue [] ⟨2026, 3, 2⟩ = (⟨2026, 6, 2⟩ : Date).toDays
#guard decisionInTime [] ⟨2026, 3, 2⟩ false (⟨2026, 4, 2⟩ : Date).toDays
#guard !decisionInTime [] ⟨2026, 3, 2⟩ false (⟨2026, 4, 3⟩ : Date).toDays
#guard decisionInTime [] ⟨2026, 3, 2⟩ true (⟨2026, 6, 2⟩ : Date).toDays
#guard nextUpdateDue ⟨2026, 3, 2⟩ = ⟨2027, 3, 2⟩

/-! ## Switching (Art. 8(2)) -/

-- Request received on Friday 6 March 2026: switch by Monday 9 March 2026.
#guard switchDue [] ⟨2026, 3, 6⟩ = (⟨2026, 3, 9⟩ : Date).toDays
#guard switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ 0 false
#guard !switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 10⟩ 0 false
#guard !switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ 100 false
#guard !switchCompliant [] ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ 0 true
#guard minimumPeriodOk 2
#guard !minimumPeriodOk 3
#guard switchDueWithMinimum [] ⟨2026, 3, 6⟩ ⟨2026, 2, 1⟩ 2 = (⟨2026, 4, 1⟩ : Date).toDays

/-! ## Transparency and emergency information (Arts. 13 to 15) -/

def inSpain : Entry :=
  { location := .otherMemberState, date := ⟨2026, 7, 15⟩, optedOutPricing := false,
    optedOutVas := false, smsCapable := true, m2m := false, publicWarningApp := true }
#guard pricingMessageRequired inSpain
#guard pricingMessageCoversFairUse inSpain
#guard vasMessageRequired inSpain
#guard vasDatabaseInfoRequired inSpain
#guard dataMessageRequired inSpain
#guard emergencyMessageRequired inSpain
#guard alternativeMeansInfoRequired inSpain
#guard publicWarningInfoRequired inSpain
-- Before 1 June 2023 (Art. 24, second paragraph).
def earlyTrip : Entry := { inSpain with date := ⟨2023, 5, 31⟩ }
#guard vasMessageRequired earlyTrip
#guard !vasDatabaseInfoRequired earlyTrip
#guard emergencyMessageRequired earlyTrip
#guard !alternativeMeansInfoRequired earlyTrip
-- Outside the Union: pricing without fair use information; no Art. 15 message.
def inUSA : Entry := { inSpain with location := .thirdCountry }
#guard pricingMessageRequired inUSA
#guard !pricingMessageCoversFairUse inUSA
#guard !vasMessageRequired inUSA
#guard !emergencyMessageRequired inUSA
#guard dataMessageRequired inUSA
-- Opt-out of pricing messages does not remove the emergency message.
def optedOut : Entry := { inSpain with optedOutPricing := true }
#guard !pricingMessageRequired optedOut
#guard emergencyMessageRequired optedOut
-- On board a ship (non-terrestrial network).
#guard pricingMessageRequired { inSpain with location := .nonTerrestrial }
#guard !emergencyMessageRequired { inSpain with location := .nonTerrestrial }
-- At home, nothing; machine-to-machine, no data message; no SMS support, no Art. 13 message.
#guard !pricingMessageRequired { inSpain with location := .home }
#guard !dataMessageRequired { inSpain with m2m := true }
#guard !pricingMessageRequired { inSpain with smsCapable := false }

/-! ## Bill shock (Art. 14(4), (5), (8)) -/

#guard defaultLimitOk 50000
#guard !defaultLimitOk 50001
#guard eightyPercentAlert 50000 40000
#guard !eightyPercentAlert 50000 39999
#guard mustStop 50000 49900 200 false
#guard !mustStop 50000 49900 200 true
#guard !mustStop 50000 49800 200 false
#guard additionalNotification true 100001
#guard !additionalNotification true 100000
#guard !additionalNotification false 200000
#guard facilityApplies .otherMemberState false false false
#guard !facilityApplies .otherMemberState false true true
#guard !facilityApplies .thirdCountry false false false
#guard facilityApplies .thirdCountry false false true
#guard unavailabilitySmsRequired .thirdCountry false
#guard !unavailabilitySmsRequired .otherMemberState false
#guard limitChangeDue [] ⟨2026, 3, 6⟩ = (⟨2026, 3, 9⟩ : Date).toDays

/-! ## Repeal and correlation (Art. 23) -/

#guard correlation531 "12" = some "11"
#guard correlation531 "6b" = some "5"
#guard correlation531 "6e" = some "8"
#guard correlation531 "14" = none

end EuLaw.Digital.RoamingTests
