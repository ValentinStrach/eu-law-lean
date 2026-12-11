import EuLawLean.Trade.GSP

/-!
# Tests for Regulation (EU) No 978/2012 (GSP)

Realistic cases for Arts. 4, 5, 7, 8, 9, 12, 17 to 19, 29, 34 and 43 and Annexes VI and VII,
on the consolidated text 02012R0978-20250101.
-/

namespace EuLaw.Trade.GSP.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.GSP
open EuLaw.Customs.Duty (Duty Specific Quantity)

-- Fixtures: countries (Art. 4)

/-- Art. 4(1)(a): a country classified upper-middle income from 2019 onwards. -/
def risingCountry : Country :=
  { eligible := true, ldc := false, betterAccess := false,
    worldBank := fun y => if 2019 ≤ y then .upperMiddle else .lowerMiddle }

/-- Art. 4(1)(a): upper-middle in 2020 and 2021, lower-middle again in 2022. -/
def relapsingCountry : Country :=
  { risingCountry with
    worldBank := fun y => if y = 2020 ∨ y = 2021 then .upperMiddle else .lowerMiddle }

/-- Art. 4(2): a least-developed country with the same classification as `risingCountry`. -/
def ldcCountry : Country := { risingCountry with ldc := true }

/-- Art. 4(1)(b): a lower-middle income country with a free trade agreement. -/
def ftaCountry : Country :=
  { eligible := true, ldc := false, betterAccess := true, worldBank := fun _ => .lowerMiddle }

/-- Art. 4(3): a high-income country that initialled an agreement by 20 November 2012. -/
def initialledCountry : Country :=
  { eligible := true, ldc := false, betterAccess := false, initialledAgreement := true,
    worldBank := fun _ => .high }

-- Art. 4(1)(a): the review of 1 January 2021 looks at 2018 to 2020; 2018 was lower-middle
#guard generalEligible risingCountry ⟨2021, 1, 1⟩ == true
-- the review of 1 January 2022 looks at 2019 to 2021: three upper-middle years
#guard generalEligible risingCountry ⟨2022, 1, 1⟩ == false
-- two upper-middle years followed by a lower-middle one are not enough
#guard generalEligible relapsingCountry ⟨2022, 1, 1⟩ == true
#guard generalEligible relapsingCountry ⟨2023, 1, 1⟩ == true
-- Art. 4(2): LDCs keep the general arrangement
#guard generalEligible ldcCountry ⟨2022, 1, 1⟩ == true
-- Art. 4(1)(b): better preferential access
#guard generalEligible ftaCountry ⟨2022, 1, 1⟩ == false
-- Art. 4(3): transitional period until 21 November 2014
#guard generalEligible initialledCountry ⟨2014, 1, 1⟩ == true
#guard generalEligible initialledCountry ⟨2014, 11, 21⟩ == false

-- Art. 5(2): removal applies one year after the decision, two years after the FTA applies
#guard removalIncomeApplies ⟨2023, 2, 14⟩ == ⟨2024, 2, 14⟩
#guard removalAccessApplies ⟨2021, 9, 1⟩ == ⟨2023, 9, 1⟩

-- Fixtures: product lines (Art. 7)

/-- Annex V: a sensitive agricultural product of S-1a at 6,5 %. -/
def meatLine : Line := { gspSection := .s1a, sensitivity := .sensitive, cct := { adValorem := 650 } }

/-- Annex V: a T-shirt of S-11b (chapter 61) at 12 %. -/
def tshirt : Line := { gspSection := .s11b, sensitivity := .sensitive, cct := { adValorem := 1200 } }

/-- Annex V: a sensitive product at 4,5 %, reduced to 1 % and so suspended (Art. 34(1)). -/
def lowRateLine : Line := { gspSection := .s7a, sensitivity := .sensitive, cct := { adValorem := 450 } }

/-- Annex V: a non-sensitive chemical of S-6a at 3,7 %. -/
def chemical : Line := { gspSection := .s6a, sensitivity := .nonSensitive, cct := { adValorem := 370 } }

/-- Art. 7(1): a non-sensitive product with an agricultural component of EUR 24,20/100 kg. -/
def biscuit : Line :=
  { gspSection := .s4b, sensitivity := .nonSensitive, cct := { adValorem := 900 },
    agricultural := [⟨2420, .kg100Net⟩] }

/-- Art. 7(4): a sensitive product with a specific duty of EUR 15,40/100 kg. -/
def specificLine : Line :=
  { gspSection := .s2b, sensitivity := .sensitive, cct := { specific := [⟨1540, .kg100Net⟩] } }

