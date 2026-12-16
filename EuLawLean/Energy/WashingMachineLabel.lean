import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Energy labelling of washing machines and washer-dryers: Commission Delegated
Regulation (EU) 2019/2014

Source: Commission Delegated Regulation (EU) 2019/2014 of 11 March 2019 supplementing
Regulation (EU) 2017/1369 with regard to energy labelling of household washing machines
and household washer-dryers, OJ L 315, 5.12.2019, p. 29, ELI
<http://data.europa.eu/eli/reg_del/2019/2014/oj>, consolidated version
02019R2014-20210501, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the scope, household washing machines and household washer-dryers, two product
  types.
* Art. 2: the definitions.
* Art. 3: the suppliers' obligations, including the printed label.
* Art. 4: the dealers' obligations, including at the point of sale and trade fairs.
* Art. 5: the obligations of the internet hosting platforms for online selling.
* Art. 6: the measurement and calculation methods.
* Art. 7: the verification procedure for market surveillance, Annex IX.
* Art. 8: the review.
* Art. 9: Regulation 1061/2010 and Directive 96/60/EC are repealed as of
  1 March 2021.
* Art. 10: the transitional measures from 25 December 2019 until 28 February 2021.
* Art. 11: entry into force on the twentieth day after publication (OJ of
  5 December 2019, so 25 December 2019), with application from 1 March 2021.
* The label scale runs from class A, the best, to class G, the worst, seven classes.

Assumptions: none. Not modelled: the label's graphic design and the Annex thresholds.
-/

namespace EuLaw.Energy.WashingMachineLabel

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Products and actors (Arts. 1 to 5) -/

/-- Art. 1: the two product types.
    -/
inductive Product where
  /-- Household washing machines. -/
  | washingMachine
  /-- Household washer-dryers. -/
  | washerDryer
  deriving DecidableEq, Repr

/-- Art. 1: two products. -/
def products : List Product := [.washingMachine, .washerDryer]

/-- Art. 1: two. -/
theorem product_count : products.length = 2 := rfl

/-- Arts. 3 to 5: the three obligated actors. -/
def obligatedActors : List String := ["suppliers", "dealers", "internet hosting platforms"]

/-- Arts. 3 to 5: three. -/
theorem actor_count : obligatedActors.length = 3 := rfl

/-- Art. 4: the dealer's duty holds at every point of sale, including trade fairs. -/
def dealerInformed (pointOfSale tradeFair : Bool) : Bool := pointOfSale || tradeFair

/-- Art. 4: at a trade fair, the duty holds. -/
theorem at_fair : dealerInformed false true = true := rfl

/-- Art. 4: nowhere, no duty. -/
theorem nowhere : dealerInformed false false = false := rfl

/-- Art. 5: the online platform must show the label where it allows direct selling. -/
def platformDuty (allowsDirectSelling : Bool) : Bool := allowsDirectSelling

/-- Art. 5: a selling platform has the duty. -/
theorem platform_yes : platformDuty true = true := rfl

/-- Art. 5: a platform not selling directly does not. -/
theorem platform_no : platformDuty false = false := rfl

/-! ## The energy classes -/

/-- The seven classes, best first, as on the label. -/
def classes : List String := ["A", "B", "C", "D", "E", "F", "G"]

/-- Seven classes. -/
theorem class_count : classes.length = 7 := rfl

/-- The rank of a class, 0 for A. -/
def rank (c : String) : Nat := classes.idxOf c

/-- A is the best class. -/
theorem rank_A : rank "A" = 0 := rfl

/-- G is the worst. -/
theorem rank_G : rank "G" = 6 := rfl

/-- The ordering: a class is better than another when its rank is lower. -/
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

/-- Art. 11: the Regulation entered into force on 25 December 2019. -/
theorem entry_eq : entryDate = ⟨2019, 12, 25⟩ := by decide

/-- Art. 10: the transitional measures from 25 December 2019, the entry date, until
    28 February 2021. -/
def transitionalStart : Date := ⟨2019, 12, 25⟩

/-- Art. 10: the end of the transitional measures. -/
def transitionalEnd : Date := ⟨2021, 2, 28⟩

/-- Art. 10 and Art. 11: the transitional measures start on the entry date. -/
theorem transitional_at_entry : transitionalStart = entryDate := by decide

/-- Art. 10: whether a day falls in the transitional period, both ends included. -/
def inTransitional (d : Date) : Bool :=
  decide (transitionalStart.toDays ≤ d.toDays) && decide (d.toDays ≤ transitionalEnd.toDays)

/-- Art. 10: the last day of the transitional period is 28 February 2021. -/
theorem last_transitional : inTransitional ⟨2021, 2, 28⟩ = true := by decide

/-- Art. 10: 1 March 2021 is outside. -/
theorem after_transitional : inTransitional ⟨2021, 3, 1⟩ = false := by decide

/-- Art. 9: the repeal takes effect on 1 March 2021. -/
def repealDate : Date := ⟨2021, 3, 1⟩

/-- Arts. 9 and 10: the repeal takes effect the day after the transitional period ends. -/
theorem repeal_after_transitional : repealDate.toDays = transitionalEnd.toDays + 1 := by
  decide

end EuLaw.Energy.WashingMachineLabel
