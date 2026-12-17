import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 3541/85: classification of peat mixtures

Source: Council Regulation (EEC) No 3541/85 of 12 December 1985 on the classification of goods
under subheading 27.03 A of the Common Customs Tariff, OJ L 338, 17.12.1985, p. 1, ELI
<http://data.europa.eu/eli/reg/1985/3541/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31985R3541>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on the twenty-first day following publication of 17 December 1985.

## Provisions modelled

* Art. 1: the classification under 27.03 A of mixtures of peat (not less than 75 % turf by
  weight) with other substances whose total K2O, N and P2O5 content does not exceed 3 % by
  weight. Both conditions are proved necessary: exactly 75 % with exactly 3 % is classified,
  74.99 % is not, 3.01 % is not.
* Art. 2: entry into force on the twenty-first day following publication, a Regulation 1182/71
  period, proved to fall on 7 January 1986 and bounded below by 21 days.

## Assumptions and readings

* Shares and contents are in basis points by weight (75 % is 7500).
* The classification code itself (27.03 A) is recorded in the docstring; the model decides
  whether a mixture falls under it.
-/

namespace EuLaw.Customs.PeatClassification

open EuLaw.Time

/-! ## Art. 1: the two conditions -/

/-- Art. 1: the minimum share of turf, 75 % by weight. -/
def minTurfShareBp : Nat := 7500

/-- Art. 1: the maximum total fertiliser content (K2O, N, P2O5), 3 % by weight. -/
def maxFertiliserBp : Nat := 300

/-- Art. 1: a mixture is classified under 27.03 A when the turf share reaches 75 % and the
    fertiliser content does not exceed 3 %. -/
def classifiedAsPeat (turfShareBp fertiliserBp : Nat) : Bool :=
  decide (minTurfShareBp ≤ turfShareBp) && decide (fertiliserBp ≤ maxFertiliserBp)

/-- Exactly 75 % and exactly 3 %: classified. -/
theorem at_both_limits : classifiedAsPeat 7500 300 = true := by decide

/-- Just below 75 %: not classified. -/
theorem below_turf_share : classifiedAsPeat 7499 300 = false := by decide

/-- Just above 3 %: not classified. -/
theorem above_fertiliser : classifiedAsPeat 7500 301 = false := by decide

/-- Pure peat: classified. -/
theorem pure_peat : classifiedAsPeat 10000 0 = true := by decide

/-- Both conditions are necessary. -/
theorem needs_both (ts fs : Nat) (h : classifiedAsPeat ts fs = true) :
    7500 ≤ ts ∧ fs ≤ 300 := by
  simp only [classifiedAsPeat, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2⟩

/-! ## Art. 2: entry into force -/

/-- OJ L 338 of 17 December 1985. -/
def publication : Date := ⟨1985, 12, 17⟩

/-- Art. 2: the twenty-first day following publication, as a Regulation 1182/71 period
    (holidays are a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 21)

/-- With no holidays, 17 December 1985 gives 7 January 1986. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1986, 1, 7⟩ : Date).toDays := by
  decide

/-- The deadline never falls before 21 days after publication. -/
theorem twenty_one_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 21 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 21

end EuLaw.Customs.PeatClassification