/-- Art. 34(2): a specific duty of EUR 2,50/100 kg, reduced to EUR 1,75. -/
def smallSpecific : Line :=
  { gspSection := .s2b, sensitivity := .sensitive, cct := { specific := [⟨250, .kg100Net⟩] } }

/-- Art. 7(5), (6): a mixed duty of 8 % + EUR 30/100 kg, MIN EUR 10, MAX EUR 50/100 kg. -/
def mixedLine : Line :=
  { gspSection := .s4a, sensitivity := .sensitive,
    cct := { adValorem := 800, specific := [⟨3000, .kg100Net⟩], minimum := some ⟨1000, .kg100Net⟩,
             maximum := some ⟨5000, .kg100Net⟩ } }

/-- Art. 7(3): a 732/2008 rate of 5 % on a 2012 rate of 10 %, more than 3,5 points lower. -/
def legacyLine : Line :=
  { gspSection := .s16, sensitivity := .sensitive, cct := { adValorem := 1000 },
    legacy := some ⟨1000, 500⟩ }

/-- A consignment: EUR 10 000 customs value, 2 000 kg net. -/
def consignment : Quantity := { value := 1000000, grams := 2000000 }

-- Art. 7(2): 6,5 % minus 3,5 points
#guard (generalDuty meatLine false).adValorem == 300
-- Art. 7(2): textiles minus 20 %: 12 % gives 9,6 %
#guard (generalDuty tshirt false).adValorem == 960
-- Art. 34(1): 4,5 % reduced to 1 % is suspended
#guard (generalDuty lowRateLine false).adValorem == 0
-- Art. 7(1): non-sensitive, full suspension
#guard generalDuty chemical false == {}
#guard (generalDuty chemical false).amount consignment == 0
-- Art. 7(1): only the agricultural component remains: 24,20 x 20 = EUR 484
#guard (generalDuty biscuit false).amount consignment == 48400
-- Art. 7(4), 34(3): 15,40 x 0,7 = 10,78, rounded down to 10,70 per 100 kg
#guard (generalDuty specificLine false).specific == [⟨1070, .kg100Net⟩]
#guard (generalDuty specificLine false).amount consignment == 21400
-- Art. 34(2): EUR 1,75 per 100 kg is suspended
#guard (generalDuty smallSpecific false).amount consignment == 0
-- Art. 7(5), (6): ad valorem 4,5 %, specific part unchanged, MIN dropped, MAX kept
#guard (generalDuty mixedLine false).adValorem == 450
#guard (generalDuty mixedLine false).specific == [⟨3000, .kg100Net⟩]
#guard (generalDuty mixedLine false).minimum == none
#guard (generalDuty mixedLine false).maximum == some ⟨5000, .kg100Net⟩
-- Art. 7(3): the 732/2008 rate of 5 % applies instead of 6,5 %
#guard (generalDuty legacyLine false).adValorem == 500
-- Amount: 3 % of EUR 10 000
#guard (generalDuty meatLine false).amount consignment == 30000
-- Art. 8(1): a graduated section pays the full 12 %
#guard (generalDuty tshirt true).amount consignment == 120000

-- Art. 8, Annex VI: graduation
-- S-2a at 18 % exceeds 17,5 %
#guard graduated .s2a 180 1000 == true
-- S-11a at 40 % does not exceed 47,2 %; at 48 % it does
#guard graduated .s11a 400 1000 == false
#guard graduated .s11a 480 1000 == true
-- other sections: 57,0 %
#guard graduated .s16 550 1000 == false
#guard graduated .s16 580 1000 == true
-- Art. 8(3): the list applies from 1 January of the following year
#guard graduationApplies ⟨2022, 11, 15⟩ == ⟨2023, 1, 1⟩
#guard graduationDataYears 2022 == [2020, 2021, 2022]
-- Art. 8(4): imports of a country removed under Art. 4(1)(b) are not counted
#guard countedTotal [(500, false), (300, true), (200, false)] == 700

-- Annex VII: vulnerability (three-year sums per GSP section, in EUR million)

/-- Annex VII: a country concentrated on a few sections, 1 000 in all. -/
def concentratedExports : List Nat := [400, 200, 100, 80, 60, 50, 40, 30, 20, 20]

/-- Annex VII: a diversified country: twelve equal sections. -/
def diversifiedExports : List Nat := List.replicate 12 100

#guard topSevenSum concentratedExports == 930
#guard concentrated concentratedExports == true
#guard concentrated diversifiedExports == false
-- 5 % of Annex II imports: vulnerable under 9 %
#guard vulnerable importShareThreshold concentratedExports 20000 == true
-- 10 %: not vulnerable
#guard vulnerable importShareThreshold concentratedExports 10000 == false
-- 7 % passes the 9 % threshold but would have failed a 6,5 % one
#guard smallShare importShareThreshold 700 10000 == true
#guard smallShare 650 700 10000 == false

