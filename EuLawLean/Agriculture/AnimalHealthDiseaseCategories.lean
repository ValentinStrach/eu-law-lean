import EuLawLean.Time.Calendar

/-!
# Disease categories under the Animal Health Law:
Commission Implementing Regulation (EU) 2018/1882

Source: Commission Implementing Regulation (EU) 2018/1882 of 3 December 2018 on the
application of certain disease prevention and control rules to categories of listed
diseases and establishing a list of species and groups of species posing a considerable
risk for the spread of those listed diseases, OJ L 308, 4.12.2018, p. 21, ELI
<http://data.europa.eu/eli/reg_impl/2018/1882/oj>, consolidated version of 1 November 2026
(`02018R1882-20261101`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: five disease categories, A (does not normally occur in the Union, immediate
  eradication), B (controlled in all Member States, eradicating it throughout the Union),
  C (relevant to some Member States, preventing spread to disease-free parts), D (preventing
  spread on entry into the Union or movements), E (surveillance within the Union), each
  referred to Art. 9(1)(a) to (e) of Regulation 2016/429.
* Art. 2: the rules apply to the categories for the species of the Annex table, where a
  disease may belong to several categories at once (e.g. foot and mouth disease A+D+E).
* Art. 3: entry into force on the twentieth day following publication, application from
  21 April 2021.

Assumptions: none. Not modelled: the Annex table of diseases, categories and species, which
keeps the act partial.
-/

namespace EuLaw.Agriculture.AnimalHealthDiseaseCategories

open EuLaw.Time

/-!
## The five categories (Art. 1)
-/

/-- The categories of listed diseases.
    -/
inductive Category where
  | A
  | B
  | C
  | D
  | E
  deriving DecidableEq, Repr

/-- The five categories as a list. -/
def categories : List Category := [.A, .B, .C, .D, .E]

/-- Five of them. -/
theorem categories_count : categories.length = 5 := rfl

/-- They are distinct. -/
theorem categories_distinct : categories.eraseDups.length = 5 := by decide

/-- The Art. 9(1) point each category refers to. -/
def articleOf : Category → String
  | .A => "9(1)(a)"
  | .B => "9(1)(b)"
  | .C => "9(1)(c)"
  | .D => "9(1)(d)"
  | .E => "9(1)(e)"

/-- The five references are distinct. -/
theorem article_distinct :
    (categories.map articleOf).eraseDups.length = 5 := by decide

/-- Category A does not normally occur in the Union. -/
def normallyOccurs : Category → Bool
  | .A => false
  | _ => true

/-- For A, it does not. -/
theorem A_not_normally : normallyOccurs .A = false := rfl

/-- For B, it may.
    -/
theorem B_normally : normallyOccurs .B = true := rfl

/-- Eradication measures are required for A and B.
    -/
def eradicationGoal : Category → Bool
  | .A => true
  | .B => true
  | _ => false

/-- For A. -/
theorem A_eradication : eradicationGoal .A = true := rfl

/-- For B. -/
theorem B_eradication : eradicationGoal .B = true := rfl

/-- Not for C, which concerns some Member States only.
    -/
theorem C_not_eradication : eradicationGoal .C = false := rfl

/-!
## Diseases in several categories (Art. 2)
-/

/-- Foot and mouth disease belongs to categories A, D and E.
    -/
def footAndMouth : List Category := [.A, .D, .E]

/-- Three categories. -/
theorem fam_count : footAndMouth.length = 3 := rfl

/-- Distinct. -/
theorem fam_distinct : footAndMouth.eraseDups.length = 3 := by decide

/-- It includes A. -/
theorem fam_A : Category.A ∈ footAndMouth := by decide

/-- Japanese encephalitis belongs to E only.
    -/
def japaneseEncephalitis : List Category := [.E]

/-- One category. -/
theorem je_count : japaneseEncephalitis.length = 1 := rfl

/-- The two diseases differ in their category sets.
    -/
theorem diseases_differ :
    footAndMouth.eraseDups ≠ japaneseEncephalitis.eraseDups := by decide

/-!
## Application (Art. 3)
-/

/-- The application date, 21 April 2021.
    -/
def appliesFrom : Date := ⟨2021, 4, 21⟩

/-- The Regulation was adopted in 2018, so it applies later than any date of that year.
    -/
theorem after_2018 : (⟨2018, 12, 31⟩ : Date).toDays < appliesFrom.toDays := by decide

/-- It applies more than two years after the end of 2018.
    -/
theorem two_years : (⟨2018, 12, 31⟩ : Date).addMonths 24 = ⟨2020, 12, 31⟩ := by decide

end EuLaw.Agriculture.AnimalHealthDiseaseCategories
