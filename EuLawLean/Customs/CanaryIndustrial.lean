import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Temporary suspension of CCT duties on industrial imports into the Canary Islands:
Regulation (EU) 2021/2048

Source: Council Regulation (EU) 2021/2048 of 23 November 2021 temporarily suspending
autonomous Common Customs Tariff duties on imports of certain industrial products into the
Canary Islands, OJ L 420, 25.11.2021, p. 1, ELI
<http://data.europa.eu/eli/reg/2021/2048/oj>, original text (never consolidated),
retrieved from CELLAR. Adopted under Art. 349 TFEU.

Checked figures and rules:
* Art. 1: from 1 January 2022 to 31 December 2031, the Art. 56(2)(c) duties on imports into
  the Canary Islands of capital goods for commercial or industrial use (Annex I CN codes)
  are suspended in full; the goods must be used in accordance with Regulations 952/2013
  and 2015/2447 for at least 24 months after release into free circulation by economic
  operators located in the Canary Islands.
* Art. 2: over the same period, the duties on raw materials, parts and components
  (Annex II) used for industrial transformation or maintenance in the Canary Islands are
  suspended in full.
* Art. 3: the suspensions are subject to end-use customs supervision, Art. 254 of
  Regulation 952/2013.
* Art. 4(1): on a deflection of trade, the suspension may be temporarily withdrawn by
  implementing acts for a period not exceeding 12 months, under the examination procedure
  of Art. 5(2); the duties are secured by a guarantee and release is conditional on it.
* Art. 4(2): a definitive withdrawal decided by the Council within the 12 months collects
  the secured amounts; Art. 4(3): absent such a decision the guarantees are released.
* Art. 5: the Customs Code Committee of Art. 285(1) of Regulation 952/2013; Art. 5 of
  Regulation 182/2011.
* Art. 6: entry into force on the third day following publication (OJ of 25 November 2021,
  so 28 November 2021); application from 1 January 2022.
* Annexes I and II: 58 distinct CN codes in total, modelled as one list (the annex
  distinction is not carried by the code cells).

Assumptions: the CN codes are written without spaces; the ten-year span from 1 January
2022 to 31 December 2031 is 3 651 days between the two dates.
-/

namespace EuLaw.Customs.CanaryIndustrial

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two suspensions (Arts. 1 to 3) -/

/-- Art. 1 and Art. 6: the application period, 1 January 2022 to 31 December 2031. -/
def applicationFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 1 and Art. 6: the end of the application period. -/
def applicationTo : Date := ⟨2031, 12, 31⟩

/-- Art. 1: the ten-year span between the two dates. -/
theorem ten_years : applicationFrom.toDays + 3651 = applicationTo.toDays := by decide

/-- Art. 1: whether a day is inside the application period. -/
def inApplicationPeriod (d : Date) : Bool :=
  decide (applicationFrom.toDays ≤ d.toDays) && decide (d.toDays ≤ applicationTo.toDays)

/-- Art. 1: a day in 2026 is inside. -/
theorem inside_2026 : inApplicationPeriod ⟨2026, 6, 1⟩ = true := by decide

/-- Art. 1: 2032 is outside. -/
theorem outside_2032 : inApplicationPeriod ⟨2032, 1, 1⟩ = false := by decide

/-- Art. 1: the capital goods must be used at least 24 months after release into free
    circulation. -/
def capitalUseOk (months : Nat) : Bool := decide (24 ≤ months)

/-- Art. 1: 24 months of use satisfy the condition. -/
theorem use_at_24 : capitalUseOk 24 = true := by decide

/-- Art. 1: 23 months do not. -/
theorem use_at_23 : capitalUseOk 23 = false := by decide

/-- Art. 2: the two purposes of the raw materials, parts and components. -/
inductive Purpose where
  | industrialTransformation
  | maintenance
  deriving DecidableEq, Repr

/-- Art. 2: the two purposes. -/
def purposes : List Purpose := [.industrialTransformation, .maintenance]

/-- Art. 2: two purposes. -/
theorem purpose_count : purposes.length = 2 := rfl

/-- Art. 3: the end-use supervision article of the Union Customs Code. -/
def endUseArticle : String := "254"

