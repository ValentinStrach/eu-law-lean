import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Goods and pets entering Northern Ireland: Regulation (EU) 2023/1231

Source: Regulation (EU) 2023/1231 of the European Parliament and of the Council of 14 June 2023
on specific rules relating to the entry into Northern Ireland from other parts of the United
Kingdom of certain consignments of retail goods, plants for planting, seed potatoes, machinery
and certain vehicles operated for agricultural or forestry purposes, as well as
non-commercial movements of certain pet animals into Northern Ireland, OJ L 165, 29.6.2023,
p. 1, CELEX 32023R1231, ELI <https://eur-lex.europa.eu/eli/reg/2023/1231/oj>, consolidated
version 02023R1231-20240517, retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the flows covered: retail goods for the final consumer (a), plants for planting,
  machinery and seed potatoes (b), and the non-commercial movements of pet dogs, cats and
  ferrets.
* Art. 2: the definitions, among which retail goods (six categories: products of animal or
  plant origin, plants other than for planting, composite products, other food, food contact
  materials, ready-to-sell pet food and dog chews), consignment, establishment, listed
  establishment, pet animals (dogs, cats, ferrets).
* Arts. 3 to 5: the scope of Chapter 2 and the specific rules for the consignments.
* Art. 6: the marking of retail goods from 1 October 2023 (general marking, with individual marking for prepacked meat and certain dairy), from 1 October 2024 (all milk and dairy products individually), from 1 July 2025 (all individually, except Annex V part 2); loose goods keep the general marking and catering operators are not required to mark; delegated acts may amend Annex IV.
* Art. 7: monitoring by the United Kingdom authorities.
* Art. 8: listing of establishments.
* Art. 9: rest-of-the-world retail goods.
* Art. 10 and Art. 11: plants for planting and seed potatoes.
* Art. 12: the non-commercial movement of pets, subject to the written guarantees (six items (i) to (vi)), an implementing act and the origin in other parts of the United Kingdom.
* Art. 13: no movement to or placing on the market in a Member State, for goods and pets, with effective, proportionate and dissuasive penalties.
* Art. 14: the Commission monitors and may suspend the rules.
* Arts. 15 to 17: delegated acts amending the Annexes and the suspension.
* Art. 18: the committee procedure.
* Art. 19: the marking requirements are not due until one month after each of the three dates for goods placed on the market before it (31 October 2023, 31 October 2024, 31 July 2025).
* Art. 20: entry into force on the third day following publication (OJ of 29 June 2023, so 2 July 2023).

Assumptions:
- The conditions are Booleans, the dates calendar dates.
- The marking steps are data.

Not modelled: the Annexes I to V and the detailed rules of Arts. 3 to 14.
-/

namespace EuLaw.Health.NIRetailGoods

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the flows covered -/

/-- Art. 1(1): the flows covered. -/
def coveredFlows : List String :=
  ["retail goods for the final consumer", "plants, machinery and seed potatoes",
    "pet dogs, cats and ferrets"]

/-- Art. 1(1): three kinds of flows. -/
theorem flow_count : coveredFlows.length = 3 := rfl

/-! ## Art. 2: retail goods -/

/-- Art. 2(2): the six categories of retail goods. -/
def retailGoodsCategories : List String :=
  ["products of animal or plant origin", "plants other than for planting",
    "composite products", "other food", "food contact materials",
    "ready-to-sell pet food and dog chews"]

/-- Art. 2(2): six categories. -/
theorem goods_category_count : retailGoodsCategories.length = 6 := rfl

/-- Art. 2(24): the pet animals are dogs, cats and ferrets. -/
def petAnimals : List String := ["dogs", "cats", "ferrets"]

/-- Art. 2(24): three species. -/
theorem pet_count : petAnimals.length = 3 := rfl

/-! ## Art. 6: marking -/

/-- The two marking kinds of Annex IV. -/
inductive MarkingKind where
  | general
  | individual
  deriving DecidableEq, Repr

/-- One marking step of Art. 6(1). -/
structure MarkingStep where
  date : Date
  goods : String
  kind : MarkingKind
  deriving Repr

/-- Art. 6(1): the three steps, (a) to (c). -/
def markingSteps : List MarkingStep :=
  [⟨⟨2023, 10, 1⟩, "all retail goods, with individual marking for prepacked meat and certain dairy", .general⟩,
    ⟨⟨2024, 10, 1⟩, "all milk and dairy products", .individual⟩,
    ⟨⟨2025, 7, 1⟩, "all retail goods except Annex V part 2", .individual⟩]

/-- Art. 6(1): three steps. -/
theorem marking_step_count : markingSteps.length = 3 := rfl

