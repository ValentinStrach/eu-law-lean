import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Labelling of organic pet food: Regulation (EU) 2023/2419

Source: Regulation (EU) 2023/2419 of the European Parliament and of the Council of 18 October
2023 on the labelling of organic pet food, OJ L, 2023/2419, 27.10.2023, CELEX 32023R2419, ELI
<https://eur-lex.europa.eu/eli/reg/2023/2419/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R2419).

Checked figures and rules:
* Art. 1: specific labelling requirements for pet food produced under the organic feed rules
  of Regulation 2018/848, as other specific Union law for its Art. 2(5).
* Art. 2: pet food and prepacked pet food.
* Art. 3: the terms of Art. 30(1) of Regulation 2018/848 may be used in the sales description
  and the list of ingredients when at least 95 % of the agricultural ingredients by weight
  are organic and the production rules are met (1(a)); only in the list of ingredients when
  less than 95 % are organic (1(b)); for pet food with ingredients from hunting or fishing,
  the terms may be used when the main ingredient is such a product, the terms relate to
  another organic ingredient, all other agricultural ingredients are organic and the
  processing rules are met (2); the list indicates which ingredients are organic (3); the
  total percentage of organic ingredients is indicated for (1)(b) and (2) (4); the terms and
  the percentage appear in the same colour, size and style of lettering (5).
* Art. 4: the EU organic logo only for pet food meeting Art. 3(1)(a), and mandatory on the
  packaging of prepacked qualifying pet food (2).
* Art. 5: pet food labelled under national rules or accepted private standards between
  1 January 2022 and 30 October 2023 may be placed on the market until stocks are exhausted.
* Art. 6: entry into force on the third day following publication (OJ of 27 October 2023, so
  30 October 2023); Art. 4(2) applies from 1 May 2024.

Assumptions:
* The share of organic agricultural ingredients is in hundredths of a percent (95 % is
  9500).
* Dates are calendar days.

Not modelled: Regulation 2018/848 and its Annex II production rules, referred to.
-/

namespace EuLaw.Food.OrganicPetFood

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: use of the organic terms -/

/-- Art. 3(1)(a): the terms in the sales description require at least 95 % of organic
    agricultural ingredients. -/
def inSalesDescription (organicShare : Nat) : Bool := decide (9500 ≤ organicShare)

/-- Art. 3(1)(b): the terms in the list of ingredients require some organic ingredient. -/
def inIngredientList (organicShare : Nat) : Bool := decide (0 < organicShare)

/-- Art. 3: at 95 %, the description is allowed. -/
theorem description_at_95 : inSalesDescription 9500 = true := rfl

/-- Art. 3: at 94,99 %, it is not. -/
theorem description_below : inSalesDescription 9499 = false := rfl

/-- Art. 3: at 94,99 %, the ingredient list is still allowed. -/
theorem ingredients_below : inIngredientList 9499 = true := rfl

/-- Art. 3: the description being allowed, the list is too. -/
theorem description_implies_list (s : Nat) (h : inSalesDescription s = true) :
    inIngredientList s = true := by
  simp only [inSalesDescription, inIngredientList] at *
  have hs : 9500 ≤ s := of_decide_eq_true h
  exact decide_eq_true (Nat.lt_of_lt_of_le (by decide) hs)

/-- Art. 3(2): with hunting or fishing ingredients, the terms may relate to another organic
    ingredient, provided all other agricultural ingredients are organic. -/
def huntingLabelling (termsOnOtherOrganic allOtherIngredientsOrganic : Bool) : Bool :=
  termsOnOtherOrganic && allOtherIngredientsOrganic

/-- Art. 3(2): both conditions are needed. -/
theorem hunting_needs_both : huntingLabelling true false = false := rfl

/-- Art. 3(4): the percentage must be indicated for the (1)(b) and (2) cases. -/
def percentageRequired (listOnlyOrHunting : Bool) : Bool := listOnlyOrHunting

/-- Art. 3(4): it is required for the hunting case. -/
theorem percentage_hunting : percentageRequired true = true := rfl

/-- Art. 3(5): the terms and the percentage appear in the same colour, size and style. -/
def samePresentation (colour size style : Bool) : Bool := colour && size && style

/-- Art. 3(5): all three are needed. -/
theorem presentation_needs_all : samePresentation true true false = false := rfl

/-! ## Art. 4: the EU logo -/

/-- Art. 4(1): the logo only for pet food meeting Art. 3(1)(a). -/
def logoAllowed (organicShare : Nat) : Bool := inSalesDescription organicShare

/-- Art. 4(1): at 94,99 %, the logo is not allowed. -/
theorem logo_below : logoAllowed 9499 = false := rfl

/-- Art. 4(2): the logo is mandatory on the packaging of prepacked qualifying pet food. -/
def logoMandatory (prepacked : Bool) : Bool := prepacked

/-- Art. 4(2): it is mandatory for prepacked pet food. -/
theorem mandatory_prepacked : logoMandatory true = true := rfl

/-! ## Art. 5: transitional measures -/

/-- Art. 5: the first day of the transitional window. -/
def transitionalStart : Date := ⟨2022, 1, 1⟩

/-- Art. 5: the last day of the transitional window. -/
def transitionalEnd : Date := ⟨2023, 10, 30⟩

/-- Art. 5: whether a labelling date falls within the window. -/
def inTransition (d : Date) : Bool :=
  decide (transitionalStart.toDays ≤ d.toDays) && decide (d.toDays ≤ transitionalEnd.toDays)

/-- Art. 5: the day before the window is out. -/
theorem before_window : inTransition ⟨2021, 12, 31⟩ = false := rfl

/-- Art. 5: the first day is in. -/
theorem at_start : inTransition ⟨2022, 1, 1⟩ = true := rfl

/-- Art. 5: the last day is in. -/
theorem at_end : inTransition ⟨2023, 10, 30⟩ = true := rfl

/-- Art. 5: the day after is out. -/
theorem after_window : inTransition ⟨2023, 10, 31⟩ = false := rfl

/-! ## Art. 6: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2023/2419, 27.10.2023). -/
def published : Date := ⟨2023, 10, 27⟩

/-- Art. 6: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 6: the offset is three days. -/
theorem inForce_offset : inForce.toDays = published.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 6: entry into force on 30 October 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 10, 30⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 5 and 6: entry into force is the last day of the transitional window. -/
theorem entry_is_window_end : inForce.toDays = transitionalEnd.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 6: Art. 4(2) applies from 1 May 2024. -/
def logoMandatoryFrom : Date := ⟨2024, 5, 1⟩

/-- Art. 6: that date is after entry into force. -/
theorem logo_after_entry : inForce.toDays < logoMandatoryFrom.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Food.OrganicPetFood
