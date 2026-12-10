/-!
# Decision (EU) 2015/1814: the Market Stability Reserve (MSR)

Source: consolidated version 02015D1814-20261117 (17 November 2026), retrieved from CELLAR on
10 December 2026, incorporating Directive (EU) 2023/959 (M3) and Decision (EU) 2026/2402 of
21 October 2026 (M4, OJ L 28.10.2026, in force 17 November 2026), which changes the ETS2 section
only.

## ETS (Art. 1), checked against the text

* Art. 1(4): the Commission publishes the total number of allowances in circulation (TNAC) of a
  year by 1 June of the following year.
* Art. 1(5): if the TNAC "is between 833 million and 1 096 million", the difference between the
  TNAC and 833 million is placed in the reserve over 12 months from 1 September; above
  1 096 million, 12 % of the TNAC, "doubled" (24 %) until 31 December 2030.
* Art. 1(5a): from 2023, allowances in the reserve above 400 million are no longer valid.
* Art. 1(6): if the TNAC is less than 400 million, 100 million allowances are released (all, if
  fewer are held).
* Art. 1(7): if (6) does not apply and the Art. 29a(1) price condition is met, 75 million are
  released.

Correction to the brief: "24 % of TNAC above 833 million" is not the rule. Between 833 and
1 096 million the intake is the excess over 833 million (so the TNAC is brought back to exactly
833 million); only above 1 096 million is it 24 % of the whole TNAC (12 % from 2031). "Nothing
below 400 million" is also imprecise: there is no intake at or below 833 million, and below
400 million there is a release of 100 million. The two intake rules meet almost continuously at
1 096 million (263 000 000 and 263 040 000), but after 2030 the halved rate makes the intake fall
by half just above 1 096 million (`intake_cliff_after_2030`).

## ETS2 (Art. 1a), as amended by Decision 2026/2402

* Art. 1a(2), (9): placing operates from 1 September 2028; from 1 September 2029 where a
  condition of Art. 30k(1) of the Directive was met (an input here: Regulation (EU) 2026/667
  postponed ETS2 by applying Art. 30k(2) directly, without saying whether Art. 1a(9) applies).
* Art. 1a(4) (2026/2402): TNAC = cumulative ETS2 allowances issued minus verified ETS2 emissions
  from 1 January 2028; first publication by 1 June 2028.
* Art. 1a(5): above 440 million, 100 million placed in the reserve. New second subparagraph
  (2026/2402): between 210 and 260 million, an additional release of
  100 million - 2 x (TNAC - 210 million).
* Art. 1a(6): below 210 million, 100 million released.
* Art. 1a(7) (2026/2402): price-triggered releases under Art. 30h of the Directive, plus 20 million
  more for an Art. 30h(2) release (see `EuLaw.Climate.ETS2`).

Arithmetic: allowances are natural numbers; 24 % and 12 % of the TNAC are rounded down
(assumption: the Decision does not say). Releases are capped by the reserve's holdings, as the
Decision says for Art. 1(6) and 1a(6); the cap is assumed for the 210-260 million release too.

Pending, not modelled: COM(2026) 616 (2026/0212(COD)) would also amend the MSR.
-/

namespace EuLaw.Climate.MSR

/-- Art. 1(5): the intake rate above 1 096 million, in percent: 24 % until 2030, 12 % after. -/
def topRate (y : Nat) : Nat := if y ≤ 2030 then 24 else 12

/-- Art. 1(5): allowances placed in the reserve in the twelve months from 1 September of year
    `y`, given the TNAC published that year. -/
def intake (tnac y : Nat) : Nat :=
  if 1096000000 < tnac then tnac * topRate y / 100
  else if 833000000 ≤ tnac then tnac - 833000000
  else 0

/-- Art. 1(6), (7): allowances released from a reserve holding `reserve`; `priceTrigger` is the
    Art. 29a(1) condition. -/
def release (tnac reserve : Nat) (priceTrigger : Bool) : Nat :=
  if tnac < 400000000 then min 100000000 reserve
  else if priceTrigger then min 75000000 reserve
  else 0

/-- Art. 1(5a): the valid holdings of the reserve. -/
def validHoldings (reserve : Nat) : Nat := min reserve 400000000

/-- Art. 1a(2), (9): the first year of ETS2 intake. -/
def ets2FirstIntakeYear (art30k1ConditionMet : Bool) : Nat :=
  if art30k1ConditionMet then 2029 else 2028

