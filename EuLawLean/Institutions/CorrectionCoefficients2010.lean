import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 564/2010: correction coefficients for Latvia and Lithuania

Source: Council Regulation (EU, Euratom) No 564/2010 of 29 June 2010 adjusting the
correction coefficients applicable to the remuneration and pensions of officials and other
servants of the European Union, OJ L 163, 30.6.2010, p. 1, ELI
<http://data.europa.eu/eli/reg/2010/564/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32010R0564>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  coefficients were superseded, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the Latvia (79.6 %) and Lithuania (73.4 %) coefficients under Art. 64 from
  1 January 2010, as data, both proved below the Brussels 100 % reference.
* Art. 2: the Latvia transfer coefficient (73.3 %) under Art. 17(3) of Annex VII from the
  first day of the month following publication, that date proved to be 1 July 2010, and
  the transfer coefficient proved lower than the Art. 1 remuneration one.
* Art. 3: entry into force on 1 July 2010, the day after the 30 June 2010 publication, and
  that date proved identical to the Art. 2 application date; the Art. 1 date proved exactly
  six months retroactive.

## Assumptions and readings

* Coefficients are kept in basis points.
-/

namespace EuLaw.Institutions.CorrectionCoefficients2010

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Art. 2: the coefficients -/

/-- Art. 1: the remuneration coefficients from 1 January 2010, in basis points. -/
def remunerationCoefficients : List (String × Nat) := [⟨"Latvia", 7960⟩, ⟨"Lithuania", 7340⟩]

/-- Art. 2: the transfer coefficients from 1 July 2010. -/
def transferCoefficients : List (String × Nat) := [⟨"Latvia", 7330⟩]

theorem lists_lengths :
    remunerationCoefficients.length = 2 ∧ transferCoefficients.length = 1 := by decide

/-- Every coefficient is below the Brussels 100 % reference. -/
theorem all_below_brussels :
    (remunerationCoefficients ++ transferCoefficients).all
      (fun w => decide (w.2 < 10000)) = true := by decide

/-- Latvia's transfer coefficient is below its remuneration one. -/
theorem latvia_transfer_lower : 7330 < 7960 := by decide

/-- Latvia's remuneration coefficient is above Lithuania's. -/
theorem latvia_above_lithuania : 7340 < 7960 := by decide

/-! ## Dates -/

def jan2010 : Date := ⟨2010, 1, 1⟩

def publication : Date := ⟨2010, 6, 30⟩

/-- Art. 2: the first day of the month following publication. -/
def firstOfNextMonth (d : Date) : Date :=
  if d.month = 12 then ⟨d.year + 1, 1, 1⟩ else ⟨d.year, d.month + 1, 1⟩

theorem transferStart : firstOfNextMonth publication = ⟨2010, 7, 1⟩ := by decide

/-! ## Art. 3: entry into force -/

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2010, 7, 1⟩ := by decide

/-- The Art. 2 application date is exactly the entry-into-force date. -/
theorem transfer_start_eq_entry : firstOfNextMonth publication = entryOn publication := by
  decide

/-- The Art. 1 date is exactly six months before the entry into force. -/
theorem remuneration_six_months : jan2010.addMonths 6 = entryOn publication := by decide

end EuLaw.Institutions.CorrectionCoefficients2010
