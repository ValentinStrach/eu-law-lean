import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2174/2005: tariff provisions of an EC-Japan Exchange of Letters

Source: Council Regulation (EC) No 2174/2005 of 21 December 2005 concerning the
implementation of the Agreement in the form of an Exchange of Letters between the
European Community and Japan, OJ L 347, 30.12.2005, p. 7, ELI
<http://data.europa.eu/eli/reg/2005/2174/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32005R2174>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the three duty lines of the Annex (CN code, lower applied rate in basis points,
  and the common four-year duration of the footnote) as data, read from the HTML cells,
  the rates proved distinct with the 12.5 % maximum and 1.2 % minimum, the CN codes
  proved eight digits long and all proved reduced rates below 100 %.
* Art. 1 and the footnote: the four-year duration computed from the 31 December 2005
  entry to 31 December 2009, and the shorter of it and the implementation of the Doha
  Round results modelled as a minimum, proved to end no later than the fixed date.
* Art. 2: entry into force on 31 December 2005, the day after the 30 December 2005
  publication.

## Assumptions and readings

* Duty rates are kept in basis points (1.3 % is 130).
-/

namespace EuLaw.ExternalRelations.JapanLetters2005

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-- One line of the Annex. -/
structure DutyLine where
  cn : String
  rateBps : Nat
  deriving DecidableEq, Repr

/-- Art. 1: the three duty lines, read from the Annex cells. -/
def lines : List DutyLine :=
  [⟨"37023219", 130⟩, ⟨"85254019", 120⟩, ⟨"85254099", 1250⟩]

theorem lines_length : lines.length = 3 := rfl

theorem rates_distinct : (lines.map (·.rateBps)).eraseDups.length = 3 := by decide
theorem max_rate : (lines.map (·.rateBps)).foldl max 0 = 1250 := by decide
theorem min_rate : (lines.map (·.rateBps)).foldl min 100000 = 120 := by decide

theorem all_below_hundred : lines.all (fun l => decide (l.rateBps < 10000)) = true := by
  decide

theorem cn_lengths : lines.all (fun l => decide (l.cn.length = 8)) = true := by decide

/-- All three lines share the four-year duration of the footnote. -/
def durationYears : Nat := 4

def publication : Date := ⟨2005, 12, 30⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 31 December 2005. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2005, 12, 31⟩ := by decide

/-- Four years after entry is 31 December 2009. -/
theorem four_years_end : (entryOn publication).addMonths 48 = ⟨2009, 12, 31⟩ := by decide

/-- The effective end is the earlier of the fixed duration and the Doha implementation.
-/
def effectiveEnd (doha fixed : Date) : Date :=
  if doha.toDays < fixed.toDays then doha else fixed

theorem doha_first : effectiveEnd ⟨2008, 1, 1⟩ ⟨2009, 12, 31⟩ = ⟨2008, 1, 1⟩ := by decide
theorem fixed_second : effectiveEnd ⟨2011, 1, 1⟩ ⟨2009, 12, 31⟩ = ⟨2009, 12, 31⟩ := by decide

theorem effective_le_fixed (d f : Date) : (effectiveEnd d f).toDays ≤ f.toDays := by
  unfold effectiveEnd
  split
  · rename_i h
    omega
  · exact Nat.le_refl _

end EuLaw.ExternalRelations.JapanLetters2005
