import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# European sustainability reporting standards: Commission Delegated Regulation (EU)
2023/2772

Source: Commission Delegated Regulation (EU) 2023/2772 of 31 July 2023 supplementing
Directive 2013/34/EU as regards sustainability reporting standards, OJ L 2772,
22.12.2023, p. 1, ELI <http://data.europa.eu/eli/reg_del/2023/2772/oj>, consolidated
version 02023R2772-20250101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the standards undertakings use for their sustainability reporting under
  Arts. 19a and 29a of Directive 2013/34/EU, following the timetable of Art. 5(2) of
  Directive (EU) 2022/2464, are set out in Annexes I and II.
* Annex I: twelve standards: the two cross-cutting ones (ESRS 1 general requirements,
  ESRS 2 general disclosures), five environmental (E1 climate change, E2 pollution,
  E3 water and marine resources, E4 biodiversity and ecosystems, E5 resource use and
  circular economy), four social (S1 own workforce, S2 workers in the value chain,
  S3 affected communities, S4 consumers and end-users) and one governance (G1 business
  conduct).
* Art. 2: entry into force on the third day following publication (OJ of
  22 December 2023, so 25 December 2023); application from 1 January 2024 for the
  financial years beginning on or after that date.

Assumptions: the standards' content (disclosure requirements, datapoints) is not
modelled, only their architecture. Annex II (acronyms and glossary) is data.
-/

namespace EuLaw.Company.Esrs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The twelve standards (Art. 1, Annex I) -/

/-- Annex I: the twelve standards with their titles, in the order of the Annex. -/
def standards : List (String × String) :=
  [("ESRS 1", "General requirements"),
   ("ESRS 2", "General disclosures"),
   ("ESRS E1", "Climate change"),
   ("ESRS E2", "Pollution"),
   ("ESRS E3", "Water and marine resources"),
   ("ESRS E4", "Biodiversity and ecosystems"),
   ("ESRS E5", "Resource use and circular economy"),
   ("ESRS S1", "Own workforce"),
   ("ESRS S2", "Workers in the value chain"),
   ("ESRS S3", "Affected communities"),
   ("ESRS S4", "Consumers and end-users"),
   ("ESRS G1", "Business conduct")]

/-- Annex I: twelve standards. -/
theorem standard_count : standards.length = 12 := rfl

/-- Annex I: the environmental standards. -/
def environmental : List String :=
  ["ESRS E1", "ESRS E2", "ESRS E3", "ESRS E4", "ESRS E5"]

/-- Annex I: five environmental standards, all listed in the Annex. -/
theorem environmental_count : environmental.length = 5 := rfl

/-- Annex I: the social standards. -/
def social : List String := ["ESRS S1", "ESRS S2", "ESRS S3", "ESRS S4"]

/-- Annex I: four social standards. -/
theorem social_count : social.length = 4 := rfl

/-- Annex I: the governance standard, G1. -/
def governance : List String := ["ESRS G1"]

/-- Annex I: one governance standard. -/
theorem governance_count : governance.length = 1 := rfl


/-- Annex I: the cross-cutting standards, the two without a letter. -/
def crossCutting : List String := ["ESRS 1", "ESRS 2"]

/-- Annex I: the four groups add up to twelve. -/
theorem groups_sum :
    crossCutting.length + environmental.length + social.length + governance.length =
      12 := by decide

/-- Annex I: every grouped standard belongs to the Annex list. -/
theorem groups_listed :
    (crossCutting ++ environmental ++ social ++ governance).all
      (standards.map (·.1)).contains = true := by decide


/-- Annex I: the first standard is the general requirements. -/
theorem first_standard : standards[0]? = some ("ESRS 1", "General requirements") := by
  decide

/-- Annex I: the second is the general disclosures. -/
theorem second_standard : standards[1]? = some ("ESRS 2", "General disclosures") := by
  decide

/-- Annex I: each standard has a distinct number. -/
def orders : List String := standards.map (·.1)

/-- Annex I: the order numbers are distinct. -/
theorem orders_distinct : orders.eraseDups.length = 12 := by decide

/-- Annex I: the titles are distinct too. -/
theorem titles_distinct : (standards.map (·.2)).eraseDups.length = 12 := by decide

/-! ## Double materiality (ESRS 1) -/

/-- ESRS 1: the two materiality dimensions. -/
def materialityDimensions : List String := ["impact materiality", "financial materiality"]

/-- ESRS 1: two dimensions. -/
theorem materiality_count : materialityDimensions.length = 2 := rfl

/-- ESRS 1: a matter is reportable on either dimension, not only on both. -/
def reportable (impact financial : Bool) : Bool := impact || financial

/-- ESRS 1: impact alone suffices. -/
theorem impact_suffices : reportable true false = true := rfl

/-- ESRS 1: financial alone suffices. -/
theorem financial_suffices : reportable false true = true := rfl

/-- ESRS 1: neither dimension, nothing to report. -/
theorem not_reportable : reportable false false = false := rfl

/-! ## Annexes and entry into force (Arts. 1 and 2) -/

/-- Art. 1: two Annexes, the standards and the glossary. -/
def annexes : List String := ["I: ESRS", "II: acronyms and glossary"]

/-- Art. 1: two Annexes. -/
theorem annex_count : annexes.length = 2 := rfl

/-- Art. 2: publication in the Official Journal on 22 December 2023. -/
def published : Date := ⟨2023, 12, 22⟩

/-- Art. 2: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 2: the Regulation entered into force on 25 December 2023. -/
theorem entry_eq : entryDate = ⟨2023, 12, 25⟩ := by decide

/-- Art. 2: application from 1 January 2024 for the financial years beginning on or after
    that date. -/
def appliesFrom : Date := ⟨2024, 1, 1⟩

/-- Art. 2: whether a financial year beginning on a date is covered. -/
def yearCovered (start : Date) : Bool := decide (appliesFrom.toDays ≤ start.toDays)

/-- Art. 2: the financial year beginning on 1 January 2024 is covered. -/
theorem covered_2024 : yearCovered ⟨2024, 1, 1⟩ = true := by decide

/-- Art. 2: the financial year beginning on 31 December 2023 is not. -/
theorem not_covered_2023 : yearCovered ⟨2023, 12, 31⟩ = false := by decide

/-- Art. 2: entry into force precedes the application. -/
theorem entry_before_application : entryDate.toDays < appliesFrom.toDays := by decide

end EuLaw.Company.Esrs
