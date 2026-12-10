import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.Quotas
import EuLawLean.Fisheries.Control

/-!
# Tests: landing obligation, quotas and deductions, control

Concrete cases checked at build time. Stocks, quotas and allocation keys are hypothetical.
-/

namespace EuLaw.Fisheries.Tests

open EuLaw.Time
open EuLaw.Fisheries.LandingObligation EuLaw.Fisheries.Quotas EuLaw.Fisheries.Control

/-! ## Art. 15 CFP -/

/-- A species under a TAC (for example North Sea cod). -/
def tacSpecies : Species := { catchLimits := true, mediterraneanMinSize := false }
/-- A Mediterranean species with a minimum size but no TAC (for example red mullet). -/
def medSpecies : Species := { catchLimits := false, mediterraneanMinSize := true }
/-- A species with neither. -/
def freeSpecies : Species := { catchLimits := false, mediterraneanMinSize := false }

#guard subject .other tacSpecies
#guard subject .mediterranean medSpecies
#guard !subject .other medSpecies
#guard !mayDiscard .other tacSpecies none false
#guard mayDiscard .other tacSpecies (some .highSurvival) false
#guard mayDiscard .other tacSpecies (some .predatorDamaged) false
#guard mayDiscard .other tacSpecies none true
#guard mayDiscard .other freeSpecies none false
-- de minimis catches are recorded but not counted against the quota
#guard !countedAgainstQuota .other tacSpecies (some .deMinimis)
#guard countedAgainstQuota .other tacSpecies none

-- De minimis on 1 000 tonnes of total catches: 7 % in the first two years, 6 % in the next
-- two, then 5 %.
#guard deMinimisAllowance 0 1000000 == 70000
#guard deMinimisAllowance 3 1000000 == 60000
#guard deMinimisAllowance 4 1000000 == 50000
#guard deMinimisLawful 10 1000000 50000
#guard !deMinimisLawful 10 1000000 50001

-- Art. 15(8): hake quota 1 000 t, whiting quota 20 t, 100 t of whiting caught.
def mixed : MixedCatch :=
  { targetQuota := 1000000, targetCatch := 900000, nonTargetQuota := 20000,
    nonTargetCatch := 100000, nonTargetSafe := true }
#guard mixed.excess == 80000
#guard mixed.flexCap == 90000
#guard mixed.transfer == 80000
#guard mixed.compliant
-- the same catches, but the whiting stock is outside safe biological limits
#guard !({ mixed with nonTargetSafe := false } : MixedCatch).compliant
-- 120 t of whiting: the excess of 100 t is over the 9 % (90 t), so 10 t remain over quota
#guard !({ mixed with nonTargetCatch := 120000 } : MixedCatch).compliant

-- Art. 15(9): 10 % of a 500 t quota.
#guard flexibilityLawful 500000 50000 0
#guard !flexibilityLawful 500000 0 50001
#guard nextYearQuota 480000 0 50000 == 430000

-- Art. 15(11) and (12)
#guard !useLawful .other tacSpecies false true .directHumanConsumption
#guard useLawful .other tacSpecies false true .fishMeal
#guard !useLawful .other tacSpecies false true .returnedToSea
#guard useLawful .other freeSpecies false true .returnedToSea
#guard !useLawful .other freeSpecies false true .directHumanConsumption
#guard useLawful .other freeSpecies false false .directHumanConsumption

/-! ## Arts. 16 and 17 CFP -/

-- TAC of 10 000 t split by keys of 50 %, 30 % and 20 % (per mille).
#guard allocate 10000000 1000 [500, 300, 200] == [5000000, 3000000, 2000000]
-- rounding down never allocates more than the TAC
#guard (allocate 1001 1000 [333, 333, 334]).sum ≤ 1001

-- Art. 16(8): exchange of 100 t of stock 1 against 50 t of stock 2.
#guard exchange ⟨400000, 0⟩ ⟨0, 300000⟩ 100000 50000 == (⟨300000, 50000⟩, ⟨100000, 250000⟩)
#guard exchangeLawful ⟨400000, 0⟩ ⟨0, 300000⟩ 100000 50000 true
#guard !exchangeLawful ⟨400000, 0⟩ ⟨0, 300000⟩ 100000 50000 false

/-! ## Art. 105 Control Regulation -/

