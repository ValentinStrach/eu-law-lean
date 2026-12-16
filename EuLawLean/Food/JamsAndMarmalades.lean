import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fruit jams, jellies and marmalades: Directive 2001/113/EC

Source: Council Directive 2001/113/EC of 20 December 2001 relating to fruit jams, jellies and
marmalades and sweetened chestnut purée intended for human consumption, OJ L 10, 12.1.2002,
p. 67, CELEX 32001L0113, ELI <https://eur-lex.europa.eu/eli/dir/2001/113/oj>, consolidated
version 02001L0113-20260614 (amended by Directives 2004/84/EC and 2012/6/EU, Regulation
1151/2012 and Delegated Directive (EU) 2024/... see the consolidated text), retrieved from
CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the products defined in Annex I, not those intended for fine bakery wares,
  pastries or biscuits.
* Art. 2: Regulation 1169/2011 applies subject to the conditions: the Annex I names are
  reserved to those products; the fruit indication in descending order of weight, with
  "mixed fruit" or the number of fruits for three or more; the words "prepared with ... g of
  fruit per 100 g" after deduction of the water of the aqueous extracts; the particulars in
  the same visual field as the name and clearly visible.
* Art. 3: no national provisions not provided for by the Directive.
* Art. 4: only the ingredients of Annex II and raw materials complying with Annex III.
* Art. 5: delegated acts amending Annex II and Part B of Annex III.
* Art. 6: delegation for five years from 18 November 2013, report nine months before its
  end, tacit extension unless opposed three months before, two months of objection
  (extended by two months).
* Art. 6a: a report on the feasibility of origin labelling by 14 June 2027.
* Art. 7: repeal of Directive 79/693/EEC from 12 July 2003.
* Art. 8: transposition before 12 July 2003, marketing authorised from that date and
  non-compliant marketing prohibited from 12 July 2004, with stocks labelled before then
  sold until exhausted.
* Art. 9: entry into force on the day of publication (OJ of 12 January 2002).
* Art. 10: addressed to the Member States.
* Annex I: the minimum quantity of pulp or purée per 1 000 g of finished product: jam 450 g
  in general, 350 g for redcurrants, rowanberries, sea-buckthorns, blackcurrants, rosehips
  and quinces, 180 g for ginger, 230 g for cashew apples and 80 g for passion fruit; extra
  jam 500 g, 450 g, 280 g, 290 g and 100 g respectively; the fruits not to be mixed in
  extra jam (apples, pears, clingstone plums, melons, water-melons, grapes, pumpkins,
  cucumbers, tomatoes).
* Annex III: tomatoes, rhubarb, carrots, sweet potatoes, cucumbers, pumpkins, melons and
  water-melons are treated as fruit, and ginger is the edible root of the ginger plant.

Assumptions:
- The Annex I minimum contents are in grams per kilogram; the labelling figure per 100 g is
  the minimum divided by ten.
- A "fruit" is one of the five kinds of the table (general, the six sour fruits, ginger,
  cashew apples, passion fruit); other products of Annex I (jellies, marmalades, chestnut
  purée) have their own tables, not repeated here.
- Dates are calendar days.

Not modelled: the full text of Annex I (jellies, marmalades, chestnut purée) and of
Annexes II and III.
-/

namespace EuLaw.Food.JamsAndMarmalades

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1: the products of Annex I, except those for fine bakery wares. -/
def inScope (annexIProduct bakeryUse : Bool) : Bool := annexIProduct && !bakeryUse

/-- Art. 1: a bakery product is out of scope. -/
theorem bakery_out : inScope true true = false := rfl

/-- Art. 1: an ordinary product is in scope. -/
theorem product_in : inScope true false = true := rfl

/-! ## Art. 2: names and labelling -/

/-- Art. 2(1): the Annex I names are reserved to the defined products. -/
def nameReserved (definedProduct : Bool) : Bool := definedProduct

/-- A list is in descending order (non-increasing).
    (Used for the fruit indication in descending order of weight.) -/
def descending : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => decide (b ≤ a) && descending (b :: rest)

/-- Art. 2(2): a descending list is accepted. -/
theorem descending_ok : descending [3, 2, 2, 1] = true := rfl

/-- Art. 2(2): an ascending pair is refused. -/
theorem descending_refused : descending [3, 1, 2] = false := rfl

/-- Art. 2(2): "mixed fruit" may be used from three fruits. -/
def mixedFruitAllowed (fruitCount : Nat) : Bool := decide (3 ≤ fruitCount)

/-- Art. 2(2): not for two fruits. -/
theorem mixed_two : mixedFruitAllowed 2 = false := rfl

/-- Art. 2(2): for three. -/
theorem mixed_three : mixedFruitAllowed 3 = true := rfl

/-- Art. 2(3): the labelled fruit content per 100 g, from grams per kg of finished product.
    -/
def fruitPer100g (gramsPerKg : Nat) : Nat := gramsPerKg / 10

/-- Art. 2(3): a jam of 450 g per kg states 45 g per 100 g. -/
theorem jam_per_100g : fruitPer100g 450 = 45 := rfl

