import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Energy labelling of household dishwashers: Commission Delegated Regulation (EU)
2019/2017

Source: Commission Delegated Regulation (EU) 2019/2017 of 11 March 2019 supplementing
Regulation (EU) 2017/1369 with regard to energy labelling of household dishwashers,
OJ L 315, 5.12.2019, p. 134, ELI <http://data.europa.eu/eli/reg_del/2019/2017/oj>,
consolidated version 02019R2017-20210501, retrieved from CELLAR. Sibling of Regulation
2019/2014 (washing machines), modelled in Energy/WashingMachineLabel.

Checked figures and rules:
* Art. 1(1): the scope, electric mains-operated household dishwashers, including
  built-in ones and those also battery-powered.
* Art. 2: the definitions, among them `mains`, the electricity supply from the grid.
* Art. 1(2): two exclusions: dishwashers in the scope of Directive 2006/42/EC (machinery)
  and battery-operated dishwashers connectable to the mains only through a separately
  purchased AC/DC converter.
* Art. 3: the suppliers' obligations, including the printed label.
* Art. 4: the dealers' obligations, at every point of sale including trade fairs.
* Art. 5: the internet hosting platforms' obligations for online selling.
* Art. 6: the measurement methods.
* Art. 7: the market-surveillance verification of Annex IX.
* Art. 8: the review.
* Art. 9: Delegated Regulation (EU) No 1059/2010 is repealed as of 1 March 2021.
* Art. 10: the transitional measures from 25 December 2019 until 28 February 2021.
* Art. 11: entry into force on the twentieth day after publication (OJ of
  5 December 2019, so 25 December 2019), application from 1 March 2021.

Assumptions: none. Not modelled: the Annex thresholds and the label design. The energy
classes run from A to G, as in the washing-machine labelling.
-/

namespace EuLaw.Energy.DishwasherLabel

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1(2): the two exclusions. -/
inductive Exclusion where
  /-- Dishwashers in the machinery Directive's scope. -/
  | machinery
  /-- Battery-operated ones with a separate AC/DC converter. -/
  | separateConverter
  deriving DecidableEq, Repr

/-- Art. 1(2): two exclusions. -/
def exclusions : List Exclusion := [.machinery, .separateConverter]

/-- Art. 1(2): two. -/
theorem exclusion_count : exclusions.length = 2 := rfl

/-- Art. 1: whether a dishwasher is covered, given its exclusion, if any. -/
def covered (exclusion : Option Exclusion) : Bool := exclusion.isNone

/-- Art. 1: a plain dishwasher is covered. -/
theorem plain_covered : covered none = true := rfl

/-- Art. 1: a machinery dishwasher is not. -/
theorem machinery_not_covered : covered (some .machinery) = false := rfl

/-- Art. 2: the definition of mains, the grid supply. -/
def mainsSource : String := "electricity supply from the grid"

/-! ## Actors (Arts. 3 to 5) -/

/-- Arts. 3 to 5: the three obligated actors. -/
def obligatedActors : List String := ["suppliers", "dealers", "internet hosting platforms"]

/-- Three. -/
theorem actor_count : obligatedActors.length = 3 := rfl

/-- Art. 4: the dealer duty at every point of sale. -/
def dealerInformed (pointOfSale tradeFair : Bool) : Bool := pointOfSale || tradeFair

/-- Art. 4: at a trade fair, held. -/
theorem at_fair : dealerInformed false true = true := rfl

/-- Art. 4: nowhere, not held. -/
theorem nowhere : dealerInformed false false = false := rfl

/-- Art. 5: the platform duty only for direct selling. -/
def platformDuty (allowsDirectSelling : Bool) : Bool := allowsDirectSelling

/-- Art. 5: holds for a selling platform. -/
theorem platform_yes : platformDuty true = true := rfl

/-- Art. 5: not otherwise. -/
theorem platform_no : platformDuty false = false := rfl

/-! ## The energy classes -/

/-- The seven classes, best first. -/
def classes : List String := ["A", "B", "C", "D", "E", "F", "G"]

/-- Seven classes. -/
theorem class_count : classes.length = 7 := rfl

/-- The rank of a class. -/
def rank (c : String) : Nat := classes.idxOf c

/-- A is the best. -/
theorem rank_A : rank "A" = 0 := rfl

/-- G is the worst. -/
theorem rank_G : rank "G" = 6 := rfl

/-- The ordering by rank. -/
def better (a b : String) : Bool := decide (rank a < rank b)

/-- A is better than G. -/
theorem A_better_G : better "A" "G" = true := by decide

/-- G is not better than A. -/
theorem G_not_better_A : better "G" "A" = false := by decide

/-- No class is better than itself. -/
theorem irreflexive (c : String) : better c c = false := by
  simp [better]

/-! ## Dates (Arts. 9 to 11) -/

/-- Art. 11: publication in the Official Journal on 5 December 2019. -/
def published : Date := ⟨2019, 12, 5⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 11: entered into force on 25 December 2019. -/
theorem entry_eq : entryDate = ⟨2019, 12, 25⟩ := by decide

/-- Art. 10: the transitional measures start on the entry date. -/
def transitionalStart : Date := ⟨2019, 12, 25⟩

/-- Art. 10: and end on 28 February 2021. -/
def transitionalEnd : Date := ⟨2021, 2, 28⟩

/-- Art. 10 and Art. 11: the start is the entry date. -/
theorem transitional_at_entry : transitionalStart = entryDate := by decide

/-- Art. 10: whether a day falls in the transitional period, both ends included. -/
def inTransitional (d : Date) : Bool :=
  decide (transitionalStart.toDays ≤ d.toDays) && decide (d.toDays ≤ transitionalEnd.toDays)

/-- Art. 10: the last day. -/
theorem last_transitional : inTransitional ⟨2021, 2, 28⟩ = true := by decide

/-- Art. 10: 1 March 2021 is outside. -/
theorem after_transitional : inTransitional ⟨2021, 3, 1⟩ = false := by decide

/-- Art. 9: the repeal of 1059/2010 takes effect on 1 March 2021. -/
def repealDate : Date := ⟨2021, 3, 1⟩

/-- Arts. 9 and 10: the repeal takes effect the day after the transitional period. -/
theorem repeal_after_transitional : repealDate.toDays = transitionalEnd.toDays + 1 := by
  decide

end EuLaw.Energy.DishwasherLabel