def noAggr : Aggravation := { repeated := false, seriousThreat := false, multiannualPlan := false }
def map : Aggravation := { noAggr with multiannualPlan := true }

-- Permitted landings 1 000 t, landed 1 150 t: 150 t overfished (15 %), factor 1.2: 180 t.
#guard overfishing 1000000 1150000 == 150000
#guard baseFactor 150000 1000000 == 12
#guard deductionKg 150000 1000000 noAggr == 180000
-- the stock is under a multiannual plan: 1.2 * 1.5 = 1.8, 270 t
#guard deductionKg 150000 1000000 map == 270000
-- 80 t overfished: at most 100 t, factor 1.0 in all cases
#guard deductionKg 80000 1000000 map == 80000
-- exactly 10 %: factor 1.0 and no additional factor
#guard deductionKg 200000 2000000 map == 200000
-- 75 %: factor 2.0, 3.0 with the additional factor
#guard deductionKg 150000 200000 noAggr == 300000
#guard deductionKg 150000 200000 map == 450000
-- 45 %: factor 1.8; 30 %: 1.4
#guard baseFactor 450000 1000000 == 18
#guard baseFactor 300000 1000000 == 14
-- exact computation: 101 t overfished out of 500 t (20.2 %): 1.4, 141.4 t
#guard deductionHundredths 101000 500000 noAggr == 14140000
-- Art. 105(3a): an international factor of 2.5 prevails over 1.2
#guard combinedFactor 150000 1000000 noAggr (some 250) == 250

/-! ## Control -/

-- Art. 14(3): 1 000 kg landed, 1 090 kg recorded: within 10 %; 1 110 kg: outside.
#guard withinTolerance .general ⟨0, 0⟩ ⟨1090, 1000⟩
#guard !withinTolerance .general ⟨0, 0⟩ ⟨1110, 1000⟩
-- 80 kg landed, 95 kg recorded: within 20 %
#guard withinTolerance .general ⟨0, 0⟩ ⟨95, 80⟩

-- Unsorted herring landing of 500 t; by-catch species of 5 t (1 %).
def trip : Trip := { totalRecorded := 500000, totalLanded := 500000 }
#guard !major trip ⟨5000, 5000⟩
#guard major trip ⟨400000, 400000⟩
-- listed port: minor species, error of 2 t (0.4 % of 500 t) is within 0.5 %
#guard withinTolerance .unsortedListedPort trip ⟨7000, 5000⟩
-- other port: same error is 40 % of the species and over 200 kg
#guard !withinTolerance .unsortedOther trip ⟨7000, 5000⟩
#guard withinTolerance .unsortedOther trip ⟨5200, 5000⟩
#guard totalWithinTolerance trip

-- Baltic unsorted landings outside listed ports until 10 January 2028.
#guard regime false true false ⟨2027, 6, 1⟩ == .balticUnsorted
#guard regime false true false ⟨2028, 1, 10⟩ == .unsortedOther
#guard regime true false true ⟨2027, 6, 1⟩ == .unsortedListedPort
#guard regime false false false ⟨2027, 6, 1⟩ == .general

-- Art. 92: points
#guard inspectionPoints [7, 5, 6] == 12
#guard outcome 0 17 == .none
#guard outcome 0 18 == .suspension 2
#guard outcome 1 30 == .none
#guard outcome 1 36 == .suspension 4
#guard outcome 2 54 == .suspension 8
#guard outcome 3 72 == .suspension 12
#guard outcome 4 89 == .none
#guard outcome 4 90 == .withdrawal
-- Art. 92(8): last infringement on 15 March 2026, points deleted on 15 March 2029
#guard pointsOn 20 ⟨2026, 3, 15⟩ ⟨2029, 3, 14⟩ == 20
#guard pointsOn 20 ⟨2026, 3, 15⟩ ⟨2029, 3, 15⟩ == 0

-- Application dates
#guard reached .toleranceMargins ⟨2024, 7, 10⟩
#guard !reached .toleranceMargins ⟨2024, 7, 9⟩
#guard amendedLogbookApplies false ⟨2026, 12, 10⟩
#guard !amendedLogbookApplies true ⟨2026, 12, 10⟩
#guard amendedLogbookApplies true ⟨2028, 1, 10⟩

end EuLaw.Fisheries.Tests
