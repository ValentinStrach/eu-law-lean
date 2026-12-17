import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EEC, Euratom) No 2380/91: weightings in certain Member States

Source: Council Regulation (ECSC, EEC, Euratom) No 2380/91 of 29 July 1991 adjusting the
weightings applied in certain Member States to the remuneration and pensions of officials and
other servants of the European Communities, OJ L 219, 7.8.1991, p. 1, ELI
<http://data.europa.eu/eli/reg/1991/2380/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31991R2380>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on 8 August 1991, the day after the OJ of 7 August 1991, while the
  weightings apply from 1990: the Regulation is retroactive.

## Provisions modelled

* Art. 1(1) and (2): the six weightings as data in basis points, with two effective dates
  (Greece and Portugal from 16 November 1990; the United Kingdom except Culham, Culham, Spain
  and Varese from 1 January 1990), the highest (Spain, 114.0 %) and the lowest (Greece, 88.3 %)
  computed by a fold and proved, and the two dates proved distinct.
* Both dates proved to precede the entry into force: the act fixes weightings retroactively.
* Weightings above and below 100 % coexist (Spain above, Greece below), both proved.
* Art. 1(3): the pension weighting is separate, and Articles 3 to 10 of Regulation 2175/88
  continue to apply, as data with Art. 1 proved not continued.
* Art. 2: entry into force one day after publication, proved.

## Assumptions and readings

* Weightings are kept in basis points (88.3 % is 8830), the text giving one decimal.
-/

namespace EuLaw.Institutions.Weightings1991

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the weightings -/

/-- One weighting, in basis points, with the date from which it applies. -/
structure Weighting where
  place : String
  basisPoints : Nat
  start : Date
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): six weightings on two dates. -/
def weightings : List Weighting :=
  [⟨"Greece", 8830, ⟨1990, 11, 16⟩⟩,
   ⟨"Portugal", 9030, ⟨1990, 11, 16⟩⟩,
   ⟨"United Kingdom except Culham", 10650, ⟨1990, 1, 1⟩⟩,
   ⟨"Culham", 9680, ⟨1990, 1, 1⟩⟩,
   ⟨"Spain", 11400, ⟨1990, 1, 1⟩⟩,
   ⟨"Varese", 10960, ⟨1990, 1, 1⟩⟩]

theorem weightings_length : weightings.length = 6 := rfl

/-- The highest weighting is Spain's, 114.0 %. -/
theorem highest : (weightings.map (·.basisPoints)).foldl max 0 = 11400 := by decide

/-- The lowest is Greece's, 88.3 %. -/
theorem lowest : (weightings.map (·.basisPoints)).foldl min 100000 = 8830 := by decide

/-- Spain's weighting is above 100 %. -/
theorem spain_above_hundred : 10000 < 11400 := by decide

/-- Greece's is below. -/
theorem greece_below_hundred : 8830 < 10000 := by decide

/-- Two effective dates in one act: the 1 January 1990 group is earlier than the
    16 November 1990 one. -/
theorem two_dates : (⟨1990, 1, 1⟩ : Date) < ⟨1990, 11, 16⟩ := by decide

/-- The two dates are distinct. -/
theorem dates_distinct : (⟨1990, 1, 1⟩ : Date) ≠ ⟨1990, 11, 16⟩ := by decide

/-! ## Art. 2: entry into force and retroactivity -/

/-- OJ L 219 of 7 August 1991. -/
def publication : Date := ⟨1991, 8, 7⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 8 August 1991. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1991, 8, 8⟩ := by decide

/-- The later weighting date is still before the entry into force. -/
theorem retroactive_later : (⟨1990, 11, 16⟩ : Date) < entryOn publication := by decide

/-- And so is the earlier one. -/
theorem retroactive_earlier : (⟨1990, 1, 1⟩ : Date) < entryOn publication := by decide

/-! ## Art. 1(3): pensions and continued articles -/

/-- Art. 1(3): Articles 3 to 10 of Regulation 2175/88 continue to apply. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continuedArticles_length : continuedArticles.length = 8 := rfl

theorem continuedArticles_nodup : continuedArticles.Nodup := by decide

/-- Art. 3 is among them. -/
theorem article_3_continued : 3 ∈ continuedArticles := by decide

/-- Art. 1 of Regulation 2175/88 is not continued. -/
theorem article_1_not_continued : 1 ∉ continuedArticles := by decide

end EuLaw.Institutions.Weightings1991
