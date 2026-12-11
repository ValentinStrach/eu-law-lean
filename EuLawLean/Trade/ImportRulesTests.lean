import EuLawLean.Trade.ImportRules

/-!
# Tests for Regulation (EU) 2015/478 (common rules for imports)

Realistic cases for the investigation time limits (Arts. 5 and 6), surveillance (Arts. 10 and 11),
safeguard conditions and quotas (Arts. 15 and 18), duration and re-application (Arts. 19 to 21).
The fixtures are hypothetical measures; no holiday list is used unless stated.
-/

namespace EuLaw.Trade.ImportRulesTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.ImportRules

-- Art. 1(2): free importation; a safeguard measure or an Art. 24(2)(a) ground allows a restriction
#guard quantitativeRestrictionAllowed .general false false none = false
#guard quantitativeRestrictionAllowed .general true false none = true
#guard quantitativeRestrictionAllowed .general false false (some .lifeAndHealth) = true
#guard quantitativeRestrictionAllowed .textiles517 false false none = true

-- Art. 3(5): written procedure thresholds with 27 members
#guard writtenTerminated .discussed false false 14 27 = true
#guard writtenTerminated .discussed false false 13 27 = false
#guard writtenTerminated .notDiscussed false false 7 27 = true
#guard writtenTerminated .notDiscussed false false 6 27 = false
#guard writtenTerminated .definitiveArt16 false false 20 27 = false
#guard writtenTerminated .definitiveArt16 true false 0 27 = true
#guard procedureFor (.art15 true) = .immediatelyApplicable
#guard procedureFor .surveillance = .advisory

-- Art. 5(1): information received on Saturday 31 January 2026; one month ends on Saturday
-- 28 February, so the initiation deadline is Monday 2 March 2026
#guard initiationDeadline [] ⟨2026, 1, 31⟩ = (⟨2026, 3, 2⟩ : Date).toDays
#guard analysisDeadline [] ⟨2026, 1, 15⟩ = (⟨2026, 2, 5⟩ : Date).toDays

-- Art. 6(3): investigation initiated on Thursday 15 January 2026
def init : Date := ⟨2026, 1, 15⟩
def ext2 : Extension := ⟨2, true, true⟩
def ext3 : Extension := ⟨3, true, true⟩
def extNoNotice : Extension := ⟨2, true, false⟩
#guard decisionDeadline [] init none = (⟨2026, 10, 15⟩ : Date).toDays
#guard decisionDeadline [] init (some ext2) = (⟨2026, 12, 15⟩ : Date).toDays
#guard decisionDeadline [] init (some ext3) = (⟨2026, 10, 15⟩ : Date).toDays
#guard decisionDeadline [] init (some extNoNotice) = (⟨2026, 10, 15⟩ : Date).toDays
#guard terminationDeadline [] ⟨2026, 9, 1⟩ = (⟨2026, 10, 1⟩ : Date).toDays

-- Art. 5(5) and Art. 8
#guard mustHear true true true = true
#guard mustHear true true false = false
def secret : Info := ⟨false, false, true, false⟩
#guard secret.mayReveal = false
#guard mayDisregard false false = true

-- Art. 7: provisional measures
def prov : Provisional := ⟨true, true, 200, .dutyIncrease⟩
def provLong : Provisional := ⟨true, true, 201, .dutyIncrease⟩
def provQuota : Provisional := ⟨true, true, 100, .quota⟩
#guard prov.lawful = true
#guard provLong.lawful = false
#guard provQuota.lawful = false
#guard provisionalLast ⟨2026, 1, 1⟩ 200 = (⟨2026, 7, 20⟩ : Date).toDays
#guard refundDue true 125000 = 125000

-- Art. 10(3): surveillance introduced in March 2026 (first half-year) ends 30 June 2027;
-- introduced in August 2026 it ends 31 December 2027
#guard surveillanceExpiry ⟨2026, 3, 15⟩ none = ⟨2027, 6, 30⟩
#guard surveillanceExpiry ⟨2026, 8, 1⟩ none = ⟨2027, 12, 31⟩
#guard surveillanceExpiry ⟨2026, 12, 31⟩ none = ⟨2027, 12, 31⟩
#guard surveillanceExpiry ⟨2026, 3, 15⟩ (some ⟨2026, 12, 31⟩) = ⟨2026, 12, 31⟩

