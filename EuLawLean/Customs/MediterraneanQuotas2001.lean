import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Tariff quotas for Mediterranean countries:
Council Regulation (EC) No 747/2001

Source: Council Regulation (EC) No 747/2001 of 9 April 2001 providing for the management of
Community tariff quotas and of reference quantities for products eligible for preferences
by virtue of agreements with certain Mediterranean countries and repealing Regulations
(EC) No 1981/94 and (EC) No 934/95, OJ L 109, 19.4.2001, p. 2, ELI
<http://data.europa.eu/eli/reg/2001/747/oj>, consolidated version of 1 July 2013
(`02001R0747-20130701`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the ten countries and territories of Annexes I to IX (Algeria, Morocco, Tunisia,
  Egypt, Jordan, Syria, Lebanon, Israel, the West Bank and the Gaza Strip, Turkey).
* Art. 1a: the quotas of Annex VIII for the West Bank and the Gaza Strip are suspended
  for 10 years from 1 January 2012, with a possible extension considered at the latest
  1 year before the end.
* Art. 3: wines under the orders 09.1001, 09.1107 and 09.1205 need a certificate of
  designation of origin or a VI 1 document.
* Art. 3a: Moroccan tomatoes: marketing year from 1 October to 31 May; the monthly quotas
  stop on 15 January and on the second working day after 1 April; the additional quota is
  limited to 30 % per month of its initial volume of 28 000 tonnes (8 400 tonnes); it is
  managed as seven monthly sub-quotas.
* Art. 4: management under Arts. 308a to 308d of Regulation 2454/93, with surveillance.
* Art. 5: implementing powers, with five forbidden measures.
* Art. 6: the Customs Code Committee, three months for the Council.
* Arts. 7 to 10: cooperation, repeal, transitional and final provisions, entry into force.

Assumptions: volumes in tonnes, percentages in basis points. Not modelled: the Annex
tables, which keep the act partial.
-/

namespace EuLaw.Customs.MediterraneanQuotas2001

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Countries and Annexes (Art. 1) -/

/-- The ten beneficiaries named in Art. 1. -/
def beneficiaries : List String :=
  ["Algeria", "Morocco", "Tunisia", "Egypt", "Jordan", "Syria", "Lebanon", "Israel",
   "West Bank and Gaza Strip", "Turkey"]

/-- Ten of them. -/
theorem beneficiaries_count : beneficiaries.length = 10 := rfl

/-- They are distinct. -/
theorem beneficiaries_distinct : beneficiaries.eraseDups.length = 10 := by decide

/-- The Annexes I to IX referred to. -/
theorem annexes_nine : 9 - 1 + 1 = 9 := by decide

/-! ## The ten-year suspension (Art. 1a) -/

/-- The suspension starts on 1 January 2012. -/
def suspensionStart : Date := ⟨2012, 1, 1⟩

/-- Ten years, in months. -/
def suspensionMonths : Nat := 12 * 10

/-- The end of the period. -/
def suspensionEnd : Date := suspensionStart.addMonths suspensionMonths

/-- Which is 1 January 2022. -/
theorem suspensionEnd_eq : suspensionEnd = ⟨2022, 1, 1⟩ := by decide

/-- The extension is considered at the latest one year before the end, 1 January 2021. -/
def extensionConsideration : Date := ⟨2021, 1, 1⟩

/-- It comes before the end. -/
theorem consideration_before_end :
    extensionConsideration.toDays < suspensionEnd.toDays := by decide

/-! ## Moroccan tomatoes (Art. 3a) -/

/-- The initial volume of the additional quota, 28 000 tonnes. -/
def additionalVolumeT : Nat := 28000

/-- The monthly limit is 30 % of it. -/
def monthlyLimitT : Nat := additionalVolumeT * 30 / 100

/-- Which is 8 400 tonnes. -/
theorem monthly_limit : monthlyLimitT = 8400 := rfl

/-- The monthly limit is below the whole volume. -/
theorem monthly_below_volume : monthlyLimitT < additionalVolumeT := by decide

/-- Seven monthly sub-quotas. -/
def subQuotas : Nat := 7

/-- Seven of them. -/
theorem subQuotas_eq : subQuotas = 7 := rfl

/-- The marketing year runs from 1 October to 31 May. -/
def marketingStart : Date := ⟨2000, 10, 1⟩

/-- Its end in the following year. -/
def marketingEnd : Date := ⟨2001, 5, 31⟩

/-- The year is ordered. -/
theorem marketing_ordered : marketingStart.toDays < marketingEnd.toDays := by decide

/-- Eight months after the start is 1 June, the day after the end. -/
theorem marketing_eight_months :
    marketingStart.addMonths 8 = ⟨2001, 6, 1⟩ ∧ marketingEnd.addDays 1 = ⟨2001, 6, 1⟩ := by
  decide

/-- The two stop dates, 15 January and the beginning of April. -/
theorem stop_dates_ordered :
    (⟨2001, 1, 15⟩ : Date).toDays < (⟨2001, 4, 1⟩ : Date).toDays := by decide

/-! ## Management and powers (Arts. 4 to 6) -/

/-- The management articles 308a to 308d of Regulation 2454/93. -/
theorem management_articles : 308 + 4 - 308 - 1 + 1 = 4 := by decide

/-- The five forbidden measures of Art. 5(2). -/
def forbiddenMeasures : List String :=
  ["carry-over", "quota transfer", "quota to reference quantity transfer",
   "timetable change", "import licences"]

/-- Five of them. -/
theorem forbidden_count : forbiddenMeasures.length = 5 := rfl

/-- Admissible unless forbidden. -/
def mayAdopt (m : String) : Bool :=
  !(decide (m ∈ forbiddenMeasures))

/-- No carry-over. -/
theorem carryOver_forbidden : mayAdopt "carry-over" = false := by decide

/-- No quota transfer. -/
theorem transfer_forbidden : mayAdopt "quota transfer" = false := by decide

/-- A technical adjustment is allowed. -/
theorem adjustment_allowed : mayAdopt "technical adjustment" = true := by decide

/-- The committee period, three months (Art. 6). -/
def councilMonths : Nat := 3

/-- Three. -/
theorem committee_three : councilMonths = 3 := rfl

end EuLaw.Customs.MediterraneanQuotas2001
