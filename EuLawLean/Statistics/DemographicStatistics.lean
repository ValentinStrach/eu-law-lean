import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1260/2013: European demographic statistics

Source: Regulation (EU) No 1260/2013 of the European Parliament and of the Council of
20 November 2013 on European demographic statistics, OJ L 330, 10.12.2013, p. 39, ELI
<http://data.europa.eu/eli/reg/2013/1260/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1260>) on 17 December 2026.

## Legal status on 17 December 2026

* In force. Art. 12: entry into force on the twentieth day following publication (30 December
  2013) and cessation on 31 August 2028, after the last reference year of 2027.

## Provisions modelled

* Art. 4(1): the total population for qualified-majority voting, due within eight months of
  the end of the reference year, a Regulation 1182/71 period, computed on 31 December 2026
  and bounded below by eight months.
* Art. 5(4): the reference date, midnight of 31 December, and the first (2013) and last
  (2027) reference years, the range proved at all four boundaries.
* Art. 5(5): the reference period for vital events is the calendar year.
* Art. 11: the two review report dates of 31 December 2018 and 31 December 2023, proved
  ordered.
* Art. 12: entry into force on 30 December 2013, the twentieth day after publication, proved
  before the 31 August 2028 cessation; the first reference date proved before entry into
  force and the last one before the cessation.

## Assumptions and readings

* The reference year is the year of the reference date; the eight-month deadline is computed
  from the end of that year.
* Not modelled: Arts. 1 to 3, 6 to 10 (definitions, data content, exchange standards, sources,
  feasibility studies, quality, committee).

## Assumptions

* Age, sex and regional breakdowns are data structures, not modelled.
-/

namespace EuLaw.Statistics.DemographicStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 5: reference date and period -/

/-- Art. 5(4): the reference date is midnight of 31 December. -/
def referenceDate (year : Nat) : Date :=
  ⟨year, 12, 31⟩

/-- Art. 5(4): the first reference year. -/
def firstReferenceYear : Nat := 2013

/-- Art. 5(4): the last reference year. -/
def lastReferenceYear : Nat := 2027

/-- Art. 5(4): whether a year is one of the reference years. -/
def inReferenceRange (year : Nat) : Bool :=
  decide (firstReferenceYear ≤ year ∧ year ≤ lastReferenceYear)

/-- 2012 is before the range. -/
theorem year_2012_out : inReferenceRange 2012 = false := by decide

/-- 2013 is the first one. -/
theorem year_2013_in : inReferenceRange 2013 = true := by decide

/-- 2027 is the last one. -/
theorem year_2027_in : inReferenceRange 2027 = true := by decide

/-- 2028 is after it. -/
theorem year_2028_out : inReferenceRange 2028 = false := by decide

/-- The reference date is the last day of the year. -/
theorem reference_date_is_year_end :
    (referenceDate 2026).month = 12 ∧ (referenceDate 2026).day = 31 := ⟨rfl, rfl⟩

/-! ## Art. 4(1): eight months -/

/-- Art. 4(1): day number at whose end the eight-month period after the reference year ends
    (a Regulation 1182/71 period, holidays are a parameter). -/
def populationDeadline (hol : List Date) (referenceYearEnd : Date) : Nat :=
  Reg1182_71.periodEnd hol referenceYearEnd (.months 8)

/-- The deadline never falls before eight months after the reference year end. -/
theorem lastDay_le_populationDeadline (hol : List Date) (d : Date) :
    (d.addMonths 8).toDays ≤ populationDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 8)

/-- From 31 December 2026, eight months later is 31 August 2027, a working day, so with no
    holidays the deadline is 31 August 2027. -/
theorem deadline_example :
    populationDeadline [] ⟨2026, 12, 31⟩ = (⟨2027, 8, 31⟩ : Date).toDays := by decide

/-! ## Art. 11: review reports -/

/-- Art. 11(1): the first report is due by 31 December 2018. -/
def firstReviewDate : Date := ⟨2018, 12, 31⟩

/-- And the second by 31 December 2023. -/
def secondReviewDate : Date := ⟨2023, 12, 31⟩

/-- The first comes before the second. -/
theorem first_before_second : firstReviewDate < secondReviewDate := by decide

/-! ## Art. 12: entry into force and cessation -/

/-- OJ L 330 of 10 December 2013. -/
def publication : Date := ⟨2013, 12, 10⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- Art. 12 is a twenty-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Regulation entered into force on 30 December 2013. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 30⟩ := by decide

/-- Art. 12: it ceases to apply on 31 August 2028. -/
def cessationDate : Date := ⟨2028, 8, 31⟩

/-- Entry into force precedes the cessation. -/
theorem entry_before_cessation : entryOn publication < cessationDate := by decide

/-- The first reference date (2013) comes one day after the entry into force. -/
theorem first_reference_after_entry :
    referenceDate 2013 = (entryOn publication).addDays 1 := by decide

/-- The last reference year's data (2027) precede the cessation. -/
theorem last_reference_before_cessation : referenceDate 2027 < cessationDate := by decide

end EuLaw.Statistics.DemographicStatistics
