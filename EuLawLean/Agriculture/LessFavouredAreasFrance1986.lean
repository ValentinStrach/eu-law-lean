import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (France):
Council Directive 86/655/EEC

Source: Council Directive 86/655/EEC of 18 December 1986 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (France),
OJ L 382, 31.12.1986, p. 23, ELI <http://data.europa.eu/eli/dir/1986/655/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas of France listed in the Annex are added to the Community list of
  less-favoured farming areas within the meaning of Art. 3(4) and (5) of Directive
  75/268/EEC (two categories only, unlike the Spanish and Portuguese Directives, which also
  cover Art. 3(3)).
* Art. 2: addressed to the French Republic.
* Annex: the listed units are cantons, communes or parts of communes.

Assumptions: none. Not modelled: the Annex list itself, which keeps the act partial.
-/

namespace EuLaw.Agriculture.LessFavouredAreasFrance1986

/-- The two categories of Directive 75/268 referred to: Art. 3(4) and (5). -/
def categories : List String := ["Art. 3(4)", "Art. 3(5)"]

/-- Two categories. -/
theorem category_count : categories.length = 2 := rfl

/-- The addition extends the existing Community list rather than replacing it: an area is on
    the list when it was already there or when the Annex adds it. -/
def onList (alreadyListed addedByAnnex : Bool) : Bool :=
  alreadyListed || addedByAnnex

/-- An addition alone puts the area on the list. -/
theorem added_on_list : onList false true = true := rfl

/-- An already listed area stays. -/
theorem already_on_list : onList true false = true := rfl

/-- Neither, not on the list. -/
theorem neither_not : onList false false = false := rfl

/-- The Annex units: cantons, communes or parts of communes. -/
def annexUnits : List String := ["canton", "commune", "part of commune"]

/-- Three kinds of unit. -/
theorem units_count : annexUnits.length = 3 := rfl

/-- They are distinct. -/
theorem units_distinct : annexUnits.eraseDups.length = 3 := by decide

/-- Art. 2: the French Republic. -/
def addressee : String := "French Republic"

/-- One Member State. -/
theorem one_addressee : [addressee].length = 1 := rfl

end EuLaw.Agriculture.LessFavouredAreasFrance1986
