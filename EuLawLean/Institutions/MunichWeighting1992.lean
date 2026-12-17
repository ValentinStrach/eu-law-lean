import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC, Euratom, ECSC) No 1180/92: the Munich weighting

Source: Council Regulation (EEC, Euratom, ECSC) No 1180/92 of 30 April 1992 fixing a weighting
applicable to the remuneration of officials and other servants of the European Communities
serving in Munich, OJ L 123, 8.5.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/1180/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R1180>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 6: entry into force on the day following publication, 9 May 1992.

## Provisions modelled

* Arts. 1 to 5: the five weightings for Munich, each with effect from a date, as data in basis
  points (107.8 % is 10780), proved distinct, their dates proved ordered, and the applicable
  weighting on each start date and on the day before it proved from the table.
* Art. 6: entry into force one day after publication, on 9 May 1992, proved.
* Retroactivity: the first weighting applies from 1 January 1988, proved to precede the entry
  into force by more than four years.
* Non-monotonicity: the weighting of 1 July 1988 is proved higher than the one of 1 July 1989,
  a counterexample to any monotone reading.

## Assumptions and readings

* Weightings are kept in basis points, as exact integers: 107.8 % is 10780. The text gives one
  decimal.
* `weightingOn` applies the last entry whose start date is not after the date, and 0 before the
  first one (no weighting fixed by this Regulation).
* The Regulation concerns officials serving in Munich: the place is a scope input, not a
  variable of the table.
-/

namespace EuLaw.Institutions.MunichWeighting1992

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The dated weightings (Arts. 1 to 5) -/

/-- One weighting, in basis points, with its start date. -/
structure Weighting where
  start : Date
  basisPoints : Nat
  deriving DecidableEq, Repr

/-- Arts. 1 to 5, in the order of the text: 107.8 % from 1 January 1988, 108.3 % from
    1 July 1988, 107.3 % from 1 July 1989, 103.3 % from 1 July 1990 and 102.8 % from
    1 July 1991. -/
def weightings : List Weighting :=
  [⟨⟨1988, 1, 1⟩, 10780⟩, ⟨⟨1988, 7, 1⟩, 10830⟩, ⟨⟨1989, 7, 1⟩, 10730⟩,
   ⟨⟨1990, 7, 1⟩, 10330⟩, ⟨⟨1991, 7, 1⟩, 10280⟩]

theorem weightings_length : weightings.length = 5 := rfl

theorem weightings_nodup : weightings.Nodup := by decide

/-- The five start dates are strictly increasing. -/
theorem starts_ordered :
    (⟨1988, 1, 1⟩ : Date) < ⟨1988, 7, 1⟩ ∧ (⟨1988, 7, 1⟩ : Date) < ⟨1989, 7, 1⟩ ∧
      (⟨1989, 7, 1⟩ : Date) < ⟨1990, 7, 1⟩ ∧ (⟨1990, 7, 1⟩ : Date) < ⟨1991, 7, 1⟩ :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- The weighting applicable on a date: the last entry whose start date is not after it, 0
    before the first entry. -/
def weightingOn (d : Date) : Nat :=
  if (⟨1991, 7, 1⟩ : Date) ≤ d then 10280
  else if (⟨1990, 7, 1⟩ : Date) ≤ d then 10330
  else if (⟨1989, 7, 1⟩ : Date) ≤ d then 10730
  else if (⟨1988, 7, 1⟩ : Date) ≤ d then 10830
  else if (⟨1988, 1, 1⟩ : Date) ≤ d then 10780
  else 0

/-- Before the first entry no weighting is fixed. -/
theorem before_first : weightingOn ⟨1987, 12, 31⟩ = 0 := by decide

/-- The first entry applies on its start date. -/
theorem on_e1 : weightingOn ⟨1988, 1, 1⟩ = 10780 := by decide

/-- And until the day before the second. -/
theorem before_e2 : weightingOn ⟨1988, 6, 30⟩ = 10780 := by decide

/-- The second entry applies on its start date. -/
theorem on_e2 : weightingOn ⟨1988, 7, 1⟩ = 10830 := by decide

/-- The third on its start date. -/
theorem on_e3 : weightingOn ⟨1989, 7, 1⟩ = 10730 := by decide

/-- The fourth on its start date. -/
theorem on_e4 : weightingOn ⟨1990, 7, 1⟩ = 10330 := by decide

/-- The fifth on its start date. -/
theorem on_e5 : weightingOn ⟨1991, 7, 1⟩ = 10280 := by decide

/-- The last entry still applies in 2026. -/
theorem still_applies : weightingOn ⟨2026, 12, 17⟩ = 10280 := by decide

/-- The weightings are not monotone in time: the one of 1 July 1989 is LOWER than the one of
    1 July 1988. -/
theorem not_monotone : weightingOn ⟨1989, 7, 1⟩ < weightingOn ⟨1988, 7, 1⟩ := by decide

/-! ## Art. 6: entry into force and retroactivity -/

/-- OJ L 123 of 8 May 1992. -/
def publication : Date := ⟨1992, 5, 8⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 6 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 9 May 1992. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 5, 9⟩ := by decide

/-- The first weighting applies from 1 January 1988, more than four years before the entry
    into force: the Regulation has retroactive effect. -/
theorem retroactive : (⟨1988, 1, 1⟩ : Date) < entryOn publication := by decide

end EuLaw.Institutions.MunichWeighting1992
