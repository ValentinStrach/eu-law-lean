/-!
# Regulation (EU) No 1380/2013 (Common Fisheries Policy): landing obligation, Art. 15

Source: consolidated version 02013R1380-20230101 (1 January 2023), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02013R1380-20230101>) on 10 December 2026. It is
the latest consolidated version: CELLAR records no act amending Regulation 1380/2013 after
Regulation (EU) 2022/2495. The Commission evaluation of the CFP Regulation (staff working
documents SWD(2026) 120 and 121, 30 April 2026) and the communication COM(2026) 271 on the
state of play of sustainable fishing do not amend it; no legislative proposal is modelled.

* Art. 15(1): all catches of species subject to catch limits and, in the Mediterranean, also
  catches of species subject to minimum sizes (Annex III to Regulation (EC) No 1967/2006), caught
  in Union waters or by Union vessels in waters outside third countries' jurisdiction, are
  brought and retained on board, recorded, landed and counted against the quotas where
  applicable, except when used as live bait. The phase-in dates (1 January 2015 to 1 January
  2019) have all passed and are not modelled.
* Art. 15(4): the obligation does not apply to (a) species whose fishing is prohibited and which
  are identified as such in a Union act; (b) species for which scientific evidence demonstrates
  high survival rates; (c) catches under de minimis exemptions; (d) fish damaged by predators.
* Art. 15(5)(c): de minimis exemptions of up to 5 % of total annual catches of all species
  subject to the landing obligation; such catches are not counted against quotas but are fully
  recorded. For a transitional period of four years the percentage increases by two percentage
  points in the first two years of application and by one percentage point in the next two
  (7 %, 7 %, 6 %, 6 %, then 5 %). Art. 15(7): a default delegated act sets no more than 5 %.
* Art. 15(8): catches of species subject to the landing obligation caught in excess of the quota
  of the stock, or of species for which the Member State has no quota, may be deducted from the
  quota of the target species provided they do not exceed 9 % of the quota of the target
  species; only where the stock of the non-target species is within safe biological limits.
* Art. 15(9): year-to-year flexibility of up to 10 % of permitted landings; a Member State may
  allow landing of additional quantities not exceeding 10 % of its quota; Art. 105 of Regulation
  (EC) No 1224/2009 applies.
* Art. 15(11): catches of species subject to the landing obligation below the minimum
  conservation reference size are restricted to purposes other than direct human consumption
  (fish meal, fish oil, pet food, food additives, pharmaceuticals, cosmetics).
* Art. 15(12): catches below the minimum conservation reference size of species not subject to
  the landing obligation are not retained on board but returned to the sea, except as live bait.

Quantities are natural numbers of kilograms; percentage limits are compared exactly by cross
multiplication (no rounding), except where an allowance in kilograms is computed, which is
rounded down.

Assumptions:
* Art. 15(9) is read as allowing both borrowing (landing up to 10 % more, deducted the next year)
  and banking (carrying forward up to 10 % of unused quota, the "year-to-year flexibility"); the
  banking side is also governed by Council Regulation (EC) No 847/96, Art. 4, not modelled.
* Art. 15(8): "catches in excess of quotas" of the non-target stock are the catches minus the
  non-target quota (the whole catch if there is no quota); the deduction is 1:1 by weight.
* The de minimis percentage applies to the total annual catches of the fishery or gear concerned
  as specified in the plan; that base is an input.
-/

namespace EuLaw.Fisheries.LandingObligation

/-! ## Scope, Art. 15(1) -/

/-- Where the catch is taken. -/
inductive Area where
  | mediterranean
  | other
  deriving DecidableEq, Repr

/-- The regulatory status of a species in a fishery. -/
structure Species where
  /-- Subject to catch limits (TAC and quota). -/
  catchLimits : Bool
  /-- Subject to a minimum size under Annex III to Regulation (EC) No 1967/2006. -/
  mediterraneanMinSize : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1): the species is subject to the landing obligation in the area. -/
def subject (a : Area) (s : Species) : Bool :=
  s.catchLimits || (a == .mediterranean && s.mediterraneanMinSize)

/-- Art. 15(4): exemptions from the landing obligation. -/
inductive Exemption where
  /-- (a) fishing prohibited and identified as such in a Union act. -/
  | prohibitedSpecies
  /-- (b) scientific evidence demonstrates high survival rates. -/
  | highSurvival
  /-- (c) de minimis exemption. -/
  | deMinimis
  /-- (d) fish damaged by predators. -/
  | predatorDamaged
  deriving DecidableEq, Repr