/-- Art. 2(3): an extra jam of 500 g per kg states 50 g per 100 g. -/
theorem extra_per_100g : fruitPer100g 500 = 50 := rfl

/-- Art. 2(5): the particulars appear in the same visual field as the product name. -/
def sameVisualField (withName : Bool) : Bool := withName

/-! ## Arts. 3 and 4: national provisions, ingredients -/

/-- Art. 3: national provisions are allowed only if provided by the Directive. -/
def nationalProvisionAllowed (providedByDirective : Bool) : Bool := providedByDirective

/-- Art. 3: a provision not provided is not allowed. -/
theorem not_provided_not_allowed : nationalProvisionAllowed false = false := rfl

/-- Art. 4: an ingredient of Annex II or a raw material complying with Annex III.
    (Ingredient list and raw material as Booleans.) -/
def usable (listedIngredient compliantRawMaterial : Bool) : Bool :=
  listedIngredient || compliantRawMaterial

/-- Art. 4: neither, not usable. -/
theorem neither_not_usable : usable false false = false := rfl

/-- Art. 4: a listed ingredient is usable. -/
theorem listed_usable : usable true false = true := rfl

/-! ## Arts. 5, 6 and 6a: delegation and report -/

/-- Art. 6: the delegation lasts five years from 18 November 2013. -/
def delegationYears : Nat := 5

/-- Art. 6: the report is due nine months before the end. -/
def reportMonthsBefore : Nat := 9

/-- Art. 6: opposition three months before the end. -/
def oppositionMonths : Nat := 3

/-- Art. 6: the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 6: extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 6: the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 6a: the origin-labelling report deadline. -/
def originReportDeadline : Date := ⟨2027, 6, 14⟩

/-! ## Arts. 7 to 10: transposition and entry into force -/

/-- Art. 8: marketing of compliant products authorised from 12 July 2003. -/
def marketingFrom : Date := ⟨2003, 7, 12⟩

/-- Art. 8: marketing of non-compliant products prohibited from 12 July 2004. -/
def prohibitionFrom : Date := ⟨2004, 7, 12⟩

/-- Art. 8: the prohibition comes after the authorisation. -/
theorem transposition_order : marketingFrom.toDays < prohibitionFrom.toDays := by decide

/-- Art. 8: stocks labelled before the prohibition may be sold until exhausted. -/
def stocksAllowed (labelledBeforeProhibition : Bool) : Bool := labelledBeforeProhibition

/-- Publication in the Official Journal (OJ L 10, 12.1.2002, p. 67). -/
def published : Date := ⟨2002, 1, 12⟩

/-- Art. 9: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 9: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 9: the transposition deadline comes after entry into force. -/
theorem transposition_after_entry : published.toDays < marketingFrom.toDays := by decide

/-- Art. 10: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 10: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-! ## Annex I: minimum fruit contents per 1 000 g -/

/-- The kinds of fruit with their own minimum contents in Annex I. -/
inductive Fruit where
  | general
  | sourFruits
  | ginger
  | cashewApples
  | passionFruit
  deriving DecidableEq, Repr

/-- Annex I, Part I: the minimum grams of pulp or purée per 1 000 g, for jam (`false`) and
    extra jam (`true`). -/
def minFruitPerKg : Bool → Fruit → Nat
  | false, .general => 450
  | true, .general => 500
  | false, .sourFruits => 350
  | true, .sourFruits => 450
  | false, .ginger => 180
  | true, .ginger => 280
  | false, .cashewApples => 230
  | true, .cashewApples => 290
  | false, .passionFruit => 80
  | true, .passionFruit => 100

/-- Annex I: extra jam always requires more fruit than jam. -/
theorem extra_stricter (f : Fruit) : minFruitPerKg false f < minFruitPerKg true f := by
  cases f <;> decide

/-- Annex I: no minimum reaches the weight of the product. -/
theorem at_most_product (extra : Bool) (f : Fruit) : minFruitPerKg extra f ≤ 1000 := by
  cases f <;> cases extra <;> decide

/-- Annex I: the ginger jam minimum is the lowest but one. -/
theorem ginger_low : minFruitPerKg false .ginger = 180 := rfl

/-- Annex I: the fruits not to be mixed in extra jam, a list of nine. -/
def fruitsNotMixedInExtraJam : List String :=
  ["apples", "pears", "clingstone plums", "melons", "water-melons", "grapes", "pumpkins",
    "cucumbers", "tomatoes"]

/-- Annex I: nine fruits. -/
theorem not_mixed_count : fruitsNotMixedInExtraJam.length = 9 := rfl

/-! ## Annex III: what counts as fruit -/

/-- Annex III: the products treated as fruit. -/
def treatedAsFruit : List String :=
  ["tomatoes", "rhubarb", "carrots", "sweet potatoes", "cucumbers", "pumpkins", "melons",
    "water-melons"]

/-- Annex III: eight products. -/
theorem treated_as_fruit_count : treatedAsFruit.length = 8 := rfl

end EuLaw.Food.JamsAndMarmalades
