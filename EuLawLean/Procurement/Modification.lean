import EuLawLean.Procurement.Thresholds

/-!
# Directive 2014/24/EU: modification of contracts during their term (Art. 72)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026); Art. 72 has never
been amended (the threshold it refers to, Art. 4, is the 2026-2027 one).

* Art. 72(1)(a): review clauses and options in the initial documents, "clear, precise and
  unequivocal", whatever their value, not altering the overall nature.
* Art. 72(1)(b): additional works, services or supplies by the original contractor that have
  become necessary, where a change of contractor cannot be made for economic or technical
  reasons and would cause significant inconvenience or substantial duplication of costs; any
  increase in price may not exceed 50 % of the value of the original contract; for successive
  modifications the limit applies to the value of each modification (no circumvention).
* Art. 72(1)(c): unforeseeable circumstances, no alteration of the overall nature, increase in
  price at most 50 % of the original value, again per modification.
* Art. 72(1)(d): replacement of the contractor (review clause, succession after restructuring,
  assumption of subcontractor obligations).
* Art. 72(1)(e) with 72(4): non-substantial modifications. A modification is substantial in any
  event where it (a) would have allowed other candidates or tenders or attracted more
  participants, (b) shifts the economic balance in favour of the contractor, (c) extends the
  scope considerably, (d) replaces the contractor outside 72(1)(d). This codifies *Pressetext
  Nachrichtenagentur*, C-454/06 (EU:C:2008:351); *Finn Frogne*, C-549/14 (EU:C:2016:634),
  applies it to settlements reducing scope.
* Art. 72(2) (de minimis): without checking 72(4), a modification is allowed where its value is
  below both the Art. 4 threshold and 10 % of the initial value (services and supplies) or 15 %
  (works), without altering the overall nature; successive modifications are assessed on their
  net cumulative value.
* Art. 72(3): with an indexation clause, the updated price is the reference value.
* Art. 72(1) second subparagraph: modifications under (b) and (c) require a notice in the OJ.
* Art. 72(5): otherwise a new procurement procedure is required.

Arithmetic: euros as integers (a reduction is a negative modification); percentages compared by
cross-multiplication, exactly: `100 * v < 10 * ref`, `100 * v ≤ 50 * ref`.

Assumptions: the qualitative conditions (unforeseeability, technical reasons, overall nature,
the 72(4) tests) are findings, given as inputs.
-/

namespace EuLaw.Procurement.Modification

open EuLaw.Procurement

/-- The contract being modified. -/
structure Contract where
  procurement : Procurement
  /-- Initial contract value, net of VAT. -/
  initialValue : Nat
  /-- Art. 72(3): updated price under an indexation clause, if any. -/
  indexedValue : Option Nat := none
  deriving Repr

/-- Art. 72(3): the reference value. -/
def Contract.reference (c : Contract) : Nat := c.indexedValue.getD c.initialValue

/-- Art. 72(2)(ii): 15 % for works, 10 % for services and supplies. -/
def deMinimisPct (c : Contract) : Nat :=
  if c.procurement.type = .works then 15 else 10

/-- The net cumulative value of successive modifications (Art. 72(2) last sentence): signed
    changes in euros, net of each other. -/
def netValue (mods : List Int) : Nat := (mods.foldl (· + ·) 0).natAbs

/-- Art. 72(2): the de minimis safe harbour for a list of successive modifications. -/
def deMinimis (t : Thresholds) (c : Contract) (mods : List Int) (altersNature : Bool) : Bool :=
  !altersNature &&
  decide (netValue mods < t.threshold c.procurement) &&
  decide (100 * netValue mods < deMinimisPct c * c.reference)

/-- Art. 72(1)(b) and (c): the 50 % cap, applied to one modification. -/
def withinHalf (c : Contract) (increase : Nat) : Bool :=
  decide (100 * increase ≤ 50 * c.reference)

/-- The grounds of Art. 72(1) and (2), with the facts the authority found. -/
inductive Ground where
  /-- (a): review clause or option meeting the conditions. -/
  | reviewClause (clearPreciseUnequivocal altersNature : Bool)
  /-- (b): additional works, services or supplies. -/
  | additional (cannotChange significantInconvenience : Bool) (increase : Nat)
  /-- (c): unforeseeable circumstances. -/
  | unforeseen (unforeseeable altersNature : Bool) (increase : Nat)
  /-- (d): replacement of the contractor in one of the three cases. -/
  | replacement (permittedCase : Bool)
  /-- (e) with (4): `materiallyDifferent` and the four presumptions of 72(4)(a) to (d). -/
  | notSubstantial (materiallyDifferent otherCandidates economicBalance considerableScope
      newContractor : Bool)
  /-- 72(2): the net cumulative values of the modifications made so far, this one included. -/
  | deMinimis (mods : List Int) (altersNature : Bool)
  deriving Repr

/-- Art. 72: the modification is allowed without a new procedure. -/
def allowed (t : Thresholds) (c : Contract) : Ground → Bool
  | .reviewClause clear alters => clear && !alters
  | .additional cannot inconv inc => cannot && inconv && withinHalf c inc
  | .unforeseen unf alters inc => unf && !alters && withinHalf c inc
  | .replacement ok => ok
  | .notSubstantial md a b sc nc => !(md || a || b || sc || nc)
  | .deMinimis mods alters => deMinimis t c mods alters

/-- Art. 72(1) second subparagraph: a notice must be published for (b) and (c). -/
def needsNotice : Ground → Bool
  | .additional .. | .unforeseen .. => true
  | _ => false

/-! ## Theorems -/

