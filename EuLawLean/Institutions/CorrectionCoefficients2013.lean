import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 1416/2013: correction coefficients from 1 July 2013

Source: Council Regulation (EU, Euratom) No 1416/2013 of 17 December 2013 adjusting with
effect from 1 July 2013 the correction coefficients applied to the remuneration and
pensions of officials and other servants of the European Union, OJ L 353, 28.12.2013,
p. 24, ELI <http://data.europa.eu/eli/reg/2013/1416/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1416>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  coefficients were superseded by the following acts, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3, partly)

* Art. 1: the Art. 63 date 1 July 2010 replaced by 1 July 2013, proved later.
* Art. 2: the three columns of the coefficient table (remuneration from 1 July 2013,
  transfer from 1 January 2014, pension from 1 July 2013), with the transfer date proved
  the only later one and the remuneration and pension dates proved equal. Four rows read
  verbatim as data (Bulgaria, Denmark, Ireland, United Kingdom) with their ordering
  facts, the 100 % pension coefficient of Bulgaria proved, and the United Kingdom
  coefficient proved the highest of the sample. The full table is not modelled.
* Art. 3: entry into force on 29 December 2013, the day after publication, with the
  remuneration and pension dates proved retroactive and the transfer date proved future.

## Assumptions and readings

* Coefficients are kept in basis points (134.8 % is 13480).
* The table is flat text in the CELLAR document, so only sample rows are modelled: the
  act is marked partial.
-/

namespace EuLaw.Institutions.CorrectionCoefficients2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the date replaced -/

theorem replaced_date_later : (⟨2010, 7, 1⟩ : Date) < ⟨2013, 7, 1⟩ := by decide

/-! ## Art. 2: the three columns and sampled rows -/

/-- The dates of the three coefficient columns, in the order remuneration, transfer,
pension. -/
def columnDates : List Date := [⟨2013, 7, 1⟩, ⟨2014, 1, 1⟩, ⟨2013, 7, 1⟩]

theorem columnDates_length : columnDates.length = 3 := rfl

/-- The transfer date is the only one later than the two others. -/
theorem transfer_later : (⟨2013, 7, 1⟩ : Date) < ⟨2014, 1, 1⟩ := by decide

/-- The remuneration and pension columns share their date. -/
theorem remuneration_eq_pension : columnDates[0]? = columnDates[2]? := rfl

/-- One sampled row of the table, in basis points. -/
structure CoefficientRow where
  place : String
  remuneration : Nat
  transfer : Nat
  pension : Nat
  deriving DecidableEq, Repr

/-- Four rows read verbatim from the table. -/
def sampleRows : List CoefficientRow :=
  [⟨"Bulgaria", 5750, 5680, 10000⟩,
   ⟨"Denmark", 13480, 13220, 13220⟩,
   ⟨"Ireland", 11300, 10580, 10580⟩,
   ⟨"United Kingdom", 13920, 11350, 11350⟩]

theorem sampleRows_length : sampleRows.length = 4 := rfl

/-- The remuneration coefficient is at least the transfer one in every sampled row. -/
theorem remuneration_ge_transfer :
    sampleRows.all (fun r => decide (r.remuneration ≥ r.transfer)) = true := by decide

/-- The transfer and pension coefficients coincide in every sampled row except Bulgaria,
whose pension coefficient is the 100 % reference. -/
theorem transfer_eq_pension_except_bulgaria :
    (sampleRows.filter (fun r => r.transfer != r.pension)).map (·.place) = ["Bulgaria"] := by
  decide

/-- Bulgaria's pension coefficient is exactly the 100 % reference while its remuneration
coefficient is far below it. -/
theorem bulgaria : sampleRows[0]? = some ⟨"Bulgaria", 5750, 5680, 10000⟩ := rfl

/-- The United Kingdom has the highest sampled remuneration coefficient. -/
theorem uk_max :
    (sampleRows.map (·.remuneration)).foldl max 0 = 13920 := by decide

/-- Bulgaria has the lowest sampled remuneration coefficient. -/
theorem bulgaria_min :
    (sampleRows.map (·.remuneration)).foldl min 100000 = 5750 := by decide

/-- Denmark's row, read verbatim. -/
theorem denmark : sampleRows[1]? = some ⟨"Denmark", 13480, 13220, 13220⟩ := rfl

/-! ## Art. 3: entry into force -/

/-- OJ L 353 of 28 December 2013. -/
def publication : Date := ⟨2013, 12, 28⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 29⟩ := by decide

/-- The remuneration and pension coefficients apply retroactively. -/
theorem retroactive : (⟨2013, 7, 1⟩ : Date) < entryOn publication := by decide

/-- The transfer coefficients apply only from 1 January 2014, after the entry into force.
-/
theorem transfer_in_future : entryOn publication < ⟨2014, 1, 1⟩ := by decide

end EuLaw.Institutions.CorrectionCoefficients2013
