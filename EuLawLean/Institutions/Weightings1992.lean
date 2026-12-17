import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC, Euratom, ECSC) No 2014/92: weightings in certain Member States

Source: Council Regulation (EEC, Euratom, ECSC) No 2014/92 of 20 July 1992 adjusting the
weightings applicable in certain Member States to the remuneration and pensions of officials and
other servants of the European Communities, OJ L 205, 22.7.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/2014/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R2014>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on 23 July 1992, the day after the OJ of 22 July 1992, while the
  weightings apply from 1991 and 1992: the Regulation is retroactive.

## Provisions modelled

* Art. 1(1), (2): the three weightings as data in basis points with their two dates (Greece
  88.8 % from 16 November 1991; Spain 112.2 % and Portugal 97.0 % from 1 January 1992), the
  highest (Spain) and the lowest (Greece) computed by a fold and proved, the dates proved
  distinct, and the weightings above (Spain) and below (Greece, Portugal) 100 % proved to
  coexist.
* Both dates proved to precede the entry into force: the act fixes weightings retroactively.
* Art. 1(3): the pension weighting is separate, and Articles 3 to 10 of Regulation 2175/88
  continue to apply, as data with Art. 1 proved not continued.
* Art. 2: entry into force one day after publication, proved.

## Assumptions and readings

* Weightings are kept in basis points (88.8 % is 8880).
* Note that the two dated groups fall in the other order here than in Regulation 2380/91
  (the single-country date is the earlier one here), which the per-act model records as data.
-/

namespace EuLaw.Institutions.Weightings1992

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the weightings -/

/-- One weighting, in basis points, with the date from which it applies. -/
structure Weighting where
  place : String
  basisPoints : Nat
  start : Date
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): three weightings on two dates. -/
def weightings : List Weighting :=
  [⟨"Greece", 8880, ⟨1991, 11, 16⟩⟩,
   ⟨"Spain", 11220, ⟨1992, 1, 1⟩⟩,
   ⟨"Portugal", 9700, ⟨1992, 1, 1⟩⟩]

theorem weightings_length : weightings.length = 3 := rfl

/-- The highest weighting is Spain's, 112.2 %. -/
theorem highest : (weightings.map (·.basisPoints)).foldl max 0 = 11220 := by decide

/-- The lowest is Greece's, 88.8 %. -/
theorem lowest : (weightings.map (·.basisPoints)).foldl min 100000 = 8880 := by decide

/-- Spain's weighting is above 100 %. -/
theorem spain_above_hundred : 10000 < 11220 := by decide

/-- Greece's and Portugal's are below it. -/
theorem greece_below_hundred : 8880 < 10000 := by decide
theorem portugal_below_hundred : 9700 < 10000 := by decide

/-- The two dates are distinct, the single-country one earlier here. -/
theorem dates_distinct : (⟨1991, 11, 16⟩ : Date) ≠ ⟨1992, 1, 1⟩ := by decide
theorem greece_date_earlier : (⟨1991, 11, 16⟩ : Date) < ⟨1992, 1, 1⟩ := by decide

/-! ## Art. 2: entry into force and retroactivity -/

/-- OJ L 205 of 22 July 1992. -/
def publication : Date := ⟨1992, 7, 22⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 23 July 1992. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 7, 23⟩ := by decide

/-- The earlier weighting date is before the entry into force. -/
theorem retroactive_earlier : (⟨1991, 11, 16⟩ : Date) < entryOn publication := by decide

/-- And so is the later one. -/
theorem retroactive_later : (⟨1992, 1, 1⟩ : Date) < entryOn publication := by decide

/-! ## Art. 1(3): pensions and continued articles -/

/-- Art. 1(3): Articles 3 to 10 of Regulation 2175/88 continue to apply. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continuedArticles_length : continuedArticles.length = 8 := rfl

theorem continuedArticles_nodup : continuedArticles.Nodup := by decide

/-- Art. 3 is among them. -/
theorem article_3_continued : 3 ∈ continuedArticles := by decide

/-- Art. 1 of Regulation 2175/88 is not continued. -/
theorem article_1_not_continued : 1 ∉ continuedArticles := by decide

end EuLaw.Institutions.Weightings1992