-- Art. 11(1): application submitted on Friday 11 December 2026: deemed received Wednesday
-- 16 December, document due Wednesday 23 December
#guard deemedReceipt [] (⟨2026, 12, 11⟩ : Date).toDays none = (⟨2026, 12, 16⟩ : Date).toDays
#guard issueDeadline [] (⟨2026, 12, 11⟩ : Date).toDays none = (⟨2026, 12, 23⟩ : Date).toDays
#guard issueDeadline [] (⟨2026, 12, 11⟩ : Date).toDays (some (⟨2026, 12, 14⟩ : Date).toDays) = (⟨2026, 12, 21⟩ : Date).toDays

-- Art. 11(3) and 13(1): where a document is required
#guard documentNeeded .prior "FR" = true
#guard documentUsable true 100 120 = true
#guard documentUsable false 100 120 = false
#guard documentUsable true 121 120 = false
#guard investigationPrecedes true false = true
#guard investigationPrecedes false false = false
#guard documentNeeded (.regional ["IT", "ES"]) "FR" = false
#guard documentNeeded (.regional ["IT", "ES"]) "IT" = true

-- Art. 11(4): 4.9 % excess is tolerated, 5 % is not
#guard withinTolerance defaultTolerance 1000 1049 = true
#guard withinTolerance defaultTolerance 1000 1050 = false
#guard withinTolerance 800 1000 1050 = true
#guard toleranceNormal 1200 = false

-- Art. 15(1) and (2): adverse terms alone suffice only against non-WTO members
def termsOnly : Trigger := ⟨false, true, true⟩
#guard mayAct termsOnly true = false
#guard mayAct termsOnly false = true

-- Art. 15(3): average of 100, 110, 120 is 110
#guard quotaFloorOk 110 100 110 120 false = true
#guard quotaFloorOk 109 100 110 120 false = false
#guard quotaFloorOk 90 100 110 120 true = true

-- Art. 15(4): allocation in proportion to past shares
#guard allocate 1000 [600, 300, 100] = [600, 300, 100]
#guard allocate 500 [600, 300, 100] = [300, 150, 50]

-- Art. 15(5) and (6)
#guard releaseEnRoute true true false = false
#guard requestDecisionDeadline [] (⟨2026, 12, 11⟩ : Date).toDays = (⟨2026, 12, 18⟩ : Date).toDays

-- Art. 18: total Union imports 10000; A (2 %) and B (exactly 3 %) are developing WTO members
def supA : Supplier := ⟨true, 200⟩
def supB : Supplier := ⟨true, 300⟩
def supC : Supplier := ⟨false, 200⟩
def supD : Supplier := ⟨true, 400⟩
def market : List Supplier := [supA, supB, supC, supD]
#guard exempt market 10000 supA = true
#guard exempt market 10000 supB = true
#guard exempt market 10000 supC = false
#guard exempt market 10000 supD = false
-- five developing members at 2 % each collectively exceed 9 %: none is exempt
def crowded : List Supplier := [supA, supA, supA, supA, supA]
#guard exempt crowded 10000 supA = false

-- Art. 19: measure applied provisionally from 19 July 2018 for 200 days, initial period to
-- 30 June 2021, extended to 30 June 2026
def extended : Measure :=
  { start := ⟨2018, 7, 19⟩, provisionalDays := 200, initialLast := (⟨2021, 6, 30⟩ : Date).toDays,
    extendedLast := some (⟨2026, 6, 30⟩ : Date).toDays, disproportionateAllocation := false,
    stillNecessary := true, producersAdjusting := true }
#guard extended.lawful = true
#guard eightYearLast extended.start = (⟨2026, 7, 19⟩ : Date).toDays
#guard fourYearLast extended.start = (⟨2022, 7, 19⟩ : Date).toDays
#guard extended.longerThanOneYear = true
-- extension one day beyond the 8 years
def tooLong : Measure := { extended with extendedLast := some (⟨2026, 7, 20⟩ : Date).toDays }
#guard tooLong.lawful = false
-- initial period beyond 4 years
def longInitial : Measure := { extended with initialLast := (⟨2022, 7, 20⟩ : Date).toDays, extendedLast := none }
#guard longInitial.lawful = false
-- no extension without evidence of adjustment, nor for a disproportionate allocation
def notAdjusting : Measure := { extended with producersAdjusting := false }
#guard notAdjusting.lawful = false
def disproportionate : Measure := { extended with disproportionateAllocation := true }
#guard disproportionate.lawful = false
-- provisional measure longer than 200 days
def longProv : Measure := { extended with provisionalDays := 201 }
#guard longProv.lawful = false

