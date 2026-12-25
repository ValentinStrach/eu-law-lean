import EuLawLean.Trade.GSP2026

/-!
# Tests for Regulation (EU) 2026/1395 (GSP from 2027)

Worked cases on the original text 32026R1395: dates of application and the switch from
Regulation 978/2012 (Arts. 50 to 52), Annex I, standard GSP eligibility and removal (Arts. 4, 5),
duties (Arts. 7, 12, 18, 41), graduation (Art. 8, Annex IV), GSP+ (Arts. 9, 10, 15, 51, Annex V),
EBA (Art. 17), readmission (Art. 22), temporary withdrawal (Art. 23) and the special safeguards
(Arts. 33, 34).
-/

namespace EuLaw.Trade.GSP2026Tests

open EuLaw.Time EuLaw.Trade.GSP2026
open EuLaw.Customs.Duty (Duty Specific Quantity)

-- Arts. 50 and 52: dates

-- Art. 52: published on 22 June 2026, in force on 12 July 2026
#guard inForce == ⟨2026, 7, 12⟩
-- Art. 52: on 25 December 2026, 978/2012 still governs the preferences
#guard governing ⟨2026, 12, 25⟩ == .reg978
#guard GSP.arrangementApplies .general ⟨2026, 12, 25⟩ == true
#guard arrangementApplies .general ⟨2026, 12, 25⟩ == false
-- Art. 52: the first graduation implementing act (Art. 8(2)) may already be adopted
#guard provisionApplies ⟨8, some 2⟩ false ⟨2026, 12, 25⟩ == true
#guard provisionApplies ⟨34, some 3⟩ false ⟨2026, 12, 25⟩ == true
#guard provisionApplies ⟨34, some 1⟩ false ⟨2026, 12, 25⟩ == false
-- Art. 50: from 1 January 2027 this Regulation governs
#guard governing ⟨2027, 1, 1⟩ == .reg2026
#guard arrangementApplies .gspPlus ⟨2027, 1, 1⟩ == true
-- Art. 52 third paragraph: EBA in 2040, but not standard GSP
#guard arrangementApplies .eba ⟨2040, 3, 1⟩ == true
#guard arrangementApplies .general ⟨2040, 3, 1⟩ == false
#guard provisionApplies ⟨23, some 1⟩ true ⟨2040, 3, 1⟩ == true
#guard provisionApplies ⟨23, some 1⟩ false ⟨2040, 3, 1⟩ == false

-- Annex I and Annex II

#guard ebaColumnC.length == 46
#guard standardColumnC.length == 18
#guard deemedGspPlus.all standardColumnC.contains
#guard ebaColumnC.all (fun c => !standardColumnC.contains c)
-- Bangladesh is EBA, India standard GSP, Brazil eligible but without arrangement
#guard ebaColumnC.contains "BD" && standardColumnC.contains "IN"
#guard !(ebaColumnC.contains "BR" || standardColumnC.contains "BR")
-- Annex II: Cambodia's EBA partly withdrawn
#guard annexII.contains ("KH", .eba, false)

-- Art. 4: standard GSP eligibility (country facts of GSP.Country)

/-- Art. 4(1)(a): a country classified upper-middle income from 2023. -/
def risingCountry : GSP.Country :=
  { eligible := true, ldc := false, betterAccess := false,
    worldBank := fun y => if 2023 ≤ y then .upperMiddle else .lowerMiddle }

/-- Art. 4(2): the same classification, but least developed. -/
def ldcCountry : GSP.Country := { risingCountry with ldc := true }

-- 2023, 2024 and 2025 all upper-middle: excluded at the 2026 review
#guard standardEligible risingCountry 2025 == true
#guard standardEligible risingCountry 2026 == false
#guard standardEligible ldcCountry 2026 == true
-- Art. 5(2): yearly reviews from 1 January 2027
#guard annexIReviewDue 0 == ⟨2027, 1, 1⟩
-- Art. 5(2)(a): criteria no longer met during 2027: removal from 1 January 2029
#guard removalIncomeApplies ⟨2027, 1, 1⟩ == ⟨2029, 1, 1⟩
#guard removalIncomeApplies ⟨2027, 12, 31⟩ == ⟨2029, 1, 1⟩
-- Art. 5(2)(b): trade agreement applied on 1 May 2027: removal from 1 January 2030 (under
-- 978/2012 it would have been 1 May 2029)
#guard removalAccessApplies ⟨2027, 5, 1⟩ == ⟨2030, 1, 1⟩
#guard GSP.removalAccessApplies ⟨2027, 5, 1⟩ == ⟨2029, 5, 1⟩

