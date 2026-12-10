import EuLawLean.Digital.DMA
import EuLawLean.Digital.DSA

/-!
# Tests for the DMA and DSA modules

Real-world-like data. Facts taken from Commission documents are marked as such; turnover and
market capitalisation figures marked "illustrative" are round numbers of the right order of
magnitude, not the figures used by the Commission.
-/

namespace EuLaw.Digital.Tests

open EuLaw.Time
open EuLaw.Digital

/-! ## DMA, Art. 3(2) presumptions -/

section DMA
open EuLaw.Digital.DMA

/-- Users at the exact thresholds. -/
def atThreshold : UserYear := ⟨45000000, 10000⟩

/-- Boundary case: exactly EUR 7.5 billion in each year, three Member States, exactly 45 million
    end users and 10 000 business users in each year: all thresholds are met ("equal to or
    above", "at least"). -/
def boundary : Facts :=
  { turnover1 := 7500000000, turnover2 := 7500000000, turnover3 := 7500000000,
    marketCap := 0, memberStates := 3,
    users1 := atThreshold, users2 := atThreshold, users3 := atThreshold }

#guard boundary.presumed
#guard !{ boundary with turnover3 := 7499999999 }.presumed
#guard !{ boundary with memberStates := 2 }.presumed
#guard !{ boundary with users1 := ⟨44999999, 10000⟩ }.presumed
#guard !{ boundary with users2 := ⟨45000000, 9999⟩ }.presumed

/-- A Booking-like undertaking (illustrative): Union turnover below EUR 7.5 billion, market
    capitalisation above EUR 75 billion, an online travel intermediation service in all 27
    Member States with well over 45 million end users and 10 000 business users in each of the
    last three years. The capitalisation limb of Art. 3(2)(a) carries the presumption. -/
def bookingLike : Facts :=
  { turnover1 := 6000000000, turnover2 := 5000000000, turnover3 := 2500000000,
    marketCap := 140000000000, memberStates := 27,
    users1 := ⟨90000000, 300000⟩, users2 := ⟨80000000, 290000⟩, users3 := ⟨60000000, 280000⟩ }

#guard bookingLike.sizeTest
#guard bookingLike.presumed
-- Without the capitalisation limb it would not be presumed.
#guard !{ bookingLike with marketCap := 70000000000 }.presumed

/-- A Marketplace-like service (Meta, Art. 4(1) decision of 23 April 2025): fewer than 10 000
    business users in the last financial year, so Art. 3(2)(b) fails. -/
def marketplaceLike : Facts :=
  { turnover1 := 40000000000, turnover2 := 35000000000, turnover3 := 30000000000,
    marketCap := 1000000000000, memberStates := 27,
    users1 := ⟨200000000, 8000⟩, users2 := ⟨200000000, 50000⟩, users3 := ⟨190000000, 50000⟩ }

#guard marketplaceLike.sizeTest
#guard !marketplaceLike.gatewayTest
#guard !marketplaceLike.presumed

/-- A service that crossed 45 million end users only in the last year: points (a) and (b) are
    met, but not the durability presumption of point (c). -/
def newcomer : Facts :=
  { boundary with users1 := ⟨50000000, 20000⟩, users2 := ⟨40000000, 20000⟩,
                  users3 := ⟨30000000, 20000⟩ }

#guard newcomer.gatewayTest
#guard !newcomer.durabilityTest
#guard !newcomer.presumed

/-! ### Annex, B.2: outliers -/

/-- Eleven ordinary months with 44 million users and one unforeseen peak of 60 million. -/
def peakYear (flag : Bool) : List Month :=
  List.replicate 11 { users := 44000000 } ++ [{ users := 60000000, outlier := flag }]

-- Discounting the peak (a valid outlier): 44 million, below the threshold.
#guard monthlyAverage (peakYear true) = 44000000
-- An annual sales promotion is not an outlier: the average over 12 months is 45 333 333.
#guard monthlyAverage (peakYear false) = 45333333
#guard validDiscount (peakYear true)
-- Discounting seven of twelve months is not "the largest part of the financial year".
#guard !validDiscount (List.replicate 5 { users := 1 } ++ List.replicate 7 { users := 2, outlier := true })

/-! ### Deadlines -/

/-- Commission holidays at the end of 2025 (assumed: the usual end-of-year closure,
    24 December 2025 to 2 January 2026, working days only). -/
def commissionHolidays : List Date :=
  [⟨2025, 12, 24⟩, ⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2025, 12, 29⟩, ⟨2025, 12, 30⟩,
   ⟨2025, 12, 31⟩, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩]

-- Apple notified Apple Ads and Apple Maps with a rebuttal on 27 November 2025 (annual report
-- COM(2026) 247, para. 9); 45 working days end on 10 February 2026 (if the notification was
-- complete on that day). The Commission decided on 5 February 2026 (C(2026) 632), in time.
#guard designationDeadline commissionHolidays ⟨2025, 11, 27⟩ = ⟨2026, 2, 10⟩
#guard (⟨2026, 2, 5⟩ : Date) ≤ designationDeadline commissionHolidays ⟨2025, 11, 27⟩
-- Without holidays it would be 29 January 2026.
#guard designationDeadline [] ⟨2025, 11, 27⟩ = ⟨2026, 1, 29⟩

-- Art. 3(3): thresholds met on 31 December 2025; two months end on 28 February 2026, a
-- Saturday, so the notification is due on Monday 2 March 2026.
#guard notificationDeadline [] ⟨2025, 12, 31⟩ = ⟨2026, 3, 2⟩
#guard notificationDeadline [] ⟨2026, 1, 15⟩ = ⟨2026, 3, 16⟩

-- Art. 3(10): designations of 5 September 2023, notified on 6 September 2023: compliance by
-- the end of 6 March 2024, so the obligations bind from 7 March 2024.
#guard complianceDate ⟨2023, 9, 6⟩ = ⟨2024, 3, 6⟩
-- iPadOS, designated on 29 April 2024.
#guard complianceDate ⟨2024, 4, 29⟩ = ⟨2024, 10, 29⟩
-- Art. 4(2): next review of the 2023 designations at the latest on 5 September 2026.
#guard nextReviewDate ⟨2023, 9, 5⟩ = ⟨2026, 9, 5⟩

/-! ### Fines -/

/-- An Alphabet-like worldwide turnover (illustrative): EUR 320 billion. -/
def alphabetTurnover : Nat := 320000000000

#guard maxFine alphabetTurnover (.obligation 5) "Google Play" ⟨2026, 7, 23⟩ [] = 32000000000
#guard maxFine alphabetTurnover .procedural "Google Play" ⟨2026, 7, 23⟩ [] = 3200000000
-- The fines actually imposed are far below the caps.
#guard nonComplianceDecisions.all (fun d => d.fine ≤ alphabetTurnover / 100)
#guard nonComplianceDecisions.foldr (fun d acc => d.fine + acc) 0 = 1590000000

/-- The Apple anti-steering decision of 23 April 2025 (Art. 5(4), App Store). -/
def appleAntiSteering : PriorDecision := ⟨5, "App Store", ⟨2025, 4, 23⟩⟩

/-- An Apple-like worldwide turnover (illustrative): EUR 360 billion. -/
def appleTurnover : Nat := 360000000000

-- A second Art. 5(4) finding for the App Store in 2026: up to 20 %.
#guard maxFine appleTurnover (.obligation 5) "App Store" ⟨2026, 12, 10⟩ [appleAntiSteering]
  = 72000000000
-- A different CPS (iOS), or a different article (6): 10 %.
#guard maxFine appleTurnover (.obligation 5) "iOS" ⟨2026, 12, 10⟩ [appleAntiSteering]
  = 36000000000
#guard maxFine appleTurnover (.obligation 6) "App Store" ⟨2026, 12, 10⟩ [appleAntiSteering]
  = 36000000000
-- 22 April 2033 is within the 8 preceding years, 23 April 2033 no longer.
#guard maxFine appleTurnover (.obligation 5) "App Store" ⟨2033, 4, 22⟩ [appleAntiSteering]
  = 72000000000
#guard maxFine appleTurnover (.obligation 5) "App Store" ⟨2033, 4, 23⟩ [appleAntiSteering]
  = 36000000000

-- Art. 31: one day of periodic penalty at 5 % of average daily turnover (365-day year):
-- EUR 365 billion turnover, EUR 1 billion a day, EUR 50 million a day.
#guard maxPeriodicPenalty 365000000000 365 1 = 50000000
#guard maxPeriodicPenalty 365000000000 365 30 = 1500000000
#guard maxPeriodicPenalty 365000000000 366 1 = 49863387

/-! ### Designations -/

#guard designations.length = 23
#guard (servicesOf .alphabet).length = 8
#guard (servicesOf .amazon).length = 2
#guard (servicesOf .apple).length = 4
#guard (servicesOf .booking).length = 1
#guard (servicesOf .bytedance).length = 1
#guard (servicesOf .metaPlatforms).length = 5
#guard (servicesOf .microsoft).length = 2
#guard !designations.any (·.category == .cloudComputing)
#guard (designations.filter (·.category == .operatingSystem)).length = 4
#guard !designations.any (·.service == "Facebook Marketplace")

end DMA

/-! ## DSA -/

section DSA
open EuLaw.Digital.DSA

/-! ### Threshold -/

#guard reachesThreshold 45000000
#guard !reachesThreshold 44999999
-- 10 % of the 2020 population (447.3 million), rounded to whole millions, is the 45 million of
-- Art. 33(1).
#guard adjustedThreshold population2020 = vlopThreshold
-- The 2.7 million increase reported in COM(2025) 708 does not trigger an adjustment.
#guard !adjustmentDue population2020 populationReport2025
-- A hypothetical Union of 470 million (+5.07 %) would: threshold 47 million.
#guard adjustmentDue population2020 470000000
#guard adjustedThreshold 470000000 = 47000000
-- A fall of 5 % also triggers it (424.95 million or less).
#guard adjustmentDue population2020 424900000
#guard !adjustmentDue population2020 425000000

/-! ### The designated services -/

#guard designatedServices.length = 28
#guard (designatedServices.filter (·.kind == .vlose)).length = 3
#guard (designatedServices.filter (·.kind == .vlop)).length = 25
-- Every single reported figure reaches 45 million (in thousands).
#guard designatedServices.all (fun s => match s.recipientsK with
  | some k => reachesThreshold (k * 1000)
  | none => true)
