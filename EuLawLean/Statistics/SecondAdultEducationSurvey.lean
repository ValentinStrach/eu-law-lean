import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# The second adult education survey: Regulation (EU) No 1175/2014

Source: Commission Regulation (EU) No 1175/2014 of 30 October 2014 implementing Regulation (EC) No
452/2008 concerning the production and development of statistics on education and lifelong
learning, as regards statistics on the participation of adults in lifelong learning,
OJ L 316, 4.11.2014, p. 4, ELI <http://data.europa.eu/eli/reg/2014/1175/oj>, original text
32014R1175 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the data collection between 1 July 2016 and 31 March 2017, with a reference period of the
  12 months before the interview.
* Art. 2: the age range 25-64, with 18-24 and 65-69 optional.
* Art. 3: the variables of Annex I. Art. 4: the sampling and precision standards of Annex II.
* Art. 5: the standard quality report, structured by the ESS Standard Quality Report Structure.
* Art. 6(1): clean micro-data within six months after the end of the national collection period.
  Art. 6(2): the quality report within three months after the delivery of the micro-data.
* Art. 7: minimum requirements, further national requirements possible.
* Art. 8: repeal of Regulation 823/2010.
* Art. 9: entry into force on the twentieth day following publication.

Assumptions: the variables are Annex data; the age ranges and periods are modelled.
-/

namespace EuLaw.Statistics.SecondAdultEducationSurvey

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Age ranges (Art. 2) -/

/-- Art. 2: the core age range, 25 to 64. -/
def coreMin : Nat := 25

/-- The upper bound of the core range. -/
def coreMax : Nat := 64

/-- Art. 2: whether an age is in the core range. -/
def inCore (age : Nat) : Bool := decide (coreMin ≤ age && age ≤ coreMax)

/-- Art. 2: 25 is in. -/
theorem twenty_five_in : inCore 25 = true := by decide

/-- Art. 2: 64 is in. -/
theorem sixty_four_in : inCore 64 = true := by decide

/-- Art. 2: 24 is out. -/
theorem twenty_four_out : inCore 24 = false := by decide

/-- Art. 2: 65 is out. -/
theorem sixty_five_out : inCore 65 = false := by decide

/-- Art. 2: the optional ranges, 18-24 and 65-69. -/
def inOptional (age : Nat) : Bool :=
  decide ((18 ≤ age && age ≤ 24) || (65 ≤ age && age ≤ 69))

/-- Art. 2: 18 is optional. -/
theorem eighteen_optional : inOptional 18 = true := by decide

/-- Art. 2: 24 is optional. -/
theorem twenty_four_optional : inOptional 24 = true := by decide

/-- Art. 2: 65 is optional. -/
theorem sixty_five_optional : inOptional 65 = true := by decide

/-- Art. 2: 69 is optional. -/
theorem sixty_nine_optional : inOptional 69 = true := by decide

/-- Art. 2: 70 is covered by neither range. -/
theorem seventy_neither : inCore 70 = false ∧ inOptional 70 = false := by decide

/-- Art. 2: at 40 a person is in the core range and not in the optional ones. -/
theorem disjoint_at_40 : inCore 40 = true ∧ inOptional 40 = false := by decide

/-- Art. 2: at 20 a person is in the optional range only. -/
theorem optional_at_20 : inCore 20 = false ∧ inOptional 20 = true := by decide

/-- Art. 2: together the ranges cover 18 to 69, checked at the bounds and one example. -/
theorem covers_bounds :
    inCore 18 || inOptional 18 = true ∧ inCore 69 || inOptional 69 = true ∧
      inCore 70 || inOptional 70 = false := by decide

/-! ## Periods (Arts. 1 and 6) -/

/-- Art. 1: the collection starts on 1 July 2016. -/
def collectionStart : Date := ⟨2016, 7, 1⟩

/-- Art. 1: and ends on 31 March 2017. -/
def collectionEnd : Date := ⟨2017, 3, 31⟩

/-- Art. 1: the collection period is ordered. -/
theorem collection_ordered : collectionStart.toDays < collectionEnd.toDays := by decide

/-- Art. 1: the reference period of 12 months before the interview. -/
def referenceMonths : Nat := 12

/-- Art. 6(1): the micro-data are due within six months after the end of the collection. -/
def microDataMonths : Nat := 6

/-- Art. 6(1): the end of that period, under Regulation 1182/71. -/
def microDataDeadline (hol : List Date) : Nat :=
  periodEnd hol collectionEnd (.months microDataMonths)

/-- Art. 6(1): the period lasts at least six months. -/
theorem microData_ge (hol : List Date) :
    (collectionEnd.addMonths 6).toDays ≤ microDataDeadline hol := by
  unfold microDataDeadline microDataMonths
  exact lastDay_le_periodEnd hol collectionEnd (.months 6)

/-- Art. 6(2): the quality report is due within three months after the delivery. -/
def qualityReportMonths : Nat := 3

/-- Art. 6(2): the quality report comes after the micro-data delivery. -/
theorem report_after_delivery : 0 < qualityReportMonths := by decide

/-- Art. 6(2): the end of the report period from a delivery date, under Regulation 1182/71. -/
def qualityReportDeadline (hol : List Date) (delivery : Date) : Nat :=
  periodEnd hol delivery (.months qualityReportMonths)

/-- Art. 6(2): the report period lasts at least three months. -/
theorem qualityReport_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ qualityReportDeadline hol d := by
  unfold qualityReportDeadline qualityReportMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-! ## Minimum requirements and repeal (Arts. 7 and 8) -/

/-- Art. 7: the requirements are minimum ones, further national requirements possible if the
    quality requirements are met. -/
def furtherRequirement (qualityMet : Bool) : Bool := qualityMet

/-- Art. 7: without quality, no further national requirement. -/
theorem no_further_without_quality : furtherRequirement false = false := rfl

/-- Art. 8: Regulation 823/2010 is repealed. -/
def repealedRegulation : String := "823/2010"

/-- Art. 8: the repealed Regulation is 823/2010. -/
theorem repealed : repealedRegulation = "823/2010" := rfl

/-! ## Entry into force (Art. 9) -/

/-- Art. 9: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Statistics.SecondAdultEducationSurvey