-- Art. 7 and Art. 41: duties

/-- Art. 7(2): a sensitive product (S-1a) at 12 %. -/
def meatLine : Line :=
  { gspSection := .s1a, sensitivity := .sensitive, cct := { adValorem := 1200 } }

/-- Art. 7(2): a T-shirt (S-11b) at 12 %. -/
def tshirt : Line :=
  { gspSection := .s11b, sensitivity := .sensitive, cct := { adValorem := 1200 } }

/-- Art. 41(1): a sensitive product at 4,5 %. -/
def lowLine : Line := { gspSection := .s2d, sensitivity := .sensitive, cct := { adValorem := 450 } }

/-- Art. 7(3): a 978/2012 rate of 2,5 % on a duty of 8 % applicable on 12 July 2026. -/
def legacyLine : Line :=
  { gspSection := .s16, sensitivity := .sensitive, cct := { adValorem := 800 },
    legacy := some ⟨800, 250⟩ }

/-- Art. 7(1): a non-sensitive chemical at 6,5 %. -/
def chemical : Line :=
  { gspSection := .s6a, sensitivity := .nonSensitive, cct := { adValorem := 650 } }

/-- Art. 7(4), 41(3): a sensitive specific duty of EUR 15,30 per 100 kg. -/
def specificLine : Line :=
  { gspSection := .s2c, sensitivity := .sensitive, cct := { specific := [⟨1530, .kg100Net⟩] } }

/-- A consignment: EUR 10 000 customs value, 2 000 kg net. -/
def consignment : Quantity := { value := 1000000, grams := 2000000 }

-- 12 % minus 3,5 points; minus 20 % for clothing
#guard (standardDuty meatLine false).adValorem == 850
#guard (standardDuty tshirt false).adValorem == 960
-- 4,5 % minus 3,5 points is 1 %: suspended (Art. 41(1)), also for the new section S-2d
#guard (standardDuty lowLine false).adValorem == 0
-- Art. 7(3): the 978/2012 rate (2,5 %) continues, being more than 3,5 points lower
#guard (standardDuty legacyLine false).adValorem == 250
#guard (standardDuty chemical false).amount consignment == 0
-- EUR 15,30 less 30 % is EUR 10,71, rounded down to EUR 10,70 (Art. 41(3))
#guard (standardDuty specificLine false).specific == [⟨1070, .kg100Net⟩]
-- Art. 8: a graduated section pays the full duty
#guard (standardDuty meatLine true).amount consignment == 120000

-- Art. 8 and Annex IV: graduation

-- 48 % of S-1a imports from beneficiaries: graduated (47 %), not under 978/2012 (57 %)
#guard graduated .s1a 4800 10000 == true
#guard GSP.graduated .s1a 4800 10000 == false
-- clothing: 37 % threshold
#guard graduated .s11b 3700 10000 == false
#guard graduated .s11b 3701 10000 == true
-- Art. 8(3): an act in force on 15 March 2030 applies from 1 January 2031
#guard graduationApplies ⟨2030, 3, 15⟩ == ⟨2031, 1, 1⟩

-- GSP+: Annex V, Arts. 9, 10, 12

/-- Annex V: three-year Annex III imports by GSP section (EUR million): 90 % in seven
    sections. -/
def concentratedExports : List Nat := [5000, 2000, 1000, 500, 300, 200, 0, 500, 300, 200]

/-- Annex V: a diversified exporter, 40 % in seven sections. -/
def diversifiedExports : List Nat := [100, 100, 100, 100, 100, 100, 100, 100, 100, 100] ++
  [100, 100, 100, 100, 100, 100, 100, 100]

#guard vulnerable concentratedExports == true
#guard vulnerable diversifiedExports == false
-- the import-share test is gone: a large exporter (60 % of beneficiary imports) is vulnerable
-- now, but was not under 978/2012
#guard GSP.vulnerable GSP.importShareThreshold concentratedExports 16667 == false
-- Annex V point 2: request in 2027, data of 1 September 2026
#guard vulnerabilityDataDate 2027 == ⟨2026, 9, 1⟩