/-- Art. 15(1) and (4): a catch may be returned to the sea if the species is not subject to the
    landing obligation, if an exemption applies, or if it is used as live bait. -/
def mayDiscard (a : Area) (s : Species) (ex : Option Exemption) (liveBait : Bool) : Bool :=
  !subject a s || ex.isSome || liveBait

/-- Art. 15(1): de minimis catches are not counted against the quota (Art. 15(5)(c), second
    subparagraph); other catches of subject species are. -/
def countedAgainstQuota (a : Area) (s : Species) (ex : Option Exemption) : Bool :=
  subject a s && ex != some .deMinimis

/-! ## De minimis, Art. 15(5)(c) and (7) -/

/-- Art. 15(5)(c): maximum de minimis percentage in year `k` of application of the landing
    obligation (`k = 0` is the first year): plus two points in the first two years, plus one
    point in the next two years. -/
def deMinimisPercent (k : Nat) : Nat :=
  if k < 2 then 7 else if k < 4 then 6 else 5

/-- Art. 15(5)(c): the de minimis discards are within the percentage of total annual catches. -/
def deMinimisLawful (k totalCatches discards : Nat) : Bool :=
  decide (discards * 100 ≤ deMinimisPercent k * totalCatches)

/-- Allowance in kilograms, rounded down. -/
def deMinimisAllowance (k totalCatches : Nat) : Nat :=
  totalCatches * deMinimisPercent k / 100

/-- After the transitional period, lawful de minimis discards are at most 5 % of catches. -/
theorem deMinimis_le_five {k total d : Nat} (hk : 4 ≤ k) (h : deMinimisLawful k total d = true) :
    d * 100 ≤ 5 * total := by
  have h := of_decide_eq_true h
  simp only [deMinimisPercent] at h
  split at h
  · omega
  · split at h <;> omega

/-- During the transitional period they are at most 7 %. -/
theorem deMinimis_le_seven {k total d : Nat} (h : deMinimisLawful k total d = true) :
    d * 100 ≤ 7 * total := by
  have h := of_decide_eq_true h
  simp only [deMinimisPercent] at h
  split at h
  · exact h
  · split at h <;> omega

/-- The percentage never increases over time. -/
theorem deMinimisPercent_antitone {j k : Nat} (h : j ≤ k) :
    deMinimisPercent k ≤ deMinimisPercent j := by
  simp only [deMinimisPercent]
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- The allowance in kilograms is lawful. -/
theorem deMinimisAllowance_lawful (k total : Nat) :
    deMinimisLawful k total (deMinimisAllowance k total) = true := by
  simp only [deMinimisLawful, deMinimisAllowance]
  apply decide_eq_true
  rw [Nat.mul_comm (deMinimisPercent k)]
  exact Nat.div_mul_le_self _ 100

/-! ## Inter-species flexibility, Art. 15(8) -/

/-- A target stock and a non-target stock caught in the same fishery. -/
structure MixedCatch where
  /-- Quota of the target species. -/
  targetQuota : Nat
  /-- Catches of the target species. -/
  targetCatch : Nat
  /-- Quota of the non-target species (0 if the Member State has no quota). -/
  nonTargetQuota : Nat
  /-- Catches of the non-target species. -/
  nonTargetCatch : Nat
  /-- The non-target stock is within safe biological limits. -/
  nonTargetSafe : Bool
  deriving DecidableEq, Repr

/-- Catches of the non-target species in excess of its quota. -/
def MixedCatch.excess (m : MixedCatch) : Nat := m.nonTargetCatch - m.nonTargetQuota

/-- Art. 15(8): 9 % of the target quota, rounded down. -/
def MixedCatch.flexCap (m : MixedCatch) : Nat := m.targetQuota * 9 / 100

/-- Art. 15(8): the quantity deducted from the target quota. -/
def MixedCatch.transfer (m : MixedCatch) : Nat :=
  if m.nonTargetSafe then min m.excess m.flexCap else 0

/-- Quota accounting after the transfer: each stock within its quota. -/
def MixedCatch.compliant (m : MixedCatch) : Bool :=
  decide (m.targetCatch + m.transfer ≤ m.targetQuota) &&
    decide (m.nonTargetCatch - m.transfer ≤ m.nonTargetQuota)