-- Roblox (46.6 million) and XNXX (45.0 million) are the closest to the threshold.
#guard (designatedServices.filter (fun s => match s.recipientsK with
  | some k => k < 50000
  | none => false)).map (·.service) = ["Roblox", "XNXX"]
#guard !designatedServices.any (·.service == "Stripchat")
#guard (designatedServices.filter (·.date.year == 2026)).map (·.service)
  = ["ChatGPT", "Reddit", "Roblox", "WhatsApp"]

/-! ### Timing -/

-- Art. 33(6): WhatsApp designated on 26 January 2026; if notified that day, Section 5 applies
-- from 26 May 2026. ChatGPT, Reddit, Roblox (31 August 2026): from 31 December 2026.
#guard obligationsFrom ⟨2026, 1, 26⟩ = ⟨2026, 5, 26⟩
#guard obligationsFrom ⟨2026, 8, 31⟩ = ⟨2026, 12, 31⟩
-- Stripchat: termination decision of 27 May 2025, obligations ceased four months later.
#guard obligationsFrom ⟨2025, 5, 27⟩ = ⟨2025, 9, 27⟩
-- Art. 24(2): publications by 17 February 2023, then every six months.
#guard publicationDeadline 0 = ⟨2023, 2, 17⟩
#guard publicationDeadline 1 = ⟨2023, 8, 17⟩
#guard publicationDeadline 7 = ⟨2026, 8, 17⟩
#guard publicationDeadline 8 = ⟨2027, 2, 17⟩
-- A six-month average just above the threshold (Roblox-like figures).
#guard sixMonthAverage [44100000, 45200000, 46000000, 47300000, 48100000, 48900000] = 46600000
-- Art. 33(5): twelve months below 45 million: termination; eleven: not yet.
#guard terminationDue (List.replicate 12 40000000)
#guard !terminationDue (List.replicate 11 40000000)
#guard !terminationDue (List.replicate 11 40000000 ++ [45000000])