/-- Art. 6(1): the individual marking of milk and dairy from the second step, and generally from the third. -/
theorem marking_kinds : (markingSteps.map (·.kind)) = [.general, .individual, .individual] := rfl

/-- Art. 6(1): the first step is on 1 October 2023. -/
def firstMarking : Date := ⟨2023, 10, 1⟩

/-- Art. 6(1): the second on 1 October 2024. -/
def secondMarking : Date := ⟨2024, 10, 1⟩

/-- Art. 6(1): the third on 1 July 2025. -/
def thirdMarking : Date := ⟨2025, 7, 1⟩

/-- Art. 6(1): the three dates are ordered. -/
theorem marking_ordered :
    firstMarking.toDays < secondMarking.toDays ∧ secondMarking.toDays < thirdMarking.toDays := by
  decide

/-- Art. 6(2)(a): loose goods keep the general marking, prepacked ones get the individual one. -/
def markingKindFor (loose : Bool) : MarkingKind :=
  if loose then .general else .individual

/-- Art. 6(2)(a): loose goods are marked generally. -/
theorem loose_general : markingKindFor true = .general := rfl

/-- Art. 6(2)(a): prepacked goods individually. -/
theorem prepacked_individual : markingKindFor false = .individual := rfl

/-- Art. 6(2)(b): catering operators need not mark. -/
def cateringMarking (isCatering : Bool) : Bool := !isCatering

/-- Art. 6(2): catering is not required to mark. -/
theorem catering_exempt : cateringMarking true = false := rfl

/-! ## Art. 12: pet animals -/

/-- Art. 12(1): the three conditions of the pet movement, (a) to (c). -/
def petConditions : List String := ["written guarantees", "implementing act", "origin"]

/-- Art. 12(1): three conditions. -/
theorem pet_condition_count : petConditions.length = 3 := rfl

/-- Art. 12(1)(a): the six written guarantees (i) to (vi). -/
def petGuarantees : List String :=
  ["no increased risk", "no movement to a Member State", "United Kingdom requirements",
    "documentary and identity checks", "echinococcosis detection", "rabies detection"]

/-- Art. 12(1)(a): six guarantees. -/
theorem guarantee_count : petGuarantees.length = 6 := rfl

/-- Art. 12(1): the movement follows from all three conditions. -/
def petMovementAllowed (guarantees implementingAct originOk : Bool) : Bool :=
  guarantees && implementingAct && originOk

/-- Art. 12(1): all three are needed. -/
theorem pet_needs_all : petMovementAllowed true true false = false := rfl

/-! ## Art. 13: prohibition -/

/-- Art. 13(1): goods may not be moved to a Member State. -/
def movedToMemberState (toMemberState : Bool) : Bool := !toMemberState

/-- Art. 13(1): no movement to a Member State. -/
theorem no_movement : movedToMemberState true = false := rfl

/-- Art. 13(3): the three penalty principles. -/
def penaltyPrinciples (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 13(3): all three are necessary. -/
theorem penalties_all_necessary (e p d : Bool) (h : penaltyPrinciples e p d = true) :
    e = true ∧ p = true ∧ d = true := by
  have h' := h
  simp only [penaltyPrinciples, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-! ## Art. 19: transitional marking -/

/-- Art. 19(1): the transitional end for the first step. -/
def firstTransitionalEnd : Date := ⟨2023, 10, 31⟩

/-- Art. 19(1): the transitional end is 30 days after the first marking date. -/
theorem first_transitional :
    firstTransitionalEnd.toDays = firstMarking.toDays + 30 := by decide

/-- Art. 19(2): the transitional end for the second step. -/
def secondTransitionalEnd : Date := ⟨2024, 10, 31⟩

/-- Art. 19(2): 30 days after the second marking date. -/
theorem second_transitional :
    secondTransitionalEnd.toDays = secondMarking.toDays + 30 := by decide

/-- Art. 19(3): the transitional end for the third step. -/
def thirdTransitionalEnd : Date := ⟨2025, 7, 31⟩

/-- Art. 19(3): 30 days after the third marking date. -/
theorem third_transitional :
    thirdTransitionalEnd.toDays = thirdMarking.toDays + 30 := by decide

/-! ## Art. 20: entry into force -/

/-- Publication in the Official Journal (OJ L 165, 29.6.2023, p. 1). -/
def published : Date := ⟨2023, 6, 29⟩

/-- Art. 20: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 20: three days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 20: entry into force on 2 July 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 7, 2⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 20: entry into force precedes the first marking date. -/
theorem before_marking : inForce.toDays < firstMarking.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Health.NIRetailGoods