/-- The de minimis safe harbour stays below the Art. 4 threshold. -/
theorem deMinimis_lt_threshold (t : Thresholds) (c : Contract) (mods : List Int) (a : Bool)
    (h : deMinimis t c mods a = true) : netValue mods < t.threshold c.procurement := by
  simp [deMinimis] at h; exact h.1.2

/-- The de minimis safe harbour stays below 15 % of the reference value (10 % for services and
    supplies). -/
theorem deMinimis_lt_15 (t : Thresholds) (c : Contract) (mods : List Int) (a : Bool)
    (h : deMinimis t c mods a = true) : 100 * netValue mods < 15 * c.reference := by
  simp [deMinimis] at h
  have h2 := h.2
  have : deMinimisPct c ≤ 15 := by unfold deMinimisPct; split <;> omega
  exact Nat.lt_of_lt_of_le h2 (Nat.mul_le_mul_right _ this)

theorem deMinimis_services_lt_10 (t : Thresholds) (c : Contract) (mods : List Int) (a : Bool)
    (hw : c.procurement.type ≠ .works) (h : deMinimis t c mods a = true) :
    100 * netValue mods < 10 * c.reference := by
  simp [deMinimis, deMinimisPct, hw] at h; exact h.2

/-- Smaller is safer: a modification with a smaller net value than one inside the de minimis
    safe harbour is inside it too. -/
theorem deMinimis_mono (t : Thresholds) (c : Contract) (m m' : List Int) (a : Bool)
    (hle : netValue m' ≤ netValue m) (h : deMinimis t c m a = true) :
    deMinimis t c m' a = true := by
  simp [deMinimis] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨⟨h1, by omega⟩, Nat.lt_of_le_of_lt (Nat.mul_le_mul_left 100 hle) h3⟩

/-- Under (b) or (c), each increase is at most half the reference value. -/
theorem allowed_half (t : Thresholds) (c : Contract) (x y : Bool) (inc : Nat)
    (h : allowed t c (.additional x y inc) = true ∨ allowed t c (.unforeseen x y inc) = true) :
    2 * inc ≤ c.reference := by
  rcases h with h | h <;> simp [allowed, withinHalf] at h <;> omega

/-- The 50 % cap is per modification, not cumulative: two successive modifications of 50 %
    each are both within the cap and together double the contract value (the Directive only
    forbids such a sequence when it aims at circumvention, which is a finding). By contrast, the
    de minimis rule is cumulative. -/
theorem half_not_cumulative :
    let c : Contract := { procurement := ⟨.works, .subCentral, false, true⟩,
                          initialValue := 2000000 }
    withinHalf c 1000000 = true ∧ withinHalf c 1000000 = true ∧
    1000000 + 1000000 = c.reference := by decide

/-- *Pressetext*, Art. 72(4): a modification meeting one of the four presumptions is never
    allowed as non-substantial. -/
theorem presumption_substantial (t : Thresholds) (c : Contract) (md a b sc nc : Bool)
    (h : a = true ∨ b = true ∨ sc = true ∨ nc = true) :
    allowed t c (.notSubstantial md a b sc nc) = false := by
  rcases h with h | h | h | h <;> simp [allowed, h]

/-- Indexation can only widen the safe harbours when the updated price is higher. -/
theorem indexation_widens (c : Contract) (v : Nat) (inc : Nat) (hv : c.initialValue ≤ v)
    (h : withinHalf { c with indexedValue := none } inc = true) :
    withinHalf { c with indexedValue := some v } inc = true := by
  unfold withinHalf Contract.reference at *
  simp only [Option.getD, decide_eq_true_eq] at *
  omega

/-! ## Tests -/

-- A EUR 2 000 000 IT services contract of a ministry (central threshold EUR 140 000).
def itContract : Contract :=
  { procurement := ⟨.services, .central, false, true⟩, initialValue := 2000000 }
-- EUR 130 000 extra: below 140 000 and below 10 % (200 000): de minimis.
#guard allowed thresholds2026 itContract (.deMinimis [130000] false)
-- EUR 150 000: below 10 % but above the threshold: not de minimis.
#guard !allowed thresholds2026 itContract (.deMinimis [150000] false)
-- Two modifications of +100 000 and +60 000 (net 160 000): over the threshold together.
#guard !allowed thresholds2026 itContract (.deMinimis [100000, 60000] false)
-- +100 000 and -40 000: net 60 000: fine.
#guard allowed thresholds2026 itContract (.deMinimis [100000, -40000] false)
-- A EUR 20 000 000 motorway works contract: 15 % is 3 000 000, but the threshold 5 404 000 is
-- higher, so the de minimis cap is 15 %: EUR 2 900 000 is fine, 3 000 000 is not.
def roadContract : Contract :=
  { procurement := ⟨.works, .subCentral, false, true⟩, initialValue := 20000000 }
#guard allowed thresholds2026 roadContract (.deMinimis [2900000] false)
#guard !allowed thresholds2026 roadContract (.deMinimis [3000000] false)
-- Unforeseen geological conditions: EUR 8 000 000 extra (40 %) is allowed under (c), with a
-- notice; EUR 11 000 000 (55 %) is not.
#guard allowed thresholds2026 roadContract (.unforeseen true false 8000000)
#guard needsNotice (.unforeseen true false 8000000)
#guard !allowed thresholds2026 roadContract (.unforeseen true false 11000000)
-- With indexation to EUR 23 000 000, 11 000 000 is below 50 %.
#guard allowed thresholds2026 { roadContract with indexedValue := some 23000000 }
  (.unforeseen true false 11000000)
-- A price increase in favour of the contractor not provided for: substantial.
#guard !allowed thresholds2026 roadContract (.notSubstantial false false true false false)

end EuLaw.Procurement.Modification