/-- Art. 9(1): an applicant meeting conditions (a) to (f). -/
def applicant : GSP.Applicant :=
  { gspBeneficiary := true, vulnerable := true, ratifiedAll := true, seriousFailure := false,
    undertakingImplementation := true, undertakingReporting := true,
    undertakingMonitoring := true }

#guard gspPlusGranted (some { applicant := applicant, planOfAction := true }) == true
-- Art. 9(1)(d), 10(2): without a plan of action, no GSP+
#guard gspPlusGranted (some { applicant := applicant, planOfAction := false }) == false
-- Art. 9(1)(c): an objected reservation disqualifies
#guard gspPlusGranted (some { applicant := { applicant with
  reservations := [{ prohibited := false, objected := true }] }, planOfAction := true }) == false
-- Art. 12: GSP+ ad valorem duty suspended; Annex VII footnote: shrimps 0306 13 at 3,6 %
#guard gspPlusAmount meatLine .ordinary consignment == 0
#guard gspPlusAmount meatLine .cn030613 consignment == 36000

-- Art. 15: GSP+ withdrawal

#guard observationPeriodValid 3 == true
#guard observationPeriodValid 6 == false
-- notice of Monday 15 March 2027, three months: decision by Wednesday 15 September 2027
#guard gspPlusDecisionDeadline [] ⟨2027, 3, 15⟩ 3 == (⟨2027, 9, 15⟩ : Date).toDays
#guard gspPlusWithdrawalApplicable ⟨2027, 9, 10⟩ == ⟨2028, 3, 10⟩

-- Art. 51(3): transition of former GSP+ beneficiaries

/-- Art. 51(3): a former beneficiary requesting on 30 June 2028; assessment and objection
    period ending on 1 September 2029 without a grant. -/
def requester : LegacyPlus :=
  { onDec2026 := true, request := some ⟨2028, 6, 30⟩, assessmentEnd := some ⟨2029, 9, 1⟩ }

/-- Art. 51(3): a former beneficiary that never requests. -/
def silent : LegacyPlus := { onDec2026 := true }

#guard legacyPlusStatus silent ⟨2027, 1, 1⟩ == true
#guard legacyPlusStatus silent ⟨2028, 12, 31⟩ == true
#guard legacyPlusStatus silent ⟨2029, 1, 1⟩ == false
-- maintained during the assessment, lost when it ends without a grant
#guard legacyPlusStatus requester ⟨2029, 5, 1⟩ == true
#guard legacyPlusStatus requester ⟨2029, 10, 1⟩ == false
#guard legacyPlusStatus { requester with granted := true } ⟨2029, 10, 1⟩ == true
-- no GSP+ under this Regulation before it applies
#guard legacyPlusStatus silent ⟨2026, 12, 25⟩ == false
-- Art. 51(1): a GSP+-only procedure is reinitiated only on an application before 2029
#guard reinitiated true (some ⟨2028, 11, 30⟩) == true
#guard reinitiated true (some ⟨2029, 1, 1⟩) == false
#guard reinitiated false none == true

-- Art. 17: EBA removal

-- a country ceasing to be least developed on 24 November 2026: removal on 24 November 2029
#guard ebaRemovalDate ⟨2026, 11, 24⟩ == ⟨2029, 11, 24⟩
-- under 978/2012 the three years ran from the delegated act, for instance in force on
-- 1 June 2027
#guard GSP.ebaRemovalApplies ⟨2027, 6, 1⟩ == ⟨2030, 6, 1⟩
-- Art. 18: Chapter 93 excluded
#guard (ebaDuty meatLine 2).amount consignment == 0
#guard (ebaDuty meatLine 93).amount consignment == 120000

-- Art. 22: readmission

-- proposal of 1 March 2027: initiation possible from 1 March 2028
#guard readmissionInitiationPossible .general ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ true == false
#guard readmissionInitiationPossible .general ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true == true
-- without the proportionality assessment of Art. 22(4), never
#guard readmissionInitiationPossible .general ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false == false
-- EBA: not before 1 January 2029
#guard readmissionInitiationPossible .eba ⟨2027, 3, 1⟩ ⟨2028, 6, 1⟩ true == false
#guard readmissionInitiationPossible .eba ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ true == true