-- Art. 19(3) and (4): yearly quota volumes
def sched : Schedule := ⟨[100, 103, 106], [109, 112]⟩
def schedTighter : Schedule := ⟨[100, 103, 106], [105, 110]⟩
def schedFlat : Schedule := ⟨[100, 100], []⟩
#guard sched.ok true = true
#guard schedTighter.ok true = false
#guard schedFlat.ok true = false
#guard schedFlat.ok false = true

-- Art. 20(1): review by the mid-point of a measure longer than 3 years
def fourYears : Measure :=
  { start := ⟨2022, 1, 1⟩, provisionalDays := 0, initialLast := (⟨2026, 1, 1⟩ : Date).toDays,
    extendedLast := none, disproportionateAllocation := false, stillNecessary := true,
    producersAdjusting := true }
#guard fourYears.lawful = true
#guard reviewLatest fourYears = some (⟨2024, 1, 1⟩ : Date).toDays
#guard reviewLatest { fourYears with initialLast := (⟨2024, 1, 1⟩ : Date).toDays } = none

-- Art. 21(1): two-year measure from 1 January 2020 to 1 January 2022 (731 days): the gap of
-- 731 days ends on 2 January 2024, so a new measure may apply from 3 January 2024
def twoYears : Measure := { fourYears with start := ⟨2020, 1, 1⟩, initialLast := (⟨2022, 1, 1⟩ : Date).toDays }
#guard twoYears.duration = 731
#guard Date.ofDays (earliestReapplication twoYears) = ⟨2024, 1, 3⟩
-- a 180-day measure: the 2-year minimum governs (new measure from 30 June 2022)
def shortM : Measure := { fourYears with start := ⟨2020, 1, 1⟩, initialLast := (⟨2020, 6, 29⟩ : Date).toDays }
#guard shortM.duration = 180
#guard Date.ofDays (earliestReapplication shortM) = ⟨2022, 6, 30⟩

-- Art. 21(2): re-imposing a measure of 180 days after the first anniversary
def hist : List Date := [⟨2020, 1, 1⟩]
#guard reapplicationAllowed shortM hist ⟨2021, 1, 2⟩ 180 = true
#guard reapplicationAllowed shortM hist ⟨2021, 1, 1⟩ 180 = false
#guard reapplicationAllowed shortM hist ⟨2021, 1, 2⟩ 181 = false
#guard reapplicationAllowed shortM hist ⟨2022, 6, 30⟩ 181 = true
-- three measures in the preceding five years block the short re-imposition
def hist3 : List Date := [⟨2018, 1, 1⟩, ⟨2019, 1, 1⟩, ⟨2020, 1, 1⟩]
#guard shortReimposition hist3 ⟨2021, 1, 2⟩ 180 = false
#guard shortReimposition hist3 ⟨2023, 1, 2⟩ 180 = true

-- Art. 25(2)
def licensed : AgriProduct := ⟨true, true, false⟩
def quotaRegime : AgriProduct := ⟨true, false, true⟩
#guard articleApplies licensed 11 = false
#guard articleApplies licensed 21 = false
#guard articleApplies licensed 15 = true
#guard articleApplies quotaRegime 15 = false
#guard articleApplies quotaRegime 18 = true

-- Art. 27
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2015, 4, 16⟩

/-- Non-vacuity of Art. 19: a lawful extended measure exists (Art. 19(2), (5)). -/
theorem lawful_witness : extended.lawful = true := by decide

/-- Counterexample to "a further measure always waits 2 years" (Art. 21(2)): a short measure may
    be re-imposed after a year. -/
theorem short_exception_witness :
    reapplicationAllowed shortM hist ⟨2021, 1, 2⟩ 180 = true ∧
      ¬ (earliestReapplication shortM ≤ (⟨2021, 1, 2⟩ : Date).toDays) := by decide

end EuLaw.Trade.ImportRulesTests
