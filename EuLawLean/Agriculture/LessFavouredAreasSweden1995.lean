import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (Sweden):
Council Directive 95/498/EC

Source: Council Directive 95/498/EC of 23 November 1995 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Sweden),
OJ L 287, 30.11.1995, p. 33, ELI <http://data.europa.eu/eli/dir/1995/498/oj>,
consolidated version of 16 April 1996 (`01995L0498-19960416`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the less-favoured areas of Sweden shall be those listed in Annexes I, II and
  III, included in the Community list within the meaning of Art. 3(3), (4) and (5) of
  Directive 75/268/EEC.
* Art. 2: addressed to the Kingdom of Sweden.

Assumptions: none. Not modelled: the Annex lists, which keep the act partial.

Unlike the French Directive 86/655, which merely adds areas to an existing list, Art. 1
defines the Swedish less-favoured areas exhaustively by the Annexes.
-/

namespace EuLaw.Agriculture.LessFavouredAreasSweden1995

/-- The three categories of Directive 75/268 referred to. -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- The three Annexes of the Directive. -/
def annexes : List String := ["I", "II", "III"]

/-- Three Annexes. -/
theorem annexes_count : annexes.length = 3 := rfl

/-- The exhaustive reading of Art. 1: an area is a less-favoured area when the Annexes list
    it. -/
def listedOnly (_alreadyListed reListed : Bool) : Bool :=
  reListed

/-- The additive reading, as in Directive 86/655: already listed or added. -/
def onList (alreadyListed added : Bool) : Bool :=
  alreadyListed || added

/-- The two readings differ for an area already listed but not re-listed: kept under the
    additive reading, dropped under the exhaustive one. -/
theorem readings_differ : listedOnly true false ≠ onList true false := by decide

/-- An area listed again is a less-favoured area under both. -/
theorem both_list : listedOnly false true = onList false true := rfl

/-- An area never listed is not one under either. -/
theorem both_not : listedOnly false false = false ∧ onList false false = false := by
  decide

/-- The scope is the exhaustive one of Art. 1. -/
inductive Scope where
  | exhaustive
  | additive
  deriving DecidableEq, Repr

/-- The scope of this Directive. -/
def scope : Scope := .exhaustive

/-- Not the additive one. -/
theorem not_additive : scope ≠ .additive := by decide

/-- Art. 2: the Kingdom of Sweden. -/
def addressee : String := "Kingdom of Sweden"

/-- One Member State. -/
theorem one_addressee : [addressee].length = 1 := rfl

end EuLaw.Agriculture.LessFavouredAreasSweden1995