/-- The transfer is at most 9 % of the target quota. -/
theorem transfer_le_flexCap (m : MixedCatch) : m.transfer ≤ m.flexCap := by
  simp only [MixedCatch.transfer]; split <;> omega

/-- No transfer when the non-target stock is outside safe biological limits. -/
theorem transfer_unsafe (m : MixedCatch) (h : m.nonTargetSafe = false) : m.transfer = 0 := by
  simp [MixedCatch.transfer, h]

/-- With inter-species flexibility, compliant catches of the non-target species never exceed its
    quota plus 9 % of the target quota, and total catches never exceed the sum of the quotas. -/
theorem compliant_bounds (m : MixedCatch) (h : m.compliant = true) :
    m.nonTargetCatch ≤ m.nonTargetQuota + m.targetQuota * 9 / 100 ∧
      m.targetCatch + m.nonTargetCatch ≤ m.targetQuota + m.nonTargetQuota := by
  simp only [MixedCatch.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  have := transfer_le_flexCap m
  simp only [MixedCatch.flexCap] at this
  omega

/-! ## Year-to-year flexibility, Art. 15(9) -/

/-- Art. 15(9): the 10 % limit, compared exactly. -/
def withinTenPercent (quota x : Nat) : Bool := decide (x * 100 ≤ 10 * quota)

/-- Quota available next year after banking `banked` (unused quota carried forward) or
    borrowing `borrowed` (additional landings this year, deducted next year). -/
def nextYearQuota (nextQuota banked borrowed : Nat) : Nat := nextQuota + banked - borrowed

/-- Art. 15(9): the flexibility used is lawful. -/
def flexibilityLawful (quota banked borrowed : Nat) : Bool :=
  withinTenPercent quota banked && withinTenPercent quota borrowed

/-- Lawful banking moves at most 10 % of the quota into the next year. -/
theorem banking_bound {q q' b : Nat} (h : flexibilityLawful q b 0 = true) :
    nextYearQuota q' b 0 * 100 ≤ q' * 100 + 10 * q := by
  simp only [flexibilityLawful, withinTenPercent, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [nextYearQuota]; omega

/-- Lawful borrowing reduces next year's quota by at most 10 % of this year's quota. -/
theorem borrowing_bound {q q' k : Nat} (h : flexibilityLawful q 0 k = true) :
    q' * 100 ≤ nextYearQuota q' 0 k * 100 + 10 * q := by
  simp only [flexibilityLawful, withinTenPercent, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [nextYearQuota]; omega

/-! ## Undersized catches, Art. 15(11) and (12) -/

/-- Uses of a catch. -/
inductive Use where
  | directHumanConsumption
  | fishMeal
  | fishOil
  | petFood
  | foodAdditives
  | pharmaceuticals
  | cosmetics
  | liveBait
  /-- Returned to the sea. -/
  | returnedToSea
  deriving DecidableEq, Repr

/-- Art. 15(1), (11) and (12): the use of a catch is lawful. `belowMCRS`: below the minimum
    conservation reference size. `exempt`: an Art. 15(4) exemption applies. -/
def useLawful (a : Area) (s : Species) (exempt belowMCRS : Bool) (u : Use) : Bool :=
  if subject a s && !exempt then
    -- Art. 15(1): retained and landed; Art. 15(11): no direct human consumption if undersized
    u != .returnedToSea && !(belowMCRS && u == .directHumanConsumption)
  else if belowMCRS then
    -- Art. 15(12): returned to the sea, except as live bait
    u == .returnedToSea || u == .liveBait
  else true

/-- Art. 15(11): undersized catches of species subject to the landing obligation are never
    lawfully used for direct human consumption. -/
theorem undersize_not_for_consumption (a : Area) (s : Species) (ex : Bool) :
    useLawful a s ex true .directHumanConsumption = false := by
  simp only [useLawful]; split <;> simp

/-- Art. 15(1): a catch subject to the landing obligation, with no exemption, may not be
    discarded. -/
theorem no_discard (a : Area) (s : Species) (hs : subject a s = true) (b : Bool) :
    useLawful a s false b .returnedToSea = false := by
  simp [useLawful, hs]

/-- In the Mediterranean, a species with a minimum size is subject even without catch limits. -/
theorem mediterranean_minSize (s : Species) (h : s.mediterraneanMinSize = true) :
    subject .mediterranean s = true := by
  simp [subject, h]

end EuLaw.Fisheries.LandingObligation
