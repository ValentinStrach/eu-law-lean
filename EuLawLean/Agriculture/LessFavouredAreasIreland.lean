import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (Ireland):
Council Directive 85/350/EEC

Source: Council Directive 85/350/EEC of 23 July 1985 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Ireland), OJ L 187,
16.7.1985, p. 7, ELI <http://data.europa.eu/eli/dir/1985/350/oj>, consolidated version of
24 March 1999 (`01985L0350-19990324`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas of Ireland listed in the Annex are included in the Community list of
  less-favoured farming areas within the meaning of Art. 3(4) of Directive 75/268/EEC.
* Art. 2: Directive 75/272/EEC is repealed.
* Art. 3: the Directive is addressed to Ireland.
* Recital 4: infertile land means a ploughed area below 7,8 % and a stocking rate below one
  adult bovine livestock unit per forage hectare.
* Recital 5: economic results appreciably below average means family farm income per male
  farm worker not exceeding 80 % of the national average.
* Recital 6: low population density means not more than 27 inhabitants per square
  kilometre (national and Community averages being 49 and 163), and at least 30 % of the
  total working population engaged in agriculture.

Assumptions: shares in basis points (7,8 % = 780, 80 % = 8000, 30 % = 3000), the stocking
rate in thousandths of a livestock unit. Not modelled: the Annex list of counties,
district electoral divisions and townlands, and the eligibility of individual areas, which
the Directive states as a whole.
-/

namespace EuLaw.Agriculture.LessFavouredAreasIreland

open EuLaw.Time

/-! ## Criteria of the less-favoured areas (recitals 4 to 6) -/

/-- Recital 4: infertile land, a ploughed area below 7,8 % and a stocking rate below one
    adult bovine livestock unit per forage hectare. -/
def infertileLand (ploughedAreaBp stockingRateMilli : Nat) : Bool :=
  ploughedAreaBp < 780 && stockingRateMilli < 1000

/-- A ploughed share of 7,79 % and a stocking rate below one qualify. -/
theorem infertile_example : infertileLand 779 999 = true := by decide

/-- At exactly 7,8 % the ploughed share is not below the limit. -/
theorem ploughed_at_limit : infertileLand 780 999 = false := by decide

/-- At exactly one livestock unit the stocking rate is not below the limit. -/
theorem stocking_at_limit : infertileLand 779 1000 = false := by decide

/-- Recital 5: low income, not exceeding 80 % of the national average per male farm
    worker. -/
def lowIncome (incomeBp : Nat) : Bool :=
  incomeBp ≤ 8000

/-- At exactly 80 % the income is low. -/
theorem income_at_limit : lowIncome 8000 = true := by decide

/-- Above it, not. -/
theorem income_above : lowIncome 8001 = false := by decide

/-- Recital 6: low population density, not more than 27 inhabitants per square kilometre. -/
def lowDensity (inhabitantsPerKm2 : Nat) : Bool :=
  inhabitantsPerKm2 ≤ 27

/-- At exactly 27 it is low. -/
theorem density_at_limit : lowDensity 27 = true := by decide

/-- At 28 it is not. -/
theorem density_above : lowDensity 28 = false := by decide

/-- Recital 6: at least 30 % of the working population in agriculture. -/
def agriculturalShare (shareBp : Nat) : Bool :=
  shareBp ≥ 3000

/-- At exactly 30 % the share qualifies. -/
theorem share_at_limit : agriculturalShare 3000 = true := by decide

/-- Just below, it does not. -/
theorem share_below : agriculturalShare 2999 = false := by decide

/-- The national average density (recital 6). -/
def nationalAverageDensity : Nat := 49

/-- The Community average density (recital 6). -/
def communityAverageDensity : Nat := 163

/-- The 27 inhabitants threshold is below both averages. -/
theorem threshold_below_averages :
    27 < nationalAverageDensity ∧ nationalAverageDensity < communityAverageDensity := by
  decide

/-! ## The Community list (Art. 1) -/

/-- Art. 1: an area is on the Community list when it is listed in the Annex. -/
def onCommunityList (inAnnex : Bool) : Bool :=
  inAnnex

/-- A listed area is on it. -/
theorem listed : onCommunityList true = true := rfl

/-- An unlisted one is not. -/
theorem not_listed : onCommunityList false = false := rfl

/-! ## Repeal (Art. 2) -/

/-- The acts concerned by Arts. 1 and 2. -/
inductive Act where
  | dir75268
  | dir75272
  | dir85350

/-- Art. 2: Directive 75/272 is repealed, the framework Directive 75/268 and this Directive
    remaining in force. -/
def inForce : Act → Bool
  | .dir75272 => false
  | .dir75268 => true
  | .dir85350 => true

/-- Directive 75/272 is repealed. -/
theorem dir75272_repealed : inForce .dir75272 = false := rfl

/-- Directive 75/268 remains. -/
theorem dir75268_in_force : inForce .dir75268 = true := rfl

/-- This Directive is in force. -/
theorem dir85350_in_force : inForce .dir85350 = true := rfl

/-! ## Addressee (Art. 3) -/

/-- Art. 3: the Directive is addressed to Ireland. -/
def addressee : String := "Ireland"

/-- The addressee is Ireland. -/
theorem addressee_eq : addressee = "Ireland" := rfl

end EuLaw.Agriculture.LessFavouredAreasIreland
