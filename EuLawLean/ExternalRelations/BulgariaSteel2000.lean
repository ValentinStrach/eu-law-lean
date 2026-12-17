import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1335/2000: ECSC steel exports from Bulgaria

Source: Council Regulation (EC) No 1335/2000 of 22 June 2000 concerning the export of
certain ECSC steel products from Bulgaria to the Community (OJ L 154, 27.6.2000, p. 1),
ELI <http://data.europa.eu/eli/reg/2000/1335/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32000R1335>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2000 export period is over, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the continued application of Regulation 86/98 for the period from 1 January to
  31 December 2000, the period proved to be exactly one year (its end being the day
  before the anniversary), and the replaced 1999 period proved to end the day before the
  2000 one starts.
* Art. 2: entry into force on the 27 June 2000 publication day, proved to fall inside the
  export period, and application from 1 January 2000, proved to precede the entry into
  force: the Regulation applies retroactively to the first half of the year.

## Assumptions and readings

* The quantitative limits of Regulation 86/98 and of Decision No 2/2000 are data of
  those acts, not modelled here beyond their period.
-/

namespace EuLaw.ExternalRelations.BulgariaSteel2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the period -/

/-- The 2000 export period. -/
def periodStart : Date := ⟨2000, 1, 1⟩
def periodEnd : Date := ⟨2000, 12, 31⟩

/-- One year: the day after the end is the anniversary.
-/
theorem period_one_year : periodStart.addMonths 12 = ⟨2001, 1, 1⟩ := by decide
theorem end_is_eve : periodEnd.toDays + 1 = (⟨2001, 1, 1⟩ : Date).toDays := by decide

/-- The 1999 period ended the day before the 2000 one starts. -/
theorem previous_period_ends : (⟨1999, 12, 31⟩ : Date).toDays + 1 = periodStart.toDays := by
  decide

/-- The continued Regulation. -/
def continuedRegulation : String := "86/98"

theorem continued_string : continuedRegulation = "86/98" := rfl

/-- The Joint Committee Decision applied.
-/
def decision : String := "Decision No 2/2000"

theorem decision_string : decision = "Decision No 2/2000" := rfl

/-! ## Art. 2: entry into force -/

/-- OJ L 154 of 27 June 2000. -/
def publication : Date := ⟨2000, 6, 27⟩

/-- Art. 2: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The entry falls inside the export period.
-/
theorem entry_inside_period : periodStart < entryOn publication ∧ entryOn publication < periodEnd :=
  by decide

/-- Art. 2: application from 1 January 2000, before the entry into force.
-/
def appliesFrom : Date := ⟨2000, 1, 1⟩

theorem retroactive : appliesFrom < entryOn publication := by decide

/-- More than the first half of the year had elapsed at entry: 178 days.
-/
theorem days_retroactive : (entryOn publication).toDays - appliesFrom.toDays = 178 := by decide

end EuLaw.ExternalRelations.BulgariaSteel2000
