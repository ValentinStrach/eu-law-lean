import EuLawLean.Fisheries.CatchStatisticsNWA

/-!
# Tests for Regulation (EC) No 217/2009 (north-west Atlantic catch statistics)

Realistic cases for `EuLaw.Fisheries.CatchStatisticsNWA`. The catches and dates below are
illustrative, not taken from a particular Member State submission.
-/

namespace EuLaw.Fisheries.CatchStatisticsNWA.Tests

open EuLaw.Time EuLaw.Fisheries.CatchStatisticsNWA

-- Art. 1: scope and nominal catch
#guard inScope true false true
#guard inScope false true true
#guard !inScope true true false
#guard !inScope false false true

-- Fixtures: a Spanish trawler's trip on the Flemish Cap (3M)
def landedCod : Lot := ⟨.landed, false, 12340⟩
def transhipped : Lot := ⟨.transhippedAtSea, false, 5600⟩
def discarded : Lot := ⟨.discardedAtSea, false, 800⟩
def bait : Lot := ⟨.baitOnBoard, false, 150⟩
def farmed : Lot := ⟨.landed, true, 3000⟩
def trip : List Lot := [landedCod, transhipped, discarded, bait, farmed]

#guard nominalCatchKg trip == 17940
#guard nearestTonne (nominalCatchKg trip) == 18
#guard nearestTonne 12499 == 12
#guard nearestTonne 12500 == 13
#guard nearestTonne 0 == 0

-- Annex I: species
#guard Species.COD.mandatory
#guard Species.GHL.mandatory
#guard Species.PRA.group == .invertebrates
#guard Species.CAP.group == .otherFinFish
#guard !Species.WIT.mandatory
#guard !Species.SWO.mandatory
#guard reportAllowed .WIT .aggregate
#guard !reportAllowed .GHL .aggregate
#guard reportAllowed .GHL .individually
#guard unlistedAllowed true

-- Annex II: areas and codes
#guard Area.d3Pn.code == "3Pn"
#guard Area.d3Pn.parent == some .d3P
#guard Area.d5Zc.parent == some .d5Ze
#guard Area.d5Zc.level == .subunit
#guard Area.d3M.subArea == 3
#guard Area.d6NK.level == .notKnown
#guard divisionCount 6 == 8

-- Annex III: divisions by latitude and longitude
-- Nuuk, about 64°10' N, is in 1D; Ilulissat, about 69°13' N, in 1A
#guard subArea1Division 3850 == .d1D
#guard subArea1Division 4153 == .d1A
-- On the 68°50' parallel: 1B (see Assumptions)
#guard subArea1Division 4130 == .d1B
#guard subArea1Division 3600 == .d1F
#guard subArea0Division 4000 == .d0A
#guard subArea0Division 3975 == .d0B
#guard subArea2Division 3500 == .d2G
#guard subArea2Division 3400 == .d2H
#guard subArea2Division 3200 == .d2J
#guard division4VSub 2760 == .d4Vn
#guard division4VSub 2700 == .d4Vs
#guard subArea6EastDivision 4000 == some .d6D
#guard subArea6EastDivision 3900 == some .d6E
#guard subArea6EastDivision 2700 == some .d6H
#guard subArea6EastDivision 2500 == none
#guard subArea6EastDivision 4300 == none

-- Annex IV: gear, effort and vessel size
#guard Gear.OTB2.effortA == some .trawlHours
#guard Gear.PS.effortA == some .sets
#guard Gear.GNS.effortA == some .netLengthTimesSets
#guard Gear.GNF.effortA == some .netLengthTimesClearings
#guard Gear.LLS.effortA == some .thousandsOfHooks
#guard Gear.HAR.effortA == none
#guard gillnetEffortUnits 2500 12 == 300
#guard longlineEffort 45000 == 45
#guard percentEffortEstimated 200 150 == 25
#guard percentEffortEstimated 0 0 == 0
#guard percentEffortEstimated 80 80 == 0
-- Tonnage in tenths: 149.9 GT is class 03, 150 GT is class 04
#guard sizeCode (some 499) == some "02"
#guard sizeCode (some 1499) == some "03"
#guard sizeCode (some 1500) == some "04"
#guard sizeCode (some 25000) == some "07"
#guard sizeCode none == some "00"
#guard sizeCode (some 1000000) == none

-- Art. 2(2): deadlines for reference year 2025
#guard deadline .nominalCatches 2025 == ⟨2026, 5, 31⟩
#guard deadline .catchAndActivity 2025 == ⟨2026, 8, 31⟩
#guard nilNoticeDeadline 2025 == ⟨2026, 5, 31⟩

