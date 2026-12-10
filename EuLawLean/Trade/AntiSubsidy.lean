import EuLawLean.Trade.Measures

/-!
# Basic Anti-Subsidy Regulation (EU) 2016/1037: basics

Source: Regulation (EU) 2016/1037 of the European Parliament and of the Council of 8 June 2016
on protection against subsidised imports from countries not members of the European Union
(codification), OJ L 176, 30.6.2016, p. 55, consolidated version 02016R1037-20200811 retrieved
from CELLAR on 10 December 2026. Amended by Regulation (EU) 2018/825 and Commission Delegated
Regulation (EU) 2020/1173 (pre-disclosure, Art. 29a: four weeks); no later amendment and no
pending proposal on 10 December 2026. (The Foreign Subsidies Regulation (EU) 2022/2560 is a
separate instrument and is not modelled here.)

* Art. 6(b): a government loan confers a benefit equal to the difference between what the firm
  pays and what it would pay on a comparable commercial loan.
* Art. 7(1): the amount of countervailable subsidy is determined per unit exported to the Union;
  application fees and export charges specifically intended to offset the subsidy may be
  deducted. Art. 7(2): a subsidy not granted by reference to quantities is allocated over the
  production, sales or exports during the investigation period. Art. 7(3): a subsidy linked to
  fixed assets is spread over the normal depreciation period.
* Art. 10(6) (standing) and Art. 10(9) (1 % individual, 3 % collective) mirror Art. 5(4) and (7)
  of Regulation 2016/1036 (the same functions are reused from `EuLaw.Trade.Measures`).
* Art. 14(3), (5): immediate termination if the subsidy is de minimis: less than 1 % ad valorem,
  or 2 % for imports from developing countries.
* Art. 14(4): for developing countries the volume is also negligible below 4 % of total Union
  imports of the like product, unless the developing countries individually below 4 %
  collectively account for more than 9 %.
* Art. 12(1) and Art. 15(1) (as amended by 2018/825): the duty "shall not exceed" the amount of
  countervailable subsidies, and corresponds to it; a lower duty adequate to remove injury is
  imposed only where the Commission can clearly conclude that it is not in the Union's interest
  to set the duty at the full subsidy amount. This reverses the default of the Anti-Dumping
  Regulation (lesser duty by default, Art. 9(4)).
* Art. 12(1): provisional duties no earlier than 60 days and no later than nine months from
  initiation. Art. 11(9): investigation concluded within 13 months.
* Art. 18(1): expiry after five years, as in anti-dumping.

Amounts are in cents and basis points; the developing-country status is an input.
-/

namespace EuLaw.Trade.AntiSubsidy

open EuLaw.Trade.Measures

/-! ## Amount of subsidy (Arts. 6, 7) -/

/-- Art. 6(b): benefit of a government loan over a period: interest that would be paid on a
    comparable commercial loan less interest actually paid (0 if none). -/
def loanBenefit (commercialInterest governmentInterest : Nat) : Nat :=
  commercialInterest - governmentInterest

/-- Art. 7(3): the part of a fixed-asset subsidy attributable to one year of the normal
    depreciation period (straight line, rounded down). -/
def depreciationShare (subsidy depreciationYears : Nat) : Nat := subsidy / depreciationYears

/-- Art. 7(1), (2): subsidy per unit: total benefit less deductible fees and offsetting export
    charges, allocated over the relevant volume (rounded down). -/
def perUnit (benefit fees exportCharges volume : Nat) : Nat :=
  (benefit - fees - exportCharges) / volume

/-- Ad valorem subsidy rate, in basis points of the CIF price (rounded down). -/
def adValoremBp (perUnitSubsidy cif : Nat) : Nat := perUnitSubsidy * 10000 / cif

/-! ## Termination (Art. 14) -/

/-- Art. 14(5): de minimis threshold in basis points. -/
def deMinimisBp (developing : Bool) : Nat := if developing then 200 else 100

/-- Art. 14(5): the amount is de minimis. -/
def deMinimis (developing : Bool) (rateBp : Nat) : Bool := decide (rateBp < deMinimisBp developing)

/-- A developing country's share of total Union imports of the like product. -/
structure DevImports where
  country : String
  imports : Nat
  deriving DecidableEq, Repr

/-- Sum of the developing-country imports individually below 4 % of total imports. -/
def devSmallTotal (totalImports : Nat) : List DevImports → Nat
  | [] => 0
  | c :: l => (if 100 * c.imports < 4 * totalImports then c.imports else 0) +
      devSmallTotal totalImports l

/-- Art. 14(4) second sentence: the volume from a developing country is negligible below 4 % of
    total imports, unless the developing countries below 4 % together exceed 9 %. -/
