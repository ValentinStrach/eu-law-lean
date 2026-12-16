import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Forward capacity allocation: Commission Regulation (EU) 2016/1719

Source: Commission Regulation (EU) 2016/1719 of 26 September 2016 establishing a
guideline on forward capacity allocation, OJ L 259, 27.9.2016, p. 42, ELI
<http://data.europa.eu/eli/reg/2016/1719/oj>, consolidated version
02016R1719-20210315, retrieved from CELLAR.

Checked figures and rules:
* Art. 3: the objectives, an effective long-term market among others.
* Art. 8: the capacity calculation regions.
* Art. 9 and Art. 10: the capacity calculation time frames and the common methodology.
* Art. 11 to Art. 15: the component methodologies (reliability margin, operational
  security limits, generation shift keys, remedial actions, validation).
* Art. 26(1): a biennial report, no later than two years after entry into force.
* Art. 27: the bidding zones for forward allocation are those of day-ahead and
  intraday trading.
* Art. 31 to Art. 34: the long-term transmission rights: physical transmission rights
  (Art. 32), financial transmission rights as options (Art. 33) and as obligations
  (Art. 34).
* Art. 32: the physical right holder is entitled to nominate.
* Art. 36: the nomination rules for physical rights.
* Art. 40: the pricing of the long-term transmission rights.
* Art. 43 and Art. 44: the return and transfer of the rights.
* Art. 51: the harmonised allocation rules within six months after entry into force.
* Art. 53 to Art. 56: the firmness provisions, the caps (Art. 54), the compensation
  (Art. 55) and force majeure (Art. 56).
* Art. 57: the congestion income distribution methodology within six months after the
  methodology approval.
* Art. 58 to Art. 61: the cost recovery, for the single allocation platform, the
  coordinated capacity calculation, the firmness and the remuneration of rights.
* Art. 64: entry into force on the twentieth day after publication (OJ of
  27 September 2016, so 17 October 2016).

Assumptions: amounts in cents. Not modelled: the detailed methodologies of Arts. 10 to
25, adopted by all TSOs.
-/

namespace EuLaw.Energy.ForwardCapacity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Long-term transmission rights (Arts. 31 to 34) -/

/-- Arts. 32 to 34: the three types of long-term transmission rights. -/
inductive RightType where
  /-- Physical transmission rights. -/
  | physical
  /-- Financial transmission rights, options. -/
  | ftrOption
  /-- Financial transmission rights, obligations. -/
  | ftrObligation
  deriving DecidableEq, Repr

/-- Three types. -/
def rightTypes : List RightType := [.physical, .ftrOption, .ftrObligation]

/-- Three. -/
theorem right_type_count : rightTypes.length = 3 := rfl

/-- Art. 32: only the physical right is nominated.
    The two financial rights are settled instead.
    -/
def mayNominate : RightType → Bool
  | .physical => true
  | .ftrOption => false
  | .ftrObligation => false

/-- Art. 32: the physical holder may nominate. -/
theorem ptr_nominates : mayNominate .physical = true := rfl

/-- Arts. 33 and 34: the financial rights are not nominated. -/
theorem ftr_not_nominated :
    mayNominate .ftrOption = false ∧ mayNominate .ftrObligation = false := ⟨rfl, rfl⟩

/-- Art. 33: the FTR option holder obtains the congestion income when the price exceeds
    the reference price, nothing otherwise. -/
def optionPayoff (reference price : Nat) : Nat :=
  if reference < price then price - reference else 0

/-- Art. 34: the FTR obligation holder receives when the price exceeds the reference
    price, and pays the difference when it is lower. -/
def obligationGain (reference price : Nat) : Nat :=
  if reference < price then price - reference else 0

/-- Art. 34: the FTR obligation's payment when the price is below the reference. -/
def obligationLoss (reference price : Nat) : Nat :=
  if price < reference then reference - price else 0

/-- Art. 33: the option pays nothing in the downside case.
    -/
theorem option_downside : optionPayoff 100 90 = 0 := by decide

/-- Art. 33: the option pays the difference in the upside case. -/
theorem option_upside : optionPayoff 100 130 = 30 := by decide

/-- Art. 34: at most one of the obligation's gain and loss is nonzero: the option's downside
    costs nothing, the obligation's does. -/