-- Art. 9, 10: GSP+

/-- Art. 9(1): an applicant fulfilling all conditions. -/
def applicant : Applicant :=
  { gspBeneficiary := true, vulnerable := true, ratifiedAll := true, seriousFailure := false,
    undertakingImplementation := true, undertakingReporting := true,
    undertakingMonitoring := true }

/-- Art. 9(1)(c)(ii): a reservation objected to by a qualified majority of Member States. -/
def badReservation : Reservation := { prohibited := false, objected := true }

/-- Art. 9(1)(c)(i): the convention process found the reservation compatible, despite
    objections. -/
def clearedReservation : Reservation :=
  { prohibited := false, processDetermination := some false, objected := true }

#guard gspPlusGranted true applicant == true
#guard gspPlusGranted false applicant == false
#guard gspPlusGranted true { applicant with reservations := [badReservation] } == false
#guard gspPlusGranted true { applicant with reservations := [clearedReservation] } == true
#guard gspPlusGranted true { applicant with seriousFailure := true } == false
-- Art. 10(5): withdrawing the reporting undertaking is a ground for removal
#guard removalGround { applicant with undertakingReporting := false } == true
#guard removalGround { applicant with seriousFailure := true } == false

-- Art. 12: GSP+ duties
#guard (gspPlusDuty tshirt).amount consignment == 0
#guard gspPlusDuty specificLine == {}
-- mixed duty: the specific part stays
#guard (gspPlusDuty mixedLine).specific == [⟨3000, .kg100Net⟩]

/-- Art. 12(2): CN 1704 10 90 with a mixed duty of 9 % + EUR 90/100 kg. -/
def chewingGum : Line :=
  { gspSection := .s4b, sensitivity := .sensitive,
    cct := { adValorem := 900, specific := [⟨9000, .kg100Net⟩] } }

-- EUR 90 x 20 = EUR 1 800 capped at 16 % of EUR 10 000 = EUR 1 600
#guard gspPlusAmount chewingGum true consignment == 160000
#guard gspPlusAmount chewingGum false consignment == 180000

-- Art. 15: observation period and decision
#guard observationPeriodValid 6 == true
#guard observationPeriodValid 7 == false
-- notice on Monday 16 June 2025, four months: ends Thursday 16 October 2025;
-- decision by Friday 16 January 2026
#guard observationEnd [] ⟨2025, 6, 16⟩ 4 == (⟨2025, 10, 16⟩ : Date).toDays
#guard gspPlusDecisionDeadline [] ⟨2025, 6, 16⟩ 4 == (⟨2026, 1, 16⟩ : Date).toDays
#guard withdrawalEffect ⟨2025, 8, 12⟩ == ⟨2026, 2, 12⟩

-- Arts. 17, 18: EBA
#guard ebaDuty tshirt 61 == {}
#guard ebaDuty tshirt 93 == tshirt.full
#guard ebaCovered 98 == false
#guard sugarLicenceRequired 1701 ⟨2015, 9, 30⟩ == true
#guard sugarLicenceRequired 1701 ⟨2015, 10, 1⟩ == false
#guard sugarLicenceRequired 1704 ⟨2015, 1, 1⟩ == false
#guard ebaRemovalApplies ⟨2021, 2, 13⟩ == ⟨2024, 2, 13⟩
#guard ebaRemovalDate ⟨2021, 2, 13⟩ true == ⟨2021, 2, 13⟩

-- Art. 19: notice on Monday 16 June 2025: monitoring until 16 December 2025, report by Monday
-- 16 March 2026, decision by Tuesday 16 June 2026
#guard monitoringEnd ⟨2025, 6, 16⟩ == ⟨2025, 12, 16⟩
#guard reportDeadline [] ⟨2025, 6, 16⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard decisionDeadline [] ⟨2025, 6, 16⟩ == (⟨2026, 6, 16⟩ : Date).toDays
-- notice on Saturday 14 June 2025: the report deadline (Saturday 14 March 2026) moves to Monday
#guard reportDeadline [] ⟨2025, 6, 14⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard withdrawalAvailable .unfairTrading true false false == false
#guard withdrawalAvailable .unfairTrading false true false == false
#guard withdrawalAvailable .unfairTrading false true true == true
#guard withdrawalAvailable .prisonLabour true false false == true
-- Art. 21(6)
#guard originWithdrawalEnd ⟨2025, 3, 1⟩ == ⟨2025, 9, 1⟩

