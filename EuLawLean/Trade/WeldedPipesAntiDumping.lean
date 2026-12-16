import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-dumping duty on welded steel pipes and tubes: Regulation (EU) 2021/635

Source: Commission Implementing Regulation (EU) 2021/635 of 16 April 2021 imposing a
definitive anti-dumping duty on imports of certain welded pipes and tubes of iron or
non-alloyed steel originating in Belarus, the People's Republic of China and Russia following
an expiry review pursuant to Article 11(2) of Regulation (EU) 2016/1036, OJ L 132, 19.4.2021,
p. 145, CELEX 32021R0635, ELI <https://eur-lex.europa.eu/eli/reg_impl/2021/635/oj>, retrieved
from CELLAR on 16 December 2026 (never consolidated; the CELEX text carries version
32021R0635).

Checked figures and rules:
* Art. 1(1): the product concerned, welded tubes and pipes of iron or non-alloy steel, of
  circular cross-section and external diameter not exceeding 168,3 mm, excluding line pipe,
  casing and tubing, precision tubes and aircraft fittings, under four CN codes.
* Art. 1(2): the duty rates, in tenths of a percent: the PRC, all companies 90,6 %; Russia,
  TMK Group 16,8 %, OMK Group 10,1 %, all other companies 20,5 %; Belarus, all companies
  38,1 %.
* Art. 1(3): the customs duty provisions apply unless otherwise specified.
* Art. 2: entry into force on the day following publication (OJ of 19 April 2021, so 20 April
  2021).

Assumptions:
- The diameter is in tenths of a millimetre (168,3 mm is 1683).
- The rates are in tenths of a percent.
- Dates are calendar days.

Not modelled: the recitals (dumping, injury, likelihood of recurrence, Union interest).
-/

namespace EuLaw.Trade.WeldedPipesAntiDumping

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(1): the product -/

/-- The external diameter limit, in tenths of a millimetre. -/
def diameterLimit : Nat := 1683

/-- A diameter within the limit. -/
def withinDiameter (tenths : Nat) : Bool := decide (tenths ≤ diameterLimit)

/-- 168,3 mm is within it. -/
theorem at_limit : withinDiameter 1683 = true := rfl

/-- 168,4 mm is not. -/
theorem above_limit : withinDiameter 1684 = false := rfl

/-- The four excluded product categories. -/
def exclusions : List String :=
  ["line pipe", "casing and tubing", "precision tubes", "civil aircraft fittings"]

/-- Four exclusions. -/
theorem exclusion_count : exclusions.length = 4 := rfl

/-- The product is within the diameter and not excluded. -/
def isProduct (diameterTenths : Nat) (excluded : Bool) : Bool :=
  withinDiameter diameterTenths && !excluded

/-- A 200 mm tube is not the product. -/
theorem too_large : isProduct 2000 false = false := rfl

/-- An excluded 100 mm tube is not the product either. -/
theorem excluded_not_product : isProduct 1000 true = false := rfl

/-- A 100 mm non-excluded tube is. -/
theorem product : isProduct 1000 false = true := rfl

/-! ## Art. 1(2): the rates -/

/-- The PRC rate, in tenths of a percent. -/
def prcRate : Nat := 906

/-- The Belarus rate. -/
def belarusRate : Nat := 381

/-- The Russian residual rate. -/
def russiaResidual : Nat := 205

/-- The TMK Group rate. -/
def tmkRate : Nat := 168

/-- The OMK Group rate. -/
def omkRate : Nat := 101

/-- The Russian individual rates are below the residual. -/
theorem individual_below_residual : tmkRate < russiaResidual ∧ omkRate < russiaResidual := by
  decide

/-- The five rates are strictly ordered. -/
theorem rates_ordered :
    omkRate < tmkRate ∧ tmkRate < russiaResidual ∧ russiaResidual < belarusRate ∧
      belarusRate < prcRate := by
  decide

/-- The PRC rate is the highest. -/
theorem prc_highest : omkRate < prcRate ∧ tmkRate < prcRate ∧ russiaResidual < prcRate ∧ belarusRate < prcRate := by
  decide

/-- Art. 1(3): the customs duty provisions apply. -/
def customsRulesApply (otherwiseSpecified : Bool) : Bool := !otherwiseSpecified

/-! ## Art. 2: entry into force -/

/-- Publication in the Official Journal (OJ L 132, 19.4.2021, p. 145). -/
def published : Date := ⟨2021, 4, 19⟩

/-- Entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- One day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Entry into force on 20 April 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 4, 20⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.WeldedPipesAntiDumping