/-! ### Exemptions (Arts. 15(2), 19, 29) -/

/-- A small marketplace, not designated. -/
def smallMarketplace : Service :=
  { hosting := true, onlinePlatform := true, marketplace := true, searchEngine := false,
    designated := false, size := .small }

#guard applies smallMarketplace .section1
#guard applies smallMarketplace .section2
#guard !applies smallMarketplace .section3
#guard !applies smallMarketplace .section4
#guard applies smallMarketplace .art24_3
#guard !applies smallMarketplace .transparencyReport
#guard !applies smallMarketplace .section5

-- Grown to medium size 6 months ago: still exempt from Sections 3 and 4 (12-month grace).
#guard !applies { smallMarketplace with size := .medium, monthsSinceLoss := some 6 } .section3
#guard applies { smallMarketplace with size := .medium, monthsSinceLoss := some 12 } .section3
-- But the Art. 15 report applies to a medium enterprise at once (Art. 15(2) has no grace).
#guard applies { smallMarketplace with size := .medium, monthsSinceLoss := some 6 }
  .transparencyReport

-- A small enterprise designated as a VLOP (a Wikipedia-like provider could be small): all
-- Sections apply (Arts. 19(2), 29(2)), during a grace period too.
#guard applies { smallMarketplace with designated := true } .section3
#guard applies { smallMarketplace with designated := true } .section4
#guard applies { smallMarketplace with designated := true } .section5
#guard applies { smallMarketplace with designated := true } .transparencyReport
#guard applies { smallMarketplace with designated := true, size := .large, monthsSinceLoss := some 3 }
  .section3

