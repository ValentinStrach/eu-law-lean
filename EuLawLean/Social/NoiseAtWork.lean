import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2003/10/EC: noise at work

Source: Directive 2003/10/EC of the European Parliament and of the Council of 6 February 2003 on
the minimum health and safety requirements regarding the exposure of workers to the risks
arising from physical agents (noise), OJ L 42, 15.2.2003, p. 38, ELI
<http://data.europa.eu/eli/dir/2003/10/oj>, consolidated version of 26 July 2019
(`02003L0010-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02003L0010-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2007, 2014 and 2019 (the consolidated text used here).
* Art. 18: entry into force on the day of publication, 15 February 2003; Art. 17 gave the
  Member States until 15 February 2006 to transpose it.

## Provisions modelled

* Art. 3(1): the three daily noise exposure levels, 80, 85 and 87 dB(A), and the three peak
  sound pressures, 112, 140 and 200 Pa, proved strictly ordered, with the dB(C) figures of the
  footnotes (135, 137, 140) proved ordered too.
* Exceedance of a value proved strict: at the value itself it is not exceeded, one unit above
  it is.
* Art. 3(2): the attenuation of hearing protectors counts for the exposure limit values and
  not for the action values, proved to bring a worker under the limit while the upper action
  value stays exceeded.
* Art. 3(3): the weekly average allowed only where it does not exceed the limit value.
* Art. 17: transposition before 15 February 2006, proved to be exactly 36 months after
  publication.
* Art. 18: entry into force on the publication day itself, by the `.dayOfPublication` rule.

## Assumptions and readings

* Levels are whole dB(A), dB(C) and pascals; the footnotes' dB(C) equivalents are kept as
  data.
* The attenuation is a whole number of decibels subtracted from the measured level.
* Not modelled: Arts. 1, 2, 4 to 12b, 14, 15 and 19 (definitions, employer obligations,
  delegated acts, health surveillance, addressees).
-/

namespace EuLaw.Social.NoiseAtWork

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3(1): the values -/

/-- Art. 3(1)(c): the lower exposure action value, 80 dB(A). -/
def lowerActionDb : Nat := 80

/-- Art. 3(1)(b): the upper exposure action value, 85 dB(A). -/
def upperActionDb : Nat := 85

/-- Art. 3(1)(a): the exposure limit value, 87 dB(A). -/
def exposureLimitDb : Nat := 87

/-- The three daily levels are strictly ordered. -/
theorem daily_levels_ordered : lowerActionDb < upperActionDb ∧ upperActionDb < exposureLimitDb :=
  ⟨by decide, by decide⟩

/-- Art. 3(1)(c): the lower peak sound pressure, 112 Pa. -/
def lowerActionPa : Nat := 112

/-- Art. 3(1)(b): the upper peak sound pressure, 140 Pa. -/
def upperActionPa : Nat := 140

/-- Art. 3(1)(a): the peak sound pressure of the limit value, 200 Pa. -/
def exposureLimitPa : Nat := 200

/-- The three peak pressures are strictly ordered. -/
theorem peak_levels_ordered : lowerActionPa < upperActionPa ∧ upperActionPa < exposureLimitPa :=
  ⟨by decide, by decide⟩

/-- The dB(C) figures of the footnotes, as data: 135, 137 and 140. -/
def peakDbC : List Nat := [135, 137, 140]

theorem peakDbC_ordered : peakDbC = [135, 137, 140] := rfl

theorem peakDbC_strictly_increasing : 135 < 137 ∧ 137 < 140 := ⟨by decide, by decide⟩

/-! ## Exceedance -/

/-- A value is exceeded when the measurement is strictly above it. -/
def exceeds (value measured : Nat) : Bool :=
  decide (value < measured)

/-- At the upper action value nothing is exceeded. -/
theorem at_upper_action : exceeds upperActionDb 85 = false := by decide

/-- One dB above it, it is. -/
theorem above_upper_action : exceeds upperActionDb 86 = true := by decide

/-- At the exposure limit nothing is exceeded. -/
theorem at_limit : exceeds exposureLimitDb 87 = false := by decide

/-- Above it, it is. -/
theorem above_limit : exceeds exposureLimitDb 88 = true := by decide

/-! ## Art. 3(2): hearing protectors -/

/-- Art. 3(2): the assessed exposure takes the protectors' attenuation into account for the
    limit values only. -/
def assessed (measured attenuationDb : Nat) (isExposureLimitValue : Bool) : Nat :=
  if isExposureLimitValue then measured - attenuationDb else measured

/-- For the limit value, 90 dB measured and 10 dB of protection assess to 80 dB. -/
theorem protectors_count_for_limit : assessed 90 10 true = 80 := by decide

/-- For the action values, the same worker is assessed at 90 dB. -/
theorem protectors_ignored_for_action : assessed 90 10 false = 90 := by decide

/-- With the protectors the worker is under the exposure limit value. -/
theorem protection_brings_under_limit : exceeds exposureLimitDb (assessed 90 10 true) = false := by
  decide

/-- But the upper action value is still exceeded, protectors not counting for it. -/
theorem upper_action_still_exceeded : exceeds upperActionDb (assessed 90 10 false) = true := by
  decide

/-! ## Art. 3(3): the weekly average -/

/-- Art. 3(3): the weekly average may replace the daily level only if it does not exceed
    the 87 dB(A) limit value. -/
def weeklyAverageAllowed (weeklyLevelDb : Nat) : Bool :=
  !exceeds exposureLimitDb weeklyLevelDb

/-- A weekly level of 87 dB(A) is allowed. -/
theorem weekly_at_limit : weeklyAverageAllowed 87 = true := by decide

/-- 88 dB(A) is not. -/
theorem weekly_above_limit : weeklyAverageAllowed 88 = false := by decide

/-! ## Arts. 17 and 18: dates -/

/-- OJ L 42 of 15 February 2003. -/
def publication : Date := ⟨2003, 2, 15⟩

/-- Art. 17: transposition before 15 February 2006. -/
def transpositionDeadline : Date := ⟨2006, 2, 15⟩

/-- Exactly three years after publication (36 months). -/
theorem transposition_three_years :
    transpositionDeadline = publication.addMonths 36 := by decide

/-- Art. 18: entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Directive entered into force on 15 February 2003. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2003, 2, 15⟩ := rfl

/-- And transposition was due three years later. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by
  decide

end EuLaw.Social.NoiseAtWork