-- Art. 23: temporary withdrawal

-- notice of Monday 1 February 2027: monitoring until 1 August 2027
#guard monitoringEnd ⟨2027, 2, 1⟩ false == ⟨2027, 8, 1⟩
#guard reportDeadline [] ⟨2027, 2, 1⟩ false == (⟨2027, 11, 1⟩ : Date).toDays
#guard decisionDeadline [] ⟨2027, 2, 1⟩ false == (⟨2028, 2, 1⟩ : Date).toDays
-- urgency procedure: two months of monitoring, decision within five months
#guard monitoringEnd ⟨2027, 2, 1⟩ true == ⟨2027, 4, 1⟩
#guard decisionDeadline [] ⟨2027, 2, 1⟩ true == (⟨2027, 9, 1⟩ : Date).toDays
#guard withdrawalApplicable ⟨2027, 8, 20⟩ ⟨2027, 8, 25⟩ true == ⟨2027, 9, 25⟩
#guard withdrawalApplicable ⟨2027, 8, 20⟩ ⟨2027, 8, 25⟩ false == ⟨2028, 2, 20⟩
-- Art. 23(1)(b): forced labour is a ground; Art. 23(2): not (d) under anti-dumping measures
#guard groundAvailable .childForcedLabour true false false == true
#guard groundAvailable .unfairTrading true false false == false
#guard groundAvailable .unfairTrading false true true == true

-- Art. 33: special safeguard

/-- Art. 33(1)(a): ethanol, 50 % of beneficiary imports, 12 % of total Union imports. -/
def ethanol : Art33Facts :=
  { product := .ethanol, eba := false, country := 120, beneficiaries := 240, world := 1000 }

#guard art33Removal ethanol == true
-- 45 % of beneficiary imports: below 47 %
#guard art33Removal { ethanol with beneficiaries := 267 } == false
-- 6 % of total Union imports or less: exempt
#guard art33Removal { ethanol with country := 60, beneficiaries := 100 } == false
-- clothing: 40 % of beneficiary imports exceeds 37 %
#guard art33Removal { ethanol with product := .s11b, beneficiaries := 300 } == true
#guard art33Effect ⟨2028, 1, 15⟩ == ⟨2028, 3, 15⟩

-- Art. 34: rice

/-- Art. 34(4): annual rice imports from a country 2015 to 2024 (tonnes). -/
def riceHistory : List Nat :=
  [200000, 210000, 220000, 230000, 240000, 250000, 260000, 270000, 280000, 290000]

#guard riceReference riceHistory == 245000
-- 145 % of 245 000 t is 355 250 t
#guard riceTriggered 245000 355250 20 100 == true
#guard riceTriggered 245000 355249 20 100 == false
-- share of 6 % of Union rice imports: exempt
#guard riceTriggered 245000 400000 6 100 == false
#guard riceQuota 245000 == 245000

-- Applicable duty

/-- An S-1a product from an EBA country, chapter 2. -/
def ebaClaim : Claim :=
  { originating := true, standard := false, gspPlus := false, eba := true, annexIII := true,
    annexVII := false, chapter := 2 }

/-- The same product from a standard GSP country. -/
def standardClaim : Claim := { ebaClaim with eba := false, standard := true }

#guard payable ebaClaim meatLine ⟨2027, 6, 1⟩ consignment == 0
#guard payable standardClaim meatLine ⟨2027, 6, 1⟩ consignment == 85000
-- before 2027 this Regulation gives nothing (978/2012 applies instead)
#guard payable standardClaim meatLine ⟨2026, 12, 25⟩ consignment == 120000
-- Annex II withdrawal
#guard payable { ebaClaim with withdrawn := true } meatLine ⟨2027, 6, 1⟩ consignment == 120000
-- after 2036 only EBA remains
#guard payable standardClaim meatLine ⟨2037, 1, 1⟩ consignment == 120000
#guard payable ebaClaim meatLine ⟨2037, 1, 1⟩ consignment == 0

-- Reports
#guard triennialReportDue 1 == ⟨2033, 1, 1⟩
#guard applicationReportDue == ⟨2033, 1, 1⟩

end EuLaw.Trade.GSP2026Tests