def devNegligible (totalImports : Nat) (all : List DevImports) (c : DevImports) : Bool :=
  decide (100 * c.imports < 4 * totalImports) &&
  !decide (9 * totalImports < 100 * devSmallTotal totalImports all)

/-! ## Amount of the duty (Art. 12(1), 15(1)) -/

/-- Findings that decide the countervailing duty. -/
structure CVDFindings where
  subsidyBp : Nat
  injuryBp : Nat
  developing : Bool := false
  /-- The Commission clearly concludes that a duty at the full subsidy amount is not in the
      Union's interest (Art. 15(1) fourth subparagraph). -/
  notInUnionInterest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(3), 15(1): the countervailing duty in basis points. -/
def CVDFindings.duty (f : CVDFindings) : Nat :=
  if deMinimis f.developing f.subsidyBp then 0
  else if f.notInUnionInterest then min f.subsidyBp f.injuryBp
  else f.subsidyBp

/-! ## Time limits -/

/-- Art. 12(1): provisional duties no later than nine months from initiation. -/
def provisionalMaxMonths : Nat := 9

/-- Art. 11(9): investigation concluded within 13 months. -/
def investigationMaxMonths : Nat := 13

/-! ## Theorems -/

/-- Art. 15(1) third subparagraph: the countervailing duty never exceeds the subsidy amount. -/
theorem duty_le_subsidy (f : CVDFindings) : f.duty ≤ f.subsidyBp := by
  unfold CVDFindings.duty; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _

/-- Art. 15(1): by default (no Union-interest finding), the full subsidy is countervailed, even
    if the injury margin is lower. -/
theorem duty_full_by_default (f : CVDFindings) (h : f.notInUnionInterest = false)
    (hd : deMinimis f.developing f.subsidyBp = false) : f.duty = f.subsidyBp := by
  simp [CVDFindings.duty, h, hd]

/-- Contrast with anti-dumping: for the same margin and injury margin, above both de minimis
    thresholds, the default anti-dumping duty (lesser duty, no raw-material exception) is never
    higher than the default countervailing duty. -/
theorem ad_default_le_cvd_default (m i : Nat) (hm : 200 ≤ m) :
    ({ dumpingBp := m, injuryBp := i } : DutyFindings).duty ≤
      ({ subsidyBp := m, injuryBp := i } : CVDFindings).duty := by
  have h1 : ¬ m < 200 := by omega
  have h2 : ¬ m < 100 := by omega
  simp [DutyFindings.duty, DutyFindings.lesserDutyApplies, Measures.deMinimis,
    Measures.deMinimisBp, CVDFindings.duty, deMinimis, deMinimisBp, h1, h2]
  exact Nat.min_le_left _ _

/-- Art. 14(5): the developing-country threshold is higher: a rate de minimis for other countries
    is de minimis for developing countries. -/
theorem deMinimis_developing (r : Nat) (h : deMinimis false r = true) : deMinimis true r = true := by
  simp [deMinimis, deMinimisBp] at *; omega

/-- Art. 14(4): a developing country at 4 % or more of total imports is not negligible under the
    second sentence. -/
theorem devNotNegligible_of_share (t : Nat) (all : List DevImports) (c : DevImports)
    (h : 4 * t ≤ 100 * c.imports) : devNegligible t all c = false := by
  simp [devNegligible]; omega

/-! ## Examples -/

-- Loan of 1 000 000 at 1 % instead of 5 % for a year: benefit 40 000; allocated over
-- 20 000 units, less 4 000 of fees: 1.80 per unit; CIF price 60.00: 3.00 %.
#guard loanBenefit 50000 10000 == 40000
#guard perUnit 40000 4000 0 20000 == 1
#guard perUnit 4000000 400000 0 20000 == 180
#guard adValoremBp 180 6000 == 300
-- 1.5 %: de minimis for a developing country, not otherwise.
#guard deMinimis true 150 && !deMinimis false 150
-- Subsidy 12 %, injury 8 %: 12 % by default, 8 % only on a Union-interest finding.
#guard (CVDFindings.duty { subsidyBp := 1200, injuryBp := 800 }) == 1200
#guard (CVDFindings.duty { subsidyBp := 1200, injuryBp := 800, notInUnionInterest := true }) == 800
-- Developing countries: total imports 1000; A 3 %, B 3.5 %, C 3 %: together 9.5 % > 9 %, so
-- none is negligible; with C absent, A is negligible.
#guard !devNegligible 1000 [⟨"A", 30⟩, ⟨"B", 35⟩, ⟨"C", 30⟩] ⟨"A", 30⟩
#guard devNegligible 1000 [⟨"A", 30⟩, ⟨"B", 35⟩] ⟨"A", 30⟩

end EuLaw.Trade.AntiSubsidy
