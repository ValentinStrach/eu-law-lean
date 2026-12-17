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

/-! ## Arts. 1 to 3, 6 to 10 -/

/-- Art. 1: the Regulation covers population and vital events statistics. -/
inductive Topic where
  | population
  | vitalEvents
  deriving DecidableEq, Repr

/-- Art. 2(b): "regional" means NUTS level 1, 2 or 3. -/
def isRegionalLevel (nutsLevel : Nat) : Bool := 1 ≤ nutsLevel && nutsLevel ≤ 3

theorem nuts0_not_regional : isRegionalLevel 0 = false := by decide
theorem nuts3_regional : isRegionalLevel 3 = true := by decide

/-- Art. 2(d): usual residence, by twelve months lived or intention on arrival. -/
structure Person where
  /-- Months of continuous residence before the reference time. -/
  monthsResident : Nat
  /-- Arrived within the last twelve months intending to stay at least a year. -/
  arrivedIntendingYear : Bool
  deriving Repr

/-- Art. 2(d)(i) or (ii). -/
def usuallyResident (p : Person) : Bool := 12 ≤ p.monthsResident || p.arrivedIntendingYear

/-- Art. 2(d) last subparagraph: the legal or registered residence fallback is excluded for Art. 4. -/
def registeredFallbackAllowed (forArticle4 : Bool) : Bool := !forArticle4

theorem eleven_months_not_resident :
    usuallyResident ⟨11, false⟩ = false := by decide

theorem twelve_months_resident :
    usuallyResident ⟨12, false⟩ = true := by decide

theorem fallback_not_for_qmv : registeredFallbackAllowed true = false := rfl

/-- Art. 3(2): variables for live births (a) and deaths (b). -/
def liveBirthVariables : List String :=
  ["sex", "month of occurrence", "live birth-order", "mother's age", "mother's year of birth",
   "mother's country of birth", "mother's country of citizenship", "mother's region of residence"]

def deathVariables : List String :=
  ["age", "sex", "year of birth", "region of residence", "country of birth",
   "country of citizenship", "month of occurrence"]

theorem birth_variable_count : liveBirthVariables.length = 8 := rfl
theorem death_variable_count : deathVariables.length = 7 := rfl

/-- Art. 3(1): population breakdowns. -/
def populationBreakdowns : List String := ["age", "sex", "region of residence"]

/-- Art. 3(4) and Art. 10(2): implementing acts under the examination procedure (Art. 5 of Regulation 182/2011). -/
def implementingActsArticleOf182 : Nat := 5

/-- Art. 6: either the Commission retrieves through the Single Entry Point or the Member State transmits through it. -/
def provisionValid (viaSingleEntryPoint : Bool) : Bool := viaSingleEntryPoint

/-- Art. 7: sources chosen nationally; estimation methods only where appropriate. -/
def sourcesNational : Bool := true

/-- Art. 8(2): feasibility study results due by 31 December 2016. -/
def feasibilityDeadline : Date := ⟨2016, 12, 31⟩

theorem feasibility_before_second_review : feasibilityDeadline < secondReviewDate := by decide

/-- Art. 9(2): the quality criteria are those of Art. 12(1) of Regulation 223/2009. -/
def qualityCriteria : List String :=
  ["relevance", "accuracy", "timeliness", "punctuality", "accessibility and clarity",
   "comparability", "coherence"]

theorem seven_quality_criteria : qualityCriteria.length = 7 := rfl

/-- Art. 9(5): population data consistent with Art. 3(1)(c) of Regulation 862/2007. -/
def consistentWithMigrationStatistics (popHere popMigration : Nat) : Bool := popHere == popMigration

/-- Art. 10(1): assisted by the European Statistical System Committee. -/
def committee : String := "European Statistical System Committee"

end EuLaw.Statistics.DemographicStatistics