-- Arts. 24 to 28, 32: safeguard periods
-- request on Friday 30 January 2026: initiation by Monday 2 March 2026 (28 February is a
-- Saturday)
#guard initiationDeadline [] ⟨2026, 1, 30⟩ == (⟨2026, 3, 2⟩ : Date).toDays
#guard conclusionDeadline [] ⟨2026, 3, 2⟩ false == (⟨2027, 3, 2⟩ : Date).toDays
#guard conclusionDeadline [] ⟨2026, 3, 2⟩ true == (⟨2026, 5, 4⟩ : Date).toDays
#guard provisionalEnd ⟨2026, 4, 1⟩ == ⟨2027, 4, 1⟩
#guard reintroductionEnd ⟨2026, 4, 1⟩ == ⟨2029, 4, 1⟩
#guard deemedTerminated 100 none == true
#guard deemedTerminated 100 (some 99) == false
#guard factors.length == 10

-- Art. 29: textile and agricultural safeguard

/-- Art. 29: T-shirts from a GSP country, volume up 13,5 %, 8 % of Union imports. -/
def surge : Art29Facts :=
  { previousVolume := 1000, currentVolume := 1135, textile := true, listedCode := false,
    countryValue := 300,
    annexIIValue := 1000, countryImports := 80, unionImports := 1000, eba := false }

#guard volumeSurge surge == true
#guard volumeSurge { surge with currentVolume := 1134 } == false
#guard art29Removal .literal surge == true
-- no surge, 30 % share: caught by the literal 17,5 % reading only
#guard art29Removal .literal { surge with currentVolume := 1100 } == true
#guard art29Removal .textileThreshold { surge with currentVolume := 1100 } == false
-- Art. 29(2): 6 % of Union imports or less, or EBA: exempt
#guard art29Removal .literal { surge with countryImports := 60 } == false
#guard art29Removal .literal { surge with countryImports := 61 } == true
#guard art29Removal .literal { surge with eba := true } == false
-- out of scope: neither S-11a, S-11b nor a listed code
#guard art29Removal .literal { surge with textile := false } == false
-- CN 2207 10 00 (ethyl alcohol): volume surge only
#guard art29Removal .literal { surge with textile := false, listedCode := true } == true
-- no imports in either year: no increase
#guard volumeSurge { surge with previousVolume := 0, currentVolume := 0 } == false
#guard art29Effect ⟨2026, 1, 15⟩ == ⟨2026, 3, 15⟩

-- Arts. 35, 36
#guard statisticsDeadline ⟨2026, 1, 31⟩ == ⟨2026, 3, 12⟩
#guard objectionEnd ⟨2026, 5, 4⟩ false == ⟨2026, 7, 4⟩
#guard objectionEnd ⟨2026, 5, 4⟩ true == ⟨2026, 9, 4⟩

-- Art. 43 and the applicable duty

#guard inForce == ⟨2012, 11, 20⟩
#guard arrangementApplies .general ⟨2013, 12, 31⟩ == false
#guard arrangementApplies .general ⟨2027, 12, 31⟩ == true
#guard arrangementApplies .gspPlus ⟨2028, 1, 1⟩ == false
#guard arrangementApplies .eba ⟨2030, 6, 1⟩ == true

/-- Arts. 7, 33: T-shirts originating in a GSP beneficiary country. -/
def gspClaim : Claim :=
  { originating := true, annexII := true, annexIII := false, annexIV := false, annexV := true,
    annexIX := true, chapter := 61 }

#guard payable gspClaim tshirt ⟨2026, 6, 1⟩ consignment == 96000
-- Art. 12: the same T-shirts from a GSP+ country
#guard payable { gspClaim with annexIII := true } tshirt ⟨2026, 6, 1⟩ consignment == 0
-- Art. 18: from an EBA country, also after 2027
#guard payable { gspClaim with annexIV := true } tshirt ⟨2028, 6, 1⟩ consignment == 0
-- Art. 43(3): after 2027 the general arrangement has expired
#guard payable gspClaim tshirt ⟨2028, 6, 1⟩ consignment == 120000
-- Art. 33(1): non-originating
#guard payable { gspClaim with originating := false } tshirt ⟨2026, 6, 1⟩ consignment == 120000
-- Art. 8: graduated section
#guard payable { gspClaim with graduated := true } tshirt ⟨2026, 6, 1⟩ consignment == 120000

-- Arts. 14, 40, 42
#guard biennialReportDue 2 == ⟨2020, 1, 1⟩
#guard reinitiated true (some ⟨2014, 6, 1⟩) == true
#guard reinitiated true (some ⟨2015, 2, 1⟩) == false
#guard reinitiated false none == true

end EuLaw.Trade.GSP.Tests
