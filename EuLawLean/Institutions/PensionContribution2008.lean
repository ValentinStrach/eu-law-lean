import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1324/2008: pension contribution rate from 1 July 2008

Source: Council Regulation (EC, Euratom) No 1324/2008 of 18 December 2008 adjusting, from
1 July 2008, the rate of contribution to the pension scheme of officials and other servants
of the European Communities, OJ L 345, 23.12.2008, p. 17, ELI
<http://data.europa.eu/eli/reg/2008/1324/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R1324>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes rates for past dates, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the contribution rate of 10.9 % under Art. 83(2) of the Staff Regulations, in
  basis points, proved above 10 % and above the previous 10.25 % rate of Regulation
  1972/2005 by 0.65 point, from 1 July 2008.
* Art. 2: the 3.1 % compound interest rate from 1 January 2009, proved between 3 % and
  4 %, below the contribution rate, with the four provisions it sets as data.
* Art. 3: entry into force on 24 December 2008, the day after the 23 December 2008
  publication: the contribution rate date precedes it (retroactive adjustment) while the
  interest rate date follows it (a rule for the future).

## Assumptions and readings

* Rates are kept in basis points (10.9 % is 1090).
-/

namespace EuLaw.Institutions.PensionContribution2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the contribution rate -/

def contributionRateBps : Nat := 1090
def previousRateBps : Nat := 1025
def contributionFrom : Date := ⟨2008, 7, 1⟩

theorem above_ten : 1000 < contributionRateBps := by decide

/-- The increase is 0.65 percentage point. -/
theorem increase_65 : contributionRateBps - previousRateBps = 65 := by decide

/-- The basis is the second paragraph of Art. 83 of the Staff Regulations. -/
def contributionArticle : Nat := 83
def contributionParagraph : Nat := 2

theorem contribution_basis :
    contributionArticle = 83 ∧ contributionParagraph = 2 := by decide

/-! ## Art. 2: the compound interest rate -/

def interestRateBps : Nat := 310
def interestFrom : Date := ⟨2009, 1, 1⟩

theorem interest_between_three_and_four :
    300 < interestRateBps ∧ interestRateBps < 400 := by decide

theorem interest_below_contribution : interestRateBps < contributionRateBps := by decide

/-- Art. 2: the provisions whose compound interest rate it sets, as data. -/
def interestProvisions : List String :=
  ["Annex VIII, Art. 4(1)", "Annex VIII, Art. 8", "Conditions, Art. 40 fourth paragraph",
   "Conditions, Art. 110(3)"]

theorem interestProvisions_length : interestProvisions.length = 4 := rfl

/-- The contribution date comes before the interest date. -/
theorem dates_ordered : contributionFrom < interestFrom := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2008, 12, 23⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 12, 24⟩ := by decide

/-- The contribution rate applies from a date before the entry into force: retroactive.
-/
theorem contribution_retroactive : contributionFrom < entryOn publication := by decide

/-- The interest rate applies from a date after it: a rule for the future.
-/
theorem interest_in_future : entryOn publication < interestFrom := by decide

end EuLaw.Institutions.PensionContribution2008
