import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (Portugal):
Council Directive 86/467/EEC

Source: Council Directive 86/467/EEC of 14 July 1986 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Portugal),
OJ L 273, 24.9.1986, p. 173, ELI <http://data.europa.eu/eli/dir/1986/467/oj>, consolidated
version of 11 June 1988 (`01986L0467-19880611`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas of Portugal listed in the Annex are included in the Community list of
  less-favoured agricultural areas within the meaning of Art. 3(3), (4) and (5) of
  Directive 75/268/EEC.
* Art. 2: addressed to the Portuguese Republic.
* Annex: the areas are listed by three territorial levels, distrito, concelho and
  freguesia, unlike the Spanish Annex, which lists municipalities.

Assumptions: none. Not modelled: the Annex list itself, which keeps the act partial.
-/

namespace EuLaw.Agriculture.LessFavouredAreasPortugal1986

/-- The three categories of Directive 75/268 referred to. -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool :=
  inAnnex

/-- A listed area is less-favoured. -/
theorem listed : lessFavoured true = true := rfl

/-- An unlisted one is not. -/
theorem unlisted : lessFavoured false = false := rfl

/-! ## The territorial levels of the Annex -/

/-- The three levels of the Portuguese Annex. -/
inductive TerritorialLevel where
  | distrito
  | concelho
  | freguesia
  deriving DecidableEq, Repr

/-- The levels used. -/
def levels : List TerritorialLevel := [.distrito, .concelho, .freguesia]

/-- Three levels. -/
theorem levels_count : levels.length = 3 := rfl

/-- They are distinct. -/
theorem levels_distinct : levels.eraseDups.length = 3 := by decide

/-- The finest level is the freguesia. -/
def finest : TerritorialLevel → Bool
  | .freguesia => true
  | _ => false

/-- The freguesia is the finest. -/
theorem freguesia_finest : finest .freguesia = true := rfl

/-- The distrito is not. -/
theorem distrito_not_finest : finest .distrito = false := rfl

/-- The concelho is not either. -/
theorem concelho_not_finest : finest .concelho = false := rfl

/-- An area is listed at a level only if the level is one of the three. -/
def levelListed (l : TerritorialLevel) : Bool :=
  decide (l ∈ levels)

/-- Every level is listed. -/
theorem every_level_listed (l : TerritorialLevel) : levelListed l = true := by
  cases l <;> decide

/-! ## Addressee (Art. 2) -/

/-- Art. 2: the Portuguese Republic. -/
def addressee : String := "Portuguese Republic"

/-- One Member State. -/
theorem one_addressee : [addressee].length = 1 := rfl

end EuLaw.Agriculture.LessFavouredAreasPortugal1986