def prelimOnTime : Submission := ⟨.nominalCatches, 2025, ⟨2026, 5, 29⟩, true, true⟩
def prelimUnflagged : Submission := ⟨.nominalCatches, 2025, ⟨2026, 5, 29⟩, true, false⟩
def activityLate : Submission := ⟨.catchAndActivity, 2025, ⟨2026, 9, 1⟩, false, false⟩
def activityOnTime : Submission := ⟨.catchAndActivity, 2025, ⟨2026, 8, 31⟩, false, false⟩
def activityPrelim : Submission := ⟨.catchAndActivity, 2025, ⟨2026, 8, 1⟩, true, true⟩
def nominalLate : Submission := ⟨.nominalCatches, 2025, ⟨2026, 6, 1⟩, false, false⟩

#guard prelimOnTime.compliant
#guard prelimOnTime.properlyIdentified
#guard prelimUnflagged.compliant
#guard !prelimUnflagged.properlyIdentified
#guard !activityLate.compliant
#guard activityOnTime.compliant
#guard !activityPrelim.compliant
#guard !nominalLate.compliant

-- Art. 2(2): combinations with no catch need no submission
def totals : List CatchTotal :=
  [⟨.COD, .d3M, 18000⟩, ⟨.GHL, .d3L, 0⟩, ⟨.RED, .d3M, 4200⟩, ⟨.PRA, .d3M, 0⟩]
#guard requiredCombinations totals == [(.COD, .d3M), (.RED, .d3M)]

-- Art. 2(1)(b): activity records
#guard (ActivityKey.mk 3 .d3M .OTB2 "05" .RED).valid
#guard !(ActivityKey.mk 13 .d3M .OTB2 "05" .RED).valid

-- Art. 2(4): delegated amendments
#guard delegatedAmendmentAllowed .I true true true
#guard !delegatedAmendmentAllowed .IV true true false
#guard !delegatedAmendmentAllowed .V true true true

-- Arts. 3 and 4: sampling and formats
#guard samplingPermitted false true
#guard !samplingPermitted true true
#guard !samplingPermitted false false
#guard samplingReported true true
#guard formatAcceptable .annexVI false
#guard !formatAcceptable .other false
#guard formatAcceptable .other true

-- Annex V: quantity codes
#guard quantityCode none == -2
#guard quantityCode (some 300) == -1
#guard quantityCode (some 700) == 1
#guard quantityCode (some 18000) == 18
#guard faoArea == 21

-- Art. 5: transmission to NAFO
#guard nafoTransmissionTimely 100 124 true
#guard !nafoTransmissionTimely 100 125 true
#guard nafoTransmissionTimely 100 200 false

-- Art. 6: delegation and objection
#guard delegationPeriodEnd 1 == ⟨2024, 1, 10⟩
#guard oppositionDue 1 == ⟨2023, 10, 10⟩
-- Act notified on Friday 6 March 2026: two months end Wednesday 6 May 2026
#guard Date.ofDays (objectionEnd [] ⟨2026, 3, 6⟩ false) == ⟨2026, 5, 6⟩
-- Extended by two months: Monday 6 July 2026
#guard Date.ofDays (objectionEnd [] ⟨2026, 3, 6⟩ true) == ⟨2026, 7, 6⟩
#guard delegatedActInForce false true false
#guard delegatedActInForce false false true
#guard !delegatedActInForce true true true
#guard revocationEffective ⟨2026, 3, 6⟩ none == ⟨2026, 3, 7⟩
#guard revocationEffective ⟨2026, 3, 6⟩ (some ⟨2026, 6, 1⟩) == ⟨2026, 6, 1⟩
#guard revocationEffective ⟨2026, 3, 6⟩ (some ⟨2026, 3, 1⟩) == ⟨2026, 3, 7⟩

-- Art. 7(2): modification on 15 January 2026, notice by 15 April 2026 (Wednesday)
#guard Date.ofDays (modificationNoticeDue [] ⟨2026, 1, 15⟩) == ⟨2026, 4, 15⟩
#guard annualReviewHeld [2024, 2025] 2025
#guard !annualReviewHeld [2024, 2025] 2026

-- Art. 8 and Annex VIII
#guard correlation .art7_4 == some "Article 7(3)"
#guard correlation .art6_3 == none

-- Art. 9
#guard inForce == ⟨2009, 4, 20⟩

end EuLaw.Fisheries.CatchStatisticsNWA.Tests
