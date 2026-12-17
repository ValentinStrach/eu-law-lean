import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 1331/2013: pension contribution rate from 1 July 2012

Source: Council Regulation (EU, Euratom) No 1331/2013 of 10 December 2013 adjusting, from
1 July 2012, the rate of contribution to the pension scheme of officials and other servants
of the European Union, OJ L 335, 14.12.2013, p. 1, ELI
<http://data.europa.eu/eli/reg/2013/1331/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1331>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes a rate for a past date, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the contribution rate of 10.6 % under Art. 83(2) of the Staff Regulations, in
  basis points, proved above 10 %, below the 2008 rate of 10.9 % and above the 2013 rate
  of 10.3 %: the rate series is 10.3, then 10.6, then 10.9 over these years, with the
  dates out of order (this rate applied from 1 July 2012, before both others' dates).
* Art. 2: entry into force on 15 December 2013, the day after the 14 December 2013
  publication, with the rate date proved retroactive by more than seventeen months.

## Assumptions and readings

* Rates are kept in basis points (10.6 % is 1060).
-/

namespace EuLaw.Institutions.PensionContribution2012

open EuLaw.Time EuLaw.Institutions.OfficialJournal

def contributionRateBps : Nat := 1060
def rate2008 : Nat := 1090
def rate2013 : Nat := 1030
def contributionFrom : Date := ⟨2012, 7, 1⟩

theorem above_ten : 1000 < contributionRateBps := by decide
theorem below_2008 : contributionRateBps < rate2008 := by decide
theorem above_2013 : rate2013 < contributionRateBps := by decide

/-- The series ordered by value. -/
theorem series : rate2013 < contributionRateBps ∧ contributionRateBps < rate2008 := by
  decide

/-- But the dates are out of order: this rate applies from July 2012, the 10.9 % one from
July 2008 and the 10.3 % one from July 2013. -/
theorem dates_out_of_order :
    (⟨2008, 7, 1⟩ : Date) < contributionFrom ∧ contributionFrom < ⟨2013, 7, 1⟩ := by decide

def contributionArticle : Nat := 83
def contributionParagraph : Nat := 2

theorem contribution_basis :
    contributionArticle = 83 ∧ contributionParagraph = 2 := by decide

def publication : Date := ⟨2013, 12, 14⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 15⟩ := by decide

theorem retroactive : contributionFrom < entryOn publication := by decide

/-- Seventeen months after the rate date is 1 December 2013, still before entry. -/
theorem retroactive_seventeen_months :
    contributionFrom.addMonths 17 < entryOn publication := by decide

end EuLaw.Institutions.PensionContribution2012
