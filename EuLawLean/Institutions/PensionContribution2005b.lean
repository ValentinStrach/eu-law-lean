import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1972/2005: pension contribution rate from 1 July 2005

Source: Council Regulation (EC, Euratom) No 1972/2005 of 29 November 2005 adjusting, from
1 July 2005, the rate of contribution to the pension scheme of officials and other servants
of the European Communities, OJ L 317, 3.12.2005, p. 1, ELI
<http://data.europa.eu/eli/reg/2005/1972/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32005R1972>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes a rate for a past date, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the contribution rate of 10.25 % under Art. 83(2) of the Staff Regulations, in
  basis points, proved above 10 % and above the previous 9.75 % rate of Regulation
  23/2005 by half a point, from 1 July 2005.
* Art. 2: entry into force on 4 December 2005, the day after the 3 December 2005
  publication, with the 1 July 2005 rate date proved retroactive by five months.

## Assumptions and readings

* Rates are kept in basis points (10.25 % is 1025).
-/

namespace EuLaw.Institutions.PensionContribution2005b

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the contribution rate -/

/-- Art. 1: the contribution rate, 10.25 %, in basis points. -/
def contributionRateBps : Nat := 1025

/-- The previous rate, set by Regulation 23/2005. -/
def previousRateBps : Nat := 975

/-- It applies from 1 July 2005. -/
def contributionFrom : Date := ⟨2005, 7, 1⟩

/-- The rate is above 10 %. -/
theorem above_ten : 1000 < contributionRateBps := by decide

/-- And the increase is half a percentage point. -/
theorem increase_half_point : contributionRateBps - previousRateBps = 50 := by decide

/-- The basis is the second paragraph of Art. 83 of the Staff Regulations. -/
def contributionArticle : Nat := 83
def contributionParagraph : Nat := 2

theorem contribution_basis :
    contributionArticle = 83 ∧ contributionParagraph = 2 := by decide

/-! ## Art. 2: entry into force -/

/-- OJ L 317 of 3 December 2005. -/
def publication : Date := ⟨2005, 12, 3⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 4 December 2005. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2005, 12, 4⟩ := by decide

/-- The rate date precedes the entry into force: retroactive adjustment. -/
theorem retroactive : contributionFrom < entryOn publication := by decide

/-- By five months at least. -/
theorem retroactive_five_months : contributionFrom.addMonths 5 < entryOn publication := by
  decide

end EuLaw.Institutions.PensionContribution2005b
