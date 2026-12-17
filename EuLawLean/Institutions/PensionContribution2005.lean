import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 23/2005: pension contribution rate and transfer interest rate

Source: Council Regulation (EC, Euratom) No 23/2005 of 20 December 2004 adjusting, from
1 July 2004, the rate of contribution to the pension scheme of officials and other
servants of the European Communities and, from 1 January 2005, the interest rate used for
transfers between the Community scheme and national pension schemes, OJ L 6, 8.1.2005,
p. 1, ELI <http://data.europa.eu/eli/reg/2005/23/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32005R0023>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes two rates for past dates, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the pension contribution rate of 9.75 % under Art. 83(2) of the Staff
  Regulations, in basis points, proved positive and below 10 %, from 1 July 2004.
* Art. 2: the transfer interest rate of 3.9 %, proved between 3 % and 4 %, from
  1 January 2005, with the four provisions it replaces (Annex VIII Arts 4 and 8, and Arts
  40 and 110 of the Conditions of Employment) as data.
* Art. 3: entry into force on 9 January 2005, the day after the 8 January 2005
  publication, with both rate dates proved retroactive, the interest date by eight days
  and the contribution date by more than six months.

## Assumptions and readings

* Rates are kept in basis points (9.75 % is 975).
-/

namespace EuLaw.Institutions.PensionContribution2005

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the contribution rate -/

/-- Art. 1: the contribution rate to the pension scheme, 9.75 %, in basis points. -/
def contributionRateBps : Nat := 975

/-- It applies from 1 July 2004. -/
def contributionFrom : Date := ⟨2004, 7, 1⟩

/-- The rate is positive. -/
theorem contribution_positive : 0 < contributionRateBps := by decide

/-- And below 10 %. -/
theorem contribution_below_ten : contributionRateBps < 1000 := by decide

/-- The basis is the second paragraph of Art. 83 of the Staff Regulations. -/
def contributionArticle : Nat := 83
def contributionParagraph : Nat := 2

theorem contribution_basis :
    contributionArticle = 83 ∧ contributionParagraph = 2 := by decide

/-! ## Art. 2: the transfer interest rate -/

/-- Art. 2: the interest rate for transfers, 3.9 %, in basis points. -/
def interestRateBps : Nat := 390

/-- It applies from 1 January 2005. -/
def interestFrom : Date := ⟨2005, 1, 1⟩

/-- The rate is between 3 % and 4 %. -/
theorem interest_between_three_and_four :
    300 < interestRateBps ∧ interestRateBps < 400 := by decide

/-- The interest rate is below the contribution rate. -/
theorem interest_below_contribution : interestRateBps < contributionRateBps := by decide

/-- Art. 2: the provisions whose rate it sets, as data. -/
def interestProvisions : List String :=
  ["Annex VIII, Art. 4", "Annex VIII, Art. 8", "Conditions, Art. 40", "Conditions, Art. 110"]

theorem interestProvisions_length : interestProvisions.length = 4 := rfl
theorem annex_viii_included : "Annex VIII, Art. 4" ∈ interestProvisions := by decide

/-- The contribution date comes before the interest date. -/
theorem dates_ordered : contributionFrom < interestFrom := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 6 of 8 January 2005. -/
def publication : Date := ⟨2005, 1, 8⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 9 January 2005. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2005, 1, 9⟩ := by decide

/-- The interest date precedes the entry into force by eight days: retroactive. -/
theorem interest_retroactive : interestFrom < entryOn publication := by decide

/-- The contribution date precedes it by more than six months. -/
theorem contribution_retroactive : contributionFrom < entryOn publication := by decide
theorem contribution_six_months_back : contributionFrom.addMonths 6 < entryOn publication := by
  decide

end EuLaw.Institutions.PensionContribution2005
