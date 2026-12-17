import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 1415/2013: pension contribution rate from 1 July 2013

Source: Council Regulation (EU, Euratom) No 1415/2013 of 17 December 2013 adjusting, from
1 July 2013, the rate of contribution to the pension scheme of officials and other servants
of the European Union, OJ L 353, 28.12.2013, p. 23, ELI
<http://data.europa.eu/eli/reg/2013/1415/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1415>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes a rate for a past date, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the contribution rate of 10.3 % under Art. 83(2) of the Staff Regulations, in
  basis points, proved above 10 % and 0.6 point below the 10.9 % rate of Regulation
  1324/2008, from 1 July 2013.
* Art. 2: entry into force on 29 December 2013, the day after the 28 December 2013
  publication, with the 1 July 2013 rate date proved retroactive by nearly six months.

## Assumptions and readings

* Rates are kept in basis points (10.3 % is 1030).
-/

namespace EuLaw.Institutions.PensionContribution2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

def contributionRateBps : Nat := 1030
def previousRateBps : Nat := 1090
def contributionFrom : Date := ⟨2013, 7, 1⟩

theorem above_ten : 1000 < contributionRateBps := by decide

/-- The rate decreased by 0.6 percentage point from the 2008 rate. -/
theorem decrease_60 : previousRateBps - contributionRateBps = 60 := by decide

theorem below_previous : contributionRateBps < previousRateBps := by decide

def contributionArticle : Nat := 83
def contributionParagraph : Nat := 2

theorem contribution_basis :
    contributionArticle = 83 ∧ contributionParagraph = 2 := by decide

def publication : Date := ⟨2013, 12, 28⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 29⟩ := by decide

theorem retroactive : contributionFrom < entryOn publication := by decide
theorem retroactive_five_months : contributionFrom.addMonths 5 < entryOn publication := by
  decide

end EuLaw.Institutions.PensionContribution2013
