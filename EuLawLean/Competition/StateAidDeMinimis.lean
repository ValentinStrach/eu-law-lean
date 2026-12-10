import EuLawLean.Time.Calendar
import EuLawLean.Competition.MergerThresholds

/-!
# State aid de minimis: Regulations (EU) 2023/2831 and 2023/2832

Sources, retrieved from CELLAR on 10 December 2026 (both unamended; the only consolidated
versions are the original texts of 15 December 2023):
* Commission Regulation (EU) 2023/2831 of 13 December 2023 on the application of Articles 107
  and 108 TFEU to de minimis aid, OJ L, 2023/2831, 15.12.2023,
  <http://publications.europa.eu/resource/celex/32023R2831>.
* Commission Regulation (EU) 2023/2832 of 13 December 2023 on de minimis aid granted to
  undertakings providing services of general economic interest (SGEI), OJ L, 2023/2832,
  15.12.2023, <http://publications.europa.eu/resource/celex/32023R2832>.

* 2023/2831 Art. 3(2): the total de minimis aid granted per Member State to a single undertaking
  shall not exceed EUR 300 000 over any period of 3 years (rolling, no longer three fiscal years
  as under Regulation 1407/2013). Art. 3(3): aid is granted when the legal right to receive it
  is conferred. Art. 3(5): gross grant equivalent, before tax. Art. 3(7): where new aid would
  exceed the ceiling, that new aid does not benefit from the Regulation (not only the excess).
  Art. 3(8) and (9): mergers and splits. Art. 8: in force from 1 January 2024, applies until
  31 December 2030; Art. 7(3): six further months of grants after expiry.
* 2023/2832 Art. 3(2): EUR 750 000 over any period of 3 years for a single undertaking providing
  SGEI.
* Cumulation: 2023/2831 Art. 5(1) and 2023/2832 Art. 5(1) allow cumulation of the two kinds of
  de minimis aid without stating a joint ceiling, unlike 2023/2831 Art. 5(2), which caps
  cumulation with agricultural and fisheries de minimis aid at the EUR 300 000 ceiling. The
  model reads each ceiling as applying to aid under its own Regulation (so a single undertaking
  may in principle receive EUR 300 000 general and EUR 750 000 SGEI de minimis aid). This is a
  reading of the text, to be checked against Commission practice.
* Art. 6(1) of both: central register from 1 January 2026.

Brief check: EUR 300 000 and EUR 750 000 over three years from 1 January 2024 are confirmed.
Related ceilings, not modelled: agriculture (Regulation 1408/2013 as amended by 2024/3118):
EUR 50 000 over any period of 3 years plus a national cap; fisheries (Regulation 717/2014 as
amended by 2023/2391): EUR 30 000, or EUR 40 000 with a national central register, over three
fiscal years.

## Status on 10 December 2026

No amendment adopted or proposed by the Commission. A Latvian-Bulgarian non-paper for the
Competitiveness Council of 24 September 2026 asks the Commission to consider raising the general
ceiling to EUR 1 000 000; this is a request only.

## Modelling

Amounts are natural numbers of euros (gross grant equivalent). The beneficiary is one single
undertaking (Art. 2(2)), an input. The rolling window: an earlier grant on date `g` counts
towards a new grant on date `d` if `g ≤ d` and `d` is before the same date three years after `g`
(`g.addMonths 36`), so that the period from `g` to `d` is shorter than 3 years. Scope
exclusions (Art. 1) and the transparency rules (Art. 4) are not modelled.
-/

namespace EuLaw.Competition.StateAidDeMinimis

open EuLaw.Time

/-- The applicable de minimis Regulation. -/
inductive Regime where
  /-- Regulation 2023/2831. -/
  | general
  /-- Regulation 2023/2832 (SGEI). -/
  | sgei
  deriving DecidableEq, Repr

/-- Art. 3(2) ceilings in euros. -/
def ceiling : Regime → Nat
  | .general => 300000
  | .sgei => 750000

/-- A de minimis grant to the single undertaking. -/
structure Grant where
  /-- Date on which the legal right to the aid is conferred (Art. 3(3)). -/
  date : Date
  /-- Gross grant equivalent, euros (Art. 3(5)). -/
  amount : Nat
  regime : Regime
  /-- The granting Member State: ceilings apply per Member State. -/
  memberState : MemberState

