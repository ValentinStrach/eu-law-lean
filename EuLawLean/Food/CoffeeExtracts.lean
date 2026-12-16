import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Coffee extracts and chicory extracts: Directive 1999/4/EC

Source: Directive 1999/4/EC of the European Parliament and of the Council of 22 February 1999
relating to coffee extracts and chicory extracts, OJ L 66, 13.3.1999, p. 26, CELEX
31999L0004, ELI <https://eur-lex.europa.eu/eli/dir/1999/4/oj>, consolidated version
01999L0004-20131118 (amended by Regulation (EC) No 1332/2008 and Regulation (EU) No 1021/2013),
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: coffee extracts and chicory extracts as defined in the Annex, excluding "café
  torrefacto soluble".
* Art. 2: the names of the Annex reserved, supplemented by "paste" or "liquid"; the term
  "concentrated" allowed where the coffee-based dry matter is more than 25 % (point 1(c)) or
  the chicory-based dry matter more than 45 % (point 2(c)); "decaffeinated" where the
  anhydrous caffeine content does not exceed 0,3 % of the coffee-based dry matter, in the
  same field of vision; the sugar terms for points 1(c) and 2(c); the minimum dry matter
  content for points 1(b), 1(c), 2(b) and 2(c) as a percentage by weight of the finished
  product.
* Art. 3: no national provisions not provided for by the Directive.
* Art. 6: repeal of Directive 77/436/EEC from 13 September 2000.
* Art. 7: transposition not later than 13 September 2000, marketing authorised from then and
  non-compliant products prohibited from 13 September 2001, stocks labelled before then sold
  until exhausted, and the communication of national provisions.
* Art. 8: entry into force on the day of publication (OJ of 13 March 1999).
* Art. 9: addressed to the Member States.
* Annex, point 1: coffee extract obtained with water only, without hydrolysis with an acid or
  a base; coffee-based dry matter at least 95 % (dried), 70 to 85 % (paste), 15 to 55 %
  (liquid); solid or paste extract contains nothing but coffee-derived substances; liquid
  extract may contain edible sugars up to 12 %.
* Annex, point 2: chicory extract of roasted chicory roots (Cichorium Intybus L.), with
  chicory-based dry matter at least 95 % (dried), 70 to 85 % (paste), 25 to 55 % (liquid);
  solid or paste extract with at most 1 % non-chicory substances; liquid extract with edible
  sugars up to 35 %.

Assumptions:
* Percentages are in hundredths of a percent, so 95 % is 9500 and 0,3 % is 30.
* The dry matter contents are single integers compared with bounds.
* Dates are calendar days.

Not modelled: the methods of carbohydrate determination referred to in the Annex.
-/

namespace EuLaw.Food.CoffeeExtracts

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1: the Directive excludes "café torrefacto soluble". -/
def inScope (cafeTorrefactoSoluble : Bool) : Bool := !cafeTorrefactoSoluble

/-- Art. 1: the torrefacto product is excluded. -/
theorem torrefacto_excluded : inScope true = false := rfl

/-- Art. 1: the other products are covered. -/
theorem others_covered : inScope false = true := rfl

/-! ## Art. 2: names and labelling -/

/-- Art. 2(a): the names of coffee extract (point 1). -/
def coffeeNames : List String :=
  ["coffee extract", "soluble coffee extract", "soluble coffee", "instant coffee"]

/-- Art. 2(a): four names for coffee extract. -/
theorem coffee_name_count : coffeeNames.length = 4 := rfl

/-- Art. 2(a): the names of chicory extract (point 2). -/
def chicoryNames : List String := ["chicory extract", "soluble chicory", "instant chicory"]

/-- Art. 2(a): three names for chicory extract. -/
theorem chicory_name_count : chicoryNames.length = 3 := rfl

/-- Art. 2(a): the names are supplemented by "paste" or "liquid". -/
def formStated (paste liquid : Bool) : Bool := paste || liquid

/-- Art. 2(a): one of the two forms is stated. -/
theorem form_needed : formStated false false = false := rfl

/-- Art. 2(a): "concentrated" requires more than the stated dry matter. -/
def concentratedAllowed (dryMatter threshold : Nat) : Bool := decide (threshold < dryMatter)

/-- Art. 2(a): for liquid coffee, more than 25 %.
    (At 25 % it is not allowed.) -/
theorem coffee_concentrated_at_26 : concentratedAllowed 26 25 = true := rfl

/-- Art. 2(a): at 25 % it is not. -/
theorem coffee_not_at_25 : concentratedAllowed 25 25 = false := rfl

/-- Art. 2(a): for liquid chicory, more than 45 %. -/
theorem chicory_concentrated_at_46 : concentratedAllowed 46 45 = true := rfl

/-- Art. 2(a): at 45 % it is not. -/
theorem chicory_not_at_45 : concentratedAllowed 45 45 = false := rfl

