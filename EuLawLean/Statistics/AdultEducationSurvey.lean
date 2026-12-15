import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical items and formats of the adult education survey: Implementing Regulation (EU)
2021/861

Source: Commission Implementing Regulation (EU) 2021/861 of 21 May 2021 specifying the technical
items of the data set and establishing the technical formats for transmission of information on
the organisation of a sample survey in the education and training domain pursuant to Regulation
(EU) 2019/1700, OJ L 190, 31.5.2021, p. 25, ELI
<http://data.europa.eu/eli/reg_impl/2021/861/oj>, original text 32021R0861 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the technical items and formats for the adult education survey (AES).
* Art. 2: definitions of fieldwork period, reference period and reference date.
* Art. 3: the variables and their characteristics (topics, identifiers, codes, filters) in the
  Annex.
* Art. 4(1): target population, all persons aged 18 to 69 usually residing in private households.
* Art. 4(2): the sample of persons aged 18 to 69 or of households with at most one person in the
  age range.
* Art. 5(1): the reference period for participation is the 12 months before the interview; other
  data refer to the reference date. Art. 5(2): age in completed years.
* Art. 6: nationally representative probability samples, with the precision requirements of
  Annex II to Regulation 2019/1700.
* Art. 7(1): for respondents in more than five non-formal learning activities, five are selected
  at random. Art. 7(2): for more than two, two are selected.
* Art. 8(1): interviews every six years, between 1 July and 31 March, the first starting on
  1 July 2022. Art. 8(2): fieldwork of at most six months. Art. 8(3): computer-assisted methods.
* Art. 9: weighting for the population aged 18 to 69, by sex, age group and region.
* Art. 10: electronic microdata, pre-checked against the validation rules.
* Art. 11: entry into force on the twentieth day following publication.

Assumptions: the Annex items are data, not modelled.
-/

namespace EuLaw.Statistics.AdultEducationSurvey

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Target population (Art. 4) -/

/-- Art. 4(1): the age range, 18 to 69. -/
def minAge : Nat := 18

/-- The upper bound. -/
def maxAge : Nat := 69

/-- Art. 4(1): whether a person is in the target population by age. -/
def inAgeRange (age : Nat) : Bool := decide (minAge ≤ age && age ≤ maxAge)

/-- Art. 4(1): 18 is in. -/
theorem eighteen_in : inAgeRange 18 = true := by decide

/-- Art. 4(1): 69 is in. -/
theorem sixty_nine_in : inAgeRange 69 = true := by decide

/-- Art. 4(1): 17 is out. -/
theorem seventeen_out : inAgeRange 17 = false := by decide

/-- Art. 4(1): 70 is out. -/
theorem seventy_out : inAgeRange 70 = false := by decide

/-- Art. 4(1): the range has 52 years (69 - 18 + 1). -/
theorem range_years : maxAge - minAge + 1 = 52 := rfl

/-- Art. 4(1): residence in a private household is required. -/
def privateHousehold (isPrivate : Bool) : Bool := isPrivate

/-! ## Reference periods (Art. 5) -/

/-- Art. 5(1): the reference period for participation is the 12 months before the interview. -/
def referenceMonths : Nat := 12

/-- Art. 5(1): the end of that period, under Regulation 1182/71. -/
def referenceEnd (hol : List Date) (interview : Date) : Nat :=
  periodEnd hol interview (.months referenceMonths)

/-- Art. 5(1): the period lasts at least twelve months. -/
theorem reference_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ referenceEnd hol d := by
  unfold referenceEnd referenceMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 5(2): the age is in completed years, the difference of the years. -/
def completedYears (birthYear referenceYear : Nat) : Nat :=
  referenceYear - birthYear

/-- Art. 5(2): a person born in 2000 is 26 in 2026. -/
theorem age_2026 : completedYears 2000 2026 = 26 := rfl

/-! ## Sample selection (Art. 7) -/

/-- Art. 7(1): at most five activities are examined, the smallest of the number available and five. -/
def selectedActivities (available : Nat) : Nat :=
  min available 5

/-- Art. 7(1): with six activities, five are selected. -/
theorem six_to_five : selectedActivities 6 = 5 := rfl

/-- Art. 7(1): with four, all four. -/
theorem four_to_four : selectedActivities 4 = 4 := rfl

/-- Art. 7(1): never more than five. -/
theorem at_most_five (n : Nat) : selectedActivities n ≤ 5 := by
  unfold selectedActivities
  exact Nat.min_le_right n 5

/-- Art. 7(2): at most two detailed activities. -/
def detailedActivities (available : Nat) : Nat :=
  min available 2

/-- Art. 7(2): with three activities, two are detailed. -/
theorem three_to_two : detailedActivities 3 = 2 := rfl

/-- Art. 7(2): never more than two. -/
theorem at_most_two (n : Nat) : detailedActivities n ≤ 2 := by
  unfold detailedActivities
  exact Nat.min_le_right n 2

/-! ## Data-gathering periods (Art. 8) -/

/-- Art. 8(1): the survey is six-yearly. -/
def surveyPeriodYears : Nat := 6

/-- Art. 8(1): the third survey, six years after 2022, is in 2028. -/
theorem next_survey : 2022 + surveyPeriodYears = 2028 := rfl

/-- Art. 8(1): the interview window, from 1 July to 31 March of the following year. -/
def interviewStart : Date := ⟨2022, 7, 1⟩

/-- The end of the first window. -/
def interviewEnd : Date := ⟨2023, 3, 31⟩

/-- Art. 8(1): the window is ordered. -/
theorem window_ordered : interviewStart.toDays < interviewEnd.toDays := by decide

/-- Art. 8(2): the fieldwork lasts at most six months. -/
def fieldworkValid (months : Nat) : Bool := decide (months ≤ 6)

/-- Art. 8(2): six months are admissible. -/
theorem six_months_ok : fieldworkValid 6 = true := by decide

/-- Art. 8(2): seven are not. -/
theorem seven_months_not : fieldworkValid 7 = false := by decide

/-! ## Entry into force (Art. 11) -/

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 11: for the OJ of 31 May 2021, entry into force on 20 June 2021, before the first interview period of 1 July 2022. -/
theorem entry_before_fieldwork : (entryDate ⟨2021, 5, 31⟩).toDays < interviewStart.toDays := by
  decide

end EuLaw.Statistics.AdultEducationSurvey