theorem obligation_one_side (reference price : Nat) :
    obligationGain reference price = 0 ∨ obligationLoss reference price = 0 := by
  unfold obligationGain obligationLoss
  by_cases h : reference < price
  · rw [ite_eq_left h, ite_eq_right (by omega)]
    right
    rfl
  · rw [ite_eq_right h]
    left
    rfl

/-- Art. 34: the obligation is exactly the option without the downside floor: in the
    downside, the obligation loses what the option does not pay. -/
theorem obligation_adds_downside (reference price : Nat) (h : price < reference) :
    obligationLoss reference price = reference - price ∧ optionPayoff reference price = 0 := by
  constructor
  · rw [show obligationLoss reference price = (if price < reference then reference - price else 0) from rfl]
    rw [ite_eq_left h]
  · rw [show optionPayoff reference price = (if reference < price then price - reference else 0) from rfl]
    rw [ite_eq_right (by omega)]

/-! ## Caps and firmness (Arts. 53 to 56) -/

/-- Art. 54: the cap on the total volume of rights.
    -/
def cappedVolume (requested cap : Nat) : Nat := min requested cap

/-- Art. 54: the allocated volume never exceeds the cap. -/
theorem capped_le_cap (requested cap : Nat) : cappedVolume requested cap ≤ cap :=
  Nat.min_le_right _ _

/-- Art. 54: below the cap, the requested volume is kept. -/
theorem requested_kept (cap : Nat) : cappedVolume (cap - 1) cap = cap - 1 := by
  unfold cappedVolume
  exact Nat.min_eq_left (Nat.sub_le cap 1)

/-- Art. 53: a curtailment is allowed where justified, and compensable per Art. 55. -/
def compensationDue (curtailed : Bool) (dueByRules : Bool) : Bool :=
  curtailed && dueByRules

/-- Art. 55: with a cap and a curtailment, compensation is due.
    -/
theorem compensation_with_curtailment :
    compensationDue true true = true := rfl

/-- Art. 56: in force majeure, no compensation under Art. 55.
    -/
def forceMajeureCompensation (forceMajeure : Bool) : Bool :=
  !forceMajeure

/-- Art. 56: force majeure removes the compensation.
    -/
theorem no_compensation_force_majeure : forceMajeureCompensation true = false := rfl

/-! ## Costs (Arts. 58 to 61) -/

/-- The four costs listed: the single allocation platform, the coordinated capacity
    calculation, the firmness, the remuneration of the rights. -/
def costCategories : List String :=
  ["single allocation platform", "coordinated capacity calculation", "firmness",
   "remuneration of long-term transmission rights"]

/-- Four. -/
theorem cost_count : costCategories.length = 4 := rfl

/-- Art. 58: the costs are recovered by the TSOs through tariffs, so charged to the network users.
    -/
def costBorneBy (networkUsers : Bool) : Bool := networkUsers

/-- Art. 58: the network users bear the approved costs. -/
theorem borne_by_users : costBorneBy true = true := rfl

/-! ## Dates (Arts. 26, 51 and 64) -/

/-- Art. 64: publication in the Official Journal on 27 September 2016. -/
def published : Date := ⟨2016, 9, 27⟩

/-- Art. 64: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 64: the Regulation entered into force on 17 October 2016. -/
theorem entry_eq : entryDate = ⟨2016, 10, 17⟩ := by decide

/-- Art. 51: the harmonised allocation rules deadline, six months after entry. -/
def allocationRulesDeadline : Date := entryDate.addMonths 6

/-- Art. 51: 17 April 2017. -/
theorem allocation_rules_eq : allocationRulesDeadline = ⟨2017, 4, 17⟩ := by decide

/-- Art. 26: the first biennial report, two years after entry. -/
def biennialReportDeadline : Date := entryDate.addMonths 24

/-- Art. 26: 17 October 2018. -/
theorem biennial_eq : biennialReportDeadline = ⟨2018, 10, 17⟩ := by decide

/-- Art. 26 and Art. 51: the report comes after the allocation rules. -/
theorem report_after_rules :
    allocationRulesDeadline.toDays < biennialReportDeadline.toDays := by decide

end EuLaw.Energy.ForwardCapacity