/-- Art. 1a(5), first subparagraph: ETS2 intake. -/
def ets2Intake (tnac : Nat) : Nat := if 440000000 < tnac then 100000000 else 0

/-- Art. 1a(5), second subparagraph, and 1a(6): ETS2 release (quantity-based). -/
def ets2Release (tnac reserve : Nat) : Nat :=
  if tnac < 210000000 then min 100000000 reserve
  else if tnac ≤ 260000000 then min (100000000 - 2 * (tnac - 210000000)) reserve
  else 0

/-! ## Theorems -/

/-- No intake at or below 833 million. -/
theorem intake_zero (tnac y : Nat) (h : tnac < 833000000) : intake tnac y = 0 := by
  simp only [intake]; split <;> (try split) <;> omega

/-- Between 833 and 1 096 million, the intake brings the TNAC back to 833 million exactly. -/
theorem intake_middle (tnac y : Nat) (h1 : 833000000 ≤ tnac) (h2 : tnac ≤ 1096000000) :
    tnac - intake tnac y = 833000000 := by
  simp only [intake]; split <;> (try split) <;> omega

/-- The intake never exceeds the TNAC. -/
theorem intake_le (tnac y : Nat) : intake tnac y ≤ tnac := by
  simp only [intake, topRate]
  repeat (first | omega | split)

/-- Until 2030, a higher TNAC never gives a smaller intake (24 % of 1 096 million exceeds
    1 096 - 833 million). -/
theorem intake_mono_until_2030 {a b : Nat} (y : Nat) (hy : y ≤ 2030) (h : a ≤ b) :
    intake a y ≤ intake b y := by
  simp only [intake, topRate, hy, ite_true]
  repeat (first | omega | split)

/-- After 2030 the intake is not monotone: one allowance more in circulation above
    1 096 million halves the intake (counterexample). -/
theorem intake_cliff_after_2030 :
    intake 1096000000 2031 = 263000000 ∧ intake 1096000001 2031 = 131520000 := by decide

/-- Until 2030 the two bands nearly meet at 1 096 million. -/
theorem intake_near_continuous :
    intake 1096000000 2030 = 263000000 ∧ intake 1096000001 2030 = 263040000 := by decide

/-- Intake and quantity-based release never happen in the same year. -/
theorem no_intake_and_release (tnac y reserve : Nat) :
    intake tnac y = 0 ∨ release tnac reserve false = 0 := by
  simp only [intake, release]
  by_cases h : tnac < 400000000
  · left; split <;> (try split) <;> omega
  · right; simp [h]

/-- Art. 1(6): the release is at most 100 million and never more than the reserve. -/
theorem release_le (tnac reserve : Nat) (p : Bool) :
    release tnac reserve p ≤ 100000000 ∧ release tnac reserve p ≤ reserve := by
  simp only [release]; split <;> (try split) <;> omega

/-- Art. 1(5a): the valid holdings never exceed 400 million. -/
theorem validHoldings_le (r : Nat) : validHoldings r ≤ 400000000 := Nat.min_le_right _ _

/-- ETS2: the release never increases with the TNAC (with the 2026/2402 graduated band it is
    continuous at 210 million and reaches zero at 260 million). -/
theorem ets2Release_antitone (reserve : Nat) {a b : Nat} (h : a ≤ b) :
    ets2Release b reserve ≤ ets2Release a reserve := by
  simp only [ets2Release]
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- ETS2: the graduated release starts at 100 million and ends at zero. -/
theorem ets2Release_ends :
    ets2Release 210000000 1000000000 = 100000000 ∧ ets2Release 260000000 1000000000 = 0 := by
  decide

/-- ETS2: intake and release never happen in the same year. -/
theorem ets2_no_intake_and_release (tnac reserve : Nat) :
    ets2Intake tnac = 0 ∨ ets2Release tnac reserve = 0 := by
  simp only [ets2Intake, ets2Release]
  by_cases h : 440000000 < tnac
  · right; split <;> (try split) <;> omega
  · left; simp [h]

/-- ETS2: at most 100 million is released on quantity grounds. -/
theorem ets2Release_le (tnac reserve : Nat) : ets2Release tnac reserve ≤ 100000000 := by
  simp only [ets2Release]; split <;> (try split) <;> omega

end EuLaw.Climate.MSR
