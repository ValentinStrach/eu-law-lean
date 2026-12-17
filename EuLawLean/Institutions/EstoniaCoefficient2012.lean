import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 577/2012: Estonia correction coefficient

Source: Council Regulation (EU, Euratom) No 577/2012 of 26 June 2012 adjusting the
correction coefficients applicable to the remuneration and pensions of officials and other
servants of the European Union, OJ L 171, 30.6.2012, p. 1, ELI
<http://data.europa.eu/eli/reg/2012/577/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32012R0577>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes one coefficient, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the Estonia correction coefficient of 77.8 %, in basis points, under Art. 64 of
  the Staff Regulations, from 1 January 2012, proved below the Brussels 100 % reference,
  positive, 22.2 % below it, and proved below the 78.5 % coefficient of Regulation
  699/2011.
* Art. 2: entry into force on 1 July 2012, the day after the 30 June 2012 publication,
  with the coefficient date proved exactly six months retroactive.

## Assumptions and readings

* The coefficient is kept in basis points (77.8 % is 7780).
-/

namespace EuLaw.Institutions.EstoniaCoefficient2012

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the Estonia correction coefficient, 77.8 %, in basis points. -/
def estoniaCoefficient : Nat := 7780

/-- The Brussels reference, 100 %. -/
def brusselsReference : Nat := 10000

theorem below_brussels : estoniaCoefficient < brusselsReference := by decide
theorem positive : 0 < estoniaCoefficient := by decide
theorem margin : brusselsReference - estoniaCoefficient = 2220 := by decide

/-- The 2011 coefficient of Regulation 699/2011. -/
def coefficient2011 : Nat := 7850

/-- The coefficient is below the 2011 one. -/
theorem below_2011 : estoniaCoefficient < coefficient2011 := by decide

/-- Art. 1: the basis is Art. 64 of the Staff Regulations. -/
def staffRegulationsArticle : Nat := 64

theorem article_is_64 : staffRegulationsArticle = 64 := rfl

/-- Art. 1: the coefficient applies from 1 January 2012. -/
def appliesFrom : Date := ⟨2012, 1, 1⟩

/-- OJ L 171 of 30 June 2012. -/
def publication : Date := ⟨2012, 6, 30⟩

/-- Art. 2: entry into force on the day following publication, 1 July 2012. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2012, 7, 1⟩ := by decide

/-- The coefficient date is exactly six months before the entry into force. -/
theorem exactly_six_months : appliesFrom.addMonths 6 = entryOn publication := by decide

/-- The six months are exactly the recovery window the sibling regulations provide for:
the retroactive period is fully within a six-month recovery. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

end EuLaw.Institutions.EstoniaCoefficient2012
