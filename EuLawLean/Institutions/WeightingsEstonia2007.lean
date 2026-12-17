import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 723/2007: Estonia weighting

Source: Council Regulation (EC, Euratom) No 723/2007 of 18 June 2007 adjusting the
weightings applicable to the remuneration of officials and other servants of the European
Communities, OJ L 165, 27.6.2007, p. 1, ELI <http://data.europa.eu/eli/reg/2007/723/oj>,
text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32007R0723>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  fixes one weighting for one country, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the Estonia weighting of 83.4 %, in basis points, applying from 1 January 2007
  under Art. 64 of the Staff Regulations, proved below the Brussels 100 % reference and
  positive.
* Art. 2: entry into force on the day following the 27 June 2007 publication, proved to be
  28 June 2007, and the weighting date proved retroactive to it by nearly six months.

## Assumptions and readings

* The weighting is kept in basis points (83.4 % is 8340), Brussels being the 100 %
  reference of the Annex to the previous regulations.
-/

namespace EuLaw.Institutions.WeightingsEstonia2007

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the Estonia weighting, 83.4 %, in basis points. -/
def estoniaWeighting : Nat := 8340

/-- The Brussels reference, 100 %. -/
def brusselsReference : Nat := 10000

/-- The weighting is below the Brussels reference. -/
theorem below_brussels : estoniaWeighting < brusselsReference := by decide

/-- And positive. -/
theorem positive : 0 < estoniaWeighting := by decide

/-- The margin below the reference is 16.6 %. -/
theorem margin : brusselsReference - estoniaWeighting = 1660 := by decide

/-- Art. 1: the weighting is set under Art. 64 of the Staff Regulations. -/
def staffRegulationsArticle : Nat := 64

theorem article_is_64 : staffRegulationsArticle = 64 := rfl

/-- Art. 1: the weighting applies from 1 January 2007. -/
def appliesFrom : Date := ⟨2007, 1, 1⟩

/-- OJ L 165 of 27 June 2007. -/
def publication : Date := ⟨2007, 6, 27⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 28 June 2007. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2007, 6, 28⟩ := by decide

/-- The weighting date precedes the entry into force: the adjustment is retroactive. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

/-- The retroactive span is more than five months. -/
theorem retroactive_span : appliesFrom.addMonths 5 < entryOn publication := by decide

end EuLaw.Institutions.WeightingsEstonia2007