/-! ## The Annex CN codes as data -/

/-- Annexes I and II: the 58 distinct CN codes, written without spaces. -/
def suspensionCodes : List String :=
  ["84186100", "90063000", "40113000", "84186900", "40117000",
  "84189100", "40118000", "90071000", "40119000", "90072000",
  "84312000", "90085000", "64034000", "84414000", "90101000",
  "64035105", "84501190", "90112090", "64035905", "84501200",
  "90303320", "64039105", "84501900", "64039905", "84502000",
  "91070000", "84509000", "84183080", "84723000", "95069190",
  "84184080", "95071000", "87049000", "95072090", "95073000",
  "55070000", "39021000", "55081010", "39031100", "55082010",
  "39031900", "39041000", "54011012", "39061000", "54011014",
  "54012010", "90029000", "90069100", "54041100", "90079100",
  "90079200", "56041000", "90089000", "44079940", "90109080",
  "91040000", "51100000", "63090000"]

/-- The Annexes list 58 codes. -/
theorem code_count : suspensionCodes.length = 58 := rfl

/-- No code is listed twice. -/
theorem codes_distinct : suspensionCodes.Nodup := by decide

/-- Annexes I and II: whether a CN code falls under a suspension.
    The CN distinction between capital goods (Annex I) and raw materials (Annex II) is
    not carried in the code list. -/
def inAnnex (code : String) : Bool := suspensionCodes.contains code

/-- A capital-goods code of Annex I is listed. -/
theorem listed_capital : inAnnex "84186100" = true := by decide

/-- A raw-material code is listed. -/
theorem listed_raw : inAnnex "39021000" = true := by decide

/-- A code of another chapter is not listed. -/
theorem not_listed : inAnnex "01012100" = false := by decide

/-! ## Deflection of trade (Art. 4) -/

/-- Art. 4(1): the temporary withdrawal lasts not more than 12 months. -/
def withdrawalMaxMonths : Nat := 12

/-- Art. 4(1): whether a withdrawal duration is lawful. -/
def withdrawalOk (months : Nat) : Bool := decide (months ≤ withdrawalMaxMonths)

/-- Art. 4(1): 12 months is within the limit. -/
theorem twelve_ok : withdrawalOk 12 = true := by decide

/-- Art. 4(1): 13 months is beyond it. -/
theorem thirteen_not_ok : withdrawalOk 13 = false := by decide

/-- Art. 4: the fate of the secured duties from the Council's decision. -/
inductive GuaranteeFate where
  /-- Art. 4(2): collected on a definitive withdrawal. -/
  | collected
  /-- Art. 4(2): kept when the suspension is maintained.
      Art. 4(3): released when no decision came within 12 months. -/
  | released
  deriving DecidableEq, Repr

/-- Art. 4: the Council's decision decides the fate of the guarantees, which are released
    absent a definitive withdrawal in time. -/
def guaranteeFate (definitiveWithdrawal inTime : Bool) : GuaranteeFate :=
  if definitiveWithdrawal && inTime then .collected else .released

/-- Art. 4(2): a definitive withdrawal in time collects. -/
theorem collected : guaranteeFate true true = .collected := rfl

/-- Art. 4(3): no decision in time releases. -/
theorem released_late (d : Bool) : guaranteeFate d false = .released := by
  cases d <;> rfl

/-! ## Committee and entry into force (Arts. 5 and 6) -/

/-- Art. 5(2): the examination procedure of Regulation 182/2011. -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 5(2): the examination procedure applies. -/
def art4Procedure : Procedure := .examination

/-- Art. 5(2): examination, not advisory. -/
theorem examination_used : art4Procedure ≠ .advisory := by decide

/-- Art. 6: publication in the Official Journal on 25 November 2021. -/
def published : Date := ⟨2021, 11, 25⟩

/-- Art. 6: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 6: the Regulation entered into force on 28 November 2021. -/
theorem entry_eq : entryDate = ⟨2021, 11, 28⟩ := by decide

/-- Art. 6: application starts on 1 January 2022. -/
theorem application_after_entry : entryDate.toDays < applicationFrom.toDays := by decide

end EuLaw.Customs.CanaryIndustrial
