import EuLawLean.Institutions.OfficialJournal

/-!
# Foods for energy-restricted diets for weight reduction

Commission Directive 96/8/EC of 26 February 1996 on foods intended for use in energy-restricted
diets for weight reduction (OJ L 55, 6.3.1996, p. 22), consolidated 01996L0008-20070620 with
Commission Directive 2007/29/EC.
ELI: https://eur-lex.europa.eu/eli/dir/1996/8/oj

Checked figures and rules:
* Art. 1: a specific Directive under Art. 4 of Directive 89/398/EEC, with two categories,
  (a) replacement for the whole daily diet and (b) replacement for one or more meals.
* Art. 2: marketing only for conforming products.
* Art. 3: the compositional criteria of Annex 1, which is referenced and not transcribed.
* Art. 4: for the total diet replacement all individual components as sold are in the same
  package; proved to apply to category (a) only.
* Art. 5(1): the sales names "Total diet replacement for weight control" and "Meal
  replacement for weight control", proved distinct. Art. 5(2): the mandatory particulars, with
  the polyol statement required only above 20 g per day (proved strict: 20 g not required,
  21 g required), the three weeks of use without medical advice (21 days), and Art. 5(3): no
  reference to the rate or amount of weight loss.
* Arts. 6 and 7: transposition by 30 September 1997, trade permitted from 1 October 1997,
  non-complying products prohibited from 31 March 1999, entry into force on the twentieth day
  following the OJ of 6 March 1996, that is 26 March 1996.
* Art. 8: addressed to the Member States.

Assumptions:
- The Annex 1 table of compositional criteria is not transcribed; the article that refers to
  it is modelled as a reference only.

Not modelled: the Annex 1 table and the labelling particulars of Directive 79/112/EEC.
-/

namespace EuLaw.Food.WeightReductionFoods

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the two categories -/

/-- The two categories of Art. 1(2). -/
inductive Category where
  | totalDietReplacement
  | mealReplacement
  deriving DecidableEq, Repr

/-- Art. 1(2): the two categories in the order of the text. -/
def categories : List Category := [.totalDietReplacement, .mealReplacement]

/-- Art. 1(2): two categories. -/
theorem two_categories : categories.length = 2 := rfl

/-- Art. 5(1): the sales name of each category. -/
def salesName : Category → String
  | .totalDietReplacement => "Total diet replacement for weight control"
  | .mealReplacement => "Meal replacement for weight control"

/-- Art. 5(1): the two sales names are different. -/
theorem sales_names_distinct : salesName .totalDietReplacement ≠ salesName .mealReplacement := by
  decide

/-! ## Art. 2: marketing condition -/

/-- Art. 2: a product may be marketed only if it conforms.
    -/
def mayMarket (conforms : Bool) : Bool :=
  conforms

/-- Art. 2: a non-conforming product may not be marketed. -/
theorem non_conforming_not_marketed : mayMarket false = false := rfl

/-! ## Art. 4: single package -/

/-- Art. 4: the single-package rule applies to the total diet replacement only. -/
def samePackageRequired (c : Category) : Bool :=
  c == .totalDietReplacement

/-- Art. 4: required for the total diet replacement. -/
theorem package_for_total_diet : samePackageRequired .totalDietReplacement = true := rfl

/-- Art. 4: not required for meal replacements. -/
theorem no_package_for_meal : samePackageRequired .mealReplacement = false := rfl

/-! ## Art. 5: labelling -/

/-- Art. 5(2)(d): the polyol statement is required for a daily intake in excess of 20 g. -/
def polyolStatementRequired (polyolsPerDay : Nat) : Bool :=
  decide (20 < polyolsPerDay)

/-- Art. 5(2)(d): exactly 20 g does not require the statement. -/
theorem no_statement_at_20 : polyolStatementRequired 20 = false := by decide

/-- Art. 5(2)(d): 21 g does. -/
theorem statement_at_21 : polyolStatementRequired 21 = true := by decide

/-- Art. 5(2)(f)(ii): three weeks without medical advice. -/
def maxDaysWithoutAdvice : Nat := 21

/-- Art. 5(2)(f)(ii): three weeks is 21 days. -/
theorem three_weeks : maxDaysWithoutAdvice = 3 * 7 := rfl

/-- Art. 5(2): the mandatory particulars, one field each.
    -/
structure Particulars where
  energyAndMacros : Bool
  mineralsAndVitamins : Bool
  preparation : Bool
  polyolWarning : Bool
  fluidIntake : Bool
  categoryStatements : Bool
  dietStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): all the particulars are mandatory. -/
def particularsComplete (p : Particulars) : Bool :=
  p.energyAndMacros && p.mineralsAndVitamins && p.preparation && p.polyolWarning &&
    p.fluidIntake && p.categoryStatements && p.dietStatement

/-- Art. 5(2): a labelling without the fluid intake statement is incomplete. -/
theorem missing_fluid_incomplete (a b c d f g : Bool) :
    particularsComplete ⟨a, b, c, d, false, f, g⟩ = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> cases g <;> rfl

/-- Art. 5(3): no reference to the rate or amount of weight loss.
    -/
def mentionsWeightLoss (weightLoss : Bool) : Bool :=
  weightLoss

/-- Art. 5(3): a labelling that states the rate of weight loss breaches the rule.
    -/
def labellingCompliant (p : Particulars) (mentionsLoss : Bool) : Bool :=
  particularsComplete p && !mentionsLoss

/-- Art. 5(3): mentioning the weight loss makes the labelling non-compliant, however
    complete it is. -/
theorem weight_loss_claim_non_compliant (p : Particulars) :
    labellingCompliant p true = false := by
  simp [labellingCompliant]

/-- Art. 5: a complete labelling without such a mention is compliant. -/
theorem compliant_labelling :
    labellingCompliant ⟨true, true, true, true, true, true, true⟩ false = true := rfl

/-! ## Arts. 6 and 7: dates -/

/-- Art. 7: publication on 6 March 1996 (OJ L 55). -/
def published : Date := ⟨1996, 3, 6⟩

/-- Art. 7: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 7: 26 March 1996. -/
theorem entry_eq : entryDate = ⟨1996, 3, 26⟩ := by decide

/-- Art. 7: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 6: transposition by 30 September 1997. -/
def transpositionDeadline : Date := ⟨1997, 9, 30⟩

/-- Art. 6: trade in complying products is permitted from 1 October 1997. -/
def tradePermitted : Date := ⟨1997, 10, 1⟩

/-- Art. 6: trade in non-complying products is prohibited from 31 March 1999. -/
def tradeProhibited : Date := ⟨1999, 3, 31⟩

/-- Art. 6: the transposition deadline comes one day before trade is permitted. -/
theorem deadline_before_trade : transpositionDeadline.toDays + 1 = tradePermitted.toDays := by
  decide

/-- Art. 6: the three dates are ordered. -/
theorem dates_ordered :
    transpositionDeadline.toDays < tradePermitted.toDays ∧
      tradePermitted.toDays < tradeProhibited.toDays := by decide

/-- Art. 6: the eighteen months between permission and prohibition, the prohibition starting
    the day before the 18th monthly anniversary. -/
theorem eighteen_months_minus_one :
    (tradePermitted.addMonths 18).toDays = tradeProhibited.toDays + 1 := by decide

end EuLaw.Food.WeightReductionFoods
