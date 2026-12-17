import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (Euratom, ECSC, EC) No 1548/96: weightings for Greece and Italy

Source: Council Regulation (Euratom, ECSC, EC) No 1548/96 of 26 July 1996 adjusting the
weightings applicable in Greece and Italy, except Varese, to the remuneration and pensions of
officials and other servants of the European Communities, OJ L 192, 2.8.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/1548/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31996R1548>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on 3 August 1996, while Art. 1 applies from 1 January 1996: the
  Regulation is retroactive.

## Provisions modelled

* Art. 1(1): the two weightings, Greece 81.7 % and Italy except Varese 83.7 %, in basis
  points, with the maximum and the minimum computed by a fold and proved, and both proved
  below 100 %.
* Art. 1(1) against Art. 2: the effective date proved to precede the entry into force.
* Art. 1(2): the pension weighting not fixed here (Art. 82(1) of the Staff Regulations), the
  remuneration weighting fixed, both proved; Arts. 3 to 10 of Regulation 2175/88 as data, with
  Art. 3 proved continued and Art. 1 proved not.
* Art. 2: entry into force one day after publication, proved.

## Assumptions and readings

* Weightings are kept in basis points (81.7 % is 8170), the text giving one decimal.
-/

namespace EuLaw.Institutions.Weightings1996

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(1): the weightings -/

/-- Art. 1(1): the weightings of 1 January 1996, in basis points. -/
def weightings : List (String × Nat) :=
  [("Greece", 8170), ("Italy except Varese", 8370)]

theorem weightings_length : weightings.length = 2 := rfl

/-- The highest is Italy's, 83.7 %. -/
theorem highest : (weightings.map (·.2)).foldl max 0 = 8370 := by decide

/-- The lowest is Greece's, 81.7 %. -/
theorem lowest : (weightings.map (·.2)).foldl min 100000 = 8170 := by decide

/-- Both are below 100 %. -/
theorem all_below_hundred : (weightings.map (·.2)).all (fun w => w < 10000) = true := by
  decide

/-- Art. 1(1): with effect from 1 January 1996. -/
def effectiveFrom : Date := ⟨1996, 1, 1⟩

/-! ## Art. 2: entry into force -/

/-- OJ L 192 of 2 August 1996. -/
def publication : Date := ⟨1996, 8, 2⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 3 August 1996. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1996, 8, 3⟩ := by decide

/-- The weighting applies from 1 January 1996, months before the entry into force. -/
theorem retroactive : effectiveFrom < entryOn publication := by decide

/-! ## Art. 1(2): pension weighting and continued articles -/

/-- The two weightings Art. 1 mentions. -/
inductive Weighted where
  | remuneration
  | pension
  deriving DecidableEq, Repr

/-- Art. 1(1) fixes the remuneration weighting, Art. 1(2) leaves the pension one to Art. 82(1)
    of the Staff Regulations. -/
def fixedHere : Weighted → Bool
  | .remuneration => true
  | .pension => false

/-- Only the remuneration weighting is fixed here. -/
theorem only_remuneration : fixedHere .remuneration = true ∧ fixedHere .pension = false :=
  ⟨rfl, rfl⟩

/-- Art. 1(2): Articles 3 to 10 of Regulation 2175/88 continue to apply. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continuedArticles_length : continuedArticles.length = 8 := rfl

theorem continuedArticles_nodup : continuedArticles.Nodup := by decide

/-- Art. 3 is among them. -/
theorem article_3_continued : 3 ∈ continuedArticles := by decide

/-- Art. 1 of Regulation 2175/88 is not continued. -/
theorem article_1_not_continued : 1 ∉ continuedArticles := by decide

end EuLaw.Institutions.Weightings1996
