import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1067/2006: Lithuania weighting

Source: Council Regulation (EC, Euratom) No 1067/2006 of 27 June 2006 adjusting the
weightings applicable to the remuneration and pensions of officials and other servants of
the European Communities, OJ L 194, 14.7.2006, p. 3, ELI
<http://data.europa.eu/eli/reg/2006/1067/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1067>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes one weighting for one country, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the Lithuania weighting of 80.1 %, in basis points, applying from 1 January
  2006 under Art. 64 of the Staff Regulations, proved below the Brussels 100 % reference,
  positive and 19.9 % below it.
* Art. 2: entry into force on 15 July 2006, the day after the 14 July 2006 publication,
  with the weighting date proved retroactive by more than six months.

## Assumptions and readings

* The weighting is kept in basis points (80.1 % is 8010).
-/

namespace EuLaw.Institutions.WeightingsLithuania2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the Lithuania weighting, 80.1 %, in basis points. -/
def lithuaniaWeighting : Nat := 8010

/-- The Brussels reference, 100 %. -/
def brusselsReference : Nat := 10000

theorem below_brussels : lithuaniaWeighting < brusselsReference := by decide
theorem positive : 0 < lithuaniaWeighting := by decide
theorem margin : brusselsReference - lithuaniaWeighting = 1990 := by decide

/-- Art. 1: the basis is Art. 64 of the Staff Regulations. -/
def staffRegulationsArticle : Nat := 64

theorem article_is_64 : staffRegulationsArticle = 64 := rfl

/-- Art. 1: the weighting applies from 1 January 2006. -/
def appliesFrom : Date := ⟨2006, 1, 1⟩

/-- OJ L 194 of 14 July 2006. -/
def publication : Date := ⟨2006, 7, 14⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2006, 7, 15⟩ := by decide

/-- The weighting date precedes the entry into force: retroactive adjustment. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

/-- By more than six months. -/
theorem retroactive_six_months : appliesFrom.addMonths 6 < entryOn publication := by decide

end EuLaw.Institutions.WeightingsLithuania2006
