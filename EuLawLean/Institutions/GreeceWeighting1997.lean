import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EC, Euratom) No 1329/97: the Greece weighting

Source: Council Regulation (ECSC, EC, Euratom) No 1329/97 of 7 July 1997 adjusting the weighting
applicable in Greece to the remuneration and pensions of officials and other servants of the
European Communities, OJ L 183, 11.7.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/1329/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31997R1329>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on the day following publication, 12 July 1997, while Art. 1 applies
  with effect from 1 January 1997: the Regulation is retroactive.

## Provisions modelled

* Art. 1(1): the Greece weighting, 89.2 % from 1 January 1997, kept in basis points, proved to
  be 892 tenths of a percent and below 100 %.
* Art. 1(1) against the entry into force: the effective date proved to precede the entry into
  force (retroactivity).
* Art. 1(2): the pension weighting is not fixed here, being determined under Art. 82(1) of the
  Staff Regulations, while the remuneration weighting is; both proved.
* Art. 1(2): Arts. 3 to 10 of Regulation 2175/88 continue to apply, as data: eight articles,
  distinct, with Art. 3 proved continued and Art. 1 proved not.
* Art. 2: entry into force one day after publication, on 12 July 1997, proved.

## Assumptions and readings

* Weightings are kept in basis points (89.2 % is 8920), the text giving one decimal.
* The pension weighting under Art. 82(1) of the Staff Regulations is not modelled, as it is
  another act's rule.
-/

namespace EuLaw.Institutions.GreeceWeighting1997

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the weighting -/

/-- Art. 1(1): the Greece weighting, 89.2 %, in basis points. -/
def greeceWeightingBp : Nat := 8920

/-- One tenth of a percentage point, the unit of the text's 89,2, in basis points. -/
def tenthOfPctBp : Nat := 10

/-- The weighting is 892 tenths of a percent. -/
theorem weighting_in_tenths : greeceWeightingBp = 892 * tenthOfPctBp := by decide

/-- The weighting is below 100 %. -/
theorem below_hundred : greeceWeightingBp < 10000 := by decide

/-- Art. 1(1): with effect from 1 January 1997. -/
def effectiveFrom : Date := ⟨1997, 1, 1⟩

/-! ## Art. 2: entry into force -/

/-- OJ L 183 of 11 July 1997. -/
def publication : Date := ⟨1997, 7, 11⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 12 July 1997. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1997, 7, 12⟩ := by decide

/-- The effective date of the weighting precedes the entry into force: the Regulation is
    retroactive. -/
theorem retroactive : effectiveFrom < entryOn publication := by decide

/-! ## Art. 1(2): the two weightings -/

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

/-- Only the remuneration weighting is fixed by this Regulation. -/
theorem only_remuneration :
    fixedHere .remuneration = true ∧ fixedHere .pension = false := ⟨rfl, rfl⟩

/-- Art. 1(2): Articles 3 to 10 of Regulation 2175/88 continue to apply. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continuedArticles_length : continuedArticles.length = 8 := rfl

theorem continuedArticles_nodup : continuedArticles.Nodup := by decide

/-- Art. 3 is among them. -/
theorem article_3_continued : 3 ∈ continuedArticles := by decide

/-- Art. 10 is the last one. -/
theorem article_10_continued : 10 ∈ continuedArticles := by decide

/-- Art. 1 of Regulation 2175/88 is not continued. -/
theorem article_1_not_continued : 1 ∉ continuedArticles := by decide

/-- Art. 11 is not continued either. -/
theorem article_11_not_continued : 11 ∉ continuedArticles := by decide

end EuLaw.Institutions.GreeceWeighting1997
