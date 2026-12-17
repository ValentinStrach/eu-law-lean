import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1945/81: investment aids for pig production

Source: Council Regulation (EEC) No 1945/81 of 30 June 1981 restricting investment aids for pig
production, OJ L 197, 20.7.1981, p. 31, ELI <http://data.europa.eu/eli/reg/1981/1945/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31981R1945>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 3: entry into force on the third day following publication, 23 July 1981 for the OJ of
  20 July 1981.

## Provisions modelled

* Art. 1(1): aid prohibited except for the investment volume needed to reach 550 pig places per
  farm, and, even where the Commission adjusts that limit for a farm development plan, no aid
  above 1 000 pig places. Both boundaries are proved on both sides, and the adjusted limit is
  proved never above 1 000.
* Art. 2: the new Art. 9(2) of Directive 72/159/EEC, aid to pig-farming investment under
  Article 8(1)(b) and (c) only if the farm can produce at least 35 % of the feedingstuffs it
  consumes, the boundary proved.
* Art. 3: entry into force three days after publication under Regulation 1182/71, proved to end
  on 23 July 1981.

## Assumptions and readings

* Pig places are counted as the existing places plus those the aided investment adds.
* The Commission's power to adjust is modelled as a Boolean "adjusted" case, with the exact
  figure of 1 000 kept as an absolute cap; the condition of a comparable earned income for
  1.75 man-work units is a justification the text gives the Commission, not a computable test.
* The feedingstuffs share is a whole percentage.
* Not modelled: the detailed rules of application (Art. 1(2), procedure of Art. 18 of Directive
  72/159/EEC).
-/

namespace EuLaw.Agriculture.PigInvestmentAids

open EuLaw.Time

/-! ## Art. 1(1): limits on the aided investment -/

/-- Art. 1(1): the aid limit, 550 pig places per farm. -/
def aidLimitPlaces : Nat := 550

/-- Art. 1(1): the absolute limit, 1 000 pig places. -/
def absoluteLimitPlaces : Nat := 1000

/-- The pig places of a farm after an aided investment. -/
def pigPlaces (existing added : Nat) : Nat :=
  existing + added

/-- The limit that applies: 550, or 1 000 where the Commission adjusted it for a development
    plan. -/
def limitPlaces (adjusted : Bool) : Nat :=
  if adjusted then absoluteLimitPlaces else aidLimitPlaces

/-- Art. 1(1): aid only for the investment that leaves the farm within the applicable limit. -/
def aidAllowed (existing added : Nat) (adjusted : Bool) : Bool :=
  decide (pigPlaces existing added ≤ limitPlaces adjusted)

/-- The adjustment raises the limit to 1 000. -/
theorem adjusted_limit : limitPlaces true = 1000 := rfl

/-- The standard limit is 550. -/
theorem standard_limit : limitPlaces false = 550 := rfl

/-- The adjusted limit is never above 1 000. -/
theorem adjusted_never_above_absolute (b : Bool) : limitPlaces b ≤ absoluteLimitPlaces := by
  cases b <;> decide

/-- Exactly 550 places: allowed. -/
theorem at_550 : aidAllowed 450 100 false = true := by decide

/-- 551 places: refused. -/
theorem above_550 : aidAllowed 450 101 false = false := by decide

/-- 1 000 places under an adjustment: allowed. -/
theorem at_1000_adjusted : aidAllowed 900 100 true = true := by decide

/-- 1 001 places under an adjustment: refused. -/
theorem above_1000_adjusted : aidAllowed 900 101 true = false := by decide

/-- Without an adjustment, 1 000 places are far above the 550 limit. -/
theorem at_1000_not_adjusted : aidAllowed 900 100 false = false := by decide

/-- A standard aided investment never exceeds 550 places. -/
theorem standard_aid_within_limit (e a : Nat) (h : aidAllowed e a false = true) :
    pigPlaces e a ≤ aidLimitPlaces := by
  unfold aidAllowed at h
  rw [decide_eq_true_eq] at h
  simpa [limitPlaces, aidLimitPlaces] using h

/-- Even an adjusted one never exceeds 1 000 places. -/
theorem adjusted_aid_within_absolute (e a : Nat) (h : aidAllowed e a true = true) :
    pigPlaces e a ≤ absoluteLimitPlaces := by
  unfold aidAllowed at h
  rw [decide_eq_true_eq] at h
  simpa [limitPlaces, absoluteLimitPlaces] using h

/-! ## Art. 2: self-produced feedingstuffs -/

/-- Art. 2 (new Art. 9(2) of Directive 72/159/EEC): the farm must be able to produce at least
    35 % of the feedingstuffs its pigs consume, as a whole percentage. -/
def feedingstuffsShareOk (sharePct : Nat) : Bool :=
  decide (35 ≤ sharePct)

/-- Exactly 35 %: enough. -/
theorem at_35 : feedingstuffsShareOk 35 = true := by decide

/-- 34 %: not enough. -/
theorem below_35 : feedingstuffsShareOk 34 = false := by decide

/-- More is enough. -/
theorem above_35 : feedingstuffsShareOk 50 = true := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 197 of 20 July 1981. -/
def publication : Date := ⟨1981, 7, 20⟩

/-- Art. 3: the third day following publication, as a Regulation 1182/71 period of days
    (holidays are a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- The deadline is never earlier than three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

/-- With no holidays, 20 July 1981 (a Monday) gives 23 July 1981. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1981, 7, 23⟩ : Date).toDays := by
  decide

/-- The Regulation was adopted on 30 June 1981, before its publication. -/
def adoptionDate : Date := ⟨1981, 6, 30⟩

theorem adoption_before_publication : adoptionDate < publication := by decide

end EuLaw.Agriculture.PigInvestmentAids
