import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (Spain):
Council Directive 86/466/EEC

Source: Council Directive 86/466/EEC of 14 July 1986 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Spain),
OJ L 273, 24.9.1986, p. 104, ELI <http://data.europa.eu/eli/dir/1986/466/oj>, consolidated
version of 21 April 1997 (`01986L0466-19970421`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the areas of Spain listed in the Annex are included in the Community list of
  less-favoured agricultural areas within the meaning of Art. 3(3), (4) and (5) of
  Directive 75/268/EEC.
* Art. 1(2): the areas where the EAGGF Guidance reimbursement is increased to 50 % under
  Art. 26(4) of Regulation 797/85 are marked by an asterisk in the Annex.
* Art. 2: addressed to the Kingdom of Spain.

Assumptions: none. Not modelled: the immense Annex listing the Spanish municipalities by
province, which keeps the act partial.
-/

namespace EuLaw.Agriculture.LessFavouredAreasSpain

/-- The three categories of Directive 75/268 referred to: Art. 3(3), (4) and (5). -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- They are distinct. -/
theorem category_distinct : categories.eraseDups.length = 3 := by decide

/-- An area is less-favoured when it appears in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool :=
  inAnnex

/-- A listed area is less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- An unlisted one is not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-- The three categories each map to a kind of area. -/
inductive AreaKind where
  | hill
  | other
  | specificHandicap
  deriving DecidableEq, Repr

/-- The reference of each kind. -/
def categoryOf : AreaKind → String
  | .hill => "Art. 3(3)"
  | .other => "Art. 3(4)"
  | .specificHandicap => "Art. 3(5)"

/-- Every kind maps into the three categories. -/
theorem kinds_in_categories :
    [AreaKind.hill, .other, .specificHandicap].all (fun k => categories.contains (categoryOf k)) =
      true := by
  decide

/-! ## The 50 % reimbursement (Art. 1(2)) -/

/-- The increased reimbursement rate, 50 %, in basis points. -/
def increasedRateBp : Nat := 5000

/-- The rate is one half of the whole. -/
theorem half_rate : increasedRateBp * 2 = 10000 := by decide

/-- Only the starred areas get the increase. -/
def markedForIncrease (asterisk : Bool) : Bool :=
  asterisk

/-- A starred area is marked. -/
theorem starred_marked : markedForIncrease true = true := rfl

/-- An unstarred one is not. -/
theorem unstarred_not : markedForIncrease false = false := rfl

/-! ## Addressee (Art. 2) -/

/-- Art. 2: the Kingdom of Spain. -/
def addressee : String := "Kingdom of Spain"

/-- One Member State. -/
theorem one_addressee : [addressee].length = 1 := rfl

end EuLaw.Agriculture.LessFavouredAreasSpain