/-- Art. 2(b): the "decaffeinated" term where the anhydrous caffeine content is at most
    0,3 % of the coffee dry matter, in hundredths of a percent. -/
def decaffeinatedAllowed (caffeine : Nat) : Bool := decide (caffeine ≤ 30)

/-- Art. 2(b): at 0,3 %, allowed. -/
theorem decaf_at_limit : decaffeinatedAllowed 30 = true := rfl

/-- Art. 2(b): above, not. -/
theorem decaf_above : decaffeinatedAllowed 31 = false := rfl

/-- Art. 2(d): the minimum dry matter is declared. -/
def declaresDryMatter (declared : Bool) : Bool := declared

/-- Art. 2(d): without declaration, non-compliant. -/
theorem dry_matter_declaration_required : declaresDryMatter false = false := rfl

/-! ## Art. 3: national provisions -/

/-- Art. 3: none beyond the Directive. -/
def nationalProvisionAllowed (providedByDirective : Bool) : Bool := providedByDirective

/-- Art. 3: a provision not provided is not allowed. -/
theorem not_provided_not_allowed : nationalProvisionAllowed false = false := rfl

/-! ## Arts. 6 to 9: transposition and entry into force -/

/-- Art. 7: marketing authorised from 13 September 2000. -/
def marketingFrom : Date := ⟨2000, 9, 13⟩

/-- Art. 7: non-compliant marketing prohibited from 13 September 2001. -/
def prohibitionFrom : Date := ⟨2001, 9, 13⟩

/-- Art. 7: the prohibition comes after the authorisation. -/
theorem transposition_order : marketingFrom.toDays < prohibitionFrom.toDays := by decide

/-- Art. 7: stocks labelled before the prohibition may be sold until exhausted. -/
def stocksAllowed (labelledBeforeProhibition : Bool) : Bool := labelledBeforeProhibition

/-- Publication in the Official Journal (OJ L 66, 13.3.1999, p. 26). -/
def published : Date := ⟨1999, 3, 13⟩

/-- Art. 8: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 8: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 8: the marketing date comes after entry into force. -/
theorem marketing_after_entry : published.toDays < marketingFrom.toDays := by decide

/-- Art. 9: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 9: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-! ## Annex: dry matter contents -/

/-- A dry matter content within a range, in hundredths of a percent. -/
def inRange (value lo hi : Nat) : Bool := decide (lo ≤ value) && decide (value ≤ hi)

/-- Annex point 1(b): coffee paste at its lower bound, 70 %. -/
theorem coffee_paste_70 : inRange 7000 7000 8500 = true := rfl

/-- Annex point 1(b): just below, not. -/
theorem coffee_paste_69 : inRange 6900 7000 8500 = false := rfl

/-- Annex point 1(b): at its upper bound, 85 %. -/
theorem coffee_paste_85 : inRange 8500 7000 8500 = true := rfl

/-- Annex point 1(b): just above, not. -/
theorem coffee_paste_86 : inRange 8600 7000 8500 = false := rfl

/-- Annex point 1(a): the dried coffee extract minimum, 95 %. -/
def coffeeDriedMin : Nat := 9500

/-- Annex point 2(a): the dried chicory extract minimum. -/
def chicoryDriedMin : Nat := 9500

/-- Annex: the dried minima are the same. -/
theorem dried_minima_equal : coffeeDriedMin = chicoryDriedMin := rfl

/-- Annex points 1(c) and 2(c): the liquid coffee range is 15 to 55 %.
    -/
def coffeeLiquid : Nat × Nat := (1500, 5500)

/-- Annex points 1(c) and 2(c): the liquid chicory range is 25 to 55 %. -/
def chicoryLiquid : Nat × Nat := (2500, 5500)

/-- Annex: the two liquid ranges share their upper bound. -/
theorem liquid_upper_equal : coffeeLiquid.2 = chicoryLiquid.2 := rfl

/-- Annex: the coffee lower bound is below the chicory one. -/
theorem coffee_lower_below : coffeeLiquid.1 < chicoryLiquid.1 := by decide

/-- Annex point 1: the edible sugars in liquid coffee extract, at most 12 %. -/
def coffeeSugarsMax : Nat := 1200

/-- Annex point 2: the edible sugars in liquid chicory extract, at most 35 %. -/
def chicorySugarsMax : Nat := 3500

/-- Annex: the coffee limit is stricter. -/
theorem coffee_sugars_stricter : coffeeSugarsMax < chicorySugarsMax := by decide

/-- Annex point 2: the non-chicory substances in solid or paste chicory extract, at most
    1 %. -/
def chicoryNonChicoryMax : Nat := 100

/-- Annex point 1: the solid or paste coffee extract contains no non-coffee substances.
    -/
def coffeeNonCoffeeMax : Nat := 0

/-- Annex: coffee extract is stricter on foreign substances. -/
theorem coffee_foreign_stricter : coffeeNonCoffeeMax < chicoryNonChicoryMax := by decide

end EuLaw.Food.CoffeeExtracts
