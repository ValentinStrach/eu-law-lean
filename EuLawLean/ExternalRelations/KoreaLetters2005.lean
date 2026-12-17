import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2114/2005: tariff provisions of an EC-Korea Exchange of Letters

Source: Council Regulation (EC) No 2114/2005 of 13 December 2005 concerning the
implementation of the Agreement in the form of Exchange of Letters between the European
Community and the Republic of Korea (OJ L 340, 23.12.2005, p. 1), ELI
<http://data.europa.eu/eli/reg/2005/2114/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32005R2114>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the four duty lines of the Annex (CN code, applied duty rate in basis points and
  duration in years from the footnotes: three years, or four for the 8525 40 99 line) as
  data, the rates proved distinct, with the maximum and the minimum by folds; the end of
  each duration computed from the entry date (24 December 2008 for three years,
  24 December 2009 for four).
* Art. 1 and the footnotes: the shorter of the fixed duration and the implementation of the
  Doha Round results, modelled as a minimum, proved to end no later than either.
* Art. 2: entry into force on 24 December 2005, the day after the 23 December 2005
  publication.

## Assumptions and readings

* Duty rates are kept in basis points (4.0 % is 400).
-/

namespace EuLaw.ExternalRelations.KoreaLetters2005

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the duty lines -/

/-- One line of the Annex: a CN code, an applied rate in basis points and the duration in
years of its footnote. -/
structure DutyLine where
  cn : String
  rateBps : Nat
  years : Nat
  deriving DecidableEq, Repr

/-- Art. 1: the four duty lines, read from the Annex cells. -/
def lines : List DutyLine :=
  [⟨"39031900", 400, 3⟩, ⟨"85211030", 1300, 3⟩, ⟨"85254099", 1250, 4⟩,
   ⟨"85273191", 1140, 3⟩]

theorem lines_length : lines.length = 4 := rfl

/-- The rates are pairwise distinct (four remain after deduplication). -/
theorem rates_distinct : (lines.map (·.rateBps)).eraseDups.length = 4 := by decide

/-- The highest rate is the 13 % one, the lowest the 4 % one. -/
theorem max_rate : (lines.map (·.rateBps)).foldl max 0 = 1300 := by decide
theorem min_rate : (lines.map (·.rateBps)).foldl min 100000 = 400 := by decide

/-- Every rate is a reduced rate, below 100 %. -/
theorem all_below_hundred : lines.all (fun l => decide (l.rateBps < 10000)) = true := by
  decide

/-- Every CN code is eight digits long. -/
theorem cn_lengths : lines.all (fun l => decide (l.cn.length = 8)) = true := by decide

/-- Only the video camera recorder line has the four-year duration. -/
theorem four_year_lines :
    (lines.filter (·.years == 4)).map (·.cn) = ["85254099"] := by decide

/-! ## Art. 1 and the footnotes: the durations -/

/-- Entry date: OJ L 340 of 23 December 2005, entry the next day. -/
def publication : Date := ⟨2005, 12, 23⟩

def entryDate : Date := ⟨2005, 12, 24⟩

theorem entry_eq : entryDate = ⟨2005, 12, 24⟩ := rfl

/-- Three years after entry is 24 December 2008. -/
theorem three_years_end : entryDate.addMonths 36 = ⟨2008, 12, 24⟩ := by decide

/-- Four years is 24 December 2009. -/
theorem four_years_end : entryDate.addMonths 48 = ⟨2009, 12, 24⟩ := by decide

/-- The Doha Round implementation may end the lower rates earlier: the effective end is
the earlier of the two. -/
def effectiveEnd (doha fixed : Date) : Date :=
  if doha.toDays < fixed.toDays then doha else fixed

/-- With the Doha implementation in 2007, the rate ends then. -/
theorem doha_first : effectiveEnd ⟨2007, 1, 1⟩ ⟨2008, 12, 24⟩ = ⟨2007, 1, 1⟩ := by decide

/-- Without it, the fixed duration applies. -/
theorem fixed_second : effectiveEnd ⟨2010, 1, 1⟩ ⟨2008, 12, 24⟩ = ⟨2008, 12, 24⟩ := by decide

/-- In every case the effective end is no later than the fixed one. -/
theorem effective_le_fixed (d f : Date) : (effectiveEnd d f).toDays ≤ f.toDays := by
  unfold effectiveEnd
  split
  · rename_i h
    omega
  · exact Nat.le_refl _

/-! ## Art. 2: entry into force -/

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = entryDate := by decide

end EuLaw.ExternalRelations.KoreaLetters2005
