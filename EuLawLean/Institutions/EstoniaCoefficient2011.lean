import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 699/2011: Estonia correction coefficient

Source: Council Regulation (EU, Euratom) No 699/2011 of 18 July 2011 adjusting the
correction coefficients applicable to the remuneration and pensions of officials and other
servants of the European Union, OJ L 190, 21.7.2011, p. 1, ELI
<http://data.europa.eu/eli/reg/2011/699/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011R0699>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes one coefficient, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the Estonia correction coefficient of 78.5 %, in basis points, under Art. 64 of
  the Staff Regulations, from 1 January 2011, proved below the Brussels 100 % reference,
  positive and 21.5 % below it, and proved below the Estonia weighting of 83.4 % set by
  Regulation 723/2007.
* Art. 2: entry into force on 22 July 2011, the day after the 21 July 2011 publication,
  with the coefficient date proved retroactive by more than six months.

## Assumptions and readings

* The coefficient is kept in basis points (78.5 % is 7850).
-/

namespace EuLaw.Institutions.EstoniaCoefficient2011

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the Estonia correction coefficient, 78.5 %, in basis points. -/
def estoniaCoefficient : Nat := 7850

/-- The Brussels reference, 100 %. -/
def brusselsReference : Nat := 10000

theorem below_brussels : estoniaCoefficient < brusselsReference := by decide
theorem positive : 0 < estoniaCoefficient := by decide
theorem margin : brusselsReference - estoniaCoefficient = 2150 := by decide

/-- The 83.4 % weighting of Regulation 723/2007, for comparison. -/
def weightings2007 : Nat := 8340

/-- The coefficient is below the 2007 weighting. -/
theorem below_2007 : estoniaCoefficient < weightings2007 := by decide

/-- Art. 1: the basis is Art. 64 of the Staff Regulations. -/
def staffRegulationsArticle : Nat := 64

theorem article_is_64 : staffRegulationsArticle = 64 := rfl

/-- Art. 1: the coefficient applies from 1 January 2011. -/
def appliesFrom : Date := ⟨2011, 1, 1⟩

/-- OJ L 190 of 21 July 2011. -/
def publication : Date := ⟨2011, 7, 21⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2011, 7, 22⟩ := by decide

/-- The coefficient date precedes the entry into force: retroactive adjustment. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

/-- By more than six months. -/
theorem retroactive_six_months : appliesFrom.addMonths 6 < entryOn publication := by decide

end EuLaw.Institutions.EstoniaCoefficient2011