/-- A designated search engine run by a micro enterprise (hypothetical). -/
def microVLOSE : Service :=
  { hosting := false, onlinePlatform := false, marketplace := false, searchEngine := true,
    designated := true, size := .micro }

#guard applies microVLOSE .section5
-- Literal reading of Art. 15(2): only VLOPs are carved out of the exclusion, not VLOSEs.
#guard !applies microVLOSE .transparencyReport
#guard !applies microVLOSE .section3

/-! ### Fees and fines -/

-- Art. 43(5)(c): net income EUR 10 billion, cap EUR 5 million.
#guard feeCap 10000000000 = 5000000
-- Illustrative: EUR 45 million estimated costs, a service with 259 million of 4 000 million
-- total recipients and EUR 50 billion net income: share EUR 2 913 750, under the cap.
#guard supervisoryFee 45000000 259000000 4000000000 50000000000 = 2913750
-- A provider with EUR 1 billion net income: capped at EUR 500 000.
#guard supervisoryFee 45000000 259000000 4000000000 1000000000 = 500000
-- A loss-making provider (net income entered as 0) pays nothing.
#guard supervisoryFee 45000000 159100000 4000000000 0 = 0

-- Art. 74: an AliExpress-like provider with EUR 100 billion worldwide turnover (illustrative):
-- caps of EUR 6 billion and EUR 1 billion; the EUR 550 million fine of 20 July 2026 is below.
#guard maxFine 100000000000 .substantive = 6000000000
#guard maxFine 100000000000 .procedural = 1000000000
#guard fineDecisions.all (fun f => f.fine ≤ maxFine 100000000000 .substantive)
#guard fineDecisions.foldr (fun f acc => f.fine + acc) 0 = 870000000
-- Art. 76: EUR 36.5 billion turnover, 365-day year: EUR 5 million a day.
#guard maxPeriodicPenalty 36500000000 365 1 = 5000000

end DSA

end EuLaw.Digital.Tests