/-- The earlier grant `g` counts towards a new grant on `d`: same window of 3 years. -/
def inWindow (g : Date) (d : Date) : Bool := decide (g ≤ d) && decide (d < g.addMonths 36)

/-- Aid already granted that counts towards a new grant of `regime` by `ms` on `d`. -/
def counted (prior : List Grant) (regime : Regime) (ms : MemberState) (d : Date) : Nat :=
  (prior.filter (fun g => g.regime == regime && g.memberState == ms && inWindow g.date d)).foldr
    (fun g acc => g.amount + acc) 0

/-- Art. 8 and Art. 7(3): grant dates covered (1 January 2024 to 30 June 2031). -/
def inPeriod (d : Date) : Bool :=
  decide ((⟨2024, 1, 1⟩ : Date) ≤ d) && decide (d ≤ (⟨2031, 6, 30⟩ : Date))

/-- Art. 3(2) and 3(7): the new grant benefits from the Regulation. -/
def covered (prior : List Grant) (g : Grant) : Bool :=
  inPeriod g.date && decide (counted prior g.regime g.memberState g.date + g.amount ≤ ceiling g.regime)

/-! ## Theorems -/

/-- Art. 3(7): if the new aid would take the total over the ceiling, the whole new aid falls
    outside the Regulation, not only the excess. -/
theorem over_ceiling_not_covered (prior : List Grant) (g : Grant)
    (h : ceiling g.regime < counted prior g.regime g.memberState g.date + g.amount) :
    covered prior g = false := by
  simp [covered]; intro _; omega

/-- A single grant above the ceiling is never covered. -/
theorem single_over_ceiling (g : Grant) (h : ceiling g.regime < g.amount) : covered [] g = false :=
  over_ceiling_not_covered [] g (by simp [counted]; omega)

/-- A valid date is before the same date three years later. -/
theorem lt_addMonths_36 {d : Date} (hd : d.Valid) : d < d.addMonths 36 := by
  apply Date.toDays_lt_of_key_lt hd (Date.addMonths_valid hd 36)
  obtain ⟨h1, h2, h3, h4, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  have := daysInMonth_pos ((d.year * 12 + (d.month - 1) + 36) / 12)
    ((d.year * 12 + (d.month - 1) + 36) % 12 + 1) (by omega) (by omega)
  simp only [Date.key, Date.addMonths]
  have : 1 ≤ min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + 36) / 12)
    ((d.year * 12 + (d.month - 1) + 36) % 12 + 1)) := by rw [Nat.le_min]; omega
  omega

/-- A grant made on the same day as a new grant falls in its window. -/
theorem inWindow_self {d : Date} (hd : d.Valid) : inWindow d d = true := by
  simp only [inWindow, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_refl _, lt_addMonths_36 hd⟩

/-- Splitting does not help: if a second grant made on the same day, by the same Member State
    and under the same Regulation, is covered taking the first into account, the two together
    respect the ceiling. -/
theorem no_split (prior : List Grant) (g₁ g₂ : Grant) (hv : g₂.date.Valid)
    (hd : g₁.date = g₂.date) (hr : g₁.regime = g₂.regime) (hm : g₁.memberState = g₂.memberState)
    (h2 : covered (g₁ :: prior) g₂ = true) :
    counted prior g₂.regime g₂.memberState g₂.date + g₁.amount + g₂.amount ≤ ceiling g₂.regime := by
  have hw : inWindow g₁.date g₂.date = true := by rw [hd]; exact inWindow_self hv
  have hc : counted (g₁ :: prior) g₂.regime g₂.memberState g₂.date =
      g₁.amount + counted prior g₂.regime g₂.memberState g₂.date := by
    simp [counted, hw, hr, hm]
  simp only [covered, Bool.and_eq_true, decide_eq_true_eq] at h2
  omega

/-- Aid granted three years or more before the new grant no longer counts (rolling window). -/
theorem expired_not_counted (g d : Date) (h : g.addMonths 36 ≤ d) : inWindow g d = false := by
  simp only [inWindow, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; exact Nat.not_lt.mpr h

/-- The SGEI ceiling is two and a half times the general ceiling. -/
theorem sgei_ceiling : 2 * ceiling .sgei = 5 * ceiling .general := rfl

end EuLaw.Competition.StateAidDeMinimis
